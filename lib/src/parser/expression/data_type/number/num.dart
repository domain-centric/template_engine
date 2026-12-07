import 'package:template_engine/template_engine.dart';

final standardNumDataType = DataTypeDefinition<num>(
  documentation: DefinitionDocumentation(
    title: '$num',
    description: 'A number can be a int or a double.',
    syntax: SyntaxDocumentation(
      codeBlockFunction: (delimiter) =>
          '${delimiter.start}42${delimiter.end} or ${delimiter.start}3.14${delimiter.end}',
      explanationFunction: (delimiter) => 'Numbers can be positive, negative, or hexadecimal. They can also have a fractional part.',
    ),
    examples: [
      TestFileExample.fromProjectFilePath(
        'test/src/parser/expression/data_type/int/int_test.dart',
      ),
      TestFileExample.fromProjectFilePath(
        'test/src/parser/expression/data_type/double/double_test.dart',
      ),
    ],
  ),
  matches:
      // Will be matched by the int or double data type, so we don't need to match it here.
      (_) => false,
  parse:
      // Will be parsed by the int or double data type, so we don't need to parse it here.
      (_) => throw UnimplementedError(
        'num data type does not parse values directly.',
      ),
  methods: standardDynamicMethods,
  properties: standardDynamicProperties,
  unaryOperators: standardNumberUnaryOperators,
  binaryOperators: standardNumberBinaryOperators,
);
