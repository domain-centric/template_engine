import 'package:template_engine/template_engine.dart';

final standardBooleanUnaryOperators = <UnaryOperatorDefinition>[
  notPreFixOperator,
];

final standardBooleanBinaryOperators = <BinaryOperatorDefinition>[
  boolAndOperator,
  orOperator,
  xorOperator,
];

final notPreFixOperator = UnaryOperatorDefinition<bool, bool>(
  symbol: '!',
  description: 'Prefix to invert a boolean',
  function: (boolean) => !boolean,
  examples: [
    ExpressionBlockExample(
      (delimiter) => '${delimiter.start}!true${delimiter.end}',
      shouldRender: 'false',
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/boolean/operators/not_test.dart',
    ),
  ],
);

final boolAndOperator = BinaryOperatorDefinition<bool, bool, bool>(
  symbol: '&',
  precedence: .and,
  associativity: .left,
  description: 'Logical AND operation',
  function: (left, right) => left & right,
  examples: [
    ExpressionBlockExample(
      (delimiter) => '${delimiter.start}true&true${delimiter.end}',
      shouldRender: 'true',
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/boolean/operators/bool_and_test.dart',
    ),
  ],
);

final orOperator = BinaryOperatorDefinition<bool, bool, bool>(
  symbol: '|',
  precedence: .or,
  associativity: .left,
  description: 'Logical OR operation',
  function: (left, right) => left | right,
  examples: [
    ExpressionBlockExample(
      (delimiter) => '${delimiter.start}false|true${delimiter.end}',
      shouldRender: 'true',
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/boolean/operators/bool_or_test.dart',
    ),
  ],
);

final xorOperator = BinaryOperatorDefinition<bool, bool, bool>(
  symbol: '^',
  precedence: .xor,
  associativity: .left,
  description: 'Logical XOR operation',
  function: (left, right) => left ^ right,
  examples: [
    ExpressionBlockExample(
      (delimiter) => '${delimiter.start}true^false${delimiter.end}',
      shouldRender: 'true',
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/boolean/operators/bool_xor_test.dart',
    ),
  ],
);
