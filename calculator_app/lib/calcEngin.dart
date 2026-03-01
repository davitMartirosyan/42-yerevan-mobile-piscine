enum ExpressionState
{
  idle,
  enteringNumber,
  enteringOperator,
  resultDisplaying,
  errno
}

class CalcEngine
{
  String expression = "";
  ExpressionState currentState = ExpressionState.idle;
  final operators = ["+", "-", "×", "÷"];
  final String ints = "0123456789";

  String getCurrentNumber()
  {
    int idx = expression.length - 1;
    while (idx >= 0)
    {
      String ch = expression[idx];
      if (operators.contains(ch))
      {
        if (ch == '-')
        {
          if (idx == 0) break;
          if (operators.contains(expression[idx - 1])) break;
        }
        break;
      }
      idx--;
    }
    String currNumber = expression.substring(idx+1);
    return (currNumber);
  }

  bool isDigit(String input)
  {
    if (ints.contains(input))
    {
      return true;
    }
    return false;
  }

  bool isOpCode(String input)
  {
    if (operators.contains(input))
    {
      return true;
    }
    return false;
  }

  void handleBackspace()
  {
    if (expression.isEmpty)
      return;

    expression = expression.substring(0, expression.length - 1);
    if (expression.isEmpty)
    {
      currentState = ExpressionState.idle;
      return;
    }

    String lastChar = expression[expression.length - 1];
    if (operators.contains(lastChar))
    {
      currentState = ExpressionState.enteringOperator;
    }
    else
    {
      currentState = ExpressionState.enteringNumber;
    }
  }

  void handleIdle(String input)
  {
    if (isDigit(input))
    {
      expression = input;
      currentState = ExpressionState.enteringNumber;
    }
    else if (expression.isEmpty && input == operators[1]) // '-'
    {
      expression = input;
      currentState = ExpressionState.enteringNumber;
    }
    else if (input == ".")
    {
      if (getCurrentNumber().isEmpty)
        expression += "0$input";
      currentState = ExpressionState.enteringNumber;
    }
  }

  void handleEnteringNumber(String input)
  {
    if (isDigit(input))
    {
      expression += input;
      currentState = ExpressionState.enteringNumber;
    }
    else if (input == ".")
    {
      String currNumber = getCurrentNumber();
      if (currNumber.contains("."))
        return;
      else if (currNumber.isEmpty || currNumber == '-')
        expression += "0.";
      else
        expression += input;
      currentState = ExpressionState.enteringNumber;
    }
    else if (isOpCode(input))
    {
      String currNumber = getCurrentNumber();
      if (currNumber == '-' || currNumber.isEmpty)
        return;
      if (expression.endsWith("."))
        expression += "0";
      expression += input;
      currentState = ExpressionState.enteringOperator;
    }
    else if (input == "=")
    {
      currentState = ExpressionState.resultDisplaying;
    }
    else if (input == "C")
    {

    }
  }

  void handleEnteringOperator(String input)
  {
    if (isDigit(input))
    {
      expression += input;
      currentState = ExpressionState.enteringNumber;
    }
    else if (input == ".")
    {
      if (getCurrentNumber().isEmpty)
        expression += "0$input";
      currentState = ExpressionState.enteringNumber;
    }
    else if (isOpCode(input))
    {
      if (expression.isNotEmpty && expression.length != 1)
      {
        expression = expression.substring(0, expression.length - 1);
        expression += input;
      }
      currentState = ExpressionState.enteringOperator;
    }
  }

  void handleResultDisplaying(String input)
  {

  }

  String process(String input)
  {
    if (input == "AC")
    {
      expression = "";
      currentState = ExpressionState.idle;
      return expression;
    }
    if (input == "C")
    {
      handleBackspace();
      return expression;
    }
    switch (currentState)
    {
      case ExpressionState.idle:
      {
        handleIdle(input);
        break;
      }
      case ExpressionState.enteringNumber:
      {
        handleEnteringNumber(input);
        break;
      }
      case ExpressionState.enteringOperator:
      {
        handleEnteringOperator(input);
        break;
      }
      case ExpressionState.resultDisplaying:
      {
        handleResultDisplaying(input);
        break;
      }
      default:
        break;
    }
    return expression;
  }
}
