; ModuleID = './tests/ll/guarded_loops.ll'
source_filename = "./tests/guarded_loops.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-redhat-linux-gnu"

; Function Attrs: mustprogress noinline nounwind uwtable
define dso_local noundef i32 @_Z3funi(i32 noundef %0) #0 {
  %2 = icmp eq i32 0, 0
  %3 = add nsw i32 0, 20
  %4 = icmp eq i32 0, 0
  br i1 %2, label %5, label %15

5:                                                ; preds = %1
  br label %6

6:                                                ; preds = %9, %5
  %.01 = phi i32 [ 0, %5 ], [ %8, %9 ]
  %7 = add nsw i32 3, %.01
  %8 = add nsw i32 %.01, 1
  br label %12

9:                                                ; preds = %12
  %10 = icmp slt i32 %8, %0
  br i1 %10, label %6, label %11, !llvm.loop !4

11:                                               ; preds = %9
  br label %15

12:                                               ; preds = %6
  %13 = mul nsw i32 %.01, 2
  %14 = add nsw i32 %.01, 1
  br label %9

15:                                               ; preds = %1, %11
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
