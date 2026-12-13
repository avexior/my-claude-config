# Helpers for the module tests. Add the project's own (such as login) below.
# run.sh exports BASE (the API's URL) and DB (the test database).
# Source it: . "$(dirname "$0")/../lib.sh"
passed=0
failed=0

# req <method> <path> <token or ""> [body] [extra curl args...]: sets STATUS and BODY.
req() {
  local method="$1" path="$2" token="$3" body="${4:-}" out
  shift 3; [ $# -gt 0 ] && shift
  set -- -sS -X "$method" -H 'Content-Type: application/json' "$@"
  [ -n "$token" ] && set -- "$@" -H "Authorization: Bearer $token"
  [ -n "$body" ] && set -- "$@" --data-raw "$body"
  out="$(curl "$@" -w '\n%{http_code}' "$BASE$path")"
  STATUS="${out##*$'\n'}"
  BODY="${out%$'\n'*}"
}

# field <jq path>: a value from the last BODY.
field() { printf '%s' "$BODY" | jq -r "$1" 2>/dev/null; }

# sql <query>: one value from the test database.
sql() { docker exec postgres psql -U postgres -d "$DB" -Atc "$1"; }

# check <case> <expected> <actual>
check() {
  if [ "$2" = "$3" ]; then
    passed=$((passed + 1)); echo "ok    $1"
  else
    failed=$((failed + 1)); echo "FAIL  $1: expected [$2], got [$3]"
  fi
}

# wait_for <case> <expected> <query>: for work the worker does; gives it 20 seconds.
wait_for() {
  local got="" i
  for i in $(seq 1 40); do
    got="$(sql "$3")"
    [ "$got" = "$2" ] && break
    sleep 0.5
  done
  check "$1" "$2" "$got"
}

finish() {
  echo "$passed passed, $failed failed"
  [ "$failed" -eq 0 ]
}
