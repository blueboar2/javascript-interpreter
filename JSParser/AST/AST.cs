using JSParser.AST.ASTTypes;

namespace JSParser.AST
{
    internal class AST
    {
        public ASTProgram? program;
        public string program_string = "";
        public bool doNotEvaluate = false;
        public bool strict = false;
    }
}
