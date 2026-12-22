# frozen_string_literal: true

source "https://rubygems.org"

gemspec

gem "rails", ">= 7.1", "< 9"
# The kit supports Phlex 2 and 3. Unset resolves the newest the Ruby allows;
# CI pins each major (PHLEX_RAILS="~> 2.4" bundle update phlex-rails phlex).
gem "phlex-rails", ENV["PHLEX_RAILS"] if ENV["PHLEX_RAILS"]

group :development, :test do
  gem "rubocop-rails-omakase", require: false
  gem "puma", require: false # serves the test/dummy component gallery
  gem "rouge", require: false # syntax highlighting in the test/dummy docs site (the kit itself stays plain)
  gem "capybara", require: false # system tests (rake test:system) drive the dummy app
  # Cuprite 0.21 changed driver APIs that test/system/system_test_helper.rb uses.
  gem "cuprite", "< 0.21", require: false # headless-Chrome CDP driver for the system tests — no selenium/webdriver
end
