%{
    #include "y.tab.h"
%}

%%

[a-zA-Z]+ { yylval.s = yytext; return VAR; }
[ \t]+    { /* skip */ }
\n        { return '\n'; }
.         { return yytext[0]; }

%%

int yywrap() {
    return 1;
}
