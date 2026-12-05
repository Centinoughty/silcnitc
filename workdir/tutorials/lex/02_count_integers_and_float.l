%option noyywrap

%{
    #include <stdio.h>
    int cntA = 0, cntB = 0;
%}

number [0-9]

%%

[-+]?{number}+            { cntA ++; }
[-+]?{number}+\.{number}+ { cntB ++; }
.|\n                      { /* ignore all other charecters */ }

%%

int main() {
    yyin = fopen("sample.txt", "r");
    yylex();

    printf("Number of integers: %d\n", cntA);
    printf("Number of float: %d\n", cntB);

    return 0;
}
