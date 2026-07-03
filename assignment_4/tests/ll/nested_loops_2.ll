; ModuleID = './tests/ll/nested_loops_2.ll'
source_filename = "./tests/nested_loops_2.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-redhat-linux-gnu"

; Function Attrs: mustprogress noinline nounwind uwtable
define dso_local noundef i32 @_Z3funii(i32 noundef %0, i32 noundef %1) #0 {
  br label %3

3:                                                ; preds = %20, %2
  %.05 = phi i32 [ 0, %2 ], [ %21, %20 ]
  %.03 = phi i32 [ 0, %2 ], [ %.14, %20 ]
  %.02 = phi i32 [ 0, %2 ], [ %.1, %20 ]
  %4 = icmp slt i32 %.05, %0
  br i1 %4, label %5, label %22

5:                                                ; preds = %3
  br label %6

6:                                                ; preds = %10, %5
  %.1 = phi i32 [ %.02, %5 ], [ %9, %10 ]
  %.01 = phi i32 [ 0, %5 ], [ %11, %10 ]
  %7 = icmp slt i32 %.01, %1
  br i1 %7, label %8, label %12

8:                                                ; preds = %6
  %9 = add nsw i32 %.01, %.05
  br label %10

10:                                               ; preds = %8
  %11 = add nsw i32 %.01, 1
  br label %6, !llvm.loop !4

12:                                               ; preds = %6
  br label %13

13:                                               ; preds = %17, %12
  %.14 = phi i32 [ %.03, %12 ], [ %16, %17 ]
  %.0 = phi i32 [ 0, %12 ], [ %18, %17 ]
  %14 = icmp slt i32 %.0, %1
  br i1 %14, label %15, label %19

15:                                               ; preds = %13
  %16 = mul nsw i32 %.0, %.05
  br label %17

17:                                               ; preds = %15
  %18 = add nsw i32 %.0, 1
  br label %13, !llvm.loop !6

19:                                               ; preds = %13
  br label %20

20:                                               ; preds = %19
  %21 = add nsw i32 %.05, 1
  br label %3, !llvm.loop !7

22:                                               ; preds = %3
  %23 = add nsw i32 %.02, %.03
  ret i32 %23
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
