#!/usr/bin/env bash

if [ "$#" -eq 0 ]; then
    echo "Usage: $0 <argument1> [argument2] ..." >&2
    exit 1
fi

echo "--- 1. Unquoted \$* ---"
echo 'Result: Arguments are split on spaces (WRONG)'
echo 'Loop count depends on word-splitting'
# Intentionally unquoted to demonstrate the incorrect behavior.
for arg in $*; do
    echo "Argument: '$arg'"
done

echo
echo '--- 2. Quoted "$*" ---'
echo 'Result: Loop runs once (WRONG)'
echo '"$*" expands to one string containing all arguments joined by spaces'
for arg in "$*"; do
    echo "Argument: '$arg'"
done

echo
echo '--- 3. Unquoted \$@ ---'
echo 'Result: Arguments are split on spaces (WRONG)'
echo 'The unquoted expansion is affected by word splitting'
# Intentionally unquoted to demonstrate the incorrect behavior.
for arg in $@; do
    echo "Argument: '$arg'"
done

echo
echo '--- 4. Quoted "$@" (Correct way) ---'
echo 'Result: Loop runs once per real argument (CORRECT)'
echo '"$@" preserves each argument as a separate item'
for arg in "$@"; do
    echo "Argument: '$arg'"
done