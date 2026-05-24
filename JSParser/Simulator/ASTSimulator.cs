using JSParser.AST.ASTTypes;

namespace JSParser.Simulator
{
    internal class ASTSimulator
    {
        public SimulationResults Simulate(ASTProgram program)
        {
            return this.SimulateStatementList(program.statements);
        }

        public SimulationResults SimulateStatementList(ASTStatementList statementList)
        {
            foreach(var statement in statementList.statements)
            {
                var result = this.SimulateStatement(statement);
                if (result.returned_exception != null)
                {
                    return result;
                }
            }

            return new SimulationResults(null, null);
        }

        public SimulationResults SimulateStatement(IASTStatement statement)
        {
            if (statement is IFStatement typedStatement)
            {
                var checkingExpressionResults = SimulateExpression(typedStatement.checking_expression).returned_result;

                if (checkingExpressionResults is ASTBool boolExpression)
                {
                    if (boolExpression.bool_value)
                    {
                        return SimulateStatementList(typedStatement.true_statement_list);
                    }
                    else
                    {
                        if (typedStatement.false_statement_list != null)
                        {
                            return SimulateStatementList(typedStatement.false_statement_list);
                        }
                        else
                        {
                            return new SimulationResults(null, null);
                        }
                    }
                }
                else
                {
                    throw new Exception("Need bool at IFs");
                }
            }
            else if (statement is AssertThrowsStatement assertThrowsStatement)
            {
                var function = assertThrowsStatement.function;
                var exception_to_check = assertThrowsStatement.exception;
                SimulationResults result = SimulateFunction(function);

                if (result.returned_exception != null)
                {
                    ASTException returned_exception = result.returned_exception;
                    if (returned_exception.exception_text.inside_string == exception_to_check.exception_text.inside_string)
                    {
                        return new SimulationResults(null, null);
                    }
                    else
                    {
                        throw new Exception("Assert.Throws works incorrectly, not the same exception");
                    }
                }
                else
                {
                    throw new Exception("Assert.Throws works incorrectly");
                }
            }
            else if (statement is AssertSameValueStatement assertSameValueStatement)
            {
                var expression_left = assertSameValueStatement.expression_left;
                var expression_right = assertSameValueStatement.expression_right;
                var exception = assertSameValueStatement.exception;

                var result_left = SimulateExpression(expression_left);
                var result_right = SimulateExpression(expression_right);

                if (result_left.returned_exception == null || result_right.returned_exception == null)
                {
                    if (result_left.returned_result is ASTDoubleNumber result_left_double && 
                        result_right.returned_result is ASTDoubleNumber result_right_double &&
                        result_left_double.double_number == result_right_double.double_number)
                    {
                        return new SimulationResults(null, null);
                    }
                    else
                    {
                        throw new Exception(exception.exception_text.inside_string);
                    }
                }
                else
                {
                    throw new Exception("Assert.SameValue works incorrectly");
                }
            }
            else if (statement is IASTExpression expression)
            {
                return this.SimulateExpression(expression);
            }

            throw new Exception("Simulate Statement - unknown statement");
        }

        public SimulationResults SimulateFunction(ASTFunction function)
        {
            var statement_list = function.function_body;
            return SimulateStatementList(statement_list);
        }

        public SimulationResults SimulateExpression(IASTExpression expression)
        {
            if (expression is ASTCompareExpression compareExpression)
            {
                var leftSide = this.SimulateExpression(compareExpression.left_expression).returned_result;
                var rightSide = this.SimulateExpression(compareExpression.right_expression).returned_result;

                if (leftSide is ASTDoubleNumber leftDouble)
                {
                    if (rightSide is ASTDoubleNumber rightDouble)
                    {
                        if (compareExpression.checking_operator == ASTCheckingOperator.NotEqual ||
                            compareExpression.checking_operator == ASTCheckingOperator.StrictNotEqual)
                        {
                            return new SimulationResults(null, new ASTBool(leftDouble.double_number != rightDouble.double_number));
                        }
                        else if (compareExpression.checking_operator == ASTCheckingOperator.Equal ||
                                 compareExpression.checking_operator == ASTCheckingOperator.StrictEqual)
                        {
                            return new SimulationResults(null, new ASTBool(leftDouble.double_number == rightDouble.double_number));
                        }
                    }
                }
            }
            else if (expression is ASTDoubleNumber)
            {
                return new SimulationResults(null, expression);
            }
            else if (expression is ASTVariableName)
            {
                return new SimulationResults(new ASTException(new ASTString("ReferenceError")), null);
            }
            else if (expression is ASTMinusExpression minus_expression)
            {
                var leftSide = this.SimulateExpression(minus_expression.left_expression);

                if (leftSide.returned_exception != null)
                {
                    return leftSide;
                }

                var rightSide = this.SimulateExpression(minus_expression.right_expression);

                if (rightSide.returned_exception != null)
                {
                    return rightSide;
                }
            }
            else if (expression is ASTPlusExpression plus_expression)
            {
                var leftSide = this.SimulateExpression(plus_expression.left_expression);

                if (leftSide.returned_exception != null)
                {
                    return leftSide;
                }

                var rightSide = this.SimulateExpression(plus_expression.right_expression);

                if (rightSide.returned_exception != null)
                {
                    return rightSide;
                }
            }

            throw new Exception("Simulate Expression - unknown expression");
        }

    }
}
