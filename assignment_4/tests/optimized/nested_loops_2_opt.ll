; ModuleID = './tests/ll/nested_loops_2.ll'
source_filename = "./tests/nested_loops_2.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-redhat-linux-gnu"

; Function Attrs: mustprogress noinline nounwind uwtable
define dso_local noundef i32 @_Z3funii(i32 noundef %0, i32 noundef %1) #0 {
  br label %3

3:                                                ; preds = %15, %2
  %.05 = phi i32 [ 0, %2 ], [ %16, %15 ]
  %.03 = phi i32 [ 0, %2 ], [ %.14, %15 ]
  %.02 = phi i32 [ 0, %2 ], [ %.1, %15 ]
  %4 = icmp slt i32 %.05, %0
  br i1 %4, label %5, label %17

5:                                                ; preds = %3
  br label %6

6:                                                ; preds = %10, %5
  %.1 = phi i32 [ %.02, %5 ], [ %9, %10 ]
  %.01 = phi i32 [ 0, %5 ], [ %11, %10 ]
  %.14 = phi i32 [ %.03, %5 ], [ %13, %10 ]
  %7 = icmp slt i32 %.01, %1
  br i1 %7, label %8, label %14

8:                                                ; preds = %6
  %9 = add nsw i32 %.01, %.05
  br label %12

10:                                               ; preds = %12
  %11 = add nsw i32 %.01, 1
  br label %6, !llvm.loop !4

12:                                               ; preds = %8
  %13 = mul nsw i32 %.01, %.05
  br label %10

14:                                               ; preds = %6
  br label %15

15:                                               ; preds = %14
  %16 = add nsw i32 %.05, 1
  br label %3, !llvm.loop !6

17:                                               ; preds = %3
  %18 = add nsw i32 %.02, %.03
  ret i32 %18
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
