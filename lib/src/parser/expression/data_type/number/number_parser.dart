import 'package:template_engine/template_engine.dart';

bool matchesIntegerLiteral(List<CodeToken> tokens) =>
    tokens.isNotEmpty &&
    tokens.first.type == .number &&
    (matchesHexadecimal(tokens) || !_isDoubleLiteral(tokens));

bool matchesDoubleLiteral(List<CodeToken> tokens) =>
    tokens.isNotEmpty &&
    tokens.first.type == .number &&
    _isDoubleLiteral(tokens);

Expression parseIntegerLiteral(CodeTokenStream tokenStream) {
  final token = tokenStream.consume();
  final nextToken = tokenStream.peek();
  if (_isHexadecimal(token, nextToken)) {
    tokenStream.consume();
    return LiteralExpression(
      int.parse(nextToken.value.substring(1), radix: 16),
    );
  }
  return LiteralExpression(int.parse(token.value));
}

Expression parseDoubleLiteral(CodeTokenStream tokenStream) {
  final tokens = tokenStream.peekRemaining();
  final base = tokenStream.consume().value;
  final numberParts = [base];

  if (_isScientificNotationWithToken2(tokens.length > 1 ? tokens[1] : null)) {
    numberParts.add(tokenStream.consume().value);
  } else if (_isScientificNotationWithSign(
    tokens.length > 1 ? tokens[1] : null,
    tokens.length > 2 ? tokens[2] : null,
    tokens.length > 3 ? tokens[3] : null,
  )) {
    numberParts.add(tokenStream.consume().value);
    numberParts.add(tokenStream.consume().value);
    numberParts.add(tokenStream.consume().value);
  }

  return LiteralExpression(double.parse(numberParts.join()));
}

bool matchesHexadecimal(List<CodeToken> tokens) =>
    tokens.length > 1 && _isHexadecimal(tokens[0], tokens[1]);

bool _isHexadecimal(CodeToken token1, CodeToken token2) =>
    token1.value == '0' &&
    token2.value.toLowerCase().startsWith('x') &&
    token2.value.length > 1 &&
    RegExp(
      r'^[0123456789ABCDEF]+$',
      caseSensitive: false,
    ).hasMatch(token2.value.substring(1));

bool _isDoubleLiteral(List<CodeToken> tokens) =>
    tokens.first.value.contains('.') ||
    _isScientificNotationWithToken2(tokens.length > 1 ? tokens[1] : null) ||
    _isScientificNotationWithSign(
      tokens.length > 1 ? tokens[1] : null,
      tokens.length > 2 ? tokens[2] : null,
      tokens.length > 3 ? tokens[3] : null,
    );

bool _isScientificNotationWithToken2(CodeToken? token) =>
    token != null &&
    token.value.toLowerCase().startsWith('e') &&
    token.value.length > 1 &&
    _isValidNumber(token.value.substring(1));

bool _isScientificNotationWithSign(
  CodeToken? token2,
  CodeToken? token3,
  CodeToken? token4,
) =>
    token2?.value.toLowerCase() == 'e' &&
    (token3?.value == '-' || token3?.value == '+') &&
    token4?.type == .number;

bool _isValidNumber(String number) {
  final result = num.tryParse(number);
  return result != null && !result.isNaN;
}
