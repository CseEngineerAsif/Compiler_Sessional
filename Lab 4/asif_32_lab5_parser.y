
%{
#include <stdio.h>

int yylex();
int yyerror(const char *s);
%}

%token DIGIT PLUS MULTIPLY INVALID

%start E

%%

E : E PLUS T
  | T
  ;

T : T MULTIPLY F
  | F
  ;

F : DIGIT
  ;

%%

int main()
{

    if (yyparse() == 0)
    {
        printf("Valid Expression\n");
    }
    else
    {
        printf("Invalid Expression\n");
    }

    return 0;
}

int yyerror(const char *s)
{
    printf("Syntax error\n");
    return 0;
}
