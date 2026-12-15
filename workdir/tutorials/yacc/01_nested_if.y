%{
    #include <stdio.h>

    int yylex(void);
    void yyerror(const char *s);

    int max(int a, int b) {
        return (a > b) ? a : b;
    }
%}

%union {
    int num;
}

%token ID IF NUMBER RELOP
%type <num> stmt_list stmt

%%

prgrm     : stmt_list                    { printf("Maximum nesting: %d\n", $1); }
          ;

stmt_list : /* empty */                  { $$ = 0; }
          | stmt_list stmt               { $$ = max($1, $2); }
          ;

stmt      : IF '(' cond ')' '{' stmt_list '}' { $$ = 1 + $6; }
          | IF '(' cond ')' stmt         { $$ = 1 + $5; }
          | ID '=' operand ';'           { $$ = 0; }
          | ID ';'                       { $$ = 0; }
          ;

cond      : operand RELOP operand
          | operand
          ;

operand   : ID
          | NUMBER
          ;

%%

void yyerror(const char *s) {
    printf("Error\n");
}

int main() {
    yyparse();
    return 0;
}
