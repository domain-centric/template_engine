import 'package:template_engine/template_engine.dart';

final standardListDataType = DataTypeDefinition<List<dynamic>>(
  documentation: DefinitionDocumentation(
    title: typeToString(List, includeGenerics: false),
    description: 'An indexable ordered collection of objects.',
    syntax: SyntaxDocumentation(
      codeBlockFunction: (delimiter) =>
          '${delimiter.start}List(1, 2, 3)${delimiter.end}',
      explanationFunction: (delimiter) =>
          'List() creates an empty list. Values can be supplied as '
          'constructor arguments.',
    ),
    examples: [
      TestFileExample.fromProjectFilePath(
        'test/src/parser/expression/data_type/list/list_test.dart',
      ),
    ],
  ),
  reservedKeywords: {'list'},
  matches: (List<CodeToken> tokens) =>
      tokens.length >= 2 &&
      tokens[0].value.toLowerCase() == 'list' &&
      tokens[1].value == '(',
  parse: (tokenStream) {
    final listItems = <Expression>[];

    tokenStream.consume();
    if (tokenStream.consume().value != '(') {
      throw ParseError(
        'Expected `(` after `List`',
        tokenStream.peek().location,
      );
    }

    if (tokenStream.peek().value == ')') {
      tokenStream.consume();
      return ListExpression(listItems);
    }

    while (!tokenStream.isAtEnd) {
      final currentToken = tokenStream.peek();

      if (currentToken.value == ',') {
        throw ParseError(
          'Expected list value before `,`',
          currentToken.location,
        );
      }

      if (currentToken.value == ')') {
        tokenStream.consume();
        return ListExpression(listItems);
      }

      final parser = ExpressionParser(
        Grammar.standard(),
        tokenStream,
        <ParseError>[],
      );
      listItems.add(parser.parseExpression());

      final separator = tokenStream.peek();
      if (separator.value == ',') {
        tokenStream.consume();
        if (tokenStream.peek().value == ')') {
          throw ParseError(
            'Expected list value after `,`',
            tokenStream.peek().location,
          );
        }
        continue;
      }
      if (separator.value == ')') {
        tokenStream.consume();
        return ListExpression(listItems);
      }
      throw ParseError(
        'Expected `,` or `)` in List constructor',
        separator.location,
      );
    }

    throw ParseError(
      'Missing closing parenthesis `)` in List constructor',
      tokenStream.peek().location,
    );
  },
  methods: [...standardDynamicMethods, ...standardListMethods],
  properties: [...standardDynamicProperties, ...standardListProperties],
  binaryOperators: standardDynamicBinaryOperators,
);
