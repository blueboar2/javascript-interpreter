%using JSParser.AST;
%using JSParser.AST.ASTTypes;

%namespace Blueboar
%visibility internal
%tokentype Tokens

%%

"\"use strict\";"	{ return (int)Tokens.STRICT; }

"//".*		{}

\/\*([^*]|\*+[^/*])*\*+\/		{}

[ \t\r\n]+		{}

'.*'		{ 
				yylval.str = new ASTString(yytext.Substring(1, yytext.Length - 2));
				return (int)Tokens.STRING; 
			}

"("			{ return (int)Tokens.OBRACKET; }

")"			{  return (int)Tokens.CBRACKET; }

"{"			{  return (int)Tokens.OCBRACKET; }

"}"			{  return (int)Tokens.CCBRACKET; }

";"			{  return (int)Tokens.SEMICOLON; }

","			{  return (int)Tokens.COMMA; }

"-"			{  return (int)Tokens.MINUS; }

"+"			{  return (int)Tokens.PLUS; }

"if"		{ return (int)Tokens.IF; }

[0-9]+[eE][\+\-]*[0-9]+    { 
						yylval.double_num = new ASTDoubleNumber(double.Parse(yytext, CultureInfo.InvariantCulture));
						return (int)Tokens.DOUBLE_NUMBER;
					}

[0-9]*\.[0-9]+[eE][\+\-]?[0-9]+    { 
						yylval.double_num = new ASTDoubleNumber(double.Parse(yytext, CultureInfo.InvariantCulture));
						return (int)Tokens.DOUBLE_NUMBER;
					}

[0-9]+\.[0-9]*[eE][\+\-]?[0-9]+    { 
						yylval.double_num = new ASTDoubleNumber(double.Parse(yytext, CultureInfo.InvariantCulture));
						return (int)Tokens.DOUBLE_NUMBER;
					}

[0-9]*\.[0-9]+    { 
						yylval.double_num = new ASTDoubleNumber(double.Parse(yytext, CultureInfo.InvariantCulture));
						return (int)Tokens.DOUBLE_NUMBER;
					}
[0-9]+\.[0-9]*    { 
						yylval.double_num = new ASTDoubleNumber(double.Parse(yytext, CultureInfo.InvariantCulture));
						return (int)Tokens.DOUBLE_NUMBER;
					}

0[0-7]+ {
    if (ContextData.strict) {
	    Console.WriteLine("Found OLD octal version in STRICT mode");
        Console.WriteLine(ContextData.program_string);
        throw new Exception("OLD octal version in STRICT mode: " + yytext);
	}

    string oldOctValue = yytext.Substring(1);
    int oldOctResult = Convert.ToInt32(oldOctValue, 8);
    
    yylval.double_num = new ASTDoubleNumber(oldOctResult);
    return (int)Tokens.DOUBLE_NUMBER;
	}

00[oO][0-7]* {
	    Console.WriteLine("Found oct with 00o or 00O");
        Console.WriteLine(ContextData.program_string);
        throw new Exception("Found oct with 00o or 00O: " + yytext);
}

0[oO][0-7]* {
    if (yytext.Length == 2) {
	    Console.WriteLine("Found oct with only 0o or 0O");
        Console.WriteLine(ContextData.program_string);
        throw new Exception("Found oct with only 0o or 0O: " + yytext);
    }

    string octValue = yytext.Substring(2);
    int octResult = Convert.ToInt32(octValue, 8);
    
    yylval.double_num = new ASTDoubleNumber(octResult);
    return (int)Tokens.DOUBLE_NUMBER;
	}

00[xX][0-9a-fA-F]* {
	    Console.WriteLine("Found hex with 00x or 00X");
        Console.WriteLine(ContextData.program_string);
        throw new Exception("Found hex with 00x or 00X: " + yytext);
}

0[xX][0-9a-fA-F]* {
    if (yytext.Length == 2) {
	    Console.WriteLine("Found hex with only 0x or 0X");
        Console.WriteLine(ContextData.program_string);
        throw new Exception("Found hex with only 0x or 0X: " + yytext);
    }
    string hexValue = yytext.Substring(2);
    int hexResult = int.Parse(hexValue, System.Globalization.NumberStyles.HexNumber);
    
    yylval.double_num = new ASTDoubleNumber(hexResult);
    return (int)Tokens.DOUBLE_NUMBER;
	}

00[bB][0-1]* {
	    Console.WriteLine("Found bin with 00b or 00B");
        Console.WriteLine(ContextData.program_string);
        throw new Exception("Found bin with 00b or 00B: " + yytext);
}

0[bB][0-1]* {
    if (yytext.Length == 2) {
	    Console.WriteLine("Found bin with only 0b or 0B");
        Console.WriteLine(ContextData.program_string);
        throw new Exception("Found bin with only 0b or 0B: " + yytext);
    }

    string binValue = yytext.Substring(2);
    int binResult = Convert.ToInt32(binValue, 2);
    
    yylval.double_num = new ASTDoubleNumber(binResult);
    return (int)Tokens.DOUBLE_NUMBER;
	}

[0-9]+  { 
        if (ContextData.strict && yytext.Length > 1 && yytext[0] == '0') {
	        Console.WriteLine("Found decimal with leading zeroes in STRICT mode");
            Console.WriteLine(ContextData.program_string);
            throw new Exception("Found decimal with leading zeroes in STRICT mode: " + yytext);
    	}

			yylval.double_num = new ASTDoubleNumber(double.Parse(yytext));
			return (int)Tokens.DOUBLE_NUMBER;
		}

"!=="		{ return (int)Tokens.NOT_EQUAL_STRICT; }

"function"  { return (int)Tokens.FUNCTION; }

"throw new Test262Error" { return (int)Tokens.EXCEPTION; }

"assert.throws" { return (int) Tokens.ASSERTTHROWS; }
"assert.sameValue" { return (int) Tokens.ASSERTSAMEVALUE; }
"$DONOTEVALUATE()" {
		Console.WriteLine("DONOTEVALUATE");
        return (int) Tokens.DONOTEVALUATE;
		}

"ReferenceError" { return (int) Tokens.REFERENCEERROR; }

[a-zA-Z_][a-zA-Z0-9_]* {
    yylval.str = new ASTString(yytext); 
    return (int)Tokens.VARIABLE_NAME;
}

"\\u"[0-9a-fA-F][0-9a-fA-F][0-9a-fA-F][0-9a-fA-F] {
    string unicodeHexValue = yytext.Substring(2);
    int unicodeHexResult = int.Parse(unicodeHexValue, System.Globalization.NumberStyles.HexNumber);

    yylval.double_num = new ASTDoubleNumber(unicodeHexResult);
    return (int) Tokens.UNICODE_SYMBOL;
}

.           {
   Console.WriteLine("Error in Lexer!!!");
   Console.WriteLine("Unexpected character: " + yytext);
   Console.WriteLine("Program:");
   Console.WriteLine(ContextData.program_string);

   throw new Exception("Unexpected character: " + yytext);
}

%%

public override void yyerror(string format, params object[] args)
{
	Console.WriteLine("Error!!!");
	Console.WriteLine(format);
	Console.WriteLine("Program:");
	Console.WriteLine(ContextData.program_string);

	throw new Exception(format);
}
