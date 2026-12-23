if exists("b:did_ftplugin_cpp")
  finish
endif
let b:did_ftplugin_cpp = 1
iabbrev <buffer> u8  uint8_t
iabbrev <buffer> u16 uint16_t
iabbrev <buffer> u32 uint32_t
iabbrev <buffer> u64 uint64_t
iabbrev <buffer> i8  int8_t
iabbrev <buffer> i16 int16_t
iabbrev <buffer> i32 int32_t
iabbrev <buffer> i64 int64_t
