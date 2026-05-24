using JSParser.AST;
using JSParser.Simulator;

namespace Blueboar
{
    internal class JSParser
    {
        public void ParseScript(string program, string fileName, bool strict = false)
        {
            var parseContext = new AST()
            {
                program_string = program,
                doNotEvaluate = false,
                program = null,
                strict = false
            };

            var parser = new Parser();
            parser.Parse(program, parseContext);

            Console.WriteLine("Read program");
            Console.WriteLine(program);

            var simulator = new ASTSimulator();

            if (parseContext.doNotEvaluate == false)
            {
                var ASTTree = parseContext.program!;
                var simulationResults = simulator.Simulate(ASTTree);
            }
            else
            {
                Console.WriteLine("Do not evaluating as told to");
            }


            Console.WriteLine("All OK");

        }

        public void ParseModule(string program, string fileName)
        {

        }
    }
}
