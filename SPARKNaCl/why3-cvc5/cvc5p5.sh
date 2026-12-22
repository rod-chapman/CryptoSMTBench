#!/usr/bin/env bash
R1=$(cvc5 --tlimit=10000 $1)
echo "DEF" $R1
R2=$(cvc5 --tlimit=5000 --decision=internal --sat-solver=minisat $1)
echo "DI" $R2
R3=$(cvc5 --tlimit=5000 --finite-model-find --enum-inst $1)
echo "FMFEI" $R3
R4=$(cvc5 --tlimit=5000 --miniscope-quant=off $1)
echo "MQO" $R4
echo $1,$R1,$R2,$R3,$R4
B=$(basename $1 .smt2)
echo $1,$R1,$R2,$R3,$R4 >$B.p5res
