%option noyywrap
%{
#include <stdio.h>
int keyword_count = 0, identifier_count = 0, integer_count = 0;
int float_count = 0, rel_count = 0, assign_count = 0;
int arithmetic_count = 0, separator_count = 0;
void token(const char *category, const char *lexeme) { printf("%-12s : %s\n", category, lexeme); }
%}
DIGIT       [0-9]
LETTER      [a-zA-Z_]
ID          {LETTER}({LETTER}|{DIGIT})*
FLOATNUM    {DIGIT}+\.{DIGIT}+
INTNUM      {DIGIT}+
%%
"int"|"float"|"if"|"print"   { token("KEYWORD", yytext); keyword_count++; }
{FLOATNUM}                   { token("FLOAT", yytext); float_count++; }
{INTNUM}                     { token("INTEGER", yytext); integer_count++; }
"<="|">="|"=="|"!="|"<"|">" { token("REL_OP", yytext); rel_count++; }
"="                          { token("ASSIGN_OP", yytext); assign_count++; }
"+"|"-"|"*"|"/"|"%"          { token("ARITH_OP", yytext); arithmetic_count++; }
";"|","|"("|")"|"{"|"}"     { token("SEPARATOR", yytext); separator_count++; }
"//".*                       { /* ignore single-line comment */ }
"/*"([^*]|\*+[^*/])*\*+"/"  { /* ignore block comment */ }
[ \t\r\n]+                   { /* ignore whitespace */ }
{ID}                         { token("IDENTIFIER", yytext); identifier_count++; }
.                            { token("UNKNOWN", yytext); }
%%
int main(int argc, char **argv) {
    if (argc > 1) { FILE *fp = fopen(argv[1], "r"); if (!fp) { perror(argv[1]); return 1; } yyin = fp; }
    yylex();
    printf("\n--- TOKEN SUMMARY ---\n");
    printf("KEYWORD       : %d\n", keyword_count);
    printf("IDENTIFIER    : %d\n", identifier_count);
    printf("INTEGER       : %d\n", integer_count);
    printf("FLOAT         : %d\n", float_count);
    printf("REL_OP        : %d\n", rel_count);
    printf("ASSIGN_OP     : %d\n", assign_count);
    printf("ARITH_OP      : %d\n", arithmetic_count);
    printf("SEPARATOR     : %d\n", separator_count);
    return 0;
}
