; ModuleID = './tests/ll/nested_loops.ll'
source_filename = "./tests/nested_loops.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-redhat-linux-gnu"

; Function Attrs: mustprogress noinline nounwind uwtable
define dso_local noundef i32 @_Z3funii(i32 noundef %0, i32 noundef %1) #0 {
  br label %3

3:                                                ; preds = %13, %2
  %.05 = phi i32 [ 0, %2 ], [ %14, %13 ]
  %.02 = phi i32 [ 0, %2 ], [ %.1, %13 ]
  %4 = icmp slt i32 %.05, %0
  br i1 %4, label %5, label %15

5:                                                ; preds = %3
  br label %6

6:                                                ; preds = %10, %5
  %.06 = phi i32 [ 0, %5 ], [ %11, %10 ]
  %.1 = phi i32 [ %.02, %5 ], [ %9, %10 ]
  %7 = icmp slt i32 %.06, %1
  br i1 %7, label %8, label %12

8:                                                ; preds = %6
  %9 = add nsw i32 %.06, %.05
  br label %10

10:                                               ; preds = %8
  %11 = add nsw i32 %.06, 1
  br label %6, !llvm.loop !4

12:                                               ; preds = %6
  br label %13

13:                                               ; preds = %12
  %14 = add nsw i32 %.05, 1
  br label %3, !llvm.loop !6

15:                                               ; preds = %3
  br label %16

16:                                               ; preds = %26, %15
  %.03 = phi i32 [ 0, %15 ], [ %.14, %26 ]
  %.01 = phi i32 [ 0, %15 ], [ %27, %26 ]
  %17 = icmp slt i32 %.01, %0
  br i1 %17, label %18, label %28

18:                                               ; preds = %16
  br label %19

19:                                               ; preds = %23, %18
  %.14 = phi i32 [ %.03, %18 ], [ %22, %23 ]
  %.0 = phi i32 [ 0, %18 ], [ %24, %23 ]
  %20 = icmp slt i32 %.0, %1
  br i1 %20, label %21, label %25

21:                                               ; preds = %19
  %22 = mul nsw i32 %.0, %.01
  br label %23

23:                                               ; preds = %21
  %24 = add nsw i32 %.0, 1
  br label %19, !llvm.loop !7

25:                                               ; preds = %19
  br label %26

26:                                               ; preds = %25
  %27 = add nsw i32 %.01, 1
  br label %16, !llvm.loop !8

28:                                               ; preds = %16
  %29 = add nsw i32 %.02, %.03
  ret i32 %29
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
!8 = distinct !{!8, !5}
