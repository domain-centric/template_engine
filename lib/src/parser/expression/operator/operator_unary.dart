import 'package:template_engine/template_engine.dart';

/// Represents a unary operator expression, consisting of a single operand
/// and an operator symbol (e.g. `!`, `-`).
///
/// The expression is evaluated by first evaluating the [operand] and then
/// selecting the matching operator definition.
class UnaryOperatorExpression extends Expression {
  final TemplateLocation location;
  final Expression operand;
  final List<UnaryOperatorDefinition> definitions;

  UnaryOperatorExpression({
    required this.location,
    required this.definitions,
    required this.operand,
  });

  @override
  Future<dynamic> evaluate(RenderContext context) async {
    final operandValue = await operand.evaluate(context);
    var invalidTypes = <String>{};
    for (var definition in definitions) {
      var invalidType = definition.invalidType(operandValue);
      if (invalidType == null) {
        return definition.evaluate(operandValue);
      } else {
        invalidTypes.add(invalidType);
      }
    }
    throw RenderError(
      '${invalidTypes.join(', or ')} '
      'expected after the ${definitions.first.symbol} operator',
      location,
    );
  }
}

class UnaryOperatorDefinition<OPERAND_TYPE, RESULT_TYPE>
    implements ExampleProvider {
  final String symbol;
  final operandType = OPERAND_TYPE;
  final resultType = RESULT_TYPE;
  final String description;
  @override
  final List<Example> examples;
  final RESULT_TYPE Function(OPERAND_TYPE operand) function;
  late final UnaryOperatorDocumentation documentation =
      UnaryOperatorDocumentation(this);

  UnaryOperatorDefinition({
    required this.symbol,
    required this.description,
    required this.examples,
    required this.function,
  });

  String? invalidType(dynamic operand) =>
      operand is! OPERAND_TYPE ? typeDescription(OPERAND_TYPE) : null;

  RESULT_TYPE evaluate(dynamic operand) => function(operand as OPERAND_TYPE);

  String syntaxMarkdown() =>
      'syntax: $symbol&lt;${typeDescription(OPERAND_TYPE)}&gt;<br>'
      'returns: &lt;${typeDescription(RESULT_TYPE)}&gt;';
}

/// Provides Markdown documentation for a unary operator.
class UnaryOperatorDocumentation implements MarkdownDocumentation {
  final UnaryOperatorDefinition definition;

  UnaryOperatorDocumentation(this.definition);

  @override
  String createMarkdownDocumentation(Grammar grammar, int titleLevel) {
    var writer = HtmlTableWriter();
    writer.setTitle(titleLevel, '${definition.symbol} operator');
    writer.addRow(
      ['<p align="center">${definition.syntaxMarkdown()}</p>'],
      [2],
    );
    writer.addRow(['description:', definition.description]);
    for (final example in definition.examples) {
      writer.addRow([
        '${example.typeString}:',
        example.toMarkdown(grammar.codeBlockDelimiter),
      ]);
    }
    return writer.toHtml();
  }

  late final List<Example> examples = definition.examples;
}
