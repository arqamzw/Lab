%option noyywrap yylineno
%{
#include <stdio.h>
int keyword_count = 0, identifier_count = 0, integer_count = 0;
int rel_count = 0, assign_count = 0, separator_count = 0, unknown_count = 0;
void token(const char *category, const char *lexeme) { printf("Line %-3d %-12s : %s\n", yylineno, category, lexeme); }
%}
DIGIT       [0-9]
LETTER      [a-zA-Z_]
ID          {LETTER}({LETTER}|{DIGIT})*
%%
"TURN_ON"|"TURN_OFF"|"SET_TEMPERATURE"|"IF" { token("KEYWORD", yytext); keyword_count++; }
"<="|">="|"=="|"!="|"<"|">" { token("REL_OP", yytext); rel_count++; }
"="                     { token("ASSIGN_OP", yytext); assign_count++; }
{DIGIT}+                { token("INTEGER", yytext); integer_count++; }
";"|"("|")"|"{"|"}"   { token("SEPARATOR", yytext); separator_count++; }
[ \t\r]+                { /* ignore horizontal whitespace */ }
\n                      { /* yylineno is updated by Flex */ }
{ID}                    { token("IDENTIFIER", yytext); identifier_count++; }
.                       { token("UNKNOWN", yytext); unknown_count++; }
%%
int main(int argc, char **argv) {
    if (argc > 1) { FILE *fp = fopen(argv[1], "r"); if (!fp) { perror(argv[1]); return 1; } yyin = fp; }
    yylex();
    printf("\n--- TOKEN SUMMARY ---\n");
    printf("KEYWORD       : %d\n", keyword_count);
    printf("IDENTIFIER    : %d\n", identifier_count);
    printf("INTEGER       : %d\n", integer_count);
    printf("REL_OP        : %d\n", rel_count);
    printf("ASSIGN_OP     : %d\n", assign_count);
    printf("SEPARATOR     : %d\n", separator_count);
    printf("UNKNOWN       : %d\n", unknown_count);
    return 0;
}
