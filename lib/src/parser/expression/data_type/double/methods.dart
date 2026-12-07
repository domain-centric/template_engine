import 'package:template_engine/template_engine.dart';

final standardDoubleMethods = <MethodDefinition<double, dynamic>>[
  _toIntMethod,
  _roundMethod,
  _truncateMethod,
  _floorMethod,
  _ceilMethod,
];

final _toIntMethod = MethodDefinition<double, int>(
  name: 'toInt',
  parameters: [],
  methodCall: (context) => context.owner.toInt(),
  description: 'Returns this integer unchanged.',
  examples: [
    ExpressionBlockExample(
      (delimiter) => '${delimiter.start}4.1.toInt()${delimiter.end}',
      shouldRender: "4",
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/double/methods/to_int_test.dart',
    ),
  ],
);

final _roundMethod = MethodDefinition<double, int>(
  name: 'round',
  parameters: [],
  methodCall: (context) => context.owner.round(),

  description: "Returns the integer closest to this number.",
  examples: [
    ExpressionBlockExample(
      (delimiter) => '${delimiter.start}3.5.round()${delimiter.end}',
      shouldRender: "4",
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/double/methods/round_test.dart',
    ),
  ],
);

final _truncateMethod = MethodDefinition<double, int>(
  name: 'truncate',
  parameters: [],
  methodCall: (context) => context.owner.truncate(),

  description:
      "Returns the integer obtained by discarding "
      "any fractional part of this number.",
  examples: [
    ExpressionBlockExample(
      (delimiter) => '${delimiter.start}2.00001.truncate()${delimiter.end}',
      shouldRender: "2",
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/double/methods/truncate_test.dart',
    ),
  ],
);

final _floorMethod = MethodDefinition<double, int>(
  name: 'floor',
  parameters: [],
  methodCall: (context) => context.owner.floor(),

  description: "Returns the greatest integer no greater than this number.",
  examples: [
    ExpressionBlockExample(
      (delimiter) => '${delimiter.start}1.99999.floor()${delimiter.end}',
      shouldRender: "1",
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/double/methods/floor_test.dart',
    ),
  ],
);

final _ceilMethod = MethodDefinition<double, int>(
  name: 'ceil',
  parameters: [],
  methodCall: (context) => context.owner.ceil(),

  description:
      "Returns the least integer that is not smaller than this number.",
  examples: [
    ExpressionBlockExample(
      (delimiter) => '${delimiter.start}1.99999.ceil()${delimiter.end}',
      shouldRender: "2",
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/double/methods/ceil_test.dart',
    ),
  ],
);
