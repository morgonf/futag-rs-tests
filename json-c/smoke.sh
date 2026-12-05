#!/usr/bin/env bash
set -euo pipefail
root=$(cd "$(dirname "$0")" && pwd)
base="$root/json-c-json-c-0.18-20240915/.futag-fuzz-drivers-memcpy"
results="$root/../results/json-c"
mkdir -p "$results"
tmp=$(mktemp -d /tmp/futag-rs-smoke-XXXXXX)
trap 'rm -rf "$tmp"' EXIT
printf '{"a":1}' > "$tmp/input.json"
new_int="$base/json_object_new_int64/json_object_new_int64.1/json_object_new_int64.1.out"
parser="$base/json_tokener_parse/json_tokener_parse.1/json_tokener_parse.1.out"
fdp_base="$root/json-c-json-c-0.18-20240915/.futag-fuzz-drivers-fdp"
fdp_parser="$fdp_base/json_parse_int64/json_parse_int64.1/json_parse_int64.1.out"
set +e
"$new_int" "$tmp/input.json" > "$results/smoke-new-int.log" 2>&1
new_int_code=$?
"$parser" "$tmp/input.json" > "$results/smoke-tokener-parse.log" 2>&1
parser_code=$?
"$fdp_parser" "$tmp/input.json" > "$results/smoke-fdp-parse-int64.log" 2>&1
fdp_parser_code=$?
set -e
printf 'target\texit_code\njson_object_new_int64\t%s\njson_tokener_parse\t%s\nfdp_json_parse_int64\t%s\n' "$new_int_code" "$parser_code" "$fdp_parser_code" > "$results/smoke.tsv"
printf 'json_object_new_int64: %s\njson_tokener_parse: %s\nfdp_json_parse_int64: %s\n' "$new_int_code" "$parser_code" "$fdp_parser_code"
exit "$new_int_code"
