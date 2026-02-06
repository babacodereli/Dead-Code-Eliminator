#!/bin/bash

rm -f lex.yy.c parser.tab.c parser.tab.h proje lex.yy.cpp parser.tab.cpp

bison -d parser.y
flex lexer.l

mv parser.tab.c parser.tab.cpp
mv lex.yy.c lex.yy.cpp

g++ parser.tab.cpp lex.yy.cpp -o proje -std=c++11

if [ ! -f "proje" ]; then
    echo "HATA: Derleme basarisiz!"
    exit 1
fi

INPUT_FILE="input.txt"
if [ ! -z "$1" ]; then
    INPUT_FILE="$1"
fi

if [ ! -f "$INPUT_FILE" ]; then
    echo "Hata: Dosya bulunamadi."
    exit 1
fi

tail -r "$INPUT_FILE" > temp_reversed.txt

./proje < temp_reversed.txt > temp_output.txt

tail -r temp_output.txt > final_result.txt

cat final_result.txt

rm temp_reversed.txt temp_output.txt lex.yy.cpp parser.tab.cpp parser.tab.h
