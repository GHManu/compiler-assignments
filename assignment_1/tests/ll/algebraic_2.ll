; ModuleID = './tests/ll/algebraic_2.ll'
source_filename = "./tests/algebraic_2.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-redhat-linux-gnu"

; Function Attrs: mustprogress noinline nounwind uwtable
define dso_local noundef i32 @_Z25test_algebraic_identitiesii(i32 noundef %0, i32 noundef %1) #0 {
  %3 = add nsw i32 %0, 0
  %4 = sub nsw i32 %0, 0
  %5 = shl i32 %0, 0
  %6 = ashr i32 %0, 0
  %7 = mul nsw i32 %0, 1
  %8 = sdiv i32 %0, 1
  %9 = and i32 %0, -1
  %10 = or i32 %0, 0
  %11 = xor i32 %0, 0
  %12 = sub nsw i32 %0, %0
  %13 = sdiv i32 %0, %0
  %14 = and i32 %0, %0
  %15 = or i32 %0, %0
  %16 = xor i32 %0, %0
  %17 = srem i32 %0, %0
  %18 = srem i32 %0, 1
  %19 = mul nsw i32 %0, 0
  %20 = mul nsw i32 0, %1
  %21 = add nsw i32 %20, %3
  %22 = add nsw i32 %21, %13
  ret i32 %22
}

attributes #0 = { mustprogress noinline nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }

!llvm.module.flags = !{!0, !1, !2}
!llvm.ident = !{!3}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 7, !"uwtable", i32 2}
!2 = !{i32 7, !"frame-pointer", i32 2}
!3 = !{!"clang version 19.1.7 (Fedora 19.1.7-18.fc44)"}
