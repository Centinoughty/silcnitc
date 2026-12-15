%{
    #include <stdio.h>
    #include <stdlib.h>
    #include <string.h>

    int yylex(void);
    void yyerror(const char* s);

    char* buildPrefix(const char *op, char *a, char *b) {
        char *res = malloc(strlen(op) + strlen(a) + strlen(b) + 3);
        sprintf(res, "%s %s %s", op, a, b);
        free(a);
        free(b);
        return res;
    }
%}

%union {
    char *s;
}

%token <s> VAR

%type <s> expr

%left '+' '-'
%left '*' '/'

%%

start : expr '\n' { printf("%s\n", $1); exit(1); }
      ;

expr  : expr '+' expr { $$ = buildPrefix("+", $1, $3); }
      | expr '-' expr { $$ = buildPrefix("-", $1, $3); }
      | expr '*' expr { $$ = buildPrefix("*", $1, $3); }
      | expr '/' expr { $$ = buildPrefix("/", $1, $3); }
      | '(' expr ')'  { $$ = $2; }
      | VAR           { $$ = $1; }
      ;

%%

void yyerror(const char *s) {
    printf("Error: %s\n", s);
}

int main() {
    yyparse();
    return 0;
}
