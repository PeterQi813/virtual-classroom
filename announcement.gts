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
import MegaphoneIcon from '@cardstack/boxel-icons/megaphone';

const PriorityField = enumField(StringField, {
  options: ['Normal', 'Important', 'Urgent'],
});

export class Announcement extends CardDef {
  static displayName = 'Announcement';
  static icon = MegaphoneIcon;

  @field headline = contains(StringField);
  @field author = contains(StringField);
  @field date = contains(DateField);
  @field priority = contains(PriorityField);
  @field body = contains(MarkdownField);

  @field title = contains(StringField, {
    computeVia: function (this: Announcement) {
      return this.headline ?? 'Untitled Announcement';
    },
  });

  static isolated = class Isolated extends Component<typeof Announcement> {
    get safeHeadline() {
      return this.args.model?.headline ?? 'Untitled Announcement';
    }

    get safePriority() {
      return this.args.model?.priority ?? 'Normal';
    }

    get priorityColor() {
      switch (this.safePriority) {
        case 'Urgent':
          return '#EF4444';
        case 'Important':
          return '#F59E0B';
        default:
          return '#3B82F6';
      }
    }

    get priorityIcon() {
      switch (this.safePriority) {
        case 'Urgent':
          return '!!';
        case 'Important':
          return '!';
        default:
          return 'i';
      }
    }

    <template>
      <article class='announcement-card'>
        <header class='announcement-header'>
          <div class='priority-row'>
            <span
              class='priority-badge'
              style='background-color: {{this.priorityColor}}'
            >
              {{this.priorityIcon}} {{this.safePriority}}
            </span>
          </div>

          <h1 class='headline'>{{this.safeHeadline}}</h1>

          <div class='meta-row'>
            {{#if @model.author}}
              <span class='meta-item'>
                <svg width='14' height='14' viewBox='0 0 24 24' fill='none' stroke='currentColor' stroke-width='2'>
                  <path d='M20 21v-2a4 4 0 00-4-4H8a4 4 0 00-4 4v2' />
                  <circle cx='12' cy='7' r='4' />
                </svg>
                {{@model.author}}
              </span>
            {{/if}}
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
          </div>
        </header>

        {{#if @model.body}}
          <div class='announcement-body'><@fields.body /></div>
        {{/if}}
      </article>

      <style scoped>
        .announcement-card {
          width: 100%;
          max-width: 48rem;
          margin: 0 auto;
          padding: var(--boxel-sp-xl);
          display: flex;
          flex-direction: column;
          gap: var(--boxel-sp-lg);
          background-color: var(--card);
          color: var(--card-foreground);
          border-radius: var(--boxel-border-radius-lg);
        }

        .announcement-header {
          display: flex;
          flex-direction: column;
          gap: var(--boxel-sp-sm);
          padding-bottom: var(--boxel-sp);
          border-bottom: 2px solid var(--border);
        }

        .priority-badge {
          display: inline-flex;
          align-items: center;
          gap: 0.3rem;
          padding: 0.25rem 0.7rem;
          border-radius: 1rem;
          color: white;
          font-weight: 700;
          font-size: var(--boxel-font-size-xs);
          text-transform: uppercase;
          letter-spacing: 0.05em;
        }

        .headline {
          font-size: 1.5rem;
          font-weight: 800;
          margin: 0;
          line-height: 1.3;
        }

        .meta-row {
          display: flex;
          align-items: center;
          gap: var(--boxel-sp);
          flex-wrap: wrap;
        }

        .meta-item {
          display: inline-flex;
          align-items: center;
          gap: 0.3rem;
          font-size: var(--boxel-font-size-sm);
          color: var(--muted-foreground);
        }

        .announcement-body {
          font-size: var(--boxel-font-size-sm);
          line-height: 1.7;
        }
      </style>
    </template>
  };

  static embedded = class Embedded extends Component<typeof Announcement> {
    get safeHeadline() {
      return this.args.model?.headline ?? 'Untitled';
    }

    get safePriority() {
      return this.args.model?.priority ?? 'Normal';
    }

    get priorityColor() {
      switch (this.safePriority) {
        case 'Urgent':
          return '#EF4444';
        case 'Important':
          return '#F59E0B';
        default:
          return '#3B82F6';
      }
    }

    <template>
      <div class='embedded-announcement'>
        <span
          class='priority-dot'
          style='background-color: {{this.priorityColor}}'
        ></span>
        <div class='announcement-info'>
          <div class='announcement-headline'>{{this.safeHeadline}}</div>
          {{#if @model.author}}
            <div class='announcement-author'>{{@model.author}}</div>
          {{/if}}
        </div>
      </div>

      <style scoped>
        .embedded-announcement {
          display: flex;
          align-items: center;
          gap: var(--boxel-sp-sm);
          padding: var(--boxel-sp-sm) var(--boxel-sp);
          background-color: var(--card);
          border: 1px solid var(--border);
          border-radius: var(--boxel-border-radius);
          height: 100%;
        }

        .priority-dot {
          flex-shrink: 0;
          width: 0.6rem;
          height: 0.6rem;
          border-radius: 50%;
        }

        .announcement-info {
          min-width: 0;
        }

        .announcement-headline {
          font-weight: 700;
          font-size: var(--boxel-font-size-sm);
          overflow: hidden;
          text-overflow: ellipsis;
          white-space: nowrap;
        }

        .announcement-author {
          font-size: var(--boxel-font-size-xs);
          color: var(--muted-foreground);
        }
      </style>
    </template>
  };

  static fitted = class Fitted extends Component<typeof Announcement> {
    get safeHeadline() {
      return this.args.model?.headline ?? 'Announcement';
    }

    get priorityColor() {
      switch (this.args.model?.priority) {
        case 'Urgent':
          return '#EF4444';
        case 'Important':
          return '#F59E0B';
        default:
          return '#3B82F6';
      }
    }

    <template>
      <div class='fitted-container'>
        <div class='tile'>
          <div
            class='priority-stripe'
            style='background-color: {{this.priorityColor}}'
          ></div>
          <div class='fitted-content'>
            <svg width='20' height='20' viewBox='0 0 24 24' fill='none' stroke='currentColor' stroke-width='2' class='icon'>
              <path d='M21 15a2 2 0 01-2 2H7l-4 4V5a2 2 0 012-2h14a2 2 0 012 2z' />
            </svg>
            <div class='fitted-headline'>{{this.safeHeadline}}</div>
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
          height: 100%;
          background-color: var(--card);
          border: 1px solid var(--border);
          border-radius: var(--boxel-border-radius);
          overflow: hidden;
        }

        .priority-stripe {
          width: 0.35rem;
          flex-shrink: 0;
        }

        .fitted-content {
          display: flex;
          flex-direction: column;
          align-items: center;
          justify-content: center;
          gap: var(--boxel-sp-xs);
          padding: var(--boxel-sp);
          flex: 1;
          text-align: center;
        }

        .icon {
          color: var(--muted-foreground);
        }

        .fitted-headline {
          font-weight: 700;
          font-size: var(--boxel-font-size-sm);
          color: var(--card-foreground);
          overflow: hidden;
          text-overflow: ellipsis;
          display: -webkit-box;
          -webkit-line-clamp: 2;
          -webkit-box-orient: vertical;
        }
      </style>
    </template>
  };
}
