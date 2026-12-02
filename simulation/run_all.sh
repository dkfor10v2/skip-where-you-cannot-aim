#!/bin/sh
# Re-run all simulations of the paper (about 1-2 hours on two cores). Seeds and trial counts match results/.
# Uniform pi (Fig. 2, Table II): 100 trials per N, run in the chunks used for the paper.
# Fixed instruction 32 (Section VII-F): 50 trials per N.
cd "$(dirname "$0")"; mkdir -p rerun
cat <<'J' | xargs -P 2 -L 1 sh -c 'python3 simulate.py $0 $1 $2 > rerun/uniform_N$0_seed$2.jsonl'
4 62 74000
4 38 74062
5 27 75000
5 62 75027
5 11 75089
6 51 76000
6 49 76051
8 13 78000
8 62 78013
8 25 78075
10 35 80000
10 63 80035
10 2 80098
J
for N in 4 5 6 8; do echo $N; done | xargs -P 2 -I{} sh -c 'python3 simulate.py {} 50 9{}000 --instr 32 > rerun/instr32_N{}_seed9{}000.jsonl'
python3 tables.py rerun
