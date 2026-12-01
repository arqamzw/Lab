%option noyywrap
%{
#include <stdio.h>
int command_count = 0, numeric_count = 0, identifier_count = 0;
int separator_count = 0, unknown_count = 0;
void token(const char *category, const char *lexeme) { printf("%-12s : %s\n", category, lexeme); }
%}
DIGIT       [0-9]
LETTER      [a-zA-Z_]
ID          {LETTER}({LETTER}|{DIGIT})*
ACCOUNT     ACCOUNT_[0-9]+
%%
"DEPOSIT"|"WITHDRAW"|"BALANCE"|"TRANSFER"|"TO" { token("COMMAND", yytext); command_count++; }
{ACCOUNT}             { token("ACCOUNT_ID", yytext); identifier_count++; }
{DIGIT}+              { token("INTEGER", yytext); numeric_count++; }
";"                   { token("SEPARATOR", yytext); separator_count++; }
[ \t\r\n]+            { /* ignore whitespace */ }
.                     { token("UNKNOWN", yytext); unknown_count++; }
%%
int main(int argc, char **argv) {
    if (argc > 1) { FILE *fp = fopen(argv[1], "r"); if (!fp) { perror(argv[1]); return 1; } yyin = fp; }
    yylex();
    printf("\n--- TOKEN SUMMARY ---\n");
    printf("COMMAND tokens : %d\n", command_count);
    printf("Numeric values : %d\n", numeric_count);
    printf("Account IDs    : %d\n", identifier_count);
    printf("Separators     : %d\n", separator_count);
    printf("Unknown chars  : %d\n", unknown_count);
    return 0;
}
