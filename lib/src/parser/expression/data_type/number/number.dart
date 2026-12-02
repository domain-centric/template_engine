import 'package:template_engine/template_engine.dart';

final standardNumberDataType = DataTypeDefinition<num>(
  documentation: DefinitionDocumentation(
    title: 'Number',
    description: 'A form of data to express the size of something.',
    syntax: SyntaxDocumentation(
      codeBlockFunction: (definition) => '{{-12.34}}',
      explanationFunction: (delimiter) => [
        'Numbers are declared in many ways:',
        '* integer (e.g. 2021)',
        '* fragments (e.g. 3.14)',
        '* positive (e.g. 10 or +10 or 10.2)',
        '* negative (e.g. -11 or -1.2)',
        '* scientific (e.g. 1e3 = 1000.0 or -123e-2 = -1.23)',
        '* hexadecimal (e.g. 0x1f = 31 or -0xFF = -255)',
      ].join('<br>'),
    ),
    examples: [
      TestFileExample.fromProjectFilePath(
        'test/src/parser/expression/data_type/number/number_test.dart',
      ),
    ],
  ),
  matches: (tokens) => tokens.first.type == .number,
  parse: (tokenStream) {
    var token1 = tokenStream.consume();
    var token2 = tokenStream.peek(offset: 0);
    var token3 = tokenStream.peek(offset: 1);
    var token4 = tokenStream.peek(offset: 2);
    if (_isScientificNotationWithToken2(token2)) {
      tokenStream.consume();
      return LiteralExpression(num.parse([token1.value, token2.value].join()));
    }
    if (_isScientificNotationWithToken2to4(token2, token3, token4)) {
      tokenStream.consume();
      tokenStream.consume();
      tokenStream.consume();
      return LiteralExpression(
        num.parse(
          [token1.value, token2.value, token3.value, token4.value].join(),
        ),
      );
    }
    if (isHexadecimal(token1, token2)) {
      tokenStream.consume();
      return LiteralExpression(num.parse([token1.value, token2.value].join()));
    }
    return LiteralExpression(num.parse(token1.value));
  },
);

bool isHexadecimal(CodeToken token1, CodeToken token2) =>
    token1.value == '0' &&
    token2.value.toLowerCase().startsWith('x') &&
    token2.value.length > 1 &&
    _isValidHexadecimal(token2.value.substring(1));

bool _isValidHexadecimal(String binary) =>
    RegExp(r'^[0123456789ABCDEF]+$', caseSensitive: false).hasMatch(binary);

bool _isScientificNotationWithToken2to4(
  CodeToken token2,
  CodeToken token3,
  CodeToken token4,
) =>
    token2.value.toLowerCase() == 'e' &&
    token3.value == '-' &&
    token4.type == .number;

bool _isScientificNotationWithToken2(CodeToken token2) =>
    token2.value.toLowerCase().startsWith('e') &&
    token2.value.length > 1 &&
    _isValidNumber(token2.value.substring(1));

bool _isValidNumber(String number) {
  var result = num.tryParse(number);
  return result != null && !result.isNaN;
}
