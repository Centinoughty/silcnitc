%{
    #include <string.h>
    #include "y.tab.h"
%}

%%

[a-zA-Z]+ { yylval.s = strdup(yytext); return VAR; }
[ \t]+    { /* skip */ }
\n        { return '\n'; }
.         { return yytext[0]; }

%%

int yywrap() {
    return 1;
}
