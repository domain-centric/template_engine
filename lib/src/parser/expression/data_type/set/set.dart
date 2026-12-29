import 'package:template_engine/template_engine.dart';

final standardSetDataType = DataTypeDefinition<Set<dynamic>>(
  documentation: DefinitionDocumentation(
    title: typeToString(Set, includeGenerics: false),
    description: 'An unordered collection of unique objects.',
    syntax: SyntaxDocumentation(
      codeBlockFunction: (delimiter) =>
          '${delimiter.start}Set(1, 2, 3)${delimiter.end}',
      explanationFunction: (delimiter) =>
          'Set() creates an empty set. Values can be supplied as '
          'constructor arguments.',
    ),
    examples: [
      TestFileExample.fromProjectFilePath(
        'test/src/parser/expression/data_type/set/set_test.dart',
      ),
    ],
  ),
  reservedKeywords: {'set'},
  matches: (List<CodeToken> tokens) =>
      tokens.length >= 2 &&
      tokens[0].value.toLowerCase() == 'set' &&
      tokens[1].value == '(',
  parse: (tokenStream) {
    final setItems = <Expression>{};

    tokenStream.consume();
    if (tokenStream.consume().value != '(') {
      throw ParseError('Expected `(` after `Set`', tokenStream.peek().location);
    }

    if (tokenStream.peek().value == ')') {
      tokenStream.consume();
      return SetExpression(setItems);
    }

    while (!tokenStream.isAtEnd) {
      final currentToken = tokenStream.peek();
      if (currentToken.value == ',') {
        throw ParseError(
          'Expected set value before `,`',
          currentToken.location,
        );
      }
      if (currentToken.value == ')') {
        tokenStream.consume();
        return SetExpression(setItems);
      }

      final parser = ExpressionParser(
        Grammar.standard(),
        tokenStream,
        <ParseError>[],
      );
      setItems.add(parser.parseExpression());

      final separator = tokenStream.peek();
      if (separator.value == ',') {
        tokenStream.consume();
        if (tokenStream.peek().value == ')') {
          throw ParseError(
            'Expected set value after `,`',
            tokenStream.peek().location,
          );
        }
        continue;
      }
      if (separator.value == ')') {
        tokenStream.consume();
        return SetExpression(setItems);
      }
      throw ParseError(
        'Expected `,` or `)` in Set constructor',
        separator.location,
      );
    }

    throw ParseError(
      'Missing closing parenthesis `)` in Set constructor',
      tokenStream.peek().location,
    );
  },
  methods: [...standardDynamicMethods, ...standardSetMethods],
  properties: [...standardDynamicProperties, ...standardSetProperties],
  binaryOperators: standardDynamicBinaryOperators,
);
