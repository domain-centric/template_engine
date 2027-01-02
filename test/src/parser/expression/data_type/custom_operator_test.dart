import 'package:shouldly/shouldly.dart';
import 'package:template_engine/template_engine.dart';
import 'package:test/test.dart';

void main() {
  test('Custom operator : should work correctly', () async {
    var grammar = Grammar.standard().withAdditionalBinaryOperators([
      additionalDivideOperator,
    ]);
    var engine = TemplateEngine(grammar);
    var parseResult = await engine.parseText('{{6 : 3}}');
    var renderResult = await engine.render(parseResult);
    renderResult.text.should.be('2.0');
  });

  test('Custom unary operator ~ should work correctly', () async {
    var grammar = Grammar.standard().withAdditionalUnaryOperators([
      additionalIncrementUnaryOperator,
    ]);
    var engine = TemplateEngine(grammar);
    var parseResult = await engine.parseText('{{~3}}');
    var renderResult = await engine.render(parseResult);
    renderResult.text.should.be('4');
  });

  test('Custom binary operator with dynamic operands should work', () async {
    var grammar = Grammar.standard().withAdditionalBinaryOperators([
      additionalDynamicCombineOperator,
    ]);
    var engine = TemplateEngine(grammar);
    var parseResult = await engine.parseText("{{'a' @ 3}}");
    var renderResult = await engine.render(parseResult);
    renderResult.text.should.be('a3');
  });
}

final additionalIncrementUnaryOperator = UnaryOperatorDefinition<int, int>(
  symbol: '~',
  description: 'Increments a number',
  function: (operand) => operand + 1,
  examples: [],
);

final additionalDynamicCombineOperator =
    BinaryOperatorDefinition<dynamic, dynamic, String>(
      symbol: '@',
      precedence: .additive,
      associativity: .left,
      description: 'Combines values',
      function: (left, right) => '$left$right',
      examples: [],
    );

final additionalDivideOperator = BinaryOperatorDefinition<num, num, num>(
  symbol: ':',
  precedence: .multiplicative,
  associativity: .left,
  description: 'Divides 2 numbers with : operator',
  function: (left, right) => left / right,
  examples: [
    ExpressionBlockExample(
      (delimiter) => '${delimiter.start}6:4${delimiter.end}',
      shouldRender: '1.5',
    ),
  ],
);
