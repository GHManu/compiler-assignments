; ModuleID = './tests/ll/test_dep2.ll'
source_filename = "./tests/test_dep2.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-redhat-linux-gnu"

; Function Attrs: mustprogress noinline nounwind uwtable
define dso_local noundef i32 @_Z3funiPi(i32 noundef %0, ptr noundef %1) #0 {
  br label %3

3:                                                ; preds = %6, %2
  %.03 = phi i32 [ 0, %2 ], [ %7, %6 ]
  %.02 = phi i32 [ 10, %2 ], [ %.03, %6 ]
  %4 = icmp slt i32 %.03, %0
  br i1 %4, label %5, label %8

5:                                                ; preds = %3
  br label %6

6:                                                ; preds = %5
  %7 = add nsw i32 %.03, 1
  br label %3, !llvm.loop !4

8:                                                ; preds = %3
  br label %9

9:                                                ; preds = %16, %8
  %.01 = phi i32 [ 0, %8 ], [ %17, %16 ]
  %10 = icmp slt i32 %.01, %0
  br i1 %10, label %11, label %18

11:                                               ; preds = %9
  %12 = add nsw i32 %.01, %.02
  %13 = mul nsw i32 %12, 2
  %14 = sext i32 %.01 to i64
  %15 = getelementptr inbounds i32, ptr %1, i64 %14
  store i32 %13, ptr %15, align 4
  br label %16

16:                                               ; preds = %11
  %17 = add nsw i32 %.01, 1
  br label %9, !llvm.loop !6

18:                                               ; preds = %9
  br label %19

19:                                               ; preds = %26, %18
  %.0 = phi i32 [ 0, %18 ], [ %27, %26 ]
  %20 = icmp slt i32 %.0, %0
  br i1 %20, label %21, label %28

21:                                               ; preds = %19
  %22 = sub nsw i32 %.0, 1
  %23 = sext i32 %22 to i64
  %24 = getelementptr inbounds i32, ptr %1, i64 %23
  %25 = load i32, ptr %24, align 4
  br label %26

26:                                               ; preds = %21
  %27 = add nsw i32 %.0, 1
  br label %19, !llvm.loop !7

28:                                               ; preds = %19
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
