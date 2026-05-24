namespace JSParser.AST.ASTTypes
{
    internal class ASTString
    {
        public string inside_string;

        public ASTString(string input_string)
        {
            this.inside_string = input_string;
        }
    }
}
