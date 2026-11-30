%{
#include "parser.tab.h"
%}

%%

[0-9]       { return DIGIT; }

"+"         { return PLUS; }

"*"         { return MULTIPLY; }

[ \t\n]+    { /* Ignore whitespace */ }

.           { return INVALID; }

%%

int yywrap()
{
    return 1;
}




