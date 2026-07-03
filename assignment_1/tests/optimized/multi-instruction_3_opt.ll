; ModuleID = './tests/ll/multi-instruction_3.ll'
source_filename = "./tests/multi-instruction_3.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-redhat-linux-gnu"

; Function Attrs: mustprogress noinline nounwind uwtable
define dso_local noundef i32 @_Z3funi(i32 noundef %0) #0 {
  %2 = and i32 %0, 5
  %3 = and i32 %2, 5
  %4 = or i32 %0, 5
  %5 = or i32 %4, 5
  %6 = xor i32 %0, 5
  %7 = xor i32 %6, 5
  %8 = and i32 %0, 8
  %9 = and i32 %8, 5
  %10 = and i32 %9, 2
  %11 = xor i32 %0, 3
  %12 = xor i32 %11, 7
  %13 = xor i32 %12, 4
  %14 = add nsw i32 %10, %13
  ret i32 %14
}

attributes #0 = { mustprogress noinline nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }

!llvm.module.flags = !{!0, !1, !2}
!llvm.ident = !{!3}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 7, !"uwtable", i32 2}
!2 = !{i32 7, !"frame-pointer", i32 2}
!3 = !{!"clang version 19.1.7 (Fedora 19.1.7-18.fc44)"}
