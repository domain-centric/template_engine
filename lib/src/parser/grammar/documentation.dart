import 'package:collection/collection.dart';
import 'package:template_engine/template_engine.dart';

abstract class DocumentationProvider {
  MarkdownDocumentation get documentation;
}

abstract class MarkdownDocumentation {
  String createMarkdownDocumentation(Grammar grammar, int titleLevel);
}

String markdownTitle(int titleLevel, String title) =>
    '${'#' * titleLevel} $title';

const String templateEngineHyperLink =
    '[template_engine](https://pub.dev/packages/template_engine)';

const String templateEngineGitHubBlobMainUri =
    'https://github.com/domain-centric/template_engine/blob/main';

class DefinitionDocumentation
    implements MarkdownDocumentation, ExampleProvider {
  final String title;
  final String description;
  final SyntaxDocumentation? syntax;
  @override
  final List<Example> examples;

  const DefinitionDocumentation({
    required this.title,
    required this.description,
    this.syntax,
    this.examples = const [],
  });

  @override
  String createMarkdownDocumentation(
    Grammar grammar,
    int titleLevel,
  ) => <String>[
    markdownTitle(titleLevel, title),
    description,
    if (syntax != null) ...[
      '```',
      syntax!.codeBlockFunction(grammar.codeBlockDelimiter),
      '```',
      if (syntax!.explanationFunction(grammar.codeBlockDelimiter).isNotEmpty)
        syntax!.explanationFunction(grammar.codeBlockDelimiter),
    ],
    ...examples.map(
      (example) =>
          '${example.typeString}: ${example.toMarkdown(grammar.codeBlockDelimiter)}',
    ),
  ].join('\n');

}

class SyntaxDocumentation {
  final String Function(CodeBlockDelimiter delimiter) codeBlockFunction;
  final String Function(CodeBlockDelimiter delimiter) explanationFunction;

  SyntaxDocumentation({
    required this.codeBlockFunction,
    required this.explanationFunction,
  });
}

String typeToMarkdown(Grammar grammar, Type type) {
  var typeString = StringBuffer();
  var tokens = _tokenizeType(type.toString());
  for (var token in tokens) {
    var dataType = grammar.dataTypes.firstWhereOrNull(
      (dataType) => typeToStringWithoutGenerics(dataType.datatypeType) == token,
    );
    var newToken = dataType == null
        ? token
        : '[$token](#${token.toLowerCase()})';
    typeString.write(newToken);
  }
  return typeString.toString();
}

List<String> _tokenizeType(String type) {
  final tokens = <String>[];
  final buffer = StringBuffer();

  void flush() {
    if (buffer.isNotEmpty) {
      tokens.add(buffer.toString());
      buffer.clear();
    }
  }

  for (final ch in type.split('')) {
    switch (ch) {
      case '<':
      case '>':
      case ',':
        flush();
        tokens.add(ch);
        break;

      case ' ':
      case '\t':
      case '\n':
      case '\r':
        flush();
        break;

      default:
        buffer.write(ch);
    }
  }

  flush();
  return tokens;
}

String typeToStringWithoutGenerics(Type type) {
  var typeString = type.toString();
  var indexOfGenerics = typeString.indexOf('<');
  if (indexOfGenerics != -1) {
    return typeString.substring(0, indexOfGenerics);
  }
  return typeString;
}
