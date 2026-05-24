namespace JSParser.AST.ASTTypes
{
    internal class ASTVariableName: IASTExpression
    {
        string variable_name;

        public ASTVariableName(string variable_name)
        {
            this.variable_name = variable_name;
        }
    }
}
