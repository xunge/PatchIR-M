; ModuleID = '/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-_sqju4vp/src/programs/prog_util.c'
source_filename = "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-_sqju4vp/src/programs/prog_util.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%struct.__va_list_tag = type { i32, i32, ptr, ptr }
%struct.timeval = type { i64, i64 }
%struct.file_stream = type { i32, ptr, i8, ptr, ptr, i64 }

@.str = private unnamed_addr constant [14 x i8] c"Out of memory\00", align 1, !dbg !0
@.str.1 = private unnamed_addr constant [15 x i8] c"standard input\00", align 1, !dbg !7
@.str.2 = private unnamed_addr constant [26 x i8] c"Can't open %s for reading\00", align 1, !dbg !12
@.str.3 = private unnamed_addr constant [16 x i8] c"standard output\00", align 1, !dbg !17
@.str.4 = private unnamed_addr constant [26 x i8] c"Can't open %s for writing\00", align 1, !dbg !22
@.str.5 = private unnamed_addr constant [39 x i8] c"%s already exists; use -f to overwrite\00", align 1, !dbg !24
@stderr = external local_unnamed_addr global ptr, align 8
@.str.6 = private unnamed_addr constant [41 x i8] c"%s: %s already exists; overwrite? (y/n) \00", align 1, !dbg !29
@program_invocation_name = local_unnamed_addr global ptr null, align 8, !dbg !34
@.str.7 = private unnamed_addr constant [17 x i8] c"Not overwriting.\00", align 1, !dbg !48
@.str.8 = private unnamed_addr constant [20 x i8] c"Unable to delete %s\00", align 1, !dbg !53
@.str.9 = private unnamed_addr constant [48 x i8] c"%s is too large to be processed by this program\00", align 1, !dbg !58
@.str.10 = private unnamed_addr constant [29 x i8] c"Unable to map %s into memory\00", align 1, !dbg !63
@.str.11 = private unnamed_addr constant [22 x i8] c"Error reading from %s\00", align 1, !dbg !68
@.str.12 = private unnamed_addr constant [20 x i8] c"Error writing to %s\00", align 1, !dbg !73
@.str.13 = private unnamed_addr constant [17 x i8] c"Error closing %s\00", align 1, !dbg !75
@.str.14 = private unnamed_addr constant [1 x i8] zeroinitializer, align 1, !dbg !77
@.str.15 = private unnamed_addr constant [77 x i8] c"Invalid compression level: \22%c%s\22.  Must be an integer in the range [1, 12].\00", align 1, !dbg !82
@.str.16 = private unnamed_addr constant [56 x i8] c"Unable to allocate compressor with compression level %d\00", align 1, !dbg !87
@.str.17 = private unnamed_addr constant [32 x i8] c"Unable to allocate decompressor\00", align 1, !dbg !92
@.str.18 = private unnamed_addr constant [5 x i8] c"%s: \00", align 1, !dbg !97
@.str.19 = private unnamed_addr constant [6 x i8] c": %s\0A\00", align 1, !dbg !102
@stdin = external local_unnamed_addr global ptr, align 8

; Function Attrs: nofree nounwind uwtable
define void @msg(ptr nocapture noundef readonly %0, ...) local_unnamed_addr #0 !dbg !121 {
  %2 = alloca [1 x %struct.__va_list_tag], align 16, !DIAssignID !138
  call void @llvm.dbg.assign(metadata i1 undef, metadata !126, metadata !DIExpression(), metadata !138, metadata ptr %2, metadata !DIExpression()), !dbg !139
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !125, metadata !DIExpression()), !dbg !139
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %2) #18, !dbg !140
  call void @llvm.va_start(ptr nonnull %2), !dbg !141
  call void @llvm.dbg.value(metadata ptr %0, metadata !142, metadata !DIExpression()), !dbg !153
  call void @llvm.dbg.value(metadata i1 false, metadata !149, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !153
  call void @llvm.dbg.value(metadata ptr %2, metadata !150, metadata !DIExpression()), !dbg !153
  %3 = tail call ptr @__errno_location() #19, !dbg !155
  %4 = load i32, ptr %3, align 4, !dbg !155, !tbaa !156
  call void @llvm.dbg.value(metadata i32 %4, metadata !151, metadata !DIExpression()), !dbg !153
  %5 = load ptr, ptr @stderr, align 8, !dbg !160, !tbaa !161
  %6 = load ptr, ptr @program_invocation_name, align 8, !dbg !163, !tbaa !161
  %7 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %5, ptr noundef nonnull @.str.18, ptr noundef %6) #20, !dbg !164
  %8 = load ptr, ptr @stderr, align 8, !dbg !165, !tbaa !161
  %9 = call i32 @vfprintf(ptr noundef %8, ptr noundef %0, ptr noundef nonnull %2) #20, !dbg !166
  %10 = load ptr, ptr @stderr, align 8, !dbg !167, !tbaa !161
  %11 = call i32 @fputc(i32 10, ptr %10), !dbg !169
  store i32 %4, ptr %3, align 4, !dbg !170, !tbaa !156
  call void @llvm.va_end(ptr nonnull %2), !dbg !171
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %2) #18, !dbg !172
  ret void, !dbg !172
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start(ptr) #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end(ptr) #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: nounwind uwtable
define void @msg_errno(ptr nocapture noundef readonly %0, ...) local_unnamed_addr #3 !dbg !173 {
  %2 = alloca [1 x %struct.__va_list_tag], align 16, !DIAssignID !177
  call void @llvm.dbg.assign(metadata i1 undef, metadata !176, metadata !DIExpression(), metadata !177, metadata ptr %2, metadata !DIExpression()), !dbg !178
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !175, metadata !DIExpression()), !dbg !178
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %2) #18, !dbg !179
  call void @llvm.va_start(ptr nonnull %2), !dbg !180
  call void @llvm.dbg.value(metadata ptr %0, metadata !142, metadata !DIExpression()), !dbg !181
  call void @llvm.dbg.value(metadata i1 true, metadata !149, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !181
  call void @llvm.dbg.value(metadata ptr %2, metadata !150, metadata !DIExpression()), !dbg !181
  %3 = tail call ptr @__errno_location() #19, !dbg !183
  %4 = load i32, ptr %3, align 4, !dbg !183, !tbaa !156
  call void @llvm.dbg.value(metadata i32 %4, metadata !151, metadata !DIExpression()), !dbg !181
  %5 = load ptr, ptr @stderr, align 8, !dbg !184, !tbaa !161
  %6 = load ptr, ptr @program_invocation_name, align 8, !dbg !185, !tbaa !161
  %7 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %5, ptr noundef nonnull @.str.18, ptr noundef %6) #20, !dbg !186
  %8 = load ptr, ptr @stderr, align 8, !dbg !187, !tbaa !161
  %9 = call i32 @vfprintf(ptr noundef %8, ptr noundef %0, ptr noundef nonnull %2) #20, !dbg !188
  %10 = load ptr, ptr @stderr, align 8, !dbg !189, !tbaa !161
  %11 = call ptr @strerror(i32 noundef %4) #18, !dbg !190
  %12 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %10, ptr noundef nonnull @.str.19, ptr noundef %11) #20, !dbg !191
  store i32 %4, ptr %3, align 4, !dbg !192, !tbaa !156
  call void @llvm.va_end(ptr nonnull %2), !dbg !193
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %2) #18, !dbg !194
  ret void, !dbg !194
}

; Function Attrs: nofree nounwind uwtable
define noundef ptr @xmalloc(i64 noundef %0) local_unnamed_addr #0 !dbg !195 {
  tail call void @llvm.dbg.value(metadata i64 %0, metadata !201, metadata !DIExpression()), !dbg !203
  %2 = tail call noalias ptr @malloc(i64 noundef %0) #21, !dbg !204
  tail call void @llvm.dbg.value(metadata ptr %2, metadata !202, metadata !DIExpression()), !dbg !203
  %3 = icmp eq ptr %2, null, !dbg !205
  %4 = icmp eq i64 %0, 0
  %5 = and i1 %4, %3, !dbg !207
  br i1 %5, label %6, label %8, !dbg !207

6:                                                ; preds = %1
  %7 = tail call noalias dereferenceable_or_null(1) ptr @malloc(i64 noundef 1) #21, !dbg !208
  tail call void @llvm.dbg.value(metadata ptr %7, metadata !202, metadata !DIExpression()), !dbg !203
  br label %8, !dbg !209

8:                                                ; preds = %6, %1
  %9 = phi ptr [ %7, %6 ], [ %2, %1 ], !dbg !203
  tail call void @llvm.dbg.value(metadata ptr %9, metadata !202, metadata !DIExpression()), !dbg !203
  %10 = icmp eq ptr %9, null, !dbg !210
  br i1 %10, label %11, label %12, !dbg !212

11:                                               ; preds = %8
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str), !dbg !213
  br label %12, !dbg !213

12:                                               ; preds = %11, %8
  ret ptr %9, !dbg !214
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare !dbg !215 noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #4

; Function Attrs: nofree nounwind uwtable
define i64 @timer_ticks() local_unnamed_addr #0 !dbg !217 {
  %1 = alloca %struct.timeval, align 8, !DIAssignID !230
  call void @llvm.dbg.assign(metadata i1 undef, metadata !221, metadata !DIExpression(), metadata !230, metadata ptr %1, metadata !DIExpression()), !dbg !231
  call void @llvm.lifetime.start.p0(i64 16, ptr nonnull %1) #18, !dbg !232
  %2 = call i32 @gettimeofday(ptr noundef nonnull %1, ptr noundef null) #18, !dbg !233
  %3 = load i64, ptr %1, align 8, !dbg !234, !tbaa !235
  %4 = mul i64 %3, 1000000, !dbg !238
  %5 = getelementptr inbounds %struct.timeval, ptr %1, i64 0, i32 1, !dbg !239
  %6 = load i64, ptr %5, align 8, !dbg !239, !tbaa !240
  %7 = add i64 %4, %6, !dbg !241
  call void @llvm.lifetime.end.p0(i64 16, ptr nonnull %1) #18, !dbg !242
  ret i64 %7, !dbg !243
}

; Function Attrs: nofree nounwind
declare !dbg !244 noundef i32 @gettimeofday(ptr nocapture noundef, ptr nocapture noundef) local_unnamed_addr #5

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define noundef i64 @timer_ticks_to_ms(i64 noundef %0) local_unnamed_addr #6 !dbg !251 {
  tail call void @llvm.dbg.value(metadata i64 %0, metadata !255, metadata !DIExpression()), !dbg !256
  %2 = mul i64 %0, 1000, !dbg !257
  %3 = udiv i64 %2, 1000000, !dbg !258
  ret i64 %3, !dbg !259
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define noundef i64 @timer_MB_per_s(i64 noundef %0, i64 noundef %1) local_unnamed_addr #6 !dbg !260 {
  tail call void @llvm.dbg.value(metadata i64 %0, metadata !264, metadata !DIExpression()), !dbg !266
  tail call void @llvm.dbg.value(metadata i64 %1, metadata !265, metadata !DIExpression()), !dbg !266
  %3 = mul i64 %0, 1000000, !dbg !267
  %4 = udiv i64 %3, %1, !dbg !268
  %5 = udiv i64 %4, 1000000, !dbg !269
  ret i64 %5, !dbg !270
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read) uwtable
define ptr @get_filename(ptr noundef readonly %0) local_unnamed_addr #7 !dbg !271 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !275, metadata !DIExpression()), !dbg !277
  %2 = tail call ptr @strrchr(ptr noundef nonnull dereferenceable(1) %0, i32 noundef 47) #22, !dbg !278
  tail call void @llvm.dbg.value(metadata ptr %2, metadata !276, metadata !DIExpression()), !dbg !277
  %3 = icmp eq ptr %2, null, !dbg !279
  %4 = getelementptr inbounds i8, ptr %2, i64 1, !dbg !281
  %5 = select i1 %3, ptr %0, ptr %4, !dbg !281
  ret ptr %5, !dbg !282
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare !dbg !283 ptr @strrchr(ptr noundef, i32 noundef) local_unnamed_addr #8

; Function Attrs: nounwind uwtable
define noundef i32 @xopen_for_read(ptr noundef readonly %0, i1 noundef zeroext %1, ptr nocapture noundef %2) local_unnamed_addr #3 !dbg !288 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !302, metadata !DIExpression()), !dbg !305
  tail call void @llvm.dbg.value(metadata i1 %1, metadata !303, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !305
  tail call void @llvm.dbg.value(metadata ptr %2, metadata !304, metadata !DIExpression()), !dbg !305
  %4 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 4, !dbg !306
  store ptr null, ptr %4, align 8, !dbg !307, !tbaa !308
  %5 = icmp eq ptr %0, null, !dbg !311
  %6 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 2, !dbg !305
  br i1 %5, label %7, label %9, !dbg !313

7:                                                ; preds = %3
  store i8 1, ptr %6, align 8, !dbg !314, !tbaa !316
  %8 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 1, !dbg !317
  store ptr @.str.1, ptr %8, align 8, !dbg !318, !tbaa !319
  store i32 0, ptr %2, align 8, !dbg !320, !tbaa !321
  br label %35, !dbg !322

9:                                                ; preds = %3
  store i8 0, ptr %6, align 8, !dbg !323, !tbaa !316
  call void @llvm.dbg.value(metadata ptr %0, metadata !324, metadata !DIExpression()), !dbg !331
  %10 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #22, !dbg !333
  call void @llvm.dbg.value(metadata i64 %10, metadata !329, metadata !DIExpression()), !dbg !331
  %11 = add i64 %10, 3, !dbg !334
  call void @llvm.dbg.value(metadata i64 %11, metadata !201, metadata !DIExpression()), !dbg !335
  %12 = tail call noalias ptr @malloc(i64 noundef %11) #21, !dbg !337
  call void @llvm.dbg.value(metadata ptr %12, metadata !202, metadata !DIExpression()), !dbg !335
  %13 = icmp eq ptr %12, null, !dbg !338
  %14 = icmp eq i64 %11, 0
  %15 = and i1 %14, %13, !dbg !339
  br i1 %15, label %16, label %18, !dbg !339

16:                                               ; preds = %9
  %17 = tail call noalias dereferenceable_or_null(1) ptr @malloc(i64 noundef 1) #21, !dbg !340
  call void @llvm.dbg.value(metadata ptr %17, metadata !202, metadata !DIExpression()), !dbg !335
  br label %18, !dbg !341

18:                                               ; preds = %16, %9
  %19 = phi ptr [ %17, %16 ], [ %12, %9 ], !dbg !335
  call void @llvm.dbg.value(metadata ptr %19, metadata !202, metadata !DIExpression()), !dbg !335
  %20 = icmp eq ptr %19, null, !dbg !342
  br i1 %20, label %21, label %23, !dbg !343

21:                                               ; preds = %18
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str), !dbg !344
  call void @llvm.dbg.value(metadata ptr %19, metadata !330, metadata !DIExpression()), !dbg !331
  %22 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 1, !dbg !345
  store ptr null, ptr %22, align 8, !dbg !346, !tbaa !319
  br label %35, !dbg !347

23:                                               ; preds = %18
  call void @llvm.dbg.value(metadata ptr %19, metadata !330, metadata !DIExpression()), !dbg !331
  store i8 34, ptr %19, align 1, !dbg !348, !tbaa !349
  %24 = getelementptr inbounds i8, ptr %19, i64 1, !dbg !350
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %24, ptr nonnull align 1 %0, i64 %10, i1 false), !dbg !351
  %25 = getelementptr i8, ptr %19, i64 %10, !dbg !352
  %26 = getelementptr i8, ptr %25, i64 1, !dbg !352
  store i8 34, ptr %26, align 1, !dbg !353, !tbaa !349
  %27 = getelementptr i8, ptr %25, i64 2, !dbg !354
  store i8 0, ptr %27, align 1, !dbg !355, !tbaa !349
  %28 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 1, !dbg !345
  store ptr %19, ptr %28, align 8, !dbg !346, !tbaa !319
  %29 = select i1 %1, i32 2304, i32 133376, !dbg !356
  %30 = tail call i32 (ptr, i32, ...) @open64(ptr noundef nonnull %0, i32 noundef %29) #18, !dbg !357
  store i32 %30, ptr %2, align 8, !dbg !358, !tbaa !321
  %31 = icmp slt i32 %30, 0, !dbg !359
  br i1 %31, label %32, label %35, !dbg !361

32:                                               ; preds = %23
  %33 = load ptr, ptr %28, align 8, !dbg !362, !tbaa !319
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.2, ptr noundef %33), !dbg !364
  %34 = load ptr, ptr %28, align 8, !dbg !365, !tbaa !319
  tail call void @free(ptr noundef %34) #18, !dbg !366
  br label %35, !dbg !367

35:                                               ; preds = %21, %23, %32, %7
  %36 = phi i32 [ 0, %7 ], [ -1, %32 ], [ 0, %23 ], [ -1, %21 ], !dbg !305
  ret i32 %36, !dbg !368
}

; Function Attrs: nofree
declare !dbg !369 noundef i32 @open64(ptr nocapture noundef readonly, i32 noundef, ...) local_unnamed_addr #9

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare !dbg !373 void @free(ptr allocptr nocapture noundef) local_unnamed_addr #10

; Function Attrs: nounwind uwtable
define noundef i32 @xopen_for_write(ptr noundef readonly %0, i1 noundef zeroext %1, ptr nocapture noundef %2) local_unnamed_addr #3 !dbg !376 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !378, metadata !DIExpression()), !dbg !384
  tail call void @llvm.dbg.value(metadata i1 %1, metadata !379, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !384
  tail call void @llvm.dbg.value(metadata ptr %2, metadata !380, metadata !DIExpression()), !dbg !384
  tail call void @llvm.dbg.value(metadata i32 -1, metadata !381, metadata !DIExpression()), !dbg !384
  %4 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 4, !dbg !385
  store ptr null, ptr %4, align 8, !dbg !386, !tbaa !308
  %5 = icmp eq ptr %0, null, !dbg !387
  %6 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 2, !dbg !384
  br i1 %5, label %7, label %9, !dbg !389

7:                                                ; preds = %3
  store i8 1, ptr %6, align 8, !dbg !390, !tbaa !316
  %8 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 1, !dbg !392
  store ptr @.str.3, ptr %8, align 8, !dbg !393, !tbaa !319
  store i32 1, ptr %2, align 8, !dbg !394, !tbaa !321
  br label %74, !dbg !395

9:                                                ; preds = %3
  store i8 0, ptr %6, align 8, !dbg !396, !tbaa !316
  call void @llvm.dbg.value(metadata ptr %0, metadata !324, metadata !DIExpression()), !dbg !397
  %10 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #22, !dbg !399
  call void @llvm.dbg.value(metadata i64 %10, metadata !329, metadata !DIExpression()), !dbg !397
  %11 = add i64 %10, 3, !dbg !400
  call void @llvm.dbg.value(metadata i64 %11, metadata !201, metadata !DIExpression()), !dbg !401
  %12 = tail call noalias ptr @malloc(i64 noundef %11) #21, !dbg !403
  call void @llvm.dbg.value(metadata ptr %12, metadata !202, metadata !DIExpression()), !dbg !401
  %13 = icmp eq ptr %12, null, !dbg !404
  %14 = icmp eq i64 %11, 0
  %15 = and i1 %14, %13, !dbg !405
  br i1 %15, label %16, label %18, !dbg !405

16:                                               ; preds = %9
  %17 = tail call noalias dereferenceable_or_null(1) ptr @malloc(i64 noundef 1) #21, !dbg !406
  call void @llvm.dbg.value(metadata ptr %17, metadata !202, metadata !DIExpression()), !dbg !401
  br label %18, !dbg !407

18:                                               ; preds = %16, %9
  %19 = phi ptr [ %17, %16 ], [ %12, %9 ], !dbg !401
  call void @llvm.dbg.value(metadata ptr %19, metadata !202, metadata !DIExpression()), !dbg !401
  %20 = icmp eq ptr %19, null, !dbg !408
  br i1 %20, label %21, label %23, !dbg !409

21:                                               ; preds = %18
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str), !dbg !410
  call void @llvm.dbg.value(metadata ptr %19, metadata !330, metadata !DIExpression()), !dbg !397
  %22 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 1, !dbg !411
  store ptr null, ptr %22, align 8, !dbg !412, !tbaa !319
  br label %70, !dbg !413

23:                                               ; preds = %18
  call void @llvm.dbg.value(metadata ptr %19, metadata !330, metadata !DIExpression()), !dbg !397
  store i8 34, ptr %19, align 1, !dbg !414, !tbaa !349
  %24 = getelementptr inbounds i8, ptr %19, i64 1, !dbg !415
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %24, ptr nonnull align 1 %0, i64 %10, i1 false), !dbg !416
  %25 = getelementptr i8, ptr %19, i64 %10, !dbg !417
  %26 = getelementptr i8, ptr %25, i64 1, !dbg !417
  store i8 34, ptr %26, align 1, !dbg !418, !tbaa !349
  %27 = getelementptr i8, ptr %25, i64 2, !dbg !419
  store i8 0, ptr %27, align 1, !dbg !420, !tbaa !349
  %28 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 1, !dbg !411
  store ptr %19, ptr %28, align 8, !dbg !412, !tbaa !319
  br i1 %1, label %29, label %39, !dbg !421

29:                                               ; preds = %23, %36
  call void @llvm.dbg.label(metadata !382), !dbg !424
  %30 = tail call i32 (ptr, i32, ...) @open64(ptr noundef nonnull %0, i32 noundef 131265, i32 noundef 420) #18, !dbg !425
  store i32 %30, ptr %2, align 8, !dbg !426, !tbaa !321
  %31 = icmp slt i32 %30, 0, !dbg !427
  br i1 %31, label %32, label %74, !dbg !428

32:                                               ; preds = %29
  %33 = tail call ptr @__errno_location() #19, !dbg !429
  %34 = load i32, ptr %33, align 4, !dbg !429, !tbaa !156
  %35 = icmp eq i32 %34, 17, !dbg !431
  br i1 %35, label %36, label %46, !dbg !432

36:                                               ; preds = %32
  %37 = tail call i32 @unlink(ptr noundef nonnull %0) #18, !dbg !433
  %38 = icmp eq i32 %37, 0, !dbg !435
  br i1 %38, label %29, label %68, !dbg !436

39:                                               ; preds = %23, %65
  call void @llvm.dbg.label(metadata !382), !dbg !424
  %40 = tail call i32 (ptr, i32, ...) @open64(ptr noundef nonnull %0, i32 noundef 131265, i32 noundef 420) #18, !dbg !425
  store i32 %40, ptr %2, align 8, !dbg !426, !tbaa !321
  %41 = icmp slt i32 %40, 0, !dbg !427
  br i1 %41, label %42, label %74, !dbg !428

42:                                               ; preds = %39
  %43 = tail call ptr @__errno_location() #19, !dbg !429
  %44 = load i32, ptr %43, align 4, !dbg !429, !tbaa !156
  %45 = icmp eq i32 %44, 17, !dbg !431
  br i1 %45, label %48, label %46, !dbg !432

46:                                               ; preds = %42, %32
  %47 = load ptr, ptr %28, align 8, !dbg !437, !tbaa !319
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.4, ptr noundef %47), !dbg !439
  br label %70, !dbg !440

48:                                               ; preds = %42
  %49 = tail call i32 @isatty(i32 noundef 2) #18, !dbg !441
  %50 = icmp eq i32 %49, 0, !dbg !441
  br i1 %50, label %54, label %51, !dbg !445

51:                                               ; preds = %48
  %52 = tail call i32 @isatty(i32 noundef 0) #18, !dbg !446
  %53 = icmp eq i32 %52, 0, !dbg !446
  br i1 %53, label %54, label %56, !dbg !447

54:                                               ; preds = %51, %48
  %55 = load ptr, ptr %28, align 8, !dbg !448, !tbaa !319
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str.5, ptr noundef %55), !dbg !450
  tail call void @llvm.dbg.value(metadata i32 -2, metadata !381, metadata !DIExpression()), !dbg !384
  br label %70, !dbg !451

56:                                               ; preds = %51
  %57 = load ptr, ptr @stderr, align 8, !dbg !452, !tbaa !161
  %58 = load ptr, ptr @program_invocation_name, align 8, !dbg !453, !tbaa !161
  %59 = load ptr, ptr %28, align 8, !dbg !454, !tbaa !319
  %60 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %57, ptr noundef nonnull @.str.6, ptr noundef %58, ptr noundef %59) #20, !dbg !455
  %61 = load ptr, ptr @stdin, align 8, !dbg !456, !tbaa !161
  %62 = tail call i32 @getc(ptr noundef %61), !dbg !463
  %63 = icmp eq i32 %62, 121, !dbg !464
  br i1 %63, label %65, label %64, !dbg !465

64:                                               ; preds = %56
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str.7), !dbg !466
  br label %70, !dbg !468

65:                                               ; preds = %56
  %66 = tail call i32 @unlink(ptr noundef nonnull %0) #18, !dbg !433
  %67 = icmp eq i32 %66, 0, !dbg !435
  br i1 %67, label %39, label %68, !dbg !436

68:                                               ; preds = %65, %36
  %69 = load ptr, ptr %28, align 8, !dbg !469, !tbaa !319
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.8, ptr noundef %69), !dbg !471
  br label %70, !dbg !472

70:                                               ; preds = %21, %68, %64, %54, %46
  %71 = phi ptr [ %28, %46 ], [ %28, %68 ], [ %28, %64 ], [ %28, %54 ], [ %22, %21 ]
  %72 = phi i32 [ -1, %46 ], [ -1, %68 ], [ -1, %64 ], [ -2, %54 ], [ -1, %21 ], !dbg !384
  tail call void @llvm.dbg.value(metadata i32 %72, metadata !381, metadata !DIExpression()), !dbg !384
  call void @llvm.dbg.label(metadata !383), !dbg !473
  %73 = load ptr, ptr %71, align 8, !dbg !474, !tbaa !319
  tail call void @free(ptr noundef %73) #18, !dbg !475
  br label %74, !dbg !476

74:                                               ; preds = %39, %29, %70, %7
  %75 = phi i32 [ 0, %7 ], [ %72, %70 ], [ 0, %29 ], [ 0, %39 ], !dbg !384
  ret i32 %75, !dbg !477
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.label(metadata) #11

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare !dbg !478 ptr @__errno_location() local_unnamed_addr #12

; Function Attrs: nounwind
declare !dbg !483 i32 @isatty(i32 noundef) local_unnamed_addr #13

; Function Attrs: nofree nounwind
declare !dbg !487 noundef i32 @fprintf(ptr nocapture noundef, ptr nocapture noundef readonly, ...) local_unnamed_addr #5

; Function Attrs: nofree nounwind
declare !dbg !541 noundef i32 @unlink(ptr nocapture noundef readonly) local_unnamed_addr #5

; Function Attrs: nounwind uwtable
define noundef i32 @map_file_contents(ptr nocapture noundef %0, i64 noundef %1) local_unnamed_addr #3 !dbg !544 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !548, metadata !DIExpression()), !dbg !550
  tail call void @llvm.dbg.value(metadata i64 %1, metadata !549, metadata !DIExpression()), !dbg !550
  %3 = icmp eq i64 %1, 0, !dbg !551
  br i1 %3, label %4, label %6, !dbg !553

4:                                                ; preds = %2
  %5 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 5, !dbg !554
  store i64 0, ptr %5, align 8, !dbg !556, !tbaa !557
  br label %21, !dbg !558

6:                                                ; preds = %2
  %7 = load i32, ptr %0, align 8, !dbg !559, !tbaa !321
  %8 = tail call ptr @mmap64(ptr noundef null, i64 noundef %1, i32 noundef 1, i32 noundef 1, i32 noundef %7, i64 noundef 0) #18, !dbg !560
  %9 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 4, !dbg !561
  store ptr %8, ptr %9, align 8, !dbg !562, !tbaa !308
  %10 = icmp eq ptr %8, inttoptr (i64 -1 to ptr), !dbg !563
  br i1 %10, label %11, label %19, !dbg !565

11:                                               ; preds = %6
  store ptr null, ptr %9, align 8, !dbg !566, !tbaa !308
  %12 = tail call ptr @__errno_location() #19, !dbg !568
  %13 = load i32, ptr %12, align 4, !dbg !568, !tbaa !156
  %14 = icmp eq i32 %13, 12, !dbg !570
  %15 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1, !dbg !571
  %16 = load ptr, ptr %15, align 8, !dbg !571, !tbaa !319
  br i1 %14, label %17, label %18, !dbg !572

17:                                               ; preds = %11
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str.9, ptr noundef %16), !dbg !573
  br label %21, !dbg !575

18:                                               ; preds = %11
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.10, ptr noundef %16), !dbg !576
  br label %21

19:                                               ; preds = %6
  %20 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 5, !dbg !578
  store i64 %1, ptr %20, align 8, !dbg !579, !tbaa !557
  br label %21, !dbg !580

21:                                               ; preds = %17, %18, %19, %4
  %22 = phi i32 [ 0, %4 ], [ 0, %19 ], [ -1, %18 ], [ -1, %17 ], !dbg !550
  ret i32 %22, !dbg !581
}

; Function Attrs: nounwind
declare !dbg !582 ptr @mmap64(ptr noundef, i64 noundef, i32 noundef, i32 noundef, i32 noundef, i64 noundef) local_unnamed_addr #13

; Function Attrs: nounwind uwtable
define i64 @xread(ptr nocapture noundef readonly %0, ptr nocapture noundef %1, i64 noundef %2) local_unnamed_addr #3 !dbg !586 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !592, metadata !DIExpression()), !dbg !599
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !593, metadata !DIExpression()), !dbg !599
  tail call void @llvm.dbg.value(metadata i64 %2, metadata !594, metadata !DIExpression()), !dbg !599
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !595, metadata !DIExpression()), !dbg !599
  tail call void @llvm.dbg.value(metadata i64 %2, metadata !596, metadata !DIExpression()), !dbg !599
  %4 = icmp eq i64 %2, 0, !dbg !600
  br i1 %4, label %27, label %5, !dbg !601

5:                                                ; preds = %3, %23
  %6 = phi i64 [ %25, %23 ], [ %2, %3 ]
  %7 = phi ptr [ %24, %23 ], [ %1, %3 ]
  tail call void @llvm.dbg.value(metadata i64 %6, metadata !594, metadata !DIExpression()), !dbg !599
  tail call void @llvm.dbg.value(metadata ptr %7, metadata !595, metadata !DIExpression()), !dbg !599
  %8 = load i32, ptr %0, align 8, !dbg !602, !tbaa !321
  %9 = tail call i64 @llvm.umin.i64(i64 %6, i64 2147483647), !dbg !603
  %10 = tail call i64 @read(i32 noundef %8, ptr noundef %7, i64 noundef %9) #18, !dbg !604
  tail call void @llvm.dbg.value(metadata i64 %10, metadata !597, metadata !DIExpression()), !dbg !605
  %11 = icmp eq i64 %10, 0, !dbg !606
  br i1 %11, label %27, label %12, !dbg !608

12:                                               ; preds = %5
  %13 = icmp slt i64 %10, 0, !dbg !609
  br i1 %13, label %14, label %20, !dbg !611

14:                                               ; preds = %12
  %15 = tail call ptr @__errno_location() #19, !dbg !612
  %16 = load i32, ptr %15, align 4, !dbg !612, !tbaa !156
  switch i32 %16, label %17 [
    i32 11, label %23
    i32 4, label %23
  ], !dbg !615, !llvm.loop !616

17:                                               ; preds = %14
  %18 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1, !dbg !618
  %19 = load ptr, ptr %18, align 8, !dbg !618, !tbaa !319
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.11, ptr noundef %19), !dbg !619
  tail call void @llvm.dbg.value(metadata i64 poison, metadata !594, metadata !DIExpression()), !dbg !599
  tail call void @llvm.dbg.value(metadata ptr poison, metadata !595, metadata !DIExpression()), !dbg !599
  br label %30

20:                                               ; preds = %12
  %21 = getelementptr inbounds i8, ptr %7, i64 %10, !dbg !620
  tail call void @llvm.dbg.value(metadata ptr %21, metadata !595, metadata !DIExpression()), !dbg !599
  %22 = sub i64 %6, %10, !dbg !621
  tail call void @llvm.dbg.value(metadata i64 %22, metadata !594, metadata !DIExpression()), !dbg !599
  br label %23, !dbg !617

23:                                               ; preds = %14, %14, %20
  %24 = phi ptr [ %21, %20 ], [ %7, %14 ], [ %7, %14 ], !dbg !599
  %25 = phi i64 [ %22, %20 ], [ %6, %14 ], [ %6, %14 ]
  tail call void @llvm.dbg.value(metadata i64 %25, metadata !594, metadata !DIExpression()), !dbg !599
  tail call void @llvm.dbg.value(metadata ptr %24, metadata !595, metadata !DIExpression()), !dbg !599
  %26 = icmp eq i64 %25, 0, !dbg !600
  br i1 %26, label %27, label %5, !dbg !601

27:                                               ; preds = %23, %5, %3
  %28 = phi i64 [ 0, %3 ], [ %6, %5 ], [ 0, %23 ]
  tail call void @llvm.dbg.value(metadata i64 %28, metadata !594, metadata !DIExpression()), !dbg !599
  %29 = sub i64 %2, %28, !dbg !622
  br label %30, !dbg !623

30:                                               ; preds = %17, %27
  %31 = phi i64 [ %29, %27 ], [ -1, %17 ]
  ret i64 %31, !dbg !624
}

; Function Attrs: nofree
declare !dbg !625 noundef i64 @read(i32 noundef, ptr nocapture noundef, i64 noundef) local_unnamed_addr #9

; Function Attrs: nounwind uwtable
define noundef i32 @full_write(ptr nocapture noundef readonly %0, ptr nocapture noundef readonly %1, i64 noundef %2) local_unnamed_addr #3 !dbg !628 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !634, metadata !DIExpression()), !dbg !640
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !635, metadata !DIExpression()), !dbg !640
  tail call void @llvm.dbg.value(metadata i64 %2, metadata !636, metadata !DIExpression()), !dbg !640
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !637, metadata !DIExpression()), !dbg !640
  %4 = icmp eq i64 %2, 0, !dbg !641
  br i1 %4, label %19, label %5, !dbg !642

5:                                                ; preds = %3, %15
  %6 = phi ptr [ %16, %15 ], [ %1, %3 ]
  %7 = phi i64 [ %17, %15 ], [ %2, %3 ]
  tail call void @llvm.dbg.value(metadata ptr %6, metadata !637, metadata !DIExpression()), !dbg !640
  tail call void @llvm.dbg.value(metadata i64 %7, metadata !636, metadata !DIExpression()), !dbg !640
  %8 = load i32, ptr %0, align 8, !dbg !643, !tbaa !321
  %9 = tail call i64 @llvm.umin.i64(i64 %7, i64 2147483647), !dbg !644
  %10 = tail call i64 @write(i32 noundef %8, ptr noundef %6, i64 noundef %9) #18, !dbg !645
  tail call void @llvm.dbg.value(metadata i64 %10, metadata !638, metadata !DIExpression()), !dbg !646
  %11 = icmp sgt i64 %10, 0, !dbg !647
  br i1 %11, label %15, label %12, !dbg !649

12:                                               ; preds = %5
  %13 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1, !dbg !650
  %14 = load ptr, ptr %13, align 8, !dbg !650, !tbaa !319
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.12, ptr noundef %14), !dbg !652
  tail call void @llvm.dbg.value(metadata ptr poison, metadata !637, metadata !DIExpression()), !dbg !640
  tail call void @llvm.dbg.value(metadata i64 poison, metadata !636, metadata !DIExpression()), !dbg !640
  br label %19

15:                                               ; preds = %5
  %16 = getelementptr inbounds i8, ptr %6, i64 %10, !dbg !653
  tail call void @llvm.dbg.value(metadata ptr %16, metadata !637, metadata !DIExpression()), !dbg !640
  %17 = sub i64 %7, %10, !dbg !654
  tail call void @llvm.dbg.value(metadata i64 %17, metadata !636, metadata !DIExpression()), !dbg !640
  %18 = icmp eq i64 %17, 0, !dbg !641
  br i1 %18, label %19, label %5, !dbg !642, !llvm.loop !655

19:                                               ; preds = %15, %3, %12
  %20 = phi i32 [ -1, %12 ], [ 0, %3 ], [ 0, %15 ], !dbg !640
  ret i32 %20, !dbg !657
}

; Function Attrs: nofree
declare !dbg !658 noundef i64 @write(i32 noundef, ptr nocapture noundef readonly, i64 noundef) local_unnamed_addr #9

; Function Attrs: nounwind uwtable
define noundef i32 @xclose(ptr nocapture noundef %0) local_unnamed_addr #3 !dbg !661 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !665, metadata !DIExpression()), !dbg !667
  tail call void @llvm.dbg.value(metadata i32 0, metadata !666, metadata !DIExpression()), !dbg !667
  %2 = load i32, ptr %0, align 8, !dbg !668, !tbaa !321
  %3 = icmp sgt i32 %2, -1, !dbg !670
  br i1 %3, label %4, label %25, !dbg !671

4:                                                ; preds = %1
  %5 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 2, !dbg !672
  %6 = load i8, ptr %5, align 8, !dbg !672, !tbaa !316, !range !673, !noundef !674
  %7 = icmp eq i8 %6, 0, !dbg !672
  br i1 %7, label %8, label %25, !dbg !675

8:                                                ; preds = %4
  %9 = tail call i32 @close(i32 noundef %2) #18, !dbg !676
  %10 = icmp eq i32 %9, 0, !dbg !679
  br i1 %10, label %14, label %11, !dbg !680

11:                                               ; preds = %8
  %12 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1, !dbg !681
  %13 = load ptr, ptr %12, align 8, !dbg !681, !tbaa !319
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.13, ptr noundef %13), !dbg !683
  tail call void @llvm.dbg.value(metadata i32 -1, metadata !666, metadata !DIExpression()), !dbg !667
  br label %14, !dbg !684

14:                                               ; preds = %11, %8
  %15 = phi i32 [ -1, %11 ], [ 0, %8 ], !dbg !667
  tail call void @llvm.dbg.value(metadata i32 %15, metadata !666, metadata !DIExpression()), !dbg !667
  %16 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1, !dbg !685
  %17 = load ptr, ptr %16, align 8, !dbg !685, !tbaa !319
  tail call void @free(ptr noundef %17) #18, !dbg !686
  %18 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 4, !dbg !687
  %19 = load ptr, ptr %18, align 8, !dbg !687, !tbaa !308
  %20 = icmp eq ptr %19, null, !dbg !689
  br i1 %20, label %25, label %21, !dbg !690

21:                                               ; preds = %14
  %22 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 5, !dbg !691
  %23 = load i64, ptr %22, align 8, !dbg !691, !tbaa !557
  %24 = tail call i32 @munmap(ptr noundef nonnull %19, i64 noundef %23) #18, !dbg !693
  store ptr null, ptr %18, align 8, !dbg !694, !tbaa !308
  br label %25, !dbg !695

25:                                               ; preds = %14, %21, %4, %1
  %26 = phi i32 [ 0, %4 ], [ %15, %21 ], [ %15, %14 ], [ 0, %1 ], !dbg !667
  tail call void @llvm.dbg.value(metadata i32 %26, metadata !666, metadata !DIExpression()), !dbg !667
  store i32 -1, ptr %0, align 8, !dbg !696, !tbaa !321
  %27 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1, !dbg !697
  store ptr null, ptr %27, align 8, !dbg !698, !tbaa !319
  ret i32 %26, !dbg !699
}

declare !dbg !700 i32 @close(i32 noundef) local_unnamed_addr #14

; Function Attrs: nounwind
declare !dbg !701 i32 @munmap(ptr noundef, i64 noundef) local_unnamed_addr #13

; Function Attrs: nofree nounwind uwtable
define i32 @parse_compression_level(i8 noundef signext %0, ptr noundef %1) local_unnamed_addr #0 !dbg !704 {
  tail call void @llvm.dbg.value(metadata i8 %0, metadata !708, metadata !DIExpression()), !dbg !712
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !709, metadata !DIExpression()), !dbg !712
  %3 = sext i8 %0 to i32, !dbg !713
  %4 = add nsw i32 %3, -48, !dbg !714
  %5 = sext i32 %4 to i64, !dbg !713
  tail call void @llvm.dbg.value(metadata i64 %5, metadata !710, metadata !DIExpression()), !dbg !712
  %6 = icmp eq ptr %1, null, !dbg !715
  %7 = select i1 %6, ptr @.str.14, ptr %1, !dbg !717
  tail call void @llvm.dbg.value(metadata ptr %7, metadata !709, metadata !DIExpression()), !dbg !712
  tail call void @llvm.dbg.value(metadata ptr %7, metadata !711, metadata !DIExpression()), !dbg !712
  tail call void @llvm.dbg.value(metadata i64 %5, metadata !710, metadata !DIExpression()), !dbg !712
  %8 = load i8, ptr %7, align 1, !dbg !718, !tbaa !349
  %9 = add i8 %8, -48, !dbg !721
  %10 = icmp ult i8 %9, 10, !dbg !721
  br i1 %10, label %11, label %23, !dbg !721

11:                                               ; preds = %2, %11
  %12 = phi i8 [ %20, %11 ], [ %8, %2 ]
  %13 = phi ptr [ %19, %11 ], [ %7, %2 ]
  %14 = phi i64 [ %18, %11 ], [ %5, %2 ]
  tail call void @llvm.dbg.value(metadata ptr %13, metadata !711, metadata !DIExpression()), !dbg !712
  tail call void @llvm.dbg.value(metadata i64 %14, metadata !710, metadata !DIExpression()), !dbg !712
  %15 = mul i64 %14, 10, !dbg !722
  %16 = add nsw i8 %12, -48, !dbg !723
  %17 = zext nneg i8 %16 to i64, !dbg !723
  %18 = add i64 %15, %17, !dbg !724
  tail call void @llvm.dbg.value(metadata i64 %18, metadata !710, metadata !DIExpression()), !dbg !712
  %19 = getelementptr inbounds i8, ptr %13, i64 1, !dbg !725
  tail call void @llvm.dbg.value(metadata ptr %19, metadata !711, metadata !DIExpression()), !dbg !712
  %20 = load i8, ptr %19, align 1, !dbg !718, !tbaa !349
  %21 = add i8 %20, -48, !dbg !721
  %22 = icmp ult i8 %21, 10, !dbg !721
  br i1 %22, label %11, label %23, !dbg !721, !llvm.loop !726

23:                                               ; preds = %11, %2
  %24 = phi i64 [ %5, %2 ], [ %18, %11 ], !dbg !712
  %25 = phi i8 [ %8, %2 ], [ %20, %11 ], !dbg !718
  %26 = add i64 %24, -1, !dbg !729
  %27 = icmp ult i64 %26, 12, !dbg !729
  %28 = icmp eq i8 %25, 0
  %29 = and i1 %27, %28, !dbg !729
  br i1 %29, label %31, label %30, !dbg !729

30:                                               ; preds = %23
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str.15, i32 noundef %3, ptr noundef nonnull %7), !dbg !731
  br label %33, !dbg !733

31:                                               ; preds = %23
  %32 = trunc i64 %24 to i32, !dbg !734
  br label %33, !dbg !735

33:                                               ; preds = %31, %30
  %34 = phi i32 [ 0, %30 ], [ %32, %31 ], !dbg !712
  ret i32 %34, !dbg !736
}

; Function Attrs: nounwind uwtable
define ptr @alloc_compressor(i32 noundef %0) local_unnamed_addr #3 !dbg !737 {
  tail call void @llvm.dbg.value(metadata i32 %0, metadata !744, metadata !DIExpression()), !dbg !746
  %2 = tail call ptr @libdeflate_alloc_compressor(i32 noundef %0) #18, !dbg !747
  tail call void @llvm.dbg.value(metadata ptr %2, metadata !745, metadata !DIExpression()), !dbg !746
  %3 = icmp eq ptr %2, null, !dbg !748
  br i1 %3, label %4, label %5, !dbg !750

4:                                                ; preds = %1
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.16, i32 noundef %0), !dbg !751
  br label %5, !dbg !753

5:                                                ; preds = %4, %1
  ret ptr %2, !dbg !754
}

declare !dbg !755 ptr @libdeflate_alloc_compressor(i32 noundef) local_unnamed_addr #14

; Function Attrs: nounwind uwtable
define ptr @alloc_decompressor() local_unnamed_addr #3 !dbg !756 {
  %1 = tail call ptr @libdeflate_alloc_decompressor() #18, !dbg !763
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !762, metadata !DIExpression()), !dbg !764
  %2 = icmp eq ptr %1, null, !dbg !765
  br i1 %2, label %3, label %4, !dbg !767

3:                                                ; preds = %0
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.17), !dbg !768
  br label %4, !dbg !768

4:                                                ; preds = %3, %0
  ret ptr %1, !dbg !769
}

declare !dbg !770 ptr @libdeflate_alloc_decompressor() local_unnamed_addr #14

; Function Attrs: nofree nounwind
declare !dbg !771 noundef i32 @vfprintf(ptr nocapture noundef, ptr nocapture noundef readonly, ptr noundef) local_unnamed_addr #5

; Function Attrs: nounwind
declare !dbg !774 ptr @strerror(i32 noundef) local_unnamed_addr #13

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare !dbg !777 i64 @strlen(ptr nocapture noundef) local_unnamed_addr #8

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #15

; Function Attrs: nofree nounwind
declare !dbg !780 noundef i32 @getc(ptr nocapture noundef) local_unnamed_addr #5

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.assign(metadata, metadata, metadata, metadata, metadata, metadata) #11

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.value(metadata, metadata, metadata) #16

; Function Attrs: nofree nounwind
declare noundef i32 @fputc(i32 noundef, ptr nocapture noundef) local_unnamed_addr #17

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #16

attributes #0 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #3 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { mustprogress nofree nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #8 = { mustprogress nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #9 = { nofree "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #10 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #11 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #12 = { mustprogress nofree nosync nounwind willreturn memory(none) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #13 = { nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #14 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #15 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #16 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #17 = { nofree nounwind }
attributes #18 = { nounwind }
attributes #19 = { nounwind willreturn memory(none) }
attributes #20 = { cold }
attributes #21 = { nounwind allocsize(0) }
attributes #22 = { nounwind willreturn memory(read) }

!llvm.dbg.cu = !{!36}
!llvm.module.flags = !{!114, !115, !116, !117, !118, !119}
!llvm.ident = !{!120}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 106, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "programs/prog_util.c", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-_sqju4vp/src", checksumkind: CSK_MD5, checksum: "b2d2da23bfa9fccd6c8592ae9d9a1a4a")
!3 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 112, elements: !5)
!4 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!5 = !{!6}
!6 = !DISubrange(count: 14)
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!8 = distinct !DIGlobalVariable(scope: null, file: !2, line: 211, type: !9, isLocal: true, isDefinition: true)
!9 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 120, elements: !10)
!10 = !{!11}
!11 = !DISubrange(count: 15)
!12 = !DIGlobalVariableExpression(var: !13, expr: !DIExpression())
!13 = distinct !DIGlobalVariable(scope: null, file: !2, line: 228, type: !14, isLocal: true, isDefinition: true)
!14 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 208, elements: !15)
!15 = !{!16}
!16 = !DISubrange(count: 26)
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression())
!18 = distinct !DIGlobalVariable(scope: null, file: !2, line: 250, type: !19, isLocal: true, isDefinition: true)
!19 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 128, elements: !20)
!20 = !{!21}
!21 = !DISubrange(count: 16)
!22 = !DIGlobalVariableExpression(var: !23, expr: !DIExpression())
!23 = distinct !DIGlobalVariable(scope: null, file: !2, line: 268, type: !14, isLocal: true, isDefinition: true)
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(scope: null, file: !2, line: 273, type: !26, isLocal: true, isDefinition: true)
!26 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 312, elements: !27)
!27 = !{!28}
!28 = !DISubrange(count: 39)
!29 = !DIGlobalVariableExpression(var: !30, expr: !DIExpression())
!30 = distinct !DIGlobalVariable(scope: null, file: !2, line: 278, type: !31, isLocal: true, isDefinition: true)
!31 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 328, elements: !32)
!32 = !{!33}
!33 = !DISubrange(count: 41)
!34 = !DIGlobalVariableExpression(var: !35, expr: !DIExpression())
!35 = distinct !DIGlobalVariable(name: "program_invocation_name", scope: !36, file: !2, line: 59, type: !112, isLocal: false, isDefinition: true)
!36 = distinct !DICompileUnit(language: DW_LANG_C99, file: !37, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !38, globals: !47, splitDebugInlining: false, nameTableKind: None)
!37 = !DIFile(filename: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-_sqju4vp/src/programs/prog_util.c", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-_sqju4vp/src", checksumkind: CSK_MD5, checksum: "b2d2da23bfa9fccd6c8592ae9d9a1a4a")
!38 = !{!39, !40}
!39 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!40 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !41, line: 56, baseType: !42)
!41 = !DIFile(filename: "common/common_defs.h", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-_sqju4vp/src", checksumkind: CSK_MD5, checksum: "7a79c137f8789642c6311807412a484f")
!42 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint64_t", file: !43, line: 27, baseType: !44)
!43 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "256fcabbefa27ca8cf5e6d37525e6e16")
!44 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint64_t", file: !45, line: 45, baseType: !46)
!45 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "e1865d9fe29fe1b5ced550b7ba458f9e")
!46 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!47 = !{!0, !7, !12, !17, !22, !24, !29, !48, !53, !58, !63, !68, !73, !75, !77, !82, !87, !92, !34, !97, !102, !107}
!48 = !DIGlobalVariableExpression(var: !49, expr: !DIExpression())
!49 = distinct !DIGlobalVariable(scope: null, file: !2, line: 282, type: !50, isLocal: true, isDefinition: true)
!50 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 136, elements: !51)
!51 = !{!52}
!52 = !DISubrange(count: 17)
!53 = !DIGlobalVariableExpression(var: !54, expr: !DIExpression())
!54 = distinct !DIGlobalVariable(scope: null, file: !2, line: 287, type: !55, isLocal: true, isDefinition: true)
!55 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 160, elements: !56)
!56 = !{!57}
!57 = !DISubrange(count: 20)
!58 = !DIGlobalVariableExpression(var: !59, expr: !DIExpression())
!59 = distinct !DIGlobalVariable(scope: null, file: !2, line: 310, type: !60, isLocal: true, isDefinition: true)
!60 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 384, elements: !61)
!61 = !{!62}
!62 = !DISubrange(count: 48)
!63 = !DIGlobalVariableExpression(var: !64, expr: !DIExpression())
!64 = distinct !DIGlobalVariable(scope: null, file: !2, line: 340, type: !65, isLocal: true, isDefinition: true)
!65 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 232, elements: !66)
!66 = !{!67}
!67 = !DISubrange(count: 29)
!68 = !DIGlobalVariableExpression(var: !69, expr: !DIExpression())
!69 = distinct !DIGlobalVariable(scope: null, file: !2, line: 372, type: !70, isLocal: true, isDefinition: true)
!70 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 176, elements: !71)
!71 = !{!72}
!72 = !DISubrange(count: 22)
!73 = !DIGlobalVariableExpression(var: !74, expr: !DIExpression())
!74 = distinct !DIGlobalVariable(scope: null, file: !2, line: 390, type: !55, isLocal: true, isDefinition: true)
!75 = !DIGlobalVariableExpression(var: !76, expr: !DIExpression())
!76 = distinct !DIGlobalVariable(scope: null, file: !2, line: 406, type: !50, isLocal: true, isDefinition: true)
!77 = !DIGlobalVariableExpression(var: !78, expr: !DIExpression())
!78 = distinct !DIGlobalVariable(scope: null, file: !2, line: 437, type: !79, isLocal: true, isDefinition: true)
!79 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 8, elements: !80)
!80 = !{!81}
!81 = !DISubrange(count: 1)
!82 = !DIGlobalVariableExpression(var: !83, expr: !DIExpression())
!83 = distinct !DIGlobalVariable(scope: null, file: !2, line: 443, type: !84, isLocal: true, isDefinition: true)
!84 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 616, elements: !85)
!85 = !{!86}
!86 = !DISubrange(count: 77)
!87 = !DIGlobalVariableExpression(var: !88, expr: !DIExpression())
!88 = distinct !DIGlobalVariable(scope: null, file: !2, line: 459, type: !89, isLocal: true, isDefinition: true)
!89 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 448, elements: !90)
!90 = !{!91}
!91 = !DISubrange(count: 56)
!92 = !DIGlobalVariableExpression(var: !93, expr: !DIExpression())
!93 = distinct !DIGlobalVariable(scope: null, file: !2, line: 473, type: !94, isLocal: true, isDefinition: true)
!94 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 256, elements: !95)
!95 = !{!96}
!96 = !DISubrange(count: 32)
!97 = !DIGlobalVariableExpression(var: !98, expr: !DIExpression())
!98 = distinct !DIGlobalVariable(scope: null, file: !2, line: 66, type: !99, isLocal: true, isDefinition: true)
!99 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 40, elements: !100)
!100 = !{!101}
!101 = !DISubrange(count: 5)
!102 = !DIGlobalVariableExpression(var: !103, expr: !DIExpression())
!103 = distinct !DIGlobalVariable(scope: null, file: !2, line: 69, type: !104, isLocal: true, isDefinition: true)
!104 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 48, elements: !105)
!105 = !{!106}
!106 = !DISubrange(count: 6)
!107 = !DIGlobalVariableExpression(var: !108, expr: !DIExpression())
!108 = distinct !DIGlobalVariable(scope: null, file: !2, line: 71, type: !109, isLocal: true, isDefinition: true)
!109 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 16, elements: !110)
!110 = !{!111}
!111 = !DISubrange(count: 2)
!112 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !113, size: 64)
!113 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4)
!114 = !{i32 7, !"Dwarf Version", i32 5}
!115 = !{i32 2, !"Debug Info Version", i32 3}
!116 = !{i32 1, !"wchar_size", i32 4}
!117 = !{i32 8, !"PIC Level", i32 2}
!118 = !{i32 7, !"uwtable", i32 2}
!119 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!120 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!121 = distinct !DISubprogram(name: "msg", scope: !2, file: !2, line: 78, type: !122, scopeLine: 79, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !36, retainedNodes: !124)
!122 = !DISubroutineType(types: !123)
!123 = !{null, !112, null}
!124 = !{!125, !126}
!125 = !DILocalVariable(name: "format", arg: 1, scope: !121, file: !2, line: 78, type: !112)
!126 = !DILocalVariable(name: "va", scope: !121, file: !2, line: 80, type: !127)
!127 = !DIDerivedType(tag: DW_TAG_typedef, name: "va_list", file: !128, line: 12, baseType: !129)
!128 = !DIFile(filename: "/usr/lib/llvm-18/lib/clang/18/include/__stdarg_va_list.h", directory: "", checksumkind: CSK_MD5, checksum: "7bd78a282b99fcfe41a9e3c566d14f7d")
!129 = !DIDerivedType(tag: DW_TAG_typedef, name: "__builtin_va_list", file: !2, baseType: !130)
!130 = !DICompositeType(tag: DW_TAG_array_type, baseType: !131, size: 192, elements: !80)
!131 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "__va_list_tag", size: 192, elements: !132)
!132 = !{!133, !135, !136, !137}
!133 = !DIDerivedType(tag: DW_TAG_member, name: "gp_offset", scope: !131, file: !2, line: 80, baseType: !134, size: 32)
!134 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!135 = !DIDerivedType(tag: DW_TAG_member, name: "fp_offset", scope: !131, file: !2, line: 80, baseType: !134, size: 32, offset: 32)
!136 = !DIDerivedType(tag: DW_TAG_member, name: "overflow_arg_area", scope: !131, file: !2, line: 80, baseType: !39, size: 64, offset: 64)
!137 = !DIDerivedType(tag: DW_TAG_member, name: "reg_save_area", scope: !131, file: !2, line: 80, baseType: !39, size: 64, offset: 128)
!138 = distinct !DIAssignID()
!139 = !DILocation(line: 0, scope: !121)
!140 = !DILocation(line: 80, column: 2, scope: !121)
!141 = !DILocation(line: 82, column: 2, scope: !121)
!142 = !DILocalVariable(name: "format", arg: 1, scope: !143, file: !2, line: 62, type: !112)
!143 = distinct !DISubprogram(name: "do_msg", scope: !2, file: !2, line: 62, type: !144, scopeLine: 63, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !36, retainedNodes: !148)
!144 = !DISubroutineType(types: !145)
!145 = !{null, !112, !146, !147}
!146 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!147 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !131, size: 64)
!148 = !{!142, !149, !150, !151}
!149 = !DILocalVariable(name: "with_errno", arg: 2, scope: !143, file: !2, line: 62, type: !146)
!150 = !DILocalVariable(name: "va", arg: 3, scope: !143, file: !2, line: 62, type: !147)
!151 = !DILocalVariable(name: "saved_errno", scope: !143, file: !2, line: 64, type: !152)
!152 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!153 = !DILocation(line: 0, scope: !143, inlinedAt: !154)
!154 = distinct !DILocation(line: 83, column: 2, scope: !121)
!155 = !DILocation(line: 64, column: 20, scope: !143, inlinedAt: !154)
!156 = !{!157, !157, i64 0}
!157 = !{!"int", !158, i64 0}
!158 = !{!"omnipotent char", !159, i64 0}
!159 = !{!"Simple C/C++ TBAA"}
!160 = !DILocation(line: 66, column: 10, scope: !143, inlinedAt: !154)
!161 = !{!162, !162, i64 0}
!162 = !{!"any pointer", !158, i64 0}
!163 = !DILocation(line: 66, column: 29, scope: !143, inlinedAt: !154)
!164 = !DILocation(line: 66, column: 2, scope: !143, inlinedAt: !154)
!165 = !DILocation(line: 67, column: 11, scope: !143, inlinedAt: !154)
!166 = !DILocation(line: 67, column: 2, scope: !143, inlinedAt: !154)
!167 = !DILocation(line: 0, scope: !168, inlinedAt: !154)
!168 = distinct !DILexicalBlock(scope: !143, file: !2, line: 68, column: 6)
!169 = !DILocation(line: 71, column: 3, scope: !168, inlinedAt: !154)
!170 = !DILocation(line: 73, column: 8, scope: !143, inlinedAt: !154)
!171 = !DILocation(line: 84, column: 2, scope: !121)
!172 = !DILocation(line: 85, column: 1, scope: !121)
!173 = distinct !DISubprogram(name: "msg_errno", scope: !2, file: !2, line: 89, type: !122, scopeLine: 90, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !36, retainedNodes: !174)
!174 = !{!175, !176}
!175 = !DILocalVariable(name: "format", arg: 1, scope: !173, file: !2, line: 89, type: !112)
!176 = !DILocalVariable(name: "va", scope: !173, file: !2, line: 91, type: !127)
!177 = distinct !DIAssignID()
!178 = !DILocation(line: 0, scope: !173)
!179 = !DILocation(line: 91, column: 2, scope: !173)
!180 = !DILocation(line: 93, column: 2, scope: !173)
!181 = !DILocation(line: 0, scope: !143, inlinedAt: !182)
!182 = distinct !DILocation(line: 94, column: 2, scope: !173)
!183 = !DILocation(line: 64, column: 20, scope: !143, inlinedAt: !182)
!184 = !DILocation(line: 66, column: 10, scope: !143, inlinedAt: !182)
!185 = !DILocation(line: 66, column: 29, scope: !143, inlinedAt: !182)
!186 = !DILocation(line: 66, column: 2, scope: !143, inlinedAt: !182)
!187 = !DILocation(line: 67, column: 11, scope: !143, inlinedAt: !182)
!188 = !DILocation(line: 67, column: 2, scope: !143, inlinedAt: !182)
!189 = !DILocation(line: 0, scope: !168, inlinedAt: !182)
!190 = !DILocation(line: 69, column: 29, scope: !168, inlinedAt: !182)
!191 = !DILocation(line: 69, column: 3, scope: !168, inlinedAt: !182)
!192 = !DILocation(line: 73, column: 8, scope: !143, inlinedAt: !182)
!193 = !DILocation(line: 95, column: 2, scope: !173)
!194 = !DILocation(line: 96, column: 1, scope: !173)
!195 = distinct !DISubprogram(name: "xmalloc", scope: !2, file: !2, line: 100, type: !196, scopeLine: 101, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !36, retainedNodes: !200)
!196 = !DISubroutineType(types: !197)
!197 = !{!39, !198}
!198 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !199, line: 18, baseType: !46)
!199 = !DIFile(filename: "/usr/lib/llvm-18/lib/clang/18/include/__stddef_size_t.h", directory: "", checksumkind: CSK_MD5, checksum: "2c44e821a2b1951cde2eb0fb2e656867")
!200 = !{!201, !202}
!201 = !DILocalVariable(name: "size", arg: 1, scope: !195, file: !2, line: 100, type: !198)
!202 = !DILocalVariable(name: "p", scope: !195, file: !2, line: 102, type: !39)
!203 = !DILocation(line: 0, scope: !195)
!204 = !DILocation(line: 102, column: 12, scope: !195)
!205 = !DILocation(line: 103, column: 8, scope: !206)
!206 = distinct !DILexicalBlock(scope: !195, file: !2, line: 103, column: 6)
!207 = !DILocation(line: 103, column: 16, scope: !206)
!208 = !DILocation(line: 104, column: 7, scope: !206)
!209 = !DILocation(line: 104, column: 3, scope: !206)
!210 = !DILocation(line: 105, column: 8, scope: !211)
!211 = distinct !DILexicalBlock(scope: !195, file: !2, line: 105, column: 6)
!212 = !DILocation(line: 105, column: 6, scope: !195)
!213 = !DILocation(line: 106, column: 3, scope: !211)
!214 = !DILocation(line: 107, column: 2, scope: !195)
!215 = !DISubprogram(name: "malloc", scope: !216, file: !216, line: 672, type: !196, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!216 = !DIFile(filename: "/usr/include/stdlib.h", directory: "", checksumkind: CSK_MD5, checksum: "7fa2ecb2348a66f8b44ab9a15abd0b72")
!217 = distinct !DISubprogram(name: "timer_ticks", scope: !2, file: !2, line: 115, type: !218, scopeLine: 116, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !36, retainedNodes: !220)
!218 = !DISubroutineType(types: !219)
!219 = !{!40}
!220 = !{!221}
!221 = !DILocalVariable(name: "tv", scope: !217, file: !2, line: 126, type: !222)
!222 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "timeval", file: !223, line: 8, size: 128, elements: !224)
!223 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/types/struct_timeval.h", directory: "", checksumkind: CSK_MD5, checksum: "9b45d950050c215f216850b27bd1e8f3")
!224 = !{!225, !228}
!225 = !DIDerivedType(tag: DW_TAG_member, name: "tv_sec", scope: !222, file: !223, line: 14, baseType: !226, size: 64)
!226 = !DIDerivedType(tag: DW_TAG_typedef, name: "__time_t", file: !45, line: 160, baseType: !227)
!227 = !DIBasicType(name: "long", size: 64, encoding: DW_ATE_signed)
!228 = !DIDerivedType(tag: DW_TAG_member, name: "tv_usec", scope: !222, file: !223, line: 15, baseType: !229, size: 64, offset: 64)
!229 = !DIDerivedType(tag: DW_TAG_typedef, name: "__suseconds_t", file: !45, line: 162, baseType: !227)
!230 = distinct !DIAssignID()
!231 = !DILocation(line: 0, scope: !217)
!232 = !DILocation(line: 126, column: 2, scope: !217)
!233 = !DILocation(line: 127, column: 2, scope: !217)
!234 = !DILocation(line: 128, column: 28, scope: !217)
!235 = !{!236, !237, i64 0}
!236 = !{!"timeval", !237, i64 0, !237, i64 8}
!237 = !{!"long", !158, i64 0}
!238 = !DILocation(line: 128, column: 18, scope: !217)
!239 = !DILocation(line: 128, column: 41, scope: !217)
!240 = !{!236, !237, i64 8}
!241 = !DILocation(line: 128, column: 36, scope: !217)
!242 = !DILocation(line: 130, column: 1, scope: !217)
!243 = !DILocation(line: 128, column: 2, scope: !217)
!244 = !DISubprogram(name: "gettimeofday", scope: !245, file: !245, line: 67, type: !246, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!245 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/sys/time.h", directory: "", checksumkind: CSK_MD5, checksum: "56372c3f0df8d1bebc689293534b3d5f")
!246 = !DISubroutineType(types: !247)
!247 = !{!152, !248, !250}
!248 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !249)
!249 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !222, size: 64)
!250 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !39)
!251 = distinct !DISubprogram(name: "timer_ticks_to_ms", scope: !2, file: !2, line: 152, type: !252, scopeLine: 153, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !36, retainedNodes: !254)
!252 = !DISubroutineType(types: !253)
!253 = !{!40, !40}
!254 = !{!255}
!255 = !DILocalVariable(name: "ticks", arg: 1, scope: !251, file: !2, line: 152, type: !40)
!256 = !DILocation(line: 0, scope: !251)
!257 = !DILocation(line: 154, column: 15, scope: !251)
!258 = !DILocation(line: 154, column: 22, scope: !251)
!259 = !DILocation(line: 154, column: 2, scope: !251)
!260 = distinct !DISubprogram(name: "timer_MB_per_s", scope: !2, file: !2, line: 160, type: !261, scopeLine: 161, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !36, retainedNodes: !263)
!261 = !DISubroutineType(types: !262)
!262 = !{!40, !40, !40}
!263 = !{!264, !265}
!264 = !DILocalVariable(name: "bytes", arg: 1, scope: !260, file: !2, line: 160, type: !40)
!265 = !DILocalVariable(name: "ticks", arg: 2, scope: !260, file: !2, line: 160, type: !40)
!266 = !DILocation(line: 0, scope: !260)
!267 = !DILocation(line: 162, column: 15, scope: !260)
!268 = !DILocation(line: 162, column: 35, scope: !260)
!269 = !DILocation(line: 162, column: 43, scope: !260)
!270 = !DILocation(line: 162, column: 2, scope: !260)
!271 = distinct !DISubprogram(name: "get_filename", scope: !2, file: !2, line: 173, type: !272, scopeLine: 174, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !36, retainedNodes: !274)
!272 = !DISubroutineType(types: !273)
!273 = !{!112, !112}
!274 = !{!275, !276}
!275 = !DILocalVariable(name: "path", arg: 1, scope: !271, file: !2, line: 173, type: !112)
!276 = !DILocalVariable(name: "slash", scope: !271, file: !2, line: 175, type: !112)
!277 = !DILocation(line: 0, scope: !271)
!278 = !DILocation(line: 175, column: 23, scope: !271)
!279 = !DILocation(line: 181, column: 12, scope: !280)
!280 = distinct !DILexicalBlock(scope: !271, file: !2, line: 181, column: 6)
!281 = !DILocation(line: 181, column: 6, scope: !271)
!282 = !DILocation(line: 184, column: 1, scope: !271)
!283 = !DISubprogram(name: "strrchr", scope: !284, file: !284, line: 273, type: !285, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!284 = !DIFile(filename: "/usr/include/string.h", directory: "", checksumkind: CSK_MD5, checksum: "165db1185644f68894fa9e0d17055d70")
!285 = !DISubroutineType(types: !286)
!286 = !{!287, !112, !152}
!287 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!288 = distinct !DISubprogram(name: "xopen_for_read", scope: !2, file: !2, line: 205, type: !289, scopeLine: 206, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !36, retainedNodes: !301)
!289 = !DISubroutineType(types: !290)
!290 = !{!152, !112, !146, !291}
!291 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !292, size: 64)
!292 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "file_stream", file: !293, line: 130, size: 384, elements: !294)
!293 = !DIFile(filename: "programs/prog_util.h", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-_sqju4vp/src", checksumkind: CSK_MD5, checksum: "6cf6e164bb979d17a4e9e050067e3467")
!294 = !{!295, !296, !297, !298, !299, !300}
!295 = !DIDerivedType(tag: DW_TAG_member, name: "fd", scope: !292, file: !293, line: 131, baseType: !152, size: 32)
!296 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !292, file: !293, line: 132, baseType: !287, size: 64, offset: 64)
!297 = !DIDerivedType(tag: DW_TAG_member, name: "is_standard_stream", scope: !292, file: !293, line: 133, baseType: !146, size: 8, offset: 128)
!298 = !DIDerivedType(tag: DW_TAG_member, name: "mmap_token", scope: !292, file: !293, line: 134, baseType: !39, size: 64, offset: 192)
!299 = !DIDerivedType(tag: DW_TAG_member, name: "mmap_mem", scope: !292, file: !293, line: 135, baseType: !39, size: 64, offset: 256)
!300 = !DIDerivedType(tag: DW_TAG_member, name: "mmap_size", scope: !292, file: !293, line: 136, baseType: !198, size: 64, offset: 320)
!301 = !{!302, !303, !304}
!302 = !DILocalVariable(name: "path", arg: 1, scope: !288, file: !2, line: 205, type: !112)
!303 = !DILocalVariable(name: "symlink_ok", arg: 2, scope: !288, file: !2, line: 205, type: !146)
!304 = !DILocalVariable(name: "strm", arg: 3, scope: !288, file: !2, line: 205, type: !291)
!305 = !DILocation(line: 0, scope: !288)
!306 = !DILocation(line: 207, column: 8, scope: !288)
!307 = !DILocation(line: 207, column: 17, scope: !288)
!308 = !{!309, !162, i64 32}
!309 = !{!"file_stream", !157, i64 0, !162, i64 8, !310, i64 16, !162, i64 24, !162, i64 32, !237, i64 40}
!310 = !{!"_Bool", !158, i64 0}
!311 = !DILocation(line: 209, column: 11, scope: !312)
!312 = distinct !DILexicalBlock(scope: !288, file: !2, line: 209, column: 6)
!313 = !DILocation(line: 209, column: 6, scope: !288)
!314 = !DILocation(line: 210, column: 28, scope: !315)
!315 = distinct !DILexicalBlock(scope: !312, file: !2, line: 209, column: 20)
!316 = !{!309, !310, i64 16}
!317 = !DILocation(line: 211, column: 9, scope: !315)
!318 = !DILocation(line: 211, column: 14, scope: !315)
!319 = !{!309, !162, i64 8}
!320 = !DILocation(line: 212, column: 12, scope: !315)
!321 = !{!309, !157, i64 0}
!322 = !DILocation(line: 216, column: 3, scope: !315)
!323 = !DILocation(line: 219, column: 27, scope: !288)
!324 = !DILocalVariable(name: "path", arg: 1, scope: !325, file: !2, line: 188, type: !112)
!325 = distinct !DISubprogram(name: "quote_path", scope: !2, file: !2, line: 188, type: !326, scopeLine: 189, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !36, retainedNodes: !328)
!326 = !DISubroutineType(types: !327)
!327 = !{!287, !112}
!328 = !{!324, !329, !330}
!329 = !DILocalVariable(name: "len", scope: !325, file: !2, line: 190, type: !198)
!330 = !DILocalVariable(name: "result", scope: !325, file: !2, line: 191, type: !287)
!331 = !DILocation(line: 0, scope: !325, inlinedAt: !332)
!332 = distinct !DILocation(line: 221, column: 15, scope: !288)
!333 = !DILocation(line: 190, column: 15, scope: !325, inlinedAt: !332)
!334 = !DILocation(line: 193, column: 32, scope: !325, inlinedAt: !332)
!335 = !DILocation(line: 0, scope: !195, inlinedAt: !336)
!336 = distinct !DILocation(line: 193, column: 11, scope: !325, inlinedAt: !332)
!337 = !DILocation(line: 102, column: 12, scope: !195, inlinedAt: !336)
!338 = !DILocation(line: 103, column: 8, scope: !206, inlinedAt: !336)
!339 = !DILocation(line: 103, column: 16, scope: !206, inlinedAt: !336)
!340 = !DILocation(line: 104, column: 7, scope: !206, inlinedAt: !336)
!341 = !DILocation(line: 104, column: 3, scope: !206, inlinedAt: !336)
!342 = !DILocation(line: 105, column: 8, scope: !211, inlinedAt: !336)
!343 = !DILocation(line: 105, column: 6, scope: !195, inlinedAt: !336)
!344 = !DILocation(line: 106, column: 3, scope: !211, inlinedAt: !336)
!345 = !DILocation(line: 221, column: 8, scope: !288)
!346 = !DILocation(line: 221, column: 13, scope: !288)
!347 = !DILocation(line: 222, column: 6, scope: !288)
!348 = !DILocation(line: 196, column: 12, scope: !325, inlinedAt: !332)
!349 = !{!158, !158, i64 0}
!350 = !DILocation(line: 197, column: 11, scope: !325, inlinedAt: !332)
!351 = !DILocation(line: 197, column: 2, scope: !325, inlinedAt: !332)
!352 = !DILocation(line: 198, column: 2, scope: !325, inlinedAt: !332)
!353 = !DILocation(line: 198, column: 18, scope: !325, inlinedAt: !332)
!354 = !DILocation(line: 199, column: 2, scope: !325, inlinedAt: !332)
!355 = !DILocation(line: 199, column: 22, scope: !325, inlinedAt: !332)
!356 = !DILocation(line: 225, column: 69, scope: !288)
!357 = !DILocation(line: 225, column: 13, scope: !288)
!358 = !DILocation(line: 225, column: 11, scope: !288)
!359 = !DILocation(line: 227, column: 15, scope: !360)
!360 = distinct !DILexicalBlock(scope: !288, file: !2, line: 227, column: 6)
!361 = !DILocation(line: 227, column: 6, scope: !288)
!362 = !DILocation(line: 228, column: 51, scope: !363)
!363 = distinct !DILexicalBlock(scope: !360, file: !2, line: 227, column: 20)
!364 = !DILocation(line: 228, column: 3, scope: !363)
!365 = !DILocation(line: 229, column: 14, scope: !363)
!366 = !DILocation(line: 229, column: 3, scope: !363)
!367 = !DILocation(line: 230, column: 3, scope: !363)
!368 = !DILocation(line: 238, column: 1, scope: !288)
!369 = !DISubprogram(name: "open", linkageName: "open64", scope: !370, file: !370, line: 212, type: !371, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!370 = !DIFile(filename: "/usr/include/fcntl.h", directory: "", checksumkind: CSK_MD5, checksum: "aa7b606679f16283f5b29fcd37124425")
!371 = !DISubroutineType(types: !372)
!372 = !{!152, !112, !152, null}
!373 = !DISubprogram(name: "free", scope: !216, file: !216, line: 687, type: !374, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!374 = !DISubroutineType(types: !375)
!375 = !{null, !39}
!376 = distinct !DISubprogram(name: "xopen_for_write", scope: !2, file: !2, line: 242, type: !289, scopeLine: 243, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !36, retainedNodes: !377)
!377 = !{!378, !379, !380, !381, !382, !383}
!378 = !DILocalVariable(name: "path", arg: 1, scope: !376, file: !2, line: 242, type: !112)
!379 = !DILocalVariable(name: "overwrite", arg: 2, scope: !376, file: !2, line: 242, type: !146)
!380 = !DILocalVariable(name: "strm", arg: 3, scope: !376, file: !2, line: 242, type: !291)
!381 = !DILocalVariable(name: "ret", scope: !376, file: !2, line: 244, type: !152)
!382 = !DILabel(scope: !376, name: "retry", file: !2, line: 263)
!383 = !DILabel(scope: !376, name: "err", file: !2, line: 295)
!384 = !DILocation(line: 0, scope: !376)
!385 = !DILocation(line: 246, column: 8, scope: !376)
!386 = !DILocation(line: 246, column: 17, scope: !376)
!387 = !DILocation(line: 248, column: 11, scope: !388)
!388 = distinct !DILexicalBlock(scope: !376, file: !2, line: 248, column: 6)
!389 = !DILocation(line: 248, column: 6, scope: !376)
!390 = !DILocation(line: 249, column: 28, scope: !391)
!391 = distinct !DILexicalBlock(scope: !388, file: !2, line: 248, column: 20)
!392 = !DILocation(line: 250, column: 9, scope: !391)
!393 = !DILocation(line: 250, column: 14, scope: !391)
!394 = !DILocation(line: 251, column: 12, scope: !391)
!395 = !DILocation(line: 255, column: 3, scope: !391)
!396 = !DILocation(line: 258, column: 27, scope: !376)
!397 = !DILocation(line: 0, scope: !325, inlinedAt: !398)
!398 = distinct !DILocation(line: 260, column: 15, scope: !376)
!399 = !DILocation(line: 190, column: 15, scope: !325, inlinedAt: !398)
!400 = !DILocation(line: 193, column: 32, scope: !325, inlinedAt: !398)
!401 = !DILocation(line: 0, scope: !195, inlinedAt: !402)
!402 = distinct !DILocation(line: 193, column: 11, scope: !325, inlinedAt: !398)
!403 = !DILocation(line: 102, column: 12, scope: !195, inlinedAt: !402)
!404 = !DILocation(line: 103, column: 8, scope: !206, inlinedAt: !402)
!405 = !DILocation(line: 103, column: 16, scope: !206, inlinedAt: !402)
!406 = !DILocation(line: 104, column: 7, scope: !206, inlinedAt: !402)
!407 = !DILocation(line: 104, column: 3, scope: !206, inlinedAt: !402)
!408 = !DILocation(line: 105, column: 8, scope: !211, inlinedAt: !402)
!409 = !DILocation(line: 105, column: 6, scope: !195, inlinedAt: !402)
!410 = !DILocation(line: 106, column: 3, scope: !211, inlinedAt: !402)
!411 = !DILocation(line: 260, column: 8, scope: !376)
!412 = !DILocation(line: 260, column: 13, scope: !376)
!413 = !DILocation(line: 261, column: 6, scope: !376)
!414 = !DILocation(line: 196, column: 12, scope: !325, inlinedAt: !398)
!415 = !DILocation(line: 197, column: 11, scope: !325, inlinedAt: !398)
!416 = !DILocation(line: 197, column: 2, scope: !325, inlinedAt: !398)
!417 = !DILocation(line: 198, column: 2, scope: !325, inlinedAt: !398)
!418 = !DILocation(line: 198, column: 18, scope: !325, inlinedAt: !398)
!419 = !DILocation(line: 199, column: 2, scope: !325, inlinedAt: !398)
!420 = !DILocation(line: 199, column: 22, scope: !325, inlinedAt: !398)
!421 = !DILocation(line: 271, column: 7, scope: !422)
!422 = distinct !DILexicalBlock(scope: !423, file: !2, line: 266, column: 20)
!423 = distinct !DILexicalBlock(scope: !376, file: !2, line: 266, column: 6)
!424 = !DILocation(line: 263, column: 1, scope: !376)
!425 = !DILocation(line: 264, column: 13, scope: !376)
!426 = !DILocation(line: 264, column: 11, scope: !376)
!427 = !DILocation(line: 266, column: 15, scope: !423)
!428 = !DILocation(line: 266, column: 6, scope: !376)
!429 = !DILocation(line: 267, column: 7, scope: !430)
!430 = distinct !DILexicalBlock(scope: !422, file: !2, line: 267, column: 7)
!431 = !DILocation(line: 267, column: 13, scope: !430)
!432 = !DILocation(line: 267, column: 7, scope: !422)
!433 = !DILocation(line: 286, column: 7, scope: !434)
!434 = distinct !DILexicalBlock(scope: !422, file: !2, line: 286, column: 7)
!435 = !DILocation(line: 286, column: 21, scope: !434)
!436 = !DILocation(line: 286, column: 7, scope: !422)
!437 = !DILocation(line: 268, column: 52, scope: !438)
!438 = distinct !DILexicalBlock(scope: !430, file: !2, line: 267, column: 24)
!439 = !DILocation(line: 268, column: 4, scope: !438)
!440 = !DILocation(line: 269, column: 4, scope: !438)
!441 = !DILocation(line: 272, column: 9, scope: !442)
!442 = distinct !DILexicalBlock(scope: !443, file: !2, line: 272, column: 8)
!443 = distinct !DILexicalBlock(scope: !444, file: !2, line: 271, column: 19)
!444 = distinct !DILexicalBlock(scope: !422, file: !2, line: 271, column: 7)
!445 = !DILocation(line: 272, column: 31, scope: !442)
!446 = !DILocation(line: 272, column: 35, scope: !442)
!447 = !DILocation(line: 272, column: 8, scope: !443)
!448 = !DILocation(line: 274, column: 15, scope: !449)
!449 = distinct !DILexicalBlock(scope: !442, file: !2, line: 272, column: 57)
!450 = !DILocation(line: 273, column: 5, scope: !449)
!451 = !DILocation(line: 276, column: 5, scope: !449)
!452 = !DILocation(line: 278, column: 12, scope: !443)
!453 = !DILocation(line: 280, column: 5, scope: !443)
!454 = !DILocation(line: 280, column: 36, scope: !443)
!455 = !DILocation(line: 278, column: 4, scope: !443)
!456 = !DILocation(line: 49, column: 16, scope: !457, inlinedAt: !461)
!457 = distinct !DISubprogram(name: "getchar", scope: !458, file: !458, line: 47, type: !459, scopeLine: 48, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !36)
!458 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/stdio.h", directory: "", checksumkind: CSK_MD5, checksum: "482f6cda8975d1ad2408a10cdc1e14ac")
!459 = !DISubroutineType(types: !460)
!460 = !{!152}
!461 = distinct !DILocation(line: 281, column: 8, scope: !462)
!462 = distinct !DILexicalBlock(scope: !443, file: !2, line: 281, column: 8)
!463 = !DILocation(line: 49, column: 10, scope: !457, inlinedAt: !461)
!464 = !DILocation(line: 281, column: 18, scope: !462)
!465 = !DILocation(line: 281, column: 8, scope: !443)
!466 = !DILocation(line: 282, column: 5, scope: !467)
!467 = distinct !DILexicalBlock(scope: !462, file: !2, line: 281, column: 26)
!468 = !DILocation(line: 283, column: 5, scope: !467)
!469 = !DILocation(line: 287, column: 44, scope: !470)
!470 = distinct !DILexicalBlock(scope: !434, file: !2, line: 286, column: 27)
!471 = !DILocation(line: 287, column: 4, scope: !470)
!472 = !DILocation(line: 288, column: 4, scope: !470)
!473 = !DILocation(line: 295, column: 1, scope: !376)
!474 = !DILocation(line: 296, column: 13, scope: !376)
!475 = !DILocation(line: 296, column: 2, scope: !376)
!476 = !DILocation(line: 297, column: 2, scope: !376)
!477 = !DILocation(line: 298, column: 1, scope: !376)
!478 = !DISubprogram(name: "__errno_location", scope: !479, file: !479, line: 37, type: !480, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!479 = !DIFile(filename: "/usr/include/errno.h", directory: "", checksumkind: CSK_MD5, checksum: "047d5cf117ed2ec1460c1b2e072a4e50")
!480 = !DISubroutineType(types: !481)
!481 = !{!482}
!482 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !152, size: 64)
!483 = !DISubprogram(name: "isatty", scope: !484, file: !484, line: 809, type: !485, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!484 = !DIFile(filename: "/usr/include/unistd.h", directory: "", checksumkind: CSK_MD5, checksum: "877e832a8bb8424f9180387a13787475")
!485 = !DISubroutineType(types: !486)
!486 = !{!152, !152}
!487 = !DISubprogram(name: "fprintf", scope: !488, file: !488, line: 357, type: !489, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!488 = !DIFile(filename: "/usr/include/stdio.h", directory: "", checksumkind: CSK_MD5, checksum: "1e435c46987a169d9f9186f63a512303")
!489 = !DISubroutineType(types: !490)
!490 = !{!152, !491, !540, null}
!491 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !492)
!492 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !493, size: 64)
!493 = !DIDerivedType(tag: DW_TAG_typedef, name: "FILE", file: !494, line: 7, baseType: !495)
!494 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/types/FILE.h", directory: "", checksumkind: CSK_MD5, checksum: "571f9fb6223c42439075fdde11a0de5d")
!495 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_IO_FILE", file: !496, line: 49, size: 1728, elements: !497)
!496 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/types/struct_FILE.h", directory: "", checksumkind: CSK_MD5, checksum: "7a6d4a00a37ee6b9a40cd04bd01f5d00")
!497 = !{!498, !499, !500, !501, !502, !503, !504, !505, !506, !507, !508, !509, !510, !513, !515, !516, !517, !519, !521, !523, !524, !527, !529, !532, !535, !536, !537, !538, !539}
!498 = !DIDerivedType(tag: DW_TAG_member, name: "_flags", scope: !495, file: !496, line: 51, baseType: !152, size: 32)
!499 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_read_ptr", scope: !495, file: !496, line: 54, baseType: !287, size: 64, offset: 64)
!500 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_read_end", scope: !495, file: !496, line: 55, baseType: !287, size: 64, offset: 128)
!501 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_read_base", scope: !495, file: !496, line: 56, baseType: !287, size: 64, offset: 192)
!502 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_write_base", scope: !495, file: !496, line: 57, baseType: !287, size: 64, offset: 256)
!503 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_write_ptr", scope: !495, file: !496, line: 58, baseType: !287, size: 64, offset: 320)
!504 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_write_end", scope: !495, file: !496, line: 59, baseType: !287, size: 64, offset: 384)
!505 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_buf_base", scope: !495, file: !496, line: 60, baseType: !287, size: 64, offset: 448)
!506 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_buf_end", scope: !495, file: !496, line: 61, baseType: !287, size: 64, offset: 512)
!507 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_save_base", scope: !495, file: !496, line: 64, baseType: !287, size: 64, offset: 576)
!508 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_backup_base", scope: !495, file: !496, line: 65, baseType: !287, size: 64, offset: 640)
!509 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_save_end", scope: !495, file: !496, line: 66, baseType: !287, size: 64, offset: 704)
!510 = !DIDerivedType(tag: DW_TAG_member, name: "_markers", scope: !495, file: !496, line: 68, baseType: !511, size: 64, offset: 768)
!511 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !512, size: 64)
!512 = !DICompositeType(tag: DW_TAG_structure_type, name: "_IO_marker", file: !496, line: 36, flags: DIFlagFwdDecl)
!513 = !DIDerivedType(tag: DW_TAG_member, name: "_chain", scope: !495, file: !496, line: 70, baseType: !514, size: 64, offset: 832)
!514 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !495, size: 64)
!515 = !DIDerivedType(tag: DW_TAG_member, name: "_fileno", scope: !495, file: !496, line: 72, baseType: !152, size: 32, offset: 896)
!516 = !DIDerivedType(tag: DW_TAG_member, name: "_flags2", scope: !495, file: !496, line: 73, baseType: !152, size: 32, offset: 928)
!517 = !DIDerivedType(tag: DW_TAG_member, name: "_old_offset", scope: !495, file: !496, line: 74, baseType: !518, size: 64, offset: 960)
!518 = !DIDerivedType(tag: DW_TAG_typedef, name: "__off_t", file: !45, line: 152, baseType: !227)
!519 = !DIDerivedType(tag: DW_TAG_member, name: "_cur_column", scope: !495, file: !496, line: 77, baseType: !520, size: 16, offset: 1024)
!520 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!521 = !DIDerivedType(tag: DW_TAG_member, name: "_vtable_offset", scope: !495, file: !496, line: 78, baseType: !522, size: 8, offset: 1040)
!522 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!523 = !DIDerivedType(tag: DW_TAG_member, name: "_shortbuf", scope: !495, file: !496, line: 79, baseType: !79, size: 8, offset: 1048)
!524 = !DIDerivedType(tag: DW_TAG_member, name: "_lock", scope: !495, file: !496, line: 81, baseType: !525, size: 64, offset: 1088)
!525 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !526, size: 64)
!526 = !DIDerivedType(tag: DW_TAG_typedef, name: "_IO_lock_t", file: !496, line: 43, baseType: null)
!527 = !DIDerivedType(tag: DW_TAG_member, name: "_offset", scope: !495, file: !496, line: 89, baseType: !528, size: 64, offset: 1152)
!528 = !DIDerivedType(tag: DW_TAG_typedef, name: "__off64_t", file: !45, line: 153, baseType: !227)
!529 = !DIDerivedType(tag: DW_TAG_member, name: "_codecvt", scope: !495, file: !496, line: 91, baseType: !530, size: 64, offset: 1216)
!530 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !531, size: 64)
!531 = !DICompositeType(tag: DW_TAG_structure_type, name: "_IO_codecvt", file: !496, line: 37, flags: DIFlagFwdDecl)
!532 = !DIDerivedType(tag: DW_TAG_member, name: "_wide_data", scope: !495, file: !496, line: 92, baseType: !533, size: 64, offset: 1280)
!533 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !534, size: 64)
!534 = !DICompositeType(tag: DW_TAG_structure_type, name: "_IO_wide_data", file: !496, line: 38, flags: DIFlagFwdDecl)
!535 = !DIDerivedType(tag: DW_TAG_member, name: "_freeres_list", scope: !495, file: !496, line: 93, baseType: !514, size: 64, offset: 1344)
!536 = !DIDerivedType(tag: DW_TAG_member, name: "_freeres_buf", scope: !495, file: !496, line: 94, baseType: !39, size: 64, offset: 1408)
!537 = !DIDerivedType(tag: DW_TAG_member, name: "__pad5", scope: !495, file: !496, line: 95, baseType: !198, size: 64, offset: 1472)
!538 = !DIDerivedType(tag: DW_TAG_member, name: "_mode", scope: !495, file: !496, line: 96, baseType: !152, size: 32, offset: 1536)
!539 = !DIDerivedType(tag: DW_TAG_member, name: "_unused2", scope: !495, file: !496, line: 98, baseType: !55, size: 160, offset: 1568)
!540 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !112)
!541 = !DISubprogram(name: "unlink", scope: !484, file: !484, line: 858, type: !542, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!542 = !DISubroutineType(types: !543)
!543 = !{!152, !112}
!544 = distinct !DISubprogram(name: "map_file_contents", scope: !2, file: !2, line: 302, type: !545, scopeLine: 303, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !36, retainedNodes: !547)
!545 = !DISubroutineType(types: !546)
!546 = !{!152, !291, !40}
!547 = !{!548, !549}
!548 = !DILocalVariable(name: "strm", arg: 1, scope: !544, file: !2, line: 302, type: !291)
!549 = !DILocalVariable(name: "size", arg: 2, scope: !544, file: !2, line: 302, type: !40)
!550 = !DILocation(line: 0, scope: !544)
!551 = !DILocation(line: 304, column: 11, scope: !552)
!552 = distinct !DILexicalBlock(scope: !544, file: !2, line: 304, column: 6)
!553 = !DILocation(line: 304, column: 6, scope: !544)
!554 = !DILocation(line: 305, column: 9, scope: !555)
!555 = distinct !DILexicalBlock(scope: !552, file: !2, line: 304, column: 17)
!556 = !DILocation(line: 305, column: 19, scope: !555)
!557 = !{!309, !237, i64 40}
!558 = !DILocation(line: 306, column: 3, scope: !555)
!559 = !DILocation(line: 333, column: 65, scope: !544)
!560 = !DILocation(line: 333, column: 19, scope: !544)
!561 = !DILocation(line: 333, column: 8, scope: !544)
!562 = !DILocation(line: 333, column: 17, scope: !544)
!563 = !DILocation(line: 334, column: 21, scope: !564)
!564 = distinct !DILexicalBlock(scope: !544, file: !2, line: 334, column: 6)
!565 = !DILocation(line: 334, column: 6, scope: !544)
!566 = !DILocation(line: 335, column: 18, scope: !567)
!567 = distinct !DILexicalBlock(scope: !564, file: !2, line: 334, column: 36)
!568 = !DILocation(line: 336, column: 7, scope: !569)
!569 = distinct !DILexicalBlock(scope: !567, file: !2, line: 336, column: 7)
!570 = !DILocation(line: 336, column: 13, scope: !569)
!571 = !DILocation(line: 0, scope: !569)
!572 = !DILocation(line: 336, column: 7, scope: !567)
!573 = !DILocation(line: 337, column: 4, scope: !574)
!574 = distinct !DILexicalBlock(scope: !569, file: !2, line: 336, column: 24)
!575 = !DILocation(line: 339, column: 3, scope: !574)
!576 = !DILocation(line: 340, column: 4, scope: !577)
!577 = distinct !DILexicalBlock(scope: !569, file: !2, line: 339, column: 10)
!578 = !DILocation(line: 351, column: 8, scope: !544)
!579 = !DILocation(line: 351, column: 18, scope: !544)
!580 = !DILocation(line: 352, column: 2, scope: !544)
!581 = !DILocation(line: 353, column: 1, scope: !544)
!582 = !DISubprogram(name: "mmap", linkageName: "mmap64", scope: !583, file: !583, line: 61, type: !584, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!583 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/sys/mman.h", directory: "", checksumkind: CSK_MD5, checksum: "64e45994f192915f7be4ea1b04420e3e")
!584 = !DISubroutineType(types: !585)
!585 = !{!39, !39, !198, !152, !152, !152, !528}
!586 = distinct !DISubprogram(name: "xread", scope: !2, file: !2, line: 360, type: !587, scopeLine: 361, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !36, retainedNodes: !591)
!587 = !DISubroutineType(types: !588)
!588 = !{!589, !291, !39, !198}
!589 = !DIDerivedType(tag: DW_TAG_typedef, name: "ssize_t", file: !488, line: 78, baseType: !590)
!590 = !DIDerivedType(tag: DW_TAG_typedef, name: "__ssize_t", file: !45, line: 194, baseType: !227)
!591 = !{!592, !593, !594, !595, !596, !597}
!592 = !DILocalVariable(name: "strm", arg: 1, scope: !586, file: !2, line: 360, type: !291)
!593 = !DILocalVariable(name: "buf", arg: 2, scope: !586, file: !2, line: 360, type: !39)
!594 = !DILocalVariable(name: "count", arg: 3, scope: !586, file: !2, line: 360, type: !198)
!595 = !DILocalVariable(name: "p", scope: !586, file: !2, line: 362, type: !287)
!596 = !DILocalVariable(name: "orig_count", scope: !586, file: !2, line: 363, type: !198)
!597 = !DILocalVariable(name: "res", scope: !598, file: !2, line: 366, type: !589)
!598 = distinct !DILexicalBlock(scope: !586, file: !2, line: 365, column: 21)
!599 = !DILocation(line: 0, scope: !586)
!600 = !DILocation(line: 365, column: 15, scope: !586)
!601 = !DILocation(line: 365, column: 2, scope: !586)
!602 = !DILocation(line: 366, column: 28, scope: !598)
!603 = !DILocation(line: 366, column: 35, scope: !598)
!604 = !DILocation(line: 366, column: 17, scope: !598)
!605 = !DILocation(line: 0, scope: !598)
!606 = !DILocation(line: 367, column: 11, scope: !607)
!607 = distinct !DILexicalBlock(scope: !598, file: !2, line: 367, column: 7)
!608 = !DILocation(line: 367, column: 7, scope: !598)
!609 = !DILocation(line: 369, column: 11, scope: !610)
!610 = distinct !DILexicalBlock(scope: !598, file: !2, line: 369, column: 7)
!611 = !DILocation(line: 369, column: 7, scope: !598)
!612 = !DILocation(line: 370, column: 8, scope: !613)
!613 = distinct !DILexicalBlock(scope: !614, file: !2, line: 370, column: 8)
!614 = distinct !DILexicalBlock(scope: !610, file: !2, line: 369, column: 16)
!615 = !DILocation(line: 370, column: 24, scope: !613)
!616 = distinct !{!616, !601, !617}
!617 = !DILocation(line: 377, column: 2, scope: !586)
!618 = !DILocation(line: 372, column: 46, scope: !614)
!619 = !DILocation(line: 372, column: 4, scope: !614)
!620 = !DILocation(line: 375, column: 5, scope: !598)
!621 = !DILocation(line: 376, column: 9, scope: !598)
!622 = !DILocation(line: 378, column: 20, scope: !586)
!623 = !DILocation(line: 378, column: 2, scope: !586)
!624 = !DILocation(line: 379, column: 1, scope: !586)
!625 = !DISubprogram(name: "read", scope: !484, file: !484, line: 371, type: !626, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!626 = !DISubroutineType(types: !627)
!627 = !{!589, !152, !39, !198}
!628 = distinct !DISubprogram(name: "full_write", scope: !2, file: !2, line: 383, type: !629, scopeLine: 384, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !36, retainedNodes: !633)
!629 = !DISubroutineType(types: !630)
!630 = !{!152, !291, !631, !198}
!631 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !632, size: 64)
!632 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!633 = !{!634, !635, !636, !637, !638}
!634 = !DILocalVariable(name: "strm", arg: 1, scope: !628, file: !2, line: 383, type: !291)
!635 = !DILocalVariable(name: "buf", arg: 2, scope: !628, file: !2, line: 383, type: !631)
!636 = !DILocalVariable(name: "count", arg: 3, scope: !628, file: !2, line: 383, type: !198)
!637 = !DILocalVariable(name: "p", scope: !628, file: !2, line: 385, type: !112)
!638 = !DILocalVariable(name: "res", scope: !639, file: !2, line: 388, type: !589)
!639 = distinct !DILexicalBlock(scope: !628, file: !2, line: 387, column: 21)
!640 = !DILocation(line: 0, scope: !628)
!641 = !DILocation(line: 387, column: 15, scope: !628)
!642 = !DILocation(line: 387, column: 2, scope: !628)
!643 = !DILocation(line: 388, column: 29, scope: !639)
!644 = !DILocation(line: 388, column: 36, scope: !639)
!645 = !DILocation(line: 388, column: 17, scope: !639)
!646 = !DILocation(line: 0, scope: !639)
!647 = !DILocation(line: 389, column: 11, scope: !648)
!648 = distinct !DILexicalBlock(scope: !639, file: !2, line: 389, column: 7)
!649 = !DILocation(line: 389, column: 7, scope: !639)
!650 = !DILocation(line: 390, column: 44, scope: !651)
!651 = distinct !DILexicalBlock(scope: !648, file: !2, line: 389, column: 17)
!652 = !DILocation(line: 390, column: 4, scope: !651)
!653 = !DILocation(line: 393, column: 5, scope: !639)
!654 = !DILocation(line: 394, column: 9, scope: !639)
!655 = distinct !{!655, !642, !656}
!656 = !DILocation(line: 395, column: 2, scope: !628)
!657 = !DILocation(line: 397, column: 1, scope: !628)
!658 = !DISubprogram(name: "write", scope: !484, file: !484, line: 378, type: !659, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!659 = !DISubroutineType(types: !660)
!660 = !{!589, !152, !631, !198}
!661 = distinct !DISubprogram(name: "xclose", scope: !2, file: !2, line: 401, type: !662, scopeLine: 402, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !36, retainedNodes: !664)
!662 = !DISubroutineType(types: !663)
!663 = !{!152, !291}
!664 = !{!665, !666}
!665 = !DILocalVariable(name: "strm", arg: 1, scope: !661, file: !2, line: 401, type: !291)
!666 = !DILocalVariable(name: "ret", scope: !661, file: !2, line: 403, type: !152)
!667 = !DILocation(line: 0, scope: !661)
!668 = !DILocation(line: 404, column: 12, scope: !669)
!669 = distinct !DILexicalBlock(scope: !661, file: !2, line: 404, column: 6)
!670 = !DILocation(line: 404, column: 15, scope: !669)
!671 = !DILocation(line: 404, column: 20, scope: !669)
!672 = !DILocation(line: 404, column: 30, scope: !669)
!673 = !{i8 0, i8 2}
!674 = !{}
!675 = !DILocation(line: 404, column: 6, scope: !661)
!676 = !DILocation(line: 405, column: 7, scope: !677)
!677 = distinct !DILexicalBlock(scope: !678, file: !2, line: 405, column: 7)
!678 = distinct !DILexicalBlock(scope: !669, file: !2, line: 404, column: 50)
!679 = !DILocation(line: 405, column: 23, scope: !677)
!680 = !DILocation(line: 405, column: 7, scope: !678)
!681 = !DILocation(line: 406, column: 41, scope: !682)
!682 = distinct !DILexicalBlock(scope: !677, file: !2, line: 405, column: 29)
!683 = !DILocation(line: 406, column: 4, scope: !682)
!684 = !DILocation(line: 408, column: 3, scope: !682)
!685 = !DILocation(line: 409, column: 14, scope: !678)
!686 = !DILocation(line: 409, column: 3, scope: !678)
!687 = !DILocation(line: 411, column: 13, scope: !688)
!688 = distinct !DILexicalBlock(scope: !678, file: !2, line: 411, column: 7)
!689 = !DILocation(line: 411, column: 22, scope: !688)
!690 = !DILocation(line: 411, column: 7, scope: !678)
!691 = !DILocation(line: 416, column: 33, scope: !692)
!692 = distinct !DILexicalBlock(scope: !688, file: !2, line: 411, column: 31)
!693 = !DILocation(line: 416, column: 4, scope: !692)
!694 = !DILocation(line: 418, column: 19, scope: !692)
!695 = !DILocation(line: 419, column: 3, scope: !692)
!696 = !DILocation(line: 421, column: 11, scope: !661)
!697 = !DILocation(line: 422, column: 8, scope: !661)
!698 = !DILocation(line: 422, column: 13, scope: !661)
!699 = !DILocation(line: 423, column: 2, scope: !661)
!700 = !DISubprogram(name: "close", scope: !484, file: !484, line: 358, type: !485, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!701 = !DISubprogram(name: "munmap", scope: !583, file: !583, line: 76, type: !702, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!702 = !DISubroutineType(types: !703)
!703 = !{!152, !39, !198}
!704 = distinct !DISubprogram(name: "parse_compression_level", scope: !2, file: !2, line: 431, type: !705, scopeLine: 432, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !36, retainedNodes: !707)
!705 = !DISubroutineType(types: !706)
!706 = !{!152, !4, !112}
!707 = !{!708, !709, !710, !711}
!708 = !DILocalVariable(name: "opt_char", arg: 1, scope: !704, file: !2, line: 431, type: !4)
!709 = !DILocalVariable(name: "arg", arg: 2, scope: !704, file: !2, line: 431, type: !112)
!710 = !DILocalVariable(name: "level", scope: !704, file: !2, line: 433, type: !46)
!711 = !DILocalVariable(name: "p", scope: !704, file: !2, line: 434, type: !112)
!712 = !DILocation(line: 0, scope: !704)
!713 = !DILocation(line: 433, column: 24, scope: !704)
!714 = !DILocation(line: 433, column: 33, scope: !704)
!715 = !DILocation(line: 436, column: 10, scope: !716)
!716 = distinct !DILexicalBlock(scope: !704, file: !2, line: 436, column: 6)
!717 = !DILocation(line: 436, column: 6, scope: !704)
!718 = !DILocation(line: 439, column: 16, scope: !719)
!719 = distinct !DILexicalBlock(scope: !720, file: !2, line: 439, column: 2)
!720 = distinct !DILexicalBlock(scope: !704, file: !2, line: 439, column: 2)
!721 = !DILocation(line: 439, column: 26, scope: !719)
!722 = !DILocation(line: 440, column: 18, scope: !719)
!723 = !DILocation(line: 440, column: 30, scope: !719)
!724 = !DILocation(line: 440, column: 24, scope: !719)
!725 = !DILocation(line: 439, column: 41, scope: !719)
!726 = distinct !{!726, !727, !728}
!727 = !DILocation(line: 439, column: 2, scope: !720)
!728 = !DILocation(line: 440, column: 35, scope: !720)
!729 = !DILocation(line: 442, column: 16, scope: !730)
!730 = distinct !DILexicalBlock(scope: !704, file: !2, line: 442, column: 6)
!731 = !DILocation(line: 443, column: 3, scope: !732)
!732 = distinct !DILexicalBlock(scope: !730, file: !2, line: 442, column: 45)
!733 = !DILocation(line: 445, column: 3, scope: !732)
!734 = !DILocation(line: 448, column: 9, scope: !704)
!735 = !DILocation(line: 448, column: 2, scope: !704)
!736 = !DILocation(line: 449, column: 1, scope: !704)
!737 = distinct !DISubprogram(name: "alloc_compressor", scope: !2, file: !2, line: 453, type: !738, scopeLine: 454, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !36, retainedNodes: !743)
!738 = !DISubroutineType(types: !739)
!739 = !{!740, !152}
!740 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !741, size: 64)
!741 = !DICompositeType(tag: DW_TAG_structure_type, name: "libdeflate_compressor", file: !742, line: 38, flags: DIFlagFwdDecl)
!742 = !DIFile(filename: "./libdeflate.h", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-_sqju4vp/src", checksumkind: CSK_MD5, checksum: "a38c1975a166b4592476e0a59888dd91")
!743 = !{!744, !745}
!744 = !DILocalVariable(name: "level", arg: 1, scope: !737, file: !2, line: 453, type: !152)
!745 = !DILocalVariable(name: "c", scope: !737, file: !2, line: 455, type: !740)
!746 = !DILocation(line: 0, scope: !737)
!747 = !DILocation(line: 457, column: 6, scope: !737)
!748 = !DILocation(line: 458, column: 8, scope: !749)
!749 = distinct !DILexicalBlock(scope: !737, file: !2, line: 458, column: 6)
!750 = !DILocation(line: 458, column: 6, scope: !737)
!751 = !DILocation(line: 459, column: 3, scope: !752)
!752 = distinct !DILexicalBlock(scope: !749, file: !2, line: 458, column: 17)
!753 = !DILocation(line: 461, column: 2, scope: !752)
!754 = !DILocation(line: 462, column: 2, scope: !737)
!755 = !DISubprogram(name: "libdeflate_alloc_compressor", scope: !742, file: !742, line: 55, type: !738, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!756 = distinct !DISubprogram(name: "alloc_decompressor", scope: !2, file: !2, line: 467, type: !757, scopeLine: 468, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !36, retainedNodes: !761)
!757 = !DISubroutineType(types: !758)
!758 = !{!759}
!759 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !760, size: 64)
!760 = !DICompositeType(tag: DW_TAG_structure_type, name: "libdeflate_decompressor", file: !742, line: 146, flags: DIFlagFwdDecl)
!761 = !{!762}
!762 = !DILocalVariable(name: "d", scope: !756, file: !2, line: 469, type: !759)
!763 = !DILocation(line: 471, column: 6, scope: !756)
!764 = !DILocation(line: 0, scope: !756)
!765 = !DILocation(line: 472, column: 8, scope: !766)
!766 = distinct !DILexicalBlock(scope: !756, file: !2, line: 472, column: 6)
!767 = !DILocation(line: 472, column: 6, scope: !756)
!768 = !DILocation(line: 473, column: 3, scope: !766)
!769 = !DILocation(line: 475, column: 2, scope: !756)
!770 = !DISubprogram(name: "libdeflate_alloc_decompressor", scope: !742, file: !742, line: 161, type: !757, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!771 = !DISubprogram(name: "vfprintf", scope: !488, file: !488, line: 372, type: !772, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!772 = !DISubroutineType(types: !773)
!773 = !{!152, !491, !540, !147}
!774 = !DISubprogram(name: "strerror", scope: !284, file: !284, line: 419, type: !775, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!775 = !DISubroutineType(types: !776)
!776 = !{!287, !152}
!777 = !DISubprogram(name: "strlen", scope: !284, file: !284, line: 407, type: !778, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!778 = !DISubroutineType(types: !779)
!779 = !{!46, !112}
!780 = !DISubprogram(name: "getc", scope: !488, file: !488, line: 576, type: !781, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!781 = !DISubroutineType(types: !782)
!782 = !{!152, !492}
