import 'package:template_engine/template_engine.dart';

final standardListProperties = <PropertyDefinition<List, dynamic>>[
  _lengthProperty,
  _firstProperty,
  _lastProperty,
  _isEmptyProperty,
  _isNotEmptyProperty,
];

final _lengthProperty = PropertyDefinition<List, int>(
  name: 'length',
  getPropertyValue: (context) => context.owner.length,
  description: 'Returns the number of items (length) of a List.',
  examples: [
    ExpressionBlockExample(
      (delimiter) => '${delimiter.start}numbers.length${delimiter.end}',
      variables: {
        'numbers': [4, 5, 7],
      },
      shouldRender: '3',
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/list/properties/length_test.dart',
    ),
  ],
);

final _firstProperty = PropertyDefinition<List, dynamic>(
  name: 'first',
  getPropertyValue: (context) {
    if (context.owner.isEmpty) {
      throw RenderError(
        'Cannot access first on an empty list',
        context.propertyLocation,
      );
    }
    return context.owner.first;
  },
  description: 'Returns the first item of a List.',
  examples: [
    ExpressionBlockExample(
      (delimiter) => '${delimiter.start}numbers.first${delimiter.end}',
      variables: {
        'numbers': [4, 5, 7],
      },
      shouldRender: '4',
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/list/properties/first_test.dart',
    ),
  ],
);

final _lastProperty = PropertyDefinition<List, dynamic>(
  name: 'last',
  getPropertyValue: (context) {
    if (context.owner.isEmpty) {
      throw RenderError(
        'Cannot access last on an empty list',
        context.propertyLocation,
      );
    }
    return context.owner.last;
  },
  description: 'Returns the last item of a List.',
  examples: [
    ExpressionBlockExample(
      (delimiter) => '${delimiter.start}numbers.last${delimiter.end}',
      variables: {
        'numbers': [4, 5, 7],
      },
      shouldRender: '7',
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/list/properties/last_test.dart',
    ),
  ],
);

final _isEmptyProperty = PropertyDefinition<List, bool>(
  name: 'isEmpty',
  getPropertyValue: (context) => context.owner.isEmpty,
  description: 'Returns true if the List is empty, false otherwise.',
  examples: [
    ExpressionBlockExample(
      (delimiter) => '${delimiter.start}items.isEmpty${delimiter.end}',
      variables: {'items': []},
      shouldRender: 'true',
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/list/properties/is_empty_test.dart',
    ),
  ],
);

final _isNotEmptyProperty = PropertyDefinition<List, bool>(
  name: 'isNotEmpty',
  getPropertyValue: (context) => context.owner.isNotEmpty,
  description: 'Returns true if the List is not empty, false otherwise.',
  examples: [
    ExpressionBlockExample(
      (delimiter) => '${delimiter.start}items.isNotEmpty${delimiter.end}',
      variables: {
        'items': [1, 2, 3],
      },
      shouldRender: 'true',
    ),
    TestFileExample.fromProjectFilePath(
      'test/src/parser/expression/data_type/list/properties/is_not_empty_test.dart',
    ),
  ],
);
