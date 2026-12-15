%{
    #include <stdio.h>
    #include <stdlib.h>

    int yylex(void);
    void yyerror(const char* s);
%}

%union {
    char ch;
}

%token <ch> LETTER

%left '+' '-'
%left '*' '/'

%%

start : expr '\n' { printf("\n"); exit(1); }
      ;

expr  : expr '+' expr { printf("+"); }
      | expr '-' expr { printf("-"); }
      | expr '*' expr { printf("*"); }
      | expr '/' expr { printf("/"); }
      | '(' expr ')'  { /* skip */ }
      | LETTER        { printf("%c", $1); }
      ;

%%

void yyerror(const char *s) {
    printf("Error: %s\n", s);
}

int main() {
    yyparse();
    return 0;
}
