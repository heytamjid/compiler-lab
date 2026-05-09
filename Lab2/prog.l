%option noyywrap

%{
#include "prog.tab.h"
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
">" { return GT;}
"-" {return SUB;}
"int" {return INT;}
"if" {return IF;}
"else" {return ELSE;}
"while" {return WHILE;}
{id} {return ID;}
"(" {return LP;}
")" {return RP;}
"{" {return LB;}
"}" {return RB;}
"=" {return ASSIGN;}
"==" {return EQ;}
";" {return SEMI;}

%%