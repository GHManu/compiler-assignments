; ModuleID = './tests/ll/condition_eq.ll'
source_filename = "./tests/condition_eq.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-redhat-linux-gnu"

; Function Attrs: mustprogress noinline nounwind uwtable
define dso_local noundef i32 @_Z3funPiS_l(ptr noundef %0, ptr noundef %1, i64 noundef %2) #0 {
  %4 = icmp slt i64 0, %2
  br i1 %4, label %5, label %13

5:                                                ; preds = %3
  br label %6

6:                                                ; preds = %10, %5
  %.0 = phi i64 [ 0, %5 ], [ %9, %10 ]
  %7 = trunc i64 %.0 to i32
  %8 = getelementptr inbounds i32, ptr %0, i64 %.0
  store i32 %7, ptr %8, align 4
  %9 = add nsw i64 %.0, 1
  br label %10

10:                                               ; preds = %6
  %11 = icmp slt i64 %9, 5
  br i1 %11, label %6, label %12, !llvm.loop !4

12:                                               ; preds = %10
  br label %13

13:                                               ; preds = %12, %3
  %14 = icmp sgt i64 %2, 0
  br i1 %14, label %15, label %25

15:                                               ; preds = %13
  br label %16

16:                                               ; preds = %22, %15
  %.1 = phi i64 [ 0, %15 ], [ %21, %22 ]
  %17 = getelementptr inbounds i32, ptr %0, i64 %.1
  %18 = load i32, ptr %17, align 4
  %19 = add nsw i32 %18, 1
  %20 = getelementptr inbounds i32, ptr %1, i64 %.1
  store i32 %19, ptr %20, align 4
  %21 = add nsw i64 %.1, 1
  br label %22

22:                                               ; preds = %16
  %23 = icmp slt i64 %21, 5
  br i1 %23, label %16, label %24, !llvm.loop !6

24:                                               ; preds = %22
  br label %25

25:                                               ; preds = %24, %13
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
