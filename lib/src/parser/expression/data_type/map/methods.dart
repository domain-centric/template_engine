import 'package:template_engine/template_engine.dart';

final standardMapMethods = <MethodDefinition<Map, dynamic>>[
  _getMethod,
  _clearMethod,
  _putMethod,
  _removeMethod,
];

final _getMethod = MethodDefinition<Map, dynamic>(
  name: 'get',
  parameters: [
    Parameter<Object>(
      name: 'key',
      description: 'The key of the item in the Map that we want to get',
      presence: PresenceMandatory(),
    ),
  ],
  method: (context) {
    var map = context.owner;
    var key = context.argumentValues['key'];

    if (!map.containsKey(key)) {
      context.addWarning(
        'Key not found: `$key`',
        context.argumentLocations['key']!,
      );
      return Future.value(null);
    }
    return Future.value(map[key]);
  },
  description:
      'Gets the value of an item in the Map using a given key. '
      'If the key does not exist, null is returned.',
  examples: [
    ExpressionBlockExample(
      (delimiter) => '${delimiter.start}properties.get("age")${delimiter.end}',
      variables: {
        'properties': {'name': 'James', 'age': 30, 'city': 'New York'},
      },
      shouldRender: "30",
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/map/methods/get_test.dart',
    ),
  ],
);

final _clearMethod = MethodDefinition<Map, void>(
  name: 'clear',
  parameters: [],
  method: (context) {
    context.owner.clear();
    return Future.value();
  },
  description: 'Returns the Map, where all keys and values are removed',
  examples: [
    ExpressionBlockExample(
      (delimiter) =>
          '${delimiter.start}items.clear()${delimiter.end}'
          '${delimiter.start}items${delimiter.end}',
      variables: {
        'items': {'1stKey': 1, '2ndKey': 2, '3rdKey': 3},
      },
      shouldRender: "{}",
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/map/methods/clear_test.dart',
    ),
  ],
);

final _putMethod = MethodDefinition<Map, void>(
  name: 'put',
  parameters: [
    Parameter<Object>(
      name: 'key',
      description: 'The key to add',
      presence: PresenceMandatory(),
    ),
    Parameter<dynamic>(
      name: 'value',
      description: 'The value to add',
      presence: PresenceMandatory(),
    ),
  ],
  method: (context) {
    var map = context.owner;
    var key = context.argumentValues['key'];
    var value = context.argumentValues['value'];
    map[key] = value;
    return Future.value();
  },
  description: 'Returns the map with the added key and value pair',
  examples: [
    ExpressionBlockExample(
      (delimiter) =>
          '${delimiter.start}items.put("3rdKey", 3)${delimiter.end}'
          '${delimiter.start}items${delimiter.end}',
      variables: {
        'items': {'1stKey': 1, '2ndKey': 2},
      },
      shouldRender: "{1stKey: 1, 2ndKey: 2, 3rdKey: 3}",
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/map/methods/put_test.dart',
    ),
  ],
);

final _removeMethod = MethodDefinition<Map, void>(
  name: 'remove',
  parameters: [
    Parameter<Object>(
      name: 'key',
      description: 'The key to remove',
      presence: PresenceMandatory(),
    ),
  ],
  method: (context) {
    var map = context.owner;
    var key = context.argumentValues['key'];
    map.remove(key);
    return Future.value();
  },
  description: 'Returns the map with the removed key and value pair',
  examples: [
    ExpressionBlockExample(
      (delimiter) =>
          '${delimiter.start}items.remove("1stKey")${delimiter.end}'
          '${delimiter.start}items${delimiter.end}',
      variables: {
        'items': {'1stKey': 1, '2ndKey': 2},
      },
      shouldRender: "{2ndKey: 2}",
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/map/methods/remove_test.dart',
    ),
  ],
);
