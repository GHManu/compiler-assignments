; ModuleID = './tests/ll/guarded_loops_dep.ll'
source_filename = "./tests/guarded_loops_dep.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-redhat-linux-gnu"

; Function Attrs: mustprogress noinline nounwind uwtable
define dso_local noundef i32 @_Z3funiPiS_S_(i32 noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 {
  %5 = icmp eq i32 0, 0
  br i1 %5, label %6, label %14

6:                                                ; preds = %4
  br label %7

7:                                                ; preds = %11, %6
  %.02 = phi i32 [ 0, %6 ], [ %10, %11 ]
  %8 = sext i32 %.02 to i64
  %9 = getelementptr inbounds i32, ptr %1, i64 %8
  store i32 %.02, ptr %9, align 4
  %10 = add nsw i32 %.02, 1
  br label %11

11:                                               ; preds = %7
  %12 = icmp slt i32 %10, %0
  br i1 %12, label %7, label %13, !llvm.loop !4

13:                                               ; preds = %11
  br label %14

14:                                               ; preds = %13, %4
  %15 = icmp eq i32 0, 0
  br i1 %15, label %16, label %27

16:                                               ; preds = %14
  br label %17

17:                                               ; preds = %24, %16
  %.01 = phi i32 [ 0, %16 ], [ %23, %24 ]
  %18 = sext i32 %.01 to i64
  %19 = getelementptr inbounds i32, ptr %1, i64 %18
  %20 = load i32, ptr %19, align 4
  %21 = sext i32 %.01 to i64
  %22 = getelementptr inbounds i32, ptr %2, i64 %21
  store i32 %20, ptr %22, align 4
  %23 = add nsw i32 %.01, 1
  br label %24

24:                                               ; preds = %17
  %25 = icmp slt i32 %23, %0
  br i1 %25, label %17, label %26, !llvm.loop !6

26:                                               ; preds = %24
  br label %27

27:                                               ; preds = %26, %14
  %28 = icmp eq i32 0, 0
  br i1 %28, label %29, label %41

29:                                               ; preds = %27
  br label %30

30:                                               ; preds = %38, %29
  %.0 = phi i32 [ 0, %29 ], [ %37, %38 ]
  %31 = add nsw i32 %.0, 2
  %32 = sext i32 %31 to i64
  %33 = getelementptr inbounds i32, ptr %1, i64 %32
  %34 = load i32, ptr %33, align 4
  %35 = sext i32 %.0 to i64
  %36 = getelementptr inbounds i32, ptr %3, i64 %35
  store i32 %34, ptr %36, align 4
  %37 = add nsw i32 %.0, 1
  br label %38

38:                                               ; preds = %30
  %39 = icmp slt i32 %37, %0
  br i1 %39, label %30, label %40, !llvm.loop !7

40:                                               ; preds = %38
  br label %41

41:                                               ; preds = %40, %27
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
