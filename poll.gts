import {
  CardDef,
  field,
  contains,
  Component,
} from 'https://cardstack.com/base/card-api';
import StringField from 'https://cardstack.com/base/string';
import NumberField from 'https://cardstack.com/base/number';
import enumField from 'https://cardstack.com/base/enum';
import ChartBarIcon from '@cardstack/boxel-icons/chart-bar';

const PollStatusField = enumField(StringField, {
  options: ['Draft', 'Live', 'Closed'],
});

export class Poll extends CardDef {
  static displayName = 'Poll';
  static icon = ChartBarIcon;

  @field question = contains(StringField);
  @field optionA = contains(StringField);
  @field optionB = contains(StringField);
  @field optionC = contains(StringField);
  @field optionD = contains(StringField);
  @field votesA = contains(NumberField);
  @field votesB = contains(NumberField);
  @field votesC = contains(NumberField);
  @field votesD = contains(NumberField);
  @field status = contains(PollStatusField);

  @field title = contains(StringField, {
    computeVia: function (this: Poll) {
      return this.question ?? 'Untitled Poll';
    },
  });

  static isolated = class Isolated extends Component<typeof Poll> {
    get safeQuestion() {
      return this.args.model?.question ?? 'No question set';
    }

    get safeStatus() {
      return this.args.model?.status ?? 'Draft';
    }

    get statusColor() {
      switch (this.safeStatus) {
        case 'Live':
          return '#10B981';
        case 'Closed':
          return '#6366F1';
        default:
          return '#9CA3AF';
      }
    }

    get totalVotes() {
      return (
        (this.args.model?.votesA ?? 0) +
        (this.args.model?.votesB ?? 0) +
        (this.args.model?.votesC ?? 0) +
        (this.args.model?.votesD ?? 0)
      );
    }

    get options() {
      const total = this.totalVotes || 1;
      const result = [];

      const colors = ['#3B82F6', '#10B981', '#F59E0B', '#EF4444'];
      const labels = ['A', 'B', 'C', 'D'];
      const texts = [
        this.args.model?.optionA,
        this.args.model?.optionB,
        this.args.model?.optionC,
        this.args.model?.optionD,
      ];
      const votes = [
        this.args.model?.votesA ?? 0,
        this.args.model?.votesB ?? 0,
        this.args.model?.votesC ?? 0,
        this.args.model?.votesD ?? 0,
      ];

      for (let i = 0; i < 4; i++) {
        if (texts[i]) {
          result.push({
            label: labels[i],
            text: texts[i],
            votes: votes[i],
            percent: Math.round((votes[i] / total) * 100),
            color: colors[i],
          });
        }
      }
      return result;
    }

    get maxVoteOption() {
      let max = 0;
      let maxLabel = '';
      for (const opt of this.options) {
        if (opt.votes > max) {
          max = opt.votes;
          maxLabel = opt.label;
        }
      }
      return maxLabel;
    }

    <template>
      <article class='poll-card'>
        <header class='poll-header'>
          <div class='poll-status-row'>
            <div
              class='status-badge'
              style='background-color: {{this.statusColor}}'
            >
              {{#if (this.safeStatus)}}
                {{this.safeStatus}}
              {{/if}}
            </div>
            <span class='total-votes'>{{this.totalVotes}} votes</span>
          </div>
          <h1 class='poll-question'>{{this.safeQuestion}}</h1>
        </header>

        <div class='results-section'>
          {{#each this.options as |opt|}}
            <div class='result-row'>
              <div class='result-header'>
                <span class='option-label' style='background-color: {{opt.color}}'>{{opt.label}}</span>
                <span class='option-text'>{{opt.text}}</span>
                <span class='option-percent'>{{opt.percent}}%</span>
              </div>
              <div class='bar-track'>
                <div
                  class='bar-fill'
                  style='width: {{opt.percent}}%; background-color: {{opt.color}}'
                ></div>
              </div>
              <div class='vote-count'>{{opt.votes}} votes</div>
            </div>
          {{/each}}
        </div>
      </article>

      <style scoped>
        .poll-card {
          width: 100%;
          max-width: 40rem;
          margin: 0 auto;
          padding: var(--boxel-sp-xl);
          display: flex;
          flex-direction: column;
          gap: var(--boxel-sp-lg);
          background-color: var(--card);
          color: var(--card-foreground);
          border-radius: var(--boxel-border-radius-lg);
        }

        .poll-header {
          display: flex;
          flex-direction: column;
          gap: var(--boxel-sp-sm);
          padding-bottom: var(--boxel-sp);
          border-bottom: 2px solid var(--border);
        }

        .poll-status-row {
          display: flex;
          align-items: center;
          justify-content: space-between;
        }

        .status-badge {
          padding: 0.2rem 0.6rem;
          border-radius: var(--boxel-border-radius-sm);
          color: white;
          font-weight: 700;
          font-size: var(--boxel-font-size-xs);
          text-transform: uppercase;
          letter-spacing: 0.05em;
        }

        .total-votes {
          font-size: var(--boxel-font-size-sm);
          color: var(--muted-foreground);
          font-weight: 500;
        }

        .poll-question {
          font-size: var(--boxel-font-size-xl);
          font-weight: 700;
          margin: 0;
          line-height: 1.3;
        }

        .results-section {
          display: flex;
          flex-direction: column;
          gap: var(--boxel-sp);
        }

        .result-row {
          display: flex;
          flex-direction: column;
          gap: 0.3rem;
        }

        .result-header {
          display: flex;
          align-items: center;
          gap: var(--boxel-sp-sm);
        }

        .option-label {
          flex-shrink: 0;
          width: 1.75rem;
          height: 1.75rem;
          display: flex;
          align-items: center;
          justify-content: center;
          border-radius: var(--boxel-border-radius-sm);
          color: white;
          font-weight: 800;
          font-size: var(--boxel-font-size-sm);
        }

        .option-text {
          flex: 1;
          font-size: var(--boxel-font-size-sm);
          font-weight: 500;
          color: var(--card-foreground);
        }

        .option-percent {
          font-weight: 700;
          font-size: var(--boxel-font-size);
          color: var(--card-foreground);
        }

        .bar-track {
          width: 100%;
          height: 0.75rem;
          background: var(--muted);
          border-radius: 1rem;
          overflow: hidden;
        }

        .bar-fill {
          height: 100%;
          border-radius: 1rem;
          transition: width 0.5s ease;
          min-width: 0.25rem;
        }

        .vote-count {
          font-size: var(--boxel-font-size-xs);
          color: var(--muted-foreground);
          padding-left: 2.25rem;
        }
      </style>
    </template>
  };

  static embedded = class Embedded extends Component<typeof Poll> {
    get safeQuestion() {
      return this.args.model?.question ?? 'No question';
    }

    get safeStatus() {
      return this.args.model?.status ?? 'Draft';
    }

    get statusColor() {
      switch (this.safeStatus) {
        case 'Live':
          return '#10B981';
        case 'Closed':
          return '#6366F1';
        default:
          return '#9CA3AF';
      }
    }

    get totalVotes() {
      return (
        (this.args.model?.votesA ?? 0) +
        (this.args.model?.votesB ?? 0) +
        (this.args.model?.votesC ?? 0) +
        (this.args.model?.votesD ?? 0)
      );
    }

    <template>
      <div class='embedded-poll'>
        <div class='poll-info'>
          <div class='poll-question'>{{this.safeQuestion}}</div>
          <div class='poll-meta'>{{this.totalVotes}} votes</div>
        </div>
        <div
          class='poll-badge'
          style='background-color: {{this.statusColor}}'
        >
          {{this.safeStatus}}
        </div>
      </div>

      <style scoped>
        .embedded-poll {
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

        .poll-info {
          min-width: 0;
        }

        .poll-question {
          font-weight: 700;
          font-size: var(--boxel-font-size-sm);
          overflow: hidden;
          text-overflow: ellipsis;
          white-space: nowrap;
        }

        .poll-meta {
          font-size: var(--boxel-font-size-xs);
          color: var(--muted-foreground);
        }

        .poll-badge {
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

  static fitted = class Fitted extends Component<typeof Poll> {
    get safeQuestion() {
      return this.args.model?.question ?? 'Poll';
    }

    get totalVotes() {
      return (
        (this.args.model?.votesA ?? 0) +
        (this.args.model?.votesB ?? 0) +
        (this.args.model?.votesC ?? 0) +
        (this.args.model?.votesD ?? 0)
      );
    }

    <template>
      <div class='fitted-container'>
        <div class='tile'>
          <svg width='24' height='24' viewBox='0 0 24 24' fill='none' stroke='currentColor' stroke-width='2' class='icon'>
            <line x1='18' y1='20' x2='18' y2='10' />
            <line x1='12' y1='20' x2='12' y2='4' />
            <line x1='6' y1='20' x2='6' y2='14' />
          </svg>
          <div class='fitted-question'>{{this.safeQuestion}}</div>
          <div class='fitted-votes'>{{this.totalVotes}} votes</div>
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

        .icon {
          color: var(--primary);
        }

        .fitted-question {
          font-weight: 700;
          font-size: var(--boxel-font-size-sm);
          color: var(--card-foreground);
          overflow: hidden;
          text-overflow: ellipsis;
          display: -webkit-box;
          -webkit-line-clamp: 2;
          -webkit-box-orient: vertical;
        }

        .fitted-votes {
          font-size: var(--boxel-font-size-xs);
          color: var(--muted-foreground);
        }
      </style>
    </template>
  };
}
