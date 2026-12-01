%option noyywrap
%{
#include <stdio.h>
int keyword_count = 0, employee_id_count = 0, identifier_count = 0;
int integer_count = 0, assign_count = 0, arithmetic_count = 0;
int separator_count = 0, unknown_count = 0;
void token(const char *category, const char *lexeme) { printf("%-12s : %s\n", category, lexeme); }
%}
DIGIT       [0-9]
LETTER      [a-zA-Z_]
ID          {LETTER}({LETTER}|{DIGIT})*
EMPID       E[0-9]+
%%
"EMPLOYEE"|"SALARY"|"BONUS"|"DEDUCTION"|"NET" { token("KEYWORD", yytext); keyword_count++; }
{EMPID}                  { token("EMPLOYEE_ID", yytext); employee_id_count++; }
{DIGIT}+                 { token("INTEGER", yytext); integer_count++; }
"="                      { token("ASSIGN_OP", yytext); assign_count++; }
"+"|"-"|"*"|"/"|"%"     { token("ARITH_OP", yytext); arithmetic_count++; }
";"|"("|")"|"{"|"}"    { token("SEPARATOR", yytext); separator_count++; }
[ \t\r\n]+               { /* ignore whitespace */ }
{ID}                     { token("IDENTIFIER", yytext); identifier_count++; }
.                        { token("UNKNOWN", yytext); unknown_count++; }
%%
int main(int argc, char **argv) {
    if (argc > 1) { FILE *fp = fopen(argv[1], "r"); if (!fp) { perror(argv[1]); return 1; } yyin = fp; }
    yylex();
    printf("\n--- TOKEN SUMMARY ---\n");
    printf("KEYWORD       : %d\n", keyword_count);
    printf("EMPLOYEE IDs  : %d\n", employee_id_count);
    printf("IDENTIFIER    : %d\n", identifier_count);
    printf("INTEGER       : %d\n", integer_count);
    printf("ASSIGN_OP     : %d\n", assign_count);
    printf("ARITH_OP      : %d\n", arithmetic_count);
    printf("SEPARATOR     : %d\n", separator_count);
    printf("UNKNOWN       : %d\n", unknown_count);
    return 0;
}
