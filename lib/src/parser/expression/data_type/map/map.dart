import 'package:template_engine/template_engine.dart';

final standardMapDataType = DataTypeDefinition<Map<dynamic, dynamic>>(
  documentation: DefinitionDocumentation(
    title: typeToString(Map, includeGenerics: false),
    description: 'A collection of key-value pairs.',
    syntax: SyntaxDocumentation(
      codeBlockFunction: (delimiter) =>
          '${delimiter.start}Map("name": "Nils", "age": 12)${delimiter.end}',
      explanationFunction: (delimiter) =>
          'Map() creates an empty map. Key-value pairs can be supplied '
          'using the syntax key: value.',
    ),
    examples: [
      TestFileExample.fromProjectFilePath(
        'test/src/parser/expression/data_type/map/map_test.dart',
      ),
    ],
  ),
  reservedKeywords: {'map'},
  matches: (List<CodeToken> tokens) =>
      tokens.length >= 2 &&
      tokens[0].value.toLowerCase() == 'map' &&
      tokens[1].value == '(',
  parse: (tokenStream) {
    final entries = <Expression, Expression>{};

    tokenStream.consume();
    if (tokenStream.consume().value != '(') {
      throw ParseError('Expected `(` after `Map`', tokenStream.peek().location);
    }

    if (tokenStream.peek().value == ')') {
      tokenStream.consume();
      return MapExpression(entries);
    }

    while (!tokenStream.isAtEnd) {
      final currentToken = tokenStream.peek();
      if (currentToken.value == ',') {
        throw ParseError('Expected map key before `,`', currentToken.location);
      }
      if (currentToken.value == ')') {
        tokenStream.consume();
        return MapExpression(entries);
      }

      final keyParser = ExpressionParser(
        Grammar.standard(),
        tokenStream,
        <ParseError>[],
      );
      final keyExpression = keyParser.parseExpression();

      if (tokenStream.peek().value != ':') {
        throw ParseError(
          'Expected `:` after map key',
          tokenStream.peek().location,
        );
      }
      tokenStream.consume();

      final valueParser = ExpressionParser(
        Grammar.standard(),
        tokenStream,
        <ParseError>[],
      );
      entries[keyExpression] = valueParser.parseExpression();

      final separator = tokenStream.peek();
      if (separator.value == ',') {
        tokenStream.consume();
        if (tokenStream.peek().value == ')') {
          throw ParseError(
            'Expected map entry after `,`',
            tokenStream.peek().location,
          );
        }
        continue;
      }
      if (separator.value == ')') {
        tokenStream.consume();
        return MapExpression(entries);
      }
      throw ParseError(
        'Expected `,` or `)` in Map constructor',
        separator.location,
      );
    }

    throw ParseError(
      'Missing closing parenthesis `)` in Map constructor',
      tokenStream.peek().location,
    );
  },
  methods: [...standardDynamicMethods, ...standardMapMethods],
  properties: [...standardDynamicProperties, ...standardMapProperties],
  binaryOperators: standardDynamicBinaryOperators,
);
