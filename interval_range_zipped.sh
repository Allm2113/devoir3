#!/bin/bash
# Description: write an interval of lines (the last y lines from the first x lines)
# Usage: interval_nbLines.sh <filename> <nb_first_lines_x> <nb_last_lines_y>
# select the first x lines, select the last y lines, then redirect

zcat "$1" | head -n "$3" | tail -n "$(( $3 - $2 + 1 ))" > "interval_range_$(basename "$1" .gz)"
