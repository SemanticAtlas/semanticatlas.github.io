default:
    @just --list

serve:
    hugo server

build:
    hugo --panicOnWarning

check:
    ./tests/site.sh
