import 'package:template_engine/template_engine.dart';

final standardSetProperties = <PropertyDefinition<Set, dynamic>>[
  _lengthProperty,
  _firstProperty,
  _lastProperty,
  _isEmptyProperty,
  _isNotEmptyProperty,
];

final _lengthProperty = PropertyDefinition<Set, int>(
  name: 'length',
  getPropertyValue: (context) => context.owner.length,
  description: 'Returns the number of items (length) of a Set.',
  examples: [
    ExpressionBlockExample(
      (delimiter) => '${delimiter.start}numbers.length${delimiter.end}',
      variables: {
        'numbers': {4, 5, 7},
      },
      shouldRender: '3',
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/set/properties/length_test.dart',
    ),
  ],
);

final _firstProperty = PropertyDefinition<Set, dynamic>(
  name: 'first',
  getPropertyValue: (context) {
    if (context.owner.isEmpty) {
      throw RenderError(
        'Cannot access first on an empty set',
        context.propertyLocation,
      );
    }
    return context.owner.first;
  },
  description: 'Returns the first item of a Set.',
  examples: [
    ExpressionBlockExample(
      (delimiter) => '${delimiter.start}numbers.first${delimiter.end}',
      variables: {
        'numbers': {4, 5, 7},
      },
      shouldRender: '4',
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/set/properties/first_test.dart',
    ),
  ],
);

final _lastProperty = PropertyDefinition<Set, dynamic>(
  name: 'last',
  getPropertyValue: (context) {
    if (context.owner.isEmpty) {
      throw RenderError(
        'Cannot access last on an empty set',
        context.propertyLocation,
      );
    }
    return context.owner.last;
  },
  description: 'Returns the last item of a Set.',
  examples: [
    ExpressionBlockExample(
      (delimiter) => '${delimiter.start}numbers.last${delimiter.end}',
      variables: {
        'numbers': {4, 5, 7},
      },
      shouldRender: '7',
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/set/properties/last_test.dart',
    ),
  ],
);

final _isEmptyProperty = PropertyDefinition<Set, bool>(
  name: 'isEmpty',
  getPropertyValue: (context) => context.owner.isEmpty,
  description: 'Returns true if the Set is empty, false otherwise.',
  examples: [
    ExpressionBlockExample(
      (delimiter) => '${delimiter.start}items.isEmpty${delimiter.end}',
      variables: {'items': <Object>{}},
      shouldRender: 'true',
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/set/properties/is_empty_test.dart',
    ),
  ],
);

final _isNotEmptyProperty = PropertyDefinition<Set, bool>(
  name: 'isNotEmpty',
  getPropertyValue: (context) => context.owner.isNotEmpty,
  description: 'Returns true if the Set is not empty, false otherwise.',
  examples: [
    ExpressionBlockExample(
      (delimiter) => '${delimiter.start}items.isNotEmpty${delimiter.end}',
      variables: {
        'items': {1, 2, 3},
      },
      shouldRender: 'true',
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/set/properties/is_not_empty_test.dart',
    ),
  ],
);
