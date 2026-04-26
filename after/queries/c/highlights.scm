; extends

; =========================
; Funções conhecidas de C
; =========================

((identifier) @function.builtin
  (#any-of? @function.builtin
    "printf"
    "scanf"
    "fprintf"
    "sprintf"
    "snprintf"
    "puts"
    "putchar"
    "getchar"
    "fgets"
    "fputs"
    "malloc"
    "calloc"
    "realloc"
    "free"
    "memcpy"
    "memset"
    "strlen"
    "strcmp"
    "strncmp"
    "strcpy"
    "strncpy"
    "strcat"
    "strncat"
    "fopen"
    "fclose"
    "fread"
    "fwrite"
    "exit"
    "abort"
  ))

; =========================
; Conceal com ícones
; precisa de conceallevel=2
; =========================

((identifier) @printf_icon
  (#eq? @printf_icon "printf")
  (#set! conceal "󰍡"))

((identifier) @scanf_icon
  (#eq? @scanf_icon "scanf")
  (#set! conceal "󰥻"))

((identifier) @malloc_icon
  (#eq? @malloc_icon "malloc")
  (#set! conceal "󰆼"))

((identifier) @calloc_icon
  (#eq? @calloc_icon "calloc")
  (#set! conceal "󰆼"))

((identifier) @realloc_icon
  (#eq? @realloc_icon "realloc")
  (#set! conceal "󰆼"))

((identifier) @free_icon
  (#eq? @free_icon "free")
  (#set! conceal "󰩹"))

((identifier) @strlen_icon
  (#eq? @strlen_icon "strlen")
  (#set! conceal "󰉿"))

((identifier) @strcmp_icon
  (#eq? @strcmp_icon "strcmp")
  (#set! conceal "󰦨"))

((identifier) @memcpy_icon
  (#eq? @memcpy_icon "memcpy")
  (#set! conceal "󰆏"))

((identifier) @memset_icon
  (#eq? @memset_icon "memset")
  (#set! conceal "󰝤"))

((identifier) @fopen_icon
  (#eq? @fopen_icon "fopen")
  (#set! conceal "󰈞"))

((identifier) @fclose_icon
  (#eq? @fclose_icon "fclose")
  (#set! conceal "󰈔"))

((identifier) @exit_icon
  (#eq? @exit_icon "exit")
  (#set! conceal "󰩈"))

; =========================
; Constantes comuns
; =========================

((identifier) @constant.builtin
  (#any-of? @constant.builtin
    "NULL"
    "EOF"
    "stdin"
    "stdout"
    "stderr"
  ))

((identifier) @null_icon
  (#eq? @null_icon "NULL")
  (#set! conceal "∅"))

((identifier) @eof_icon
  (#eq? @eof_icon "EOF")
  (#set! conceal "␄"))

; =========================
; Tipos comuns
; =========================

((type_identifier) @type.builtin
  (#any-of? @type.builtin
    "size_t"
    "FILE"
    "uint8_t"
    "uint16_t"
    "uint32_t"
    "uint64_t"
    "int8_t"
    "int16_t"
    "int32_t"
    "int64_t"
  ))

((type_identifier) @file_type_icon
  (#eq? @file_type_icon "FILE")
  (#set! conceal "󰈙"))

((type_identifier) @size_t_icon
  (#eq? @size_t_icon "size_t")
  (#set! conceal "𝑛"))
