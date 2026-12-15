%{
    #include "y.tab.h"
%}

%%

[a-zA-Z] { yylval.ch = yytext[0]; return LETTER; }
[0-9]    { yylval.ch = yytext[0]; return DIGIT; }
\n       { return '\n'; }
.        { return yytext[0]; }

%%

int yywrap(void) {
    return 1;
}
