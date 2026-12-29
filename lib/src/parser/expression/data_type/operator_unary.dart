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
      operand is! OPERAND_TYPE ? OPERAND_TYPE.toString() : null;

  RESULT_TYPE evaluate(dynamic operand) => function(operand as OPERAND_TYPE);

  String syntaxMarkdown(Grammar grammar) =>
      'syntax: $symbol&lt;${typeToMarkdown(OPERAND_TYPE, includeGenerics: false)}&gt;<br>'
      'returns: &lt;${typeToMarkdown(RESULT_TYPE, includeGenerics: false)}&gt;';
}

/// Provides Markdown documentation for a unary operator.
class UnaryOperatorDocumentation implements MarkdownDocumentation {
  final UnaryOperatorDefinition definition;

  UnaryOperatorDocumentation(this.definition);

  @override
  String createMarkdownDocumentation(Grammar grammar, int titleLevel) {
    var markdown = StringBuffer();
    markdown.write('**Operator ${definition.symbol} ➔ ');
    markdown.write(
      '${typeToMarkdown(definition.resultType, includeGenerics: false)}**<br>',
    );
    markdown.write(definition.description);
    for (final example in definition.examples) {
      markdown.writeln(
        '${example.typeString}: ${example.toMarkdown(grammar.codeBlockDelimiter)}<br>',
      );
    }
    return markdown.toString();
  }

  late final List<Example> examples = definition.examples;
}
