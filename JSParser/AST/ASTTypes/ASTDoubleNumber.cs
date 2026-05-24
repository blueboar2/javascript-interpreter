namespace JSParser.AST.ASTTypes
{
    internal class ASTDoubleNumber: IASTExpression
    {
        public double double_number;

        public ASTDoubleNumber(double double_number)
        {
            this.double_number = double_number;
        }
    }
}
