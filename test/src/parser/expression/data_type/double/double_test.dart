import 'package:shouldly/shouldly.dart';
import 'package:template_engine/template_engine.dart';
import 'package:test/test.dart';

void main() {
  test('{{3.141}} should be rendered as a double', () async {
    final engine = TemplateEngine();
    final parseResult = await engine.parseText('{{3.141.type()}}');
    final renderResult = await engine.render(parseResult);
    renderResult.text.should.be('double');
  });

  test('{{-1.2e5}} should be rendered as -120000.0', () async {
    final engine = TemplateEngine();
    final parseResult = await engine.parseText('{{-1.2e5}}');
    final renderResult = await engine.render(parseResult);
    renderResult.text.should.be('-120000.0');
  });

  test('{{1e+3}} should be rendered as 1000.0', () async {
    final engine = TemplateEngine();
    final parseResult = await engine.parseText('{{1e+3}}');
    final renderResult = await engine.render(parseResult);
    renderResult.text.should.be('1000.0');
  });

  test('{{-1.2e-5}} should be rendered as -0.000012', () async {
    final engine = TemplateEngine();
    final parseResult = await engine.parseText('{{-1.2e-5}}');
    final renderResult = await engine.render(parseResult);
    renderResult.text.should.be('-0.000012');
  });
}
