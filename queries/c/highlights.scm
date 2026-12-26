; Copied from grammar-grove/tree-sitter-c queries/highlights.scm at 5158eb0df7685415aba1eee4e36c1400d5b6b3c3.
; Patterns naming nodes the C++ grammar lacks are removed. The C++ queries in ../highlights.scm add to these.

(identifier) @variable

(macro_modifier) @attribute

((identifier) @constant
 (#match? @constant "^[A-Z][A-Z\\d_]*$"))

"_Generic" @keyword
"break" @keyword
"case" @keyword
"const" @keyword
"__const" @keyword
"__const__" @keyword
"continue" @keyword
"default" @keyword
"do" @keyword
"else" @keyword
"enum" @keyword
"extern" @keyword
"for" @keyword
"if" @keyword
"inline" @keyword
"return" @keyword
"sizeof" @keyword
"static" @keyword
"struct" @keyword
"switch" @keyword
"typedef" @keyword
"union" @keyword
"volatile" @keyword
"__volatile" @keyword
"while" @keyword
"goto" @keyword
"_BitInt" @keyword
"_Pragma" @keyword
"va_arg" @function

"#define" @keyword
"#elif" @keyword
"#else" @keyword
"#endif" @keyword
"#if" @keyword
"#ifdef" @keyword
"#ifndef" @keyword
"#include" @keyword
(preproc_directive) @keyword
(preproc_cplusplus_guard) @keyword

"=" @operator
"+=" @operator
"-=" @operator
"*=" @operator
"/=" @operator
"%=" @operator
"&=" @operator
"|=" @operator
"^=" @operator
"<<=" @operator
">>=" @operator

"++" @operator
"--" @operator

"+" @operator
"-" @operator
"*" @operator
"/" @operator
"%" @operator
"~" @operator
"&" @operator
"|" @operator
"^" @operator
"<<" @operator
">>" @operator

"!" @operator
"&&" @operator
"||" @operator

"==" @operator
"!=" @operator
"<" @operator
">" @operator
"<=" @operator
">=" @operator

"->" @operator

"?" @operator
":" @operator

"." @delimiter
";" @delimiter

(string_literal) @string
(system_lib_string) @string

(null) @constant
(number_literal) @number
(char_literal) @number

(field_identifier) @property
(statement_identifier) @label
(type_identifier) @type
(primitive_type) @type
(sized_type_specifier) @type

(call_expression
  function: (identifier) @function)
(call_expression
  function: (field_expression
    field: (field_identifier) @function))
(function_declarator
  declarator: (identifier) @function)
(preproc_function_def
  name: (identifier) @function.special)

(comment) @comment
