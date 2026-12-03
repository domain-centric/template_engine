import 'package:shouldly/shouldly.dart';
import 'package:template_engine/template_engine.dart';
import 'package:test/test.dart';

void main() {
  test('escapes XML attribute characters including both quote types', () async {
    var engine = TemplateEngine();
    var parseResult = await engine.parseText(
      r'''{{"Tom & <Jerry> \"It's fine\"".escapeXmlAttribute()}}''',
    );
    var renderResult = await engine.render(parseResult);
    renderResult.text.should.be(
      'Tom &amp; &lt;Jerry&gt; &quot;It&apos;s fine&quot;',
    );
  });
}
