#!/usr/bin/env bash
# Tests for the libre-mobiledev-hooks scripts: one case per promise in the
# "What it does" table of ../README.md. Each case pipes one hook input (JSON,
# built with jq) into a hook and checks what it prints and that it exits 0.
#
# Needs bash and jq. Runs from any directory. Writes only inside a scratch
# folder that is removed on exit; TMPDIR points there, so the once-per-session
# marker of post-tool-use.sh lands there too.
# Prints one line per failed case, then "hooks tests: N passed, M failed".
# Exits 1 when a case fails, 2 when jq is missing.
set -u

command -v jq >/dev/null 2>&1 || { echo "hooks tests: jq is not on PATH" >&2; exit 2; }

HOOKS="$(cd "$(dirname "$0")/../hooks" && pwd)"
SCRATCH="$(mktemp -d)"
trap 'rm -rf "$SCRATCH"' EXIT
export TMPDIR="$SCRATCH"

passed=0
failed=0
out=""
rc=0

# run HOOK JSON: feed JSON to the hook, keep its stdout in $out and its exit code in $rc.
run() {
  out="$(bash "$HOOKS/$1" <<<"$2" 2>/dev/null)"
  rc=$?
}

# verdict NAME OK(0 or 1): count the case, print a line when it failed.
verdict() {
  if [ "$2" -eq 0 ] && [ "$rc" -eq 0 ]; then
    passed=$((passed + 1))
  else
    failed=$((failed + 1))
    echo "FAIL $1 (exit $rc, output: ${out:-none})"
  fi
}

file_input() { jq -cn --arg tool "$1" --arg path "$2" '{tool_name: $tool, tool_input: {file_path: $path}}'; }
bash_input() { jq -cn --arg cmd "$1" '{tool_name: "Bash", tool_input: {command: $cmd}}'; }
post_input() { jq -cn --arg path "$1" --arg session "$2" '{tool_name: "Write", tool_input: {file_path: $path}, session_id: $session}'; }
start_input() { jq -cn --arg cwd "$1" '{cwd: $cwd}'; }

is_ask() { jq -e '.hookSpecificOutput.permissionDecision == "ask"' <<<"$out" >/dev/null 2>&1; }
context_has() { jq -r '.hookSpecificOutput.additionalContext // empty' <<<"$out" 2>/dev/null | grep -q "$1"; }

# PreToolUse: asks before a tool reads or writes a sensitive file.
for f in .env .env.local app.pem a.key AuthKey_X.p8 cert.p12 release.jks upload.keystore \
  android/key.properties x.mobileprovision credentials.json secrets.yaml \
  android/app/google-services.json ios/Runner/GoogleService-Info.plist; do
  run pre-tool-use.sh "$(file_input Read "$f")"
  is_ask; verdict "pre-tool-use asks before Read $f" $?
done
run pre-tool-use.sh "$(file_input Write android/key.properties)"
is_ask; verdict "pre-tool-use asks before Write android/key.properties" $?

# PreToolUse: asks before a destructive command, or one that reads a sensitive file.
for c in 'rm -rf build' 'git push --force' 'git push -f origin main' 'git reset --hard HEAD~1' \
  'fastlane match nuke development' 'cat .env'; do
  run pre-tool-use.sh "$(bash_input "$c")"
  is_ask; verdict "pre-tool-use asks before Bash $c" $?
done

# PreToolUse: silent otherwise.
for f in .env.example lib/main.dart README.md; do
  run pre-tool-use.sh "$(file_input Read "$f")"
  [ -z "$out" ]; verdict "pre-tool-use is silent for Read $f" $?
done
for c in 'flutter test' 'ls -la' 'git push origin main'; do
  run pre-tool-use.sh "$(bash_input "$c")"
  [ -z "$out" ]; verdict "pre-tool-use is silent for Bash $c" $?
done

# PostToolUse: says so when the written file is empty, silent when it is not.
: > "$SCRATCH/empty.txt"
echo "text" > "$SCRATCH/full.txt"
run post-tool-use.sh "$(post_input "$SCRATCH/empty.txt" s1)"
context_has "empty"; verdict "post-tool-use reports an empty file after Write" $?
run post-tool-use.sh "$(post_input "$SCRATCH/full.txt" s1)"
[ -z "$out" ]; verdict "post-tool-use is silent for a file with content" $?

# PostToolUse: the test reminder comes once per session.
run post-tool-use.sh "$(post_input lib/main.dart s1)"
context_has "REMINDER"; verdict "post-tool-use reminds about tests after the first source change" $?
run post-tool-use.sh "$(post_input lib/other.dart s1)"
[ -z "$out" ]; verdict "post-tool-use prints no reminder the second time in a session" $?

# SessionStart: one line naming the platform in a mobile project, nothing elsewhere.
mkdir "$SCRATCH/flutter-app" "$SCRATCH/empty-dir"
: > "$SCRATCH/flutter-app/pubspec.yaml"
run session-start.sh "$(start_input "$SCRATCH/flutter-app")"
[ "$(grep -c '' <<<"$out")" -eq 1 ] && grep -q 'Flutter' <<<"$out"
verdict "session-start prints one line naming Flutter beside pubspec.yaml" $?
run session-start.sh "$(start_input "$SCRATCH/empty-dir")"
[ -z "$out" ]; verdict "session-start is silent in an empty folder" $?

echo "hooks tests: $passed passed, $failed failed"
[ "$failed" -eq 0 ]
