import 'package:template_engine/template_engine.dart';

final standardDynamicMethods = <MethodDefinition<dynamic, dynamic>>[
  toStringMethod,
];

final toStringMethod = MethodDefinition<dynamic, String>(
  name: 'toString',
  parameters: [],
  method: (context) => Future.value(context.owner.toString()),
  description: 'Returns the string representation of the object',
  examples: [
    ExpressionBlockExample(
      (delimiter) => '${delimiter.start}12.5.toString()${delimiter.end}',
      shouldRender: '12.5',
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/dynamic/methods/to_string_test.dart',
    ),
  ],
);
