#! /bin/bash

export DATABASE=mssql
export EVENTUATEDATABASE=mssql

./_build-and-test-all.sh mssql "$@"