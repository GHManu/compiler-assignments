; ModuleID = './tests/ll/nested_loop.ll'
source_filename = "./tests/nested_loop.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-redhat-linux-gnu"

; Function Attrs: mustprogress noinline nounwind uwtable
define dso_local void @_Z3funii(i32 noundef %0, i32 noundef %1) #0 {
  br label %3

3:                                                ; preds = %23, %2
  %.01 = phi i32 [ 0, %2 ], [ %24, %23 ]
  %4 = icmp slt i32 %.01, %0
  br i1 %4, label %5, label %25

5:                                                ; preds = %3
  %6 = add nsw i32 3, 4
  %7 = icmp sle i32 %6, 10
  br i1 %7, label %8, label %10

8:                                                ; preds = %5
  %9 = add nsw i32 2, %6
  br label %11

10:                                               ; preds = %5
  br label %11

11:                                               ; preds = %10, %8
  %.02 = phi i32 [ %9, %8 ], [ 3, %10 ]
  br label %12

12:                                               ; preds = %18, %11
  %.0 = phi i32 [ 0, %11 ], [ %19, %18 ]
  %13 = icmp slt i32 %.0, %1
  br i1 %13, label %14, label %20

14:                                               ; preds = %12
  %15 = add nsw i32 %6, 3
  %16 = add nsw i32 %.01, %15
  %17 = add nsw i32 %.0, 2
  br label %18

18:                                               ; preds = %14
  %19 = add nsw i32 %.0, 1
  br label %12, !llvm.loop !4

20:                                               ; preds = %12
  %21 = add nsw i32 %6, 1
  %22 = add nsw i32 %.02, 2
  br label %23

23:                                               ; preds = %20
  %24 = add nsw i32 %.01, 1
  br label %3, !llvm.loop !6

25:                                               ; preds = %3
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
