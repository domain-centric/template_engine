import 'package:template_engine/template_engine.dart';

final standardStringDataType = DataTypeDefinition<String>(
  documentation: DefinitionDocumentation(
    title: '$String',
    description: 'A form of data containing a sequence of characters',
    syntax: SyntaxDocumentation(
      codeBlockFunction: (delimiter) =>
          '${delimiter.start}\'Hello\'${delimiter.end}'
          ' or ${delimiter.start}"Hello"${delimiter.end}',
      explanationFunction: (delimiter) =>
          'A string is declared with a chain of characters, surrounded by '
          'two single (\') or double (") quotes to indicate the '
          'start and end of a string. In example: \'Hello\' or "Hello"',
    ),
    examples: [
      TestFileExample.fromProjectFilePath(
        'test/src/parser/expression/data_type/string/string_test.dart',
      ),
    ],
  ),
  matches: (List<CodeToken> tokens) => tokens.first.type == .string,
  parse: (tokenStream) {
    var token = tokenStream.consume();
    return LiteralExpression(token.value);
  },
  methods: [...standardDynamicMethods, ...standardStringMethods],
  properties: [...standardDynamicProperties, ...standardStringProperties],
  binaryOperators: standardStringBinaryOperators,
);
