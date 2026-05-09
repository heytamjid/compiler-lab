%option noyywrap

%{

%}
delim [ \t\n]
ws {delim}+
digit [0-9]
number {digit}+
letter [A-Za-z]
id {letter}+
%%
{ws} {}
"if" {printf("%s IF\n", yytext);}
{number} {printf("%s NUM\n", yytext);}
"+" {printf("%s ADD\n", yytext);}
"==" {printf("%s EQ\n", yytext);}
{id} {printf("%s ID\n", yytext);}
"(" {printf("%s LP\n", yytext);}
")" {printf("%s RP\n", yytext);}
"{" {printf("%s LB\n", yytext);}
"}" {printf("%s RB\n", yytext);}

%%

int main(){
    yylex();
    return 0;
}