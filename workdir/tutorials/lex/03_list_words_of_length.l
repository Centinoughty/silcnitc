%option noyywrap

%{
    #include <stdio.h>

    void to_upper(char *s) {
        for (int i = 0; s[i] != '\0'; i ++) {
            if ('a' <= s[i] && s[i] <= 'z') {
                printf("%c", s[i] - 'a' + 'A');
            } else {
                printf("%c", s[i]);
            }
        }

        printf("\n");
        return;
    }
%}

letter [a-zA-Z]

%%

[aA]{letter}{2} { to_upper(yytext); }
{letter}+       { /* ignore all other words */ }
.|\n            { /* ignore newline and other chars */ }

%%

int main() {
    yyin = fopen("sample.txt", "r");
    yylex();

    return 0;
}
