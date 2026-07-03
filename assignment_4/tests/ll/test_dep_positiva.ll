; ModuleID = './tests/ll/test_dep_positiva.ll'
source_filename = "./tests/test_dep_positiva.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-redhat-linux-gnu"

; Function Attrs: mustprogress noinline nounwind uwtable
define dso_local void @_Z17test_negative_depPiS_i(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 {
  br label %4

4:                                                ; preds = %10, %3
  %.01 = phi i64 [ 0, %3 ], [ %11, %10 ]
  %5 = sext i32 %2 to i64
  %6 = icmp slt i64 %.01, %5
  br i1 %6, label %7, label %12

7:                                                ; preds = %4
  %8 = add nsw i64 %.01, 1
  %9 = getelementptr inbounds i32, ptr %0, i64 %8
  store i32 6, ptr %9, align 4
  br label %10

10:                                               ; preds = %7
  %11 = add nsw i64 %.01, 1
  br label %4, !llvm.loop !4

12:                                               ; preds = %4
  br label %13

13:                                               ; preds = %21, %12
  %.0 = phi i64 [ 0, %12 ], [ %22, %21 ]
  %14 = sext i32 %2 to i64
  %15 = icmp slt i64 %.0, %14
  br i1 %15, label %16, label %23

16:                                               ; preds = %13
  %17 = getelementptr inbounds i32, ptr %0, i64 %.0
  %18 = load i32, ptr %17, align 4
  %19 = add nsw i32 %18, 1
  %20 = getelementptr inbounds i32, ptr %1, i64 %.0
  store i32 %19, ptr %20, align 4
  br label %21

21:                                               ; preds = %16
  %22 = add nsw i64 %.0, 1
  br label %13, !llvm.loop !6

23:                                               ; preds = %13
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
