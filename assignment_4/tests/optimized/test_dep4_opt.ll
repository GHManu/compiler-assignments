; ModuleID = './tests/ll/test_dep4.ll'
source_filename = "./tests/test_dep4.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-redhat-linux-gnu"

; Function Attrs: mustprogress noinline nounwind uwtable
define dso_local noundef i32 @_Z3funii(i32 noundef %0, i32 noundef %1) #0 {
  %3 = zext i32 %0 to i64
  %4 = call ptr @llvm.stacksave.p0()
  %5 = alloca i32, i64 %3, align 16
  br label %6

6:                                                ; preds = %11, %2
  %.01 = phi i32 [ 0, %2 ], [ %12, %11 ]
  %7 = icmp slt i32 %.01, %0
  br i1 %7, label %8, label %17

8:                                                ; preds = %6
  %9 = sext i32 %.01 to i64
  %10 = getelementptr inbounds i32, ptr %5, i64 %9
  store i32 3, ptr %10, align 4
  br label %13

11:                                               ; preds = %13
  %12 = add nsw i32 %.01, 1
  br label %6, !llvm.loop !4

13:                                               ; preds = %8
  %14 = add nsw i32 %.01, 1
  %15 = sext i32 %14 to i64
  %16 = getelementptr inbounds i32, ptr %5, i64 %15
  store i32 5, ptr %16, align 4
  br label %11

17:                                               ; preds = %6
  call void @llvm.stackrestore.p0(ptr %4)
  ret i32 0
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare ptr @llvm.stacksave.p0() #1

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.stackrestore.p0(ptr) #1

attributes #0 = { mustprogress noinline nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }

!llvm.module.flags = !{!0, !1, !2}
!llvm.ident = !{!3}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 7, !"uwtable", i32 2}
!2 = !{i32 7, !"frame-pointer", i32 2}
!3 = !{!"clang version 19.1.7 (Fedora 19.1.7-18.fc44)"}
!4 = distinct !{!4, !5}
!5 = !{!"llvm.loop.mustprogress"}
