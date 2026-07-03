; ModuleID = './tests/ll/test_dep_neg.ll'
source_filename = "./tests/test_dep_neg.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-redhat-linux-gnu"

; Function Attrs: mustprogress noinline nounwind uwtable
define dso_local void @_Z17test_positive_depPiS_i(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 {
  br label %4

4:                                                ; preds = %11, %3
  %.01 = phi i64 [ 0, %3 ], [ %12, %11 ]
  %5 = sext i32 %2 to i64
  %6 = icmp slt i64 %.01, %5
  br i1 %6, label %7, label %13

7:                                                ; preds = %4
  %8 = mul nsw i64 %.01, 2
  %9 = trunc i64 %8 to i32
  %10 = getelementptr inbounds i32, ptr %0, i64 %.01
  store i32 %9, ptr %10, align 4
  br label %11

11:                                               ; preds = %7
  %12 = add nsw i64 %.01, 1
  br label %4, !llvm.loop !4

13:                                               ; preds = %4
  br label %14

14:                                               ; preds = %23, %13
  %.0 = phi i64 [ 0, %13 ], [ %24, %23 ]
  %15 = sext i32 %2 to i64
  %16 = icmp slt i64 %.0, %15
  br i1 %16, label %17, label %25

17:                                               ; preds = %14
  %18 = add nsw i64 %.0, 1
  %19 = getelementptr inbounds i32, ptr %0, i64 %18
  %20 = load i32, ptr %19, align 4
  %21 = add nsw i32 %20, 1
  %22 = getelementptr inbounds i32, ptr %1, i64 %.0
  store i32 %21, ptr %22, align 4
  br label %23

23:                                               ; preds = %17
  %24 = add nsw i64 %.0, 1
  br label %14, !llvm.loop !6

25:                                               ; preds = %14
  ret void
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
