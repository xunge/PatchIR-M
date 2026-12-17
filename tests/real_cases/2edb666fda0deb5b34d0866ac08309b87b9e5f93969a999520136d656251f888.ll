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
  call void @llvm.va_end(ptr %2), !dbg !171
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
  call void @llvm.va_end(ptr %2), !dbg !193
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
  br label %38, !dbg !322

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
  br i1 %20, label %21, label %22, !dbg !343

21:                                               ; preds = %18
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str), !dbg !344
  call void @llvm.dbg.value(metadata ptr %19, metadata !330, metadata !DIExpression()), !dbg !331
  br label %27, !dbg !345

22:                                               ; preds = %18
  call void @llvm.dbg.value(metadata ptr %19, metadata !330, metadata !DIExpression()), !dbg !331
  store i8 34, ptr %19, align 1, !dbg !346, !tbaa !347
  %23 = getelementptr inbounds i8, ptr %19, i64 1, !dbg !348
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %23, ptr nonnull align 1 %0, i64 %10, i1 false), !dbg !349
  %24 = getelementptr i8, ptr %19, i64 %10, !dbg !350
  %25 = getelementptr i8, ptr %24, i64 1, !dbg !350
  store i8 34, ptr %25, align 1, !dbg !351, !tbaa !347
  %26 = getelementptr i8, ptr %24, i64 2, !dbg !352
  store i8 0, ptr %26, align 1, !dbg !353, !tbaa !347
  br label %27, !dbg !354

27:                                               ; preds = %21, %22
  %28 = phi ptr [ %19, %22 ], [ null, %21 ], !dbg !331
  %29 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 1, !dbg !355
  store ptr %28, ptr %29, align 8, !dbg !356, !tbaa !319
  %30 = icmp eq ptr %28, null, !dbg !357
  br i1 %30, label %38, label %31, !dbg !359

31:                                               ; preds = %27
  %32 = select i1 %1, i32 2304, i32 133376, !dbg !360
  %33 = tail call i32 (ptr, i32, ...) @open64(ptr noundef nonnull %0, i32 noundef %32) #18, !dbg !361
  store i32 %33, ptr %2, align 8, !dbg !362, !tbaa !321
  %34 = icmp slt i32 %33, 0, !dbg !363
  br i1 %34, label %35, label %38, !dbg !365

35:                                               ; preds = %31
  %36 = load ptr, ptr %29, align 8, !dbg !366, !tbaa !319
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.2, ptr noundef %36), !dbg !368
  %37 = load ptr, ptr %29, align 8, !dbg !369, !tbaa !319
  tail call void @free(ptr noundef %37) #18, !dbg !370
  br label %38, !dbg !371

38:                                               ; preds = %31, %27, %35, %7
  %39 = phi i32 [ 0, %7 ], [ -1, %35 ], [ -1, %27 ], [ 0, %31 ], !dbg !305
  ret i32 %39, !dbg !372
}

; Function Attrs: nofree
declare !dbg !373 noundef i32 @open64(ptr nocapture noundef readonly, i32 noundef, ...) local_unnamed_addr #9

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare !dbg !377 void @free(ptr allocptr nocapture noundef) local_unnamed_addr #10

; Function Attrs: nounwind uwtable
define noundef i32 @xopen_for_write(ptr noundef readonly %0, i1 noundef zeroext %1, ptr nocapture noundef %2) local_unnamed_addr #3 !dbg !380 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !382, metadata !DIExpression()), !dbg !388
  tail call void @llvm.dbg.value(metadata i1 %1, metadata !383, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !388
  tail call void @llvm.dbg.value(metadata ptr %2, metadata !384, metadata !DIExpression()), !dbg !388
  tail call void @llvm.dbg.value(metadata i32 -1, metadata !385, metadata !DIExpression()), !dbg !388
  %4 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 4, !dbg !389
  store ptr null, ptr %4, align 8, !dbg !390, !tbaa !308
  %5 = icmp eq ptr %0, null, !dbg !391
  %6 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 2, !dbg !388
  br i1 %5, label %7, label %9, !dbg !393

7:                                                ; preds = %3
  store i8 1, ptr %6, align 8, !dbg !394, !tbaa !316
  %8 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 1, !dbg !396
  store ptr @.str.3, ptr %8, align 8, !dbg !397, !tbaa !319
  store i32 1, ptr %2, align 8, !dbg !398, !tbaa !321
  br label %66, !dbg !399

9:                                                ; preds = %3
  store i8 0, ptr %6, align 8, !dbg !400, !tbaa !316
  call void @llvm.dbg.value(metadata ptr %0, metadata !324, metadata !DIExpression()), !dbg !401
  %10 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #22, !dbg !403
  call void @llvm.dbg.value(metadata i64 %10, metadata !329, metadata !DIExpression()), !dbg !401
  %11 = add i64 %10, 3, !dbg !404
  call void @llvm.dbg.value(metadata i64 %11, metadata !201, metadata !DIExpression()), !dbg !405
  %12 = tail call noalias ptr @malloc(i64 noundef %11) #21, !dbg !407
  call void @llvm.dbg.value(metadata ptr %12, metadata !202, metadata !DIExpression()), !dbg !405
  %13 = icmp eq ptr %12, null, !dbg !408
  %14 = icmp eq i64 %11, 0
  %15 = and i1 %14, %13, !dbg !409
  br i1 %15, label %16, label %18, !dbg !409

16:                                               ; preds = %9
  %17 = tail call noalias dereferenceable_or_null(1) ptr @malloc(i64 noundef 1) #21, !dbg !410
  call void @llvm.dbg.value(metadata ptr %17, metadata !202, metadata !DIExpression()), !dbg !405
  br label %18, !dbg !411

18:                                               ; preds = %16, %9
  %19 = phi ptr [ %17, %16 ], [ %12, %9 ], !dbg !405
  call void @llvm.dbg.value(metadata ptr %19, metadata !202, metadata !DIExpression()), !dbg !405
  %20 = icmp eq ptr %19, null, !dbg !412
  br i1 %20, label %21, label %22, !dbg !413

21:                                               ; preds = %18
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str), !dbg !414
  call void @llvm.dbg.value(metadata ptr %19, metadata !330, metadata !DIExpression()), !dbg !401
  br label %27, !dbg !415

22:                                               ; preds = %18
  call void @llvm.dbg.value(metadata ptr %19, metadata !330, metadata !DIExpression()), !dbg !401
  store i8 34, ptr %19, align 1, !dbg !416, !tbaa !347
  %23 = getelementptr inbounds i8, ptr %19, i64 1, !dbg !417
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %23, ptr nonnull align 1 %0, i64 %10, i1 false), !dbg !418
  %24 = getelementptr i8, ptr %19, i64 %10, !dbg !419
  %25 = getelementptr i8, ptr %24, i64 1, !dbg !419
  store i8 34, ptr %25, align 1, !dbg !420, !tbaa !347
  %26 = getelementptr i8, ptr %24, i64 2, !dbg !421
  store i8 0, ptr %26, align 1, !dbg !422, !tbaa !347
  br label %27, !dbg !423

27:                                               ; preds = %21, %22
  %28 = phi ptr [ %19, %22 ], [ null, %21 ], !dbg !401
  %29 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 1, !dbg !424
  store ptr %28, ptr %29, align 8, !dbg !425, !tbaa !319
  %30 = icmp eq ptr %28, null, !dbg !426
  br i1 %30, label %63, label %31, !dbg !428

31:                                               ; preds = %27, %58
  call void @llvm.dbg.label(metadata !386), !dbg !429
  %32 = tail call i32 (ptr, i32, ...) @open64(ptr noundef nonnull %0, i32 noundef 131265, i32 noundef 420) #18, !dbg !430
  store i32 %32, ptr %2, align 8, !dbg !431, !tbaa !321
  %33 = icmp slt i32 %32, 0, !dbg !432
  br i1 %33, label %34, label %66, !dbg !434

34:                                               ; preds = %31
  %35 = tail call ptr @__errno_location() #19, !dbg !435
  %36 = load i32, ptr %35, align 4, !dbg !435, !tbaa !156
  %37 = icmp eq i32 %36, 17, !dbg !438
  br i1 %37, label %40, label %38, !dbg !439

38:                                               ; preds = %34
  %39 = load ptr, ptr %29, align 8, !dbg !440, !tbaa !319
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.4, ptr noundef %39), !dbg !442
  br label %63, !dbg !443

40:                                               ; preds = %34
  br i1 %1, label %58, label %41, !dbg !444

41:                                               ; preds = %40
  %42 = tail call i32 @isatty(i32 noundef 2) #18, !dbg !445
  %43 = icmp eq i32 %42, 0, !dbg !445
  br i1 %43, label %47, label %44, !dbg !449

44:                                               ; preds = %41
  %45 = tail call i32 @isatty(i32 noundef 0) #18, !dbg !450
  %46 = icmp eq i32 %45, 0, !dbg !450
  br i1 %46, label %47, label %49, !dbg !451

47:                                               ; preds = %44, %41
  %48 = load ptr, ptr %29, align 8, !dbg !452, !tbaa !319
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str.5, ptr noundef %48), !dbg !454
  tail call void @llvm.dbg.value(metadata i32 -2, metadata !385, metadata !DIExpression()), !dbg !388
  br label %63, !dbg !455

49:                                               ; preds = %44
  %50 = load ptr, ptr @stderr, align 8, !dbg !456, !tbaa !161
  %51 = load ptr, ptr @program_invocation_name, align 8, !dbg !457, !tbaa !161
  %52 = load ptr, ptr %29, align 8, !dbg !458, !tbaa !319
  %53 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %50, ptr noundef nonnull @.str.6, ptr noundef %51, ptr noundef %52) #20, !dbg !459
  %54 = load ptr, ptr @stdin, align 8, !dbg !460, !tbaa !161
  %55 = tail call i32 @getc(ptr noundef %54), !dbg !467
  %56 = icmp eq i32 %55, 121, !dbg !468
  br i1 %56, label %58, label %57, !dbg !469

57:                                               ; preds = %49
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str.7), !dbg !470
  br label %63, !dbg !472

58:                                               ; preds = %49, %40
  %59 = tail call i32 @unlink(ptr noundef nonnull %0) #18, !dbg !473
  %60 = icmp eq i32 %59, 0, !dbg !475
  br i1 %60, label %31, label %61, !dbg !476

61:                                               ; preds = %58
  %62 = load ptr, ptr %29, align 8, !dbg !477, !tbaa !319
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.8, ptr noundef %62), !dbg !479
  br label %63, !dbg !480

63:                                               ; preds = %27, %61, %57, %47, %38
  %64 = phi i32 [ -1, %27 ], [ -1, %38 ], [ -1, %61 ], [ -1, %57 ], [ -2, %47 ], !dbg !388
  tail call void @llvm.dbg.value(metadata i32 %64, metadata !385, metadata !DIExpression()), !dbg !388
  call void @llvm.dbg.label(metadata !387), !dbg !481
  %65 = load ptr, ptr %29, align 8, !dbg !482, !tbaa !319
  tail call void @free(ptr noundef %65) #18, !dbg !483
  br label %66, !dbg !484

66:                                               ; preds = %31, %63, %7
  %67 = phi i32 [ 0, %7 ], [ %64, %63 ], [ 0, %31 ], !dbg !388
  ret i32 %67, !dbg !485
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.label(metadata) #11

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare !dbg !486 ptr @__errno_location() local_unnamed_addr #12

; Function Attrs: nounwind
declare !dbg !491 i32 @isatty(i32 noundef) local_unnamed_addr #13

; Function Attrs: nofree nounwind
declare !dbg !495 noundef i32 @fprintf(ptr nocapture noundef, ptr nocapture noundef readonly, ...) local_unnamed_addr #5

; Function Attrs: nofree nounwind
declare !dbg !549 noundef i32 @unlink(ptr nocapture noundef readonly) local_unnamed_addr #5

; Function Attrs: nounwind uwtable
define noundef i32 @map_file_contents(ptr nocapture noundef %0, i64 noundef %1) local_unnamed_addr #3 !dbg !552 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !556, metadata !DIExpression()), !dbg !558
  tail call void @llvm.dbg.value(metadata i64 %1, metadata !557, metadata !DIExpression()), !dbg !558
  %3 = icmp eq i64 %1, 0, !dbg !559
  br i1 %3, label %4, label %6, !dbg !561

4:                                                ; preds = %2
  %5 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 5, !dbg !562
  store i64 0, ptr %5, align 8, !dbg !564, !tbaa !565
  br label %21, !dbg !566

6:                                                ; preds = %2
  %7 = load i32, ptr %0, align 8, !dbg !567, !tbaa !321
  %8 = tail call ptr @mmap64(ptr noundef null, i64 noundef %1, i32 noundef 1, i32 noundef 1, i32 noundef %7, i64 noundef 0) #18, !dbg !568
  %9 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 4, !dbg !569
  store ptr %8, ptr %9, align 8, !dbg !570, !tbaa !308
  %10 = icmp eq ptr %8, inttoptr (i64 -1 to ptr), !dbg !571
  br i1 %10, label %11, label %19, !dbg !573

11:                                               ; preds = %6
  store ptr null, ptr %9, align 8, !dbg !574, !tbaa !308
  %12 = tail call ptr @__errno_location() #19, !dbg !576
  %13 = load i32, ptr %12, align 4, !dbg !576, !tbaa !156
  %14 = icmp eq i32 %13, 12, !dbg !578
  %15 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1, !dbg !579
  %16 = load ptr, ptr %15, align 8, !dbg !579, !tbaa !319
  br i1 %14, label %17, label %18, !dbg !580

17:                                               ; preds = %11
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str.9, ptr noundef %16), !dbg !581
  br label %21, !dbg !583

18:                                               ; preds = %11
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.10, ptr noundef %16), !dbg !584
  br label %21

19:                                               ; preds = %6
  %20 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 5, !dbg !586
  store i64 %1, ptr %20, align 8, !dbg !587, !tbaa !565
  br label %21, !dbg !588

21:                                               ; preds = %17, %18, %19, %4
  %22 = phi i32 [ 0, %4 ], [ 0, %19 ], [ -1, %18 ], [ -1, %17 ], !dbg !558
  ret i32 %22, !dbg !589
}

; Function Attrs: nounwind
declare !dbg !590 ptr @mmap64(ptr noundef, i64 noundef, i32 noundef, i32 noundef, i32 noundef, i64 noundef) local_unnamed_addr #13

; Function Attrs: nounwind uwtable
define i64 @xread(ptr nocapture noundef readonly %0, ptr nocapture noundef %1, i64 noundef %2) local_unnamed_addr #3 !dbg !594 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !600, metadata !DIExpression()), !dbg !607
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !601, metadata !DIExpression()), !dbg !607
  tail call void @llvm.dbg.value(metadata i64 %2, metadata !602, metadata !DIExpression()), !dbg !607
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !603, metadata !DIExpression()), !dbg !607
  tail call void @llvm.dbg.value(metadata i64 %2, metadata !604, metadata !DIExpression()), !dbg !607
  %4 = icmp eq i64 %2, 0, !dbg !608
  br i1 %4, label %30, label %5, !dbg !609

5:                                                ; preds = %3
  %6 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1
  br label %7, !dbg !609

7:                                                ; preds = %5, %28
  %8 = phi i64 [ %2, %5 ], [ %26, %28 ]
  %9 = phi ptr [ %1, %5 ], [ %25, %28 ]
  tail call void @llvm.dbg.value(metadata i64 %8, metadata !602, metadata !DIExpression()), !dbg !607
  tail call void @llvm.dbg.value(metadata ptr %9, metadata !603, metadata !DIExpression()), !dbg !607
  %10 = load i32, ptr %0, align 8, !dbg !610, !tbaa !321
  %11 = tail call i64 @llvm.umin.i64(i64 %8, i64 2147483647), !dbg !611
  %12 = tail call i64 @read(i32 noundef %10, ptr noundef %9, i64 noundef %11) #18, !dbg !612
  tail call void @llvm.dbg.value(metadata i64 %12, metadata !605, metadata !DIExpression()), !dbg !613
  %13 = icmp eq i64 %12, 0, !dbg !614
  br i1 %13, label %24, label %14, !dbg !616

14:                                               ; preds = %7
  %15 = icmp slt i64 %12, 0, !dbg !617
  br i1 %15, label %16, label %21, !dbg !619

16:                                               ; preds = %14
  %17 = tail call ptr @__errno_location() #19, !dbg !620
  %18 = load i32, ptr %17, align 4, !dbg !620, !tbaa !156
  switch i32 %18, label %19 [
    i32 11, label %24
    i32 4, label %24
  ], !dbg !623, !llvm.loop !624

19:                                               ; preds = %16
  %20 = load ptr, ptr %6, align 8, !dbg !627, !tbaa !319
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.11, ptr noundef %20), !dbg !628
  br label %24, !dbg !629

21:                                               ; preds = %14
  %22 = getelementptr inbounds i8, ptr %9, i64 %12, !dbg !630
  tail call void @llvm.dbg.value(metadata ptr %22, metadata !603, metadata !DIExpression()), !dbg !607
  %23 = sub i64 %8, %12, !dbg !631
  tail call void @llvm.dbg.value(metadata i64 %23, metadata !602, metadata !DIExpression()), !dbg !607
  br label %24, !dbg !625

24:                                               ; preds = %16, %16, %7, %21, %19
  %25 = phi ptr [ %9, %19 ], [ %22, %21 ], [ %9, %7 ], [ %9, %16 ], [ %9, %16 ], !dbg !607
  %26 = phi i64 [ %8, %19 ], [ %23, %21 ], [ %8, %7 ], [ %8, %16 ], [ %8, %16 ]
  %27 = phi i32 [ 1, %19 ], [ 0, %21 ], [ 3, %7 ], [ 2, %16 ], [ 2, %16 ]
  tail call void @llvm.dbg.value(metadata i64 %26, metadata !602, metadata !DIExpression()), !dbg !607
  tail call void @llvm.dbg.value(metadata ptr %25, metadata !603, metadata !DIExpression()), !dbg !607
  switch i32 %27, label %33 [
    i32 0, label %28
    i32 3, label %30
    i32 2, label %28
  ]

28:                                               ; preds = %24, %24
  tail call void @llvm.dbg.value(metadata i64 %26, metadata !602, metadata !DIExpression()), !dbg !607
  tail call void @llvm.dbg.value(metadata ptr %25, metadata !603, metadata !DIExpression()), !dbg !607
  %29 = icmp eq i64 %26, 0, !dbg !608
  br i1 %29, label %30, label %7, !dbg !609, !llvm.loop !624

30:                                               ; preds = %28, %24, %3
  %31 = phi i64 [ 0, %3 ], [ 0, %28 ], [ %26, %24 ]
  tail call void @llvm.dbg.value(metadata i64 %31, metadata !602, metadata !DIExpression()), !dbg !607
  %32 = sub i64 %2, %31, !dbg !632
  br label %33, !dbg !633

33:                                               ; preds = %24, %30
  %34 = phi i64 [ %32, %30 ], [ -1, %24 ]
  ret i64 %34, !dbg !634
}

; Function Attrs: nofree
declare !dbg !635 noundef i64 @read(i32 noundef, ptr nocapture noundef, i64 noundef) local_unnamed_addr #9

; Function Attrs: nounwind uwtable
define noundef i32 @full_write(ptr nocapture noundef readonly %0, ptr nocapture noundef readonly %1, i64 noundef %2) local_unnamed_addr #3 !dbg !638 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !644, metadata !DIExpression()), !dbg !650
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !645, metadata !DIExpression()), !dbg !650
  tail call void @llvm.dbg.value(metadata i64 %2, metadata !646, metadata !DIExpression()), !dbg !650
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !647, metadata !DIExpression()), !dbg !650
  %4 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1
  br label %5, !dbg !651

5:                                                ; preds = %19, %3
  %6 = phi i64 [ %2, %3 ], [ %20, %19 ]
  %7 = phi ptr [ %1, %3 ], [ %21, %19 ], !dbg !652
  tail call void @llvm.dbg.value(metadata ptr %7, metadata !647, metadata !DIExpression()), !dbg !650
  tail call void @llvm.dbg.value(metadata i64 %6, metadata !646, metadata !DIExpression()), !dbg !650
  %8 = icmp eq i64 %6, 0, !dbg !653
  br i1 %8, label %22, label %9, !dbg !651

9:                                                ; preds = %5
  %10 = load i32, ptr %0, align 8, !dbg !654, !tbaa !321
  %11 = tail call i64 @llvm.umin.i64(i64 %6, i64 2147483647), !dbg !655
  %12 = tail call i64 @write(i32 noundef %10, ptr noundef %7, i64 noundef %11) #18, !dbg !656
  tail call void @llvm.dbg.value(metadata i64 %12, metadata !648, metadata !DIExpression()), !dbg !657
  %13 = icmp sgt i64 %12, 0, !dbg !658
  br i1 %13, label %16, label %14, !dbg !660

14:                                               ; preds = %9
  %15 = load ptr, ptr %4, align 8, !dbg !661, !tbaa !319
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.12, ptr noundef %15), !dbg !663
  br label %19, !dbg !664

16:                                               ; preds = %9
  %17 = getelementptr inbounds i8, ptr %7, i64 %12, !dbg !665
  tail call void @llvm.dbg.value(metadata ptr %17, metadata !647, metadata !DIExpression()), !dbg !650
  %18 = sub i64 %6, %12, !dbg !666
  tail call void @llvm.dbg.value(metadata i64 %18, metadata !646, metadata !DIExpression()), !dbg !650
  br label %19, !dbg !667

19:                                               ; preds = %16, %14
  %20 = phi i64 [ %6, %14 ], [ %18, %16 ]
  %21 = phi ptr [ %7, %14 ], [ %17, %16 ], !dbg !650
  tail call void @llvm.dbg.value(metadata ptr %21, metadata !647, metadata !DIExpression()), !dbg !650
  tail call void @llvm.dbg.value(metadata i64 %20, metadata !646, metadata !DIExpression()), !dbg !650
  br i1 %13, label %5, label %22, !llvm.loop !668

22:                                               ; preds = %5, %19
  %23 = phi i32 [ -1, %19 ], [ 0, %5 ], !dbg !650
  ret i32 %23, !dbg !669
}

; Function Attrs: nofree
declare !dbg !670 noundef i64 @write(i32 noundef, ptr nocapture noundef readonly, i64 noundef) local_unnamed_addr #9

; Function Attrs: nounwind uwtable
define noundef i32 @xclose(ptr nocapture noundef %0) local_unnamed_addr #3 !dbg !673 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !677, metadata !DIExpression()), !dbg !679
  tail call void @llvm.dbg.value(metadata i32 0, metadata !678, metadata !DIExpression()), !dbg !679
  %2 = load i32, ptr %0, align 8, !dbg !680, !tbaa !321
  %3 = icmp sgt i32 %2, -1, !dbg !682
  br i1 %3, label %4, label %25, !dbg !683

4:                                                ; preds = %1
  %5 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 2, !dbg !684
  %6 = load i8, ptr %5, align 8, !dbg !684, !tbaa !316, !range !685, !noundef !686
  %7 = icmp eq i8 %6, 0, !dbg !684
  br i1 %7, label %8, label %25, !dbg !687

8:                                                ; preds = %4
  %9 = tail call i32 @close(i32 noundef %2) #18, !dbg !688
  %10 = icmp eq i32 %9, 0, !dbg !691
  br i1 %10, label %14, label %11, !dbg !692

11:                                               ; preds = %8
  %12 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1, !dbg !693
  %13 = load ptr, ptr %12, align 8, !dbg !693, !tbaa !319
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.13, ptr noundef %13), !dbg !695
  tail call void @llvm.dbg.value(metadata i32 -1, metadata !678, metadata !DIExpression()), !dbg !679
  br label %14, !dbg !696

14:                                               ; preds = %11, %8
  %15 = phi i32 [ -1, %11 ], [ 0, %8 ], !dbg !679
  tail call void @llvm.dbg.value(metadata i32 %15, metadata !678, metadata !DIExpression()), !dbg !679
  %16 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1, !dbg !697
  %17 = load ptr, ptr %16, align 8, !dbg !697, !tbaa !319
  tail call void @free(ptr noundef %17) #18, !dbg !698
  %18 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 4, !dbg !699
  %19 = load ptr, ptr %18, align 8, !dbg !699, !tbaa !308
  %20 = icmp eq ptr %19, null, !dbg !701
  br i1 %20, label %25, label %21, !dbg !702

21:                                               ; preds = %14
  %22 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 5, !dbg !703
  %23 = load i64, ptr %22, align 8, !dbg !703, !tbaa !565
  %24 = tail call i32 @munmap(ptr noundef nonnull %19, i64 noundef %23) #18, !dbg !705
  store ptr null, ptr %18, align 8, !dbg !706, !tbaa !308
  br label %25, !dbg !707

25:                                               ; preds = %14, %21, %4, %1
  %26 = phi i32 [ 0, %4 ], [ %15, %21 ], [ %15, %14 ], [ 0, %1 ], !dbg !679
  tail call void @llvm.dbg.value(metadata i32 %26, metadata !678, metadata !DIExpression()), !dbg !679
  store i32 -1, ptr %0, align 8, !dbg !708, !tbaa !321
  %27 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1, !dbg !709
  store ptr null, ptr %27, align 8, !dbg !710, !tbaa !319
  ret i32 %26, !dbg !711
}

declare !dbg !712 i32 @close(i32 noundef) local_unnamed_addr #14

; Function Attrs: nounwind
declare !dbg !713 i32 @munmap(ptr noundef, i64 noundef) local_unnamed_addr #13

; Function Attrs: nofree nounwind uwtable
define i32 @parse_compression_level(i8 noundef signext %0, ptr noundef %1) local_unnamed_addr #0 !dbg !716 {
  tail call void @llvm.dbg.value(metadata i8 %0, metadata !720, metadata !DIExpression()), !dbg !724
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !721, metadata !DIExpression()), !dbg !724
  %3 = sext i8 %0 to i32, !dbg !725
  %4 = add nsw i32 %3, -48, !dbg !726
  %5 = sext i32 %4 to i64, !dbg !725
  tail call void @llvm.dbg.value(metadata i64 %5, metadata !722, metadata !DIExpression()), !dbg !724
  %6 = icmp eq ptr %1, null, !dbg !727
  %7 = select i1 %6, ptr @.str.14, ptr %1, !dbg !729
  tail call void @llvm.dbg.value(metadata ptr %7, metadata !721, metadata !DIExpression()), !dbg !724
  tail call void @llvm.dbg.value(metadata ptr %7, metadata !723, metadata !DIExpression()), !dbg !724
  tail call void @llvm.dbg.value(metadata i64 %5, metadata !722, metadata !DIExpression()), !dbg !724
  %8 = load i8, ptr %7, align 1, !dbg !730, !tbaa !347
  %9 = add i8 %8, -48, !dbg !733
  %10 = icmp ult i8 %9, 10, !dbg !733
  br i1 %10, label %11, label %23, !dbg !733

11:                                               ; preds = %2, %11
  %12 = phi i8 [ %20, %11 ], [ %8, %2 ]
  %13 = phi ptr [ %19, %11 ], [ %7, %2 ]
  %14 = phi i64 [ %18, %11 ], [ %5, %2 ]
  tail call void @llvm.dbg.value(metadata ptr %13, metadata !723, metadata !DIExpression()), !dbg !724
  tail call void @llvm.dbg.value(metadata i64 %14, metadata !722, metadata !DIExpression()), !dbg !724
  %15 = mul i64 %14, 10, !dbg !734
  %16 = add nsw i8 %12, -48, !dbg !735
  %17 = zext nneg i8 %16 to i64, !dbg !735
  %18 = add i64 %15, %17, !dbg !736
  tail call void @llvm.dbg.value(metadata i64 %18, metadata !722, metadata !DIExpression()), !dbg !724
  %19 = getelementptr inbounds i8, ptr %13, i64 1, !dbg !737
  tail call void @llvm.dbg.value(metadata ptr %19, metadata !723, metadata !DIExpression()), !dbg !724
  %20 = load i8, ptr %19, align 1, !dbg !730, !tbaa !347
  %21 = add i8 %20, -48, !dbg !733
  %22 = icmp ult i8 %21, 10, !dbg !733
  br i1 %22, label %11, label %23, !dbg !733, !llvm.loop !738

23:                                               ; preds = %11, %2
  %24 = phi i64 [ %5, %2 ], [ %18, %11 ], !dbg !724
  %25 = phi i8 [ %8, %2 ], [ %20, %11 ], !dbg !730
  %26 = add i64 %24, -1, !dbg !741
  %27 = icmp ult i64 %26, 12, !dbg !741
  %28 = icmp eq i8 %25, 0
  %29 = and i1 %27, %28, !dbg !741
  br i1 %29, label %31, label %30, !dbg !741

30:                                               ; preds = %23
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str.15, i32 noundef %3, ptr noundef nonnull %7), !dbg !743
  br label %33, !dbg !745

31:                                               ; preds = %23
  %32 = trunc i64 %24 to i32, !dbg !746
  br label %33, !dbg !747

33:                                               ; preds = %31, %30
  %34 = phi i32 [ 0, %30 ], [ %32, %31 ], !dbg !724
  ret i32 %34, !dbg !748
}

; Function Attrs: nounwind uwtable
define ptr @alloc_compressor(i32 noundef %0) local_unnamed_addr #3 !dbg !749 {
  tail call void @llvm.dbg.value(metadata i32 %0, metadata !756, metadata !DIExpression()), !dbg !758
  %2 = tail call ptr @libdeflate_alloc_compressor(i32 noundef %0) #18, !dbg !759
  tail call void @llvm.dbg.value(metadata ptr %2, metadata !757, metadata !DIExpression()), !dbg !758
  %3 = icmp eq ptr %2, null, !dbg !760
  br i1 %3, label %4, label %5, !dbg !762

4:                                                ; preds = %1
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.16, i32 noundef %0), !dbg !763
  br label %5, !dbg !765

5:                                                ; preds = %4, %1
  ret ptr %2, !dbg !766
}

declare !dbg !767 ptr @libdeflate_alloc_compressor(i32 noundef) local_unnamed_addr #14

; Function Attrs: nounwind uwtable
define ptr @alloc_decompressor() local_unnamed_addr #3 !dbg !768 {
  %1 = tail call ptr @libdeflate_alloc_decompressor() #18, !dbg !775
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !774, metadata !DIExpression()), !dbg !776
  %2 = icmp eq ptr %1, null, !dbg !777
  br i1 %2, label %3, label %4, !dbg !779

3:                                                ; preds = %0
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.17), !dbg !780
  br label %4, !dbg !780

4:                                                ; preds = %3, %0
  ret ptr %1, !dbg !781
}

declare !dbg !782 ptr @libdeflate_alloc_decompressor() local_unnamed_addr #14

; Function Attrs: nofree nounwind
declare !dbg !783 noundef i32 @vfprintf(ptr nocapture noundef, ptr nocapture noundef readonly, ptr noundef) local_unnamed_addr #5

; Function Attrs: nounwind
declare !dbg !786 ptr @strerror(i32 noundef) local_unnamed_addr #13

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare !dbg !789 i64 @strlen(ptr nocapture noundef) local_unnamed_addr #8

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #15

; Function Attrs: nofree nounwind
declare !dbg !792 noundef i32 @getc(ptr nocapture noundef) local_unnamed_addr #5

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
!167 = !DILocation(line: 71, column: 11, scope: !168, inlinedAt: !154)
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
!189 = !DILocation(line: 69, column: 11, scope: !168, inlinedAt: !182)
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
!345 = !DILocation(line: 194, column: 6, scope: !325, inlinedAt: !332)
!346 = !DILocation(line: 196, column: 12, scope: !325, inlinedAt: !332)
!347 = !{!158, !158, i64 0}
!348 = !DILocation(line: 197, column: 11, scope: !325, inlinedAt: !332)
!349 = !DILocation(line: 197, column: 2, scope: !325, inlinedAt: !332)
!350 = !DILocation(line: 198, column: 2, scope: !325, inlinedAt: !332)
!351 = !DILocation(line: 198, column: 18, scope: !325, inlinedAt: !332)
!352 = !DILocation(line: 199, column: 2, scope: !325, inlinedAt: !332)
!353 = !DILocation(line: 199, column: 22, scope: !325, inlinedAt: !332)
!354 = !DILocation(line: 200, column: 2, scope: !325, inlinedAt: !332)
!355 = !DILocation(line: 221, column: 8, scope: !288)
!356 = !DILocation(line: 221, column: 13, scope: !288)
!357 = !DILocation(line: 222, column: 17, scope: !358)
!358 = distinct !DILexicalBlock(scope: !288, file: !2, line: 222, column: 6)
!359 = !DILocation(line: 222, column: 6, scope: !288)
!360 = !DILocation(line: 225, column: 69, scope: !288)
!361 = !DILocation(line: 225, column: 13, scope: !288)
!362 = !DILocation(line: 225, column: 11, scope: !288)
!363 = !DILocation(line: 227, column: 15, scope: !364)
!364 = distinct !DILexicalBlock(scope: !288, file: !2, line: 227, column: 6)
!365 = !DILocation(line: 227, column: 6, scope: !288)
!366 = !DILocation(line: 228, column: 51, scope: !367)
!367 = distinct !DILexicalBlock(scope: !364, file: !2, line: 227, column: 20)
!368 = !DILocation(line: 228, column: 3, scope: !367)
!369 = !DILocation(line: 229, column: 14, scope: !367)
!370 = !DILocation(line: 229, column: 3, scope: !367)
!371 = !DILocation(line: 230, column: 3, scope: !367)
!372 = !DILocation(line: 238, column: 1, scope: !288)
!373 = !DISubprogram(name: "open", linkageName: "open64", scope: !374, file: !374, line: 212, type: !375, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!374 = !DIFile(filename: "/usr/include/fcntl.h", directory: "", checksumkind: CSK_MD5, checksum: "aa7b606679f16283f5b29fcd37124425")
!375 = !DISubroutineType(types: !376)
!376 = !{!152, !112, !152, null}
!377 = !DISubprogram(name: "free", scope: !216, file: !216, line: 687, type: !378, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!378 = !DISubroutineType(types: !379)
!379 = !{null, !39}
!380 = distinct !DISubprogram(name: "xopen_for_write", scope: !2, file: !2, line: 242, type: !289, scopeLine: 243, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !36, retainedNodes: !381)
!381 = !{!382, !383, !384, !385, !386, !387}
!382 = !DILocalVariable(name: "path", arg: 1, scope: !380, file: !2, line: 242, type: !112)
!383 = !DILocalVariable(name: "overwrite", arg: 2, scope: !380, file: !2, line: 242, type: !146)
!384 = !DILocalVariable(name: "strm", arg: 3, scope: !380, file: !2, line: 242, type: !291)
!385 = !DILocalVariable(name: "ret", scope: !380, file: !2, line: 244, type: !152)
!386 = !DILabel(scope: !380, name: "retry", file: !2, line: 263)
!387 = !DILabel(scope: !380, name: "err", file: !2, line: 295)
!388 = !DILocation(line: 0, scope: !380)
!389 = !DILocation(line: 246, column: 8, scope: !380)
!390 = !DILocation(line: 246, column: 17, scope: !380)
!391 = !DILocation(line: 248, column: 11, scope: !392)
!392 = distinct !DILexicalBlock(scope: !380, file: !2, line: 248, column: 6)
!393 = !DILocation(line: 248, column: 6, scope: !380)
!394 = !DILocation(line: 249, column: 28, scope: !395)
!395 = distinct !DILexicalBlock(scope: !392, file: !2, line: 248, column: 20)
!396 = !DILocation(line: 250, column: 9, scope: !395)
!397 = !DILocation(line: 250, column: 14, scope: !395)
!398 = !DILocation(line: 251, column: 12, scope: !395)
!399 = !DILocation(line: 255, column: 3, scope: !395)
!400 = !DILocation(line: 258, column: 27, scope: !380)
!401 = !DILocation(line: 0, scope: !325, inlinedAt: !402)
!402 = distinct !DILocation(line: 260, column: 15, scope: !380)
!403 = !DILocation(line: 190, column: 15, scope: !325, inlinedAt: !402)
!404 = !DILocation(line: 193, column: 32, scope: !325, inlinedAt: !402)
!405 = !DILocation(line: 0, scope: !195, inlinedAt: !406)
!406 = distinct !DILocation(line: 193, column: 11, scope: !325, inlinedAt: !402)
!407 = !DILocation(line: 102, column: 12, scope: !195, inlinedAt: !406)
!408 = !DILocation(line: 103, column: 8, scope: !206, inlinedAt: !406)
!409 = !DILocation(line: 103, column: 16, scope: !206, inlinedAt: !406)
!410 = !DILocation(line: 104, column: 7, scope: !206, inlinedAt: !406)
!411 = !DILocation(line: 104, column: 3, scope: !206, inlinedAt: !406)
!412 = !DILocation(line: 105, column: 8, scope: !211, inlinedAt: !406)
!413 = !DILocation(line: 105, column: 6, scope: !195, inlinedAt: !406)
!414 = !DILocation(line: 106, column: 3, scope: !211, inlinedAt: !406)
!415 = !DILocation(line: 194, column: 6, scope: !325, inlinedAt: !402)
!416 = !DILocation(line: 196, column: 12, scope: !325, inlinedAt: !402)
!417 = !DILocation(line: 197, column: 11, scope: !325, inlinedAt: !402)
!418 = !DILocation(line: 197, column: 2, scope: !325, inlinedAt: !402)
!419 = !DILocation(line: 198, column: 2, scope: !325, inlinedAt: !402)
!420 = !DILocation(line: 198, column: 18, scope: !325, inlinedAt: !402)
!421 = !DILocation(line: 199, column: 2, scope: !325, inlinedAt: !402)
!422 = !DILocation(line: 199, column: 22, scope: !325, inlinedAt: !402)
!423 = !DILocation(line: 200, column: 2, scope: !325, inlinedAt: !402)
!424 = !DILocation(line: 260, column: 8, scope: !380)
!425 = !DILocation(line: 260, column: 13, scope: !380)
!426 = !DILocation(line: 261, column: 17, scope: !427)
!427 = distinct !DILexicalBlock(scope: !380, file: !2, line: 261, column: 6)
!428 = !DILocation(line: 261, column: 6, scope: !380)
!429 = !DILocation(line: 263, column: 1, scope: !380)
!430 = !DILocation(line: 264, column: 13, scope: !380)
!431 = !DILocation(line: 264, column: 11, scope: !380)
!432 = !DILocation(line: 266, column: 15, scope: !433)
!433 = distinct !DILexicalBlock(scope: !380, file: !2, line: 266, column: 6)
!434 = !DILocation(line: 266, column: 6, scope: !380)
!435 = !DILocation(line: 267, column: 7, scope: !436)
!436 = distinct !DILexicalBlock(scope: !437, file: !2, line: 267, column: 7)
!437 = distinct !DILexicalBlock(scope: !433, file: !2, line: 266, column: 20)
!438 = !DILocation(line: 267, column: 13, scope: !436)
!439 = !DILocation(line: 267, column: 7, scope: !437)
!440 = !DILocation(line: 268, column: 52, scope: !441)
!441 = distinct !DILexicalBlock(scope: !436, file: !2, line: 267, column: 24)
!442 = !DILocation(line: 268, column: 4, scope: !441)
!443 = !DILocation(line: 269, column: 4, scope: !441)
!444 = !DILocation(line: 271, column: 7, scope: !437)
!445 = !DILocation(line: 272, column: 9, scope: !446)
!446 = distinct !DILexicalBlock(scope: !447, file: !2, line: 272, column: 8)
!447 = distinct !DILexicalBlock(scope: !448, file: !2, line: 271, column: 19)
!448 = distinct !DILexicalBlock(scope: !437, file: !2, line: 271, column: 7)
!449 = !DILocation(line: 272, column: 31, scope: !446)
!450 = !DILocation(line: 272, column: 35, scope: !446)
!451 = !DILocation(line: 272, column: 8, scope: !447)
!452 = !DILocation(line: 274, column: 15, scope: !453)
!453 = distinct !DILexicalBlock(scope: !446, file: !2, line: 272, column: 57)
!454 = !DILocation(line: 273, column: 5, scope: !453)
!455 = !DILocation(line: 276, column: 5, scope: !453)
!456 = !DILocation(line: 278, column: 12, scope: !447)
!457 = !DILocation(line: 280, column: 5, scope: !447)
!458 = !DILocation(line: 280, column: 36, scope: !447)
!459 = !DILocation(line: 278, column: 4, scope: !447)
!460 = !DILocation(line: 49, column: 16, scope: !461, inlinedAt: !465)
!461 = distinct !DISubprogram(name: "getchar", scope: !462, file: !462, line: 47, type: !463, scopeLine: 48, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !36)
!462 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/stdio.h", directory: "", checksumkind: CSK_MD5, checksum: "482f6cda8975d1ad2408a10cdc1e14ac")
!463 = !DISubroutineType(types: !464)
!464 = !{!152}
!465 = distinct !DILocation(line: 281, column: 8, scope: !466)
!466 = distinct !DILexicalBlock(scope: !447, file: !2, line: 281, column: 8)
!467 = !DILocation(line: 49, column: 10, scope: !461, inlinedAt: !465)
!468 = !DILocation(line: 281, column: 18, scope: !466)
!469 = !DILocation(line: 281, column: 8, scope: !447)
!470 = !DILocation(line: 282, column: 5, scope: !471)
!471 = distinct !DILexicalBlock(scope: !466, file: !2, line: 281, column: 26)
!472 = !DILocation(line: 283, column: 5, scope: !471)
!473 = !DILocation(line: 286, column: 7, scope: !474)
!474 = distinct !DILexicalBlock(scope: !437, file: !2, line: 286, column: 7)
!475 = !DILocation(line: 286, column: 21, scope: !474)
!476 = !DILocation(line: 286, column: 7, scope: !437)
!477 = !DILocation(line: 287, column: 44, scope: !478)
!478 = distinct !DILexicalBlock(scope: !474, file: !2, line: 286, column: 27)
!479 = !DILocation(line: 287, column: 4, scope: !478)
!480 = !DILocation(line: 288, column: 4, scope: !478)
!481 = !DILocation(line: 295, column: 1, scope: !380)
!482 = !DILocation(line: 296, column: 13, scope: !380)
!483 = !DILocation(line: 296, column: 2, scope: !380)
!484 = !DILocation(line: 297, column: 2, scope: !380)
!485 = !DILocation(line: 298, column: 1, scope: !380)
!486 = !DISubprogram(name: "__errno_location", scope: !487, file: !487, line: 37, type: !488, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!487 = !DIFile(filename: "/usr/include/errno.h", directory: "", checksumkind: CSK_MD5, checksum: "047d5cf117ed2ec1460c1b2e072a4e50")
!488 = !DISubroutineType(types: !489)
!489 = !{!490}
!490 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !152, size: 64)
!491 = !DISubprogram(name: "isatty", scope: !492, file: !492, line: 809, type: !493, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!492 = !DIFile(filename: "/usr/include/unistd.h", directory: "", checksumkind: CSK_MD5, checksum: "877e832a8bb8424f9180387a13787475")
!493 = !DISubroutineType(types: !494)
!494 = !{!152, !152}
!495 = !DISubprogram(name: "fprintf", scope: !496, file: !496, line: 357, type: !497, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!496 = !DIFile(filename: "/usr/include/stdio.h", directory: "", checksumkind: CSK_MD5, checksum: "1e435c46987a169d9f9186f63a512303")
!497 = !DISubroutineType(types: !498)
!498 = !{!152, !499, !548, null}
!499 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !500)
!500 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !501, size: 64)
!501 = !DIDerivedType(tag: DW_TAG_typedef, name: "FILE", file: !502, line: 7, baseType: !503)
!502 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/types/FILE.h", directory: "", checksumkind: CSK_MD5, checksum: "571f9fb6223c42439075fdde11a0de5d")
!503 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_IO_FILE", file: !504, line: 49, size: 1728, elements: !505)
!504 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/types/struct_FILE.h", directory: "", checksumkind: CSK_MD5, checksum: "7a6d4a00a37ee6b9a40cd04bd01f5d00")
!505 = !{!506, !507, !508, !509, !510, !511, !512, !513, !514, !515, !516, !517, !518, !521, !523, !524, !525, !527, !529, !531, !532, !535, !537, !540, !543, !544, !545, !546, !547}
!506 = !DIDerivedType(tag: DW_TAG_member, name: "_flags", scope: !503, file: !504, line: 51, baseType: !152, size: 32)
!507 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_read_ptr", scope: !503, file: !504, line: 54, baseType: !287, size: 64, offset: 64)
!508 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_read_end", scope: !503, file: !504, line: 55, baseType: !287, size: 64, offset: 128)
!509 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_read_base", scope: !503, file: !504, line: 56, baseType: !287, size: 64, offset: 192)
!510 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_write_base", scope: !503, file: !504, line: 57, baseType: !287, size: 64, offset: 256)
!511 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_write_ptr", scope: !503, file: !504, line: 58, baseType: !287, size: 64, offset: 320)
!512 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_write_end", scope: !503, file: !504, line: 59, baseType: !287, size: 64, offset: 384)
!513 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_buf_base", scope: !503, file: !504, line: 60, baseType: !287, size: 64, offset: 448)
!514 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_buf_end", scope: !503, file: !504, line: 61, baseType: !287, size: 64, offset: 512)
!515 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_save_base", scope: !503, file: !504, line: 64, baseType: !287, size: 64, offset: 576)
!516 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_backup_base", scope: !503, file: !504, line: 65, baseType: !287, size: 64, offset: 640)
!517 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_save_end", scope: !503, file: !504, line: 66, baseType: !287, size: 64, offset: 704)
!518 = !DIDerivedType(tag: DW_TAG_member, name: "_markers", scope: !503, file: !504, line: 68, baseType: !519, size: 64, offset: 768)
!519 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !520, size: 64)
!520 = !DICompositeType(tag: DW_TAG_structure_type, name: "_IO_marker", file: !504, line: 36, flags: DIFlagFwdDecl)
!521 = !DIDerivedType(tag: DW_TAG_member, name: "_chain", scope: !503, file: !504, line: 70, baseType: !522, size: 64, offset: 832)
!522 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !503, size: 64)
!523 = !DIDerivedType(tag: DW_TAG_member, name: "_fileno", scope: !503, file: !504, line: 72, baseType: !152, size: 32, offset: 896)
!524 = !DIDerivedType(tag: DW_TAG_member, name: "_flags2", scope: !503, file: !504, line: 73, baseType: !152, size: 32, offset: 928)
!525 = !DIDerivedType(tag: DW_TAG_member, name: "_old_offset", scope: !503, file: !504, line: 74, baseType: !526, size: 64, offset: 960)
!526 = !DIDerivedType(tag: DW_TAG_typedef, name: "__off_t", file: !45, line: 152, baseType: !227)
!527 = !DIDerivedType(tag: DW_TAG_member, name: "_cur_column", scope: !503, file: !504, line: 77, baseType: !528, size: 16, offset: 1024)
!528 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!529 = !DIDerivedType(tag: DW_TAG_member, name: "_vtable_offset", scope: !503, file: !504, line: 78, baseType: !530, size: 8, offset: 1040)
!530 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!531 = !DIDerivedType(tag: DW_TAG_member, name: "_shortbuf", scope: !503, file: !504, line: 79, baseType: !79, size: 8, offset: 1048)
!532 = !DIDerivedType(tag: DW_TAG_member, name: "_lock", scope: !503, file: !504, line: 81, baseType: !533, size: 64, offset: 1088)
!533 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !534, size: 64)
!534 = !DIDerivedType(tag: DW_TAG_typedef, name: "_IO_lock_t", file: !504, line: 43, baseType: null)
!535 = !DIDerivedType(tag: DW_TAG_member, name: "_offset", scope: !503, file: !504, line: 89, baseType: !536, size: 64, offset: 1152)
!536 = !DIDerivedType(tag: DW_TAG_typedef, name: "__off64_t", file: !45, line: 153, baseType: !227)
!537 = !DIDerivedType(tag: DW_TAG_member, name: "_codecvt", scope: !503, file: !504, line: 91, baseType: !538, size: 64, offset: 1216)
!538 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !539, size: 64)
!539 = !DICompositeType(tag: DW_TAG_structure_type, name: "_IO_codecvt", file: !504, line: 37, flags: DIFlagFwdDecl)
!540 = !DIDerivedType(tag: DW_TAG_member, name: "_wide_data", scope: !503, file: !504, line: 92, baseType: !541, size: 64, offset: 1280)
!541 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !542, size: 64)
!542 = !DICompositeType(tag: DW_TAG_structure_type, name: "_IO_wide_data", file: !504, line: 38, flags: DIFlagFwdDecl)
!543 = !DIDerivedType(tag: DW_TAG_member, name: "_freeres_list", scope: !503, file: !504, line: 93, baseType: !522, size: 64, offset: 1344)
!544 = !DIDerivedType(tag: DW_TAG_member, name: "_freeres_buf", scope: !503, file: !504, line: 94, baseType: !39, size: 64, offset: 1408)
!545 = !DIDerivedType(tag: DW_TAG_member, name: "__pad5", scope: !503, file: !504, line: 95, baseType: !198, size: 64, offset: 1472)
!546 = !DIDerivedType(tag: DW_TAG_member, name: "_mode", scope: !503, file: !504, line: 96, baseType: !152, size: 32, offset: 1536)
!547 = !DIDerivedType(tag: DW_TAG_member, name: "_unused2", scope: !503, file: !504, line: 98, baseType: !55, size: 160, offset: 1568)
!548 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !112)
!549 = !DISubprogram(name: "unlink", scope: !492, file: !492, line: 858, type: !550, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!550 = !DISubroutineType(types: !551)
!551 = !{!152, !112}
!552 = distinct !DISubprogram(name: "map_file_contents", scope: !2, file: !2, line: 302, type: !553, scopeLine: 303, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !36, retainedNodes: !555)
!553 = !DISubroutineType(types: !554)
!554 = !{!152, !291, !40}
!555 = !{!556, !557}
!556 = !DILocalVariable(name: "strm", arg: 1, scope: !552, file: !2, line: 302, type: !291)
!557 = !DILocalVariable(name: "size", arg: 2, scope: !552, file: !2, line: 302, type: !40)
!558 = !DILocation(line: 0, scope: !552)
!559 = !DILocation(line: 304, column: 11, scope: !560)
!560 = distinct !DILexicalBlock(scope: !552, file: !2, line: 304, column: 6)
!561 = !DILocation(line: 304, column: 6, scope: !552)
!562 = !DILocation(line: 305, column: 9, scope: !563)
!563 = distinct !DILexicalBlock(scope: !560, file: !2, line: 304, column: 17)
!564 = !DILocation(line: 305, column: 19, scope: !563)
!565 = !{!309, !237, i64 40}
!566 = !DILocation(line: 306, column: 3, scope: !563)
!567 = !DILocation(line: 333, column: 65, scope: !552)
!568 = !DILocation(line: 333, column: 19, scope: !552)
!569 = !DILocation(line: 333, column: 8, scope: !552)
!570 = !DILocation(line: 333, column: 17, scope: !552)
!571 = !DILocation(line: 334, column: 21, scope: !572)
!572 = distinct !DILexicalBlock(scope: !552, file: !2, line: 334, column: 6)
!573 = !DILocation(line: 334, column: 6, scope: !552)
!574 = !DILocation(line: 335, column: 18, scope: !575)
!575 = distinct !DILexicalBlock(scope: !572, file: !2, line: 334, column: 36)
!576 = !DILocation(line: 336, column: 7, scope: !577)
!577 = distinct !DILexicalBlock(scope: !575, file: !2, line: 336, column: 7)
!578 = !DILocation(line: 336, column: 13, scope: !577)
!579 = !DILocation(line: 0, scope: !577)
!580 = !DILocation(line: 336, column: 7, scope: !575)
!581 = !DILocation(line: 337, column: 4, scope: !582)
!582 = distinct !DILexicalBlock(scope: !577, file: !2, line: 336, column: 24)
!583 = !DILocation(line: 339, column: 3, scope: !582)
!584 = !DILocation(line: 340, column: 4, scope: !585)
!585 = distinct !DILexicalBlock(scope: !577, file: !2, line: 339, column: 10)
!586 = !DILocation(line: 351, column: 8, scope: !552)
!587 = !DILocation(line: 351, column: 18, scope: !552)
!588 = !DILocation(line: 352, column: 2, scope: !552)
!589 = !DILocation(line: 353, column: 1, scope: !552)
!590 = !DISubprogram(name: "mmap", linkageName: "mmap64", scope: !591, file: !591, line: 61, type: !592, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!591 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/sys/mman.h", directory: "", checksumkind: CSK_MD5, checksum: "64e45994f192915f7be4ea1b04420e3e")
!592 = !DISubroutineType(types: !593)
!593 = !{!39, !39, !198, !152, !152, !152, !536}
!594 = distinct !DISubprogram(name: "xread", scope: !2, file: !2, line: 360, type: !595, scopeLine: 361, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !36, retainedNodes: !599)
!595 = !DISubroutineType(types: !596)
!596 = !{!597, !291, !39, !198}
!597 = !DIDerivedType(tag: DW_TAG_typedef, name: "ssize_t", file: !496, line: 78, baseType: !598)
!598 = !DIDerivedType(tag: DW_TAG_typedef, name: "__ssize_t", file: !45, line: 194, baseType: !227)
!599 = !{!600, !601, !602, !603, !604, !605}
!600 = !DILocalVariable(name: "strm", arg: 1, scope: !594, file: !2, line: 360, type: !291)
!601 = !DILocalVariable(name: "buf", arg: 2, scope: !594, file: !2, line: 360, type: !39)
!602 = !DILocalVariable(name: "count", arg: 3, scope: !594, file: !2, line: 360, type: !198)
!603 = !DILocalVariable(name: "p", scope: !594, file: !2, line: 362, type: !287)
!604 = !DILocalVariable(name: "orig_count", scope: !594, file: !2, line: 363, type: !198)
!605 = !DILocalVariable(name: "res", scope: !606, file: !2, line: 366, type: !597)
!606 = distinct !DILexicalBlock(scope: !594, file: !2, line: 365, column: 21)
!607 = !DILocation(line: 0, scope: !594)
!608 = !DILocation(line: 365, column: 15, scope: !594)
!609 = !DILocation(line: 365, column: 2, scope: !594)
!610 = !DILocation(line: 366, column: 28, scope: !606)
!611 = !DILocation(line: 366, column: 35, scope: !606)
!612 = !DILocation(line: 366, column: 17, scope: !606)
!613 = !DILocation(line: 0, scope: !606)
!614 = !DILocation(line: 367, column: 11, scope: !615)
!615 = distinct !DILexicalBlock(scope: !606, file: !2, line: 367, column: 7)
!616 = !DILocation(line: 367, column: 7, scope: !606)
!617 = !DILocation(line: 369, column: 11, scope: !618)
!618 = distinct !DILexicalBlock(scope: !606, file: !2, line: 369, column: 7)
!619 = !DILocation(line: 369, column: 7, scope: !606)
!620 = !DILocation(line: 370, column: 8, scope: !621)
!621 = distinct !DILexicalBlock(scope: !622, file: !2, line: 370, column: 8)
!622 = distinct !DILexicalBlock(scope: !618, file: !2, line: 369, column: 16)
!623 = !DILocation(line: 370, column: 24, scope: !621)
!624 = distinct !{!624, !609, !625, !626}
!625 = !DILocation(line: 377, column: 2, scope: !594)
!626 = !{!"llvm.loop.unroll.disable"}
!627 = !DILocation(line: 372, column: 46, scope: !622)
!628 = !DILocation(line: 372, column: 4, scope: !622)
!629 = !DILocation(line: 373, column: 4, scope: !622)
!630 = !DILocation(line: 375, column: 5, scope: !606)
!631 = !DILocation(line: 376, column: 9, scope: !606)
!632 = !DILocation(line: 378, column: 20, scope: !594)
!633 = !DILocation(line: 378, column: 2, scope: !594)
!634 = !DILocation(line: 379, column: 1, scope: !594)
!635 = !DISubprogram(name: "read", scope: !492, file: !492, line: 371, type: !636, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!636 = !DISubroutineType(types: !637)
!637 = !{!597, !152, !39, !198}
!638 = distinct !DISubprogram(name: "full_write", scope: !2, file: !2, line: 383, type: !639, scopeLine: 384, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !36, retainedNodes: !643)
!639 = !DISubroutineType(types: !640)
!640 = !{!152, !291, !641, !198}
!641 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !642, size: 64)
!642 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!643 = !{!644, !645, !646, !647, !648}
!644 = !DILocalVariable(name: "strm", arg: 1, scope: !638, file: !2, line: 383, type: !291)
!645 = !DILocalVariable(name: "buf", arg: 2, scope: !638, file: !2, line: 383, type: !641)
!646 = !DILocalVariable(name: "count", arg: 3, scope: !638, file: !2, line: 383, type: !198)
!647 = !DILocalVariable(name: "p", scope: !638, file: !2, line: 385, type: !112)
!648 = !DILocalVariable(name: "res", scope: !649, file: !2, line: 388, type: !597)
!649 = distinct !DILexicalBlock(scope: !638, file: !2, line: 387, column: 21)
!650 = !DILocation(line: 0, scope: !638)
!651 = !DILocation(line: 387, column: 2, scope: !638)
!652 = !DILocation(line: 385, column: 14, scope: !638)
!653 = !DILocation(line: 387, column: 15, scope: !638)
!654 = !DILocation(line: 388, column: 29, scope: !649)
!655 = !DILocation(line: 388, column: 36, scope: !649)
!656 = !DILocation(line: 388, column: 17, scope: !649)
!657 = !DILocation(line: 0, scope: !649)
!658 = !DILocation(line: 389, column: 11, scope: !659)
!659 = distinct !DILexicalBlock(scope: !649, file: !2, line: 389, column: 7)
!660 = !DILocation(line: 389, column: 7, scope: !649)
!661 = !DILocation(line: 390, column: 44, scope: !662)
!662 = distinct !DILexicalBlock(scope: !659, file: !2, line: 389, column: 17)
!663 = !DILocation(line: 390, column: 4, scope: !662)
!664 = !DILocation(line: 391, column: 4, scope: !662)
!665 = !DILocation(line: 393, column: 5, scope: !649)
!666 = !DILocation(line: 394, column: 9, scope: !649)
!667 = !DILocation(line: 395, column: 2, scope: !638)
!668 = distinct !{!668, !651, !667, !626}
!669 = !DILocation(line: 397, column: 1, scope: !638)
!670 = !DISubprogram(name: "write", scope: !492, file: !492, line: 378, type: !671, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!671 = !DISubroutineType(types: !672)
!672 = !{!597, !152, !641, !198}
!673 = distinct !DISubprogram(name: "xclose", scope: !2, file: !2, line: 401, type: !674, scopeLine: 402, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !36, retainedNodes: !676)
!674 = !DISubroutineType(types: !675)
!675 = !{!152, !291}
!676 = !{!677, !678}
!677 = !DILocalVariable(name: "strm", arg: 1, scope: !673, file: !2, line: 401, type: !291)
!678 = !DILocalVariable(name: "ret", scope: !673, file: !2, line: 403, type: !152)
!679 = !DILocation(line: 0, scope: !673)
!680 = !DILocation(line: 404, column: 12, scope: !681)
!681 = distinct !DILexicalBlock(scope: !673, file: !2, line: 404, column: 6)
!682 = !DILocation(line: 404, column: 15, scope: !681)
!683 = !DILocation(line: 404, column: 20, scope: !681)
!684 = !DILocation(line: 404, column: 30, scope: !681)
!685 = !{i8 0, i8 2}
!686 = !{}
!687 = !DILocation(line: 404, column: 6, scope: !673)
!688 = !DILocation(line: 405, column: 7, scope: !689)
!689 = distinct !DILexicalBlock(scope: !690, file: !2, line: 405, column: 7)
!690 = distinct !DILexicalBlock(scope: !681, file: !2, line: 404, column: 50)
!691 = !DILocation(line: 405, column: 23, scope: !689)
!692 = !DILocation(line: 405, column: 7, scope: !690)
!693 = !DILocation(line: 406, column: 41, scope: !694)
!694 = distinct !DILexicalBlock(scope: !689, file: !2, line: 405, column: 29)
!695 = !DILocation(line: 406, column: 4, scope: !694)
!696 = !DILocation(line: 408, column: 3, scope: !694)
!697 = !DILocation(line: 409, column: 14, scope: !690)
!698 = !DILocation(line: 409, column: 3, scope: !690)
!699 = !DILocation(line: 411, column: 13, scope: !700)
!700 = distinct !DILexicalBlock(scope: !690, file: !2, line: 411, column: 7)
!701 = !DILocation(line: 411, column: 22, scope: !700)
!702 = !DILocation(line: 411, column: 7, scope: !690)
!703 = !DILocation(line: 416, column: 33, scope: !704)
!704 = distinct !DILexicalBlock(scope: !700, file: !2, line: 411, column: 31)
!705 = !DILocation(line: 416, column: 4, scope: !704)
!706 = !DILocation(line: 418, column: 19, scope: !704)
!707 = !DILocation(line: 419, column: 3, scope: !704)
!708 = !DILocation(line: 421, column: 11, scope: !673)
!709 = !DILocation(line: 422, column: 8, scope: !673)
!710 = !DILocation(line: 422, column: 13, scope: !673)
!711 = !DILocation(line: 423, column: 2, scope: !673)
!712 = !DISubprogram(name: "close", scope: !492, file: !492, line: 358, type: !493, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!713 = !DISubprogram(name: "munmap", scope: !591, file: !591, line: 76, type: !714, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!714 = !DISubroutineType(types: !715)
!715 = !{!152, !39, !198}
!716 = distinct !DISubprogram(name: "parse_compression_level", scope: !2, file: !2, line: 431, type: !717, scopeLine: 432, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !36, retainedNodes: !719)
!717 = !DISubroutineType(types: !718)
!718 = !{!152, !4, !112}
!719 = !{!720, !721, !722, !723}
!720 = !DILocalVariable(name: "opt_char", arg: 1, scope: !716, file: !2, line: 431, type: !4)
!721 = !DILocalVariable(name: "arg", arg: 2, scope: !716, file: !2, line: 431, type: !112)
!722 = !DILocalVariable(name: "level", scope: !716, file: !2, line: 433, type: !46)
!723 = !DILocalVariable(name: "p", scope: !716, file: !2, line: 434, type: !112)
!724 = !DILocation(line: 0, scope: !716)
!725 = !DILocation(line: 433, column: 24, scope: !716)
!726 = !DILocation(line: 433, column: 33, scope: !716)
!727 = !DILocation(line: 436, column: 10, scope: !728)
!728 = distinct !DILexicalBlock(scope: !716, file: !2, line: 436, column: 6)
!729 = !DILocation(line: 436, column: 6, scope: !716)
!730 = !DILocation(line: 439, column: 16, scope: !731)
!731 = distinct !DILexicalBlock(scope: !732, file: !2, line: 439, column: 2)
!732 = distinct !DILexicalBlock(scope: !716, file: !2, line: 439, column: 2)
!733 = !DILocation(line: 439, column: 26, scope: !731)
!734 = !DILocation(line: 440, column: 18, scope: !731)
!735 = !DILocation(line: 440, column: 30, scope: !731)
!736 = !DILocation(line: 440, column: 24, scope: !731)
!737 = !DILocation(line: 439, column: 41, scope: !731)
!738 = distinct !{!738, !739, !740, !626}
!739 = !DILocation(line: 439, column: 2, scope: !732)
!740 = !DILocation(line: 440, column: 35, scope: !732)
!741 = !DILocation(line: 442, column: 16, scope: !742)
!742 = distinct !DILexicalBlock(scope: !716, file: !2, line: 442, column: 6)
!743 = !DILocation(line: 443, column: 3, scope: !744)
!744 = distinct !DILexicalBlock(scope: !742, file: !2, line: 442, column: 45)
!745 = !DILocation(line: 445, column: 3, scope: !744)
!746 = !DILocation(line: 448, column: 9, scope: !716)
!747 = !DILocation(line: 448, column: 2, scope: !716)
!748 = !DILocation(line: 449, column: 1, scope: !716)
!749 = distinct !DISubprogram(name: "alloc_compressor", scope: !2, file: !2, line: 453, type: !750, scopeLine: 454, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !36, retainedNodes: !755)
!750 = !DISubroutineType(types: !751)
!751 = !{!752, !152}
!752 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !753, size: 64)
!753 = !DICompositeType(tag: DW_TAG_structure_type, name: "libdeflate_compressor", file: !754, line: 38, flags: DIFlagFwdDecl)
!754 = !DIFile(filename: "./libdeflate.h", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-_sqju4vp/src", checksumkind: CSK_MD5, checksum: "a38c1975a166b4592476e0a59888dd91")
!755 = !{!756, !757}
!756 = !DILocalVariable(name: "level", arg: 1, scope: !749, file: !2, line: 453, type: !152)
!757 = !DILocalVariable(name: "c", scope: !749, file: !2, line: 455, type: !752)
!758 = !DILocation(line: 0, scope: !749)
!759 = !DILocation(line: 457, column: 6, scope: !749)
!760 = !DILocation(line: 458, column: 8, scope: !761)
!761 = distinct !DILexicalBlock(scope: !749, file: !2, line: 458, column: 6)
!762 = !DILocation(line: 458, column: 6, scope: !749)
!763 = !DILocation(line: 459, column: 3, scope: !764)
!764 = distinct !DILexicalBlock(scope: !761, file: !2, line: 458, column: 17)
!765 = !DILocation(line: 461, column: 2, scope: !764)
!766 = !DILocation(line: 462, column: 2, scope: !749)
!767 = !DISubprogram(name: "libdeflate_alloc_compressor", scope: !754, file: !754, line: 55, type: !750, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!768 = distinct !DISubprogram(name: "alloc_decompressor", scope: !2, file: !2, line: 467, type: !769, scopeLine: 468, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !36, retainedNodes: !773)
!769 = !DISubroutineType(types: !770)
!770 = !{!771}
!771 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !772, size: 64)
!772 = !DICompositeType(tag: DW_TAG_structure_type, name: "libdeflate_decompressor", file: !754, line: 146, flags: DIFlagFwdDecl)
!773 = !{!774}
!774 = !DILocalVariable(name: "d", scope: !768, file: !2, line: 469, type: !771)
!775 = !DILocation(line: 471, column: 6, scope: !768)
!776 = !DILocation(line: 0, scope: !768)
!777 = !DILocation(line: 472, column: 8, scope: !778)
!778 = distinct !DILexicalBlock(scope: !768, file: !2, line: 472, column: 6)
!779 = !DILocation(line: 472, column: 6, scope: !768)
!780 = !DILocation(line: 473, column: 3, scope: !778)
!781 = !DILocation(line: 475, column: 2, scope: !768)
!782 = !DISubprogram(name: "libdeflate_alloc_decompressor", scope: !754, file: !754, line: 161, type: !769, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!783 = !DISubprogram(name: "vfprintf", scope: !496, file: !496, line: 372, type: !784, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!784 = !DISubroutineType(types: !785)
!785 = !{!152, !499, !548, !147}
!786 = !DISubprogram(name: "strerror", scope: !284, file: !284, line: 419, type: !787, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!787 = !DISubroutineType(types: !788)
!788 = !{!287, !152}
!789 = !DISubprogram(name: "strlen", scope: !284, file: !284, line: 407, type: !790, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!790 = !DISubroutineType(types: !791)
!791 = !{!46, !112}
!792 = !DISubprogram(name: "getc", scope: !496, file: !496, line: 576, type: !793, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!793 = !DISubroutineType(types: !794)
!794 = !{!152, !500}
