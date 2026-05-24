namespace JSParser.AST.ASTTypes
{
    internal class IFStatement: IASTStatement
    {
        public IASTExpression checking_expression;
        public ASTStatementList true_statement_list;
        public ASTStatementList? false_statement_list;

        public IFStatement(IASTExpression cmp, ASTStatementList true_list, ASTStatementList? false_list = null)
        {
            this.checking_expression = cmp;
            this.true_statement_list = true_list;
            this.false_statement_list = false_list;
        }
    }
}
