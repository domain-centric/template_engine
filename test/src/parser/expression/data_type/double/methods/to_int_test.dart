import 'package:shouldly/shouldly.dart';
import 'package:template_engine/template_engine.dart';
import 'package:test/test.dart';

void main() {
  test("{{4.0.toInt()}} should render: 4", () async {
    var engine = TemplateEngine();
    var parseResult = await engine.parseText("{{4.0.toInt()}}");
    var renderResult = await engine.render(parseResult);
    renderResult.text.should.be('4');
  });
}
