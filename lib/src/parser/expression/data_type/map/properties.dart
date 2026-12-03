import 'package:template_engine/template_engine.dart';

final standardMapProperties = <PropertyDefinition<Map, dynamic>>[
  _lengthProperty,
  _isEmptyProperty,
  _isNotEmptyProperty,
  _keysProperty,
  _valuesProperty,
];

final _lengthProperty = PropertyDefinition<Map, int>(
  name: 'length',
  getPropertyValue: (context) => context.owner.length,
  description: 'Returns the number of key-value pairs in a Map.',
  examples: [
    ExpressionBlockExample(
      (delimiter) => '${delimiter.start}items.length${delimiter.end}',
      variables: {
        'items': {
          'numbers': {4, 5, 7},
          'words': {'apple', 'banana'},
        },
      },
      shouldRender: '2',
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/map/properties/length_test.dart',
    ),
  ],
);

final _isEmptyProperty = PropertyDefinition<Map, bool>(
  name: 'isEmpty',
  getPropertyValue: (context) => context.owner.isEmpty,
  description: 'Returns true if the Map is empty, false otherwise.',
  examples: [
    ExpressionBlockExample(
      (delimiter) => '${delimiter.start}items.isEmpty${delimiter.end}',
      variables: {'items': {}},
      shouldRender: 'true',
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/map/properties/is_empty_test.dart',
    ),
  ],
);

final _isNotEmptyProperty = PropertyDefinition<Map, bool>(
  name: 'isNotEmpty',
  getPropertyValue: (context) => context.owner.isNotEmpty,
  description: 'Returns true if the Map is not empty, false otherwise.',
  examples: [
    ExpressionBlockExample(
      (delimiter) => '${delimiter.start}items.isNotEmpty${delimiter.end}',
      variables: {
        'items': {'key': 'value'},
      },
      shouldRender: 'true',
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/map/properties/is_not_empty_test.dart',
    ),
  ],
);

final _keysProperty = PropertyDefinition<Map, Set>(
  name: 'keys',
  getPropertyValue: (context) => context.owner.keys.toSet(),
  description: 'Returns the keys of a Map as a Set.',
  examples: [
    ExpressionBlockExample(
      (delimiter) => '${delimiter.start}items.keys${delimiter.end}',
      variables: {
        'items': {'1stKey': 1, '2ndKey': 2, '3rdKey': 3},
      },
      shouldRender: '{1stKey, 2ndKey, 3rdKey}',
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/map/properties/keys_test.dart',
    ),
  ],
);

final _valuesProperty = PropertyDefinition<Map, List>(
  name: 'values',
  getPropertyValue: (context) => context.owner.values.toList(),
  description: 'Returns the values of a Map as a List.',
  examples: [
    ExpressionBlockExample(
      (delimiter) => '${delimiter.start}items.values${delimiter.end}',
      variables: {
        'items': {'1stKey': 1, '2ndKey': 2, '3rdKey': 3},
      },
      shouldRender: '[1, 2, 3]',
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/map/properties/values_test.dart',
    ),
  ],
);
