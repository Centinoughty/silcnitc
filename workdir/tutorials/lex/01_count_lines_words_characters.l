%option noyywrap

%{
    #include <stdio.h>
    int lines = 0, words = 0, chars = 0;
%}

%%

\n        { lines ++; }
[ \t]+    { /* ignore space and tab spaces */ }
[^ \t\n]+ { words ++; chars += yyleng; }
.         { chars ++; }

%%

int main() {
    yyin = fopen("sample.txt", "r");
    yylex();

    printf("Number of lines: %d\n", lines);
    printf("Number of words: %d\n", words);
    printf("Number of characters: %d\n", chars);

    return 0;
}
