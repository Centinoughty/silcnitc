%option noyywrap

%{
    #include <stdio.h>
%}

%%

\/\/.* { printf("%s\n", yytext); }
.|\n   { /* ignore all other chars */ }

%%

int main() {
    yyin = fopen("sample.txt", "r");
    yylex();

    return 0;
}
