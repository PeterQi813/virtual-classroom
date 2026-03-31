import {
  CardDef,
  field,
  contains,
  Component,
} from 'https://cardstack.com/base/card-api';
import StringField from 'https://cardstack.com/base/string';
import MarkdownField from 'https://cardstack.com/base/markdown';
import DateField from 'https://cardstack.com/base/date';
import enumField from 'https://cardstack.com/base/enum';
import BookOpenIcon from '@cardstack/boxel-icons/book-open';

const LessonStatusField = enumField(StringField, {
  options: ['Scheduled', 'In Progress', 'Completed', 'Cancelled'],
});

export class Lesson extends CardDef {
  static displayName = 'Lesson';
  static icon = BookOpenIcon;

  @field lessonTitle = contains(StringField);
  @field lessonNumber = contains(StringField);
  @field date = contains(DateField);
  @field duration = contains(StringField);
  @field topic = contains(StringField);
  @field objectives = contains(MarkdownField);
  @field materials = contains(MarkdownField);
  @field notes = contains(MarkdownField);
  @field status = contains(LessonStatusField);

  @field title = contains(StringField, {
    computeVia: function (this: Lesson) {
      if (this.lessonNumber && this.lessonTitle) {
        return `Lesson ${this.lessonNumber}: ${this.lessonTitle}`;
      }
      return this.lessonTitle ?? 'Untitled Lesson';
    },
  });

  static isolated = class Isolated extends Component<typeof Lesson> {
    get safeName() {
      return this.args.model?.lessonTitle ?? 'Untitled Lesson';
    }

    get safeStatus() {
      return this.args.model?.status ?? 'Scheduled';
    }

    get statusColor() {
      switch (this.safeStatus) {
        case 'In Progress':
          return '#10B981';
        case 'Scheduled':
          return '#3B82F6';
        case 'Completed':
          return '#6366F1';
        case 'Cancelled':
          return '#EF4444';
        default:
          return '#9CA3AF';
      }
    }

    get statusIcon() {
      switch (this.safeStatus) {
        case 'In Progress':
          return '●';
        case 'Scheduled':
          return '○';
        case 'Completed':
          return '✓';
        case 'Cancelled':
          return '✕';
        default:
          return '○';
      }
    }

    <template>
      <article class='lesson-card'>
        <header class='lesson-header'>
          <div class='lesson-number-badge'>
            {{#if @model.lessonNumber}}
              <span>Lesson {{@model.lessonNumber}}</span>
            {{/if}}
          </div>
          <h1 class='lesson-title'>{{this.safeName}}</h1>
          {{#if @model.topic}}
            <p class='lesson-topic'>{{@model.topic}}</p>
          {{/if}}
          <div class='lesson-meta'>
            <div
              class='status-pill'
              style='background-color: {{this.statusColor}}'
            >
              {{this.statusIcon}} {{this.safeStatus}}
            </div>
            {{#if @model.date}}
              <span class='meta-item'>
                <svg width='14' height='14' viewBox='0 0 24 24' fill='none' stroke='currentColor' stroke-width='2'>
                  <rect x='3' y='4' width='18' height='18' rx='2' ry='2' />
                  <line x1='16' y1='2' x2='16' y2='6' />
                  <line x1='8' y1='2' x2='8' y2='6' />
                  <line x1='3' y1='10' x2='21' y2='10' />
                </svg>
                <@fields.date />
              </span>
            {{/if}}
            {{#if @model.duration}}
              <span class='meta-item'>
                <svg width='14' height='14' viewBox='0 0 24 24' fill='none' stroke='currentColor' stroke-width='2'>
                  <circle cx='12' cy='12' r='10' />
                  <polyline points='12 6 12 12 16 14' />
                </svg>
                {{@model.duration}}
              </span>
            {{/if}}
          </div>
        </header>

        {{#if @model.objectives}}
          <section class='lesson-section'>
            <h2 class='section-heading'>
              <svg width='18' height='18' viewBox='0 0 24 24' fill='none' stroke='currentColor' stroke-width='2'>
                <circle cx='12' cy='12' r='10' />
                <circle cx='12' cy='12' r='6' />
                <circle cx='12' cy='12' r='2' />
              </svg>
              Learning Objectives
            </h2>
            <div class='section-content'><@fields.objectives /></div>
          </section>
        {{/if}}

        {{#if @model.materials}}
          <section class='lesson-section'>
            <h2 class='section-heading'>
              <svg width='18' height='18' viewBox='0 0 24 24' fill='none' stroke='currentColor' stroke-width='2'>
                <path d='M14 2H6a2 2 0 00-2 2v16a2 2 0 002 2h12a2 2 0 002-2V8z' />
                <polyline points='14 2 14 8 20 8' />
              </svg>
              Materials & Resources
            </h2>
            <div class='section-content'><@fields.materials /></div>
          </section>
        {{/if}}

        {{#if @model.notes}}
          <section class='lesson-section notes-section'>
            <h2 class='section-heading'>
              <svg width='18' height='18' viewBox='0 0 24 24' fill='none' stroke='currentColor' stroke-width='2'>
                <line x1='17' y1='10' x2='3' y2='10' />
                <line x1='21' y1='6' x2='3' y2='6' />
                <line x1='21' y1='14' x2='3' y2='14' />
                <line x1='17' y1='18' x2='3' y2='18' />
              </svg>
              Session Notes
            </h2>
            <div class='section-content'><@fields.notes /></div>
          </section>
        {{/if}}
      </article>

      <style scoped>
        .lesson-card {
          width: 100%;
          max-width: 52rem;
          margin: 0 auto;
          padding: var(--boxel-sp-xl);
          display: flex;
          flex-direction: column;
          gap: var(--boxel-sp-lg);
          background-color: var(--card);
          color: var(--card-foreground);
          border-radius: var(--boxel-border-radius-lg);
        }

        .lesson-header {
          display: flex;
          flex-direction: column;
          gap: var(--boxel-sp-xs);
          padding-bottom: var(--boxel-sp-lg);
          border-bottom: 2px solid var(--border);
        }

        .lesson-number-badge span {
          display: inline-block;
          padding: 0.2rem 0.6rem;
          background: var(--primary);
          color: var(--primary-foreground);
          font-size: var(--boxel-font-size-xs);
          font-weight: 700;
          text-transform: uppercase;
          letter-spacing: 0.05em;
          border-radius: var(--boxel-border-radius-sm);
        }

        .lesson-title {
          font-size: 1.75rem;
          font-weight: 800;
          margin: 0;
          color: var(--card-foreground);
        }

        .lesson-topic {
          font-size: var(--boxel-font-size);
          color: var(--muted-foreground);
          margin: 0;
        }

        .lesson-meta {
          display: flex;
          align-items: center;
          gap: var(--boxel-sp);
          margin-top: var(--boxel-sp-xs);
          flex-wrap: wrap;
        }

        .status-pill {
          display: inline-flex;
          align-items: center;
          gap: 0.3rem;
          padding: 0.25rem 0.7rem;
          border-radius: 1rem;
          color: white;
          font-weight: 600;
          font-size: var(--boxel-font-size-xs);
        }

        .meta-item {
          display: inline-flex;
          align-items: center;
          gap: 0.3rem;
          font-size: var(--boxel-font-size-sm);
          color: var(--muted-foreground);
        }

        .lesson-section {
          display: flex;
          flex-direction: column;
          gap: var(--boxel-sp-sm);
        }

        .section-heading {
          display: flex;
          align-items: center;
          gap: var(--boxel-sp-xs);
          font-size: var(--boxel-font-size-lg);
          font-weight: 700;
          margin: 0;
          color: var(--card-foreground);
        }

        .section-heading svg {
          color: var(--primary);
        }

        .section-content {
          font-size: var(--boxel-font-size-sm);
          line-height: 1.7;
          padding-left: var(--boxel-sp-lg);
        }

        .notes-section {
          background: var(--muted);
          padding: var(--boxel-sp);
          border-radius: var(--boxel-border-radius);
          border-left: 4px solid var(--primary);
        }
      </style>
    </template>
  };

  static embedded = class Embedded extends Component<typeof Lesson> {
    get safeName() {
      return this.args.model?.lessonTitle ?? 'Untitled Lesson';
    }

    get safeStatus() {
      return this.args.model?.status ?? 'Scheduled';
    }

    get statusColor() {
      switch (this.safeStatus) {
        case 'In Progress':
          return '#10B981';
        case 'Scheduled':
          return '#3B82F6';
        case 'Completed':
          return '#6366F1';
        case 'Cancelled':
          return '#EF4444';
        default:
          return '#9CA3AF';
      }
    }

    <template>
      <div class='embedded-lesson'>
        <div class='lesson-info'>
          {{#if @model.lessonNumber}}
            <span class='lesson-num'>L{{@model.lessonNumber}}</span>
          {{/if}}
          <div class='lesson-text'>
            <div class='lesson-name'>{{this.safeName}}</div>
            {{#if @model.topic}}
              <div class='lesson-topic'>{{@model.topic}}</div>
            {{/if}}
          </div>
        </div>
        <div
          class='status-badge'
          style='background-color: {{this.statusColor}}'
        >
          {{this.safeStatus}}
        </div>
      </div>

      <style scoped>
        .embedded-lesson {
          display: flex;
          align-items: center;
          justify-content: space-between;
          gap: var(--boxel-sp-sm);
          padding: var(--boxel-sp-sm) var(--boxel-sp);
          background-color: var(--card);
          border: 1px solid var(--border);
          border-radius: var(--boxel-border-radius);
          height: 100%;
        }

        .lesson-info {
          display: flex;
          align-items: center;
          gap: var(--boxel-sp-sm);
          min-width: 0;
        }

        .lesson-num {
          flex-shrink: 0;
          width: 2rem;
          height: 2rem;
          display: flex;
          align-items: center;
          justify-content: center;
          background: var(--primary);
          color: var(--primary-foreground);
          border-radius: var(--boxel-border-radius-sm);
          font-weight: 700;
          font-size: var(--boxel-font-size-xs);
        }

        .lesson-text {
          display: flex;
          flex-direction: column;
          min-width: 0;
        }

        .lesson-name {
          font-weight: 700;
          font-size: var(--boxel-font-size-sm);
          color: var(--card-foreground);
          overflow: hidden;
          text-overflow: ellipsis;
          white-space: nowrap;
        }

        .lesson-topic {
          font-size: var(--boxel-font-size-xs);
          color: var(--muted-foreground);
          overflow: hidden;
          text-overflow: ellipsis;
          white-space: nowrap;
        }

        .status-badge {
          flex-shrink: 0;
          padding: 0.2rem 0.5rem;
          border-radius: var(--boxel-border-radius-sm);
          color: white;
          font-weight: 600;
          font-size: 0.6rem;
          text-transform: uppercase;
        }
      </style>
    </template>
  };

  static fitted = class Fitted extends Component<typeof Lesson> {
    get safeName() {
      return this.args.model?.lessonTitle ?? 'Untitled';
    }

    <template>
      <div class='fitted-container'>
        <div class='tile'>
          {{#if @model.lessonNumber}}
            <div class='fitted-num'>{{@model.lessonNumber}}</div>
          {{/if}}
          <div class='fitted-name'>{{this.safeName}}</div>
        </div>
      </div>

      <style scoped>
        .fitted-container {
          container-type: size;
          width: 100%;
          height: 100%;
        }

        .tile {
          display: flex;
          flex-direction: column;
          align-items: center;
          justify-content: center;
          gap: var(--boxel-sp-xs);
          padding: var(--boxel-sp);
          background-color: var(--card);
          border: 1px solid var(--border);
          border-radius: var(--boxel-border-radius);
          height: 100%;
          text-align: center;
        }

        .fitted-num {
          width: 2.5rem;
          height: 2.5rem;
          display: flex;
          align-items: center;
          justify-content: center;
          background: var(--primary);
          color: var(--primary-foreground);
          border-radius: 50%;
          font-weight: 800;
          font-size: var(--boxel-font-size-lg);
        }

        .fitted-name {
          font-weight: 700;
          font-size: var(--boxel-font-size-sm);
          color: var(--card-foreground);
        }
      </style>
    </template>
  };
}
