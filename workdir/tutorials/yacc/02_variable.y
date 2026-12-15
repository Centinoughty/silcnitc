%{
    #include <stdio.h>

    int yylex(void);
    void yyerror(const char *s);

    char varName[100];
    int pos = 0;
%}

%union {
    char ch;
}

%token <ch> DIGIT LETTER

%%

prgrm : 
      | prgrm line
      ;

line  : '\n'
      | var '\n'   {
                       varName[pos ++] = '\0';
                       printf("valid: %s\n", varName);
                       pos = 0;
                   }
      | error '\n' { 
                       pos = 0;
                       yyerrok; 
                   }
      ;

var   : LETTER     { varName[pos ++] = $1; } rem
      ;

rem   : /* empty */
      | rem DIGIT  { varName[pos ++] = $2; }
      | rem LETTER { varName[pos ++] = $2; }
      ;

%%

void yyerror(const char *s) {
    printf("Error\n");
}

int main() {
    yyparse();
    return 0;
}
