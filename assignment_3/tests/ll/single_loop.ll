; ModuleID = './tests/ll/single_loop.ll'
source_filename = "./tests/single_loop.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-redhat-linux-gnu"

; Function Attrs: mustprogress noinline nounwind uwtable
define dso_local noundef i32 @_Z3funiii(i32 noundef %0, i32 noundef %1, i32 noundef %2) #0 {
  br label %4

4:                                                ; preds = %12, %3
  %.02 = phi i32 [ 0, %3 ], [ %.1, %12 ]
  %.01 = phi i32 [ 0, %3 ], [ %10, %12 ]
  %.0 = phi i32 [ 0, %3 ], [ %11, %12 ]
  %5 = add nsw i32 3, 1
  %6 = icmp sgt i32 %1, 10
  br i1 %6, label %7, label %9

7:                                                ; preds = %4
  %8 = add nsw i32 %1, %2
  br label %9

9:                                                ; preds = %7, %4
  %.1 = phi i32 [ %8, %7 ], [ %.02, %4 ]
  %10 = add nsw i32 %.01, %.0
  %11 = add nsw i32 %.0, 1
  br label %12

12:                                               ; preds = %9
  %13 = icmp slt i32 %11, %0
  br i1 %13, label %4, label %14, !llvm.loop !4

14:                                               ; preds = %12
  %15 = add nsw i32 %10, %.1
  ret i32 %15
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
