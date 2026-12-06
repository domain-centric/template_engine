import 'package:template_engine/template_engine.dart';

import '../number/number_parser.dart';

final standardDoubleDataType = DataTypeDefinition<double>(
  documentation: DefinitionDocumentation(
    title: '$double',
    description: 'A number with a fractional or exponent part.',
    syntax: SyntaxDocumentation(
      codeBlockFunction: (delimiter) =>
          '${delimiter.start}3.14${delimiter.end}',
      explanationFunction: (delimiter) =>
          'Doubles can be written with a decimal point or in scientific '
          'notation.',
    ),
    examples: [
      TestFileExample.fromProjectFilePath(
        'test/src/parser/expression/data_type/double/double_test.dart',
      ),
    ],
  ),
  matches: matchesDoubleLiteral,
  parse: parseDoubleLiteral,
  methods: [
    ...standardDynamicMethods,
    ...standardNumberMethods,
    ...standardDoubleMethods,
  ],
  properties: standardDynamicProperties,
  unaryOperators: standardNumberUnaryOperators,
  binaryOperators: standardNumberBinaryOperators,
);
