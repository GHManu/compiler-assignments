; ModuleID = './tests/ll/guarded_loops.ll'
source_filename = "./tests/guarded_loops.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-redhat-linux-gnu"

; Function Attrs: mustprogress noinline nounwind uwtable
define dso_local noundef i32 @_Z3funi(i32 noundef %0) #0 {
  %2 = icmp eq i32 0, 0
  br i1 %2, label %3, label %10

3:                                                ; preds = %1
  br label %4

4:                                                ; preds = %7, %3
  %.01 = phi i32 [ 0, %3 ], [ %6, %7 ]
  %5 = add nsw i32 3, %.01
  %6 = add nsw i32 %.01, 1
  br label %7

7:                                                ; preds = %4
  %8 = icmp slt i32 %6, %0
  br i1 %8, label %4, label %9, !llvm.loop !4

9:                                                ; preds = %7
  br label %10

10:                                               ; preds = %9, %1
  %11 = add nsw i32 0, 20
  %12 = icmp eq i32 0, 0
  br i1 %12, label %13, label %20

13:                                               ; preds = %10
  br label %14

14:                                               ; preds = %17, %13
  %.0 = phi i32 [ 0, %13 ], [ %16, %17 ]
  %15 = mul nsw i32 %.0, 2
  %16 = add nsw i32 %.0, 1
  br label %17

17:                                               ; preds = %14
  %18 = icmp slt i32 %16, %0
  br i1 %18, label %14, label %19, !llvm.loop !6

19:                                               ; preds = %17
  br label %20

20:                                               ; preds = %19, %10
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
