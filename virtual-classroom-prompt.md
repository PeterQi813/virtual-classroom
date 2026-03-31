# Virtual Classroom — Boxel Workspace Prompt

> Reference: [BigBlueButton](https://github.com/bigbluebutton/bigbluebutton) (9k+ stars, open-source virtual classroom)
> Source workspace: `https://app.boxel.ai/itp_project/virtual-classroom/`

Use this prompt to reproduce a virtual classroom workspace in Boxel. Feed it to AI with the instruction: "Build a Boxel workspace based on this prompt."

---

## Workspace Architecture

A virtual classroom workspace with **6 card types** and sample data:

```
workspace/
├── classroom.gts          # Main course card
├── lesson.gts             # Lesson plan cards
├── participant.gts        # People in the classroom
├── poll.gts               # Interactive polls with results
├── announcement.gts       # Class announcements
├── reference-research.gts # Reference research card (meta)
├── Classroom/             # Course instances
├── Lesson/                # Lesson instances
├── Participant/           # People instances
├── Poll/                  # Poll instances
├── Announcement/          # Announcement instances
├── ReferenceResearch/     # Reference instances
├── cards-grid.json        # Grid index
└── index.json             # Workspace metadata
```

---

## Card Type Definitions

### 1. Classroom

**Purpose:** Main course/room card — the hub of the virtual classroom.

**Fields:**
| Field | Type | Description |
|-------|------|-------------|
| className | StringField | Course name |
| subject | StringField | Subject area |
| instructor | StringField | Instructor name |
| instructorAvatar | StringField | Avatar image URL |
| schedule | StringField | Day/time schedule |
| meetingLink | StringField | Video meeting URL |
| capacity | StringField | Max students |
| enrolled | StringField | Current enrollment count |
| description | MarkdownField | Course description |
| status | enum: Active, Upcoming, Completed, Archived | |
| bannerUrl | StringField | Banner image URL |
| title | computed | Returns className |

**Icon:** `@cardstack/boxel-icons/school`

**Isolated view features:**
- Full-width banner image with gradient overlay
- Status badge (color-coded) on banner
- Instructor row: circular avatar + name + label
- Details grid: schedule (clock icon), meeting link, enrollment with progress bar
- "About This Course" section with markdown

**Embedded view:** Name + subject + instructor + status badge
**Fitted view:** Banner background image with name overlay

**Status colors:** Active=#10B981, Upcoming=#3B82F6, Completed=#6366F1, Archived=#9CA3AF

---

### 2. Lesson

**Purpose:** Individual lesson/session plan within the course.

**Fields:**
| Field | Type | Description |
|-------|------|-------------|
| lessonTitle | StringField | Lesson name |
| lessonNumber | StringField | Sequence number |
| date | DateField | Scheduled date |
| duration | StringField | Length (e.g. "90 minutes") |
| topic | StringField | Brief topic description |
| objectives | MarkdownField | Learning objectives list |
| materials | MarkdownField | Resources and materials |
| notes | MarkdownField | Session notes |
| status | enum: Scheduled, In Progress, Completed, Cancelled | |
| title | computed | "Lesson {number}: {title}" |

**Icon:** `@cardstack/boxel-icons/book-open`

**Isolated view features:**
- Lesson number badge (primary color)
- Title + topic subtitle
- Status pill (rounded, with icon: ● In Progress, ○ Scheduled, ✓ Completed, ✕ Cancelled)
- Date (calendar icon) + duration (clock icon) meta row
- Learning Objectives section (target icon)
- Materials & Resources section (document icon)
- Session Notes section (highlighted with left border accent + muted background)

**Embedded view:** Lesson number square badge "L1" + title + topic + status badge
**Fitted view:** Circular number badge + title

---

### 3. Participant

**Purpose:** People in the classroom — students, instructors, TAs.

**Fields:**
| Field | Type | Description |
|-------|------|-------------|
| participantName | StringField | Full name |
| email | StringField | Email address |
| avatar | StringField | Avatar image URL |
| role | enum: Student, Instructor, Teaching Assistant, Guest | |
| presence | enum: Online, Away, Offline | |
| bio | StringField | Short biography |
| title | computed | Returns participantName |

**Icon:** `@cardstack/boxel-icons/user`

**Isolated view features:**
- Large centered avatar (8rem, circular) with presence dot overlay (bottom-right)
- Name centered below avatar
- Two pill badges: role (color-coded) + presence (with dot indicator)
- Details section: email with envelope icon, bio with "About" label

**Role colors:** Instructor=#7C3AED, TA=#2563EB, Student=#059669, Guest=#9CA3AF
**Presence colors:** Online=#10B981, Away=#F59E0B, Offline=#9CA3AF

**Embedded view:** Small avatar with presence dot + name + role
**Fitted view:** Medium avatar with presence dot + name

---

### 4. Poll

**Purpose:** Interactive classroom poll with visual bar chart results.

**Fields:**
| Field | Type | Description |
|-------|------|-------------|
| question | StringField | Poll question |
| optionA-D | StringField | Up to 4 answer options |
| votesA-D | NumberField | Vote counts per option |
| status | enum: Draft, Live, Closed | |
| title | computed | Returns question |

**Icon:** `@cardstack/boxel-icons/chart-bar`

**Isolated view features:**
- Status badge + total vote count in header
- Question as large heading
- Results section: for each option that has text:
  - Color-coded label square (A=#3B82F6, B=#10B981, C=#F59E0B, D=#EF4444)
  - Option text + percentage
  - Horizontal bar (height 0.75rem, rounded, colored fill proportional to %)
  - Vote count below bar

**Key logic:** `totalVotes` sums all votes; each option's `percent = round(votes/total * 100)`; builds options array dynamically from non-empty optionA-D fields.

**Embedded view:** Question + total votes + status badge
**Fitted view:** Bar chart icon + question (2-line clamp) + vote count

---

### 5. Announcement

**Purpose:** Class announcements and notifications.

**Fields:**
| Field | Type | Description |
|-------|------|-------------|
| headline | StringField | Announcement title |
| author | StringField | Posted by |
| date | DateField | Date posted |
| priority | enum: Normal, Important, Urgent | |
| body | MarkdownField | Full announcement text |
| title | computed | Returns headline |

**Icon:** `@cardstack/boxel-icons/megaphone`

**Isolated view features:**
- Priority pill badge (rounded, with icon: "i" Normal, "!" Important, "!!" Urgent)
- Headline as large heading
- Meta row: author (person icon) + date (calendar icon)
- Markdown body section

**Priority colors:** Normal=#3B82F6, Important=#F59E0B, Urgent=#EF4444

**Embedded view:** Priority color dot + headline + author
**Fitted view:** Priority color left stripe + speech bubble icon + headline

---

### 6. ReferenceResearch

**Purpose:** Document reference products/tools for future prompt-based reproduction.

**Fields:**
| Field | Type | Description |
|-------|------|-------------|
| productName | StringField | Product/tool name |
| tagline | StringField | One-line description |
| githubUrl | StringField | GitHub repository URL |
| stars | StringField | Star count |
| license | StringField | License type |
| primaryLanguage | StringField | Main language(s) |
| logoUrl | StringField | Logo image URL |
| keyFeatures | MarkdownField | Feature list |
| techStack | MarkdownField | Technologies used |
| architectureNotes | MarkdownField | Architecture analysis |
| promptNotes | MarkdownField | How to use for prompts |
| title | computed | Returns productName |

**Icon:** `@cardstack/boxel-icons/search`

**Isolated view features:**
- Logo (5rem, rounded) + name + tagline + colored meta badges (stars=amber, language=blue, license=green)
- GitHub URL link on muted background
- Sections: Key Features, Tech Stack, Architecture Notes
- Prompt Notes section (highlighted: muted bg + left primary border)

---

## Boxel Card Framework Patterns

### .gts File Structure
```typescript
import { CardDef, field, contains, Component } from 'https://cardstack.com/base/card-api';
import StringField from 'https://cardstack.com/base/string';
import MarkdownField from 'https://cardstack.com/base/markdown';
import DateField from 'https://cardstack.com/base/date';
import NumberField from 'https://cardstack.com/base/number';
import enumField from 'https://cardstack.com/base/enum';
import IconName from '@cardstack/boxel-icons/icon-name';

const MyEnumField = enumField(StringField, {
  options: ['Option1', 'Option2', 'Option3'],
});

export class MyCard extends CardDef {
  static displayName = 'My Card';
  static icon = IconName;

  @field fieldName = contains(StringField);
  @field enumField = contains(MyEnumField);
  @field title = contains(StringField, {
    computeVia: function (this: MyCard) {
      return this.fieldName ?? 'Default Title';
    },
  });

  static isolated = class Isolated extends Component<typeof MyCard> {
    // Full-page view with getters for safe defaults
    // <template> with Handlebars syntax + <style scoped>
  };

  static embedded = class Embedded extends Component<typeof MyCard> {
    // Compact list/grid view
  };

  static fitted = class Fitted extends Component<typeof MyCard> {
    // Minimal tile view with container-type: size
  };
}
```

### Instance JSON Structure
```json
{
  "data": {
    "meta": {
      "adoptsFrom": {
        "name": "ClassName",
        "module": "../file-name"
      }
    },
    "type": "card",
    "attributes": {
      "fieldName": "value",
      "markdownField": "**bold** and - list items\n- separated by \\n"
    }
  }
}
```

### CSS Variables (Boxel Design System)
- Spacing: `--boxel-sp-xs`, `--boxel-sp-sm`, `--boxel-sp`, `--boxel-sp-lg`, `--boxel-sp-xl`
- Colors: `--card`, `--card-foreground`, `--primary`, `--primary-foreground`, `--muted`, `--muted-foreground`, `--border`, `--destructive`
- Font sizes: `--boxel-font-size-xs`, `--boxel-font-size-sm`, `--boxel-font-size`, `--boxel-font-size-lg`, `--boxel-font-size-xl`, `--boxel-font-size-2xl`
- Border radius: `--boxel-border-radius-sm`, `--boxel-border-radius`, `--boxel-border-radius-lg`
- Shadows: `--boxel-box-shadow`, `--boxel-box-shadow-hover`

### Template Patterns
- Conditional rendering: `{{#if @model.field}}...{{/if}}`
- Field rendering: `<@fields.fieldName />` (renders with proper formatting, especially for MarkdownField and DateField)
- Raw value: `{{@model.fieldName}}` (plain text)
- Each loop: `{{#each this.computedArray as |item|}}...{{/each}}`
- Dynamic style: `style='background-color: {{this.computedColor}}'`

### Key Conventions
- Every getter should have null-safe fallbacks (`?? 'default'`)
- Use `contains()` for direct fields, `linksTo()` for card relationships
- Fitted format always wraps in `container-type: size` div
- Status/enum fields use color-coded badges with switch-case color getters
- SVG icons inline (16x16 or 18x18, stroke-based, stroke-width=2)

---

## Sample Data Summary

| Card Type | Instances | Examples |
|-----------|-----------|---------|
| Classroom | 1 | "Introduction to Web Development" — CS course, Dr. Sarah Mitchell, Mon/Wed 10am, 24/30 enrolled, Active |
| Lesson | 4 | L1: HTML Foundations, L2: CSS Styling & Layout, L3: JavaScript Fundamentals, L4: Intro to React |
| Participant | 5 | 1 Instructor (Online), 1 TA (Online), 3 Students (Online/Away/Offline) |
| Poll | 2 | "HTML topic preference" (Closed, 24 votes), "JS framework excitement" (Live, 24 votes) |
| Announcement | 2 | "Welcome to Web Dev 101" (Important), "Assignment 1 Due Friday" (Urgent) |
| ReferenceResearch | 1 | BigBlueButton — open-source virtual classroom, 9k stars |

---

## How to Use This Prompt

1. **Reproduce exactly:** Give this entire file to AI and say "Build this Boxel workspace in `<workspace-name>`"
2. **Adapt for different course:** Change the sample data (different subject, different lessons) while keeping the card type structure
3. **Extend:** Add new card types following the same patterns (e.g., Assignment, Breakout Room, Whiteboard, Grade)
4. **Extract single cards:** Copy individual card type sections to add just that card to another workspace
