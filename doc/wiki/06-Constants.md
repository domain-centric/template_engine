[//]: # (This file was generated from: doc/template/doc/wiki/06-Constants.md.template using the documentation_builder package)
A [Constant](https://en.wikipedia.org/wiki/Constant_(computer_programming)) is a value that does not change value over time.

The [template_engine](https://pub.dev/packages/template_engine) comes with several mathematical constants.
### e
Base of the natural logarithms.<br>
value: 2.718281828459045 ([double](#double))<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/constant/e_test.dart">e_test.dart</a><br>

### ln10
Natural logarithm of 10.<br>
value: 2.302585092994046 ([double](#double))<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/constant/ln10_test.dart">ln10_test.dart</a><br>

### ln2
Natural logarithm of 2.<br>
value: 0.6931471805599453 ([double](#double))<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/constant/ln2_test.dart">ln2_test.dart</a><br>

### log10e
Base-10 logarithm of e.<br>
value: 0.4342944819032518 ([double](#double))<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/constant/log10e_test.dart">log10e_test.dart</a><br>

### log2e
Base-2 logarithm of e.<br>
value: 1.4426950408889634 ([double](#double))<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/constant/log2e_test.dart">log2e_test.dart</a><br>

### pi
The ratio of a circle's circumference to its diameter<br>
value: 3.141592653589793 ([double](#double))<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/constant/pi_test.dart">pi_test.dart</a><br>

### Custom constants
You can use the constant that are packaged with Template Engine, but you can also add or replace these with your own custom made constants. This is done by creating your own TemplateEngineConfiguration or adding to it using the withAdditionalConstants() method<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/constant/custom_constant_test.dart">custom_constant_test.dart</a>
