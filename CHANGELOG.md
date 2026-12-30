# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## 2026-12-30 (public-app-security-updates)

- Address lookup token is no longer written to the logs
- A failed address lookup token request is logged and retried, not cached
- Applicants' form answers are filtered out of the logs
- Applications the staff app fails to save are reported to Sentry, without personal details
- Name, address and identifier checks cover every line of the input
- Google Tag Manager never loads without cookie consent
- Submitting unchanged answers again no longer creates a second application
- Technical help form is limited to 5 requests per visitor in 10 minutes
- Technical help form checks the email format and field lengths
- Children page never shows more than 99 age boxes, as a huge number could crash the app
- Every child needs an age range
- Partner names are checked against the saved answers, not hidden fields
- Partner date of birth is only used for married applicants with an NI number
- Representative's organisation and position are limited to 99 characters
- CI security scanner (ZAP) is only reachable from the Jenkins machine itself
- CI test reports are no longer published to the public Cucumber site
- Fortify scan checks the uploader's hash and leaves out `.env` files

## 2026-12-29 (gem-updates-v85)

- Security and routine gem/npm updates; old npm resolutions pins removed as they blocked fixes, Sass 2 needed calc() in the font mixins, redis-client held (redis needs 0.31.0), cucumber 12 still held.

## 2026-12-14 (gem-updates-v84)

- Routine gem/npm updates; puma 8.2 and rexml/trix/uri fix releases applied under 7 days old, cucumber 12 held (multi_test 2 no longer stops Minitest autorun, failing the run).

## 2026-12-11 (rst-8949-confirmation-expired-session)

- Confirmation page shows the session expired message instead of a 500 when the saved answers have expired (Sentry HWF-PUBLIC-PROD-1Y, 5Q).

## 2026-12-09 (jenkins-infrastructure-2.17.0)

- Jenkins Infrastructure library 2.16.0 → 2.17.0.

## 2026-12-08 (gem-updates-v83)

- Security and routine gem updates; Trix XSS fix applied under 7 days old, other fresh prod gems and webpack-cli (Yarn quarantine) held for the next run.

## 2026-12-08 (visual-proof)

- Added a PROOF=1 Cucumber hook that records slowed-down Playwright videos per scenario, used by the hwf visual-proof skill to prove UI changes.

## 2026-12-03 (gem-updates-v81)

- Gem and npm updates; crass security fix, puma, websocket and playwright bug-fix releases applied under 7 days old, tilt, globalid and webmock held as too new.

## 2026-12-02 (rst-8923-in-0253923-update)

- Added "send evidence of a qualifying benefit" paragraph to the checklist and benefits pages, English and Welsh.

## 2026-11-30 (gem-updates-v80)

- Security and routine gem/npm updates incl. webmock 4 (rejects a bare `to_raise`); puma, websocket-driver, jwt and rubyzip fixes plus json and dev/test gems applied under 7 days old, cucumber 12 blocked by cucumber-rails.
## 2026-11-20 (changelog-union-merge)

### Changed

- `CHANGELOG.md` now uses Git's built-in `union` merge driver (`.gitattributes`). Every branch adds its entry at the top, so merges used to conflict each time; union keeps both blocks. Order between same-day entries isn't guaranteed, and edits to the same existing entry can interleave, so glance at the file after a merge.
## 2026-11-27 (rst-8816-links)

- Static error pages (400/404/422/500) link the EX160 form to its GOV.UK publication page instead of the retired S3 PDF.

## 2026-11-24 (sentry-release-revision)

- Sentry events carry the git commit as release (`publicapp@<sha>`, from a `REVISION` file the pipeline writes before the image build), replacing the never-set `APPVERSION` that left every release "unknown"; the CI test hook now runs `bundle check` first, because its `bundle install` raced the parallel image build over `vendor/bundle/.../bundler.lock`.

## 2026-11-23 (gem-updates-v79)

### Security

- puma 8.0.3 → 8.0.4 (GHSA-4v6q-hvv7-49h9, GHSA-rhww-p99c-hgj9).
- rack 3.2.8 → 3.2.9 (GHSA-r243-pfwh-7rpx, GHSA-58mf-c3jj-277p, GHSA-mhj6-xc86-54m8, GHSA-frgv-948x-h96g, GHSA-f7cc-57h7-qrcg).
- addressable 2.9.2 → 2.10.0, test-only (15 GHSAs, see its 2.10.0 changelog).

### Changed

- Routine npm bumps.

## 2026-11-20 (ruby-4.0.10)

### Security

- Ruby 4.0.9 → 4.0.10 (Gemfile, Gemfile.lock, .ruby-version, Dockerfile, Jenkinsfiles, README). Fixes the Regexp and String case-conversion vulnerabilities in the 2026-11-18 advisory, some of which can lead to remote code execution.

## 2026-11-19 (chrome-158-capybara-reset)

### Fixed

- Cucumber: Chrome 158 rejects Capybara 3.40.0's reset call (origin `'*'`), so it now clears cookies with `Network.clearBrowserCookies`; remove once Capybara fixes it. Same fix as hwf-staffapp #2708.


## 2026-11-17 (rst-8748-age-validation)

### Fixed

- Applicant date of birth now rejects future dates (e.g. 1/1/3100). When the person was marked as under 16 the minimum-age check was skipped, so nothing caught them.
## 2026-11-17 (rst-8781-header-link)

### Changed

- GOV.UK header logo link now points to https://www.gov.uk/ instead of the app root, per GOV.UK header guidance.
- "Contact the court or tribunal" link now points to https://www.gov.uk/find-court-tribunal (courttribunalfinder.service.gov.uk no longer resolves).
- Removed the dead Microsoft Translator link around "GOV.UK" in the Welsh privacy text.

## 2026-11-16 (gem-updates-v77)

### Security

- puma 8.0.2 → 8.0.3 (7 GHSA advisories).

### Changed

- Routine gem and npm bumps.

## 2026-11-04 (rst-8784-tidy-up)

### Removed

- `config/secrets.yml`, the `SecretToken` initializer and the `SECRET_TOKEN` Key Vault alias.
  Rails 7.2+ ignores secrets.yml and reads `SECRET_KEY_BASE` straight from the environment.
  The Dockerfile precompile uses `SECRET_KEY_BASE_DUMMY` instead of a fake `SECRET_TOKEN`.
## 2026-11-04 (gem-updates-v75)

### Security

- rails 8.1.4 → 8.1.4.1 (21 advisories incl. GHSA-f3w6-w445-fwh9).

### Changed

- Routine gem bumps.

## 2026-11-04

### Changed

- Updated README.md with status shields including SonarCloud 
- Removed redundant codeclimate comment (spec/rails_helper.rb)
- Removed redundant cucumber execution scripts and tasks (script/cucumber, lib/tasks/cucumber.rake)
- Removed codeclimate.com exclude from webmock (spec/support/webmock.rb)
- Removed outdated polyfill (vendor/assets/javascripts/is-nan.polyfill.js)
- Removed redundant CodeClimate configuration (.codeclimate.yml)
- Removed redundant travis configuration (.travis.yml)
- Removed redundant excludes (.rubocop.yml)

## 2026-11-03 (gem-updates-v74)

### Security

- rails-html-sanitizer 1.7.1 → 1.7.2 (GHSA-h7wh-q2qr-458c, GHSA-cpgf-5mjf-73p7).

## 2026-11-02 (gem-updates-v73)

### Security

- rack 3.2.7 → 3.2.8 — fixes 4 advisories incl. GHSA-5v64-555j-wjxm (High).
- addressable 2.9.0 → 2.9.2 — fixes 7 advisories.
- loofah 2.25.2 → 2.25.3 — fixes GHSA-p9wj-w8xq-vjx6; pulls nokogiri to 1.19.6.

### Changed

- Routine gem and npm bumps; fresh releases applied on explicit approval.

### Known issues

- redis-client held at 0.30.1 by redis 6.0.0's exact pin.
- Held as too fresh: rails-html-sanitizer, sentry, msgpack, mime-types-data, io-console.

## 2026-10-28 (rst-8524-summary-page-data)

### Fixed

- Answering "yes" to the NI question now clears the Home Office number straight away, and
  "no" clears the partner answers. The old clean-up read the previous answers, so a change
  made from the summary left the HO number in place.
- The summary flags answers that a changed answer made necessary but the user skipped
  (HO number, benefits, partner NI number, date of birth and name), and submission is blocked
  until they are given. Benefits is checked against storage because the benefit form reports
  "no benefits" when it was never answered.
- Welsh missing-answer messages are drafts and need a translator check.
## 2026-10-28 (rst-8618-landing-page)

### Changed

- Landing page copy now matches gov.uk/get-help-with-court-fees, which is what production
  redirects to. Old thresholds and the COVID-19 adjournment notice are gone.
- Home cucumber feature follows the new headings and links.
- Sidebar holds only "Related content"; "Explore the topic" moved below the body, both styled
  like GOV.UK's related navigation.
- Adding Welsh version too

## 2026-10-26 (ruby-update)

### Security

- crass 1.0.7 → 1.0.8 — fixes GHSA-pq4g-8rxf-4g29 (CSS sanitizer bypass).

### Changed

- Routine gem and npm bumps, no open advisories; fresh releases applied on explicit approval.

## 2026-10-26 (infra-update)

### Changed

- Updated Ruby 4.0.7 → 4.0.9 (security release; Regexp CVE fixes).
- Jenkins `installRuby` now uses `rvm install --binary --autolibs=read-only`.
  Why: the new ubuntu-preview agents cannot run `apt-get update`, and the
  Travis binary mirror only carries 4.0.9 for Ubuntu 24.04.

## 2026-10-20 (gem-updates-v72)

### Changed

- Routine gem and npm bumps, no open advisories; the fresh (< 7 day old) releases were
  applied on explicit approval. Versions are in the lockfile diff.
- rubocop-capybara 3.1.0 added `Capybara/VisibilityOption`: the one `visible: false` in
  the cucumber steps became the equivalent `visible: :all`.
- govuk-frontend 6.6.0 deprecates the character count `maxwords` option; unused here.
- Yarn 4.18.0 → 4.18.1 via `packageManager`; the Dockerfile's `corepack install` picks it up.

### Known issues

- redis-client 0.31.0 blocked by redis 6.0.0 (`= 0.30.1`); cucumber 12 and the other
  transitive majors still constrained by their parents.

## 2026-10-12 (gem-updates-v71)

### Changed

Second pass, 12 Oct:

- Updated json 2.21.2 → 3.0.2 (major; held last pass, full suite green on it twice)
- Updated date 3.5.1 → 3.6.0, uri 1.1.1 → 1.1.2, prettyprint 0.2.0 → 0.2.1
- Updated mime-types-data 3.2026.0929 → 3.2026.1006
- Updated rubocop 1.91.0 → 1.92.0 and rubocop-rspec_rails 2.32.0 → 2.33.0 (no new offences)
- Updated selenium-webdriver 4.50.0 → 4.51.0
- Updated test-prof 1.6.3 → 1.6.4
- Updated webmock 3.26.4 → 3.29.0
- Updated playwright (npm) and playwright-ruby-client 1.63.0 → 1.64.0, kept in step

All of these were published less than 7 days before the run and applied on explicit approval.

First pass, 6 Oct:

- Updated capybara-playwright-driver 0.5.10 → 0.5.12
- Updated rdoc 8.0.0 → 8.1.0
- Updated regexp_parser 2.13.0 → 2.13.1
- Updated sentry-rails and sentry-ruby 7.0.0 → 7.1.0 (7.1.0 turns Rails structured logging
  off by default; this app never enabled it, so no config change)
- Updated net-smtp 0.5.1 → 0.5.2
- Updated mime-types-data 3.2026.0701 → 3.2026.0929
- Updated brakeman 8.0.6 → 8.1.0 (no new warnings)
- Updated selenium-webdriver 4.49.0 → 4.50.0
- Updated simplecov 1.3.1 → 1.3.2
- Updated listen 3.10.0 → 3.10.1
- Updated parallel 2.2.0 → 2.3.0
- Updated sass 1.105.0 → 1.105.1

Everything from sentry down was published less than 7 days before this run and was
applied on explicit approval rather than held.

### Known issues

- redis-client 0.31.0 not available — redis 6.0.0 pins `redis-client = 0.30.1`.
- cucumber-* / diff-lcs / multi_test / marcel majors still constrained by their parent gems.

## 2026-09-28 (gem-updates-v70)

### Changed

- Updated rails 8.1.3.1 → 8.1.4
- Updated io-console 0.9.3 → 0.9.4
- Updated net-protocol 0.3.0 → 0.4.0
- Updated regexp_parser 2.12.0 → 2.13.0
- Updated rubocop-rails 2.37.0 → 2.38.0 (no new offences)
- Updated rubyzip 3.6.0 → 3.7.0
- Updated simplecov 1.3.0 → 1.3.1
- Updated slim-rails 4.0.0 → 4.0.1
- Updated unicode-display_width 3.2.0 → 3.3.0 and unicode-emoji 4.2.0 → 4.3.0 (transitive)
- Updated sass 1.104.1 → 1.105.0
- Updated webpack 5.111.0 → 5.111.1

### Known issues

- json held at 2.21.2 — Rails 8.1.4 makes `ActiveSupport::JSON.decode` json 3 compatible,
  so 3.0.2 can be retried next run.
- mime-types-data 3.2026.0922 held — published 6 days before this run.
- cucumber-* / diff-lcs / multi_test / marcel majors still constrained by their parent gems.

## 2026-09-17

### Changed

- Updated Ruby 4.0.6 → 4.0.7 (Gemfile, .ruby-version, Dockerfile, Jenkinsfiles and README).
  Routine bugfix release, no security advisories. The Dockerfile pulls from the HMCTS
  ACR mirror; confirm `imported/library/ruby:4.0.7-alpine3.23` has been imported before
  merging.

## 2026-09-16

### Changed

- Updated bigdecimal 4.1.2 → 4.1.3
- Updated govuk-frontend 6.5.0 → 6.5.1
- Updated io-console 0.9.2 → 0.9.3
- Updated jwt 3.2.0 → 3.3.0
- Updated msgpack 1.8.4 → 1.8.5
- Updated net-imap 0.6.6 → 0.6.7
- Updated notifications-ruby-client 6.4.0 → 6.5.1
- Updated parallel_tests 5.7.0 → 5.8.0
- Updated playwright-ruby-client 1.62.0 → 1.63.0
- Updated rubocop 1.90.0 → 1.91.0
- Updated sass 1.104.0 → 1.104.1
- Updated selenium-webdriver 4.48.0 → 4.49.0
- Updated simplecov 1.2.0 → 1.3.0
- Updated webpack 5.110.3 → 5.111.0

### Known issues

- json held at 2.21.2 — 3.0.2 was tried and reverted: ActiveSupport 8.1.3.1 calls
  `JSON.parse(json, options)` with a positional options hash, which json 3.0 rejects
  (`ArgumentError: wrong number of arguments (given 2, expected 1)`), breaking every
  cookie/session decode in the feature specs. Retry once Rails ships json 3 support.
- cucumber-* / diff-lcs / multi_test / marcel major versions still unavailable — pinned by
  cucumber 11.1.1 (latest), rspec-expectations (< 2.0) and activestorage (~> 1.0).

## 2026-09-07

### Changed

- Updated bootsnap 1.25.0 → 1.26.0
- Updated parallel 2.1.0 → 2.2.0
- Updated playwright 1.62.1 → 1.63.0
- Updated rubyzip 3.4.1 → 3.6.0
- Updated sass 1.103.1 → 1.104.0

### Known issues

- json held at 2.21.2 — 3.0.0 is a major release published 2026-09-07, deferred
  until it has settled.
- Updated simplecov 0.22.0 → 1.2.0 — pin lifted; SonarCloud's Ruby analyzer (sonar-ruby
  1.25.0, RUBY-188) now reads the 1.x JSON report format. simplecov_json_formatter and
  docile are gone from the lockfile as simplecov 1.x bundles its own JSON formatter.
- cucumber-* / diff-lcs / multi_test / marcel major versions unavailable — pinned by
  cucumber 11.1.1 (latest), rspec-expectations (< 2.0) and activestorage (~> 1.0);
  they will arrive with their parents' future releases.

## 2026-09-03

### Changed

- Updated govuk-frontend 6.4.0 → 6.5.0
- Updated net-protocol 0.2.2 → 0.3.0
- Updated rbs 4.1.3 → 4.2.0
- Updated rubocop 1.89.0 → 1.90.0 (new Style/DirectiveScope cop disabled in
  .rubocop.yml to keep the existing disable/enable directive pairs)
- Updated sass 1.102.0 → 1.103.1
- Updated selenium-webdriver 4.47.0 → 4.48.0
- Updated sentry-rails 6.7.0 → 7.0.0
- Updated sentry-ruby 6.7.0 → 7.0.0 (major: Sentry logs and metrics are now on by
  default; `send_default_pii` deprecated in favour of `data_collection`)
- Updated webmock 3.26.2 → 3.26.4
- Updated webpack 5.109.2 → 5.110.3
- Updated webpack-cli 7.2.2 → 7.2.3

### Known issues

- rubyzip held at 3.4.1 — 3.6.0 released 2026-09-01, deferred for supply-chain caution.
- simplecov held at ~> 0.22.0 — 1.x emits a JSON report format SonarQube cannot parse.
- cucumber-* / diff-lcs / multi_test / marcel major versions unavailable — pinned by
  cucumber 11.1.1 (latest), rspec-expectations (< 2.0) and activestorage (~> 1.0);
  they will arrive with their parents' future releases.

## 2026-08-18

### Changed

- Updated brakeman 8.0.5 → 8.0.6
- Updated execjs 2.10.1 → 2.10.2
- Updated io-console 0.8.2 → 0.9.2
- Updated rack 3.2.6 → 3.2.7
- Updated rbs 4.1.2 → 4.1.3
- Updated rubocop-performance 1.26.1 → 1.27.0
- Updated rubocop-rails 2.36.0 → 2.37.0
- Updated temple 0.10.6 → 0.10.7
- Updated tilt 2.8.0 → 2.9.0
- Updated Yarn 4.17.1 → 4.18.0 (packageManager)

### Known issues

- simplecov held at ~> 0.22.0 — 1.x emits a JSON report format SonarQube cannot parse.
- cucumber-* / diff-lcs / multi_test major versions unavailable — pinned by
  cucumber 11.1.1 (latest) and rspec-expectations (< 2.0); they will arrive with
  their parents' future releases.

## 2026-08-13

### Changed

- Updated Ruby 4.0.5 → 4.0.6 (Gemfile, .ruby-version, Dockerfile and CI images)
- Updated bootsnap 1.24.6 → 1.25.0
- Updated erb 6.0.6 → 6.0.7
- Updated reline 0.6.3 → 0.7.0
- Updated rubocop 1.88.2 → 1.89.0
- Updated selenium-webdriver 4.46.0 → 4.47.0
- Updated sentry-rails 6.6.2 → 6.7.0
- Updated sentry-ruby 6.6.2 → 6.7.0
- Updated temple 0.10.4 → 0.10.6

### Known issues

- execjs 2.10.2, io-console 0.9.2 and rbs 4.1.3 deferred — released within the last
  2 days (supply-chain caution); pick up on the next security update run.
- simplecov held at ~> 0.22.0 — 1.x emits a JSON report format SonarQube cannot parse.
- cucumber-* / diff-lcs / multi_test major versions unavailable — pinned by
  cucumber 11.1.1 (latest) and rspec-expectations (< 2.0); they will arrive with
  their parents' future releases.
