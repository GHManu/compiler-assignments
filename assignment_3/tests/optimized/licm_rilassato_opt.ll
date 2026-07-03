; ModuleID = './tests/ll/licm_rilassato.ll'
source_filename = "./tests/licm_rilassato.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-redhat-linux-gnu"

; Function Attrs: mustprogress noinline nounwind uwtable
define dso_local noundef i32 @_Z3funii(i32 noundef %0, i32 noundef %1) #0 {
  %3 = icmp eq i32 %0, 2
  br label %4

4:                                                ; preds = %13, %2
  %.0 = phi i32 [ 0, %2 ], [ %14, %13 ]
  %5 = icmp slt i32 %.0, %0
  br i1 %5, label %6, label %15

6:                                                ; preds = %4
  br i1 %3, label %7, label %9

7:                                                ; preds = %6
  %8 = add nsw i32 %0, 1
  br label %11

9:                                                ; preds = %6
  %10 = add nsw i32 %0, 2
  br label %11

11:                                               ; preds = %9, %7
  %.01 = phi i32 [ %8, %7 ], [ %10, %9 ]
  %12 = add nsw i32 %.01, 1
  br label %13

13:                                               ; preds = %11
  %14 = add nsw i32 %.0, 1
  br label %4, !llvm.loop !4

15:                                               ; preds = %4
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
