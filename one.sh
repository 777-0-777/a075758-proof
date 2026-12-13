#!/bin/sh
# usage: THREADS=1|2 sh one.sh N
n=$1
T=${THREADS:-1}
if [ "$T" -gt 1 ]; then PS=8G; else PS=3G; fi
printf 'default(nbthreads, %s)\ndefault(threadsizemax, "3G")\ndefault(parisizemax, "%s")\nread("check.gp")\nprint(%s, "  ", check(%s, 1))\n' "$T" "$PS" "$n" "$n" > run_$n.gp
timeout 19000 gp -q run_$n.gp < /dev/null 2>/dev/null > res_$n.txt
