namespace JSParser.AST.ASTTypes
{
    internal class ASTException : IASTStatement
    {
        public ASTString exception_text;

        public ASTException(ASTString exception_test)
        {
            this.exception_text = exception_test;
        }
    }
}
