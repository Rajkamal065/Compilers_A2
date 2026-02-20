
%e  1019
%p  2807
%n  371
%k  284
%a  1213
%o  1117
%option caseless

D   [0-9]
L   [a-zA-Z]
A   [a-zA-Z0-9_]
H   [a-fA-F0-9]
WS  [ \t\v\f\r]

%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "tokens.h"

int line_num = 1;
int col_num = 1;
int token_position = 1;  // Position of token in current line

/* Function to print token information */
void print_token(const char *token_name, int token_type, const char *lexeme);
static void comment(void);
static int check_type(void);
void yyerror(const char *msg);
%}
%%
"(*"                                    { comment(); }
"//".*                                    { /* consume //-comment */ }

and        { print_token("AND", AND, yytext); return(AND); }
array      { print_token("ARRAY", ARRAY, yytext); return(ARRAY); }
begin      { print_token("BEGIN", BEGIN, yytext); return(BEGIN); }
break      { print_token("BREAK", BREAK, yytext); return(BREAK); }
case       { print_token("CASE", CASE, yytext); return(CASE); }
continue   { print_token("CONTINUE", CONTINUE, yytext); return(CONTINUE); }
div        { print_token("DIV", DIV, yytext); return(DIV); }
do         { print_token("DO", DO, yytext); return(DO); }
downto     { print_token("DOWNTO", DOWNTO, yytext); return(DOWNTO); }
else       { print_token("ELSE", ELSE, yytext); return(ELSE); }
end        { print_token("END", END, yytext); return(END); }
extern     { print_token("EXTERN", EXTERN, yytext); return(EXTERN); }
for        { print_token("FOR", FOR, yytext); return(FOR); }
function   { print_token("FUNCTION", FUNCTION, yytext); return(FUNCTION); }
if         { print_token("IF", IF, yytext); return(IF); }
mod        { print_token("MOD", MOD, yytext); return(MOD); }
not        { print_token("NOT", NOT, yytext); return(NOT); }
of         { print_token("OF", OF, yytext); return(OF); }
or         { print_token("OR", OR, yytext); return(OR); }
otherwise  { print_token("OTHERWISE", OTHERWISE, yytext); return(OTHERWISE); }
procedure  { print_token("PROCEDURE", PROCEDURE, yytext); return(PROCEDURE); }
program    { print_token("PROGRAM", PROGRAM, yytext); return(PROGRAM); }
record     { print_token("RECORD", RECORD, yytext); return(RECORD); }
repeat     { print_token("REPEAT", REPEAT, yytext); return(REPEAT); }
return     { print_token("RETURN", RETURN, yytext); return(RETURN); }
then       { print_token("THEN", THEN, yytext); return(THEN); }
to         { print_token("TO", TO, yytext); return(TO); }
until      { print_token("UNTIL", UNTIL, yytext); return(UNTIL); }
var        { print_token("VAR", VAR, yytext); return(VAR); }
while      { print_token("WHILE", WHILE, yytext); return(WHILE); }
xor        { print_token("XOR", XOR, yytext); return(XOR); }

{L}{A}*					{ int tok = check_type(); print_token("IDENTIFIER", tok, yytext); return tok; }

(?-i:0x){H}+            { print_token("I_CONSTANT", I_CONSTANT, yytext); return I_CONSTANT; }
{D}+\.{D}*|\.{D}+      { print_token("F_CONSTANT", F_CONSTANT, yytext); return F_CONSTANT; }
{D}+                    { print_token("I_CONSTANT", I_CONSTANT, yytext); return I_CONSTANT; }
'[^'\n]'                { print_token("C_CONSTANT", C_CONSTANT, yytext); return C_CONSTANT; }
(\"[^"\n]*\"{WS}*)+      { print_token("STRING_LITERAL", STRING_LITERAL, yytext); return STRING_LITERAL; }

":="                    { print_token("ASSIGN", ASSIGN, yytext); return ASSIGN; }
"<=>"                   { print_token("TH_OP", TH_OP, yytext); return TH_OP; }
"<>"                    { print_token("NE_OP", NE_OP, yytext); return NE_OP; }
"<="                    { print_token("LE_OP", LE_OP, yytext); return LE_OP; }
">="                    { print_token("GE_OP", GE_OP, yytext); return GE_OP; }
";"                     { print_token("SEMICOLON", ';', yytext); return ';'; }
","                     { print_token("COMMA", ',', yytext); return ','; }
":"                     { print_token("COLON", ':', yytext); return ':'; }
"="                     { print_token("EQUAL", '=', yytext); return '='; }
"("                     { print_token("LPAREN", '(', yytext); return '('; }
")"                     { print_token("RPAREN", ')', yytext); return ')'; }
"["                     { print_token("LBRACKET", '[', yytext); return '['; }
"]"                     { print_token("RBRACKET", ']', yytext); return ']'; }
"."                     { print_token("DOT", '.', yytext); return '.'; }
"^"                     { print_token("CARET", '^', yytext); return '^'; }
"@"                     { print_token("AT", '@', yytext); return '@'; }
"-"                     { print_token("MINUS", '-', yytext); return '-'; }
"+"                     { print_token("PLUS", '+', yytext); return '+'; }
"*"                     { print_token("STAR", '*', yytext); return '*'; }
"/"                     { print_token("SLASH", '/', yytext); return '/'; }
"<"                     { print_token("LT", '<', yytext); return '<'; }
">"                     { print_token("GT", '>', yytext); return '>'; }

\n                      { line_num++; col_num = 1; token_position = 1; }  // Reset position on new line
{WS}+					{ col_num += yyleng; /* whitespace separates tokens */ }
.					    { fprintf(stderr, "Error at line %d, col %d: Unexpected character '%s'\n", line_num, col_num, yytext); col_num++; }

%%

int yywrap(void)        /* called at end of input */
{
    return 1;           /* terminate now */
}

static void comment(void)
{
    int c;

    while ((c = input()) != 0)
    {
        if (c == '\n')
        {
            line_num++;
            col_num = 1;
            token_position = 1;
        }
        
        if (c == '*')
        {
            while ((c = input()) == '*')
            {
                if (c == '\n')
                {
                    line_num++;
                    col_num = 1;
                    token_position = 1;
                }
            }

            if (c == ')')
                return;

            if (c == 0)
                break;
                
            if (c == '\n')
            {
                line_num++;
                col_num = 1;
                token_position = 1;
            }
        }
    }

    yyerror("Unterminated comment");
}

static int check_type(void)
{
    /* For A2, we don't have a symbol table, so all identifiers are just IDENTIFIER */
    return IDENTIFIER;
}

void print_token(const char *token_name, int token_type, const char *lexeme)
{
    printf("%-20s %-10d %-25s %-6d %-8d %-8d\n", token_name, token_type, lexeme, line_num, yyleng, token_position);
    col_num += yyleng;
    token_position++;  // Increment position for next token in line
}

void yyerror(const char *msg)
{
    fprintf(stderr, "Error (line %d, col %d): %s\n", line_num, col_num, msg);
}

int main(int argc, char **argv)
{
    FILE *input_file = NULL;
    
    if (argc > 1) {
        input_file = fopen(argv[1], "r");
        if (!input_file) {
            fprintf(stderr, "Error: Cannot open file '%s'\n", argv[1]);
            return 1;
        }
        yyin = input_file;
    }
    
    // Print table header
    printf("\n");
    printf("=");
    for (int i = 0; i < 85; i++) printf("=");
    printf("\n");
    printf("%-20s %-10s %-25s %-6s %-8s %-8s\n", "TOKEN", "ID", "LEXEME", "LINE", "LENGTH", "POSITION");
    printf("=");
    for (int i = 0; i < 85; i++) printf("=");
    printf("\n");
    
    while (yylex() != 0);
    
    printf("=");
    for (int i = 0; i < 85; i++) printf("=");
    printf("\n\n");
    
    if (input_file) {
        fclose(input_file);
    }
    
    return 0;
}
