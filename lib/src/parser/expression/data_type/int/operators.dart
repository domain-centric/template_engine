import 'package:template_engine/template_engine.dart';

final standardIntBinaryOperators = <BinaryOperatorDefinition>[
  ...standardDynamicBinaryOperators,
  intAndOperator,
  intOrOperator,
  intXorOperator,
];

final intAndOperator = BinaryOperatorDefinition<int, int, int>(
  symbol: '&',
  precedence: .and,
  associativity: .left,
  description: 'Bitwise AND operation',
  function: (left, right) => left & right,
  examples: [
    ExpressionBlockExample(
      (delimiter) => '${delimiter.start}5&4${delimiter.end}',
      shouldRender: '4',
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/int/operators/int_and_test.dart',
    ),
  ],
);

final intOrOperator = BinaryOperatorDefinition<int, int, int>(
  symbol: '|',
  precedence: .or,
  associativity: .left,
  description: 'Bitwise OR operation',
  function: (left, right) => left | right,
  examples: [
    ExpressionBlockExample(
      (delimiter) => '${delimiter.start}5|2${delimiter.end}',
      shouldRender: '7',
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/int/operators/int_or_test.dart',
    ),
  ],
);

final intXorOperator = BinaryOperatorDefinition<int, int, int>(
  symbol: '^',
  precedence: .xor,
  associativity: .left,
  description: 'Bitwise XOR operation',
  function: (left, right) => left ^ right,
  examples: [
    ExpressionBlockExample(
      (delimiter) => '${delimiter.start}12^10${delimiter.end}',
      shouldRender: '6',
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/int/operators/int_xor_test.dart',
    ),
  ],
);
