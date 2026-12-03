import 'package:template_engine/template_engine.dart';

final standardStringProperties = <PropertyDefinition<String, int>>[
  lengthProperty,
];

final lengthProperty = PropertyDefinition<String, int>(
  name: 'length',
  getPropertyValue: (context) => context.owner.length,
  description: 'Returns the length of a string in number of characters.',
  examples: [
    ExpressionBlockExample(
      (delimiter) => '${delimiter.start}"Hello".length${delimiter.end}',
      shouldRender: '5',
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/string/properties/length_test.dart',
    ),
  ],
);
