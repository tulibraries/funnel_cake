Funnel Cake
---------
[![Coverage Status](https://coveralls.io/repos/github/tulibraries/funnel_cake/badge.svg?branch=main)](https://coveralls.io/github/tulibraries/funnel_cake?branch=main)

[Funnel Cake](https://funnelcake.temple.edu/) is an internal site to search and view PA Digital aggregated metadata for quality assessment. It is built with [Blacklight](https://projectblacklight.org/). Funnel Cake also serves as the development and production endpoint for PA Digital's OAI-PMH feed.

For more information, see [About the PA Digital Aggregator](https://padigital.org/about-aggregator/).

## System requirements

- Ruby 3.3.0

Getting set up for local development
---------

TODO

### Setting up Postgres on your local machine

You'll need a running Postgres >= 9.5 on your local dev machine.

#### Installing on OSX

Install with homebrew

```bash
brew install postgres
```

Next, set up postgres to run as a service

```bash
brew services start postgres
```

#### Installing on Ubuntu

Install with postgres and development library via apt
```bash
sudo apt-get install postgresql-server libpq-dev
```

`apt-get` should set up postgres as a service.



#### Create a postgres user
Finally, we need to create a postgres role with enough privileges to create and destroy databases. We'll use the built in `createuser` command with the `-d` flag that allows the user to create and destroy databases, and the `-W` flag that will cause the command to prompt your for a password, which is just `password`.

##### OSX

```bash
$ createuser -dW funnelcake
Password: #now enter your password
```

##### Ubuntu
On ubunutu, we need to run commands as the postgres users
```bash
$ sudo su -c "createuser -dW funnelcake" postgres
Password: #now enter your password
```

### Set up development environment

#### Point the envirnoment to the desired Solr server

```
$ export SOLR_IP="<USERNAME>:<PASSWORD>@<SOLR_CLOUD_URL>
$ cp .env-dev .env
```

#### Install gem dependencies

```
$ bundle install
```

#### Migrate databases

```
$ rails db:migrate
```

#### Start the Funnelcake Application Server

```
$ bundle exec rails server, or bin/dev to watch for and recompile ccs changes
```

#### To start up a local instance of solr cloud


```
$ cd ..
$ git clone https://github.com/tulibraries/ansible-playbook-solrcloud.git
$ cd ansible-playbook-solrcloud
$ make up-lite
```

Set the SOLR_IP address before starting the Funnelcake server

```
export SOLR_IP="127.0.0.1:8090"
```

NOTE: The Funnelcake Solr repository should be seeded for the application to function properly

### Running the tests

```sh
bundle exec rails dartsass:build  # specs that render pages need the compiled CSS
bundle exec rspec
```

System specs tagged `js: true` run in headless Chrome through [Cuprite](https://github.com/rubycdp/cuprite) (configured in `spec/rails_helper.rb`). Other system specs use `rack_test` and need no browser. Cuprite talks to Chrome directly, so a local Chrome or Chromium install is all that's needed; there is no ChromeDriver. If Chrome isn't found, set `BROWSER_PATH` to its executable.

To watch a JS spec run in a visible browser, turn off headless mode and optionally slow each step down (in seconds):

```sh
HEADLESS=false SLOWMO=0.5 bundle exec rspec spec/system/search_results_facets_spec.rb
```

When a system spec fails, a screenshot is saved to `tmp/capybara/`. In CI, these are uploaded as the `capybara-screenshots` artifact on failed runs.
