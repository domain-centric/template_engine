import 'package:collection/collection.dart';
import 'package:template_engine/template_engine.dart';

class CodeBlockDelimiter {
  // delimiter symbols, indicating the start of a code block
  final String start;
  // delimiter symbols, indicating the end of a code block
  final String end;

  const CodeBlockDelimiter({required this.start, required this.end});

  const CodeBlockDelimiter.standard() : start = '{{', end = '}}';
}

/// Defines the [TemplateEngine] syntax,
/// which can be customized by providing a custom [Grammar]
/// to the [TemplateEngine] constructor.
class Grammar {
  final CodeBlockDelimiter codeBlockDelimiter;
  final List<StatementDefinition> statements;
  final List<DataTypeDefinition<dynamic>> dataTypes;
  final List<ConstantDefinition> constants;
  final Map<String, ConstantDefinition> _constantLookUp;
  late final List<UnaryOperatorDefinition> unaryOperators =
      _createUnaryOperators();
  late final Map<String, List<UnaryOperatorDefinition>> _unaryOperatorLookUp =
      _createUnaryOperatorLookUp();
  late final List<BinaryOperatorDefinition> binaryOperators =
      _createBinaryOperators();
  late final Map<String, List<BinaryOperatorDefinition>> _binaryOperatorLookUp =
      _createBinaryOperatorLookUp();
  late final Map<String, List<PropertyDefinition>> _propertyLookUp =
      _createPropertyLookUp();
  final List<FunctionGroup> functionGroups;
  final Map<String, FunctionDefinition> _functionLookUp;

  late final List<String> reservedKeywords =
      _createNormalizedReservedKeywords();

  static List<DataTypeDefinition<dynamic>> _addOperators(
    List<DataTypeDefinition<dynamic>> dataTypes,
    List<UnaryOperatorDefinition>? unaryOperators,
    List<BinaryOperatorDefinition>? binaryOperators,
  ) {
    var updated = dataTypes;
    if (unaryOperators != null) {
      updated = updated.map((dataType) {
        final matching = unaryOperators.where(
          (operator) =>
              operator.operandType == dataType.datatypeType ||
              operator.operandType == num &&
                  (dataType.datatypeType == int ||
                      dataType.datatypeType == double) ||
              operator.operandType == Object,
        );
        return dataType.copyWith(
          unaryOperators: [
            ...dataType.unaryOperators,
            ...matching.where(
              (operator) => !dataType.unaryOperators.any(
                (existing) =>
                    existing.symbol.toLowerCase() ==
                    operator.symbol.toLowerCase(),
              ),
            ),
          ],
        );
      }).toList();
    }
    if (binaryOperators != null) {
      updated = updated.map((dataType) {
        final matching = binaryOperators.where(
          (operator) =>
              (operator.leftOperandType == dataType.datatypeType ||
                  operator.leftOperandType == num &&
                      (dataType.datatypeType == int ||
                          dataType.datatypeType == double) ||
                  operator.leftOperandType == Object) &&
              (operator.rightOperandType == dataType.datatypeType ||
                  operator.rightOperandType == num &&
                      (dataType.datatypeType == int ||
                          dataType.datatypeType == double) ||
                  operator.rightOperandType == Object),
        );
        return dataType.copyWith(
          binaryOperators: [
            ...dataType.binaryOperators,
            ...matching.where(
              (operator) => !dataType.binaryOperators.any(
                (existing) =>
                    existing.symbol.toLowerCase() ==
                    operator.symbol.toLowerCase(),
              ),
            ),
          ],
        );
      }).toList();
    }
    return updated;
  }

  Grammar({
    required this.codeBlockDelimiter,
    required this.statements,
    required List<DataTypeDefinition<dynamic>> dataTypes,
    required this.constants,
    required this.functionGroups,
    List<UnaryOperatorDefinition>? unaryOperators,
    List<BinaryOperatorDefinition>? binaryOperators,
  }) : dataTypes = _addOperators(dataTypes, unaryOperators, binaryOperators),
       // creating look up maps using lower case keys because they are case unsensitive
       _constantLookUp = {
         for (var constant in constants) constant.name.toLowerCase(): constant,
       },
       _functionLookUp = {
         for (var function in functionGroups.expand((fg) => fg))
           function.name.toLowerCase(): function,
       };

  //TODO can we remove this?
  List<UnaryOperatorDefinition> _createUnaryOperators() {
    final orderedDataTypes = [
      ...dataTypes.where((dataType) => dataType.datatypeType == int),
      ...dataTypes.where((dataType) => dataType.datatypeType == double),
      ...dataTypes.where((dataType) => dataType.datatypeType == bool),
      ...dataTypes.where((dataType) => dataType.datatypeType == String),
      ...dataTypes.where(
        (dataType) =>
            dataType.datatypeType != int &&
            dataType.datatypeType != double &&
            dataType.datatypeType != bool &&
            dataType.datatypeType != String,
      ),
    ];
    return orderedDataTypes
        .expand((dataType) => dataType.unaryOperators)
        .toSet()
        .toList();
  }

  //TODO can we remove this?
  List<BinaryOperatorDefinition> _createBinaryOperators() {
    final orderedDataTypes = [
      ...dataTypes.where((dataType) => dataType.datatypeType == int),
      ...dataTypes.where((dataType) => dataType.datatypeType == bool),
      ...dataTypes.where((dataType) => dataType.datatypeType == String),
      ...dataTypes.where((dataType) => dataType.datatypeType == double),
      ...dataTypes.where(
        (dataType) =>
            dataType.datatypeType != int &&
            dataType.datatypeType != bool &&
            dataType.datatypeType != String &&
            dataType.datatypeType != double,
      ),
    ];
    return orderedDataTypes
        .expand((dataType) => dataType.binaryOperators)
        .toSet()
        .toList();
  }

  Map<String, List<UnaryOperatorDefinition>> _createUnaryOperatorLookUp() {
    final lookUp = <String, List<UnaryOperatorDefinition>>{};
    for (final operator in unaryOperators) {
      lookUp.putIfAbsent(operator.symbol.toLowerCase(), () => []).add(operator);
    }
    return lookUp;
  }

  Map<String, List<BinaryOperatorDefinition>> _createBinaryOperatorLookUp() {
    final lookUp = <String, List<BinaryOperatorDefinition>>{};
    for (final operator in binaryOperators) {
      lookUp.putIfAbsent(operator.symbol.toLowerCase(), () => []).add(operator);
    }
    return lookUp;
  }

  factory Grammar.standard() => Grammar(
    codeBlockDelimiter: const CodeBlockDelimiter.standard(),
    statements: standardStatements,
    dataTypes: standardDataTypes,
    constants: standardConstants,
    functionGroups: standardFunctionGroups,
  );

  Grammar copyWith({
    CodeBlockDelimiter? codeBlockDelimiter,
    List<StatementDefinition>? statements,
    List<DataTypeDefinition<dynamic>>? dataTypes,
    List<ConstantDefinition>? constants,
    List<UnaryOperatorDefinition>? unaryOperators,
    List<BinaryOperatorDefinition>? binaryOperators,
    List<FunctionGroup>? functionGroups,
  }) {
    return Grammar(
      codeBlockDelimiter: codeBlockDelimiter ?? this.codeBlockDelimiter,
      statements: statements ?? this.statements,
      dataTypes: dataTypes ?? this.dataTypes,
      constants: constants ?? this.constants,
      unaryOperators: unaryOperators ?? this.unaryOperators,
      binaryOperators: binaryOperators ?? this.binaryOperators,
      functionGroups: functionGroups ?? this.functionGroups,
    );
  }

  Grammar withAdditionalStatements(List<StatementDefinition> additional) =>
      copyWith(statements: [...statements, ...additional]);

  Grammar withAdditionalDataTypes(
    List<DataTypeDefinition<dynamic>> additional,
  ) => copyWith(dataTypes: [...dataTypes, ...additional]);

  Grammar withAdditionalConstants(List<ConstantDefinition> additional) =>
      copyWith(constants: [...constants, ...additional]);

  Grammar withAdditionalUnaryOperators(
    List<UnaryOperatorDefinition> additional,
  ) => copyWith(unaryOperators: [...unaryOperators, ...additional]);

  Grammar withAdditionalBinaryOperators(
    List<BinaryOperatorDefinition> additional,
  ) => copyWith(binaryOperators: [...binaryOperators, ...additional]);

  Grammar withAdditionalFunctionGroups(List<FunctionGroup> additional) =>
      copyWith(functionGroups: [...functionGroups, ...additional]);

  Grammar withAdditionalMethods(List<MethodDefinition> additional) {
    final updatedDataTypes = dataTypes.map((dataType) {
      final matchingMethods = additional.where((method) {
        if (method.ownerType == dataType.datatypeType) {
          return true;
        }
        if (method.ownerType == num &&
            (dataType.datatypeType == int || dataType.datatypeType == double)) {
          return true;
        }
        if (method.ownerType == dynamic) {
          return true;
        }
        return false;
      });

      final methods = <MethodDefinition>[...dataType.methods];
      for (final method in matchingMethods) {
        if (!methods.any(
          (existing) =>
              existing.ownerType == method.ownerType &&
              existing.name.toLowerCase() == method.name.toLowerCase(),
        )) {
          methods.add(method);
        }
      }
      return dataType.copyWith(methods: methods);
    }).toList();

    return copyWith(dataTypes: updatedDataTypes);
  }

  Grammar withAdditionalProperties(List<PropertyDefinition> additional) {
    final updatedDataTypes = dataTypes.map((dataType) {
      final matchingProperties = additional.where((property) {
        if (property.ownerType == dataType.datatypeType) {
          return true;
        }
        if (property.ownerType == num &&
            (dataType.datatypeType == int || dataType.datatypeType == double)) {
          return true;
        }
        return property.ownerType == dynamic;
      });

      final properties = <PropertyDefinition>[...dataType.properties];
      for (final property in matchingProperties) {
        if (!properties.any(
          (existing) =>
              existing.ownerType == property.ownerType &&
              existing.name.toLowerCase() == property.name.toLowerCase(),
        )) {
          properties.add(property);
        }
      }
      return dataType.copyWith(properties: properties);
    }).toList();

    return copyWith(dataTypes: updatedDataTypes);
  }

  /// * collects reservedKeywords
  /// * makes them all lower case (case unsensitive)
  /// * orders them from long to short (if keywords start with the same letter, try the longer words first)
  List<String> _createNormalizedReservedKeywords() {
    // keywords are converted to lowercase, because they are case unsensitive
    var keywords = {
      ...dataTypes
          .expand((d) => d.reservedKeywords)
          .map((k) => k.toLowerCase()),
      ...statements
          .expand((d) => d.reservedKeywords)
          .map((k) => k.toLowerCase()),
    };

    List<String> keywordsLongToShort = keywords.toList()
      ..sort((a, b) => b.length.compareTo(a.length));

    return keywordsLongToShort;
  }

  /// * collects operator symbols
  /// * makes them all lower case (case unsensitive)
  /// * orders them from long to short (if operators start with the same chars, try the longer symbols first)
  List<String> _createNormalizedOperatorSymbols() {
    var operatorSymbols = <String>{
      ...unaryOperators.map((operator) => operator.symbol.toLowerCase()),
      ...binaryOperators.map((operator) => operator.symbol.toLowerCase()),
    };

    List<String> operatorSymbolsLongToShort = operatorSymbols.toList()
      ..sort((a, b) => b.length.compareTo(a.length));

    return operatorSymbolsLongToShort;
  }

  late final List<String> operatorSymbols = _createNormalizedOperatorSymbols();

  Map<Type, List<MethodDefinition>> _createMethodsPerOwnerType() =>
      <Type, List<MethodDefinition>>{
        for (var dataType in dataTypes) dataType.datatypeType: dataType.methods,
      };

  late final Map<Type, List<MethodDefinition>> methodsPerOwnerType =
      _createMethodsPerOwnerType();

  Map<String, List<MethodDefinition>> _createMethodsPerMethodName() {
    var methodsPerMethodName = <String, List<MethodDefinition>>{};
    for (var dataType in dataTypes) {
      for (var method in dataType.methods) {
        var lowerCaseMethodName = method.name.toLowerCase();
        if (!methodsPerMethodName.containsKey(lowerCaseMethodName)) {
          methodsPerMethodName[lowerCaseMethodName] = <MethodDefinition>[];
        }
        methodsPerMethodName[lowerCaseMethodName]!.add(method);
      }
    }
    return methodsPerMethodName;
  }

  late final Map<String, List<MethodDefinition>> _methodLookUp =
      _createMethodsPerMethodName();

  Map<String, List<PropertyDefinition>> _createPropertyLookUp() {
    final lookUp = <String, List<PropertyDefinition>>{};
    for (final property in dataTypes.expand(
      (dataType) => dataType.properties,
    )) {
      lookUp.putIfAbsent(property.name.toLowerCase(), () => []).add(property);
    }
    return lookUp;
  }

  StatementDefinition? findStatementDefinition(CodeTokenStream tokenStream) {
    for (final statementDef in statements) {
      if (statementDef.matches(tokenStream.clone())) {
        return statementDef;
      }
    }
    return null;
  }

  FunctionDefinition? findFunction(String lowerCaseFunctionName) =>
      _functionLookUp[lowerCaseFunctionName];

  List<MethodDefinition>? findMethod(String lowerCaseMethodName) =>
      _methodLookUp[lowerCaseMethodName];

  List<PropertyDefinition>? findProperty(String lowerCasePropertyName) =>
      _propertyLookUp[lowerCasePropertyName];

  ConstantDefinition? findConstant(String lowerCaseConstantName) =>
      _constantLookUp[lowerCaseConstantName];

  DataTypeDefinition<dynamic>? findDataTypeDefinition(List<CodeToken> tokens) =>
      dataTypes.firstWhereOrNull((d) => d.matches(tokens));

  List<BinaryOperatorDefinition>? findBinaryOperators(
    String lowerCaseOperatorSymbol,
  ) => _binaryOperatorLookUp[lowerCaseOperatorSymbol];

  List<UnaryOperatorDefinition>? findUnaryOperators(
    String lowerCaseOperatorSymbol,
  ) => _unaryOperatorLookUp[lowerCaseOperatorSymbol];
}
