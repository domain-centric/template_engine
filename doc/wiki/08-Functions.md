[//]: # (This file was generated from: doc/template/doc/wiki/08-Functions.md.template using the documentation_builder package)
A [function](https://en.wikipedia.org/wiki/Function_(computer_programming)) is a piece of dart code that performs a specific task.
So a function can basically do anything that dart code can do.

A function can be used anywhere in an expression. Wherever that particular task should be performed.

An example of a function call: cos(pi)
Should result in: -1

## Parameters and Arguments
**Parameter & argument names:**
* are [case unsensitive sensitive](https://en.wikipedia.org/wiki/Case_sensitivity)
* must start with a letter, optionally followed by letters and or digits.
* preferred convention: prefer to use [lowerCamelCase](https://en.wikipedia.org/wiki/Camel_case)
* must be unique and does not match reserved key words (e.g. statements and constants)

**Parameters vs Arguments**
* Parameters are the names used in the function definition.
* Arguments are the actual values passed when calling the function.

**Parameters:**
* A function can have zero or more parameters
* Parameters are defined as either mandatory or optional
* Optional parameters can have a default value

**Arguments:**
* Multiple arguments are separated with a comma, e.g.: 
single argument: `cos(pi)` multiple arguments: `volume(10,20,30)`
* There are different types of arguments
  * Positional Arguments: These are passed in the order the function defines them. e.g.: 
`volume(10, 20, 30)`
  * Named Arguments: You can specify which parameter you're assigning a value to, regardless of order. e.g.: 
`volume(l=30, h=10, w=20)`
* Arguments can set a parameter value only once
* You can mix positional arguments and named arguments, but positional arguments must come first
* Named arguments remove ambiguity: If you want to skip an optional argument or specify one out of order, you must name it explicitly

**Argument values:**
* must match the expected parameter type. e.g. `area(length='hello', width='world')` will result in a error
* may be a expression such as a variable, constant, operation, function, or combination. e.g. `cos(2*pi)`


## Math Functions
### exp
**exp(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [num](#num) value) ➔ [num](#num)**<br>Returns the natural exponent e, to the power of the value<br>null<br>Example: {{exp(7)}} should render: '1096.6331584284585'<br>Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/function/math/exp_test.dart">exp_test.dart</a><br><br>
### log
**log(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [num](#num) value) ➔ [num](#num)**<br>Returns the natural logarithm of the value<br>null<br>Example: {{log(7)}} should render: '1.9459101490553132'<br>Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/function/math/log_test.dart">log_test.dart</a><br><br>
### sin
**sin(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [num](#num) radians) ➔ [num](#num)**<br>Returns the sine of the radians<br>null<br>Example: {{sin(7)}} should render: '0.6569865987187891'<br>Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/function/math/sin_test.dart">sin_test.dart</a><br><br>
### asin
**asin(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [num](#num) value) ➔ [num](#num)**<br>Returns the values arc sine in radians<br>null<br>Example: {{asin(0.5)}} should render: '0.5235987755982989'<br>Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/function/math/asin_test.dart">asin_test.dart</a><br><br>
### cos
**cos(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [num](#num) radians) ➔ [num](#num)**<br>Returns the cosine of the radians<br>null<br>Example: {{cos(7)}} should render: '0.7539022543433046'<br>Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/function/math/cos_test.dart">cos_test.dart</a><br><br>
### acos
**acos(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [num](#num) value) ➔ [num](#num)**<br>Returns the values arc cosine in radians<br>null<br>Example: {{acos(0.5)}} should render: '1.0471975511965979'<br>Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/function/math/acos_test.dart">acos_test.dart</a><br><br>
### tan
**tan(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [num](#num) radians) ➔ [num](#num)**<br>Returns the the tangent of the radians<br>null<br>Example: {{tan(7)}} should render: '0.8714479827243188'<br>Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/function/math/tan_test.dart">tan_test.dart</a><br><br>
### atan
**atan(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [num](#num) value) ➔ [num](#num)**<br>Returns the values arc tangent in radians<br>null<br>Example: {{atan(0.5)}} should render: '0.4636476090008061'<br>Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/function/math/atan_test.dart">atan_test.dart</a><br><br>
### sqrt
**sqrt(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [num](#num) value) ➔ [num](#num)**<br>Returns the positive square root of the value.<br>null<br>Example: {{sqrt(9)}} should render: '3.0'<br>Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/function/math/sqrt_test.dart">sqrt_test.dart</a><br><br>
### round
**round(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [num](#num) value) ➔ [num](#num)**<br>Returns the a rounded number.<br>null<br>Example: {{round(4.445)}} should render: '4'<br>Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/function/math/round_test.dart">round_test.dart</a><br><br>
## Template Functions
### templateSource
**templateSource() ➔ dynamic**<br>Gives the relative path of the current template<br>Example: {{templateSource()}} <br>Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/function/template/template_test.dart">template_test.dart</a><br><br>
## Documentation functions
### codeBlockDocumentation
**codeBlockDocumentation(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional default: 1 [int](#int) titleLevel) ➔ [String](#string)**<br>Generates markdown documentation of all code blocks that can be used within a TemplateEngine<br>Parameter titleLevel: The level of the title<br><br>
### dataTypeDocumentation
**dataTypeDocumentation(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional default: 1 [int](#int) titleLevel) ➔ [String](#string)**<br>Generates markdown documentation of all the data types that can be used within a template<br>Parameter titleLevel: The level of the title<br><br>
### constantDocumentation
**constantDocumentation(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional default: 1 [int](#int) titleLevel) ➔ [String](#string)**<br>Generates markdown documentation of all the constants that can be used within a template<br>Parameter titleLevel: The level of the title<br><br>
### variableDocumentation
**variableDocumentation(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional default: 1 [int](#int) titleLevel) ➔ [String](#string)**<br>Generates markdown documentation of variables that can be used within a template<br>Parameter titleLevel: The level of the title<br><br>
### functionDocumentation
**functionDocumentation(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional default: 1 [int](#int) titleLevel) ➔ [String](#string)**<br>Generates markdown documentation of all the functions that can be used within a template<br>Parameter titleLevel: The level of the title<br><br>
### exampleDocumentation
**exampleDocumentation(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional default: 1 [int](#int) titleLevel) ➔ [String](#string)**<br>Generates markdown documentation of all the examples. This could be used to generate example.md file.<br>Parameter titleLevel: The level of the title<br><br>
## Import Functions
### importTemplate
**importTemplate(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [String](#string) source) ➔ dynamic**<br>Imports, parses and renders a template file as a string<br>Parameter source: The project path of the template file<br>Example: {{importTemplate('test/src/parser/expression/function/import/to_import.md.template')}} <br>Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/function/import/import_template_test.dart">import_template_test.dart</a><br><br>
### importPure
**importPure(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [String](#string) source) ➔ dynamic**<br>Imports a file as is (without parsing and rendering)<br>Parameter source: The project path of the file. This path can be a absolute or relative file path or URI.<br>Example: {{importPure('test/src/template_engine_template_example_test.dart')}} <br>Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/function/import/import_pure_test.dart">import_pure_test.dart</a><br><br>
### importJson
**importJson(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [String](#string) source) ➔ dynamic**<br>Imports a JSON file and decode it to a Map<String, dynamic> (e.g. to be assigned to a variable)<br>Parameter source: The project path of the JSON file. This path can be a absolute or relative file path or URI.<br>Example: {{json=importJson('test/src/parser/expression/function/import/person.json')}}{{json.person.child.name}} <br>Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/function/import/import_json_test.dart">import_json_test.dart</a><br><br>
### importXml
**importXml(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [String](#string) source) ➔ dynamic**<br>Imports a XML file and decode it to a Map<String, dynamic> (e.g. to be assigned to a variable)<br>Parameter source: The project path of the XML file. This path can be a absolute or relative file path or URI.<br>Example: {{xml=importXml('test/src/parser/expression/function/import/person.xml')}}{{xml.person.child.name}} <br>Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/function/import/import_xml_test.dart">import_xml_test.dart</a><br><br>
### importYaml
**importYaml(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [String](#string) source) ➔ dynamic**<br>Imports a YAML file and decode it to a Map<String, dynamic> (e.g. to be assigned to a variable)<br>Parameter source: The project path of the YAML file. This path can be a absolute or relative file path or URI.<br>Example: {{yaml=importYaml('test/src/parser/expression/function/import/person.yaml')}}{{yaml.person.child.name}} <br>Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/function/import/import_yaml_test.dart">import_yaml_test.dart</a><br><br>

## Custom Functions
You can use pre-packaged [template_engine](https://pub.dev/packages/template_engine) functions or add your own custom functions by manipulating the TemplateEngine.functionGroups field.
See <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/function/custom_function_test.dart">custom_function_test.dart</a>
