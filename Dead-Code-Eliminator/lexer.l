%{
#include <iostream>
#include <string>
#include <cstring>
#include "parser.tab.h"
using namespace std;
%}

%option noyywrap

%%

[ \t\r]+            ;
"{"                 { return T_SOL_PAR; }
"}"                 { return T_SAG_PAR; }
","                 { return T_VIRGUL; }
"="                 { return T_ESIT; }
";"                 { return T_NOK_VIRGUL; }
[\+\-\*\/\^]        { yylval.sVal = strdup(yytext); return T_ISLEM; }
[a-zA-Z][a-zA-Z0-9]* { yylval.sVal = strdup(yytext); return T_ID; }
\-?[0-9]+           { yylval.sVal = strdup(yytext); return T_SAYI; }
\n                  { return T_YENI_SATIR; }
.                   { }

%%
