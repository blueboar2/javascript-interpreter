namespace JSParser.AST.ASTTypes
{
    internal class AssertThrowsStatement: IASTStatement
    {
        public ASTException exception;
        public ASTFunction function;

        public AssertThrowsStatement(ASTException exception, ASTFunction function)
        {
            this.exception = exception;
            this.function = function;
        }
    }
}
