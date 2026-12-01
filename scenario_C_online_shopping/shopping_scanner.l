%option noyywrap
%{
#include <stdio.h>
int keyword_count = 0, identifier_count = 0, integer_count = 0;
int separator_count = 0, unknown_count = 0;
void token(const char *category, const char *lexeme) { printf("%-12s : %s\n", category, lexeme); }
%}
DIGIT       [0-9]
LETTER      [a-zA-Z_]
ID          {LETTER}({LETTER}|{DIGIT})*
ORDERID     ORDER_[0-9]+
%%
"ORDER"|"PRICE"|"CANCEL"  { token("KEYWORD", yytext); keyword_count++; }
{ORDERID}                 { token("ORDER_ID", yytext); identifier_count++; }
{ID}                      { token("IDENTIFIER", yytext); identifier_count++; }
{DIGIT}+                  { token("INTEGER", yytext); integer_count++; }
";"                       { token("SEPARATOR", yytext); separator_count++; }
[ \t\r\n]+                { /* ignore whitespace */ }
.                         { token("UNKNOWN", yytext); unknown_count++; }
%%
int main(int argc, char **argv) {
    if (argc > 1) { FILE *fp = fopen(argv[1], "r"); if (!fp) { perror(argv[1]); return 1; } yyin = fp; }
    yylex();
    printf("\n--- TOKEN SUMMARY ---\n");
    printf("KEYWORD       : %d\n", keyword_count);
    printf("IDENTIFIER    : %d\n", identifier_count);
    printf("INTEGER       : %d\n", integer_count);
    printf("SEPARATOR     : %d\n", separator_count);
    printf("UNKNOWN       : %d\n", unknown_count);
    return 0;
}
