
using JSParser.AST;
using System.Text;

namespace Blueboar
{
    internal partial class Parser
    {
        public AST ContextData { get; set; } = null!;

        public Parser() : base(null)
        {
        }

        public void Parse(string text, AST context)
        {
            this.ContextData = context;

            byte[] bytes = Encoding.UTF8.GetBytes(text);
            using var stream = new MemoryStream(bytes);

            var scanner = new Scanner(stream)
            {
                ContextData = ContextData
            };

            Scanner = scanner;
            this.Parse();
        }
    }
}
