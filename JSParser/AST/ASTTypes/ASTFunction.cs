namespace JSParser.AST.ASTTypes
{
    internal class ASTFunction: IASTStatement
    {
        public ASTStatementList function_body;

        public ASTFunction(ASTStatementList function_body)
        {
            this.function_body = function_body;
        }
    }
}
