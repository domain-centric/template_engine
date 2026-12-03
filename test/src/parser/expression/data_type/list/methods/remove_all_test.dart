import 'package:shouldly/shouldly.dart';
import 'package:template_engine/template_engine.dart';
import 'package:test/test.dart';

void main() {
  test('removeAll removes every occurrence of the given values', () async {
    final engine = TemplateEngine();
    final parseResult = await engine.parseText(
      '{{items.removeAll(values)}}{{items}}',
    );
    final renderResult = await engine.render(
      parseResult,
      variables: {
        'items': ['apple', 'berry', 'cherry', 'berry'],
        'values': ['berry', 'cherry', 'missing'],
      },
    );

    Should.satisfyAllConditions([
      () => renderResult.errors.should.beEmpty(),
      () => renderResult.text.should.be('[apple]'),
    ]);
  });
}
