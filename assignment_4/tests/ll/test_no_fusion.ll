; ModuleID = './tests/ll/test_no_fusion.ll'
source_filename = "./tests/test_no_fusion.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-redhat-linux-gnu"

; Function Attrs: mustprogress noinline nounwind uwtable
define dso_local noundef i32 @_Z3funii(i32 noundef %0, i32 noundef %1) #0 {
  %3 = alloca [100 x i32], align 16
  br label %4

4:                                                ; preds = %9, %2
  %.01 = phi i64 [ 0, %2 ], [ %10, %9 ]
  %5 = sext i32 %0 to i64
  %6 = icmp slt i64 %.01, %5
  br i1 %6, label %7, label %11

7:                                                ; preds = %4
  %8 = getelementptr inbounds [100 x i32], ptr %3, i64 0, i64 %.01
  store i32 3, ptr %8, align 4
  br label %9

9:                                                ; preds = %7
  %10 = add nsw i64 %.01, 1
  br label %4, !llvm.loop !4

11:                                               ; preds = %4
  br label %12

12:                                               ; preds = %20, %11
  %.0 = phi i64 [ 0, %11 ], [ %21, %20 ]
  %13 = sext i32 %0 to i64
  %14 = icmp slt i64 %.0, %13
  br i1 %14, label %15, label %22

15:                                               ; preds = %12
  %16 = add nsw i64 %.0, 1
  %17 = getelementptr inbounds [100 x i32], ptr %3, i64 0, i64 %16
  %18 = load i32, ptr %17, align 4
  %19 = add nsw i32 %18, 1
  br label %20

20:                                               ; preds = %15
  %21 = add nsw i64 %.0, 1
  br label %12, !llvm.loop !6

22:                                               ; preds = %12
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
