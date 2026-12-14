#! /bin/bash

export TERM=dumb

set -e

VARIANT=${1?"usage: $0 <variant> [--clean] [gradle arguments...]"}
shift
# Capitalised without Bash 4's ${VARIANT^}, so that it works with macOS's Bash 3.2
VARIANT_TASK=test$(echo "${VARIANT:0:1}" | tr '[:lower:]' '[:upper:]')${VARIANT:1}

GRADLE_OPTS=""

if [ "$1" = "--clean" ] ; then
  GRADLE_OPTS="clean"
  shift
fi

GRADLE_ARGS=("$@")

# Runs a variant that only eventuate-common-quarkus-jdbc opts into, against a fresh stack
function testJdbc() {
  compose Up

  ./gradlew ${GRADLE_ARGS[@]+"${GRADLE_ARGS[@]}"} "${VARIANT_TASK}$1"

  compose Down
}

function compose() {
  ./gradlew "${VARIANT}Compose$1"
}
compose Down

./gradlew ${GRADLE_OPTS} testClasses



echo ""
echo "TESTING REGULAR DATABASE"
echo ""

compose Up
./gradlew ${GRADLE_ARGS[@]+"${GRADLE_ARGS[@]}"} build -x test "$VARIANT_TASK"
compose Down

echo ""
echo "TESTING DATABASE WITH DBID WITH APPLICATION ID GENERATION"
echo ""

export USE_DB_ID=true
testJdbc DbId

echo ""
echo "TESTING DATABASE WITH DBID WITH DATABASE ID GENERATION"
echo ""

export EVENTUATE_OUTBOX_ID=1
testJdbc DbIdDatabaseId

echo ""
echo "TESTING DATABASE WITH JSON SUPPORT"
echo ""

unset USE_DB_ID
unset EVENTUATE_OUTBOX_ID
export USE_JSON_PAYLOAD_AND_HEADERS=true
testJdbc Json

