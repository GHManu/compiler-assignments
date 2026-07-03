; ModuleID = './tests/ll/guarded_loops_dep.ll'
source_filename = "./tests/guarded_loops_dep.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-redhat-linux-gnu"

; Function Attrs: mustprogress noinline nounwind uwtable
define dso_local noundef i32 @_Z3funiPiS_S_(i32 noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 {
  %5 = icmp eq i32 0, 0
  br i1 %5, label %6, label %21

6:                                                ; preds = %4
  br label %7

7:                                                ; preds = %11, %6
  %.02 = phi i32 [ 0, %6 ], [ %10, %11 ]
  %8 = sext i32 %.02 to i64
  %9 = getelementptr inbounds i32, ptr %1, i64 %8
  store i32 %.02, ptr %9, align 4
  %10 = add nsw i32 %.02, 1
  br label %14

11:                                               ; preds = %14
  %12 = icmp slt i32 %10, %0
  br i1 %12, label %7, label %13, !llvm.loop !4

13:                                               ; preds = %11
  br label %21

14:                                               ; preds = %7
  %15 = sext i32 %.02 to i64
  %16 = getelementptr inbounds i32, ptr %1, i64 %15
  %17 = load i32, ptr %16, align 4
  %18 = sext i32 %.02 to i64
  %19 = getelementptr inbounds i32, ptr %2, i64 %18
  store i32 %17, ptr %19, align 4
  %20 = add nsw i32 %.02, 1
  br label %11

21:                                               ; preds = %4, %13
  %22 = icmp eq i32 0, 0
  br i1 %22, label %23, label %35

23:                                               ; preds = %21
  br label %24

24:                                               ; preds = %32, %23
  %.0 = phi i32 [ 0, %23 ], [ %31, %32 ]
  %25 = add nsw i32 %.0, 2
  %26 = sext i32 %25 to i64
  %27 = getelementptr inbounds i32, ptr %1, i64 %26
  %28 = load i32, ptr %27, align 4
  %29 = sext i32 %.0 to i64
  %30 = getelementptr inbounds i32, ptr %3, i64 %29
  store i32 %28, ptr %30, align 4
  %31 = add nsw i32 %.0, 1
  br label %32

32:                                               ; preds = %24
  %33 = icmp slt i32 %31, %0
  br i1 %33, label %24, label %34, !llvm.loop !6

34:                                               ; preds = %32
  br label %35

35:                                               ; preds = %34, %21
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
