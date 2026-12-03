import 'package:template_engine/template_engine.dart';

final standardDynamicProperties = <PropertyDefinition<dynamic, String>>[
  typeProperty,
];

final typeProperty = PropertyDefinition<dynamic, String>(
  name: 'type',
  getPropertyValue: (context) =>
      context.owner.runtimeType.toString().replaceFirst(RegExp('^_'), ''),
  description: 'Returns the type of the object.',
  examples: [
    ExpressionBlockExample(
      (delimiter) => '${delimiter.start}12.5.type${delimiter.end}',
      shouldRender: 'double',
    ),
    ExpressionBlockExample(
      (delimiter) => '${delimiter.start}12.type${delimiter.end}',
      shouldRender: 'int',
    ),
    ExpressionBlockExample(
      (delimiter) => '${delimiter.start}"Hello".type${delimiter.end}',
      shouldRender: 'String',
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/dynamic/properties/type_test.dart',
    ),
  ],
);
