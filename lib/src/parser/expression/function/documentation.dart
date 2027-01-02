import 'dart:io';

import 'package:template_engine/template_engine.dart';

/// Functions that create documentation of the [TemplateEngine] configuration
final standardDocumentationFunctions = FunctionGroup(
  'Documentation functions',
  [
    codeBlockDocumentation,
    statementDocumentation,
    expressionDocumentation,
    dataTypeDocumentation,
    constantDocumentation,
    variableDocumentation,
    functionDocumentation,
    exampleDocumentation,
  ],
);

class TitleLevelParameter extends Parameter<int> {
  TitleLevelParameter()
    : super(
        name: 'titleLevel',
        description: 'The level of the title',
        presence: PresenceOptionalWithDefaultValue(1),
      );

  static int getValue(FunctionCallContext context) {
    var titleLevel = context.argumentValues['titleLevel'];
    if (titleLevel < 1) {
      context.addWarning(
        'Parameter titleLevel was $titleLevel but must be >=1',
        context.argumentLocations['titleLevel']!,
      );
      titleLevel = 1;
    }
    if (titleLevel > 10) {
      context.addWarning(
        'Parameter titleLevel was $titleLevel but must be <=10',
        context.argumentLocations['titleLevel']!,
      );
      titleLevel = 10;
    }
    return titleLevel;
  }
}

class GrammarParameter extends Parameter<Grammar> {
  GrammarParameter()
    : super(
        name: 'grammar',
        description:
            'The grammar to use for documentation. '
            'If not provided, the standard grammar is used.',
        presence: PresenceOptional(),
      );

  static Grammar getValue(FunctionCallContext context) {
    var grammar = context.argumentValues['grammar'] as Grammar?;
    if (grammar == null) {
      return context.renderContext.grammar;
    }
    return grammar;
  }
}

class DocumentationFunctionDefinition<T> extends FunctionDefinition<T> {
  DocumentationFunctionDefinition({
    required super.name,
    List<Parameter<dynamic>> additionalParameters = const [],
    required super.documentation,
    required T Function(
      FunctionCallContext context,
      Grammar grammar,
      int titleLevel,
    )
    documentationFunction,
  }) : super(
         parameters: [
           TitleLevelParameter(),
           GrammarParameter(),
           ...additionalParameters,
         ],
         function: (context) => documentationFunction(
           context,
           GrammarParameter.getValue(context),
           TitleLevelParameter.getValue(context),
         ),
       );
}

final codeBlockDocumentation = DocumentationFunctionDefinition(
  name: 'codeBlockDocumentation',
  documentation: FunctionDefinitionDocumentation(
    description:
        'Generates markdown documentation of all code blocks that can be used '
        'within a TemplateEngine',
    examples: [],
  ),
  documentationFunction: (context, grammar, titleLevel) =>
      aggregatedCodeBlockDocumentation(grammar, titleLevel),
);

final statementDocumentation = DocumentationFunctionDefinition(
  name: 'statementDocumentation',
  documentation: FunctionDefinitionDocumentation(
    description:
        'Generates markdown documentation on all statements '
        'that are defined in the $templateEngineHyperLink Grammar',
    examples: [],
  ),
  documentationFunction: (context, grammar, titleLevel) =>
      aggregatedStatementDocumentation(grammar, titleLevel),
);

final expressionDocumentation = DocumentationFunctionDefinition(
  name: 'expressionDocumentation',
  documentation: FunctionDefinitionDocumentation(
    description:
        'Generates markdown documentation on expressions '
        'that can be used',
    examples: [],
  ),
  documentationFunction: (context, grammar, titleLevel) =>
      aggregatedExpressionDocumentation(grammar, titleLevel),
);

final dataTypeDocumentation = DocumentationFunctionDefinition(
  name: 'dataTypeDocumentation',
  documentation: FunctionDefinitionDocumentation(
    description:
        'Generates markdown documentation on all data types '
        'that are defined in the $templateEngineHyperLink Grammar',
    examples: [],
  ),
  documentationFunction: (context, grammar, titleLevel) =>
      aggregatedDataTypeDocumentation(grammar, titleLevel),
);

final constantDocumentation = DocumentationFunctionDefinition(
  name: 'constantDocumentation',
  documentation: FunctionDefinitionDocumentation(
    description:
        'Generates markdown documentation on all constants '
        'that are defined in the $templateEngineHyperLink Grammar',
    examples: [],
  ),

  documentationFunction:
      // aggregateConstantMarkdownDocumentation
      (context, grammar, titleLevel) =>
          aggregatedConstantDocumentation(grammar, titleLevel),
);

final functionDocumentation = DocumentationFunctionDefinition(
  name: 'functionDocumentation',
  documentation: FunctionDefinitionDocumentation(
    description:
        'Generates markdown documentation on all functions '
        'that are defined in the $templateEngineHyperLink Grammar',
    examples: [],
  ),
  documentationFunction: (context, grammar, titleLevel) =>
      aggregatedFunctionDocumentation(grammar, titleLevel),
);

final variableDocumentation = DocumentationFunctionDefinition(
  name: 'variableDocumentation',
  documentation: FunctionDefinitionDocumentation(
    description:
        'Generates markdown documentation of variables '
        'that can be used within a $templateEngineHyperLink',
    examples: [],
  ),

  documentationFunction: (context, grammar, titleLevel) => [
    'A [variable](https://en.wikipedia.org/wiki/Variable_(computer_science)) is',
    'a named container for some type of information',
    '(like a [number](https://en.wikipedia.org/wiki/Double-precision_floating-point_format), '
        '[boolean](https://en.wikipedia.org/wiki/Boolean_data_type), '
        '[string](https://en.wikipedia.org/wiki/String_(computer_science)), etc...)',
    '',
    '* Variables are stored as key, value pairs in a dart Map<String, dynamic> where:',
    '  * String=Variable name',
    '  * dynamic=Variable value',
    '* Variables can be used in an expression',
    '* Initial variable values are passed to the TemplateEngine.render method',
    '* Variables can be modified during rendering',
    '',
    'The [variable name](https://en.wikipedia.org/wiki/Variable_(computer_science)) ',
    'identifies the variable and corresponds with the keys',
    'in the variable map.',
    '',
    'The [variable names](https://en.wikipedia.org/wiki/Variable_(computer_science)):  ',
    '* are [case sensitive](https://en.wikipedia.org/wiki/Case_sensitivity)!',
    '* conventions: use [lowerCamelCase](https://en.wikipedia.org/wiki/Camel_case)',
    '* must be unique and does not match a other reserved keyword '
        '(e.g. statements, functions, constants, etc)',
    '',
    'Variables can be nested. Concatenate '
        '[variable names](https://en.wikipedia.org/wiki/Variable_(computer_science))'
        ' separated with dot\'s to get the variable value of a nested '
        '[variable name](https://en.wikipedia.org/wiki/Variable_(computer_science)):'
        '',
    'E.g.:<br>',
    'Variable map: {\'person\': {\'name\': \'John Doe\', \'age\',30}}<br>',
    'Variable name person.name: refers to the variable value of \'John Doe\'',
    '',
    'Examples:',
    ...variableExamples.map((example) => '* ${example.toMarkdownLink()}'),
  ].join('\n'),
);

final exampleDocumentation = DocumentationFunctionDefinition(
  name: 'exampleDocumentation',
  documentation: FunctionDefinitionDocumentation(
    description:
        'Generates markdown documentation of all the examples of '
        'a $templateEngineHyperLink. '
        'This could be used to generate example.md file.',
    examples: [],
  ),
  documentationFunction: (context, grammar, titleLevel) =>
      _createMarkdownExamples(grammar, titleLevel),
);

String _createMarkdownExamples(Grammar grammar, int titleLevel) => [
  markdownTitle(titleLevel, 'Code blocks'),
  markdownTitle(titleLevel + 1, 'Statement code blocks'),
  for (var statement in grammar.statements)
    _createMarkDownExamplesFor(
      title: statement.documentation.title,
      titleLevel: titleLevel + 2,
      testFileExamples: statement.documentation.examples
          .whereType<TestFileExample>(),
    ),
  _createMarkDownExamplesFor(
    title: 'Custom statements',
    titleLevel: titleLevel + 2,
    testFileExamples: [customStatementExample],
  ),

  markdownTitle(titleLevel, 'Expressions'),

  _createMarkDownExamplesForDataTypes(
    titleLevel: titleLevel + 1,
    grammar: grammar,
  ),

  _createMarkDownExamplesFor(
    title: 'Variables',
    titleLevel: titleLevel + 1,
    testFileExamples: variableExamples,
  ),

  _createMarkDownExamplesFor(
    title: 'Constants',
    titleLevel: titleLevel + 1,
    testFileExamples: [
      ...grammar.constants.expand(
        (constant) =>
            constant.documentation.examples.whereType<TestFileExample>(),
      ),
      customConstantExample,
    ],
  ),

  markdownTitle(titleLevel + 1, 'Functions'),
  for (var functionGroup in grammar.functionGroups)
    _createMarkDownExamplesFor(
      title: functionGroup.name,
      titleLevel: titleLevel + 2,
      testFileExamples: functionGroup.examples.whereType<TestFileExample>(),
    ),
  _createMarkDownExamplesFor(
    title: 'Custom functions',
    titleLevel: titleLevel + 2,
    testFileExamples: [customFunctionExample],
  ),
].join('\n');

String _createMarkDownExamplesForDataTypes({
  required int titleLevel,
  required Grammar grammar,
}) {
  var markdown = StringBuffer();
  markdown.writeln(markdownTitle(titleLevel, 'Data types'));
  markdown.writeln('* ${customDataTypeExample.toMarkdownLink()}');
  markdown.writeln('* ${customPropertyExample.toMarkdownLink()}');
  markdown.writeln('* ${customMethodExample.toMarkdownLink()}');
  markdown.writeln('* ${customOperatorExample.toMarkdownLink()}');

  for (var dataType in grammar.dataTypes) {
    markdown.writeln(
      _createMarkDownExamplesFor(
        title: typeToString(dataType.datatypeType, includeGenerics: false),
        titleLevel: titleLevel + 1,
        testFileExamples: dataType.documentation.examples
            .whereType<TestFileExample>(),
      ),
    );
    markdown.writeln(
      _createMarkDownSubBulletsFor(
        title: 'Properties',
        titleLevel: titleLevel + 2,
        testFileExamples: dataType.properties
            .expand((p) => p.examples)
            .whereType<TestFileExample>(),
      ),
    );
    markdown.writeln(
      _createMarkDownSubBulletsFor(
        title: 'Methods',
        titleLevel: titleLevel + 2,
        testFileExamples: dataType.methods
            .expand((m) => m.examples)
            .whereType<TestFileExample>(),
      ),
    );
    markdown.writeln(
      _createMarkDownSubBulletsFor(
        title: 'Operators',
        titleLevel: titleLevel + 2,
        testFileExamples: [
          ...dataType.unaryOperators
              .expand((o) => o.examples)
              .whereType<TestFileExample>(),
          ...dataType.binaryOperators
              .expand((o) => o.examples)
              .whereType<TestFileExample>(),
        ],
      ),
    );
  }
  return markdown.toString();
}

String _createMarkDownExamplesFor({
  required String title,
  required int titleLevel,
  required Iterable<TestFileExample> testFileExamples,
}) {
  if (testFileExamples.isEmpty) return '';
  return [
    '${'#' * (titleLevel)} $title',
    ...testFileExamples.map(
      (testFileExample) => '* ${testFileExample.toMarkdownLink()}',
    ),
  ].join('\n');
}

String _createMarkDownSubBulletsFor({
  required String title,
  required int titleLevel,
  required Iterable<TestFileExample> testFileExamples,
}) {
  if (testFileExamples.isEmpty) return '';
  return [
    '* $title',
    ...testFileExamples.map(
      (testFileExample) => '  * ${testFileExample.toMarkdownLink()}',
    ),
  ].join('\n');
}

// Checks if the current directory is named 'template_engine'
// This is needed because the documentation is generated by the
// documentation_builder which has additional functions that
// we do not want to display in the template_engine documentation
//
// This uses the current working directory from Dart:io
// and compares the last segment to 'template_engine'
bool get isTemplateEngineProject {
  try {
    return Directory.current.path.split(Platform.pathSeparator).last ==
        'template_engine';
  } catch (_) {
    // If Directory.current is not available (e.g., web), return false
    return false;
  }
}
