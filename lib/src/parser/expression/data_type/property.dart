import 'dart:async';

import 'package:collection/collection.dart';
import 'package:template_engine/template_engine.dart';

class PropertyAccessExpression implements Expression {
  final TemplateLocation location;
  final Expression owner;
  final String propertyName;
  final List<PropertyDefinition> propertyDefinitions;

  PropertyAccessExpression({
    required this.location,
    required this.owner,
    required this.propertyName,
    required this.propertyDefinitions,
  }) {
    if (propertyDefinitions.isEmpty) {
      throw ParseError('Property definitions may not be empty', location);
    }
  }

  @override
  Future<dynamic> evaluate(RenderContext context) async {
    final ownerValue = await owner.evaluate(context);
    final propertyDefinition = findPropertyDefinition(ownerValue);
    if (propertyDefinition != null) {
      return await propertyDefinition.getProperty(
        context,
        location,
        ownerValue,
      );
    }
    if (ownerValue is Map<String, dynamic>) {
      if (!ownerValue.containsKey(propertyName)) {
        throw PropertyException(
          'Property `$propertyName` does not exist in $owner',
          location,
        );
      }
      return ownerValue[propertyName];
    }
    final expectedOwnerTypes = propertyDefinitions
        .map((definition) => definition.ownerType.toString())
        .toSet()
        .join(', or ');
    throw PropertyException(
      'Property $propertyName can only be accessed on: $expectedOwnerTypes',
      location,
    );
  }

  PropertyDefinition? findPropertyDefinition(dynamic propertyOwner) =>
      propertyDefinitions.firstWhereOrNull(
        (definition) => definition.isOwnerType(propertyOwner),
      );

  @override
  String toString() => 'PropertyAccessExpression{$propertyName}';
}

/// A property exposes a value derived from the object that owns it.
class PropertyDefinition<OWNER_TYPE, VALUE_TYPE>
    implements DocumentationProvider, ExampleProvider {
  final Type ownerType = OWNER_TYPE;
  final Type valueType = VALUE_TYPE;
  final String name;
  final String description;
  @override
  late final MarkdownDocumentation documentation = PropertyDocumentation(this);
  @override
  final List<Example> examples;

  final FutureOr<VALUE_TYPE> Function(PropertyAccessContext<OWNER_TYPE> context)
  getPropertyValue;

  PropertyDefinition({
    required this.name,
    required this.getPropertyValue,
    required this.description,
    required this.examples,
  }) {
    validateIdentifier(nameType: 'property name', nameToValidate: name);
  }

  Future<VALUE_TYPE> getProperty(
    RenderContext renderContext,
    TemplateLocation propertyLocation,
    dynamic owner,
  ) async {
    final context = PropertyAccessContext<OWNER_TYPE>(
      renderContext,
      propertyLocation,
      owner as OWNER_TYPE,
    );
    return await getPropertyValue(context);
  }

  bool isOwnerType(dynamic propertyOwner) => propertyOwner is OWNER_TYPE;
}

class PropertyAccessContext<OWNER_TYPE> {
  final RenderContext _renderContext;
  final TemplateLocation propertyLocation;
  final OWNER_TYPE owner;

  PropertyAccessContext(this._renderContext, this.propertyLocation, this.owner);

  void addWarning(String message, TemplateLocation location) {
    _renderContext.errors.add(RenderError(message, location));
  }
}

class PropertyDocumentation implements MarkdownDocumentation {
  final PropertyDefinition propertyDefinition;

  PropertyDocumentation(this.propertyDefinition);

  @override
  String createMarkdownDocumentation(Grammar grammar, int titleLevel) {
    final writer = HtmlTableWriter();
    writer.setTitle(titleLevel, '${propertyDefinition.name} Property');
    writer.addRow(['description:', propertyDefinition.description], [1, 4]);
    writer.addRow(
      ['value type:', typeDescription(propertyDefinition.valueType)],
      [1, 4],
    );
    for (final example in propertyDefinition.examples) {
      writer.addRow(
        [
          '${example.typeString}:',
          example.toMarkdown(grammar.codeBlockDelimiter),
        ],
        [1, 4],
      );
    }
    return writer.toHtml();
  }
}

String propertyDocumentation(Grammar grammar, int titleLevel) => [
  'A property exposes a value belonging to a DataType. Unlike a method, '
      'a property is accessed without parentheses.',
  '',
  'For example: '
      '${grammar.codeBlockDelimiter.start}person.name${grammar.codeBlockDelimiter.end}',
  '',
  markdownTitle(titleLevel, 'Custom Properties'),
  'Custom properties can be added to a grammar with '
      '`withAdditionalProperties()`.',
  'See ${customPropertyExample.toMarkdownLink()}',
].join('\n');

final customPropertyExample = TestFileExample.fromProjectFilePath(
  'test/src/parser/expression/data_type/custom_property_test.dart',
);
