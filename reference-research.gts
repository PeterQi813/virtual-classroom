import {
  CardDef,
  field,
  contains,
  Component,
} from 'https://cardstack.com/base/card-api';
import StringField from 'https://cardstack.com/base/string';
import MarkdownField from 'https://cardstack.com/base/markdown';
import NumberField from 'https://cardstack.com/base/number';
import SearchIcon from '@cardstack/boxel-icons/search';

export class ReferenceResearch extends CardDef {
  static displayName = 'Reference Research';
  static icon = SearchIcon;

  @field productName = contains(StringField);
  @field tagline = contains(StringField);
  @field githubUrl = contains(StringField);
  @field stars = contains(StringField);
  @field license = contains(StringField);
  @field primaryLanguage = contains(StringField);
  @field logoUrl = contains(StringField);
  @field keyFeatures = contains(MarkdownField);
  @field techStack = contains(MarkdownField);
  @field architectureNotes = contains(MarkdownField);
  @field promptNotes = contains(MarkdownField);

  @field title = contains(StringField, {
    computeVia: function (this: ReferenceResearch) {
      return this.productName ?? 'Untitled Reference';
    },
  });

  static isolated = class Isolated extends Component<typeof ReferenceResearch> {
    get safeName() {
      return this.args.model?.productName ?? 'Untitled Reference';
    }

    get safeLogo() {
      return (
        this.args.model?.logoUrl ??
        'https://via.placeholder.com/80x80/4F46E5/FFFFFF?text=?'
      );
    }

    <template>
      <article class='reference-card'>
        <header class='card-header'>
          <div class='logo-container'>
            <img src={{this.safeLogo}} alt='{{this.safeName}} logo' />
          </div>
          <div class='header-info'>
            <h1 class='product-name'>{{this.safeName}}</h1>
            {{#if @model.tagline}}
              <p class='tagline'>{{@model.tagline}}</p>
            {{/if}}
            <div class='meta-row'>
              {{#if @model.stars}}
                <span class='meta-badge stars-badge'>{{@model.stars}}</span>
              {{/if}}
              {{#if @model.primaryLanguage}}
                <span class='meta-badge lang-badge'>{{@model.primaryLanguage}}</span>
              {{/if}}
              {{#if @model.license}}
                <span class='meta-badge license-badge'>{{@model.license}}</span>
              {{/if}}
            </div>
          </div>
        </header>

        {{#if @model.githubUrl}}
          <div class='url-row'>
            <a class='github-link' href={{@model.githubUrl}} target='_blank' rel='noopener noreferrer'>
              {{@model.githubUrl}}
            </a>
          </div>
        {{/if}}

        <section class='content-section'>
          <h2 class='section-heading'>Key Features</h2>
          <div class='markdown-content'><@fields.keyFeatures /></div>
        </section>

        <section class='content-section'>
          <h2 class='section-heading'>Tech Stack</h2>
          <div class='markdown-content'><@fields.techStack /></div>
        </section>

        <section class='content-section'>
          <h2 class='section-heading'>Architecture Notes</h2>
          <div class='markdown-content'><@fields.architectureNotes /></div>
        </section>

        <section class='content-section prompt-section'>
          <h2 class='section-heading'>Prompt Notes</h2>
          <div class='markdown-content'><@fields.promptNotes /></div>
        </section>
      </article>

      <style scoped>
        .reference-card {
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

        .card-header {
          display: flex;
          align-items: center;
          gap: var(--boxel-sp-lg);
          padding-bottom: var(--boxel-sp-lg);
          border-bottom: 2px solid var(--border);
        }

        .logo-container {
          flex-shrink: 0;
          width: 5rem;
          height: 5rem;
          border-radius: var(--boxel-border-radius);
          overflow: hidden;
          border: 2px solid var(--border);
          background: var(--muted);
        }

        .logo-container img {
          width: 100%;
          height: 100%;
          object-fit: contain;
        }

        .header-info {
          display: flex;
          flex-direction: column;
          gap: var(--boxel-sp-xs);
        }

        .product-name {
          font-size: var(--boxel-font-size-2xl);
          font-weight: 700;
          margin: 0;
          color: var(--card-foreground);
        }

        .tagline {
          font-size: var(--boxel-font-size);
          color: var(--muted-foreground);
          margin: 0;
        }

        .meta-row {
          display: flex;
          gap: var(--boxel-sp-xs);
          flex-wrap: wrap;
        }

        .meta-badge {
          display: inline-flex;
          align-items: center;
          padding: 0.2rem 0.6rem;
          border-radius: var(--boxel-border-radius-sm);
          font-size: var(--boxel-font-size-xs);
          font-weight: 600;
        }

        .stars-badge {
          background-color: #FEF3C7;
          color: #92400E;
        }

        .lang-badge {
          background-color: #DBEAFE;
          color: #1E40AF;
        }

        .license-badge {
          background-color: #D1FAE5;
          color: #065F46;
        }

        .url-row {
          padding: var(--boxel-sp-sm) var(--boxel-sp);
          background-color: var(--muted);
          border-radius: var(--boxel-border-radius-sm);
        }

        .github-link {
          color: var(--primary);
          text-decoration: none;
          font-size: var(--boxel-font-size-sm);
          word-break: break-all;
        }

        .github-link:hover {
          text-decoration: underline;
        }

        .content-section {
          display: flex;
          flex-direction: column;
          gap: var(--boxel-sp-sm);
        }

        .section-heading {
          font-size: var(--boxel-font-size-lg);
          font-weight: 700;
          margin: 0;
          color: var(--card-foreground);
          padding-bottom: var(--boxel-sp-xs);
          border-bottom: 1px solid var(--border);
        }

        .markdown-content {
          font-size: var(--boxel-font-size-sm);
          line-height: 1.6;
          color: var(--card-foreground);
        }

        .prompt-section {
          background-color: var(--muted);
          padding: var(--boxel-sp);
          border-radius: var(--boxel-border-radius);
          border-left: 4px solid var(--primary);
        }

        .prompt-section .section-heading {
          border-bottom-color: var(--border);
        }
      </style>
    </template>
  };

  static embedded = class Embedded extends Component<typeof ReferenceResearch> {
    get safeName() {
      return this.args.model?.productName ?? 'Untitled Reference';
    }

    get safeLogo() {
      return (
        this.args.model?.logoUrl ??
        'https://via.placeholder.com/40x40/4F46E5/FFFFFF?text=?'
      );
    }

    <template>
      <div class='embedded-card'>
        <div class='embedded-logo'>
          <img src={{this.safeLogo}} alt='{{this.safeName}} logo' />
        </div>
        <div class='embedded-info'>
          <div class='embedded-name'>{{this.safeName}}</div>
          {{#if @model.tagline}}
            <div class='embedded-tagline'>{{@model.tagline}}</div>
          {{/if}}
          <div class='embedded-meta'>
            {{#if @model.stars}}
              <span class='badge'>{{@model.stars}}</span>
            {{/if}}
            {{#if @model.primaryLanguage}}
              <span class='badge'>{{@model.primaryLanguage}}</span>
            {{/if}}
          </div>
        </div>
      </div>

      <style scoped>
        .embedded-card {
          display: flex;
          align-items: center;
          gap: var(--boxel-sp-sm);
          padding: var(--boxel-sp-sm);
          background-color: var(--card);
          border: 1px solid var(--border);
          border-radius: var(--boxel-border-radius);
          box-shadow: var(--boxel-box-shadow);
          height: 100%;
        }

        .embedded-card:hover {
          box-shadow: var(--boxel-box-shadow-hover);
          border-color: var(--primary);
        }

        .embedded-logo {
          flex-shrink: 0;
          width: 3rem;
          height: 3rem;
          border-radius: var(--boxel-border-radius-sm);
          overflow: hidden;
          border: 1px solid var(--border);
        }

        .embedded-logo img {
          width: 100%;
          height: 100%;
          object-fit: contain;
        }

        .embedded-info {
          flex: 1;
          min-width: 0;
          display: flex;
          flex-direction: column;
          gap: 0.125rem;
        }

        .embedded-name {
          font-weight: 700;
          font-size: var(--boxel-font-size);
          color: var(--card-foreground);
          overflow: hidden;
          text-overflow: ellipsis;
          white-space: nowrap;
        }

        .embedded-tagline {
          font-size: var(--boxel-font-size-xs);
          color: var(--muted-foreground);
          overflow: hidden;
          text-overflow: ellipsis;
          white-space: nowrap;
        }

        .embedded-meta {
          display: flex;
          gap: 0.25rem;
        }

        .badge {
          font-size: 0.625rem;
          padding: 0.125rem 0.375rem;
          border-radius: var(--boxel-border-radius-sm);
          background-color: var(--muted);
          color: var(--muted-foreground);
          font-weight: 600;
        }
      </style>
    </template>
  };

  static fitted = class Fitted extends Component<typeof ReferenceResearch> {
    get safeName() {
      return this.args.model?.productName ?? 'Untitled';
    }

    get safeLogo() {
      return (
        this.args.model?.logoUrl ??
        'https://via.placeholder.com/60x60/4F46E5/FFFFFF?text=?'
      );
    }

    <template>
      <div class='fitted-container'>
        <div class='tile'>
          <div class='fitted-logo'>
            <img src={{this.safeLogo}} alt='{{this.safeName}}' />
          </div>
          <div class='fitted-name'>{{this.safeName}}</div>
          {{#if @model.stars}}
            <div class='fitted-stars'>{{@model.stars}}</div>
          {{/if}}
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

        .fitted-logo {
          width: 3.5rem;
          height: 3.5rem;
          border-radius: var(--boxel-border-radius-sm);
          overflow: hidden;
          border: 1px solid var(--border);
        }

        .fitted-logo img {
          width: 100%;
          height: 100%;
          object-fit: contain;
        }

        .fitted-name {
          font-weight: 700;
          font-size: var(--boxel-font-size);
          color: var(--card-foreground);
          text-align: center;
        }

        .fitted-stars {
          font-size: var(--boxel-font-size-xs);
          color: var(--muted-foreground);
        }
      </style>
    </template>
  };
}
