; C++ 标准关键字（tree-sitter-cpp 原生支持）
[
  "if"
  "else"
  "for"
  "while"
  "do"
  "switch"
  "case"
  "default"
  "break"
  "continue"
  "return"
  "struct"
  "class"
  "enum"
  "typedef"
  "static"
  "const"
  "constexpr"
  "using"
  "namespace"
  "template"
  "typename"
  "sizeof"
  "static_assert"
  "throw"
  "try"
  "catch"
  "noexcept"
  "export"
  "extern"
  "inline"
  "mutable"
  "union"
  "public"
  "private"
  "protected"
  "explicit"
  "friend"
  "virtual"
  "decltype"
  "alignof"
  "alignas"
  "nullptr"
] @keyword

; this 关键字
((identifier) @keyword
  (#match? @keyword "^this$"))

; C++ 替代运算符标记
[
  "and"
  "or"
  "not"
  "xor"
] @keyword

; 布尔和空值常量
(true) @constant
(false) @constant

; C++ / MSL 内建类型
(primitive_type) @type

; MSL 函数类型限定符
((identifier) @keyword.function
  (#match? @keyword.function "^(kernel|vertex|fragment|mesh)$"))
((type_identifier) @keyword.function
  (#match? @keyword.function "^(kernel|vertex|fragment|mesh)$"))

; MSL 宏限定符
((identifier) @keyword
  (#match? @keyword "^(METAL_FUNC|METAL_CONST|CONSTANT|DEVICE|THREAD)$"))
((type_identifier) @keyword
  (#match? @keyword "^(METAL_FUNC|METAL_CONST|CONSTANT|DEVICE|THREAD)$"))

; MSL 特有关键字（非 C++ 关键字，在 AST 中为 identifier）
((identifier) @keyword
  (#match? @keyword "^(address_of|mesh_grid_properties)$"))
((type_identifier) @keyword
  (#match? @keyword "^(address_of|mesh_grid_properties)$"))

; 关键字回退：tree-sitter-cpp 在 MSL 模板/地址空间上下文中的 error recovery
; 会将 template/typename/typedef/static/return 等解析为 identifier 而非 keyword
((identifier) @keyword
  (#match? @keyword "^(template|typename|typedef|static|return)$"))

; C++ 类型转换关键字
((identifier) @keyword
  (#match? @keyword "^(static_cast|const_cast|dynamic_cast|reinterpret_cast)$"))

; MSL 地址空间和访问限定符
((identifier) @type.qualifier
  (#match? @type.qualifier "^(device|constant|threadgroup|thread|ray_data|object_data|threadgroup_imageblock|read_only|write_only|read_write)$"))
((type_identifier) @type.qualifier
  (#match? @type.qualifier "^(device|constant|threadgroup|thread|ray_data|object_data|threadgroup_imageblock|read_only|write_only|read_write)$"))

; MSL 插值限定符
((identifier) @type.qualifier
  (#match? @type.qualifier "^(flat|linear|center|centroid|sample|perspective|perspective_center|perspective_centroid|perspective_sample|raster_center|raster_centroid|raster_sample)$"))
((type_identifier) @type.qualifier
  (#match? @type.qualifier "^(flat|linear|center|centroid|sample|perspective|perspective_center|perspective_centroid|perspective_sample|raster_center|raster_centroid|raster_sample)$"))

; MSL 其他限定符
((identifier) @type.qualifier
  (#match? @type.qualifier "^(uniform|buffer|fbfetch)$"))
((type_identifier) @type.qualifier
  (#match? @type.qualifier "^(uniform|buffer|fbfetch)$"))

; MSL 特有类型 + C/C++ 定宽整数类型
((type_identifier) @type
  (#match? @type "^(half|bfloat|uint|ushort|uchar|ulong|size_t|ptrdiff_t|sampler|texture1d|texture1d_array|texture2d|texture2d_array|texture3d|texturecube|texturecube_array|texture2d_ms|texture2d_ms_array|depth2d|depth2d_array|depthcube|depthcube_array|depth2d_ms|depth2d_ms_array|texture_buffer|intersection_query|intersection_result|acceleration_structure|visible_function_table|intersection_function_table|imageblock|threadgroup_imageblock|color|int8_t|int16_t|int32_t|int64_t|uint8_t|uint16_t|uint32_t|uint64_t|int_fast8_t|int_fast16_t|int_fast32_t|int_fast64_t|uint_fast8_t|uint_fast16_t|uint_fast32_t|uint_fast64_t|int_least8_t|int_least16_t|int_least32_t|int_least64_t|uint_least8_t|uint_least16_t|uint_least32_t|uint_least64_t|intmax_t|uintmax_t|intptr_t|uintptr_t|atomic_int|atomic_uint|atomic_bool|array|vec|mat|simdgroup_matrix|simd_vote|quad_vote|interpolant)$"))
; identifier 回退（tree-sitter-cpp 在 MSL 上下文中常将类型解析为 identifier）
((identifier) @type
  (#match? @type "^(half|bfloat|uint|ushort|uchar|ulong|size_t|ptrdiff_t|sampler|texture1d|texture1d_array|texture2d|texture2d_array|texture3d|texturecube|texturecube_array|texture2d_ms|texture2d_ms_array|depth2d|depth2d_array|depthcube|depthcube_array|depth2d_ms|depth2d_ms_array|texture_buffer|intersection_query|intersection_result|acceleration_structure|visible_function_table|intersection_function_table|imageblock|color|int8_t|int16_t|int32_t|int64_t|uint8_t|uint16_t|uint32_t|uint64_t|int_fast8_t|int_fast16_t|int_fast32_t|int_fast64_t|uint_fast8_t|uint_fast16_t|uint_fast32_t|uint_fast64_t|int_least8_t|int_least16_t|int_least32_t|int_least64_t|uint_least8_t|uint_least16_t|uint_least32_t|uint_least64_t|intmax_t|uintmax_t|intptr_t|uintptr_t|atomic_int|atomic_uint|atomic_bool|array|vec|mat|simdgroup_matrix|simd_vote|quad_vote|interpolant)$"))

; MSL 向量类型
((type_identifier) @type
  (#match? @type "^(float|half|int|uint|short|ushort|char|uchar|bool|bfloat|long|ulong|double)[234]$"))
((identifier) @type
  (#match? @type "^(float|half|int|uint|short|ushort|char|uchar|bool|bfloat|long|ulong|double)[234]$"))

; MSL 矩阵类型
((type_identifier) @type
  (#match? @type "^(float|half)[234]x[234]$"))
((identifier) @type
  (#match? @type "^(float|half)[234]x[234]$"))

; MSL packed 向量类型
((type_identifier) @type
  (#match? @type "^(packed_char|packed_uchar|packed_short|packed_ushort|packed_int|packed_uint|packed_half|packed_bfloat|packed_float|packed_long)[234]$"))
((identifier) @type
  (#match? @type "^(packed_char|packed_uchar|packed_short|packed_ushort|packed_int|packed_uint|packed_half|packed_bfloat|packed_float|packed_long)[234]$"))

; MSL packed 类型别名
((type_identifier) @type
  (#match? @type "^(packed_vec|packed_bool)$"))
((identifier) @type
  (#match? @type "^(packed_vec|packed_bool)$"))

; C++ 基本类型回退（device const float* 等上下文中 tree-sitter-cpp 可能解析为 type_identifier）
((type_identifier) @type
  (#match? @type "^(float|double|int|short|long|char|bool|void|signed|unsigned|half|bfloat)$"))
; identifier 回退（MSL 限定符前缀导致解析器混乱时，基本类型降级为 identifier）
((identifier) @type
  (#match? @type "^(float|double|int|short|long|char|bool|void|signed|unsigned|half|bfloat)$"))

; catch-all: 用户自定义类型标识符（struct/class/enum 名、模板类型参数等）
; 必须放在最后，让前面更具体的 regex 模式优先匹配
((type_identifier) @type)

; 属性
(attribute) @attribute

; 函数声明
(function_declarator
  declarator: (identifier) @function)

; operator 关键字
(operator_name) @keyword

; 成员访问（v.x, color.r 等）
(field_identifier) @property

; 函数调用（含模板函数调用、限定名调用）
(call_expression
  function: (identifier) @function)
(call_expression
  function: (template_function
    name: (identifier) @function))
(call_expression
  function: (qualified_identifier
    name: (identifier) @function))

; 宏调用名回退（tree-sitter-cpp 模板括号歧义导致 integral_const_binop(<, operator<)
; 和 bfloat_compop(>, operator>) 等无法被识别为 call_expression）
((identifier) @function
  (#match? @function "^(integral_const_binop|bfloat_compop|bfloat_binop)$"))

; 注释
(comment) @comment

; 字符串
(string_literal) @string

; 数字
(number_literal) @number

; 系统库路径
(system_lib_string) @string

; 预处理指令（仅保留单行指令，避免块级节点导致大块粉色）
(preproc_include) @keyword
(preproc_call) @keyword

; 宏定义名（仅捕获宏名，不捕获整个宏体避免大块粉色）
(preproc_function_def
  name: (identifier) @function)
(preproc_def
  name: (identifier) @function)
(preproc_defined) @keyword

; 运算符
[
  "+"
  "-"
  "*"
  "/"
  "%"
  "="
  "=="
  "!="
  "<"
  ">"
  "<="
  ">="
  "&&"
  "||"
  "!"
  "&"
  "|"
  "^"
  "~"
  "<<"
  ">>"
  "+="
  "-="
  "*="
  "/="
  "%="
  "&="
  "|="
  "^="
  "<<="
  ">>="
  "++"
  "--"
  "->"
] @operator

; 分隔符
";" @punctuation.delimiter
"," @punctuation.delimiter
"." @punctuation.delimiter
