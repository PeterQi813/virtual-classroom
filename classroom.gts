import {
  CardDef,
  field,
  contains,
  Component,
} from 'https://cardstack.com/base/card-api';
import StringField from 'https://cardstack.com/base/string';
import MarkdownField from 'https://cardstack.com/base/markdown';
import enumField from 'https://cardstack.com/base/enum';
import SchoolIcon from '@cardstack/boxel-icons/school';

const ClassroomStatusField = enumField(StringField, {
  options: ['Active', 'Upcoming', 'Completed', 'Archived'],
});

export class Classroom extends CardDef {
  static displayName = 'Classroom';
  static icon = SchoolIcon;

  @field className = contains(StringField);
  @field subject = contains(StringField);
  @field instructor = contains(StringField);
  @field instructorAvatar = contains(StringField);
  @field schedule = contains(StringField);
  @field meetingLink = contains(StringField);
  @field capacity = contains(StringField);
  @field enrolled = contains(StringField);
  @field description = contains(MarkdownField);
  @field status = contains(ClassroomStatusField);
  @field bannerUrl = contains(StringField);

  @field title = contains(StringField, {
    computeVia: function (this: Classroom) {
      return this.className ?? 'Untitled Classroom';
    },
  });

  static isolated = class Isolated extends Component<typeof Classroom> {
    get safeName() {
      return this.args.model?.className ?? 'Untitled Classroom';
    }

    get safeInstructor() {
      return this.args.model?.instructor ?? 'TBD';
    }

    get safeAvatar() {
      return (
        this.args.model?.instructorAvatar ??
        'https://via.placeholder.com/120x120/4F46E5/FFFFFF?text=?'
      );
    }

    get safeStatus() {
      return this.args.model?.status ?? 'Upcoming';
    }

    get statusColor() {
      switch (this.safeStatus) {
        case 'Active':
          return '#10B981';
        case 'Upcoming':
          return '#3B82F6';
        case 'Completed':
          return '#6366F1';
        case 'Archived':
          return '#9CA3AF';
        default:
          return '#9CA3AF';
      }
    }

    get enrollmentPercent() {
      const enrolled = parseInt(this.args.model?.enrolled ?? '0', 10);
      const capacity = parseInt(this.args.model?.capacity ?? '1', 10);
      return Math.min(100, Math.round((enrolled / capacity) * 100));
    }

    get safeBanner() {
      return (
        this.args.model?.bannerUrl ??
        'https://images.unsplash.com/photo-1524178232363-1fb2b075b655?w=1200&h=300&fit=crop'
      );
    }

    <template>
      <article class='classroom-card'>
        <div class='banner' style='background-image: url({{this.safeBanner}})'>
          <div class='banner-overlay'>
            <div
              class='status-badge'
              style='background-color: {{this.statusColor}}'
            >
              {{this.safeStatus}}
            </div>
          </div>
        </div>

        <div class='card-body'>
          <div class='header-row'>
            <div class='header-text'>
              <h1 class='class-name'>{{this.safeName}}</h1>
              {{#if @model.subject}}
                <p class='subject'>{{@model.subject}}</p>
              {{/if}}
            </div>
          </div>

          <div class='instructor-row'>
            <div class='instructor-avatar'>
              <img
                src={{this.safeAvatar}}
                alt='{{this.safeInstructor}}'
              />
            </div>
            <div class='instructor-info'>
              <span class='instructor-label'>Instructor</span>
              <span class='instructor-name'>{{this.safeInstructor}}</span>
            </div>
          </div>

          <div class='details-grid'>
            {{#if @model.schedule}}
              <div class='detail-item'>
                <span class='detail-icon'>
                  <svg width='16' height='16' viewBox='0 0 24 24' fill='none' stroke='currentColor' stroke-width='2'>
                    <circle cx='12' cy='12' r='10' />
                    <polyline points='12 6 12 12 16 14' />
                  </svg>
                </span>
                <div class='detail-content'>
                  <span class='detail-label'>Schedule</span>
                  <span class='detail-value'>{{@model.schedule}}</span>
                </div>
              </div>
            {{/if}}

            {{#if @model.meetingLink}}
              <div class='detail-item'>
                <span class='detail-icon'>
                  <svg width='16' height='16' viewBox='0 0 24 24' fill='none' stroke='currentColor' stroke-width='2'>
                    <path d='M15 10l5-5m0 0h-4m4 0v4' />
                    <path d='M20 14v5a2 2 0 01-2 2H6a2 2 0 01-2-2V6a2 2 0 012-2h5' />
                  </svg>
                </span>
                <div class='detail-content'>
                  <span class='detail-label'>Meeting Link</span>
                  <a class='meeting-link' href={{@model.meetingLink}} target='_blank' rel='noopener noreferrer'>Join Classroom</a>
                </div>
              </div>
            {{/if}}

            {{#if @model.capacity}}
              <div class='detail-item'>
                <span class='detail-icon'>
                  <svg width='16' height='16' viewBox='0 0 24 24' fill='none' stroke='currentColor' stroke-width='2'>
                    <path d='M17 21v-2a4 4 0 00-4-4H5a4 4 0 00-4 4v2' />
                    <circle cx='9' cy='7' r='4' />
                    <path d='M23 21v-2a4 4 0 00-3-3.87' />
                    <path d='M16 3.13a4 4 0 010 7.75' />
                  </svg>
                </span>
                <div class='detail-content'>
                  <span class='detail-label'>Enrollment</span>
                  <span class='detail-value'>{{@model.enrolled}} / {{@model.capacity}} students</span>
                  <div class='progress-bar'>
                    <div class='progress-fill' style='width: {{this.enrollmentPercent}}%'></div>
                  </div>
                </div>
              </div>
            {{/if}}
          </div>

          {{#if @model.description}}
            <section class='description-section'>
              <h2 class='section-title'>About This Course</h2>
              <div class='description-content'><@fields.description /></div>
            </section>
          {{/if}}
        </div>
      </article>

      <style scoped>
        .classroom-card {
          width: 100%;
          max-width: 52rem;
          margin: 0 auto;
          background-color: var(--card);
          color: var(--card-foreground);
          border-radius: var(--boxel-border-radius-lg);
          overflow: hidden;
        }

        .banner {
          height: 12rem;
          background-size: cover;
          background-position: center;
          position: relative;
        }

        .banner-overlay {
          position: absolute;
          inset: 0;
          background: linear-gradient(to bottom, rgba(0,0,0,0.1), rgba(0,0,0,0.4));
          display: flex;
          align-items: flex-end;
          justify-content: flex-end;
          padding: var(--boxel-sp);
        }

        .status-badge {
          padding: 0.3rem 0.8rem;
          border-radius: var(--boxel-border-radius);
          color: white;
          font-weight: 700;
          font-size: var(--boxel-font-size-sm);
          text-transform: uppercase;
          letter-spacing: 0.05em;
        }

        .card-body {
          padding: var(--boxel-sp-xl);
          display: flex;
          flex-direction: column;
          gap: var(--boxel-sp-lg);
        }

        .header-row {
          display: flex;
          align-items: center;
          gap: var(--boxel-sp-lg);
        }

        .class-name {
          font-size: 1.75rem;
          font-weight: 800;
          margin: 0;
          color: var(--card-foreground);
        }

        .subject {
          font-size: var(--boxel-font-size-lg);
          color: var(--primary);
          margin: 0;
          font-weight: 600;
        }

        .instructor-row {
          display: flex;
          align-items: center;
          gap: var(--boxel-sp);
          padding: var(--boxel-sp);
          background: var(--muted);
          border-radius: var(--boxel-border-radius);
        }

        .instructor-avatar {
          width: 3.5rem;
          height: 3.5rem;
          border-radius: 50%;
          overflow: hidden;
          border: 3px solid var(--primary);
          flex-shrink: 0;
        }

        .instructor-avatar img {
          width: 100%;
          height: 100%;
          object-fit: cover;
        }

        .instructor-info {
          display: flex;
          flex-direction: column;
        }

        .instructor-label {
          font-size: var(--boxel-font-size-xs);
          color: var(--muted-foreground);
          text-transform: uppercase;
          letter-spacing: 0.05em;
          font-weight: 600;
        }

        .instructor-name {
          font-size: var(--boxel-font-size-lg);
          font-weight: 700;
          color: var(--card-foreground);
        }

        .details-grid {
          display: flex;
          flex-direction: column;
          gap: var(--boxel-sp);
        }

        .detail-item {
          display: flex;
          align-items: flex-start;
          gap: var(--boxel-sp);
          padding: var(--boxel-sp-sm) 0;
        }

        .detail-icon {
          color: var(--primary);
          flex-shrink: 0;
          margin-top: 0.15rem;
        }

        .detail-content {
          display: flex;
          flex-direction: column;
          gap: 0.2rem;
          flex: 1;
        }

        .detail-label {
          font-size: var(--boxel-font-size-xs);
          color: var(--muted-foreground);
          text-transform: uppercase;
          letter-spacing: 0.05em;
          font-weight: 600;
        }

        .detail-value {
          font-size: var(--boxel-font-size-sm);
          color: var(--card-foreground);
          font-weight: 500;
        }

        .meeting-link {
          color: var(--primary);
          font-weight: 600;
          text-decoration: none;
          font-size: var(--boxel-font-size-sm);
        }

        .meeting-link:hover {
          text-decoration: underline;
        }

        .progress-bar {
          width: 100%;
          height: 0.5rem;
          background: var(--border);
          border-radius: 1rem;
          overflow: hidden;
          margin-top: 0.25rem;
        }

        .progress-fill {
          height: 100%;
          background: var(--primary);
          border-radius: 1rem;
          transition: width 0.3s ease;
        }

        .description-section {
          padding-top: var(--boxel-sp-lg);
          border-top: 1px solid var(--border);
        }

        .section-title {
          font-size: var(--boxel-font-size-lg);
          font-weight: 700;
          margin: 0 0 var(--boxel-sp-sm) 0;
        }

        .description-content {
          font-size: var(--boxel-font-size-sm);
          line-height: 1.7;
        }
      </style>
    </template>
  };

  static embedded = class Embedded extends Component<typeof Classroom> {
    get safeName() {
      return this.args.model?.className ?? 'Untitled Classroom';
    }

    get safeStatus() {
      return this.args.model?.status ?? 'Upcoming';
    }

    get statusColor() {
      switch (this.safeStatus) {
        case 'Active':
          return '#10B981';
        case 'Upcoming':
          return '#3B82F6';
        case 'Completed':
          return '#6366F1';
        default:
          return '#9CA3AF';
      }
    }

    <template>
      <div class='embedded-card'>
        <div class='embedded-info'>
          <div class='embedded-name'>{{this.safeName}}</div>
          {{#if @model.subject}}
            <div class='embedded-subject'>{{@model.subject}}</div>
          {{/if}}
          {{#if @model.instructor}}
            <div class='embedded-instructor'>{{@model.instructor}}</div>
          {{/if}}
        </div>
        <div
          class='status-dot'
          style='background-color: {{this.statusColor}}'
        >
          {{this.safeStatus}}
        </div>
      </div>

      <style scoped>
        .embedded-card {
          display: flex;
          align-items: center;
          justify-content: space-between;
          gap: var(--boxel-sp-sm);
          padding: var(--boxel-sp);
          background-color: var(--card);
          border: 1px solid var(--border);
          border-radius: var(--boxel-border-radius);
          height: 100%;
        }

        .embedded-info {
          display: flex;
          flex-direction: column;
          gap: 0.125rem;
          min-width: 0;
        }

        .embedded-name {
          font-weight: 700;
          font-size: var(--boxel-font-size);
          color: var(--card-foreground);
        }

        .embedded-subject {
          font-size: var(--boxel-font-size-xs);
          color: var(--primary);
          font-weight: 600;
        }

        .embedded-instructor {
          font-size: var(--boxel-font-size-xs);
          color: var(--muted-foreground);
        }

        .status-dot {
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

  static fitted = class Fitted extends Component<typeof Classroom> {
    get safeName() {
      return this.args.model?.className ?? 'Untitled';
    }

    get safeBanner() {
      return (
        this.args.model?.bannerUrl ??
        'https://images.unsplash.com/photo-1524178232363-1fb2b075b655?w=400&h=200&fit=crop'
      );
    }

    <template>
      <div class='fitted-container'>
        <div class='tile' style='background-image: url({{this.safeBanner}})'>
          <div class='tile-overlay'>
            <div class='tile-name'>{{this.safeName}}</div>
            {{#if @model.subject}}
              <div class='tile-subject'>{{@model.subject}}</div>
            {{/if}}
          </div>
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
          align-items: flex-end;
          height: 100%;
          background-size: cover;
          background-position: center;
          border-radius: var(--boxel-border-radius);
          overflow: hidden;
        }

        .tile-overlay {
          width: 100%;
          padding: var(--boxel-sp);
          background: linear-gradient(to top, rgba(0,0,0,0.7), transparent);
          color: white;
        }

        .tile-name {
          font-weight: 700;
          font-size: var(--boxel-font-size);
        }

        .tile-subject {
          font-size: var(--boxel-font-size-xs);
          opacity: 0.85;
        }
      </style>
    </template>
  };
}
