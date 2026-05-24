namespace JSParser.AST.ASTTypes
{
    internal class AssertSameValueStatement: IASTStatement
    {
        public ASTException exception;
        public IASTExpression expression_left;
        public IASTExpression expression_right;

        public AssertSameValueStatement(IASTExpression expression_left, IASTExpression expression_right, ASTException exception)
        {
            this.exception = exception;
            this.expression_left = expression_left;
            this.expression_right = expression_right;
        }
    }
}
