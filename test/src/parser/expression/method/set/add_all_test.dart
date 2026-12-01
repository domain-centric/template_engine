import 'package:shouldly/shouldly.dart';
import 'package:template_engine/template_engine.dart';
import 'package:test/test.dart';

void main() {
  test('addAll adds all values without adding duplicates', () async {
    final engine = TemplateEngine();
    final parseResult = await engine.parseText(
      '{{items.addAll(values)}}{{items}}',
    );
    final renderResult = await engine.render(
      parseResult,
      variables: {
        'items': {1, 2},
        'values': [2, 3, 4],
      },
    );

    Should.satisfyAllConditions([
      () => renderResult.errors.should.beEmpty(),
      () => renderResult.text.should.be('{1, 2, 3, 4}'),
    ]);
  });
}
