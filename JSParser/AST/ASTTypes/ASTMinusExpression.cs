namespace JSParser.AST.ASTTypes
{
    internal class ASTMinusExpression: IASTExpression
    {
        public IASTExpression left_expression;
        public IASTExpression right_expression;

        public ASTMinusExpression(IASTExpression left, IASTExpression right)
        {
            this.left_expression = left;
            this.right_expression = right;
        }
    }
}
