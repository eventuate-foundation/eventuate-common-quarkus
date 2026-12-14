#! /bin/bash

export DATABASE=postgres
export EVENTUATEDATABASE=postgresql

./_build-and-test-all.sh postgres "$@"