import 'package:shouldly/shouldly.dart';
import 'package:template_engine/template_engine.dart';
import 'package:test/test.dart';

void main() {
  test('{{0}} should be rendered as an integer', () async {
    final engine = TemplateEngine();
    final parseResult = await engine.parseText('{{0.type()}}');
    final renderResult = await engine.render(parseResult);
    renderResult.text.should.be('int');
  });

  test('{{-42}} should be rendered as -42', () async {
    final engine = TemplateEngine();
    final parseResult = await engine.parseText('{{-42}}');
    final renderResult = await engine.render(parseResult);
    renderResult.text.should.be('-42');
  });

  test('{{0xFF}} should be rendered as 255', () async {
    final engine = TemplateEngine();
    final parseResult = await engine.parseText('{{0xFF}}');
    final renderResult = await engine.render(parseResult);
    renderResult.text.should.be('255');
  });

  test('{{-0xFF}} should be rendered as -255', () async {
    final engine = TemplateEngine();
    final parseResult = await engine.parseText('{{-0xFF}}');
    final renderResult = await engine.render(parseResult);
    renderResult.text.should.be('-255');
  });
}
