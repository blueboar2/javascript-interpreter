%using JSParser.AST
%using JSParser.AST.ASTTypes

%namespace Blueboar
%partial
%visibility internal

%union {
    public ASTDoubleNumber double_num;       /* double numbers */
    public ASTString str;                    /* strings */

    public ASTException exception;                              /* exceptions */
    public AssertThrowsStatement assert_throws;                 /* assert throws */
    public AssertSameValueStatement assert_samevalue;           /* assert throws */
    public ASTCheckingOperator checking_operator;               /* checking operator */
    public ASTCompareExpression compare_expression;             /* compare expression */
    public IFStatement if_statement;                            /* if statement */
    public ASTFunction function_statement;                      /* function statement */
    public IASTExpression expression;                           /* expression */
    public IASTStatement statement;                             /* statement */
    public ASTStatementList statement_list;                     /* statement list */
}

%start program

%token STRICT
%token <str> STRING
%token OBRACKET
%token CBRACKET
%token OCBRACKET
%token CCBRACKET
%token SEMICOLON
%token COMMA
%token IF
%token <double_num> DOUBLE_NUMBER
%token <double_num> UNICODE_SYMBOL
%token NOT_EQUAL_STRICT
%token FUNCTION
%token <str> VARIABLE_NAME
%token THROW
%token EXCEPTION
%token ASSERTTHROWS
%token ASSERTSAMEVALUE
%token REFERENCEERROR
%token MINUS
%token PLUS
%token DONOTEVALUATE

%type <exception> throw_statement
%type <statement_list> statement_list
%type <expression> expr
%type <expression> expression_statement
%type <statement> statement
%type <compare_expression> compare_expression
%type <checking_operator> checking_operator
%type <if_statement> if_statement
%type <function_statement> function_statement
%type <assert_throws> assert_throws_statement
%type <assert_samevalue> assert_samevalue_statement

%left NOT_EQUAL_STRICT

%%

program
    : statement_list
    {
        ASTStatementList statement_list = $1;
        ASTProgram program = new ASTProgram(statement_list);
        ContextData.program = program;
    }
    ;

statement_list
    : 
    {
        $$ = new ASTStatementList();
    }
    | statement_list statement
    {
        ASTStatementList list = $1;
        IASTStatement statement = $2;

        $1.AddStatement($2);
        $$ = $1;
    }
    ;

statement
    : if_statement
    {
        IFStatement statement = $1;
        $$ = (IASTStatement) statement;
    }
    | assert_throws_statement SEMICOLON
    {
        AssertThrowsStatement statement = $1;
        $$ = (IASTStatement) statement;
    }
    | assert_samevalue_statement SEMICOLON
    {
        AssertSameValueStatement statement = $1;
        $$ = (IASTStatement) statement;
    }
    | throw_statement SEMICOLON
    {
        ASTException statement = $1;
        $$ = (IASTStatement) statement;
    }
    | function_statement
    {
        ASTFunction function = $1;
        $$ = (IASTStatement) function;
    }
    | expression_statement
    {
        IASTExpression expression = $1;
        $$ = (IASTStatement) expression;
    }
    | expression_statement SEMICOLON
    {
        IASTExpression expression = $1;
        $$ = (IASTStatement) expression;
    }
    | DONOTEVALUATE SEMICOLON
    {
        ContextData.doNotEvaluate = true;
        $$ = null;
    }
    | STRICT
    {
        ContextData.strict = true;
        $$ = null;
    }
    ;

expression_statement
    : expr
    {
        $$ = $1;
    }
    ;

expr
    : DOUBLE_NUMBER
    {
        ASTDoubleNumber expr = $1;
        $$ = (IASTExpression) expr;
    }
    | compare_expression
    {
        ASTCompareExpression expr = $1;
        $$ = (IASTExpression) expr;
    }
    | VARIABLE_NAME
    {
        ASTVariableName name = new ASTVariableName($1.inside_string);
        $$ = (IASTExpression) name;
    }
    | expr MINUS expr
    {
        IASTExpression left_expr = $1;
        IASTExpression right_expr = $3;

        ASTMinusExpression expr = new ASTMinusExpression(left_expr, right_expr);
        $$ = (IASTExpression) expr;
    }
    | expr PLUS expr
    {
        IASTExpression left_expr = $1;
        IASTExpression right_expr = $3;

        ASTPlusExpression expr = new ASTPlusExpression(left_expr, right_expr);
        $$ = (IASTExpression) expr;
    }
    ;

compare_expression
    : expr checking_operator expr
    {
        IASTExpression left = $1;
        ASTCheckingOperator op = $2;
        IASTExpression right = $3;

        $$ = new ASTCompareExpression(left, op, right);
    }
    ;

checking_operator
    : NOT_EQUAL_STRICT
    {
        $$ = ASTCheckingOperator.StrictNotEqual;
    }
    ;

throw_statement
    : EXCEPTION OBRACKET STRING CBRACKET
    {
      ASTString exception_string = $3;
      $$ = new ASTException(exception_string);
    }
    ;

if_statement
    : IF OBRACKET expr CBRACKET OCBRACKET statement_list CCBRACKET
    {
        IASTExpression exp = $3;
        ASTStatementList list = $6;

        $$ = new IFStatement(exp, list);
    }
    ;

function_statement
    : FUNCTION OBRACKET CBRACKET OCBRACKET statement_list CCBRACKET
    {
        ASTStatementList list = $5;

        $$ = new ASTFunction(list);
    }
    ;

assert_throws_statement
    : ASSERTTHROWS OBRACKET REFERENCEERROR COMMA function_statement CBRACKET
    {
        ASTException exception = new ASTException(new ASTString("ReferenceError"));
        ASTFunction function = $5;

        $$ = new AssertThrowsStatement(exception, function); 
    }
    ;

assert_samevalue_statement
    : ASSERTSAMEVALUE OBRACKET expr COMMA expr COMMA STRING CBRACKET
    {
        ASTException exception = new ASTException($7);
        IASTExpression expression_left = $3;
        IASTExpression expression_right = $5;
        $$ = new AssertSameValueStatement(expression_left, expression_right, exception); 
    }
    | ASSERTSAMEVALUE OBRACKET expr COMMA expr CBRACKET
    {
        ASTException exception = new ASTException(new ASTString(""));
        IASTExpression expression_left = $3;
        IASTExpression expression_right = $5;
        $$ = new AssertSameValueStatement(expression_left, expression_right, exception); 
    }
    ;

%%
