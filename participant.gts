import {
  CardDef,
  field,
  contains,
  Component,
} from 'https://cardstack.com/base/card-api';
import StringField from 'https://cardstack.com/base/string';
import enumField from 'https://cardstack.com/base/enum';
import UserIcon from '@cardstack/boxel-icons/user';

const RoleField = enumField(StringField, {
  options: ['Student', 'Instructor', 'Teaching Assistant', 'Guest'],
});

const PresenceField = enumField(StringField, {
  options: ['Online', 'Away', 'Offline'],
});

export class Participant extends CardDef {
  static displayName = 'Participant';
  static icon = UserIcon;

  @field participantName = contains(StringField);
  @field email = contains(StringField);
  @field avatar = contains(StringField);
  @field role = contains(RoleField);
  @field presence = contains(PresenceField);
  @field bio = contains(StringField);

  @field title = contains(StringField, {
    computeVia: function (this: Participant) {
      return this.participantName ?? 'Unknown Participant';
    },
  });

  static isolated = class Isolated extends Component<typeof Participant> {
    get safeName() {
      return this.args.model?.participantName ?? 'Unknown Participant';
    }

    get safeAvatar() {
      return (
        this.args.model?.avatar ??
        'https://via.placeholder.com/200x200/4F46E5/FFFFFF?text=?'
      );
    }

    get safeRole() {
      return this.args.model?.role ?? 'Student';
    }

    get safePresence() {
      return this.args.model?.presence ?? 'Offline';
    }

    get presenceColor() {
      switch (this.safePresence) {
        case 'Online':
          return '#10B981';
        case 'Away':
          return '#F59E0B';
        case 'Offline':
          return '#9CA3AF';
        default:
          return '#9CA3AF';
      }
    }

    get roleColor() {
      switch (this.safeRole) {
        case 'Instructor':
          return '#7C3AED';
        case 'Teaching Assistant':
          return '#2563EB';
        case 'Student':
          return '#059669';
        case 'Guest':
          return '#9CA3AF';
        default:
          return '#9CA3AF';
      }
    }

    <template>
      <article class='participant-card'>
        <div class='profile-section'>
          <div class='avatar-wrapper'>
            <img src={{this.safeAvatar}} alt='{{this.safeName}}' />
            <div
              class='presence-dot'
              style='background-color: {{this.presenceColor}}'
            ></div>
          </div>

          <h1 class='participant-name'>{{this.safeName}}</h1>

          <div class='badges'>
            <span
              class='role-badge'
              style='background-color: {{this.roleColor}}'
            >
              {{this.safeRole}}
            </span>
            <span class='presence-badge'>
              <span
                class='presence-indicator'
                style='background-color: {{this.presenceColor}}'
              ></span>
              {{this.safePresence}}
            </span>
          </div>
        </div>

        <div class='details-section'>
          {{#if @model.email}}
            <div class='detail-row'>
              <span class='detail-icon'>
                <svg width='16' height='16' viewBox='0 0 24 24' fill='none' stroke='currentColor' stroke-width='2'>
                  <path d='M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z' />
                  <polyline points='22,6 12,13 2,6' />
                </svg>
              </span>
              <span class='detail-value'>{{@model.email}}</span>
            </div>
          {{/if}}

          {{#if @model.bio}}
            <div class='bio-section'>
              <h3 class='bio-label'>About</h3>
              <p class='bio-text'>{{@model.bio}}</p>
            </div>
          {{/if}}
        </div>
      </article>

      <style scoped>
        .participant-card {
          width: 100%;
          max-width: 32rem;
          margin: 0 auto;
          padding: var(--boxel-sp-xl);
          display: flex;
          flex-direction: column;
          gap: var(--boxel-sp-lg);
          background-color: var(--card);
          color: var(--card-foreground);
          border-radius: var(--boxel-border-radius-lg);
        }

        .profile-section {
          display: flex;
          flex-direction: column;
          align-items: center;
          gap: var(--boxel-sp);
          text-align: center;
        }

        .avatar-wrapper {
          position: relative;
          width: 8rem;
          height: 8rem;
        }

        .avatar-wrapper img {
          width: 100%;
          height: 100%;
          border-radius: 50%;
          object-fit: cover;
          border: 4px solid var(--border);
        }

        .presence-dot {
          position: absolute;
          bottom: 0.4rem;
          right: 0.4rem;
          width: 1.25rem;
          height: 1.25rem;
          border-radius: 50%;
          border: 3px solid var(--card);
        }

        .participant-name {
          font-size: var(--boxel-font-size-2xl);
          font-weight: 700;
          margin: 0;
        }

        .badges {
          display: flex;
          gap: var(--boxel-sp-xs);
        }

        .role-badge {
          padding: 0.25rem 0.75rem;
          border-radius: 1rem;
          color: white;
          font-weight: 600;
          font-size: var(--boxel-font-size-xs);
        }

        .presence-badge {
          display: inline-flex;
          align-items: center;
          gap: 0.3rem;
          padding: 0.25rem 0.75rem;
          border-radius: 1rem;
          background: var(--muted);
          color: var(--muted-foreground);
          font-size: var(--boxel-font-size-xs);
          font-weight: 600;
        }

        .presence-indicator {
          width: 0.5rem;
          height: 0.5rem;
          border-radius: 50%;
        }

        .details-section {
          display: flex;
          flex-direction: column;
          gap: var(--boxel-sp);
          padding-top: var(--boxel-sp);
          border-top: 1px solid var(--border);
        }

        .detail-row {
          display: flex;
          align-items: center;
          gap: var(--boxel-sp-sm);
        }

        .detail-icon {
          color: var(--muted-foreground);
        }

        .detail-value {
          font-size: var(--boxel-font-size-sm);
          color: var(--card-foreground);
        }

        .bio-section {
          display: flex;
          flex-direction: column;
          gap: var(--boxel-sp-xs);
        }

        .bio-label {
          font-size: var(--boxel-font-size-sm);
          font-weight: 600;
          margin: 0;
          color: var(--muted-foreground);
          text-transform: uppercase;
          letter-spacing: 0.05em;
        }

        .bio-text {
          font-size: var(--boxel-font-size-sm);
          line-height: 1.6;
          margin: 0;
          color: var(--card-foreground);
        }
      </style>
    </template>
  };

  static embedded = class Embedded extends Component<typeof Participant> {
    get safeName() {
      return this.args.model?.participantName ?? 'Unknown';
    }

    get safeAvatar() {
      return (
        this.args.model?.avatar ??
        'https://via.placeholder.com/40x40/4F46E5/FFFFFF?text=?'
      );
    }

    get safePresence() {
      return this.args.model?.presence ?? 'Offline';
    }

    get presenceColor() {
      switch (this.safePresence) {
        case 'Online':
          return '#10B981';
        case 'Away':
          return '#F59E0B';
        default:
          return '#9CA3AF';
      }
    }

    <template>
      <div class='embedded-participant'>
        <div class='avatar-small-wrapper'>
          <img src={{this.safeAvatar}} alt='{{this.safeName}}' />
          <span
            class='dot'
            style='background-color: {{this.presenceColor}}'
          ></span>
        </div>
        <div class='participant-info'>
          <div class='name'>{{this.safeName}}</div>
          {{#if @model.role}}
            <div class='role'>{{@model.role}}</div>
          {{/if}}
        </div>
      </div>

      <style scoped>
        .embedded-participant {
          display: flex;
          align-items: center;
          gap: var(--boxel-sp-sm);
          padding: var(--boxel-sp-sm);
          background-color: var(--card);
          border: 1px solid var(--border);
          border-radius: var(--boxel-border-radius);
          height: 100%;
        }

        .avatar-small-wrapper {
          position: relative;
          flex-shrink: 0;
          width: 2.5rem;
          height: 2.5rem;
        }

        .avatar-small-wrapper img {
          width: 100%;
          height: 100%;
          border-radius: 50%;
          object-fit: cover;
        }

        .dot {
          position: absolute;
          bottom: 0;
          right: 0;
          width: 0.7rem;
          height: 0.7rem;
          border-radius: 50%;
          border: 2px solid var(--card);
        }

        .participant-info {
          min-width: 0;
        }

        .name {
          font-weight: 700;
          font-size: var(--boxel-font-size-sm);
          color: var(--card-foreground);
          overflow: hidden;
          text-overflow: ellipsis;
          white-space: nowrap;
        }

        .role {
          font-size: var(--boxel-font-size-xs);
          color: var(--muted-foreground);
        }
      </style>
    </template>
  };

  static fitted = class Fitted extends Component<typeof Participant> {
    get safeName() {
      return this.args.model?.participantName ?? 'Unknown';
    }

    get safeAvatar() {
      return (
        this.args.model?.avatar ??
        'https://via.placeholder.com/60x60/4F46E5/FFFFFF?text=?'
      );
    }

    get presenceColor() {
      switch (this.args.model?.presence) {
        case 'Online':
          return '#10B981';
        case 'Away':
          return '#F59E0B';
        default:
          return '#9CA3AF';
      }
    }

    <template>
      <div class='fitted-container'>
        <div class='tile'>
          <div class='avatar-fitted-wrapper'>
            <img src={{this.safeAvatar}} alt='{{this.safeName}}' />
            <span
              class='dot'
              style='background-color: {{this.presenceColor}}'
            ></span>
          </div>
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
        }

        .avatar-fitted-wrapper {
          position: relative;
          width: 3.5rem;
          height: 3.5rem;
        }

        .avatar-fitted-wrapper img {
          width: 100%;
          height: 100%;
          border-radius: 50%;
          object-fit: cover;
        }

        .dot {
          position: absolute;
          bottom: 0;
          right: 0;
          width: 0.75rem;
          height: 0.75rem;
          border-radius: 50%;
          border: 2px solid var(--card);
        }

        .fitted-name {
          font-weight: 700;
          font-size: var(--boxel-font-size-sm);
          color: var(--card-foreground);
          text-align: center;
        }
      </style>
    </template>
  };
}
