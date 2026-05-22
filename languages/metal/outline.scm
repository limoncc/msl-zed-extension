; 函数定义
(function_definition
  declarator: (function_declarator
    declarator: (identifier) @name)) @item

; 结构体
(struct_specifier
  name: (type_identifier) @name) @item

; 枚举
(enum_specifier
  name: (type_identifier) @name) @item
