import 'package:template_engine/template_engine.dart';

final standardStatements = <StatementDefinition>[
  commentStatement,
  assignStatement,
  ifStatement,
  forStatement,
  forEachStatement,
  whileStatement,
];

class StatementDefinition {
  /// [reservedKeywords] are used to check if identifiers (e.g. variables,
  /// function names, constants, etc) are not using reserved keywords
  /// All statement related keywords should be added here
  /// (e.g. if, else, endif, for, next, while etc)
  final Set<String> reservedKeywords;

  /// Standalone branch or closing keywords that do not match this definition.
  final Set<String> standaloneLineKeywords;
  final bool Function(CodeTokenStream tokens) matches;
  final AstNode Function(TemplateParserDelegate parser, CodeTokenStream tokens)
  parse;
  final StatementDocumentation documentation;

  const StatementDefinition({
    required this.reservedKeywords,
    this.standaloneLineKeywords = const {},
    required this.matches,
    required this.parse,
    required this.documentation,
  });
}

class StatementDocumentation extends DefinitionDocumentation {
  /// Creates documentation for a named grammar definition.
  const StatementDocumentation({
    required super.title,
    required super.description,
    super.syntax,
    super.examples = const [],
  });

  @override
  String createMarkdownDocumentation(
    Grammar grammar,
    int titleLevel,
  ) => <String>[
    markdownTitle(titleLevel, title),
    description,
    if (syntax != null) ...[
      '> **Syntax**',
      '> ```',
      for (var line
          in syntax!
              .codeBlockFunction(grammar.codeBlockDelimiter)
              .replaceAll('<br>', '\n')
              .split('\n'))
        '> $line',
      '> ```',
      for (var line
          in syntax!
              .explanationFunction(grammar.codeBlockDelimiter)
              .replaceAll('<br>', '\n')
              .split('\n'))
        '> $line',
    ],

    ...examples
        .whereType<ExpressionBlockExample>()
        .map(
          (example) => [
            '',
            '> **Example**',
            '> ```',
            for (var variableName in example.variables.keys)
              '> ${createVariableAssignment(grammar.codeBlockDelimiter, variableName, example.variables[variableName])}',
            for (var line
                in example
                    .expressionBlockFunction(grammar.codeBlockDelimiter)
                    .replaceAll('<br>', '\n')
                    .split('\n'))
              '> $line',
            '> ```',
            for (var line
                in example
                    .toShouldRenderMarkdown()
                    .replaceAll('<br>', '\n')
                    .split('\n'))
              '> $line<br>',
          ],
        )
        .expand((list) => list),
    '',
    ...examples.whereType<TestFileExample>().map(
      (example) =>
          '${example.typeString}: ${example.toMarkdown(grammar.codeBlockDelimiter)}',
    ),
  ].join('\n');

  String createVariableAssignment(
    CodeBlockDelimiter codeBlockDelimiter,
    String variableName,
    dynamic variableValue,
  ) =>
      '${codeBlockDelimiter.start} '
      '$variableName = ${_formatVariableValue(variableValue)} '
      '${codeBlockDelimiter.end}';

  String _formatVariableValue(dynamic value) {
    if (value is String) {
      final escaped = value
          .replaceAll(r'\', r'\\')
          .replaceAll('"', r'\"')
          .replaceAll('\n', r'\n')
          .replaceAll('\r', r'\r')
          .replaceAll('\t', r'\t');
      return '"$escaped"';
    }
    if (value is List) {
      return 'List(${value.map(_formatVariableValue).join(', ')})';
    }
    if (value is Set) {
      return 'Set(${value.map(_formatVariableValue).join(', ')})';
    }
    if (value is Map) {
      final entries = value.entries.map(
        (entry) =>
            '${_formatVariableValue(entry.key)}: ${_formatVariableValue(entry.value)}',
      );
      return 'Map(${entries.join(', ')})';
    }
    return '$value';
  }
}

String aggregatedCodeBlockDocumentation(Grammar grammar, int titleLevel) => [
  'Templates that are processed by $templateEngineHyperLink '
      'are made out of different blocks:',
  '* Text blocks: static template text that is not a code block',
  '* Code blocks:',
  '  * statement blocks: perform an action',
  '  * expression blocks: produce a value',
  '',
  'A code block:',
  '* Starts with some bracket and/or character combination, e.g.: {{',
  '* Followed by statement or expression syntax',
  '* Ends with some closing bracket and/or character combination, e.g.: }}',
  markdownTitle(titleLevel + 1, 'Code block delimiters'),
  'By default the $templateEngineHyperLink code blocks start with {{ and end with }} ',
  'brackets, just like the popular template engines ',
  '[Mustache](https://mustache.github.io/) and ',
  '[Handlebars](https://handlebarsjs.com).',
  '',
  'You can also define alternative code block delimiters in '
      'the $templateEngineHyperLink ',
  'constructor grammar parameter. See Grammar.codeBlockDelimiter',
  '',
  'It is recommended to use a start and end combination that is not used ',
  'elsewhere in your templates, e.g.: Do not use < > as code block start and end ',
  'if your template contains HTML or XML',
  '',

  //FIXME move to separate documentation function
  markdownTitle(titleLevel, 'Expressions'),
  'An expression is something that produces a value. ',
  'Examples are: ',
  '* variables',
  '* constants',
  '* function calls',
  '* data type literals (e.g. numbers, strings, lists, maps)',
  '  * property access',
  '  * method calls',
  '  * operators',
  '* or a combination of all of the above',
  '',
  'Expressions can be used:',
  '* inside statements (e.g. the condition of an if statement or '
      'the value of an assignment statement)',
  '* as an expression code block, e.g. '
      '${grammar.codeBlockDelimiter.start} sin(pi) ${grammar.codeBlockDelimiter.end}',
  '',
  'You can define your own expression grammar or '
      'modify or add tot the standard $templateEngineHyperLink grammar.',
  '* ${customDataTypeExample.toMarkdownLink()}',
  '  * ${customPropertyExample.toMarkdownLink()}',
  '  * ${customMethodExample.toMarkdownLink()}',
  '  * ${customOperatorExample.toMarkdownLink()}',
  '* ${customConstantExample.toMarkdownLink()}',
  '* ${customFunctionExample.toMarkdownLink()}',

  '',
].join('\n');

String aggregatedStatementDocumentation(Grammar grammar, int titleLevel) => [
  markdownTitle(titleLevel, 'Statements'),
  'A [statement](https://en.wikipedia.org/wiki/Statement_(computer_science)) '
      'is a code block (or a combination of code blocks with text blocks '
      'between them) that performs an action. ',

  'When a statement block or an expression block that calls a '
      'void-returning function or method is the only non-whitespace content '
      'on its line, '
      'its indentation and line ending are omitted from rendered output. '
      'Inline statement blocks and expression blocks preserve surrounding whitespace.',
  '',
  'The following DataTypes are supported '
      '(click on the links below for more information):',
  for (var statement in grammar.statements)
    '* <a id="include-in-toc"><a id="statement">${statement.documentation.title}</a></a>'
        '',
  markdownTitle(titleLevel + 1, 'Custom statements'),
  'The $templateEngineHyperLink comes with its own statements, but you can '
      'also remove/change or add your own statement grammar. ',
  '',
  'See ${customStatementExample.toMarkdownLink()}',
  '',
].join('\n');

final customStatementExample = TestFileExample.fromProjectFilePath(
  'test/src/parser/statement/custom_statement_test.dart',
);
