namespace JSParser.AST.ASTTypes
{
    internal class ASTBool: IASTExpression
    {
        public bool bool_value;

        public ASTBool(bool bool_value)
        {
            this.bool_value = bool_value;
        }
    }
}
