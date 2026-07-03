; ModuleID = './tests/ll/test_dep_loop_ruotati.ll'
source_filename = "./tests/test_dep_loop_ruotati.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-redhat-linux-gnu"

; Function Attrs: mustprogress noinline nounwind uwtable
define dso_local noundef i32 @_Z3funii(i32 noundef %0, i32 noundef %1) #0 {
  %3 = alloca [100 x i32], align 16
  %4 = icmp sgt i32 %0, 0
  br i1 %4, label %5, label %14

5:                                                ; preds = %2
  br label %6

6:                                                ; preds = %11, %5
  %.01 = phi i32 [ 0, %5 ], [ %10, %11 ]
  %7 = add nsw i32 %.01, 1
  %8 = sext i32 %7 to i64
  %9 = getelementptr inbounds [100 x i32], ptr %3, i64 0, i64 %8
  store i32 4, ptr %9, align 4
  %10 = add nsw i32 %.01, 1
  br label %11

11:                                               ; preds = %6
  %12 = icmp slt i32 %10, %0
  br i1 %12, label %6, label %13, !llvm.loop !4

13:                                               ; preds = %11
  br label %14

14:                                               ; preds = %13, %2
  %15 = icmp sgt i32 %0, 0
  br i1 %15, label %16, label %26

16:                                               ; preds = %14
  br label %17

17:                                               ; preds = %23, %16
  %.0 = phi i32 [ 0, %16 ], [ %22, %23 ]
  %18 = sext i32 %.0 to i64
  %19 = getelementptr inbounds [100 x i32], ptr %3, i64 0, i64 %18
  %20 = load i32, ptr %19, align 4
  %21 = add nsw i32 %20, 1
  %22 = add nsw i32 %.0, 1
  br label %23

23:                                               ; preds = %17
  %24 = icmp slt i32 %22, %0
  br i1 %24, label %17, label %25, !llvm.loop !6

25:                                               ; preds = %23
  br label %26

26:                                               ; preds = %25, %14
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
