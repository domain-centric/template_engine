import 'package:template_engine/template_engine.dart';

final standardDynamicBinaryOperators = <BinaryOperatorDefinition>[
  equalsOperator,
  notEqualsOperator,
];

final equalsOperator = BinaryOperatorDefinition<Object, Object, Object>(
  symbol: '==',
  precedence: .equality,
  associativity: .left,
  description: 'Checks if two values are equal',
  function: (left, right) => left == right,
  examples: [
    ExpressionBlockExample(
      (delimiter) => '${delimiter.start}5==2+3${delimiter.end}',
      shouldRender: 'true',
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/dynamic/operators/equals_test.dart',
    ),
  ],
);

final notEqualsOperator = BinaryOperatorDefinition<Object, Object, bool>(
  symbol: '!=',
  precedence: .equality,
  associativity: .left,
  description: 'Checks if two values are not equal',
  function: (left, right) => left != right,
  examples: [
    ExpressionBlockExample(
      (delimiter) => '${delimiter.start}4!=2+3${delimiter.end}',
      shouldRender: 'true',
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/dynamic/operators/not_equals_test.dart',
    ),
  ],
);
