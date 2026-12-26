#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
jar=target/logging-profile-demo.jar
[[ -f "$jar" ]] || { echo 'Executable JAR missing; run mvn clean package' >&2; exit 1; }
mkdir -p docs/evidence
for profile in dev prod; do
  timeout 30s java -jar "$jar" "--spring.profiles.active=$profile" > "docs/evidence/$profile-console.log" 2>&1
done
check() { local label=$1; shift; if "$@"; then echo "$label: PASS"; else echo "$label: FAIL"; exit 1; fi; }
contains() { grep -Eq "$2" "$1"; }
absent() { ! grep -Eq "$2" "$1"; }
for profile in dev prod; do
 file="docs/evidence/$profile-console.log"
 check "$profile profile activation" contains "$file" "profile.*active:.*\"$profile\""
 for marker in PROFILE ROOT; do
  for level in INFO WARN ERROR; do check "$profile $marker $level" contains "$file" "[[:space:]]$level[[:space:]].*: ${marker}_PROBE $level$"; done
  check "$profile $marker TRACE suppression" absent "$file" "[[:space:]]TRACE[[:space:]].*: ${marker}_PROBE TRACE$"
 done
done
for marker in PROFILE ROOT; do
 check "dev $marker DEBUG" contains docs/evidence/dev-console.log "[[:space:]]DEBUG[[:space:]].*: ${marker}_PROBE DEBUG$"
 check "prod $marker DEBUG suppression" absent docs/evidence/prod-console.log "[[:space:]]DEBUG[[:space:]].*: ${marker}_PROBE DEBUG$"
done
check 'dev effective levels' contains docs/evidence/dev-console.log 'EFFECTIVE root=DEBUG com.example=DEBUG verification.external=DEBUG'
check 'prod effective levels' contains docs/evidence/prod-console.log 'EFFECTIVE root=INFO com.example=INFO verification.external=INFO'
check 'prod all DEBUG and TRACE events suppressed' absent docs/evidence/prod-console.log '^[0-9].*[[:space:]](DEBUG|TRACE)[[:space:]]+[0-9]+ ---'
echo 'Overall verification: PASS'
