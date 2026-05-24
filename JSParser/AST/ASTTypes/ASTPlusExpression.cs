namespace JSParser.AST.ASTTypes
{
    internal class ASTPlusExpression: IASTExpression
    {
        public IASTExpression left_expression;
        public IASTExpression right_expression;

        public ASTPlusExpression(IASTExpression left, IASTExpression right)
        {
            this.left_expression = left;
            this.right_expression = right;
        }
    }
}
