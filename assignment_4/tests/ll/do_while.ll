; ModuleID = './tests/ll/do_while.ll'
source_filename = "./tests/do_while.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-redhat-linux-gnu"

; Function Attrs: mustprogress noinline nounwind uwtable
define dso_local noundef i32 @_Z3funi(i32 noundef %0) #0 {
  br label %2

2:                                                ; preds = %5, %1
  %.01 = phi i32 [ 0, %1 ], [ %4, %5 ]
  %3 = add nsw i32 3, %.01
  %4 = add nsw i32 %.01, 1
  br label %5

5:                                                ; preds = %2
  %6 = icmp slt i32 %4, %0
  br i1 %6, label %2, label %7, !llvm.loop !4

7:                                                ; preds = %5
  %8 = add nsw i32 7, %4
  br label %9

9:                                                ; preds = %12, %7
  %.0 = phi i32 [ 0, %7 ], [ %11, %12 ]
  %10 = mul nsw i32 %.0, 2
  %11 = add nsw i32 %.0, 1
  br label %12

12:                                               ; preds = %9
  %13 = icmp slt i32 %11, %0
  br i1 %13, label %9, label %14, !llvm.loop !6

14:                                               ; preds = %12
  br label %15

15:                                               ; preds = %17, %14
  %16 = add nsw i32 0, 6
  br label %17

17:                                               ; preds = %15
  %18 = mul nsw i32 %0, 2
  %19 = icmp slt i32 0, %18
  br i1 %19, label %15, label %20, !llvm.loop !7

20:                                               ; preds = %17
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
