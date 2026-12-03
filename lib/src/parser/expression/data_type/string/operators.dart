import 'package:template_engine/template_engine.dart';

final standardStringBinaryOperators = <BinaryOperatorDefinition>[
  ...standardDynamicBinaryOperators,
  stringAddOperator,
  stringMultiplyOperator,
  stringAndOperator,
];

final stringAddOperator = BinaryOperatorDefinition<String, String, String>(
  symbol: '+',
  precedence: .additive,
  associativity: .left,
  description: 'Concatenates two strings',
  function: (left, right) => '$left$right',
  examples: [
    ExpressionBlockExample(
      (delimiter) => '${delimiter.start}"Hel"+"lo"${delimiter.end}',
      shouldRender: 'Hello',
    ),
  ],
);

final stringMultiplyOperator = BinaryOperatorDefinition<String, int, String>(
  symbol: '*',
  precedence: .multiplicative,
  associativity: .left,
  description: 'Repeats a string',
  function: (left, right) => left * right,
  examples: [
    ExpressionBlockExample(
      (delimiter) => '${delimiter.start}"Hello"*3${delimiter.end}',
      shouldRender: 'HelloHelloHello',
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/string/operators/string_multiply_test.dart',
    ),
  ],
);

final stringAndOperator = BinaryOperatorDefinition<String, String, String>(
  symbol: '&',
  precedence: .and,
  associativity: .left,
  description: 'Concatenates two strings',
  function: (left, right) => '$left$right',
  examples: [
    ExpressionBlockExample(
      (delimiter) => '${delimiter.start}"Hel"&"lo"${delimiter.end}',
      shouldRender: 'Hello',
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/string/operators/string_concatenate_test.dart',
    ),
  ],
);
