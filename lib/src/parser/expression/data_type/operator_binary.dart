import 'package:template_engine/template_engine.dart';

///  the associativity of an operator is a property that determines how
/// operators of the same precedence are grouped in the absence of parentheses.
/// If an operand is both preceded and followed by operators, and those
///  operators have equal precedence, then the operand may be used as input
/// to two different operations (i.e. the two operations indicated by the
/// two operators). The choice of which operations to apply the operand to,
/// is determined by the associativity of the operators.
///
/// Operators may be associative (meaning the operations can be grouped
/// arbitrarily):
/// * left-associative (meaning the operations are grouped from the left)
/// * right-associative (meaning the operations are grouped from the right)
/// * non-associative (meaning operations cannot be chained,
///   often because the output type is incompatible with the input types).
///
/// The associativity and precedence of an operator is a part of the
/// definition of the programming language; different programming languages
/// may have different associativity and precedence for the same type of
/// operator.
///
/// See https://en.wikipedia.org/wiki/Operator_associativity
///
enum BinaryOperatorAssociativity {
  /// left-associative: meaning the operations are grouped from the left first
  /// This is used for the majority of operators
  left,

  /// right-associative: meaning the operations are grouped from the right first
  /// E.g. This is used for the the power operator (2 ^ 3)
  right,
}

/// Defines precedence levels for binary operators used during expression parsing.
///
/// Precedence determines the order in which operators are evaluated in the
/// absence of parentheses. Operators with higher [level] values bind more
/// tightly than those with lower values.
///
/// For example, in the expression `a + b * c`, the `*` operator has higher
/// precedence than `+`, so `b * c` is evaluated first.
///
/// The values in this enum are ordered from lowest to highest precedence.
///
/// Some operator categories (such as unary, postfix, and primary expressions)
/// are not included here because they are handled separately in the parser.
enum BinaryOperatorPrecedence {
  /// assignment: See [Grammar.statements]
  conditional(1), // ? :
  or(2), // |
  xor(3), // ^
  and(4), // &
  equality(5), // ==, !=
  relational(6), // <, <=, >, >=
  shift(7), // <<, >>
  additive(8), // +, -
  multiplicative(9), // *, /, %
  exponentiation(10); // **(if supported)

  /// unary: +, -, !, ~, ++, --, see [Grammar.unaryOperators]
  /// postfix: indexes[] and function calls, see [Grammar.functionGroups]
  /// primary:
  /// * literals (e.g. a number) see [Grammar.dataTypes],
  /// * identifiers (e.g. constants) see [Grammar.constants],
  /// * parentheses see [ExpressionParser]

  final int level;
  const BinaryOperatorPrecedence(this.level);
}

/// Represents a operator expression consisting of a left and right
/// operand and an operator symbol (e.g. `+`, `==`, `&&`).
///
/// The expression is evaluated by first evaluating both operands and then
/// selecting the first matching definition that validates the operand types.
/// If no definition matches, a [RenderError] is thrown.
class BinaryOperatorExpression extends Expression {
  final TemplateLocation location;
  final List<BinaryOperatorDefinition> definitions;
  final Expression left;
  final Expression right;

  BinaryOperatorExpression({
    required this.location,
    required this.definitions,
    required this.left,
    required this.right,
  });

  @override
  Future<dynamic> evaluate(RenderContext context) async {
    final leftValue = await left.evaluate(context);
    final rightValue = await right.evaluate(context);
    var errors = <String>[];
    for (var definition in definitions) {
      var variantErrors = definition.validate(leftValue, rightValue);
      if (variantErrors.isEmpty) {
        return definition.evaluate(leftValue, rightValue);
      } else {
        errors.addAll(variantErrors);
      }
    }
    throw RenderError(errors.join(', or '), location);
  }
}

/// Defines a binary operator, including its parsing and evaluation behavior.
///
/// This structure is typically used during parsing and evaluation to resolve
/// operator behavior dynamically.
class BinaryOperatorDefinition<
  LEFT_OPERAND_TYPE,
  RIGHT_OPERAND_TYPE,
  RESULT_TYPE
>
    implements ExampleProvider {
  final String symbol;
  final BinaryOperatorPrecedence precedence;
  final BinaryOperatorAssociativity associativity;
  final leftOperandType = LEFT_OPERAND_TYPE;
  final rightOperandType = RIGHT_OPERAND_TYPE;
  final resultType = RESULT_TYPE;
  final String description;
  @override
  final List<Example> examples;
  final RESULT_TYPE Function(
    LEFT_OPERAND_TYPE leftOperand,
    RIGHT_OPERAND_TYPE rightOperand,
  )
  function;

  late final BinaryOperatorDocumentation documentation =
      BinaryOperatorDocumentation(this);

  BinaryOperatorDefinition({
    required this.symbol,
    required this.precedence,
    required this.associativity,
    required this.description,
    required this.examples,
    required this.function,
  });

  List<String> validate(dynamic leftValue, dynamic rightValue) {
    bool leftTypeOk =
        leftValue.runtimeType == leftOperandType ||
        leftOperandType == dynamic ||
        leftOperandType == num && leftValue is num ||
        leftOperandType == Object;
    bool rightTypeOk =
        rightValue.runtimeType == rightOperandType ||
        rightOperandType == dynamic ||
        rightOperandType == num && rightValue is num ||
        rightOperandType == Object;
    if (leftTypeOk && rightTypeOk) {
      return [];
    }
    if (leftOperandType == rightOperandType && !leftTypeOk && !rightTypeOk) {
      return [
        'left and right of the $symbol operator '
            'must be a ${leftOperandType.toString()}',
      ];
    }
    var errors = <String>[];
    if (!leftTypeOk) {
      errors.add(
        'left of the $symbol operator '
        'must be a $leftOperandType',
      );
    }
    if (!rightTypeOk) {
      errors.add(
        'right of the $symbol operator '
        'must be a $rightOperandType',
      );
    }
    return errors;
  }

  RESULT_TYPE evaluate(dynamic leftOperand, dynamic rightOperand) => function(
    leftOperand as LEFT_OPERAND_TYPE,
    rightOperand as RIGHT_OPERAND_TYPE,
  );

  String syntaxMarkdown(Grammar grammar) =>
      'syntax: &lt;${typeToMarkdown(leftOperandType, includeGenerics: false)}&gt; '
      '$symbol '
      '&lt;${typeToMarkdown(rightOperandType, includeGenerics: false)}&gt;<br>'
      'returns: &lt;${typeToMarkdown(resultType, includeGenerics: false)}&gt;';
}

/// Provides Markdown documentation for a binary operator.
class BinaryOperatorDocumentation
    implements MarkdownDocumentation, ExampleProvider {
  final BinaryOperatorDefinition definition;

  BinaryOperatorDocumentation(this.definition);

  @override
  String createMarkdownDocumentation(Grammar grammar, int titleLevel) {
    var markdown = StringBuffer();
    markdown.write('**Operator ${definition.symbol} ');
    markdown.write(
      typeToMarkdown(definition.rightOperandType, includeGenerics: false),
    );
    markdown.write(' ➔ ');
    markdown.write(
      '${typeToMarkdown(definition.resultType, includeGenerics: false)}**<br>',
    );
    markdown.writeln('${definition.description}<br>');
    for (final example in definition.examples) {
      markdown.writeln(
        '${example.typeString}: ${example.toMarkdown(grammar.codeBlockDelimiter)}<br>',
      );
    }
    return markdown.toString();
  }

  @override
  late final List<Example> examples = definition.examples;

  late final precedence = definition.precedence;
}
