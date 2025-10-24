# Products XML Batcher service

Will take huge XML files, parse [Google Merchant Products](https://support.google.com/merchants/answer/14622359?hl=en&visit_id=638969023671343011-2396363802&rd=1), and submits it in batches to an imaginary external service.


## Setup

### Prerequisites

- Ruby 3.x
- Donno what else yet.

### Running Tests

```sh
# all
ruby -e "Dir['tests/*.rb'].each { |f| require_relative f }"

# single files
ruby tests/batcher_test.rb
```
