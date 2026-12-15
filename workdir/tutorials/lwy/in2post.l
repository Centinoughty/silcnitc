%{
    #include "y.tab.h"
%}

%%

[a-zA-Z] { yylval.ch = yytext[0]; return LETTER; }
[ \t]+   { /* skip */ }
\n       { return '\n'; }
.        { return yytext[0]; }

%%

int yywrap() {
    return 1;
}
