; ModuleID = './tests/ll/nested_loop.ll'
source_filename = "./tests/nested_loop.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-redhat-linux-gnu"

; Function Attrs: mustprogress noinline nounwind uwtable
define dso_local void @_Z3funii(i32 noundef %0, i32 noundef %1) #0 {
  %3 = add nsw i32 3, 4
  %4 = icmp sle i32 %3, 10
  %5 = add nsw i32 %3, 1
  %6 = add nsw i32 %3, 3
  br label %7

7:                                                ; preds = %23, %2
  %.01 = phi i32 [ 0, %2 ], [ %24, %23 ]
  %8 = icmp slt i32 %.01, %0
  br i1 %8, label %9, label %25

9:                                                ; preds = %7
  br i1 %4, label %10, label %12

10:                                               ; preds = %9
  %11 = add nsw i32 2, %3
  br label %13

12:                                               ; preds = %9
  br label %13

13:                                               ; preds = %12, %10
  %.02 = phi i32 [ %11, %10 ], [ 3, %12 ]
  %14 = add nsw i32 %.01, %6
  br label %15

15:                                               ; preds = %19, %13
  %.0 = phi i32 [ 0, %13 ], [ %20, %19 ]
  %16 = icmp slt i32 %.0, %1
  br i1 %16, label %17, label %21

17:                                               ; preds = %15
  %18 = add nsw i32 %.0, 2
  br label %19

19:                                               ; preds = %17
  %20 = add nsw i32 %.0, 1
  br label %15, !llvm.loop !4

21:                                               ; preds = %15
  %22 = add nsw i32 %.02, 2
  br label %23

23:                                               ; preds = %21
  %24 = add nsw i32 %.01, 1
  br label %7, !llvm.loop !6

25:                                               ; preds = %7
  ret void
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
