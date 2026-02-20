/* Token Definitions for Pascal-Zero Lexer */
/* Since we are not using yacc for A2, we define tokens here */

#ifndef TOKENS_H
#define TOKENS_H

/* Reserved Keywords */
#define AND         257
#define ARRAY       258
#define BEGIN       259
#define BREAK       260
#define CASE        261
#define CONTINUE    262
#define DIV         263
#define DO          264
#define DOWNTO      265
#define ELSE        266
#define END         267
#define EXTERN      268
#define FOR         269
#define FUNCTION    270
#define IF          271
#define MOD         272
#define NOT         273
#define OF          274
#define OR          275
#define OTHERWISE   276
#define PROCEDURE   277
#define PROGRAM     278
#define RECORD      279
#define REPEAT      280
#define RETURN      281
#define THEN        282
#define TO          283
#define UNTIL       284
#define VAR         285
#define WHILE       286
#define XOR         287

/* Identifiers and Constants */
#define IDENTIFIER      288
#define I_CONSTANT      289
#define F_CONSTANT      290
#define C_CONSTANT      291
#define STRING_LITERAL  292

/* Operators */
#define ASSIGN      293  /* := */
#define TH_OP       294  /* <=> (three-way comparison) */
#define NE_OP       295  /* <> (not equal) */
#define LE_OP       296  /* <= */
#define GE_OP       297  /* >= */

#endif /* TOKENS_H */
