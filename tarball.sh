#!/bin/bash

# Copyright (©) 2003-2026 Teus Benschop.

# This program is free software; you can redistribute it and/or modify
# it under the terms of the GNU General Public License as published by
# the Free Software Foundation; either version 3 of the License, or
# (at your option) any later version.

# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# GNU General Public License for more details.

# You should have received a copy of the GNU General Public License
# along with this program; if not, write to the Free Software
# Foundation, Inc., 51 Franklin Street, Fifth Floor, Boston, MA 02110-1301 USA.

set -e

cd "$(dirname "${BASH_SOURCE[0]}")"
cd ../cloud

echo Check no uncommitted or untracked files in git
status="$(git status --porcelain)"
if [[ -n "$status" ]]; then
    echo "Error: uncommitted files in $(pwd):"
    echo "$status"
    false
fi

cmake -B build
rm -f build/bibledit*.gz
cmake --build build --target dist
cp ../cloud/build/bibledit-5*.gz ~/Desktop
echo The tarball was copied to the Desktop
echo All tasks completed without error
