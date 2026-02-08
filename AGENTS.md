# Repository Guidelines

## Project Structure & Module Organization
This is a Ruby on Rails 8 app.
- `app/`: core application code (`controllers/`, `models/`, `views/`, `mailers/`, `services/`, `javascript/`, `assets/`).
- `config/`: environment settings, routes, initializers, and CI config.
- `db/`: schema and migrations.
- `lib/`: reusable framework extensions (for example SES delivery integration).
- `public/`, `storage/`, `tmp/`, `log/`: runtime/static files.
- `.github/workflows/ci.yml`: lint and security checks run on PRs and pushes.

## Build, Test, and Development Commands
- `bin/setup`: install gems, prepare DB, clear temp/logs.
- `bin/dev`: start local stack via `Procfile.dev` (Rails server + Mailpit).
- `bin/rails server -p 3000 -b 127.0.0.1`: run web server only.
- `bin/rails db:prepare`: create/migrate local database.
- `bin/ci`: run local CI sequence (setup, RuboCop, audits).
- `bin/rubocop`: lint Ruby style.
- `bin/brakeman`, `bin/bundler-audit`, `bin/importmap audit`: security scans.

## Coding Style & Naming Conventions
- Follow Rails defaults and `rubocop-rails-omakase` (`.rubocop.yml`).
- Use 2-space indentation in Ruby files.
- Naming: `CamelCase` classes/modules, `snake_case` files/methods, plural table-backed models only when semantically correct.
- Keep controllers thin; place cross-model/process logic in `app/services/`.

## Testing Guidelines
- A test suite directory is not committed yet (`test/` and `spec/` are absent).
- For new behavior, add Rails tests under `test/` (e.g., `test/models/subscriber_test.rb`) and run with `bin/rails test`.
- For mailers/services, prioritize unit tests; for signup/admin flows, add request or system tests.
- Before opening a PR, run `bin/ci` and confirm any added tests pass.

## Commit & Pull Request Guidelines
- No commit history exists yet on `master`; adopt imperative, scoped commit subjects.
- Recommended format: `type(scope): summary` (example: `feat(subscribers): add double opt-in token check`).
- Keep commits focused and include schema updates when migrations change.
- PRs should include: purpose, key changes, validation steps/commands, linked issue (if any), and screenshots for UI updates.

## Security & Configuration Tips
- Store local secrets in `.env` (via `dotenv-rails`); never commit credentials.
- SQLite files live in `storage/`; avoid committing local DB artifacts.
- Run `bin/brakeman` and `bin/bundler-audit` before merge for security-sensitive changes.
