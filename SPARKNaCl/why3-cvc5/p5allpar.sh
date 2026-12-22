#!/usr/bin/env bash
ls *.smt2 | parallel -j15 --bar ./cvc5p5.sh {}
cat *.p5res | sort >all.p5res
