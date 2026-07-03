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
  br label %7

5:                                                ; preds = %7
  %6 = icmp slt i32 %4, %0
  br i1 %6, label %2, label %10, !llvm.loop !4

7:                                                ; preds = %2
  %8 = mul nsw i32 %.01, 2
  %9 = add nsw i32 %.01, 1
  br label %5

10:                                               ; preds = %5
  %11 = add nsw i32 7, %4
  br label %12

12:                                               ; preds = %.split, %10
  %13 = add nsw i32 0, 6
  br label %14

14:                                               ; preds = %12
  %15 = mul nsw i32 %0, 2
  %16 = icmp slt i32 0, %15
  br label %.split

.split:                                           ; preds = %14
  br i1 %16, label %12, label %17, !llvm.loop !6

17:                                               ; preds = %.split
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
