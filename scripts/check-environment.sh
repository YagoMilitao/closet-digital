#!/usr/bin/env bash
set -u
for cmd in 'git --version' 'python3 --version'; do
  printf '\n$ %s\n' "$cmd"
  case "$cmd" in
    'git --version') git --version ;;
    'python3 --version') python3 --version ;;
  esac
done
if [ "$(uname -s)" != Darwin ]; then
  printf '\nXcode verification: NOT RUN (requires macOS).\n'
  exit 0
fi
sw_vers
uname -m
xcode-select -p
xcodebuild -version
swift --version
xcodebuild -showsdks
xcrun simctl list devices available
printf '\nConfirm actual iPhone/Watch models, OS versions and signing with owner. No settings changed.\n'
