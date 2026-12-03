import 'package:template_engine/template_engine.dart';

final standardSetMethods = <MethodDefinition<Set, dynamic>>[
  _toListMethod,
  _containsMethod,
  _addMethod,
  _addAllMethod,
  _removeMethod,
  _removeAllMethod,
  _clearMethod,
  _joinMethod,
];

final _toListMethod = MethodDefinition<Set, List<dynamic>>(
  name: 'toList',
  parameters: [],
  method: (context) => Future.value(context.owner.toList()),

  description: 'Returns the elements of the Set as a List',
  examples: [
    ExpressionBlockExample(
      (delimiter) => '${delimiter.start}items.toList()${delimiter.end}',
      variables: {
        'items': {1, 2, 3},
      },
      shouldRender: "[1, 2, 3]",
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/set/methods/to_list_test.dart',
    ),
  ],
);

final _addMethod = MethodDefinition<Set, void>(
  name: 'add',
  parameters: [
    Parameter(
      name: 'value',
      description: 'The value to add to the Set',
      presence: PresenceMandatory(),
    ),
  ],
  method: (context) {
    var value = context.argumentValues['value'];
    var set = context.owner;
    set.add(value);
    return Future.value();
  },
  description: 'Returns the set with the added value',
  examples: [
    ExpressionBlockExample(
      (delimiter) =>
          '${delimiter.start}items.add(7)${delimiter.end}'
          '${delimiter.start}items${delimiter.end}',
      variables: {
        'items': {1, 2, 3},
      },
      shouldRender: "{1, 2, 3, 7}",
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/set/methods/add_test.dart',
    ),
  ],
);

final _addAllMethod = MethodDefinition<Set, void>(
  name: 'addAll',
  parameters: [
    Parameter<Iterable>(
      name: 'values',
      description: 'The values to add to the Set',
      presence: PresenceMandatory(),
    ),
  ],
  method: (context) {
    final set = context.owner;
    final values = context.argumentValues['values'] as Iterable;
    set.addAll(values);
    return Future.value();
  },
  description: 'Adds all given values to the Set',
  examples: [
    ExpressionBlockExample(
      (delimiter) =>
          '${delimiter.start}items.addAll(values)${delimiter.end}'
          '${delimiter.start}items${delimiter.end}',
      variables: {
        'items': {1, 2},
        'values': [2, 3, 4],
      },
      shouldRender: '{1, 2, 3, 4}',
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/set/methods/add_all_test.dart',
    ),
  ],
);

final _removeMethod = MethodDefinition<Set, void>(
  name: 'remove',
  parameters: [
    Parameter(
      name: 'value',
      description: 'The value to remove from the Set',
      presence: PresenceMandatory(),
    ),
  ],
  method: (context) {
    var set = context.owner;
    var valueToRemove = context.argumentValues['value'];
    if (set.contains(valueToRemove)) {
      set.remove(valueToRemove);
      return Future.value();
    } else {
      context.addWarning(
        'Item `$valueToRemove` is not part of the Set '
        "and can therefore not be removed",
        context.argumentLocations['value']!,
      );
    }
    return Future.value();
  },
  description: 'Returns the set, where the value was removed',
  examples: [
    ExpressionBlockExample(
      (delimiter) =>
          '${delimiter.start}items.remove(2)${delimiter.end}'
          '${delimiter.start}items${delimiter.end}',
      variables: {
        'items': {1, 2, 3},
      },
      shouldRender: "{1, 3}",
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/set/methods/remove_test.dart',
    ),
  ],
);

final _removeAllMethod = MethodDefinition<Set, void>(
  name: 'removeAll',
  parameters: [
    Parameter<Iterable>(
      name: 'values',
      description: 'The values to remove from the Set',
      presence: PresenceMandatory(),
    ),
  ],
  method: (context) {
    final set = context.owner;
    final values = context.argumentValues['values'] as Iterable;
    set.removeAll(values);
    return Future.value();
  },
  description: 'Removes all given values from the Set',
  examples: [
    ExpressionBlockExample(
      (delimiter) =>
          '${delimiter.start}items.removeAll(values)${delimiter.end}'
          '${delimiter.start}items${delimiter.end}',
      variables: {
        'items': {1, 2, 3, 4},
        'values': [2, 3],
      },
      shouldRender: '{1, 4}',
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/set/methods/remove_all_test.dart',
    ),
  ],
);

final _clearMethod = MethodDefinition<Set, void>(
  name: 'clear',
  parameters: [],
  method: (context) {
    var set = context.owner;
    set.clear();
    return Future.value();
  },
  description: 'Returns the set, where all items are removed',
  examples: [
    ExpressionBlockExample(
      (delimiter) =>
          '${delimiter.start}items.clear()${delimiter.end}'
          '${delimiter.start}items${delimiter.end}',
      variables: {
        'items': {1, 2, 3},
      },
      shouldRender: "{}",
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/set/methods/clear_test.dart',
    ),
  ],
);

final _containsMethod = MethodDefinition<Set, bool>(
  name: 'contains',
  parameters: [
    Parameter(
      name: 'value',
      description: 'The value to remove from the Set',
      presence: PresenceMandatory(),
    ),
  ],
  method: (context) {
    var value = context.argumentValues['value'];
    var set = context.owner;
    var contains = set.contains(value);
    return Future.value(contains);
  },
  description: 'Returns if a Set contains a given value',
  examples: [
    ExpressionBlockExample(
      (delimiter) => '${delimiter.start}items.contains(2)${delimiter.end}',
      variables: {
        'items': {1, 2, 3},
      },
      shouldRender: "true",
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/set/methods/contains_test.dart',
    ),
  ],
);

final _joinMethod = MethodDefinition<Set, String>(
  name: 'join',
  parameters: [
    Parameter<String>(
      name: 'separator',
      description: 'The separator to insert between the Set items',
      presence: PresenceOptionalWithDefaultValue(''),
    ),
  ],
  method: (context) {
    final separator = context.argumentValues['separator'] as String;
    return Future.value(context.owner.join(separator));
  },
  description: 'Returns the Set items as a String, separated by the separator',
  examples: [
    ExpressionBlockExample(
      (delimiter) => '${delimiter.start}items.join()${delimiter.end}',
      variables: {
        'items': {'apple', 'berry', 'cherry'},
      },
      shouldRender: 'appleberrycherry',
    ),
    ExpressionBlockExample(
      (delimiter) => '${delimiter.start}items.join(", ")${delimiter.end}',
      variables: {
        'items': {'apple', 'berry', 'cherry'},
      },
      shouldRender: 'apple, berry, cherry',
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/set/methods/join_test.dart',
    ),
  ],
);
