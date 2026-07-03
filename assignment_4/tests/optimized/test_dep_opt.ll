; ModuleID = './tests/ll/test_dep.ll'
source_filename = "./tests/test_dep.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-redhat-linux-gnu"

; Function Attrs: mustprogress noinline nounwind uwtable
define dso_local noundef i32 @_Z3funiPi(i32 noundef %0, ptr noundef %1) #0 {
  br label %3

3:                                                ; preds = %8, %2
  %.03 = phi i64 [ 0, %2 ], [ %9, %8 ]
  %.02 = phi i32 [ 10, %2 ], [ %7, %8 ]
  %4 = sext i32 %0 to i64
  %5 = icmp slt i64 %.03, %4
  br i1 %5, label %6, label %10

6:                                                ; preds = %3
  %7 = trunc i64 %.03 to i32
  br label %8

8:                                                ; preds = %6
  %9 = add nsw i64 %.03, 1
  br label %3, !llvm.loop !4

10:                                               ; preds = %3
  br label %11

11:                                               ; preds = %17, %10
  %.01 = phi i64 [ 0, %10 ], [ %18, %17 ]
  %12 = sext i32 %0 to i64
  %13 = icmp slt i64 %.01, %12
  br i1 %13, label %14, label %19

14:                                               ; preds = %11
  %15 = mul nsw i32 %.02, 2
  %16 = getelementptr inbounds i32, ptr %1, i64 %.01
  store i32 %15, ptr %16, align 4
  br label %17

17:                                               ; preds = %14
  %18 = add nsw i64 %.01, 1
  br label %11, !llvm.loop !6

19:                                               ; preds = %11
  br label %20

20:                                               ; preds = %28, %19
  %.0 = phi i64 [ 0, %19 ], [ %29, %28 ]
  %21 = sext i32 %0 to i64
  %22 = icmp slt i64 %.0, %21
  br i1 %22, label %23, label %30

23:                                               ; preds = %20
  %24 = add nsw i64 %.0, 2
  %25 = getelementptr inbounds i32, ptr %1, i64 %24
  %26 = load i32, ptr %25, align 4
  %27 = add nsw i32 %26, 3
  br label %28

28:                                               ; preds = %23
  %29 = add nsw i64 %.0, 1
  br label %20, !llvm.loop !7

30:                                               ; preds = %20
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
