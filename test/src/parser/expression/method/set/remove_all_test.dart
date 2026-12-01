import 'package:shouldly/shouldly.dart';
import 'package:template_engine/template_engine.dart';
import 'package:test/test.dart';

void main() {
  test('removeAll removes every given value', () async {
    final engine = TemplateEngine();
    final parseResult = await engine.parseText(
      '{{items.removeAll(values)}}{{items}}',
    );
    final renderResult = await engine.render(
      parseResult,
      variables: {
        'items': {1, 2, 3, 4},
        'values': [2, 3, 5],
      },
    );

    Should.satisfyAllConditions([
      () => renderResult.errors.should.beEmpty(),
      () => renderResult.text.should.be('{1, 4}'),
    ]);
  });
}
