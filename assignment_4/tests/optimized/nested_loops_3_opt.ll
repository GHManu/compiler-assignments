; ModuleID = './tests/ll/nested_loops_3.ll'
source_filename = "./tests/nested_loops_3.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-redhat-linux-gnu"

; Function Attrs: mustprogress noinline nounwind uwtable
define dso_local noundef i32 @_Z3funii(i32 noundef %0, i32 noundef %1) #0 {
  br label %3

3:                                                ; preds = %14, %2
  %.01 = phi i32 [ 0, %2 ], [ %13, %14 ]
  br label %4

4:                                                ; preds = %8, %3
  %.02 = phi i32 [ 0, %3 ], [ %9, %8 ]
  %5 = icmp slt i32 %.02, %0
  br i1 %5, label %6, label %12

6:                                                ; preds = %4
  %7 = add nsw i32 %.01, %.02
  br label %10

8:                                                ; preds = %10
  %9 = add nsw i32 %.02, 1
  br label %4, !llvm.loop !4

10:                                               ; preds = %6
  %11 = sub nsw i32 %.01, %.02
  br label %8

12:                                               ; preds = %4
  %13 = add nsw i32 %.01, 1
  br label %14

14:                                               ; preds = %12
  %15 = icmp slt i32 %13, %0
  br i1 %15, label %3, label %16, !llvm.loop !6

16:                                               ; preds = %14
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
!6 = distinct !{!6, !5}
