; ModuleID = './tests/ll/instr_between_loops.ll'
source_filename = "./tests/instr_between_loops.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-redhat-linux-gnu"

; Function Attrs: mustprogress noinline nounwind uwtable
define dso_local noundef i32 @_Z3funi(i32 noundef %0) #0 {
  br label %2

2:                                                ; preds = %6, %1
  %.02 = phi i32 [ 0, %1 ], [ %7, %6 ]
  %.01 = phi i32 [ 0, %1 ], [ %5, %6 ]
  %3 = icmp slt i32 %.02, %0
  br i1 %3, label %4, label %8

4:                                                ; preds = %2
  %5 = add nsw i32 %.02, 1
  br label %6

6:                                                ; preds = %4
  %7 = add nsw i32 %.02, 1
  br label %2, !llvm.loop !4

8:                                                ; preds = %2
  %9 = add nsw i32 %.01, 1
  %10 = add nsw i32 %.01, 1
  br label %11

11:                                               ; preds = %15, %8
  %.03 = phi i32 [ 0, %8 ], [ %16, %15 ]
  %.1 = phi i32 [ %10, %8 ], [ 20, %15 ]
  %12 = icmp slt i32 %.03, %0
  br i1 %12, label %13, label %17

13:                                               ; preds = %11
  %14 = add nsw i32 %.03, 2
  br label %15

15:                                               ; preds = %13
  %16 = add nsw i32 %.03, 1
  br label %11, !llvm.loop !6

17:                                               ; preds = %11
  %18 = add nsw i32 %.1, 12
  br label %19

19:                                               ; preds = %23, %17
  %.0 = phi i32 [ 0, %17 ], [ %24, %23 ]
  %20 = icmp slt i32 %.0, %0
  br i1 %20, label %21, label %25

21:                                               ; preds = %19
  %22 = sdiv i32 10, 2
  br label %23

23:                                               ; preds = %21
  %24 = add nsw i32 %.0, 1
  br label %19, !llvm.loop !7

25:                                               ; preds = %19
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
!7 = distinct !{!7, !5}
