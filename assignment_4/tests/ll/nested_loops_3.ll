; ModuleID = './tests/ll/nested_loops_3.ll'
source_filename = "./tests/nested_loops_3.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-redhat-linux-gnu"

; Function Attrs: mustprogress noinline nounwind uwtable
define dso_local noundef i32 @_Z3funii(i32 noundef %0, i32 noundef %1) #0 {
  br label %3

3:                                                ; preds = %19, %2
  %.01 = phi i32 [ 0, %2 ], [ %18, %19 ]
  br label %4

4:                                                ; preds = %8, %3
  %.02 = phi i32 [ 0, %3 ], [ %9, %8 ]
  %5 = icmp slt i32 %.02, %0
  br i1 %5, label %6, label %10

6:                                                ; preds = %4
  %7 = add nsw i32 %.01, %.02
  br label %8

8:                                                ; preds = %6
  %9 = add nsw i32 %.02, 1
  br label %4, !llvm.loop !4

10:                                               ; preds = %4
  br label %11

11:                                               ; preds = %15, %10
  %.0 = phi i32 [ 0, %10 ], [ %16, %15 ]
  %12 = icmp slt i32 %.0, %0
  br i1 %12, label %13, label %17

13:                                               ; preds = %11
  %14 = sub nsw i32 %.01, %.0
  br label %15

15:                                               ; preds = %13
  %16 = add nsw i32 %.0, 1
  br label %11, !llvm.loop !6

17:                                               ; preds = %11
  %18 = add nsw i32 %.01, 1
  br label %19

19:                                               ; preds = %17
  %20 = icmp slt i32 %18, %0
  br i1 %20, label %3, label %21, !llvm.loop !7

21:                                               ; preds = %19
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
!7 = distinct !{!7, !5}
