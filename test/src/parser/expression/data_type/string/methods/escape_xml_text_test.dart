import 'package:shouldly/shouldly.dart';
import 'package:template_engine/template_engine.dart';
import 'package:test/test.dart';

void main() {
  test('escapes XML text characters but leaves quotes unchanged', () async {
    var engine = TemplateEngine();
    var parseResult = await engine.parseText(
      r'''{{'Tom & <Jerry> "It\'s fine"'.escapeXmlText()}}''',
    );
    var renderResult = await engine.render(parseResult);
    renderResult.text.should.be('Tom &amp; &lt;Jerry&gt; "It\'s fine"');
  });
}
