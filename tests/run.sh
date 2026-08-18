#!/bin/bash

set -euo pipefail

while read -r exe
do
	printf '[test] [%s] running %s ' "$(date '+%Y-%m-%d %H:%M:%S')" "$exe"
	$exe
	printf '\n'
done < <(find tests -name '*_test' -type f -executable)
