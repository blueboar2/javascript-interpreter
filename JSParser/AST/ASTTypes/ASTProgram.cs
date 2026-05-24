namespace JSParser.AST.ASTTypes
{
    internal class ASTProgram
    {
        public ASTStatementList statements;

        public ASTProgram(ASTStatementList statements)
        {
            this.statements = statements;
        }
    }
}
