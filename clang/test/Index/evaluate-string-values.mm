typedef const struct __CFString *CFStringRef;
#define CFSTR(S) ((CFStringRef)__builtin___CFStringMakeConstantString(S))

struct Wrapper {
  constexpr Wrapper(const char *) {}
};

Wrapper w1 = "hello";
Wrapper w2 = ("hello");
const char8_t *utf8_ptr = u8"hello" + 1;
char8_t utf8_array[] = u8"hello";
id objc = (@"hello");
CFStringRef cf = CFSTR("hello");

// RUN: c-index-test -evaluate-cursor-at=%s:8:9 \
// RUN:   -evaluate-cursor-at=%s:9:9 \
// RUN:   -evaluate-cursor-at=%s:10:16 \
// RUN:   -evaluate-cursor-at=%s:11:9 \
// RUN:   -evaluate-cursor-at=%s:12:4 \
// RUN:   -evaluate-cursor-at=%s:13:13 \
// RUN:   -target x86_64-apple-darwin -std=c++20 -Wno-string-plus-int %s | FileCheck %s
// CHECK: VarDecl=w1:{{.*}}Not Evaluatable
// CHECK: VarDecl=w2:{{.*}}Not Evaluatable
// CHECK: VarDecl=utf8_ptr:{{.*}}Kind: CString , Value: ello
// CHECK: VarDecl=utf8_array:{{.*}}Kind: CString , Value: hello
// CHECK: VarDecl=objc:{{.*}}Kind: ObjCString , Value: hello
// CHECK: VarDecl=cf:{{.*}}Kind: CFString , Value: hello
