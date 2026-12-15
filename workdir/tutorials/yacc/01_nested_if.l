%{
    #include "y.tab.h"
%}

letter [a-zA-Z_]
number [0-9]

%%

"if"                         { return IF; }
"=="|"!="|"<="|">="|"<"|">"  { return RELOP; }
{number}+                    { return NUMBER; }
{letter}({letter}|{number})* { return ID; }
[ \t\r\n]+                   { /* skip whitespaces */ }
.                            { return yytext[0]; }

%%

int yywrap(void) {
    return 1;
}
