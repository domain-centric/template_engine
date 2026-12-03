import 'package:shouldly/shouldly.dart';
import 'package:template_engine/template_engine.dart';
import 'package:test/test.dart';

void main() {
  final grammar = Grammar.standard().withAdditionalProperties([
    PropertyDefinition<int, bool>(
      name: 'isEven',
      description: 'Returns whether the number is even.',
      getPropertyValue: (context) => context.owner % 2 == 0,
      examples: [
        ExpressionBlockExample(
          (delimiter) => '${delimiter.start}4.isEven${delimiter.end}',
          shouldRender: 'true',
        ),
      ],
    ),
  ]);
  final engine = TemplateEngine(grammar);

  test(
    'custom datatype properties are accessible without parentheses',
    () async {
      final parseResult = await engine.parseText('{{4.isEven}}');
      final renderResult = await engine.render(parseResult);

      renderResult.text.should.be('true');
      renderResult.errors.should.beEmpty();
    },
  );

  test('map key property access still works', () async {
    final parseResult = await engine.parseText('{{person.name}}');
    final renderResult = await engine.render(
      parseResult,
      variables: {
        'person': {'name': 'Ada'},
      },
    );

    renderResult.text.should.be('Ada');
    renderResult.errors.should.beEmpty();
  });
}
