import 'package:template_engine/template_engine.dart';

const _booleanKeywords = {'true', 'false'};

final standardBooleanDataType = DataTypeDefinition<bool>(
  documentation: DefinitionDocumentation(
    title: 'Boolean',
    description: 'A form of data with only two possible values: true or false',
    syntax: SyntaxDocumentation(
      codeBlockFunction: (delimiter) =>
          '${delimiter.start}true${delimiter.end}  ${delimiter.start}false${delimiter.end}',
      explanationFunction: (delimiter) =>
          'A boolean is declared with the word true or false '
          '(case un-sensitive).',
    ),
    examples: [
      TestFileExample.fromProjectFilePath(
        'test/src/parser/expression/data_type/boolean/boolean_test.dart',
      ),
    ],
  ),
  reservedKeywords: _booleanKeywords,
  matches: (tokens) =>
      _booleanKeywords.contains(tokens.first.value.toLowerCase()),
  parse: (tokenStream) {
    var token = tokenStream.consume();
    if (token.value.toLowerCase() == 'true') {
      return LiteralExpression(true);
    } else {
      return LiteralExpression(false);
    }
  },
  methods: standardDynamicMethods,
  properties: standardDynamicProperties,
  unaryOperators: standardBooleanUnaryOperators,
  binaryOperators: standardBooleanBinaryOperators,
);
