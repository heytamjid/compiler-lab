%option noyywrap

%{
#include "cal.tab.h"
%}
delim [ \t\n]
ws {delim}+
digit [0-9]
number {digit}+
letter [A-Za-z]
id {letter}+

%%
{ws} {}

{number} {return NUM;}
"+" {return ADD;}
"-" {return SUB;}
{id} {return ID;}

%%