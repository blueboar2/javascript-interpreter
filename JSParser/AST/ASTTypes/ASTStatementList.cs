namespace JSParser.AST.ASTTypes
{
    internal class ASTStatementList
    {
        public List<IASTStatement> statements = [];

        public void AddStatement(IASTStatement statement)
        {
            if (statement != null)
            {
                this.statements = this.statements.Append(statement).ToList();
            }
        }
    }
}
