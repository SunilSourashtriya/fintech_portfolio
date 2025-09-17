# Fintech PMS

Modern Rails 7 app for managing contacts, organizations, portfolios, and email templates. Includes a sleek dark UI, live template previews, and AJAX email sending with top sticky flash messages.

## Tech Stack
- Rails 7.2, Ruby
- PostgreSQL
- HAML templates, Sprockets pipeline
- CoffeeScript micro-interactions
- RSpec + SimpleCov for tests and coverage

## Quick Start
1) Install dependencies and set up DB
```bash
bundle install
bin/rails db:setup # creates, loads schema, seeds if present
```

2) Run the app
```bash
bin/rails s
```

3) Open in browser
- Contacts: http://localhost:3000
- Email Templates: http://localhost:3000/email_templates

## Configuration
- Database: configured via `config/database.yml` (defaults suitable for local dev).
- Assets/JS: Sprockets loads `application.js` and CoffeeScript files under `app/assets/javascripts`.

## UI Highlights
- Layout (`app/views/layouts/application.html.haml`)
  - Sticky navbar and `.flash-header` area under the header
- Global Styles (`app/assets/stylesheets/application.css`)
  - CSS variables, cards, tables, buttons, forms, flash styles
- Contacts (`app/views/contacts/index.html.haml`)
  - Card per contact, portfolios table, template select, Preview/Send buttons
- Email Templates (`app/views/email_templates/*`)
  - Index with actions and a live preview panel; styled form partial

## Email Flow
- Preview (Contacts):
  - POST `/contacts/preview` returns rendered plain text for selected contact/template
  - JS: `app/assets/javascripts/contacts.coffee` inserts preview text per contact
- Send (Contacts):
  - POST `/contacts/send_email`
    - HTML: redirect with flash
    - JSON: `{ ok: true, message: "Email sent to ..." }`
  - JS: `contacts.coffee` posts JSON and shows a 2s flash in header
- Preview (Templates Index):
  - GET `/email_templates/:id/preview` (uses `contact_id` or falls back to first contact)
  - JS: `email_templates.coffee` fills the preview panel under the table

## Template Tokens
Supported placeholders in `EmailTemplate#render_for(contact)`:

| Token | Resolves To |
| --- | --- |
| `{Contact.name}` | Contact name |
| `{Contact.email}` | Contact email |
| `{Organization.name}` | Contact's organization name |
| `{Organization.email}` | Contact's organization email |
| `{Portfolio.best_performance}` | Best performance for the contact |
| `{Portfolio.worst_performance}` | Worst performance for the contact |

Example:
```
Hello {Contact.name}, your best performance is {Portfolio.best_performance}%.
```

## Routes (key)
```ruby
resources :contacts, only: [:index] do
  post :preview, on: :collection
  post :send_email, on: :collection
end

resources :email_templates do
  member { get :preview }
end
```

## Testing & Coverage
Run specs:
```bash
bundle exec rspec
```

Coverage (HTML via SimpleCov):
- SimpleCov is required in `spec/spec_helper.rb` (groups enabled)
- After running specs, open:
```bash
xdg-open coverage/index.html
```

## Development Tips
- Add tokens to `EmailTemplate#render_for` as requirements grow
- Migrate CoffeeScript to Stimulus/ESM if interactivity increases
- Tweak color variables in `application.css` to switch themes

## Troubleshooting
- Preview shows raw tokens: ensure `EmailTemplate#render_for` placeholder matches body
- Flash not visible: verify `.flash-header` exists in layout and JS runs (check console)
