import 'package:template_engine/template_engine.dart';

import '../number/number_parser.dart';

final standardIntDataType = DataTypeDefinition<int>(
  documentation: DefinitionDocumentation(
    title: 'Integer',
    description: 'A whole number without a fractional part.',
    syntax: SyntaxDocumentation(
      codeBlockFunction: (delimiter) => '${delimiter.start}42${delimiter.end}',
      explanationFunction: (delimiter) =>
          'Integers can be positive, negative, or hexadecimal.',
    ),
    examples: [
      TestFileExample.fromProjectFilePath(
        'test/src/parser/expression/data_type/int/int_test.dart',
      ),
    ],
  ),
  matches: matchesIntegerLiteral,
  parse: parseIntegerLiteral,
  methods: [
    ...standardDynamicMethods,
    ...standardNumberMethods,
    ...standardIntMethods,
  ],
  properties: standardDynamicProperties,
  unaryOperators: standardNumberUnaryOperators,
  binaryOperators: [
    ...standardNumberBinaryOperators,
    ...standardIntBinaryOperators,
  ],
);
