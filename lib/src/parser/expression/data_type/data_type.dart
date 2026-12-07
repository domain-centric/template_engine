import 'package:template_engine/src/parser/expression/data_type/number/num.dart';
import 'package:template_engine/template_engine.dart';

final standardDataTypes = <DataTypeDefinition<dynamic>>[
  standardBooleanDataType,
  standardIntDataType,
  standardDoubleDataType,
  standardNumDataType,
  standardStringDataType,
  standardListDataType,
  standardSetDataType,
  standardMapDataType,
];

/// A [data type](https://en.wikipedia.org/wiki/Data_type) defines what the
/// possible values an expression, such as a variable, operator
/// or a function call, might use.
///
/// The [TemplateEngine] supports several default [DataTypeDefinition]s.
class DataTypeDefinition<T> {
  final Type datatypeType = T;

  /// Documentation that describes the data type.
  final DefinitionDocumentation documentation;

  /// Optional: if the data type uses keywords
  /// e.g. 'true' or 'false' for boolean if [DataTypeDefinition] is for booleans
  final Set<String> reservedKeywords;

  /// Check if the first token(s) match the data type.
  final bool Function(List<CodeToken> tokens) matches;

  /// Consumes the first token(s) that represent the data type
  /// and converts them to an [Expression].
  final Expression Function(CodeTokenStream tokenStream) parse;

  /// Optional: a list of methods that can be called on this data type.
  final List<MethodDefinition> methods;

  /// Optional: a list of properties that can be accessed on this data type.
  final List<PropertyDefinition> properties;

  /// Unary operators supported by this data type.
  final List<UnaryOperatorDefinition> unaryOperators;

  /// Binary operators supported by this data type.
  final List<BinaryOperatorDefinition> binaryOperators;

  DataTypeDefinition({
    required this.documentation,
    this.reservedKeywords = const {},
    required this.matches,
    required this.parse,
    this.methods = const [],
    this.properties = const [],
    this.unaryOperators = const [],
    this.binaryOperators = const [],
  });

  DataTypeDefinition<T> copyWith({
    List<MethodDefinition>? methods,
    List<PropertyDefinition>? properties,
    List<UnaryOperatorDefinition>? unaryOperators,
    List<BinaryOperatorDefinition>? binaryOperators,
  }) => DataTypeDefinition<T>(
    documentation: documentation,
    reservedKeywords: reservedKeywords,
    matches: matches,
    parse: parse,
    methods: methods ?? this.methods,
    properties: properties ?? this.properties,
    unaryOperators: unaryOperators ?? this.unaryOperators,
    binaryOperators: binaryOperators ?? this.binaryOperators,
  );
}

String aggregatedDataTypeDocumentation(Grammar grammar, int titleLevel) {
  var markDown = StringBuffer();

  markDown.writeln(
    'A [data type](https://en.wikipedia.org/wiki/Data_type) defines what the '
    'possible values an expression, such as a variable, operator '
    'or a function call, might use.\n',
  );
  markDown.writeln(
    'The [template_engine](https://pub.dev/packages/template_engine) '
    'supports several default DataTypes.\n',
  );
  markDown.writeln('DataTypes can have properties, methods, and operators.');
  markDown.writeln(propertyDocumentation(grammar, titleLevel + 1));

  markDown.writeln(methodDocumentation(grammar, titleLevel + 1));

  markDown.writeln(operatorDocumentation(grammar, titleLevel + 1));

  for (var dataType in grammar.dataTypes) {
    markDown.writeln(
      dataType.documentation.createMarkdownDocumentation(
        grammar,
        titleLevel + 1,
      ),
    );

    if (dataType.properties.isNotEmpty) {
      markDown.writeln(markdownTitle(titleLevel + 2, 'Properties'));
      for (var property in dataType.properties) {
        markDown.writeln(
          property.documentation
              .createMarkdownDocumentation(grammar, titleLevel + 2)
              .replaceAll('<<OWNER>>', dataType.datatypeType.toString()),
        );
      }
    }

    if (dataType.methods.isNotEmpty) {
      markDown.writeln(markdownTitle(titleLevel + 2, 'Methods'));
      for (var method in dataType.methods) {
        markDown.writeln(
          method.documentation.createMarkdownDocumentation(
            grammar,
            titleLevel + 2,
          ),
        );
      }
    }

    if (dataType.unaryOperators.isNotEmpty ||
        dataType.binaryOperators.isNotEmpty) {
      markDown.writeln(markdownTitle(titleLevel + 2, 'Operators'));
      for (var unaryOperator in dataType.unaryOperators) {
        markDown.writeln(
          unaryOperator.documentation.createMarkdownDocumentation(
            grammar,
            titleLevel + 2,
          ),
        );
      }
      for (var binaryOperator in dataType.binaryOperators) {
        markDown.writeln(
          binaryOperator.documentation.createMarkdownDocumentation(
            grammar,
            titleLevel + 2,
          ),
        );
      }
    }
  }

  markDown.writeln(markdownTitle(titleLevel + 1, 'Custom data types'));
  markDown.writeln(
    'You can use the data types that are packaged with Template Engine, '
    'but you can also add or replace these with '
    'your own custom made data types. '
    'This is done by creating your own TemplateEngineConfiguration or '
    'adding to it using the withAdditionalDataTypes() method\n',
  );
  markDown.write('Example: ');
  markDown.writeln(customDataTypeExample.toMarkdownLink());

  return markDown.toString();
}

final customDataTypeExample = TestFileExample.fromProjectFilePath(
  'test/src/parser/expression/data_type/custom_data_type_test.dart',
);

void main() {
  print(aggregatedDataTypeDocumentation(Grammar.standard(), 1));
}
