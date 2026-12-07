[//]: # (This file was generated from: doc/template/doc/wiki/05-Data-types.md.template using the documentation_builder package)
A [data type](https://en.wikipedia.org/wiki/Data_type) defines what the possible values an expression, such as a variable, operator or a function call, might use.

The [template_engine](https://pub.dev/packages/template_engine) supports several default DataTypes.

DataTypes can have properties, methods, and operators.
### Properties
A property exposes a value belonging to a DataType. Unlike a method, a property is accessed without parentheses.

For example: {{person.name}}

#### Custom Properties
Custom properties can be added to a grammar with `withAdditionalProperties()`.
See <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/custom_property_test.dart">custom_property_test.dart</a>
### Methods
A [method](https://en.wikipedia.org/wiki/Method_(computer_programming)) is a function or procedure tied to a DataType that defines what that DataType can do. While an DataType's properties or attributes hold its data (state), its methods define its behavior.
A method can be used after an expression value and a . (dot) operator, 

In example: {{'hello'.toUpperCase()}}
Should render: 'HELLO'

#### Parameters and Arguments
**Parameter & argument names:**
* are [case unsensitive sensitive](https://en.wikipedia.org/wiki/Case_sensitivity)
* must start with a letter, optionally followed by letters and or digits.
* preferred convention: prefer to use [lowerCamelCase](https://en.wikipedia.org/wiki/Camel_case)
* must be unique and does not match reserved key words (e.g. statements and constants)

**Parameters vs Arguments**
* Parameters are the names used in the method definition.
* Arguments are the actual values passed when calling the method.

**Parameters:**
* A method can have zero or more parameters
* Parameters are defined as either mandatory or optional
* Optional parameters can have a default value

**Arguments:**
* Multiple arguments are separated with a comma, e.g.: 
single argument: `'Hello'.right(2)` multiple arguments: `'Telephone'.replaceFirst('phone','vision')`
* There are different types of arguments
  * Positional Arguments: These are passed in the order the function defines them. e.g.: 
`'Telephone'.replaceFirst('phone','vision')`
  * Named Arguments: You can specify which parameter you're assigning a value to, regardless of order. e.g.: 
`'Telephone'.replaceFirst(from:'phone',to:'vision')`
* Arguments can set a parameter value only once
* You can mix positional arguments and named arguments, but positional arguments must come first
* Named arguments remove ambiguity: If you want to skip an optional argument or specify one out of order, you must name it explicitly

**Argument values:**
* must match the expected parameter type. e.g. `area(length='hello', width='world')` will result in a error
* may be a expression such as a variable, constant, operation, function, or combination. e.g. `cos(2*pi)`


#### Custom Methods
Custom methods can be added to a grammar with `withAdditionalMethods()`.
See <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/custom_method_test.dart">custom_method_test.dart</a>
### Operators
An [operator](https://en.wikipedia.org/wiki/Operator_(computer_programming)) is a symbol or keyword that performs an operation on one or more values (operands).

Operators can be combined, e.g.: 3 + 4 - 2, which results in 5.

Operators are processed in a specific order, e.g.: 3 + 2 * 5, which results in 2 * 5 = 10 + 3 = 13

You can change the order that operators are processed with parentheses, e.g.: (3 + 2) * 5, which results in 3 + 2 = 5 * 5 =25

This order that operators are processed is the order of the following paragraphs.

You can change the order that operators are processed with parentheses, e.g.: (3 + 2) * 5, which results in 3 + 2 = 5 * 5 =25
#### Custom operators
Custom operators can be added to a grammar with:
* withAdditionalUnaryOperators()
* withAdditionalBinaryOperators()
Example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/custom_operator_test.dart">custom_operator_test.dart</a>
### bool
A form of data with only two possible values: true or false
```
{{true}}  {{false}}
```
A boolean is declared with the word true or false (case un-sensitive).
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/boolean/boolean_test.dart">boolean_test.dart</a>
#### Properties
**type ➔ [String](#string)**<br>Returns 'bool'<br>Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/dynamic/properties/type_test.dart">type_test.dart</a><br>

#### Methods
**toString() ➔ [String](#string)**<br>Returns the string representation of the object<br>Example: {{12.5.toString()}} should render: '12.5'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/dynamic/methods/to_string_test.dart">to_string_test.dart</a><br>

#### Operators
**Operator ! ➔ [bool](#bool)**<br>Prefix to invert a booleanExample: {{!true}} should render: 'false'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/boolean/operators/not_test.dart">not_test.dart</a><br>

**Operator & [bool](#bool) ➔ [bool](#bool)**<br>Logical AND operation<br>
Example: {{true&true}} should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/boolean/operators/bool_and_test.dart">bool_and_test.dart</a><br>

**Operator | [bool](#bool) ➔ [bool](#bool)**<br>Logical OR operation<br>
Example: {{false|true}} should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/boolean/operators/bool_or_test.dart">bool_or_test.dart</a><br>

**Operator ^ [bool](#bool) ➔ [bool](#bool)**<br>Logical XOR operation<br>
Example: {{true^false}} should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/boolean/operators/bool_xor_test.dart">bool_xor_test.dart</a><br>

### int
A whole number without a fractional part.
```
{{42}}
```
Integers can be positive, negative, or hexadecimal.
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/int/int_test.dart">int_test.dart</a>
#### Properties
**type ➔ [String](#string)**<br>Returns 'int'<br>Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/dynamic/properties/type_test.dart">type_test.dart</a><br>

#### Methods
**toString() ➔ [String](#string)**<br>Returns the string representation of the object<br>Example: {{12.5.toString()}} should render: '12.5'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/dynamic/methods/to_string_test.dart">to_string_test.dart</a><br>

**toStringAsFixed(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [int](#int) fractionDigits) ➔ [String](#string)**<br>Returns this number to a String with a given number of digits.<br>Parameter fractionDigits: The number of digits after the dot<br>Example: {{(4321.12345678).toStringAsFixed(3)}} should render: '4321.123'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/number/methods/to_string_as_fixed_test.dart">to_string_as_fixed_test.dart</a><br>

**toStringAsExponential(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional [int](#int) fractionDigits) ➔ [String](#string)**<br>Returns this number in exponential notation with optional precision.<br>Parameter fractionDigits: The number of digits after the dot<br>Example: {{4321.12345678.toStringAsExponential(3)}} should render: '4.321e+3'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/number/methods/to_string_as_exponential_test.dart">to_string_as_exponential_test.dart</a><br>

**toDouble() ➔ [double](#double)**<br>Returns this number into a double.<br>Example: {{4.toDouble()}} should render: '4.0'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/int/methods/to_double_test.dart">to_double_test.dart</a><br>

**toRadixString(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [int](#int) radix) ➔ [String](#string)**<br>Converts this [int] to a string representation in the given [radix]. In the string representation, lower-case letters are used for digits above '9', with 'a' being 10 and 'z' being 35.<br>Parameter radix: the base or the number of unique digits (including zero) used to represent numbers in a positional numeral system, e.g.: 2= binary, 8= octal, 10= decimal, 16=hexadecimal. radix must be an integer in the range 2 to 36<br>Example: {{12.toRadixString(2)}} should render: '1100'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/int/methods/to_radix_string_test.dart">to_radix_string_test.dart</a><br>

#### Operators
**Operator + ➔ [num](#num)**<br>Optional prefix for positive numbersExample: {{+3}} should render: '3'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/number/operators/positive_test.dart">positive_test.dart</a><br>

**Operator - ➔ [num](#num)**<br>Prefix for a negative numberExample: {{-3}} should render: '-3'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/number/operators/negative_test.dart">negative_test.dart</a><br>

**Operator == Object ➔ Object**<br>Checks if two values are equal<br>
Example: {{5==2+3}} should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/dynamic/operators/equals_test.dart">equals_test.dart</a><br>

**Operator != Object ➔ [bool](#bool)**<br>Checks if two values are not equal<br>
Example: {{4!=2+3}} should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/dynamic/operators/not_equals_test.dart">not_equals_test.dart</a><br>

**Operator + [num](#num) ➔ [num](#num)**<br>Adds two numbers<br>
Example: {{2+3}} should render: '5'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/number/operators/num_addition_test.dart">num_addition_test.dart</a><br>

**Operator - [num](#num) ➔ [num](#num)**<br>Subtracts two numbers<br>
Example: {{5-3}} should render: '2'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/number/operators/num_subtract_test.dart">num_subtract_test.dart</a><br>

**Operator * [num](#num) ➔ [num](#num)**<br>Multiplies 2 numbers<br>
Example: {{2*3}} should render: '6'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/number/operators/num_multiply_test.dart">num_multiply_test.dart</a><br>

**Operator / [num](#num) ➔ [num](#num)**<br>Divides 2 numbers<br>
Example: {{6/4}} should render: '1.5'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/number/operators/num_divide_test.dart">num_divide_test.dart</a><br>

**Operator % [num](#num) ➔ [num](#num)**<br>Calculates the modulo (rest value of a division)<br>
Example: {{7%3}} should render: '1'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/number/operators/num_modulo_test.dart">num_modulo_test.dart</a><br>

**Operator ** [num](#num) ➔ [num](#num)**<br>Calculates a number to the power of the exponent number<br>
Example: {{2**3}} should render: '8'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/number/operators/num_power_test.dart">num_power_test.dart</a><br>

**Operator > [num](#num) ➔ [bool](#bool)**<br>Checks if the left value is greater than the right value<br>
Example: {{2>1}} should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/number/operators/greater_than_test.dart">greater_than_test.dart</a><br>

**Operator >= [num](#num) ➔ [bool](#bool)**<br>Checks if the left value is greater than or equal to the right value<br>
Example: {{2>=2}} should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/number/operators/greater_than_or_equal_test.dart">greater_than_or_equal_test.dart</a><br>

**Operator < [num](#num) ➔ [bool](#bool)**<br>Checks if the left value is less than the right value<br>
Example: {{1<2}} should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/number/operators/less_than_test.dart">less_than_test.dart</a><br>

**Operator <= [num](#num) ➔ [bool](#bool)**<br>Checks if the left value is less than or equal to the right value<br>
Example: {{2<=2}} should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/number/operators/less_than_or_equal_test.dart">less_than_or_equal_test.dart</a><br>

**Operator == Object ➔ Object**<br>Checks if two values are equal<br>
Example: {{5==2+3}} should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/dynamic/operators/equals_test.dart">equals_test.dart</a><br>

**Operator != Object ➔ [bool](#bool)**<br>Checks if two values are not equal<br>
Example: {{4!=2+3}} should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/dynamic/operators/not_equals_test.dart">not_equals_test.dart</a><br>

**Operator & [int](#int) ➔ [int](#int)**<br>Bitwise AND operation<br>
Example: {{5&4}} should render: '4'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/int/operators/int_and_test.dart">int_and_test.dart</a><br>

**Operator | [int](#int) ➔ [int](#int)**<br>Bitwise OR operation<br>
Example: {{5|2}} should render: '7'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/int/operators/int_or_test.dart">int_or_test.dart</a><br>

**Operator ^ [int](#int) ➔ [int](#int)**<br>Bitwise XOR operation<br>
Example: {{12^10}} should render: '6'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/int/operators/int_xor_test.dart">int_xor_test.dart</a><br>

### double
A number with a fractional or exponent part.
```
{{3.14}}
```
Doubles can be written with a decimal point or in scientific notation.
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/double/double_test.dart">double_test.dart</a>
#### Properties
**type ➔ [String](#string)**<br>Returns 'double'<br>Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/dynamic/properties/type_test.dart">type_test.dart</a><br>

#### Methods
**toString() ➔ [String](#string)**<br>Returns the string representation of the object<br>Example: {{12.5.toString()}} should render: '12.5'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/dynamic/methods/to_string_test.dart">to_string_test.dart</a><br>

**toStringAsFixed(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [int](#int) fractionDigits) ➔ [String](#string)**<br>Returns this number to a String with a given number of digits.<br>Parameter fractionDigits: The number of digits after the dot<br>Example: {{(4321.12345678).toStringAsFixed(3)}} should render: '4321.123'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/number/methods/to_string_as_fixed_test.dart">to_string_as_fixed_test.dart</a><br>

**toStringAsExponential(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional [int](#int) fractionDigits) ➔ [String](#string)**<br>Returns this number in exponential notation with optional precision.<br>Parameter fractionDigits: The number of digits after the dot<br>Example: {{4321.12345678.toStringAsExponential(3)}} should render: '4.321e+3'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/number/methods/to_string_as_exponential_test.dart">to_string_as_exponential_test.dart</a><br>

**toInt() ➔ [int](#int)**<br>Returns this integer unchanged.<br>Example: {{4.1.toInt()}} should render: '4'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/double/methods/to_int_test.dart">to_int_test.dart</a><br>

**round() ➔ [int](#int)**<br>Returns the integer closest to this number.<br>Example: {{3.5.round()}} should render: '4'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/double/methods/round_test.dart">round_test.dart</a><br>

**truncate() ➔ [int](#int)**<br>Returns the integer obtained by discarding any fractional part of this number.<br>Example: {{2.00001.truncate()}} should render: '2'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/double/methods/truncate_test.dart">truncate_test.dart</a><br>

**floor() ➔ [int](#int)**<br>Returns the greatest integer no greater than this number.<br>Example: {{1.99999.floor()}} should render: '1'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/double/methods/floor_test.dart">floor_test.dart</a><br>

**ceil() ➔ [int](#int)**<br>Returns the least integer that is not smaller than this number.<br>Example: {{1.99999.ceil()}} should render: '2'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/double/methods/ceil_test.dart">ceil_test.dart</a><br>

#### Operators
**Operator + ➔ [num](#num)**<br>Optional prefix for positive numbersExample: {{+3}} should render: '3'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/number/operators/positive_test.dart">positive_test.dart</a><br>

**Operator - ➔ [num](#num)**<br>Prefix for a negative numberExample: {{-3}} should render: '-3'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/number/operators/negative_test.dart">negative_test.dart</a><br>

**Operator == Object ➔ Object**<br>Checks if two values are equal<br>
Example: {{5==2+3}} should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/dynamic/operators/equals_test.dart">equals_test.dart</a><br>

**Operator != Object ➔ [bool](#bool)**<br>Checks if two values are not equal<br>
Example: {{4!=2+3}} should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/dynamic/operators/not_equals_test.dart">not_equals_test.dart</a><br>

**Operator + [num](#num) ➔ [num](#num)**<br>Adds two numbers<br>
Example: {{2+3}} should render: '5'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/number/operators/num_addition_test.dart">num_addition_test.dart</a><br>

**Operator - [num](#num) ➔ [num](#num)**<br>Subtracts two numbers<br>
Example: {{5-3}} should render: '2'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/number/operators/num_subtract_test.dart">num_subtract_test.dart</a><br>

**Operator * [num](#num) ➔ [num](#num)**<br>Multiplies 2 numbers<br>
Example: {{2*3}} should render: '6'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/number/operators/num_multiply_test.dart">num_multiply_test.dart</a><br>

**Operator / [num](#num) ➔ [num](#num)**<br>Divides 2 numbers<br>
Example: {{6/4}} should render: '1.5'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/number/operators/num_divide_test.dart">num_divide_test.dart</a><br>

**Operator % [num](#num) ➔ [num](#num)**<br>Calculates the modulo (rest value of a division)<br>
Example: {{7%3}} should render: '1'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/number/operators/num_modulo_test.dart">num_modulo_test.dart</a><br>

**Operator ** [num](#num) ➔ [num](#num)**<br>Calculates a number to the power of the exponent number<br>
Example: {{2**3}} should render: '8'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/number/operators/num_power_test.dart">num_power_test.dart</a><br>

**Operator > [num](#num) ➔ [bool](#bool)**<br>Checks if the left value is greater than the right value<br>
Example: {{2>1}} should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/number/operators/greater_than_test.dart">greater_than_test.dart</a><br>

**Operator >= [num](#num) ➔ [bool](#bool)**<br>Checks if the left value is greater than or equal to the right value<br>
Example: {{2>=2}} should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/number/operators/greater_than_or_equal_test.dart">greater_than_or_equal_test.dart</a><br>

**Operator < [num](#num) ➔ [bool](#bool)**<br>Checks if the left value is less than the right value<br>
Example: {{1<2}} should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/number/operators/less_than_test.dart">less_than_test.dart</a><br>

**Operator <= [num](#num) ➔ [bool](#bool)**<br>Checks if the left value is less than or equal to the right value<br>
Example: {{2<=2}} should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/number/operators/less_than_or_equal_test.dart">less_than_or_equal_test.dart</a><br>

### num
A number can be a int or a double.
```
{{42}} or {{3.14}}
```
Numbers can be positive, negative, or hexadecimal. They can also have a fractional part.
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/int/int_test.dart">int_test.dart</a>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/double/double_test.dart">double_test.dart</a>
#### Properties
**type ➔ [String](#string)**<br>Returns 'num'<br>Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/dynamic/properties/type_test.dart">type_test.dart</a><br>

#### Methods
**toString() ➔ [String](#string)**<br>Returns the string representation of the object<br>Example: {{12.5.toString()}} should render: '12.5'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/dynamic/methods/to_string_test.dart">to_string_test.dart</a><br>

#### Operators
**Operator + ➔ [num](#num)**<br>Optional prefix for positive numbersExample: {{+3}} should render: '3'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/number/operators/positive_test.dart">positive_test.dart</a><br>

**Operator - ➔ [num](#num)**<br>Prefix for a negative numberExample: {{-3}} should render: '-3'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/number/operators/negative_test.dart">negative_test.dart</a><br>

**Operator == Object ➔ Object**<br>Checks if two values are equal<br>
Example: {{5==2+3}} should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/dynamic/operators/equals_test.dart">equals_test.dart</a><br>

**Operator != Object ➔ [bool](#bool)**<br>Checks if two values are not equal<br>
Example: {{4!=2+3}} should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/dynamic/operators/not_equals_test.dart">not_equals_test.dart</a><br>

**Operator + [num](#num) ➔ [num](#num)**<br>Adds two numbers<br>
Example: {{2+3}} should render: '5'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/number/operators/num_addition_test.dart">num_addition_test.dart</a><br>

**Operator - [num](#num) ➔ [num](#num)**<br>Subtracts two numbers<br>
Example: {{5-3}} should render: '2'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/number/operators/num_subtract_test.dart">num_subtract_test.dart</a><br>

**Operator * [num](#num) ➔ [num](#num)**<br>Multiplies 2 numbers<br>
Example: {{2*3}} should render: '6'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/number/operators/num_multiply_test.dart">num_multiply_test.dart</a><br>

**Operator / [num](#num) ➔ [num](#num)**<br>Divides 2 numbers<br>
Example: {{6/4}} should render: '1.5'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/number/operators/num_divide_test.dart">num_divide_test.dart</a><br>

**Operator % [num](#num) ➔ [num](#num)**<br>Calculates the modulo (rest value of a division)<br>
Example: {{7%3}} should render: '1'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/number/operators/num_modulo_test.dart">num_modulo_test.dart</a><br>

**Operator ** [num](#num) ➔ [num](#num)**<br>Calculates a number to the power of the exponent number<br>
Example: {{2**3}} should render: '8'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/number/operators/num_power_test.dart">num_power_test.dart</a><br>

**Operator > [num](#num) ➔ [bool](#bool)**<br>Checks if the left value is greater than the right value<br>
Example: {{2>1}} should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/number/operators/greater_than_test.dart">greater_than_test.dart</a><br>

**Operator >= [num](#num) ➔ [bool](#bool)**<br>Checks if the left value is greater than or equal to the right value<br>
Example: {{2>=2}} should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/number/operators/greater_than_or_equal_test.dart">greater_than_or_equal_test.dart</a><br>

**Operator < [num](#num) ➔ [bool](#bool)**<br>Checks if the left value is less than the right value<br>
Example: {{1<2}} should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/number/operators/less_than_test.dart">less_than_test.dart</a><br>

**Operator <= [num](#num) ➔ [bool](#bool)**<br>Checks if the left value is less than or equal to the right value<br>
Example: {{2<=2}} should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/number/operators/less_than_or_equal_test.dart">less_than_or_equal_test.dart</a><br>

### String
A form of data containing a sequence of characters
```
{{'Hello'}} or {{"Hello"}}
```
A string is declared with a chain of characters, surrounded by two single (') or double (") quotes to indicate the start and end of a string. In example: 'Hello' or "Hello"
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/string_test.dart">string_test.dart</a>
#### Properties
**type ➔ [String](#string)**<br>Returns 'String'<br>Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/dynamic/properties/type_test.dart">type_test.dart</a><br>

**length ➔ [int](#int)**<br>Returns the length of a string in number of characters.<br>Example: {{"Hello".length}} should render: '5'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/properties/length_test.dart">length_test.dart</a><br>

#### Methods
**toString() ➔ [String](#string)**<br>Returns the string representation of the object<br>Example: {{12.5.toString()}} should render: '12.5'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/dynamic/methods/to_string_test.dart">to_string_test.dart</a><br>

**toNumber() ➔ [num](#num)**<br>Returns a string as a number (int or double). <br>Example: {{"123".toNumber()}} should render: '123'<br>
Example: {{"12.3".toNumber()}} should render: '12.3'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/methods/to_number_test.dart">to_number_test.dart</a><br>

**toUpperCase() ➔ [String](#string)**<br>Returns a string where all characters are in upper case<br>Example: {{"HELlo".toUpperCase()}} should render: 'HELLO'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/methods/to_lower_case_test.dart">to_lower_case_test.dart</a><br>

**toLowerCase() ➔ [String](#string)**<br>Returns a string where all characters are in lower case<br>Example: {{"HELlo".toLowerCase()}} should render: 'hello'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/methods/to_lower_case_test.dart">to_lower_case_test.dart</a><br>

**toCamelCase() ➔ [String](#string)**<br>Returns a string converted to camelCase<br>Example: {{"Hello world".toCamelCase()}} should render: 'helloWorld'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/methods/to_camel_case_test.dart">to_camel_case_test.dart</a><br>

**toConstantCase() ➔ [String](#string)**<br>Returns a string converted to CONSTANT_CASE<br>Example: {{"Hello world".toConstantCase()}} should render: 'HELLO_WORLD'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/methods/to_constant_case_test.dart">to_constant_case_test.dart</a><br>

**toSentenceCase() ➔ [String](#string)**<br>Returns a string converted to sentence case<br>Example: {{"hello_world".toSentenceCase()}} should render: 'Hello world'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/methods/to_sentence_case_test.dart">to_sentence_case_test.dart</a><br>

**toSnakeCase() ➔ [String](#string)**<br>Returns a string converted to snake_case<br>Example: {{"Hello World".toSnakeCase()}} should render: 'hello_world'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/methods/to_snake_case_test.dart">to_snake_case_test.dart</a><br>

**toDotCase() ➔ [String](#string)**<br>Returns a string converted to dot.case<br>Example: {{"Hello World".toDotCase()}} should render: 'hello.world'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/methods/to_dot_case_test.dart">to_dot_case_test.dart</a><br>

**toParamCase() ➔ [String](#string)**<br>Returns a string converted to param-case<br>Example: {{"Hello World".toParamCase()}} should render: 'hello-world'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/methods/to_param_case_test.dart">to_param_case_test.dart</a><br>

**toPathCase() ➔ [String](#string)**<br>Returns a string converted to path/case<br>Example: {{"Hello World".toPathCase()}} should render: 'hello/world'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/methods/to_path_case_test.dart">to_path_case_test.dart</a><br>

**toPascalCase() ➔ [String](#string)**<br>Returns a string converted to PascalCase<br>Example: {{"hello world".toPascalCase()}} should render: 'HelloWorld'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/methods/to_pascal_case_test.dart">to_pascal_case_test.dart</a><br>

**toHeaderCase() ➔ [String](#string)**<br>Returns a string converted to Header-Case<br>Example: {{"hello world".toHeaderCase()}} should render: 'Hello-World'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/methods/to_header_case_test.dart">to_header_case_test.dart</a><br>

**toTitleCase() ➔ [String](#string)**<br>Returns a string converted to Title Case<br>Example: {{"hello_world".toTitleCase()}} should render: 'Hello World'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/methods/to_title_case_test.dart">to_title_case_test.dart</a><br>

**escapeXmlText() ➔ [String](#string)**<br>Escapes a string for use as XML text content by replacing &, <, and ><br>Example: {{'Tom & <Jerry>'.escapeXmlText()}} should render: 'Tom &amp; &lt;Jerry&gt;'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/methods/escape_xml_text_test.dart">escape_xml_text_test.dart</a><br>

**escapeXmlAttribute() ➔ [String](#string)**<br>Escapes a string for use as an XML attribute value by replacing &, <, >, quotes, and apostrophes<br>Example: {{"Tom & <Jerry>".escapeXmlAttribute()}} should render: 'Tom &amp; &lt;Jerry&gt;'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/methods/escape_xml_attribute_test.dart">escape_xml_attribute_test.dart</a><br>

**trim() ➔ [String](#string)**<br>Returns a string without any leading and trailing whitespace<br>Example: {{"  Hello  ".trim()}} should render: 'Hello'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/methods/trim_test.dart">trim_test.dart</a><br>

**trimLeft() ➔ [String](#string)**<br>Returns a string without any leading whitespace<br>Example: {{"  Hello  ".trimLeft()}} should render: 'Hello  '<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/methods/trim_left_test.dart">trim_left_test.dart</a><br>

**trimRight() ➔ [String](#string)**<br>Returns a string without any trailing whitespace<br>Example: {{"  Hello  ".trimRight()}} should render: '  Hello'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/methods/trim_right_test.dart">trim_right_test.dart</a><br>

**padLeft(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [int](#int) width, <br>&nbsp;&nbsp;&nbsp;&nbsp;optional default: ' ' [String](#string) padding) ➔ [String](#string)**<br>Returns a string with padding added to the left<br>Parameter width: The total width of the resulting string<br>Parameter padding: The string to use for padding<br>Example: {{"Hello".padLeft(7)}} should render: '  Hello'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/methods/pad_left_test.dart">pad_left_test.dart</a><br>

**padRight(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [int](#int) width, <br>&nbsp;&nbsp;&nbsp;&nbsp;optional default: ' ' [String](#string) padding) ➔ [String](#string)**<br>Returns a string with padding added to the right<br>Parameter width: The total width of the resulting string<br>Parameter padding: The string to use for padding<br>Example: {{"Hello".padRight(7)}} should render: 'Hello  '<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/methods/pad_right_test.dart">pad_right_test.dart</a><br>

**subString(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [int](#int) start, <br>&nbsp;&nbsp;&nbsp;&nbsp;optional [int](#int) end) ➔ [String](#string)**<br>Returns a substring of the string<br>Parameter start: The starting index of the substring (0=first character)<br>Parameter end: The ending index of the substring<br>Example: {{"12345".subString(0, 2)}} should render: '12'<br>
Example: {{"12345".subString(1, 4)}} should render: '234'<br>
Example: {{"12345".subString(3)}} should render: '45'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/methods/sub_string_test.dart">sub_string_test.dart</a><br>

**split(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [String](#string) pattern) ➔ [List](#list)<[String](#string)>**<br>Returns a list of strings obtained by splitting the string at each occurrence of the pattern<br>Parameter pattern: The pattern to split the string by<br>Example: {{"Hello world".split(" ")}} should render: '[Hello, world]'<br>
Example: {{"Hello world".split("")}} should render: '[H, e, l, l, o,  , w, o, r, l, d]'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/methods/split_test.dart">split_test.dart</a><br>

**replaceFirst(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [String](#string) from, <br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [String](#string) to) ➔ [String](#string)**<br>Returns a string with the first occurrence of a substring replaced<br>Parameter from: The string to replace<br>Parameter to: The string to replace with<br>Example: {{'Hello ! !'.replaceFirst('!','world')}} should render: 'Hello world !'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/methods/replace_first_test.dart">replace_first_test.dart</a><br>

**replaceAll(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [String](#string) from, <br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [String](#string) to) ➔ [String](#string)**<br>Returns a string with all occurrences of a substring replaced<br>Parameter from: The string to replace<br>Parameter to: The string to replace with<br>Example: {{'Hello ??'.replaceAll('?','!')}} should render: 'Hello !!'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/methods/replace_all_test.dart">replace_all_test.dart</a><br>

**startsWith(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [String](#string) pattern, <br>&nbsp;&nbsp;&nbsp;&nbsp;optional default: 0 [int](#int) index) ➔ [bool](#bool)**<br>Returns a boolean indicating if the string starts with the specified pattern<br>Parameter pattern: The pattern to check if the string starts with<br>Parameter index: The index to check if the string starts with<br>Example: {{'Hello world'.startsWith('Hello')}} should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/methods/starts_with_test.dart">starts_with_test.dart</a><br>

**endsWith(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [String](#string) pattern) ➔ [bool](#bool)**<br>Returns a boolean indicating if the string ends with the specified pattern<br>Parameter pattern: The pattern to check if the string ends with<br>Example: {{'Hello world'.endsWith('world')}} should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/methods/ends_with_test.dart">ends_with_test.dart</a><br>

**indexOf(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [String](#string) pattern, <br>&nbsp;&nbsp;&nbsp;&nbsp;optional default: 0 [int](#int) start) ➔ [int](#int)**<br>Returns the index of the first occurrence of the specified pattern in the string. It returns -1 if the pattern is not found.<br>Parameter pattern: The text to search for in the string<br>Parameter start: The index to start searching from<br>Example: {{'Hello world'.indexOf('lo')}} should render: '3'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/methods/index_of_test.dart">index_of_test.dart</a><br>

#### Operators
**Operator == Object ➔ Object**<br>Checks if two values are equal<br>
Example: {{5==2+3}} should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/dynamic/operators/equals_test.dart">equals_test.dart</a><br>

**Operator != Object ➔ [bool](#bool)**<br>Checks if two values are not equal<br>
Example: {{4!=2+3}} should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/dynamic/operators/not_equals_test.dart">not_equals_test.dart</a><br>

**Operator + [String](#string) ➔ [String](#string)**<br>Concatenates two strings<br>
Example: {{"Hel"+"lo"}} should render: 'Hello'<br>

**Operator * [int](#int) ➔ [String](#string)**<br>Repeats a string<br>
Example: {{"Hello"*3}} should render: 'HelloHelloHello'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/operators/string_multiply_test.dart">string_multiply_test.dart</a><br>

**Operator & [String](#string) ➔ [String](#string)**<br>Concatenates two strings<br>
Example: {{"Hel"&"lo"}} should render: 'Hello'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/operators/string_concatenate_test.dart">string_concatenate_test.dart</a><br>

### List
An indexable ordered collection of objects.
```
{{List(1, 2, 3)}}
```
List() creates an empty list. Values can be supplied as constructor arguments.
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/list/list_test.dart">list_test.dart</a>
#### Properties
**type ➔ [String](#string)**<br>Returns 'List<dynamic>'<br>Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/dynamic/properties/type_test.dart">type_test.dart</a><br>

**length ➔ [int](#int)**<br>Returns the number of items (length) of a List.<br>Example: {{numbers.length}}
variables: {numbers: [4, 5, 7]}
should render: '3'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/list/properties/length_test.dart">length_test.dart</a><br>

**first ➔ dynamic**<br>Returns the first item of a List.<br>Example: {{numbers.first}}
variables: {numbers: [4, 5, 7]}
should render: '4'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/list/properties/first_test.dart">first_test.dart</a><br>

**last ➔ dynamic**<br>Returns the last item of a List.<br>Example: {{numbers.last}}
variables: {numbers: [4, 5, 7]}
should render: '7'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/list/properties/last_test.dart">last_test.dart</a><br>

**isEmpty ➔ [bool](#bool)**<br>Returns true if the List is empty, false otherwise.<br>Example: {{items.isEmpty}}
variables: {items: []}
should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/list/properties/is_empty_test.dart">is_empty_test.dart</a><br>

**isNotEmpty ➔ [bool](#bool)**<br>Returns true if the List is not empty, false otherwise.<br>Example: {{items.isNotEmpty}}
variables: {items: [1, 2, 3]}
should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/list/properties/is_not_empty_test.dart">is_not_empty_test.dart</a><br>

#### Methods
**toString() ➔ [String](#string)**<br>Returns the string representation of the object<br>Example: {{12.5.toString()}} should render: '12.5'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/dynamic/methods/to_string_test.dart">to_string_test.dart</a><br>

**sort() ➔ void**<br>Sorts the List in according to the natural ordering of its elements.<br>Example: {{items.sort()}}{{items}}
variables: {items: [3, 1, 2]}
should render: '[1, 2, 3]'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/list/methods/sort_test.dart">sort_test.dart</a><br>

**reverse() ➔ void**<br>Reverses the order in a list.<br>Example: {{items.reverse()}}{{items}}
variables: {items: [1, 2, 3]}
should render: '[3, 2, 1]'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/list/methods/reverse_test.dart">reverse_test.dart</a><br>

**toSet() ➔ [Set](#set)<dynamic>**<br>Returns the elements of the List as a Set (a set is a collection of unique items)<br>Example: {{items.toSet()}}
variables: {items: [1, 2, 2, 3]}
should render: '{1, 2, 3}'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/list/methods/to_set_test.dart">to_set_test.dart</a><br>

**indexOf(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory dynamic value, <br>&nbsp;&nbsp;&nbsp;&nbsp;optional default: 0 [int](#int) start) ➔ [int](#int)**<br>Searches the List from index [start] to the end of the list and returns the found index number (0= if the value matches first item). Returns -1 then value can not be found in the List.<br>Parameter value: The value in the list that we want the index from<br>Parameter start: The index the search starts at<br>Example: {{items.indexOf(2)}}
variables: {items: [1, 2, 2, 3]}
should render: '1'<br>
Example: {{items.indexOf(2,2)}}
variables: {items: [1, 2, 2, 3]}
should render: '2'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/list/methods/index_of_test.dart">index_of_test.dart</a><br>

**get(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional default: 0 [int](#int) index) ➔ dynamic**<br>Gets the value of an item in the List using an given index(0=is the first item). Returns null if the index is out of bounds<br>Parameter index: The index of the item in the List that we want to get<br>Example: {{items.get(1)}}
variables: {items: [apple, berry, cherry]}
should render: 'berry'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/list/methods/get_test.dart">get_test.dart</a><br>

**add(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory dynamic value) ➔ void**<br>Returns the List with the added value<br>Parameter value: The value to add to the List<br>Example: {{items.add(7)}}{{items}}
variables: {items: [1, 2, 3]}
should render: '[1, 2, 3, 7]'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/list/methods/add_test.dart">add_test.dart</a><br>

**addAll(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [List](#list)<dynamic> values) ➔ void**<br>Adds all given values to the List<br>Parameter values: The values to add to the List<br>Example: {{items.addAll(values)}}{{items}}
variables: {items: [1, 2], values: [3, 4]}
should render: '[1, 2, 3, 4]'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/list/methods/add_all_test.dart">add_all_test.dart</a><br>

**insert(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [int](#int) index, <br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory dynamic value) ➔ void**<br>Adds a value to the List<br>Parameter index: The index where the value needs to be inserted into the List (index=is first position)<br>Parameter value: The value to add to the List<br>Example: {{items.insert(2, 3)}}{{items}}
variables: {items: [1, 2, 4]}
should render: '[1, 2, 3, 4]'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/list/methods/insert_test.dart">insert_test.dart</a><br>

**remove(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory dynamic value) ➔ void**<br>Removes the given value from the List (0 is the first item)<br>Parameter value: The value that we want to remove from the List<br>Example: {{items.remove("berry")}}{{items}}
variables: {items: [apple, berry, cherry]}
should render: '[apple, cherry]'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/list/methods/remove_test.dart">remove_test.dart</a><br>

**removeAll(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [List](#list)<dynamic> values) ➔ void**<br>Removes all occurrences of the given values from the List<br>Parameter values: The values to remove from the List<br>Example: {{items.removeAll(values)}}{{items}}
variables: {items: [apple, berry, cherry, berry], values: [berry, cherry]}
should render: '[apple]'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/list/methods/remove_all_test.dart">remove_all_test.dart</a><br>

**removeAt(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [int](#int) index) ➔ void**<br>Removes the item at the given index from the List (0 is the first item)<br>Parameter index: The index of the item in the List that we want to remove<br>Example: {{items.removeAt(1)}}{{items}}
variables: {items: [apple, berry, cherry]}
should render: '[apple, cherry]'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/list/methods/remove_at_test.dart">remove_at_test.dart</a><br>

**contains(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory dynamic value) ➔ [bool](#bool)**<br>Returns true if a given value is part of the List, and false if not<br>Parameter value: The value to find in the List<br>Example: {{items.contains("berry")}}
variables: {items: [apple, berry, cherry]}
should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/list/methods/contains_test.dart">contains_test.dart</a><br>

**clear() ➔ void**<br>Returns the List, where all items are removed<br>Example: {{items.clear()}}{{items}}
variables: {items: [apple, berry, cherry]}
should render: '[]'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/list/methods/clear_test.dart">clear_test.dart</a><br>

**join(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional default: '' [String](#string) separator) ➔ [String](#string)**<br>Returns the List items as a String, separated by the separator<br>Parameter separator: The separator to insert between the List items<br>Example: {{items.join()}}
variables: {items: [apple, berry, cherry]}
should render: 'appleberrycherry'<br>
Example: {{items.join(", ")}}
variables: {items: [apple, berry, cherry]}
should render: 'apple, berry, cherry'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/list/methods/join_test.dart">join_test.dart</a><br>

#### Operators
**Operator == Object ➔ Object**<br>Checks if two values are equal<br>
Example: {{5==2+3}} should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/dynamic/operators/equals_test.dart">equals_test.dart</a><br>

**Operator != Object ➔ [bool](#bool)**<br>Checks if two values are not equal<br>
Example: {{4!=2+3}} should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/dynamic/operators/not_equals_test.dart">not_equals_test.dart</a><br>

### Set
An unordered collection of unique objects.
```
{{Set(1, 2, 3)}}
```
Set() creates an empty set. Values can be supplied as constructor arguments.
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/set/set_test.dart">set_test.dart</a>
#### Properties
**type ➔ [String](#string)**<br>Returns 'Set<dynamic>'<br>Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/dynamic/properties/type_test.dart">type_test.dart</a><br>

**length ➔ [int](#int)**<br>Returns the number of items (length) of a Set.<br>Example: {{numbers.length}}
variables: {numbers: {4, 5, 7}}
should render: '3'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/set/properties/length_test.dart">length_test.dart</a><br>

**first ➔ dynamic**<br>Returns the first item of a Set.<br>Example: {{numbers.first}}
variables: {numbers: {4, 5, 7}}
should render: '4'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/set/properties/first_test.dart">first_test.dart</a><br>

**last ➔ dynamic**<br>Returns the last item of a Set.<br>Example: {{numbers.last}}
variables: {numbers: {4, 5, 7}}
should render: '7'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/set/properties/last_test.dart">last_test.dart</a><br>

**isEmpty ➔ [bool](#bool)**<br>Returns true if the Set is empty, false otherwise.<br>Example: {{items.isEmpty}}
variables: {items: {}}
should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/set/properties/is_empty_test.dart">is_empty_test.dart</a><br>

**isNotEmpty ➔ [bool](#bool)**<br>Returns true if the Set is not empty, false otherwise.<br>Example: {{items.isNotEmpty}}
variables: {items: {1, 2, 3}}
should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/set/properties/is_not_empty_test.dart">is_not_empty_test.dart</a><br>

#### Methods
**toString() ➔ [String](#string)**<br>Returns the string representation of the object<br>Example: {{12.5.toString()}} should render: '12.5'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/dynamic/methods/to_string_test.dart">to_string_test.dart</a><br>

**toList() ➔ [List](#list)<dynamic>**<br>Returns the elements of the Set as a List<br>Example: {{items.toList()}}
variables: {items: {1, 2, 3}}
should render: '[1, 2, 3]'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/set/methods/to_list_test.dart">to_list_test.dart</a><br>

**contains(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory dynamic value) ➔ [bool](#bool)**<br>Returns if a Set contains a given value<br>Parameter value: The value to remove from the Set<br>Example: {{items.contains(2)}}
variables: {items: {1, 2, 3}}
should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/set/methods/contains_test.dart">contains_test.dart</a><br>

**add(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory dynamic value) ➔ void**<br>Returns the set with the added value<br>Parameter value: The value to add to the Set<br>Example: {{items.add(7)}}{{items}}
variables: {items: {1, 2, 3}}
should render: '{1, 2, 3, 7}'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/set/methods/add_test.dart">add_test.dart</a><br>

**addAll(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory Iterable<dynamic> values) ➔ void**<br>Adds all given values to the Set<br>Parameter values: The values to add to the Set<br>Example: {{items.addAll(values)}}{{items}}
variables: {items: {1, 2}, values: [2, 3, 4]}
should render: '{1, 2, 3, 4}'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/set/methods/add_all_test.dart">add_all_test.dart</a><br>

**remove(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory dynamic value) ➔ void**<br>Returns the set, where the value was removed<br>Parameter value: The value to remove from the Set<br>Example: {{items.remove(2)}}{{items}}
variables: {items: {1, 2, 3}}
should render: '{1, 3}'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/set/methods/remove_test.dart">remove_test.dart</a><br>

**removeAll(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory Iterable<dynamic> values) ➔ void**<br>Removes all given values from the Set<br>Parameter values: The values to remove from the Set<br>Example: {{items.removeAll(values)}}{{items}}
variables: {items: {1, 2, 3, 4}, values: [2, 3]}
should render: '{1, 4}'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/set/methods/remove_all_test.dart">remove_all_test.dart</a><br>

**clear() ➔ void**<br>Returns the set, where all items are removed<br>Example: {{items.clear()}}{{items}}
variables: {items: {1, 2, 3}}
should render: '{}'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/set/methods/clear_test.dart">clear_test.dart</a><br>

**join(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional default: '' [String](#string) separator) ➔ [String](#string)**<br>Returns the Set items as a String, separated by the separator<br>Parameter separator: The separator to insert between the Set items<br>Example: {{items.join()}}
variables: {items: {apple, berry, cherry}}
should render: 'appleberrycherry'<br>
Example: {{items.join(", ")}}
variables: {items: {apple, berry, cherry}}
should render: 'apple, berry, cherry'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/set/methods/join_test.dart">join_test.dart</a><br>

#### Operators
**Operator == Object ➔ Object**<br>Checks if two values are equal<br>
Example: {{5==2+3}} should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/dynamic/operators/equals_test.dart">equals_test.dart</a><br>

**Operator != Object ➔ [bool](#bool)**<br>Checks if two values are not equal<br>
Example: {{4!=2+3}} should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/dynamic/operators/not_equals_test.dart">not_equals_test.dart</a><br>

### Map
A collection of key-value pairs.
```
{{Map("name": "Nils", "age": 12)}}
```
Map() creates an empty map. Key-value pairs can be supplied using the syntax key: value.
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/map/map_test.dart">map_test.dart</a>
#### Properties
**type ➔ [String](#string)**<br>Returns 'Map<dynamic, dynamic>'<br>Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/dynamic/properties/type_test.dart">type_test.dart</a><br>

**length ➔ [int](#int)**<br>Returns the number of key-value pairs in a Map.<br>Example: {{items.length}}
variables: {items: {numbers: {4, 5, 7}, words: {apple, banana}}}
should render: '2'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/map/properties/length_test.dart">length_test.dart</a><br>

**isEmpty ➔ [bool](#bool)**<br>Returns true if the Map is empty, false otherwise.<br>Example: {{items.isEmpty}}
variables: {items: {}}
should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/map/properties/is_empty_test.dart">is_empty_test.dart</a><br>

**isNotEmpty ➔ [bool](#bool)**<br>Returns true if the Map is not empty, false otherwise.<br>Example: {{items.isNotEmpty}}
variables: {items: {key: value}}
should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/map/properties/is_not_empty_test.dart">is_not_empty_test.dart</a><br>

**keys ➔ [Set](#set)<dynamic>**<br>Returns the keys of a Map as a Set.<br>Example: {{items.keys}}
variables: {items: {1stKey: 1, 2ndKey: 2, 3rdKey: 3}}
should render: '{1stKey, 2ndKey, 3rdKey}'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/map/properties/keys_test.dart">keys_test.dart</a><br>

**values ➔ [List](#list)<dynamic>**<br>Returns the values of a Map as a List.<br>Example: {{items.values}}
variables: {items: {1stKey: 1, 2ndKey: 2, 3rdKey: 3}}
should render: '[1, 2, 3]'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/map/properties/values_test.dart">values_test.dart</a><br>

#### Methods
**toString() ➔ [String](#string)**<br>Returns the string representation of the object<br>Example: {{12.5.toString()}} should render: '12.5'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/dynamic/methods/to_string_test.dart">to_string_test.dart</a><br>

**get(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory Object key) ➔ dynamic**<br>Gets the value of an item in the Map using a given key. If the key does not exist, null is returned.<br>Parameter key: The key of the item in the Map that we want to get<br>Example: {{properties.get("age")}}
variables: {properties: {name: James, age: 30, city: New York}}
should render: '30'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/map/methods/get_test.dart">get_test.dart</a><br>

**clear() ➔ void**<br>Returns the Map, where all keys and values are removed<br>Example: {{items.clear()}}{{items}}
variables: {items: {1stKey: 1, 2ndKey: 2, 3rdKey: 3}}
should render: '{}'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/map/methods/clear_test.dart">clear_test.dart</a><br>

**put(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory Object key, <br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory dynamic value) ➔ void**<br>Returns the map with the added key and value pair<br>Parameter key: The key to add<br>Parameter value: The value to add<br>Example: {{items.put("3rdKey", 3)}}{{items}}
variables: {items: {1stKey: 1, 2ndKey: 2}}
should render: '{1stKey: 1, 2ndKey: 2, 3rdKey: 3}'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/map/methods/put_test.dart">put_test.dart</a><br>

**remove(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory Object key) ➔ void**<br>Returns the map with the removed key and value pair<br>Parameter key: The key to remove<br>Example: {{items.remove("1stKey")}}{{items}}
variables: {items: {1stKey: 1, 2ndKey: 2}}
should render: '{2ndKey: 2}'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/map/methods/remove_test.dart">remove_test.dart</a><br>

#### Operators
**Operator == Object ➔ Object**<br>Checks if two values are equal<br>
Example: {{5==2+3}} should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/dynamic/operators/equals_test.dart">equals_test.dart</a><br>

**Operator != Object ➔ [bool](#bool)**<br>Checks if two values are not equal<br>
Example: {{4!=2+3}} should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/dynamic/operators/not_equals_test.dart">not_equals_test.dart</a><br>

### Custom data types
You can use the data types that are packaged with Template Engine, but you can also add or replace these with your own custom made data types. This is done by creating your own TemplateEngineConfiguration or adding to it using the withAdditionalDataTypes() method

Example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/custom_data_type_test.dart">custom_data_type_test.dart</a>
