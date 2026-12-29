import 'package:template_engine/template_engine.dart';

abstract class DocumentationProvider {
  MarkdownDocumentation get documentation;
}

abstract class MarkdownDocumentation {
  String createMarkdownDocumentation(Grammar grammar, int titleLevel);
}

/// Creates a Markdown heading with [titleLevel] hash characters.
String markdownTitle(int titleLevel, String title) =>
    '${'#' * titleLevel} $title';

/// Markdown link to the package on pub.dev.
const String templateEngineHyperLink =
    '[template_engine](https://pub.dev/packages/template_engine)';

const String templateEngineGitHubBlobMainUri =
    'https://github.com/domain-centric/template_engine/blob/main';

/// Documentation for a named template-engine grammar definition.
class DefinitionDocumentation
    implements MarkdownDocumentation, ExampleProvider {
  /// The title displayed for the definition.
  final String title;

  /// A description of the definition.
  final String description;

  /// Optional syntax and syntax explanation.
  final SyntaxDocumentation? syntax;

  @override
  final List<Example> examples;

  /// Creates documentation for a named grammar definition.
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
    '',
    ...examples.map(
      (example) =>
          '${example.typeString}: ${example.toMarkdown(grammar.codeBlockDelimiter)}',
    ),
  ].join('\n');
}

/// Documentation for the syntax of a grammar definition.
class SyntaxDocumentation {
  /// Builds the code block for this syntax using [delimiter].
  final String Function(CodeBlockDelimiter delimiter) codeBlockFunction;

  /// Builds an explanation of this syntax using [delimiter].
  final String Function(CodeBlockDelimiter delimiter) explanationFunction;

  /// Creates syntax documentation with code-block and explanation builders.
  SyntaxDocumentation({
    required this.codeBlockFunction,
    required this.explanationFunction,
  });
}

/// Converts [type] to Markdown for [grammar].
///
/// Known template-engine data types are wrapped in an HTML anchor so packages
/// such as `documentation_builder` can add links to detailed documentation.
/// Set [includeGenerics] to `true` to preserve generic type arguments.
String typeToMarkdown(Type type, {required bool includeGenerics}) {
  var result = StringBuffer();
  var typeString = typeToString(type, includeGenerics: includeGenerics);
  var tokens = _tokenizeType(typeString);
  for (var token in tokens) {
    if (token == '<' || token == '>' || token == ',') {
      result.write(token);
    } else {
      result.write('<a id="data-type">$token</a>');
    }
  }
  return result.toString();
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

String typeToString(Type type, {required bool includeGenerics}) {
  var typeString = type.toString();
  if (includeGenerics) {
    return typeString;
  }
  var indexOfGenerics = typeString.indexOf('<');
  if (indexOfGenerics != -1) {
    return typeString.substring(0, indexOfGenerics);
  }
  return typeString;
}
