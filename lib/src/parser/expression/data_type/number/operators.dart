import 'dart:math';

import 'package:template_engine/template_engine.dart';

final standardNumberUnaryOperators = <UnaryOperatorDefinition>[
  plusPreFixOperator,
  minusPreFixOperator,
];

final standardNumberBinaryOperators = <BinaryOperatorDefinition>[
  ...standardDynamicBinaryOperators,
  addOperator,
  subtractOperator,
  multiplyOperator,
  divideOperator,
  moduloOperator,
  exponentOperator,
  greaterThanOperator,
  greaterThanOrEqualsOperator,
  lessThanOperator,
  lessThanOrEqualsOperator,
];

final plusPreFixOperator = UnaryOperatorDefinition<num, num>(
  symbol: '+',
  description: 'Optional prefix for positive numbers',
  examples: [
    ExpressionBlockExample(
      (delimiter) => '${delimiter.start}+3${delimiter.end}',
      shouldRender: '3',
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/number/operators/positive_test.dart',
    ),
  ],
  function: (number) => number.abs(),
);

final minusPreFixOperator = UnaryOperatorDefinition<num, num>(
  symbol: '-',
  description: 'Prefix for a negative number',
  examples: [
    ExpressionBlockExample(
      (delimiter) => '${delimiter.start}-3${delimiter.end}',
      shouldRender: '-3',
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/number/operators/negative_test.dart',
    ),
  ],
  function: (number) => -number.abs(),
);

final addOperator = BinaryOperatorDefinition<num, num, num>(
  symbol: '+',
  precedence: .additive,
  associativity: .left,
  description: 'Adds two numbers',
  function: (left, right) => left + right,
  examples: [
    ExpressionBlockExample(
      (delimiter) => '${delimiter.start}2+3${delimiter.end}',
      shouldRender: '5',
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/number/operators/num_addition_test.dart',
    ),
  ],
);

final subtractOperator = BinaryOperatorDefinition<num, num, num>(
  symbol: '-',
  precedence: .additive,
  associativity: .left,
  description: 'Subtracts two numbers',
  function: (left, right) => left - right,
  examples: [
    ExpressionBlockExample(
      (delimiter) => '${delimiter.start}5-3${delimiter.end}',
      shouldRender: '2',
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/number/operators/num_subtract_test.dart',
    ),
  ],
);

final multiplyOperator = BinaryOperatorDefinition<num, num, num>(
  symbol: '*',
  precedence: .multiplicative,
  associativity: .left,
  description: 'Multiplies 2 numbers',
  function: (left, right) => left * right,
  examples: [
    ExpressionBlockExample(
      (delimiter) => '${delimiter.start}2*3${delimiter.end}',
      shouldRender: '6',
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/number/operators/num_multiply_test.dart',
    ),
  ],
);

final divideOperator = BinaryOperatorDefinition<num, num, num>(
  symbol: '/',
  precedence: .multiplicative,
  associativity: .left,
  description: 'Divides 2 numbers',
  function: (left, right) => left / right,
  examples: [
    ExpressionBlockExample(
      (delimiter) => '${delimiter.start}6/4${delimiter.end}',
      shouldRender: '1.5',
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/number/operators/num_divide_test.dart',
    ),
  ],
);

final moduloOperator = BinaryOperatorDefinition<num, num, num>(
  symbol: '%',
  precedence: .multiplicative,
  associativity: .left,
  description: 'Calculates the modulo (rest value of a division)',
  function: (left, right) => left % right,
  examples: [
    ExpressionBlockExample(
      (delimiter) => '${delimiter.start}7%3${delimiter.end}',
      shouldRender: '1',
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/number/operators/num_modulo_test.dart',
    ),
  ],
);

final exponentOperator = BinaryOperatorDefinition<num, num, num>(
  symbol: '**',
  precedence: .exponentiation,
  associativity: .right,
  description: 'Calculates a number to the power of the exponent number',
  function: (left, right) => pow(left, right),
  examples: [
    ExpressionBlockExample(
      (delimiter) => '${delimiter.start}2**3${delimiter.end}',
      shouldRender: '8',
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/number/operators/num_power_test.dart',
    ),
  ],
);

final greaterThanOperator = BinaryOperatorDefinition<num, num, bool>(
  symbol: '>',
  precedence: .relational,
  associativity: .left,
  description: 'Checks if the left value is greater than the right value',
  function: (left, right) => left > right,
  examples: [
    ExpressionBlockExample(
      (delimiter) => '${delimiter.start}2>1${delimiter.end}',
      shouldRender: 'true',
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/number/operators/greater_than_test.dart',
    ),
  ],
);

final greaterThanOrEqualsOperator = BinaryOperatorDefinition<num, num, bool>(
  symbol: '>=',
  precedence: .relational,
  associativity: .left,
  description:
      'Checks if the left value is greater than or equal to the right value',
  function: (left, right) => left >= right,
  examples: [
    ExpressionBlockExample(
      (delimiter) => '${delimiter.start}2>=2${delimiter.end}',
      shouldRender: 'true',
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/number/operators/greater_than_or_equal_test.dart',
    ),
  ],
);

final lessThanOperator = BinaryOperatorDefinition<num, num, bool>(
  symbol: '<',
  precedence: .relational,
  associativity: .left,
  description: 'Checks if the left value is less than the right value',
  function: (left, right) => left < right,
  examples: [
    ExpressionBlockExample(
      (delimiter) => '${delimiter.start}1<2${delimiter.end}',
      shouldRender: 'true',
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/number/operators/less_than_test.dart',
    ),
  ],
);

final lessThanOrEqualsOperator = BinaryOperatorDefinition<num, num, bool>(
  symbol: '<=',
  precedence: .relational,
  associativity: .left,
  description:
      'Checks if the left value is less than or equal to the right value',
  function: (left, right) => left <= right,
  examples: [
    ExpressionBlockExample(
      (delimiter) => '${delimiter.start}2<=2${delimiter.end}',
      shouldRender: 'true',
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/number/operators/less_than_or_equal_test.dart',
    ),
  ],
);
