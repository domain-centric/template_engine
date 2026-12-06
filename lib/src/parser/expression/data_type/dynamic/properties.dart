import 'package:template_engine/template_engine.dart';

final standardDynamicProperties = <PropertyDefinition<dynamic, String>>[
  typeProperty,
];

final typeProperty = PropertyDefinition<dynamic, String>(
  name: 'type',
  getPropertyValue: (context) =>
      context.owner.runtimeType.toString().replaceFirst(RegExp('^_'), ''),
  description: "Returns '<<OWNER>>'", // << OWNER>> will be replaced with the actual owner type at runtime.
  examples: [
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/dynamic/properties/type_test.dart',
    ),
  ],
);
