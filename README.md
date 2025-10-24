# Products XML Batcher service

Will take huge XML files, parse [Google Merchant Products](https://support.google.com/merchants/answer/14622359?hl=en&visit_id=638969023671343011-2396363802&rd=1),
and submits it in batches to an external service.

## Setup

### Prerequisites

- Ruby 2.5 or greater
- Bundler

### Run it

```sh
bundle install
ruby main.rb
# or
ruby main.rb --file_path=/path/to/my/file.xml
```

### Dependencies

- minitest: For the mini test suite
- zeitwerk: Makes life with multiple files & modules easier

### Running Tests

```sh
# all
ruby tests.rb

# single files
ruby tests/batcher_test.rb
```

Test if everything works in Ruby v2.5 and/or Ruby v3.3 via **docker-compose**

```sh
docker compose run --rm tests_via_ruby25
# or
docker compose run --rm tests_via_ruby3
```
