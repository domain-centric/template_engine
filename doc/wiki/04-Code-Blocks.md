[//]: # (This file was generated from: doc/template/doc/wiki/04-Code-Blocks.md.template using the documentation_builder package)
Templates that are processed by [template_engine](https://pub.dev/packages/template_engine) are made out of different blocks:
* Text blocks: static template text that is not a code block
* Code blocks:
  * statement blocks: perform an action
  * expression blocks: produce a value

A code block:
* Starts with some bracket and/or character combination, e.g.: {{
* Followed by statement or expression syntax
* Ends with some closing bracket and/or character combination, e.g.: }}
### Code block delimiters
By default the [template_engine](https://pub.dev/packages/template_engine) code blocks start with {{ and end with }} 
brackets, just like the popular template engines 
[Mustache](https://mustache.github.io/) and 
[Handlebars](https://handlebarsjs.com).

You can also define alternative code block delimiters in the [template_engine](https://pub.dev/packages/template_engine) 
constructor grammar parameter. See Grammar.codeBlockDelimiter

It is recommended to use a start and end combination that is not used 
elsewhere in your templates, e.g.: Do not use < > as code block start and end 
if your template contains HTML or XML

When a statement block or an expression block that calls a void-returning function or method is the only non-whitespace content on its line, its indentation and line ending are omitted from rendered output. Inline statement blocks and expression blocks preserve surrounding whitespace.
## Statements
A statement is a code block (or a combination of code blocks with text blocks between them) that performs an action. 
Examples are: 
* if statements
* for statements
* variable assignments
* etc... 
### Comment statement
A comment statement is a placeholder for comments for developers. A comment statement is ignored during rendering.
```
{{ // This is a comment }}
```
Comments start with `//` and continue until the end of the line. For multiline comments, you can use multiple lines starting with `//`.
Example: {{ // This is a comment }} should render: Nothing
Example: {{  // This is a<br>      multiline comment }} should render: Nothing
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/statement/comment_statement_test.dart">comment_statement_test.dart</a>
### Variable assignment statement
Assign a value to a variable.
```
{{ variableName = expression }}
```
variableName is the name of the variable to assign to (must be a valid identifier)
= is the assignment operator
expression is any valid expression (see expression grammar) and any supported data type

Example: {{ name = "World" }} should render: Nothing
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/statement/assignment_statement_test.dart">assignment_statement_test.dart</a>
### If statement
Conditionally render content using `if`, optional `else`, and `endif`.
```
{{ if condition }}Text and/or statement blocks that render if condition is true.{{ else }}Text and/or statement blocks that render if condition is false.{{ endif }}
```
{{if ... }} starts the if statement
condition is any boolean expression (see expression grammar)
{{else}} is optional (fallback section)
{{endif}} closes the if statement

Example: {{ if user.isActive }}Active{{ else }}Inactive{{ endif }}
variables: {user: {isActive: false}}
should render: 'Inactive'
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/statement/if_statement_test.dart">if_statement_test.dart</a>
### For loop statement
A numeric for loop using `for` and `next`.
```
{{ for i = 1 to 10 }}...{{ next i }}
```
Loop from start to end (inclusive). The loop variable is available inside the loop body and optionally checked on the matching `next`.
Example: {{ for i = 1 to 3 }}{{ i }}{{ next i }} should render: '123'
Example: {{ for i = 7 to 4 }}{{ i }}{{ next i }} should render: '7654'
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/statement/for_statement_test.dart">for_statement_test.dart</a>
### For each loop statement
Iterate over an iterable or collection using `for each` and `next <variable>`.
```
{{ for each item in items }}...{{ next item }}
```
Iterate over each value in the provided iterable or collection. The loop variable is available inside the loop body and the closing `next` must use the same variable name.
Example: {{ for each item in items }}{{ item }}{{ next item }}
variables: {items: [A, B, C]}
should render: 'ABC'
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/statement/for_each_statement_test.dart">for_each_statement_test.dart</a>
### While loop statement
Loop while a condition is true using `while ... do` and `endwhile`.
```
{{ while condition do }}...{{ endwhile }}
```
Evaluate condition before each loop iteration. Continue looping while the condition is truthy. Terminate the loop with `endwhile`.
Example: {{ count = 0 }}{{ while count < 3 do }}{{ count = count + 1 }}{{ count }}{{ endwhile }} should render: '123'
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/statement/while_statement_test.dart">while_statement_test.dart</a>

### Custom statements
The [template_engine](https://pub.dev/packages/template_engine) comes with its own statements 
(see next paragraphs). 
Statements are pluggable, which means that you can 
remove/change or add your own statement syntax. 
See <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/statement/custom_statement_test.dart">custom_statement_test.dart</a>

## Expressions
An expression is something that produces a value. 
Examples are: 
* variables
* constants
* function calls
* data type literals (e.g. numbers, strings, lists, maps)
  * property access
  * method calls
  * operators
* or a combination of all of the above

Expressions can be used:
* inside statements (e.g. the condition of an if statement or the value of an assignment statement)
* as an expression code block, e.g. {{ sin(pi) }}

You can define your own expression grammar or modify or add tot the standard [template_engine](https://pub.dev/packages/template_engine) grammar.
* <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/custom_data_type_test.dart">custom_data_type_test.dart</a>
  * <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/custom_property_test.dart">custom_property_test.dart</a>
  * <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/custom_method_test.dart">custom_method_test.dart</a>
  * <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/custom_operator_test.dart">custom_operator_test.dart</a>
* <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/constant/custom_constant_test.dart">custom_constant_test.dart</a>
* <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/function/custom_function_test.dart">custom_function_test.dart</a>
