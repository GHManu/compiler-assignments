; ModuleID = './tests/ll/strength_reduction.ll'
source_filename = "./tests/strength_reduction.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-redhat-linux-gnu"

; Function Attrs: mustprogress noinline nounwind uwtable
define dso_local noundef i32 @_Z3funii(i32 noundef %0, i32 noundef %1) #0 {
  %3 = sdiv i32 %0, 4
  %4 = mul nsw i32 %0, 8
  %5 = mul nsw i32 %1, 9
  %6 = mul nsw i32 %0, 18
  %7 = mul nsw i32 %1, 6
  %8 = add nsw i32 %0, %1
  %9 = sdiv i32 %8, 4
  %10 = sdiv i32 %0, -8
  %11 = mul nsw i32 %0, 40
  %12 = mul nsw i32 %1, 56
  %13 = mul nsw i32 %0, -1
  %14 = mul nsw i32 %1, -4
  %15 = srem i32 %1, 8
  %16 = srem i32 %1, 4
  %17 = sub nsw i32 0, %0
  %18 = srem i32 %17, 8
  %19 = mul nsw i32 %14, -24
  ret i32 %19
}

attributes #0 = { mustprogress noinline nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }

!llvm.module.flags = !{!0, !1, !2}
!llvm.ident = !{!3}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 7, !"uwtable", i32 2}
!2 = !{i32 7, !"frame-pointer", i32 2}
!3 = !{!"clang version 19.1.7 (Fedora 19.1.7-18.fc44)"}
