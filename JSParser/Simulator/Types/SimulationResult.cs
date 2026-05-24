using JSParser.AST.ASTTypes;

namespace JSParser.Simulator
{
    internal class SimulationResults
    {
        public ASTException? returned_exception = null;
        public IASTExpression? returned_result = null;

        public SimulationResults(ASTException? exception, IASTExpression? result)
        {
            this.returned_exception = exception;
            this.returned_result = result;
        }
    }
}
