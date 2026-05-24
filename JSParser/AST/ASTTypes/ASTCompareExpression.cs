namespace JSParser.AST.ASTTypes
{
    internal class ASTCompareExpression: IASTExpression
    {
        public IASTExpression left_expression;
        public ASTCheckingOperator checking_operator;
        public IASTExpression right_expression;

        public ASTCompareExpression(IASTExpression left, ASTCheckingOperator op, IASTExpression right)
        {
            this.left_expression = left;
            this.checking_operator = op;
            this.right_expression = right;
        }
    }
}
