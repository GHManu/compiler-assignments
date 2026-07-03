; ModuleID = './tests/ll/outer_loops.ll'
source_filename = "./tests/outer_loops.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-redhat-linux-gnu"

; Function Attrs: mustprogress noinline nounwind uwtable
define dso_local noundef i32 @_Z3funi(i32 noundef %0) #0 {
  br label %2

2:                                                ; preds = %6, %1
  %.01 = phi i32 [ 0, %1 ], [ %7, %6 ]
  %3 = icmp slt i32 %.01, %0
  br i1 %3, label %4, label %12

4:                                                ; preds = %2
  %5 = add nsw i32 %.01, 1
  br label %8

6:                                                ; preds = %10
  %7 = add nsw i32 %.01, 1
  br label %2, !llvm.loop !4

8:                                                ; preds = %4
  %9 = add nsw i32 %.01, 2
  br label %10

10:                                               ; preds = %8
  %11 = sdiv i32 %.01, 2
  br label %6

12:                                               ; preds = %2
  ret i32 0
}

attributes #0 = { mustprogress noinline nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }

!llvm.module.flags = !{!0, !1, !2}
!llvm.ident = !{!3}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 7, !"uwtable", i32 2}
!2 = !{i32 7, !"frame-pointer", i32 2}
!3 = !{!"clang version 19.1.7 (Fedora 19.1.7-18.fc44)"}
!4 = distinct !{!4, !5}
!5 = !{!"llvm.loop.mustprogress"}
