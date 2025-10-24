# Products XML Batcher service

Will take huge XML files, parse [Google Merchant Products](https://support.google.com/merchants/answer/14622359?hl=en&visit_id=638969023671343011-2396363802&rd=1), and submits it in batches to an imaginary external service.

## Setup

### Prerequisites

- Ruby 3.x
- Bundler

### Install dependencies:

- minitest: For the mini test suite
- zeitwerk: Makes life with multiple files & modules easier

```
bundle install
```

### Running Tests

```sh
# all
ruby tests.rb

# single files
ruby tests/batcher_test.rb
```
