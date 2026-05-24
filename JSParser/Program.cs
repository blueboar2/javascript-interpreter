using JSParser.AST;
using Test262Harness;

namespace Blueboar.Tests.Test262;

public partial class TestHarness
{
    private static partial Task InitializeCustomState()
    {
        return Task.CompletedTask;
    }
}

public abstract partial class Test262Test
{
    private JSParser BuildTestExecutor(Test262File file)
    {
        return new JSParser();
    }

    private static void ExecuteTest(JSParser parser, Test262File file)
    {
        if (file.Type == ProgramType.Script)
        {
            parser.ParseScript(file.Program, file.FileName, file.Strict);
        }
        else
        {
            parser.ParseModule(file.Program, file.FileName);
        }
    }

    private partial bool ShouldThrow(Test262File testCase, bool strict)
    {
        var negativeTestCase = testCase.NegativeTestCase;

        if (negativeTestCase is null)
        {
            return false;
        }

        return negativeTestCase.Type == ExpectedErrorType.SyntaxError
               && negativeTestCase.Phase != TestingPhase.Resolution
               && negativeTestCase.Phase != TestingPhase.Runtime;
    }
}