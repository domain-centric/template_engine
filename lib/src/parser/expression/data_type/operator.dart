import 'package:template_engine/template_engine.dart';

/// Provides aggregated Markdown documentation for all operators
/// (both unary and binary) available in the template engine.
///
/// This class generates a complete operator reference, including:
/// - A general introduction to operators and evaluation order
/// - Documentation for all unary operators
/// - Documentation for all binary operators, grouped by precedence
/// - Guidance on defining custom operators
///
/// Binary operators are grouped and ordered by their
/// [BinaryOperatorPrecedence], ensuring the generated documentation reflects
/// the actual evaluation order used by the parser.
///
/// The generated documentation is intended for end users of the template
/// engine, helping them understand operator behavior, syntax, and usage.
String operatorDocumentation(Grammar grammar, int titleLevel) => [
  markdownTitle(titleLevel, 'Operators'),
  'An [operator](https://en.wikipedia.org/wiki/Operator_(computer_programming)) '
      'is a symbol or keyword that performs an operation on one or more values '
      '(operands).',
  '',
  'Operators can be combined, e.g.: 3 + 4 - 2, which results in 5.',
  '',
  'Operators are processed in a specific order, '
      'e.g.: 3 + 2 * 5, which results in 2 * 5 = 10 + 3 = 13',
  '',
  'You can change the order that operators are processed '
      'with parentheses, e.g.: (3 + 2) * 5, which results in 3 + 2 = 5 * 5 =25',
  '',
  'This order that operators are processed '
      'is the order of the documentation (first documented has highest priority).',
  '',
  'You can change the order that operators are processed '
      'with parentheses, e.g.: (3 + 2) * 5, which results in 3 + 2 = 5 * 5 =25',

  markdownTitle(titleLevel + 1, 'Custom operators'),
  'Custom operators can be added to a grammar with:',
  '* withAdditionalUnaryOperators()',
  '* withAdditionalBinaryOperators()',
  '\nExample: ${customOperatorExample.toMarkdownLink()}',
].join('\n');

final customOperatorExample = TestFileExample.fromProjectFilePath(
  'test/src/parser/expression/data_type/custom_operator_test.dart',
);
