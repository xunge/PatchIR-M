; ModuleID = '/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-re47mvcc/src/programs/prog_util.c'
source_filename = "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-re47mvcc/src/programs/prog_util.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%struct.__va_list_tag = type { i32, i32, ptr, ptr }
%struct.file_stream = type { i32, ptr, i8, ptr, ptr, i64 }

@.str = private unnamed_addr constant [14 x i8] c"Out of memory\00", align 1, !dbg !0
@prog_invocation_name = local_unnamed_addr global ptr null, align 8, !dbg !7
@.str.1 = private unnamed_addr constant [15 x i8] c"standard input\00", align 1, !dbg !14
@.str.2 = private unnamed_addr constant [26 x i8] c"Can't open %s for reading\00", align 1, !dbg !19
@.str.3 = private unnamed_addr constant [16 x i8] c"standard output\00", align 1, !dbg !24
@.str.4 = private unnamed_addr constant [26 x i8] c"Can't open %s for writing\00", align 1, !dbg !29
@.str.5 = private unnamed_addr constant [39 x i8] c"%s already exists; use -f to overwrite\00", align 1, !dbg !31
@stderr = external local_unnamed_addr global ptr, align 8
@.str.6 = private unnamed_addr constant [41 x i8] c"%s: %s already exists; overwrite? (y/n) \00", align 1, !dbg !36
@.str.7 = private unnamed_addr constant [17 x i8] c"Not overwriting.\00", align 1, !dbg !41
@.str.8 = private unnamed_addr constant [20 x i8] c"Unable to delete %s\00", align 1, !dbg !46
@.str.9 = private unnamed_addr constant [48 x i8] c"%s is too large to be processed by this program\00", align 1, !dbg !51
@.str.10 = private unnamed_addr constant [29 x i8] c"Unable to map %s into memory\00", align 1, !dbg !56
@.str.11 = private unnamed_addr constant [22 x i8] c"Error reading from %s\00", align 1, !dbg !61
@.str.12 = private unnamed_addr constant [20 x i8] c"Error writing to %s\00", align 1, !dbg !66
@.str.13 = private unnamed_addr constant [17 x i8] c"Error closing %s\00", align 1, !dbg !68
@.str.14 = private unnamed_addr constant [1 x i8] zeroinitializer, align 1, !dbg !70
@.str.15 = private unnamed_addr constant [77 x i8] c"Invalid compression level: \22%c%s\22.  Must be an integer in the range [0, 12].\00", align 1, !dbg !75
@.str.16 = private unnamed_addr constant [56 x i8] c"Unable to allocate compressor with compression level %d\00", align 1, !dbg !80
@.str.17 = private unnamed_addr constant [32 x i8] c"Unable to allocate decompressor\00", align 1, !dbg !85
@.str.18 = private unnamed_addr constant [5 x i8] c"%s: \00", align 1, !dbg !90
@.str.19 = private unnamed_addr constant [6 x i8] c": %s\0A\00", align 1, !dbg !95
@stdin = external local_unnamed_addr global ptr, align 8
@.str.21 = private unnamed_addr constant [90 x i8] c"Out of memory!  %s is too large to be processed by this program as currently implemented.\00", align 1, !dbg !105

; Function Attrs: nofree nounwind uwtable
define void @msg(ptr nocapture noundef readonly %0, ...) local_unnamed_addr #0 !dbg !119 {
  %2 = alloca [1 x %struct.__va_list_tag], align 16, !DIAssignID !136
  call void @llvm.dbg.assign(metadata i1 undef, metadata !124, metadata !DIExpression(), metadata !136, metadata ptr %2, metadata !DIExpression()), !dbg !137
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !123, metadata !DIExpression()), !dbg !137
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %2) #19, !dbg !138
  call void @llvm.va_start(ptr nonnull %2), !dbg !139
  call void @llvm.dbg.value(metadata ptr %0, metadata !140, metadata !DIExpression()), !dbg !151
  call void @llvm.dbg.value(metadata i1 false, metadata !147, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !151
  call void @llvm.dbg.value(metadata ptr %2, metadata !148, metadata !DIExpression()), !dbg !151
  %3 = tail call ptr @__errno_location() #20, !dbg !153
  %4 = load i32, ptr %3, align 4, !dbg !153, !tbaa !154
  call void @llvm.dbg.value(metadata i32 %4, metadata !149, metadata !DIExpression()), !dbg !151
  %5 = load ptr, ptr @stderr, align 8, !dbg !158, !tbaa !159
  %6 = load ptr, ptr @prog_invocation_name, align 8, !dbg !161, !tbaa !159
  %7 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %5, ptr noundef nonnull @.str.18, ptr noundef %6) #21, !dbg !162
  %8 = load ptr, ptr @stderr, align 8, !dbg !163, !tbaa !159
  %9 = call i32 @vfprintf(ptr noundef %8, ptr noundef %0, ptr noundef nonnull %2) #21, !dbg !164
  %10 = load ptr, ptr @stderr, align 8, !dbg !165, !tbaa !159
  %11 = call i32 @fputc(i32 10, ptr %10), !dbg !167
  store i32 %4, ptr %3, align 4, !dbg !168, !tbaa !154
  call void @llvm.va_end(ptr nonnull %2), !dbg !169
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %2) #19, !dbg !170
  ret void, !dbg !170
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
define void @msg_errno(ptr nocapture noundef readonly %0, ...) local_unnamed_addr #3 !dbg !171 {
  %2 = alloca [1 x %struct.__va_list_tag], align 16, !DIAssignID !175
  call void @llvm.dbg.assign(metadata i1 undef, metadata !174, metadata !DIExpression(), metadata !175, metadata ptr %2, metadata !DIExpression()), !dbg !176
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !173, metadata !DIExpression()), !dbg !176
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %2) #19, !dbg !177
  call void @llvm.va_start(ptr nonnull %2), !dbg !178
  call void @llvm.dbg.value(metadata ptr %0, metadata !140, metadata !DIExpression()), !dbg !179
  call void @llvm.dbg.value(metadata i1 true, metadata !147, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !179
  call void @llvm.dbg.value(metadata ptr %2, metadata !148, metadata !DIExpression()), !dbg !179
  %3 = tail call ptr @__errno_location() #20, !dbg !181
  %4 = load i32, ptr %3, align 4, !dbg !181, !tbaa !154
  call void @llvm.dbg.value(metadata i32 %4, metadata !149, metadata !DIExpression()), !dbg !179
  %5 = load ptr, ptr @stderr, align 8, !dbg !182, !tbaa !159
  %6 = load ptr, ptr @prog_invocation_name, align 8, !dbg !183, !tbaa !159
  %7 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %5, ptr noundef nonnull @.str.18, ptr noundef %6) #21, !dbg !184
  %8 = load ptr, ptr @stderr, align 8, !dbg !185, !tbaa !159
  %9 = call i32 @vfprintf(ptr noundef %8, ptr noundef %0, ptr noundef nonnull %2) #21, !dbg !186
  %10 = load ptr, ptr @stderr, align 8, !dbg !187, !tbaa !159
  %11 = call ptr @strerror(i32 noundef %4) #19, !dbg !188
  %12 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %10, ptr noundef nonnull @.str.19, ptr noundef %11) #21, !dbg !189
  store i32 %4, ptr %3, align 4, !dbg !190, !tbaa !154
  call void @llvm.va_end(ptr nonnull %2), !dbg !191
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %2) #19, !dbg !192
  ret void, !dbg !192
}

; Function Attrs: nofree nounwind uwtable
define noundef ptr @xmalloc(i64 noundef %0) local_unnamed_addr #0 !dbg !193 {
  tail call void @llvm.dbg.value(metadata i64 %0, metadata !200, metadata !DIExpression()), !dbg !202
  %2 = tail call noalias ptr @malloc(i64 noundef %0) #22, !dbg !203
  tail call void @llvm.dbg.value(metadata ptr %2, metadata !201, metadata !DIExpression()), !dbg !202
  %3 = icmp eq ptr %2, null, !dbg !204
  %4 = icmp eq i64 %0, 0
  %5 = and i1 %4, %3, !dbg !206
  br i1 %5, label %6, label %8, !dbg !206

6:                                                ; preds = %1
  %7 = tail call noalias dereferenceable_or_null(1) ptr @malloc(i64 noundef 1) #22, !dbg !207
  tail call void @llvm.dbg.value(metadata ptr %7, metadata !201, metadata !DIExpression()), !dbg !202
  br label %8, !dbg !208

8:                                                ; preds = %6, %1
  %9 = phi ptr [ %7, %6 ], [ %2, %1 ], !dbg !202
  tail call void @llvm.dbg.value(metadata ptr %9, metadata !201, metadata !DIExpression()), !dbg !202
  %10 = icmp eq ptr %9, null, !dbg !209
  br i1 %10, label %11, label %12, !dbg !211

11:                                               ; preds = %8
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str), !dbg !212
  br label %12, !dbg !212

12:                                               ; preds = %11, %8
  ret ptr %9, !dbg !213
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare !dbg !214 noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, inaccessiblemem: none) uwtable
define void @begin_program(ptr nocapture noundef readonly %0) local_unnamed_addr #5 !dbg !216 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !222, metadata !DIExpression()), !dbg !223
  %2 = load ptr, ptr %0, align 8, !dbg !224, !tbaa !159
  call void @llvm.dbg.value(metadata ptr %2, metadata !225, metadata !DIExpression()), !dbg !231
  %3 = tail call ptr @strrchr(ptr noundef nonnull dereferenceable(1) %2, i32 noundef 47) #23, !dbg !233
  call void @llvm.dbg.value(metadata ptr %3, metadata !230, metadata !DIExpression()), !dbg !231
  %4 = icmp eq ptr %3, null, !dbg !234
  %5 = getelementptr inbounds i8, ptr %3, i64 1, !dbg !236
  %6 = select i1 %4, ptr %2, ptr %5, !dbg !236
  store ptr %6, ptr @prog_invocation_name, align 8, !dbg !237, !tbaa !159
  ret void, !dbg !238
}

; Function Attrs: nounwind uwtable
define noundef i32 @xopen_for_read(ptr noundef readonly %0, i1 noundef zeroext %1, ptr nocapture noundef %2) local_unnamed_addr #3 !dbg !239 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !253, metadata !DIExpression()), !dbg !256
  tail call void @llvm.dbg.value(metadata i1 %1, metadata !254, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !256
  tail call void @llvm.dbg.value(metadata ptr %2, metadata !255, metadata !DIExpression()), !dbg !256
  %4 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 3, !dbg !257
  %5 = icmp eq ptr %0, null, !dbg !258
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %4, i8 0, i64 16, i1 false), !dbg !260
  %6 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 2, !dbg !256
  br i1 %5, label %7, label %9, !dbg !261

7:                                                ; preds = %3
  store i8 1, ptr %6, align 8, !dbg !262, !tbaa !264
  %8 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 1, !dbg !268
  store ptr @.str.1, ptr %8, align 8, !dbg !269, !tbaa !270
  store i32 0, ptr %2, align 8, !dbg !271, !tbaa !272
  br label %35, !dbg !273

9:                                                ; preds = %3
  store i8 0, ptr %6, align 8, !dbg !274, !tbaa !264
  call void @llvm.dbg.value(metadata ptr %0, metadata !275, metadata !DIExpression()), !dbg !282
  %10 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #23, !dbg !284
  call void @llvm.dbg.value(metadata i64 %10, metadata !280, metadata !DIExpression()), !dbg !282
  %11 = add i64 %10, 3, !dbg !285
  call void @llvm.dbg.value(metadata i64 %11, metadata !200, metadata !DIExpression()), !dbg !286
  %12 = tail call noalias ptr @malloc(i64 noundef %11) #22, !dbg !288
  call void @llvm.dbg.value(metadata ptr %12, metadata !201, metadata !DIExpression()), !dbg !286
  %13 = icmp eq ptr %12, null, !dbg !289
  %14 = icmp eq i64 %11, 0
  %15 = and i1 %14, %13, !dbg !290
  br i1 %15, label %16, label %18, !dbg !290

16:                                               ; preds = %9
  %17 = tail call noalias dereferenceable_or_null(1) ptr @malloc(i64 noundef 1) #22, !dbg !291
  call void @llvm.dbg.value(metadata ptr %17, metadata !201, metadata !DIExpression()), !dbg !286
  br label %18, !dbg !292

18:                                               ; preds = %16, %9
  %19 = phi ptr [ %17, %16 ], [ %12, %9 ], !dbg !286
  call void @llvm.dbg.value(metadata ptr %19, metadata !201, metadata !DIExpression()), !dbg !286
  %20 = icmp eq ptr %19, null, !dbg !293
  br i1 %20, label %21, label %23, !dbg !294

21:                                               ; preds = %18
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str), !dbg !295
  call void @llvm.dbg.value(metadata ptr %19, metadata !281, metadata !DIExpression()), !dbg !282
  %22 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 1, !dbg !296
  store ptr null, ptr %22, align 8, !dbg !297, !tbaa !270
  br label %35, !dbg !298

23:                                               ; preds = %18
  call void @llvm.dbg.value(metadata ptr %19, metadata !281, metadata !DIExpression()), !dbg !282
  store i8 34, ptr %19, align 1, !dbg !299, !tbaa !300
  %24 = getelementptr inbounds i8, ptr %19, i64 1, !dbg !301
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %24, ptr nonnull align 1 %0, i64 %10, i1 false), !dbg !302
  %25 = getelementptr i8, ptr %19, i64 %10, !dbg !303
  %26 = getelementptr i8, ptr %25, i64 1, !dbg !303
  store i8 34, ptr %26, align 1, !dbg !304, !tbaa !300
  %27 = getelementptr i8, ptr %25, i64 2, !dbg !305
  store i8 0, ptr %27, align 1, !dbg !306, !tbaa !300
  %28 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 1, !dbg !296
  store ptr %19, ptr %28, align 8, !dbg !297, !tbaa !270
  %29 = select i1 %1, i32 2304, i32 133376, !dbg !307
  %30 = tail call i32 (ptr, i32, ...) @open64(ptr noundef nonnull %0, i32 noundef %29) #19, !dbg !308
  store i32 %30, ptr %2, align 8, !dbg !309, !tbaa !272
  %31 = icmp slt i32 %30, 0, !dbg !310
  br i1 %31, label %32, label %35, !dbg !312

32:                                               ; preds = %23
  %33 = load ptr, ptr %28, align 8, !dbg !313, !tbaa !270
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.2, ptr noundef %33), !dbg !315
  %34 = load ptr, ptr %28, align 8, !dbg !316, !tbaa !270
  tail call void @free(ptr noundef %34) #19, !dbg !317
  br label %35, !dbg !318

35:                                               ; preds = %21, %23, %32, %7
  %36 = phi i32 [ 0, %7 ], [ -1, %32 ], [ 0, %23 ], [ -1, %21 ], !dbg !256
  ret i32 %36, !dbg !319
}

; Function Attrs: nofree
declare !dbg !320 noundef i32 @open64(ptr nocapture noundef readonly, i32 noundef, ...) local_unnamed_addr #6

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare !dbg !324 void @free(ptr allocptr nocapture noundef) local_unnamed_addr #7

; Function Attrs: nounwind uwtable
define noundef i32 @xopen_for_write(ptr noundef readonly %0, i1 noundef zeroext %1, ptr nocapture noundef %2) local_unnamed_addr #3 !dbg !327 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !329, metadata !DIExpression()), !dbg !335
  tail call void @llvm.dbg.value(metadata i1 %1, metadata !330, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !335
  tail call void @llvm.dbg.value(metadata ptr %2, metadata !331, metadata !DIExpression()), !dbg !335
  tail call void @llvm.dbg.value(metadata i32 -1, metadata !332, metadata !DIExpression()), !dbg !335
  %4 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 3, !dbg !336
  %5 = icmp eq ptr %0, null, !dbg !337
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %4, i8 0, i64 16, i1 false), !dbg !339
  %6 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 2, !dbg !335
  br i1 %5, label %7, label %9, !dbg !340

7:                                                ; preds = %3
  store i8 1, ptr %6, align 8, !dbg !341, !tbaa !264
  %8 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 1, !dbg !343
  store ptr @.str.3, ptr %8, align 8, !dbg !344, !tbaa !270
  store i32 1, ptr %2, align 8, !dbg !345, !tbaa !272
  br label %74, !dbg !346

9:                                                ; preds = %3
  store i8 0, ptr %6, align 8, !dbg !347, !tbaa !264
  call void @llvm.dbg.value(metadata ptr %0, metadata !275, metadata !DIExpression()), !dbg !348
  %10 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #23, !dbg !350
  call void @llvm.dbg.value(metadata i64 %10, metadata !280, metadata !DIExpression()), !dbg !348
  %11 = add i64 %10, 3, !dbg !351
  call void @llvm.dbg.value(metadata i64 %11, metadata !200, metadata !DIExpression()), !dbg !352
  %12 = tail call noalias ptr @malloc(i64 noundef %11) #22, !dbg !354
  call void @llvm.dbg.value(metadata ptr %12, metadata !201, metadata !DIExpression()), !dbg !352
  %13 = icmp eq ptr %12, null, !dbg !355
  %14 = icmp eq i64 %11, 0
  %15 = and i1 %14, %13, !dbg !356
  br i1 %15, label %16, label %18, !dbg !356

16:                                               ; preds = %9
  %17 = tail call noalias dereferenceable_or_null(1) ptr @malloc(i64 noundef 1) #22, !dbg !357
  call void @llvm.dbg.value(metadata ptr %17, metadata !201, metadata !DIExpression()), !dbg !352
  br label %18, !dbg !358

18:                                               ; preds = %16, %9
  %19 = phi ptr [ %17, %16 ], [ %12, %9 ], !dbg !352
  call void @llvm.dbg.value(metadata ptr %19, metadata !201, metadata !DIExpression()), !dbg !352
  %20 = icmp eq ptr %19, null, !dbg !359
  br i1 %20, label %21, label %23, !dbg !360

21:                                               ; preds = %18
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str), !dbg !361
  call void @llvm.dbg.value(metadata ptr %19, metadata !281, metadata !DIExpression()), !dbg !348
  %22 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 1, !dbg !362
  store ptr null, ptr %22, align 8, !dbg !363, !tbaa !270
  br label %70, !dbg !364

23:                                               ; preds = %18
  call void @llvm.dbg.value(metadata ptr %19, metadata !281, metadata !DIExpression()), !dbg !348
  store i8 34, ptr %19, align 1, !dbg !365, !tbaa !300
  %24 = getelementptr inbounds i8, ptr %19, i64 1, !dbg !366
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %24, ptr nonnull align 1 %0, i64 %10, i1 false), !dbg !367
  %25 = getelementptr i8, ptr %19, i64 %10, !dbg !368
  %26 = getelementptr i8, ptr %25, i64 1, !dbg !368
  store i8 34, ptr %26, align 1, !dbg !369, !tbaa !300
  %27 = getelementptr i8, ptr %25, i64 2, !dbg !370
  store i8 0, ptr %27, align 1, !dbg !371, !tbaa !300
  %28 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 1, !dbg !362
  store ptr %19, ptr %28, align 8, !dbg !363, !tbaa !270
  br i1 %1, label %29, label %39, !dbg !372

29:                                               ; preds = %23, %36
  call void @llvm.dbg.label(metadata !333), !dbg !375
  %30 = tail call i32 (ptr, i32, ...) @open64(ptr noundef nonnull %0, i32 noundef 131265, i32 noundef 420) #19, !dbg !376
  store i32 %30, ptr %2, align 8, !dbg !377, !tbaa !272
  %31 = icmp slt i32 %30, 0, !dbg !378
  br i1 %31, label %32, label %74, !dbg !379

32:                                               ; preds = %29
  %33 = tail call ptr @__errno_location() #20, !dbg !380
  %34 = load i32, ptr %33, align 4, !dbg !380, !tbaa !154
  %35 = icmp eq i32 %34, 17, !dbg !382
  br i1 %35, label %36, label %46, !dbg !383

36:                                               ; preds = %32
  %37 = tail call i32 @unlink(ptr noundef nonnull %0) #19, !dbg !384
  %38 = icmp eq i32 %37, 0, !dbg !386
  br i1 %38, label %29, label %68, !dbg !387

39:                                               ; preds = %23, %65
  call void @llvm.dbg.label(metadata !333), !dbg !375
  %40 = tail call i32 (ptr, i32, ...) @open64(ptr noundef nonnull %0, i32 noundef 131265, i32 noundef 420) #19, !dbg !376
  store i32 %40, ptr %2, align 8, !dbg !377, !tbaa !272
  %41 = icmp slt i32 %40, 0, !dbg !378
  br i1 %41, label %42, label %74, !dbg !379

42:                                               ; preds = %39
  %43 = tail call ptr @__errno_location() #20, !dbg !380
  %44 = load i32, ptr %43, align 4, !dbg !380, !tbaa !154
  %45 = icmp eq i32 %44, 17, !dbg !382
  br i1 %45, label %48, label %46, !dbg !383

46:                                               ; preds = %42, %32
  %47 = load ptr, ptr %28, align 8, !dbg !388, !tbaa !270
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.4, ptr noundef %47), !dbg !390
  br label %70, !dbg !391

48:                                               ; preds = %42
  %49 = tail call i32 @isatty(i32 noundef 2) #19, !dbg !392
  %50 = icmp eq i32 %49, 0, !dbg !392
  br i1 %50, label %54, label %51, !dbg !396

51:                                               ; preds = %48
  %52 = tail call i32 @isatty(i32 noundef 0) #19, !dbg !397
  %53 = icmp eq i32 %52, 0, !dbg !397
  br i1 %53, label %54, label %56, !dbg !398

54:                                               ; preds = %51, %48
  %55 = load ptr, ptr %28, align 8, !dbg !399, !tbaa !270
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str.5, ptr noundef %55), !dbg !401
  tail call void @llvm.dbg.value(metadata i32 -2, metadata !332, metadata !DIExpression()), !dbg !335
  br label %70, !dbg !402

56:                                               ; preds = %51
  %57 = load ptr, ptr @stderr, align 8, !dbg !403, !tbaa !159
  %58 = load ptr, ptr @prog_invocation_name, align 8, !dbg !404, !tbaa !159
  %59 = load ptr, ptr %28, align 8, !dbg !405, !tbaa !270
  %60 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %57, ptr noundef nonnull @.str.6, ptr noundef %58, ptr noundef %59) #21, !dbg !406
  %61 = load ptr, ptr @stdin, align 8, !dbg !407, !tbaa !159
  %62 = tail call i32 @getc(ptr noundef %61), !dbg !414
  %63 = icmp eq i32 %62, 121, !dbg !415
  br i1 %63, label %65, label %64, !dbg !416

64:                                               ; preds = %56
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str.7), !dbg !417
  br label %70, !dbg !419

65:                                               ; preds = %56
  %66 = tail call i32 @unlink(ptr noundef nonnull %0) #19, !dbg !384
  %67 = icmp eq i32 %66, 0, !dbg !386
  br i1 %67, label %39, label %68, !dbg !387

68:                                               ; preds = %65, %36
  %69 = load ptr, ptr %28, align 8, !dbg !420, !tbaa !270
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.8, ptr noundef %69), !dbg !422
  br label %70, !dbg !423

70:                                               ; preds = %21, %68, %64, %54, %46
  %71 = phi ptr [ %28, %46 ], [ %28, %68 ], [ %28, %64 ], [ %28, %54 ], [ %22, %21 ]
  %72 = phi i32 [ -1, %46 ], [ -1, %68 ], [ -1, %64 ], [ -2, %54 ], [ -1, %21 ], !dbg !335
  tail call void @llvm.dbg.value(metadata i32 %72, metadata !332, metadata !DIExpression()), !dbg !335
  call void @llvm.dbg.label(metadata !334), !dbg !424
  %73 = load ptr, ptr %71, align 8, !dbg !425, !tbaa !270
  tail call void @free(ptr noundef %73) #19, !dbg !426
  br label %74, !dbg !427

74:                                               ; preds = %39, %29, %70, %7
  %75 = phi i32 [ 0, %7 ], [ %72, %70 ], [ 0, %29 ], [ 0, %39 ], !dbg !335
  ret i32 %75, !dbg !428
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.label(metadata) #8

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare !dbg !429 ptr @__errno_location() local_unnamed_addr #9

; Function Attrs: nounwind
declare !dbg !434 i32 @isatty(i32 noundef) local_unnamed_addr #10

; Function Attrs: nofree nounwind
declare !dbg !438 noundef i32 @fprintf(ptr nocapture noundef, ptr nocapture noundef readonly, ...) local_unnamed_addr #11

; Function Attrs: nofree nounwind
declare !dbg !494 noundef i32 @unlink(ptr nocapture noundef readonly) local_unnamed_addr #11

; Function Attrs: nounwind uwtable
define i32 @map_file_contents(ptr noundef %0, i64 noundef %1) local_unnamed_addr #3 !dbg !497 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !506, metadata !DIExpression()), !dbg !508
  tail call void @llvm.dbg.value(metadata i64 %1, metadata !507, metadata !DIExpression()), !dbg !508
  %3 = icmp eq i64 %1, 0, !dbg !509
  br i1 %3, label %4, label %6, !dbg !511

4:                                                ; preds = %2
  %5 = tail call fastcc i32 @read_full_contents(ptr noundef %0), !dbg !512
  br label %25, !dbg !513

6:                                                ; preds = %2
  %7 = load i32, ptr %0, align 8, !dbg !514, !tbaa !272
  %8 = tail call ptr @mmap64(ptr noundef null, i64 noundef %1, i32 noundef 1, i32 noundef 1, i32 noundef %7, i64 noundef 0) #19, !dbg !515
  %9 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 4, !dbg !516
  store ptr %8, ptr %9, align 8, !dbg !517, !tbaa !518
  %10 = icmp eq ptr %8, inttoptr (i64 -1 to ptr), !dbg !519
  br i1 %10, label %11, label %22, !dbg !521

11:                                               ; preds = %6
  store ptr null, ptr %9, align 8, !dbg !522, !tbaa !518
  %12 = tail call ptr @__errno_location() #20, !dbg !524
  %13 = load i32, ptr %12, align 4, !dbg !524, !tbaa !154
  switch i32 %13, label %19 [
    i32 19, label %14
    i32 12, label %16
  ], !dbg !526

14:                                               ; preds = %11
  %15 = tail call fastcc i32 @read_full_contents(ptr noundef nonnull %0), !dbg !527
  br label %25, !dbg !528

16:                                               ; preds = %11
  %17 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1, !dbg !529
  %18 = load ptr, ptr %17, align 8, !dbg !529, !tbaa !270
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str.9, ptr noundef %18), !dbg !532
  br label %25, !dbg !533

19:                                               ; preds = %11
  %20 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1, !dbg !534
  %21 = load ptr, ptr %20, align 8, !dbg !534, !tbaa !270
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.10, ptr noundef %21), !dbg !536
  br label %25

22:                                               ; preds = %6
  %23 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 3, !dbg !537
  store ptr %0, ptr %23, align 8, !dbg !538, !tbaa !539
  %24 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 5, !dbg !540
  store i64 %1, ptr %24, align 8, !dbg !541, !tbaa !542
  br label %25, !dbg !543

25:                                               ; preds = %16, %19, %22, %14, %4
  %26 = phi i32 [ %5, %4 ], [ %15, %14 ], [ 0, %22 ], [ -1, %19 ], [ -1, %16 ], !dbg !508
  ret i32 %26, !dbg !544
}

; Function Attrs: nounwind uwtable
define internal fastcc i32 @read_full_contents(ptr nocapture noundef %0) unnamed_addr #3 !dbg !545 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !549, metadata !DIExpression()), !dbg !560
  tail call void @llvm.dbg.value(metadata i64 0, metadata !550, metadata !DIExpression()), !dbg !560
  tail call void @llvm.dbg.value(metadata i64 4096, metadata !551, metadata !DIExpression()), !dbg !560
  call void @llvm.dbg.value(metadata i64 4096, metadata !200, metadata !DIExpression()), !dbg !561
  %2 = tail call noalias dereferenceable_or_null(4096) ptr @malloc(i64 noundef 4096) #22, !dbg !563
  call void @llvm.dbg.value(metadata ptr %2, metadata !201, metadata !DIExpression()), !dbg !561
  call void @llvm.dbg.value(metadata ptr %2, metadata !201, metadata !DIExpression()), !dbg !561
  %3 = icmp eq ptr %2, null, !dbg !564
  br i1 %3, label %4, label %5, !dbg !565

4:                                                ; preds = %1
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str), !dbg !566
  tail call void @llvm.dbg.value(metadata ptr %2, metadata !552, metadata !DIExpression()), !dbg !560
  br label %63, !dbg !567

5:                                                ; preds = %1, %50
  %6 = phi i64 [ %52, %50 ], [ 0, %1 ], !dbg !560
  %7 = phi i64 [ %17, %50 ], [ 4096, %1 ], !dbg !568
  %8 = phi ptr [ %18, %50 ], [ %2, %1 ], !dbg !569
  tail call void @llvm.dbg.value(metadata ptr %8, metadata !552, metadata !DIExpression()), !dbg !560
  tail call void @llvm.dbg.value(metadata i64 %7, metadata !551, metadata !DIExpression()), !dbg !560
  tail call void @llvm.dbg.value(metadata i64 %6, metadata !550, metadata !DIExpression()), !dbg !560
  %9 = icmp eq i64 %6, %7, !dbg !570
  br i1 %9, label %10, label %16, !dbg !571

10:                                               ; preds = %5
  %11 = icmp eq i64 %6, -1, !dbg !572
  br i1 %11, label %60, label %12, !dbg !574

12:                                               ; preds = %10
  %13 = tail call i64 @llvm.uadd.sat.i64(i64 %6, i64 %6), !dbg !575
  tail call void @llvm.dbg.value(metadata i64 %13, metadata !551, metadata !DIExpression()), !dbg !560
  %14 = tail call ptr @realloc(ptr noundef %8, i64 noundef %13) #24, !dbg !576
  tail call void @llvm.dbg.value(metadata ptr %14, metadata !554, metadata !DIExpression()), !dbg !577
  %15 = icmp eq ptr %14, null, !dbg !578
  br i1 %15, label %60, label %16, !dbg !580

16:                                               ; preds = %12, %5
  %17 = phi i64 [ %7, %5 ], [ %13, %12 ], !dbg !568
  %18 = phi ptr [ %8, %5 ], [ %14, %12 ], !dbg !569
  tail call void @llvm.dbg.value(metadata ptr %18, metadata !552, metadata !DIExpression()), !dbg !560
  tail call void @llvm.dbg.value(metadata i64 %17, metadata !551, metadata !DIExpression()), !dbg !560
  %19 = sub i64 %17, %6, !dbg !581
  call void @llvm.dbg.value(metadata ptr %0, metadata !582, metadata !DIExpression()), !dbg !595
  call void @llvm.dbg.value(metadata !DIArgList(ptr %18, i64 %6), metadata !589, metadata !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 1, DW_OP_mul, DW_OP_plus, DW_OP_stack_value)), !dbg !595
  call void @llvm.dbg.value(metadata i64 %19, metadata !590, metadata !DIExpression()), !dbg !595
  call void @llvm.dbg.value(metadata !DIArgList(ptr %18, i64 %6), metadata !591, metadata !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 1, DW_OP_mul, DW_OP_plus, DW_OP_stack_value)), !dbg !595
  call void @llvm.dbg.value(metadata i64 %19, metadata !592, metadata !DIExpression()), !dbg !595
  %20 = icmp eq i64 %19, 0, !dbg !597
  br i1 %20, label %45, label %21, !dbg !598

21:                                               ; preds = %16
  %22 = getelementptr inbounds i8, ptr %18, i64 %6, !dbg !599
  call void @llvm.dbg.value(metadata ptr %22, metadata !589, metadata !DIExpression()), !dbg !595
  call void @llvm.dbg.value(metadata ptr %22, metadata !591, metadata !DIExpression()), !dbg !595
  br label %23, !dbg !600

23:                                               ; preds = %21, %41
  %24 = phi i64 [ %43, %41 ], [ %19, %21 ]
  %25 = phi ptr [ %42, %41 ], [ %22, %21 ]
  call void @llvm.dbg.value(metadata i64 %24, metadata !590, metadata !DIExpression()), !dbg !595
  call void @llvm.dbg.value(metadata ptr %25, metadata !591, metadata !DIExpression()), !dbg !595
  %26 = load i32, ptr %0, align 8, !dbg !601, !tbaa !272
  %27 = tail call i64 @llvm.umin.i64(i64 %24, i64 2147483647), !dbg !602
  %28 = tail call i64 @read(i32 noundef %26, ptr noundef %25, i64 noundef %27) #19, !dbg !603
  call void @llvm.dbg.value(metadata i64 %28, metadata !593, metadata !DIExpression()), !dbg !604
  %29 = icmp eq i64 %28, 0, !dbg !605
  br i1 %29, label %45, label %30, !dbg !600

30:                                               ; preds = %23
  %31 = icmp slt i64 %28, 0, !dbg !607
  br i1 %31, label %32, label %38, !dbg !609

32:                                               ; preds = %30
  %33 = tail call ptr @__errno_location() #20, !dbg !610
  %34 = load i32, ptr %33, align 4, !dbg !610, !tbaa !154
  switch i32 %34, label %35 [
    i32 11, label %41
    i32 4, label %41
  ], !dbg !613, !llvm.loop !614

35:                                               ; preds = %32
  %36 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1, !dbg !616
  %37 = load ptr, ptr %36, align 8, !dbg !616, !tbaa !270
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.11, ptr noundef %37), !dbg !617
  call void @llvm.dbg.value(metadata i64 poison, metadata !590, metadata !DIExpression()), !dbg !595
  call void @llvm.dbg.value(metadata ptr poison, metadata !591, metadata !DIExpression()), !dbg !595
  tail call void @llvm.dbg.value(metadata i32 -1, metadata !553, metadata !DIExpression()), !dbg !560
  br label %57, !dbg !618

38:                                               ; preds = %30
  %39 = getelementptr inbounds i8, ptr %25, i64 %28, !dbg !619
  call void @llvm.dbg.value(metadata ptr %39, metadata !591, metadata !DIExpression()), !dbg !595
  %40 = sub i64 %24, %28, !dbg !620
  call void @llvm.dbg.value(metadata i64 %40, metadata !590, metadata !DIExpression()), !dbg !595
  br label %41, !dbg !615

41:                                               ; preds = %38, %32, %32
  %42 = phi ptr [ %39, %38 ], [ %25, %32 ], [ %25, %32 ], !dbg !595
  %43 = phi i64 [ %40, %38 ], [ %24, %32 ], [ %24, %32 ]
  call void @llvm.dbg.value(metadata i64 %43, metadata !590, metadata !DIExpression()), !dbg !595
  call void @llvm.dbg.value(metadata ptr %42, metadata !591, metadata !DIExpression()), !dbg !595
  %44 = icmp eq i64 %43, 0, !dbg !597
  br i1 %44, label %45, label %23, !dbg !598

45:                                               ; preds = %23, %41, %16
  %46 = phi i64 [ 0, %16 ], [ 0, %41 ], [ %24, %23 ]
  call void @llvm.dbg.value(metadata i64 %46, metadata !590, metadata !DIExpression()), !dbg !595
  %47 = sub i64 %19, %46, !dbg !621
  %48 = trunc i64 %47 to i32, !dbg !622
  tail call void @llvm.dbg.value(metadata i32 %48, metadata !553, metadata !DIExpression()), !dbg !560
  %49 = icmp slt i32 %48, 0, !dbg !623
  br i1 %49, label %57, label %50, !dbg !618

50:                                               ; preds = %45
  %51 = and i64 %47, 4294967295
  %52 = add i64 %51, %6, !dbg !625
  tail call void @llvm.dbg.value(metadata i64 %52, metadata !550, metadata !DIExpression()), !dbg !560
  %53 = icmp eq i32 %48, 0, !dbg !626
  br i1 %53, label %54, label %5, !dbg !627, !llvm.loop !628

54:                                               ; preds = %50
  %55 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 4, !dbg !631
  store ptr %18, ptr %55, align 8, !dbg !632, !tbaa !518
  %56 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 5, !dbg !633
  store i64 %52, ptr %56, align 8, !dbg !634, !tbaa !542
  br label %63, !dbg !635

57:                                               ; preds = %45, %35, %60
  %58 = phi ptr [ %8, %60 ], [ %18, %35 ], [ %18, %45 ], !dbg !569
  %59 = phi i32 [ -1, %60 ], [ -1, %35 ], [ %48, %45 ], !dbg !560
  tail call void @llvm.dbg.value(metadata i32 %59, metadata !553, metadata !DIExpression()), !dbg !560
  tail call void @llvm.dbg.value(metadata ptr %58, metadata !552, metadata !DIExpression()), !dbg !560
  call void @llvm.dbg.label(metadata !558), !dbg !636
  tail call void @free(ptr noundef %58) #19, !dbg !637
  br label %63, !dbg !638

60:                                               ; preds = %12, %10
  tail call void @llvm.dbg.value(metadata ptr %8, metadata !552, metadata !DIExpression()), !dbg !560
  tail call void @llvm.dbg.value(metadata i64 poison, metadata !551, metadata !DIExpression()), !dbg !560
  call void @llvm.dbg.label(metadata !559), !dbg !639
  %61 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1, !dbg !640
  %62 = load ptr, ptr %61, align 8, !dbg !640, !tbaa !270
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str.21, ptr noundef %62), !dbg !641
  tail call void @llvm.dbg.value(metadata i32 -1, metadata !553, metadata !DIExpression()), !dbg !560
  br label %57, !dbg !642

63:                                               ; preds = %4, %57, %54
  %64 = phi i32 [ %59, %57 ], [ 0, %54 ], [ -1, %4 ]
  ret i32 %64, !dbg !643
}

; Function Attrs: nounwind
declare !dbg !644 ptr @mmap64(ptr noundef, i64 noundef, i32 noundef, i32 noundef, i32 noundef, i64 noundef) local_unnamed_addr #10

; Function Attrs: nounwind uwtable
define i64 @xread(ptr nocapture noundef readonly %0, ptr nocapture noundef %1, i64 noundef %2) local_unnamed_addr #3 !dbg !583 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !582, metadata !DIExpression()), !dbg !648
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !589, metadata !DIExpression()), !dbg !648
  tail call void @llvm.dbg.value(metadata i64 %2, metadata !590, metadata !DIExpression()), !dbg !648
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !591, metadata !DIExpression()), !dbg !648
  tail call void @llvm.dbg.value(metadata i64 %2, metadata !592, metadata !DIExpression()), !dbg !648
  %4 = icmp eq i64 %2, 0, !dbg !649
  br i1 %4, label %27, label %5, !dbg !650

5:                                                ; preds = %3, %23
  %6 = phi i64 [ %25, %23 ], [ %2, %3 ]
  %7 = phi ptr [ %24, %23 ], [ %1, %3 ]
  tail call void @llvm.dbg.value(metadata i64 %6, metadata !590, metadata !DIExpression()), !dbg !648
  tail call void @llvm.dbg.value(metadata ptr %7, metadata !591, metadata !DIExpression()), !dbg !648
  %8 = load i32, ptr %0, align 8, !dbg !651, !tbaa !272
  %9 = tail call i64 @llvm.umin.i64(i64 %6, i64 2147483647), !dbg !652
  %10 = tail call i64 @read(i32 noundef %8, ptr noundef %7, i64 noundef %9) #19, !dbg !653
  tail call void @llvm.dbg.value(metadata i64 %10, metadata !593, metadata !DIExpression()), !dbg !654
  %11 = icmp eq i64 %10, 0, !dbg !655
  br i1 %11, label %27, label %12, !dbg !656

12:                                               ; preds = %5
  %13 = icmp slt i64 %10, 0, !dbg !657
  br i1 %13, label %14, label %20, !dbg !658

14:                                               ; preds = %12
  %15 = tail call ptr @__errno_location() #20, !dbg !659
  %16 = load i32, ptr %15, align 4, !dbg !659, !tbaa !154
  switch i32 %16, label %17 [
    i32 11, label %23
    i32 4, label %23
  ], !dbg !660, !llvm.loop !661

17:                                               ; preds = %14
  %18 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1, !dbg !663
  %19 = load ptr, ptr %18, align 8, !dbg !663, !tbaa !270
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.11, ptr noundef %19), !dbg !664
  tail call void @llvm.dbg.value(metadata i64 poison, metadata !590, metadata !DIExpression()), !dbg !648
  tail call void @llvm.dbg.value(metadata ptr poison, metadata !591, metadata !DIExpression()), !dbg !648
  br label %30

20:                                               ; preds = %12
  %21 = getelementptr inbounds i8, ptr %7, i64 %10, !dbg !665
  tail call void @llvm.dbg.value(metadata ptr %21, metadata !591, metadata !DIExpression()), !dbg !648
  %22 = sub i64 %6, %10, !dbg !666
  tail call void @llvm.dbg.value(metadata i64 %22, metadata !590, metadata !DIExpression()), !dbg !648
  br label %23, !dbg !662

23:                                               ; preds = %14, %14, %20
  %24 = phi ptr [ %21, %20 ], [ %7, %14 ], [ %7, %14 ], !dbg !648
  %25 = phi i64 [ %22, %20 ], [ %6, %14 ], [ %6, %14 ]
  tail call void @llvm.dbg.value(metadata i64 %25, metadata !590, metadata !DIExpression()), !dbg !648
  tail call void @llvm.dbg.value(metadata ptr %24, metadata !591, metadata !DIExpression()), !dbg !648
  %26 = icmp eq i64 %25, 0, !dbg !649
  br i1 %26, label %27, label %5, !dbg !650

27:                                               ; preds = %23, %5, %3
  %28 = phi i64 [ 0, %3 ], [ %6, %5 ], [ 0, %23 ]
  tail call void @llvm.dbg.value(metadata i64 %28, metadata !590, metadata !DIExpression()), !dbg !648
  %29 = sub i64 %2, %28, !dbg !667
  br label %30, !dbg !668

30:                                               ; preds = %17, %27
  %31 = phi i64 [ %29, %27 ], [ -1, %17 ]
  ret i64 %31, !dbg !669
}

; Function Attrs: nofree
declare !dbg !670 noundef i64 @read(i32 noundef, ptr nocapture noundef, i64 noundef) local_unnamed_addr #6

; Function Attrs: nounwind uwtable
define noundef i32 @full_write(ptr nocapture noundef readonly %0, ptr nocapture noundef readonly %1, i64 noundef %2) local_unnamed_addr #3 !dbg !673 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !679, metadata !DIExpression()), !dbg !685
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !680, metadata !DIExpression()), !dbg !685
  tail call void @llvm.dbg.value(metadata i64 %2, metadata !681, metadata !DIExpression()), !dbg !685
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !682, metadata !DIExpression()), !dbg !685
  %4 = icmp eq i64 %2, 0, !dbg !686
  br i1 %4, label %19, label %5, !dbg !687

5:                                                ; preds = %3, %15
  %6 = phi ptr [ %16, %15 ], [ %1, %3 ]
  %7 = phi i64 [ %17, %15 ], [ %2, %3 ]
  tail call void @llvm.dbg.value(metadata ptr %6, metadata !682, metadata !DIExpression()), !dbg !685
  tail call void @llvm.dbg.value(metadata i64 %7, metadata !681, metadata !DIExpression()), !dbg !685
  %8 = load i32, ptr %0, align 8, !dbg !688, !tbaa !272
  %9 = tail call i64 @llvm.umin.i64(i64 %7, i64 2147483647), !dbg !689
  %10 = tail call i64 @write(i32 noundef %8, ptr noundef %6, i64 noundef %9) #19, !dbg !690
  tail call void @llvm.dbg.value(metadata i64 %10, metadata !683, metadata !DIExpression()), !dbg !691
  %11 = icmp sgt i64 %10, 0, !dbg !692
  br i1 %11, label %15, label %12, !dbg !694

12:                                               ; preds = %5
  %13 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1, !dbg !695
  %14 = load ptr, ptr %13, align 8, !dbg !695, !tbaa !270
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.12, ptr noundef %14), !dbg !697
  tail call void @llvm.dbg.value(metadata ptr poison, metadata !682, metadata !DIExpression()), !dbg !685
  tail call void @llvm.dbg.value(metadata i64 poison, metadata !681, metadata !DIExpression()), !dbg !685
  br label %19

15:                                               ; preds = %5
  %16 = getelementptr inbounds i8, ptr %6, i64 %10, !dbg !698
  tail call void @llvm.dbg.value(metadata ptr %16, metadata !682, metadata !DIExpression()), !dbg !685
  %17 = sub i64 %7, %10, !dbg !699
  tail call void @llvm.dbg.value(metadata i64 %17, metadata !681, metadata !DIExpression()), !dbg !685
  %18 = icmp eq i64 %17, 0, !dbg !686
  br i1 %18, label %19, label %5, !dbg !687, !llvm.loop !700

19:                                               ; preds = %15, %3, %12
  %20 = phi i32 [ -1, %12 ], [ 0, %3 ], [ 0, %15 ], !dbg !685
  ret i32 %20, !dbg !702
}

; Function Attrs: nofree
declare !dbg !703 noundef i64 @write(i32 noundef, ptr nocapture noundef readonly, i64 noundef) local_unnamed_addr #6

; Function Attrs: nounwind uwtable
define noundef i32 @xclose(ptr nocapture noundef %0) local_unnamed_addr #3 !dbg !706 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !708, metadata !DIExpression()), !dbg !710
  tail call void @llvm.dbg.value(metadata i32 0, metadata !709, metadata !DIExpression()), !dbg !710
  %2 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 2, !dbg !711
  %3 = load i8, ptr %2, align 8, !dbg !711, !tbaa !264, !range !713, !noundef !714
  %4 = icmp eq i8 %3, 0, !dbg !711
  br i1 %4, label %5, label %16, !dbg !715

5:                                                ; preds = %1
  %6 = load i32, ptr %0, align 8, !dbg !716, !tbaa !272
  %7 = tail call i32 @close(i32 noundef %6) #19, !dbg !719
  %8 = icmp eq i32 %7, 0, !dbg !720
  br i1 %8, label %12, label %9, !dbg !721

9:                                                ; preds = %5
  %10 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1, !dbg !722
  %11 = load ptr, ptr %10, align 8, !dbg !722, !tbaa !270
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.13, ptr noundef %11), !dbg !724
  tail call void @llvm.dbg.value(metadata i32 -1, metadata !709, metadata !DIExpression()), !dbg !710
  br label %12, !dbg !725

12:                                               ; preds = %9, %5
  %13 = phi i32 [ -1, %9 ], [ 0, %5 ], !dbg !710
  tail call void @llvm.dbg.value(metadata i32 %13, metadata !709, metadata !DIExpression()), !dbg !710
  %14 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1, !dbg !726
  %15 = load ptr, ptr %14, align 8, !dbg !726, !tbaa !270
  tail call void @free(ptr noundef %15) #19, !dbg !727
  br label %16, !dbg !728

16:                                               ; preds = %12, %1
  %17 = phi i32 [ 0, %1 ], [ %13, %12 ], !dbg !710
  tail call void @llvm.dbg.value(metadata i32 %17, metadata !709, metadata !DIExpression()), !dbg !710
  %18 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 3, !dbg !729
  %19 = load ptr, ptr %18, align 8, !dbg !729, !tbaa !539
  %20 = icmp eq ptr %19, null, !dbg !731
  %21 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 4, !dbg !732
  %22 = load ptr, ptr %21, align 8, !dbg !732, !tbaa !518
  br i1 %20, label %27, label %23, !dbg !733

23:                                               ; preds = %16
  %24 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 5, !dbg !734
  %25 = load i64, ptr %24, align 8, !dbg !734, !tbaa !542
  %26 = tail call i32 @munmap(ptr noundef %22, i64 noundef %25) #19, !dbg !736
  store ptr null, ptr %18, align 8, !dbg !737, !tbaa !539
  br label %28, !dbg !738

27:                                               ; preds = %16
  tail call void @free(ptr noundef %22) #19, !dbg !739
  br label %28

28:                                               ; preds = %27, %23
  %29 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 4, !dbg !741
  store ptr null, ptr %29, align 8, !dbg !742, !tbaa !518
  store i32 -1, ptr %0, align 8, !dbg !743, !tbaa !272
  %30 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1, !dbg !744
  store ptr null, ptr %30, align 8, !dbg !745, !tbaa !270
  ret i32 %17, !dbg !746
}

declare !dbg !747 i32 @close(i32 noundef) local_unnamed_addr #12

; Function Attrs: nounwind
declare !dbg !748 i32 @munmap(ptr noundef, i64 noundef) local_unnamed_addr #10

; Function Attrs: nofree nounwind uwtable
define i32 @parse_compression_level(i8 noundef signext %0, ptr noundef %1) local_unnamed_addr #0 !dbg !751 {
  tail call void @llvm.dbg.value(metadata i8 %0, metadata !755, metadata !DIExpression()), !dbg !759
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !756, metadata !DIExpression()), !dbg !759
  %3 = icmp eq ptr %1, null, !dbg !760
  %4 = select i1 %3, ptr @.str.14, ptr %1, !dbg !762
  tail call void @llvm.dbg.value(metadata ptr %4, metadata !756, metadata !DIExpression()), !dbg !759
  %5 = sext i8 %0 to i32, !dbg !763
  %6 = add i8 %0, -58, !dbg !765
  %7 = icmp ult i8 %6, -10, !dbg !765
  br i1 %7, label %29, label %8, !dbg !765

8:                                                ; preds = %2
  %9 = add nsw i32 %5, -48, !dbg !766
  tail call void @llvm.dbg.value(metadata i32 %9, metadata !757, metadata !DIExpression()), !dbg !759
  %10 = load i8, ptr %4, align 1, !dbg !767, !tbaa !300
  %11 = icmp eq i8 %10, 0, !dbg !769
  br i1 %11, label %26, label %12, !dbg !770

12:                                               ; preds = %8
  %13 = add i8 %10, -58, !dbg !771
  %14 = icmp ult i8 %13, -10, !dbg !771
  br i1 %14, label %29, label %15, !dbg !771

15:                                               ; preds = %12
  %16 = getelementptr inbounds i8, ptr %4, i64 1, !dbg !774
  %17 = load i8, ptr %16, align 1, !dbg !774, !tbaa !300
  %18 = icmp ne i8 %17, 0, !dbg !776
  %19 = icmp eq i32 %9, 0
  %20 = select i1 %18, i1 true, i1 %19, !dbg !777
  br i1 %20, label %29, label %21, !dbg !777

21:                                               ; preds = %15
  %22 = mul nuw nsw i32 %9, 10, !dbg !778
  %23 = add nsw i8 %10, -48, !dbg !779
  %24 = zext nneg i8 %23 to i32, !dbg !779
  %25 = add nuw nsw i32 %22, %24, !dbg !780
  tail call void @llvm.dbg.value(metadata i32 %25, metadata !757, metadata !DIExpression()), !dbg !759
  br label %26, !dbg !781

26:                                               ; preds = %21, %8
  %27 = phi i32 [ %25, %21 ], [ %9, %8 ], !dbg !759
  tail call void @llvm.dbg.value(metadata i32 %27, metadata !757, metadata !DIExpression()), !dbg !759
  %28 = icmp sgt i32 %27, 12
  br i1 %28, label %29, label %30, !dbg !782

29:                                               ; preds = %26, %15, %12, %2
  call void @llvm.dbg.label(metadata !758), !dbg !784
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str.15, i32 noundef %5, ptr noundef nonnull %4), !dbg !785
  br label %30, !dbg !786

30:                                               ; preds = %26, %29
  %31 = phi i32 [ -1, %29 ], [ %27, %26 ], !dbg !759
  ret i32 %31, !dbg !787
}

; Function Attrs: nounwind uwtable
define ptr @alloc_compressor(i32 noundef %0) local_unnamed_addr #3 !dbg !788 {
  tail call void @llvm.dbg.value(metadata i32 %0, metadata !795, metadata !DIExpression()), !dbg !797
  %2 = tail call ptr @libdeflate_alloc_compressor(i32 noundef %0) #19, !dbg !798
  tail call void @llvm.dbg.value(metadata ptr %2, metadata !796, metadata !DIExpression()), !dbg !797
  %3 = icmp eq ptr %2, null, !dbg !799
  br i1 %3, label %4, label %5, !dbg !801

4:                                                ; preds = %1
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.16, i32 noundef %0), !dbg !802
  br label %5, !dbg !804

5:                                                ; preds = %4, %1
  ret ptr %2, !dbg !805
}

declare !dbg !806 ptr @libdeflate_alloc_compressor(i32 noundef) local_unnamed_addr #12

; Function Attrs: nounwind uwtable
define ptr @alloc_decompressor() local_unnamed_addr #3 !dbg !807 {
  %1 = tail call ptr @libdeflate_alloc_decompressor() #19, !dbg !814
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !813, metadata !DIExpression()), !dbg !815
  %2 = icmp eq ptr %1, null, !dbg !816
  br i1 %2, label %3, label %4, !dbg !818

3:                                                ; preds = %0
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.17), !dbg !819
  br label %4, !dbg !819

4:                                                ; preds = %3, %0
  ret ptr %1, !dbg !820
}

declare !dbg !821 ptr @libdeflate_alloc_decompressor() local_unnamed_addr #12

; Function Attrs: nofree nounwind
declare !dbg !822 noundef i32 @vfprintf(ptr nocapture noundef, ptr nocapture noundef readonly, ptr noundef) local_unnamed_addr #11

; Function Attrs: nounwind
declare !dbg !825 ptr @strerror(i32 noundef) local_unnamed_addr #10

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare !dbg !829 ptr @strrchr(ptr noundef, i32 noundef) local_unnamed_addr #13

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare !dbg !832 i64 @strlen(ptr nocapture noundef) local_unnamed_addr #13

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #14

; Function Attrs: nofree nounwind
declare !dbg !835 noundef i32 @getc(ptr nocapture noundef) local_unnamed_addr #11

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare !dbg !838 noalias noundef ptr @realloc(ptr allocptr nocapture noundef, i64 noundef) local_unnamed_addr #15

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.assign(metadata, metadata, metadata, metadata, metadata, metadata) #8

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.value(metadata, metadata, metadata) #16

; Function Attrs: nofree nounwind
declare noundef i32 @fputc(i32 noundef, ptr nocapture noundef) local_unnamed_addr #17

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #16

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.uadd.sat.i64(i64, i64) #16

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #18

attributes #0 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #3 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { nofree "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #8 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #9 = { mustprogress nofree nosync nounwind willreturn memory(none) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #10 = { nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #11 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #12 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #13 = { mustprogress nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #14 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #15 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #16 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #17 = { nofree nounwind }
attributes #18 = { nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #19 = { nounwind }
attributes #20 = { nounwind willreturn memory(none) }
attributes #21 = { cold }
attributes #22 = { nounwind allocsize(0) }
attributes #23 = { nounwind willreturn memory(read) }
attributes #24 = { nounwind allocsize(1) }

!llvm.dbg.cu = !{!9}
!llvm.module.flags = !{!112, !113, !114, !115, !116, !117}
!llvm.ident = !{!118}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 104, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "programs/prog_util.c", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-re47mvcc/src", checksumkind: CSK_MD5, checksum: "f5828394855ff2cf64cee106b0be2151")
!3 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 112, elements: !5)
!4 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!5 = !{!6}
!6 = !DISubrange(count: 14)
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!8 = distinct !DIGlobalVariable(name: "prog_invocation_name", scope: !9, file: !2, line: 57, type: !110, isLocal: false, isDefinition: true)
!9 = distinct !DICompileUnit(language: DW_LANG_C99, file: !10, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !11, globals: !13, splitDebugInlining: false, nameTableKind: None)
!10 = !DIFile(filename: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-re47mvcc/src/programs/prog_util.c", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-re47mvcc/src", checksumkind: CSK_MD5, checksum: "f5828394855ff2cf64cee106b0be2151")
!11 = !{!12}
!12 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!13 = !{!0, !14, !19, !24, !29, !31, !36, !41, !46, !51, !56, !61, !66, !68, !70, !75, !80, !85, !7, !90, !95, !100, !105}
!14 = !DIGlobalVariableExpression(var: !15, expr: !DIExpression())
!15 = distinct !DIGlobalVariable(scope: null, file: !2, line: 166, type: !16, isLocal: true, isDefinition: true)
!16 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 120, elements: !17)
!17 = !{!18}
!18 = !DISubrange(count: 15)
!19 = !DIGlobalVariableExpression(var: !20, expr: !DIExpression())
!20 = distinct !DIGlobalVariable(scope: null, file: !2, line: 183, type: !21, isLocal: true, isDefinition: true)
!21 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 208, elements: !22)
!22 = !{!23}
!23 = !DISubrange(count: 26)
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(scope: null, file: !2, line: 206, type: !26, isLocal: true, isDefinition: true)
!26 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 128, elements: !27)
!27 = !{!28}
!28 = !DISubrange(count: 16)
!29 = !DIGlobalVariableExpression(var: !30, expr: !DIExpression())
!30 = distinct !DIGlobalVariable(scope: null, file: !2, line: 224, type: !21, isLocal: true, isDefinition: true)
!31 = !DIGlobalVariableExpression(var: !32, expr: !DIExpression())
!32 = distinct !DIGlobalVariable(scope: null, file: !2, line: 229, type: !33, isLocal: true, isDefinition: true)
!33 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 312, elements: !34)
!34 = !{!35}
!35 = !DISubrange(count: 39)
!36 = !DIGlobalVariableExpression(var: !37, expr: !DIExpression())
!37 = distinct !DIGlobalVariable(scope: null, file: !2, line: 234, type: !38, isLocal: true, isDefinition: true)
!38 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 328, elements: !39)
!39 = !{!40}
!40 = !DISubrange(count: 41)
!41 = !DIGlobalVariableExpression(var: !42, expr: !DIExpression())
!42 = distinct !DIGlobalVariable(scope: null, file: !2, line: 238, type: !43, isLocal: true, isDefinition: true)
!43 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 136, elements: !44)
!44 = !{!45}
!45 = !DISubrange(count: 17)
!46 = !DIGlobalVariableExpression(var: !47, expr: !DIExpression())
!47 = distinct !DIGlobalVariable(scope: null, file: !2, line: 243, type: !48, isLocal: true, isDefinition: true)
!48 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 160, elements: !49)
!49 = !{!50}
!50 = !DISubrange(count: 20)
!51 = !DIGlobalVariableExpression(var: !52, expr: !DIExpression())
!52 = distinct !DIGlobalVariable(scope: null, file: !2, line: 308, type: !53, isLocal: true, isDefinition: true)
!53 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 384, elements: !54)
!54 = !{!55}
!55 = !DISubrange(count: 48)
!56 = !DIGlobalVariableExpression(var: !57, expr: !DIExpression())
!57 = distinct !DIGlobalVariable(scope: null, file: !2, line: 343, type: !58, isLocal: true, isDefinition: true)
!58 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 232, elements: !59)
!59 = !{!60}
!60 = !DISubrange(count: 29)
!61 = !DIGlobalVariableExpression(var: !62, expr: !DIExpression())
!62 = distinct !DIGlobalVariable(scope: null, file: !2, line: 376, type: !63, isLocal: true, isDefinition: true)
!63 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 176, elements: !64)
!64 = !{!65}
!65 = !DISubrange(count: 22)
!66 = !DIGlobalVariableExpression(var: !67, expr: !DIExpression())
!67 = distinct !DIGlobalVariable(scope: null, file: !2, line: 394, type: !48, isLocal: true, isDefinition: true)
!68 = !DIGlobalVariableExpression(var: !69, expr: !DIExpression())
!69 = distinct !DIGlobalVariable(scope: null, file: !2, line: 411, type: !43, isLocal: true, isDefinition: true)
!70 = !DIGlobalVariableExpression(var: !71, expr: !DIExpression())
!71 = distinct !DIGlobalVariable(scope: null, file: !2, line: 444, type: !72, isLocal: true, isDefinition: true)
!72 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 8, elements: !73)
!73 = !{!74}
!74 = !DISubrange(count: 1)
!75 = !DIGlobalVariableExpression(var: !76, expr: !DIExpression())
!76 = distinct !DIGlobalVariable(scope: null, file: !2, line: 466, type: !77, isLocal: true, isDefinition: true)
!77 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 616, elements: !78)
!78 = !{!79}
!79 = !DISubrange(count: 77)
!80 = !DIGlobalVariableExpression(var: !81, expr: !DIExpression())
!81 = distinct !DIGlobalVariable(scope: null, file: !2, line: 479, type: !82, isLocal: true, isDefinition: true)
!82 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 448, elements: !83)
!83 = !{!84}
!84 = !DISubrange(count: 56)
!85 = !DIGlobalVariableExpression(var: !86, expr: !DIExpression())
!86 = distinct !DIGlobalVariable(scope: null, file: !2, line: 493, type: !87, isLocal: true, isDefinition: true)
!87 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 256, elements: !88)
!88 = !{!89}
!89 = !DISubrange(count: 32)
!90 = !DIGlobalVariableExpression(var: !91, expr: !DIExpression())
!91 = distinct !DIGlobalVariable(scope: null, file: !2, line: 64, type: !92, isLocal: true, isDefinition: true)
!92 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 40, elements: !93)
!93 = !{!94}
!94 = !DISubrange(count: 5)
!95 = !DIGlobalVariableExpression(var: !96, expr: !DIExpression())
!96 = distinct !DIGlobalVariable(scope: null, file: !2, line: 67, type: !97, isLocal: true, isDefinition: true)
!97 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 48, elements: !98)
!98 = !{!99}
!99 = !DISubrange(count: 6)
!100 = !DIGlobalVariableExpression(var: !101, expr: !DIExpression())
!101 = distinct !DIGlobalVariable(scope: null, file: !2, line: 69, type: !102, isLocal: true, isDefinition: true)
!102 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 16, elements: !103)
!103 = !{!104}
!104 = !DISubrange(count: 2)
!105 = !DIGlobalVariableExpression(var: !106, expr: !DIExpression())
!106 = distinct !DIGlobalVariable(scope: null, file: !2, line: 294, type: !107, isLocal: true, isDefinition: true)
!107 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 720, elements: !108)
!108 = !{!109}
!109 = !DISubrange(count: 90)
!110 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !111, size: 64)
!111 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4)
!112 = !{i32 7, !"Dwarf Version", i32 5}
!113 = !{i32 2, !"Debug Info Version", i32 3}
!114 = !{i32 1, !"wchar_size", i32 4}
!115 = !{i32 8, !"PIC Level", i32 2}
!116 = !{i32 7, !"uwtable", i32 2}
!117 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!118 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!119 = distinct !DISubprogram(name: "msg", scope: !2, file: !2, line: 76, type: !120, scopeLine: 77, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !122)
!120 = !DISubroutineType(types: !121)
!121 = !{null, !110, null}
!122 = !{!123, !124}
!123 = !DILocalVariable(name: "format", arg: 1, scope: !119, file: !2, line: 76, type: !110)
!124 = !DILocalVariable(name: "va", scope: !119, file: !2, line: 78, type: !125)
!125 = !DIDerivedType(tag: DW_TAG_typedef, name: "va_list", file: !126, line: 12, baseType: !127)
!126 = !DIFile(filename: "/usr/lib/llvm-18/lib/clang/18/include/__stdarg_va_list.h", directory: "", checksumkind: CSK_MD5, checksum: "7bd78a282b99fcfe41a9e3c566d14f7d")
!127 = !DIDerivedType(tag: DW_TAG_typedef, name: "__builtin_va_list", file: !2, baseType: !128)
!128 = !DICompositeType(tag: DW_TAG_array_type, baseType: !129, size: 192, elements: !73)
!129 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "__va_list_tag", size: 192, elements: !130)
!130 = !{!131, !133, !134, !135}
!131 = !DIDerivedType(tag: DW_TAG_member, name: "gp_offset", scope: !129, file: !2, line: 78, baseType: !132, size: 32)
!132 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!133 = !DIDerivedType(tag: DW_TAG_member, name: "fp_offset", scope: !129, file: !2, line: 78, baseType: !132, size: 32, offset: 32)
!134 = !DIDerivedType(tag: DW_TAG_member, name: "overflow_arg_area", scope: !129, file: !2, line: 78, baseType: !12, size: 64, offset: 64)
!135 = !DIDerivedType(tag: DW_TAG_member, name: "reg_save_area", scope: !129, file: !2, line: 78, baseType: !12, size: 64, offset: 128)
!136 = distinct !DIAssignID()
!137 = !DILocation(line: 0, scope: !119)
!138 = !DILocation(line: 78, column: 2, scope: !119)
!139 = !DILocation(line: 80, column: 2, scope: !119)
!140 = !DILocalVariable(name: "format", arg: 1, scope: !141, file: !2, line: 60, type: !110)
!141 = distinct !DISubprogram(name: "do_msg", scope: !2, file: !2, line: 60, type: !142, scopeLine: 61, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !146)
!142 = !DISubroutineType(types: !143)
!143 = !{null, !110, !144, !145}
!144 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!145 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !129, size: 64)
!146 = !{!140, !147, !148, !149}
!147 = !DILocalVariable(name: "with_errno", arg: 2, scope: !141, file: !2, line: 60, type: !144)
!148 = !DILocalVariable(name: "va", arg: 3, scope: !141, file: !2, line: 60, type: !145)
!149 = !DILocalVariable(name: "saved_errno", scope: !141, file: !2, line: 62, type: !150)
!150 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!151 = !DILocation(line: 0, scope: !141, inlinedAt: !152)
!152 = distinct !DILocation(line: 81, column: 2, scope: !119)
!153 = !DILocation(line: 62, column: 20, scope: !141, inlinedAt: !152)
!154 = !{!155, !155, i64 0}
!155 = !{!"int", !156, i64 0}
!156 = !{!"omnipotent char", !157, i64 0}
!157 = !{!"Simple C/C++ TBAA"}
!158 = !DILocation(line: 64, column: 10, scope: !141, inlinedAt: !152)
!159 = !{!160, !160, i64 0}
!160 = !{!"any pointer", !156, i64 0}
!161 = !DILocation(line: 64, column: 29, scope: !141, inlinedAt: !152)
!162 = !DILocation(line: 64, column: 2, scope: !141, inlinedAt: !152)
!163 = !DILocation(line: 65, column: 11, scope: !141, inlinedAt: !152)
!164 = !DILocation(line: 65, column: 2, scope: !141, inlinedAt: !152)
!165 = !DILocation(line: 0, scope: !166, inlinedAt: !152)
!166 = distinct !DILexicalBlock(scope: !141, file: !2, line: 66, column: 6)
!167 = !DILocation(line: 69, column: 3, scope: !166, inlinedAt: !152)
!168 = !DILocation(line: 71, column: 8, scope: !141, inlinedAt: !152)
!169 = !DILocation(line: 82, column: 2, scope: !119)
!170 = !DILocation(line: 83, column: 1, scope: !119)
!171 = distinct !DISubprogram(name: "msg_errno", scope: !2, file: !2, line: 87, type: !120, scopeLine: 88, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !172)
!172 = !{!173, !174}
!173 = !DILocalVariable(name: "format", arg: 1, scope: !171, file: !2, line: 87, type: !110)
!174 = !DILocalVariable(name: "va", scope: !171, file: !2, line: 89, type: !125)
!175 = distinct !DIAssignID()
!176 = !DILocation(line: 0, scope: !171)
!177 = !DILocation(line: 89, column: 2, scope: !171)
!178 = !DILocation(line: 91, column: 2, scope: !171)
!179 = !DILocation(line: 0, scope: !141, inlinedAt: !180)
!180 = distinct !DILocation(line: 92, column: 2, scope: !171)
!181 = !DILocation(line: 62, column: 20, scope: !141, inlinedAt: !180)
!182 = !DILocation(line: 64, column: 10, scope: !141, inlinedAt: !180)
!183 = !DILocation(line: 64, column: 29, scope: !141, inlinedAt: !180)
!184 = !DILocation(line: 64, column: 2, scope: !141, inlinedAt: !180)
!185 = !DILocation(line: 65, column: 11, scope: !141, inlinedAt: !180)
!186 = !DILocation(line: 65, column: 2, scope: !141, inlinedAt: !180)
!187 = !DILocation(line: 0, scope: !166, inlinedAt: !180)
!188 = !DILocation(line: 67, column: 29, scope: !166, inlinedAt: !180)
!189 = !DILocation(line: 67, column: 3, scope: !166, inlinedAt: !180)
!190 = !DILocation(line: 71, column: 8, scope: !141, inlinedAt: !180)
!191 = !DILocation(line: 93, column: 2, scope: !171)
!192 = !DILocation(line: 94, column: 1, scope: !171)
!193 = distinct !DISubprogram(name: "xmalloc", scope: !2, file: !2, line: 98, type: !194, scopeLine: 99, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !199)
!194 = !DISubroutineType(types: !195)
!195 = !{!12, !196}
!196 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !197, line: 18, baseType: !198)
!197 = !DIFile(filename: "/usr/lib/llvm-18/lib/clang/18/include/__stddef_size_t.h", directory: "", checksumkind: CSK_MD5, checksum: "2c44e821a2b1951cde2eb0fb2e656867")
!198 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!199 = !{!200, !201}
!200 = !DILocalVariable(name: "size", arg: 1, scope: !193, file: !2, line: 98, type: !196)
!201 = !DILocalVariable(name: "p", scope: !193, file: !2, line: 100, type: !12)
!202 = !DILocation(line: 0, scope: !193)
!203 = !DILocation(line: 100, column: 12, scope: !193)
!204 = !DILocation(line: 101, column: 8, scope: !205)
!205 = distinct !DILexicalBlock(scope: !193, file: !2, line: 101, column: 6)
!206 = !DILocation(line: 101, column: 16, scope: !205)
!207 = !DILocation(line: 102, column: 7, scope: !205)
!208 = !DILocation(line: 102, column: 3, scope: !205)
!209 = !DILocation(line: 103, column: 8, scope: !210)
!210 = distinct !DILexicalBlock(scope: !193, file: !2, line: 103, column: 6)
!211 = !DILocation(line: 103, column: 6, scope: !193)
!212 = !DILocation(line: 104, column: 3, scope: !210)
!213 = !DILocation(line: 105, column: 2, scope: !193)
!214 = !DISubprogram(name: "malloc", scope: !215, file: !215, line: 672, type: !194, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!215 = !DIFile(filename: "/usr/include/stdlib.h", directory: "", checksumkind: CSK_MD5, checksum: "7fa2ecb2348a66f8b44ab9a15abd0b72")
!216 = distinct !DISubprogram(name: "begin_program", scope: !2, file: !2, line: 130, type: !217, scopeLine: 131, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !221)
!217 = !DISubroutineType(types: !218)
!218 = !{null, !219}
!219 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !220, size: 64)
!220 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!221 = !{!222}
!222 = !DILocalVariable(name: "argv", arg: 1, scope: !216, file: !2, line: 130, type: !219)
!223 = !DILocation(line: 0, scope: !216)
!224 = !DILocation(line: 132, column: 38, scope: !216)
!225 = !DILocalVariable(name: "path", arg: 1, scope: !226, file: !2, line: 116, type: !110)
!226 = distinct !DISubprogram(name: "get_filename", scope: !2, file: !2, line: 116, type: !227, scopeLine: 117, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !229)
!227 = !DISubroutineType(types: !228)
!228 = !{!110, !110}
!229 = !{!225, !230}
!230 = !DILocalVariable(name: "slash", scope: !226, file: !2, line: 118, type: !110)
!231 = !DILocation(line: 0, scope: !226, inlinedAt: !232)
!232 = distinct !DILocation(line: 132, column: 25, scope: !216)
!233 = !DILocation(line: 118, column: 23, scope: !226, inlinedAt: !232)
!234 = !DILocation(line: 124, column: 12, scope: !235, inlinedAt: !232)
!235 = distinct !DILexicalBlock(scope: !226, file: !2, line: 124, column: 6)
!236 = !DILocation(line: 124, column: 6, scope: !226, inlinedAt: !232)
!237 = !DILocation(line: 132, column: 23, scope: !216)
!238 = !DILocation(line: 138, column: 1, scope: !216)
!239 = distinct !DISubprogram(name: "xopen_for_read", scope: !2, file: !2, line: 159, type: !240, scopeLine: 160, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !252)
!240 = !DISubroutineType(types: !241)
!241 = !{!150, !110, !144, !242}
!242 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !243, size: 64)
!243 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "file_stream", file: !244, line: 148, size: 384, elements: !245)
!244 = !DIFile(filename: "programs/prog_util.h", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-re47mvcc/src", checksumkind: CSK_MD5, checksum: "afb71528ea46500d7b8b7cb58b15a1b2")
!245 = !{!246, !247, !248, !249, !250, !251}
!246 = !DIDerivedType(tag: DW_TAG_member, name: "fd", scope: !243, file: !244, line: 149, baseType: !150, size: 32)
!247 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !243, file: !244, line: 150, baseType: !220, size: 64, offset: 64)
!248 = !DIDerivedType(tag: DW_TAG_member, name: "is_standard_stream", scope: !243, file: !244, line: 151, baseType: !144, size: 8, offset: 128)
!249 = !DIDerivedType(tag: DW_TAG_member, name: "mmap_token", scope: !243, file: !244, line: 152, baseType: !12, size: 64, offset: 192)
!250 = !DIDerivedType(tag: DW_TAG_member, name: "mmap_mem", scope: !243, file: !244, line: 153, baseType: !12, size: 64, offset: 256)
!251 = !DIDerivedType(tag: DW_TAG_member, name: "mmap_size", scope: !243, file: !244, line: 154, baseType: !196, size: 64, offset: 320)
!252 = !{!253, !254, !255}
!253 = !DILocalVariable(name: "path", arg: 1, scope: !239, file: !2, line: 159, type: !110)
!254 = !DILocalVariable(name: "symlink_ok", arg: 2, scope: !239, file: !2, line: 159, type: !144)
!255 = !DILocalVariable(name: "strm", arg: 3, scope: !239, file: !2, line: 159, type: !242)
!256 = !DILocation(line: 0, scope: !239)
!257 = !DILocation(line: 161, column: 8, scope: !239)
!258 = !DILocation(line: 164, column: 11, scope: !259)
!259 = distinct !DILexicalBlock(scope: !239, file: !2, line: 164, column: 6)
!260 = !DILocation(line: 162, column: 17, scope: !239)
!261 = !DILocation(line: 164, column: 6, scope: !239)
!262 = !DILocation(line: 165, column: 28, scope: !263)
!263 = distinct !DILexicalBlock(scope: !259, file: !2, line: 164, column: 20)
!264 = !{!265, !266, i64 16}
!265 = !{!"file_stream", !155, i64 0, !160, i64 8, !266, i64 16, !160, i64 24, !160, i64 32, !267, i64 40}
!266 = !{!"_Bool", !156, i64 0}
!267 = !{!"long", !156, i64 0}
!268 = !DILocation(line: 166, column: 9, scope: !263)
!269 = !DILocation(line: 166, column: 14, scope: !263)
!270 = !{!265, !160, i64 8}
!271 = !DILocation(line: 167, column: 12, scope: !263)
!272 = !{!265, !155, i64 0}
!273 = !DILocation(line: 171, column: 3, scope: !263)
!274 = !DILocation(line: 174, column: 27, scope: !239)
!275 = !DILocalVariable(name: "path", arg: 1, scope: !276, file: !2, line: 142, type: !110)
!276 = distinct !DISubprogram(name: "quote_path", scope: !2, file: !2, line: 142, type: !277, scopeLine: 143, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !279)
!277 = !DISubroutineType(types: !278)
!278 = !{!220, !110}
!279 = !{!275, !280, !281}
!280 = !DILocalVariable(name: "len", scope: !276, file: !2, line: 144, type: !196)
!281 = !DILocalVariable(name: "result", scope: !276, file: !2, line: 145, type: !220)
!282 = !DILocation(line: 0, scope: !276, inlinedAt: !283)
!283 = distinct !DILocation(line: 176, column: 15, scope: !239)
!284 = !DILocation(line: 144, column: 15, scope: !276, inlinedAt: !283)
!285 = !DILocation(line: 147, column: 32, scope: !276, inlinedAt: !283)
!286 = !DILocation(line: 0, scope: !193, inlinedAt: !287)
!287 = distinct !DILocation(line: 147, column: 11, scope: !276, inlinedAt: !283)
!288 = !DILocation(line: 100, column: 12, scope: !193, inlinedAt: !287)
!289 = !DILocation(line: 101, column: 8, scope: !205, inlinedAt: !287)
!290 = !DILocation(line: 101, column: 16, scope: !205, inlinedAt: !287)
!291 = !DILocation(line: 102, column: 7, scope: !205, inlinedAt: !287)
!292 = !DILocation(line: 102, column: 3, scope: !205, inlinedAt: !287)
!293 = !DILocation(line: 103, column: 8, scope: !210, inlinedAt: !287)
!294 = !DILocation(line: 103, column: 6, scope: !193, inlinedAt: !287)
!295 = !DILocation(line: 104, column: 3, scope: !210, inlinedAt: !287)
!296 = !DILocation(line: 176, column: 8, scope: !239)
!297 = !DILocation(line: 176, column: 13, scope: !239)
!298 = !DILocation(line: 177, column: 6, scope: !239)
!299 = !DILocation(line: 150, column: 12, scope: !276, inlinedAt: !283)
!300 = !{!156, !156, i64 0}
!301 = !DILocation(line: 151, column: 11, scope: !276, inlinedAt: !283)
!302 = !DILocation(line: 151, column: 2, scope: !276, inlinedAt: !283)
!303 = !DILocation(line: 152, column: 2, scope: !276, inlinedAt: !283)
!304 = !DILocation(line: 152, column: 18, scope: !276, inlinedAt: !283)
!305 = !DILocation(line: 153, column: 2, scope: !276, inlinedAt: !283)
!306 = !DILocation(line: 153, column: 22, scope: !276, inlinedAt: !283)
!307 = !DILocation(line: 180, column: 69, scope: !239)
!308 = !DILocation(line: 180, column: 13, scope: !239)
!309 = !DILocation(line: 180, column: 11, scope: !239)
!310 = !DILocation(line: 182, column: 15, scope: !311)
!311 = distinct !DILexicalBlock(scope: !239, file: !2, line: 182, column: 6)
!312 = !DILocation(line: 182, column: 6, scope: !239)
!313 = !DILocation(line: 183, column: 51, scope: !314)
!314 = distinct !DILexicalBlock(scope: !311, file: !2, line: 182, column: 20)
!315 = !DILocation(line: 183, column: 3, scope: !314)
!316 = !DILocation(line: 184, column: 14, scope: !314)
!317 = !DILocation(line: 184, column: 3, scope: !314)
!318 = !DILocation(line: 185, column: 3, scope: !314)
!319 = !DILocation(line: 193, column: 1, scope: !239)
!320 = !DISubprogram(name: "open", linkageName: "open64", scope: !321, file: !321, line: 212, type: !322, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!321 = !DIFile(filename: "/usr/include/fcntl.h", directory: "", checksumkind: CSK_MD5, checksum: "aa7b606679f16283f5b29fcd37124425")
!322 = !DISubroutineType(types: !323)
!323 = !{!150, !110, !150, null}
!324 = !DISubprogram(name: "free", scope: !215, file: !215, line: 687, type: !325, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!325 = !DISubroutineType(types: !326)
!326 = !{null, !12}
!327 = distinct !DISubprogram(name: "xopen_for_write", scope: !2, file: !2, line: 197, type: !240, scopeLine: 198, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !328)
!328 = !{!329, !330, !331, !332, !333, !334}
!329 = !DILocalVariable(name: "path", arg: 1, scope: !327, file: !2, line: 197, type: !110)
!330 = !DILocalVariable(name: "overwrite", arg: 2, scope: !327, file: !2, line: 197, type: !144)
!331 = !DILocalVariable(name: "strm", arg: 3, scope: !327, file: !2, line: 197, type: !242)
!332 = !DILocalVariable(name: "ret", scope: !327, file: !2, line: 199, type: !150)
!333 = !DILabel(scope: !327, name: "retry", file: !2, line: 219)
!334 = !DILabel(scope: !327, name: "err", file: !2, line: 251)
!335 = !DILocation(line: 0, scope: !327)
!336 = !DILocation(line: 201, column: 8, scope: !327)
!337 = !DILocation(line: 204, column: 11, scope: !338)
!338 = distinct !DILexicalBlock(scope: !327, file: !2, line: 204, column: 6)
!339 = !DILocation(line: 202, column: 17, scope: !327)
!340 = !DILocation(line: 204, column: 6, scope: !327)
!341 = !DILocation(line: 205, column: 28, scope: !342)
!342 = distinct !DILexicalBlock(scope: !338, file: !2, line: 204, column: 20)
!343 = !DILocation(line: 206, column: 9, scope: !342)
!344 = !DILocation(line: 206, column: 14, scope: !342)
!345 = !DILocation(line: 207, column: 12, scope: !342)
!346 = !DILocation(line: 211, column: 3, scope: !342)
!347 = !DILocation(line: 214, column: 27, scope: !327)
!348 = !DILocation(line: 0, scope: !276, inlinedAt: !349)
!349 = distinct !DILocation(line: 216, column: 15, scope: !327)
!350 = !DILocation(line: 144, column: 15, scope: !276, inlinedAt: !349)
!351 = !DILocation(line: 147, column: 32, scope: !276, inlinedAt: !349)
!352 = !DILocation(line: 0, scope: !193, inlinedAt: !353)
!353 = distinct !DILocation(line: 147, column: 11, scope: !276, inlinedAt: !349)
!354 = !DILocation(line: 100, column: 12, scope: !193, inlinedAt: !353)
!355 = !DILocation(line: 101, column: 8, scope: !205, inlinedAt: !353)
!356 = !DILocation(line: 101, column: 16, scope: !205, inlinedAt: !353)
!357 = !DILocation(line: 102, column: 7, scope: !205, inlinedAt: !353)
!358 = !DILocation(line: 102, column: 3, scope: !205, inlinedAt: !353)
!359 = !DILocation(line: 103, column: 8, scope: !210, inlinedAt: !353)
!360 = !DILocation(line: 103, column: 6, scope: !193, inlinedAt: !353)
!361 = !DILocation(line: 104, column: 3, scope: !210, inlinedAt: !353)
!362 = !DILocation(line: 216, column: 8, scope: !327)
!363 = !DILocation(line: 216, column: 13, scope: !327)
!364 = !DILocation(line: 217, column: 6, scope: !327)
!365 = !DILocation(line: 150, column: 12, scope: !276, inlinedAt: !349)
!366 = !DILocation(line: 151, column: 11, scope: !276, inlinedAt: !349)
!367 = !DILocation(line: 151, column: 2, scope: !276, inlinedAt: !349)
!368 = !DILocation(line: 152, column: 2, scope: !276, inlinedAt: !349)
!369 = !DILocation(line: 152, column: 18, scope: !276, inlinedAt: !349)
!370 = !DILocation(line: 153, column: 2, scope: !276, inlinedAt: !349)
!371 = !DILocation(line: 153, column: 22, scope: !276, inlinedAt: !349)
!372 = !DILocation(line: 227, column: 7, scope: !373)
!373 = distinct !DILexicalBlock(scope: !374, file: !2, line: 222, column: 20)
!374 = distinct !DILexicalBlock(scope: !327, file: !2, line: 222, column: 6)
!375 = !DILocation(line: 219, column: 1, scope: !327)
!376 = !DILocation(line: 220, column: 13, scope: !327)
!377 = !DILocation(line: 220, column: 11, scope: !327)
!378 = !DILocation(line: 222, column: 15, scope: !374)
!379 = !DILocation(line: 222, column: 6, scope: !327)
!380 = !DILocation(line: 223, column: 7, scope: !381)
!381 = distinct !DILexicalBlock(scope: !373, file: !2, line: 223, column: 7)
!382 = !DILocation(line: 223, column: 13, scope: !381)
!383 = !DILocation(line: 223, column: 7, scope: !373)
!384 = !DILocation(line: 242, column: 7, scope: !385)
!385 = distinct !DILexicalBlock(scope: !373, file: !2, line: 242, column: 7)
!386 = !DILocation(line: 242, column: 21, scope: !385)
!387 = !DILocation(line: 242, column: 7, scope: !373)
!388 = !DILocation(line: 224, column: 52, scope: !389)
!389 = distinct !DILexicalBlock(scope: !381, file: !2, line: 223, column: 24)
!390 = !DILocation(line: 224, column: 4, scope: !389)
!391 = !DILocation(line: 225, column: 4, scope: !389)
!392 = !DILocation(line: 228, column: 9, scope: !393)
!393 = distinct !DILexicalBlock(scope: !394, file: !2, line: 228, column: 8)
!394 = distinct !DILexicalBlock(scope: !395, file: !2, line: 227, column: 19)
!395 = distinct !DILexicalBlock(scope: !373, file: !2, line: 227, column: 7)
!396 = !DILocation(line: 228, column: 31, scope: !393)
!397 = !DILocation(line: 228, column: 35, scope: !393)
!398 = !DILocation(line: 228, column: 8, scope: !394)
!399 = !DILocation(line: 230, column: 15, scope: !400)
!400 = distinct !DILexicalBlock(scope: !393, file: !2, line: 228, column: 57)
!401 = !DILocation(line: 229, column: 5, scope: !400)
!402 = !DILocation(line: 232, column: 5, scope: !400)
!403 = !DILocation(line: 234, column: 12, scope: !394)
!404 = !DILocation(line: 236, column: 5, scope: !394)
!405 = !DILocation(line: 236, column: 33, scope: !394)
!406 = !DILocation(line: 234, column: 4, scope: !394)
!407 = !DILocation(line: 49, column: 16, scope: !408, inlinedAt: !412)
!408 = distinct !DISubprogram(name: "getchar", scope: !409, file: !409, line: 47, type: !410, scopeLine: 48, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9)
!409 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/stdio.h", directory: "", checksumkind: CSK_MD5, checksum: "482f6cda8975d1ad2408a10cdc1e14ac")
!410 = !DISubroutineType(types: !411)
!411 = !{!150}
!412 = distinct !DILocation(line: 237, column: 8, scope: !413)
!413 = distinct !DILexicalBlock(scope: !394, file: !2, line: 237, column: 8)
!414 = !DILocation(line: 49, column: 10, scope: !408, inlinedAt: !412)
!415 = !DILocation(line: 237, column: 18, scope: !413)
!416 = !DILocation(line: 237, column: 8, scope: !394)
!417 = !DILocation(line: 238, column: 5, scope: !418)
!418 = distinct !DILexicalBlock(scope: !413, file: !2, line: 237, column: 26)
!419 = !DILocation(line: 239, column: 5, scope: !418)
!420 = !DILocation(line: 243, column: 44, scope: !421)
!421 = distinct !DILexicalBlock(scope: !385, file: !2, line: 242, column: 27)
!422 = !DILocation(line: 243, column: 4, scope: !421)
!423 = !DILocation(line: 244, column: 4, scope: !421)
!424 = !DILocation(line: 251, column: 1, scope: !327)
!425 = !DILocation(line: 252, column: 13, scope: !327)
!426 = !DILocation(line: 252, column: 2, scope: !327)
!427 = !DILocation(line: 253, column: 2, scope: !327)
!428 = !DILocation(line: 254, column: 1, scope: !327)
!429 = !DISubprogram(name: "__errno_location", scope: !430, file: !430, line: 37, type: !431, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!430 = !DIFile(filename: "/usr/include/errno.h", directory: "", checksumkind: CSK_MD5, checksum: "047d5cf117ed2ec1460c1b2e072a4e50")
!431 = !DISubroutineType(types: !432)
!432 = !{!433}
!433 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !150, size: 64)
!434 = !DISubprogram(name: "isatty", scope: !435, file: !435, line: 809, type: !436, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!435 = !DIFile(filename: "/usr/include/unistd.h", directory: "", checksumkind: CSK_MD5, checksum: "877e832a8bb8424f9180387a13787475")
!436 = !DISubroutineType(types: !437)
!437 = !{!150, !150}
!438 = !DISubprogram(name: "fprintf", scope: !439, file: !439, line: 357, type: !440, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!439 = !DIFile(filename: "/usr/include/stdio.h", directory: "", checksumkind: CSK_MD5, checksum: "1e435c46987a169d9f9186f63a512303")
!440 = !DISubroutineType(types: !441)
!441 = !{!150, !442, !493, null}
!442 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !443)
!443 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !444, size: 64)
!444 = !DIDerivedType(tag: DW_TAG_typedef, name: "FILE", file: !445, line: 7, baseType: !446)
!445 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/types/FILE.h", directory: "", checksumkind: CSK_MD5, checksum: "571f9fb6223c42439075fdde11a0de5d")
!446 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_IO_FILE", file: !447, line: 49, size: 1728, elements: !448)
!447 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/types/struct_FILE.h", directory: "", checksumkind: CSK_MD5, checksum: "7a6d4a00a37ee6b9a40cd04bd01f5d00")
!448 = !{!449, !450, !451, !452, !453, !454, !455, !456, !457, !458, !459, !460, !461, !464, !466, !467, !468, !472, !474, !476, !477, !480, !482, !485, !488, !489, !490, !491, !492}
!449 = !DIDerivedType(tag: DW_TAG_member, name: "_flags", scope: !446, file: !447, line: 51, baseType: !150, size: 32)
!450 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_read_ptr", scope: !446, file: !447, line: 54, baseType: !220, size: 64, offset: 64)
!451 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_read_end", scope: !446, file: !447, line: 55, baseType: !220, size: 64, offset: 128)
!452 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_read_base", scope: !446, file: !447, line: 56, baseType: !220, size: 64, offset: 192)
!453 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_write_base", scope: !446, file: !447, line: 57, baseType: !220, size: 64, offset: 256)
!454 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_write_ptr", scope: !446, file: !447, line: 58, baseType: !220, size: 64, offset: 320)
!455 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_write_end", scope: !446, file: !447, line: 59, baseType: !220, size: 64, offset: 384)
!456 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_buf_base", scope: !446, file: !447, line: 60, baseType: !220, size: 64, offset: 448)
!457 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_buf_end", scope: !446, file: !447, line: 61, baseType: !220, size: 64, offset: 512)
!458 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_save_base", scope: !446, file: !447, line: 64, baseType: !220, size: 64, offset: 576)
!459 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_backup_base", scope: !446, file: !447, line: 65, baseType: !220, size: 64, offset: 640)
!460 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_save_end", scope: !446, file: !447, line: 66, baseType: !220, size: 64, offset: 704)
!461 = !DIDerivedType(tag: DW_TAG_member, name: "_markers", scope: !446, file: !447, line: 68, baseType: !462, size: 64, offset: 768)
!462 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !463, size: 64)
!463 = !DICompositeType(tag: DW_TAG_structure_type, name: "_IO_marker", file: !447, line: 36, flags: DIFlagFwdDecl)
!464 = !DIDerivedType(tag: DW_TAG_member, name: "_chain", scope: !446, file: !447, line: 70, baseType: !465, size: 64, offset: 832)
!465 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !446, size: 64)
!466 = !DIDerivedType(tag: DW_TAG_member, name: "_fileno", scope: !446, file: !447, line: 72, baseType: !150, size: 32, offset: 896)
!467 = !DIDerivedType(tag: DW_TAG_member, name: "_flags2", scope: !446, file: !447, line: 73, baseType: !150, size: 32, offset: 928)
!468 = !DIDerivedType(tag: DW_TAG_member, name: "_old_offset", scope: !446, file: !447, line: 74, baseType: !469, size: 64, offset: 960)
!469 = !DIDerivedType(tag: DW_TAG_typedef, name: "__off_t", file: !470, line: 152, baseType: !471)
!470 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "e1865d9fe29fe1b5ced550b7ba458f9e")
!471 = !DIBasicType(name: "long", size: 64, encoding: DW_ATE_signed)
!472 = !DIDerivedType(tag: DW_TAG_member, name: "_cur_column", scope: !446, file: !447, line: 77, baseType: !473, size: 16, offset: 1024)
!473 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!474 = !DIDerivedType(tag: DW_TAG_member, name: "_vtable_offset", scope: !446, file: !447, line: 78, baseType: !475, size: 8, offset: 1040)
!475 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!476 = !DIDerivedType(tag: DW_TAG_member, name: "_shortbuf", scope: !446, file: !447, line: 79, baseType: !72, size: 8, offset: 1048)
!477 = !DIDerivedType(tag: DW_TAG_member, name: "_lock", scope: !446, file: !447, line: 81, baseType: !478, size: 64, offset: 1088)
!478 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !479, size: 64)
!479 = !DIDerivedType(tag: DW_TAG_typedef, name: "_IO_lock_t", file: !447, line: 43, baseType: null)
!480 = !DIDerivedType(tag: DW_TAG_member, name: "_offset", scope: !446, file: !447, line: 89, baseType: !481, size: 64, offset: 1152)
!481 = !DIDerivedType(tag: DW_TAG_typedef, name: "__off64_t", file: !470, line: 153, baseType: !471)
!482 = !DIDerivedType(tag: DW_TAG_member, name: "_codecvt", scope: !446, file: !447, line: 91, baseType: !483, size: 64, offset: 1216)
!483 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !484, size: 64)
!484 = !DICompositeType(tag: DW_TAG_structure_type, name: "_IO_codecvt", file: !447, line: 37, flags: DIFlagFwdDecl)
!485 = !DIDerivedType(tag: DW_TAG_member, name: "_wide_data", scope: !446, file: !447, line: 92, baseType: !486, size: 64, offset: 1280)
!486 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !487, size: 64)
!487 = !DICompositeType(tag: DW_TAG_structure_type, name: "_IO_wide_data", file: !447, line: 38, flags: DIFlagFwdDecl)
!488 = !DIDerivedType(tag: DW_TAG_member, name: "_freeres_list", scope: !446, file: !447, line: 93, baseType: !465, size: 64, offset: 1344)
!489 = !DIDerivedType(tag: DW_TAG_member, name: "_freeres_buf", scope: !446, file: !447, line: 94, baseType: !12, size: 64, offset: 1408)
!490 = !DIDerivedType(tag: DW_TAG_member, name: "__pad5", scope: !446, file: !447, line: 95, baseType: !196, size: 64, offset: 1472)
!491 = !DIDerivedType(tag: DW_TAG_member, name: "_mode", scope: !446, file: !447, line: 96, baseType: !150, size: 32, offset: 1536)
!492 = !DIDerivedType(tag: DW_TAG_member, name: "_unused2", scope: !446, file: !447, line: 98, baseType: !48, size: 160, offset: 1568)
!493 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !110)
!494 = !DISubprogram(name: "unlink", scope: !435, file: !435, line: 858, type: !495, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!495 = !DISubroutineType(types: !496)
!496 = !{!150, !110}
!497 = distinct !DISubprogram(name: "map_file_contents", scope: !2, file: !2, line: 302, type: !498, scopeLine: 303, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !505)
!498 = !DISubroutineType(types: !499)
!499 = !{!150, !242, !500}
!500 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !501, line: 54, baseType: !502)
!501 = !DIFile(filename: "programs/../common/common_defs.h", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-re47mvcc/src", checksumkind: CSK_MD5, checksum: "8fb9924cfb41ec198685f08ad8d0a8eb")
!502 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint64_t", file: !503, line: 27, baseType: !504)
!503 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "256fcabbefa27ca8cf5e6d37525e6e16")
!504 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint64_t", file: !470, line: 45, baseType: !198)
!505 = !{!506, !507}
!506 = !DILocalVariable(name: "strm", arg: 1, scope: !497, file: !2, line: 302, type: !242)
!507 = !DILocalVariable(name: "size", arg: 2, scope: !497, file: !2, line: 302, type: !500)
!508 = !DILocation(line: 0, scope: !497)
!509 = !DILocation(line: 304, column: 11, scope: !510)
!510 = distinct !DILexicalBlock(scope: !497, file: !2, line: 304, column: 6)
!511 = !DILocation(line: 304, column: 6, scope: !497)
!512 = !DILocation(line: 305, column: 10, scope: !510)
!513 = !DILocation(line: 305, column: 3, scope: !510)
!514 = !DILocation(line: 334, column: 65, scope: !497)
!515 = !DILocation(line: 334, column: 19, scope: !497)
!516 = !DILocation(line: 334, column: 8, scope: !497)
!517 = !DILocation(line: 334, column: 17, scope: !497)
!518 = !{!265, !160, i64 32}
!519 = !DILocation(line: 335, column: 21, scope: !520)
!520 = distinct !DILexicalBlock(scope: !497, file: !2, line: 335, column: 6)
!521 = !DILocation(line: 335, column: 6, scope: !497)
!522 = !DILocation(line: 336, column: 18, scope: !523)
!523 = distinct !DILexicalBlock(scope: !520, file: !2, line: 335, column: 36)
!524 = !DILocation(line: 337, column: 7, scope: !525)
!525 = distinct !DILexicalBlock(scope: !523, file: !2, line: 337, column: 7)
!526 = !DILocation(line: 337, column: 7, scope: !523)
!527 = !DILocation(line: 338, column: 11, scope: !525)
!528 = !DILocation(line: 338, column: 4, scope: !525)
!529 = !DILocation(line: 341, column: 25, scope: !530)
!530 = distinct !DILexicalBlock(scope: !531, file: !2, line: 339, column: 24)
!531 = distinct !DILexicalBlock(scope: !523, file: !2, line: 339, column: 7)
!532 = !DILocation(line: 340, column: 4, scope: !530)
!533 = !DILocation(line: 342, column: 3, scope: !530)
!534 = !DILocation(line: 344, column: 13, scope: !535)
!535 = distinct !DILexicalBlock(scope: !531, file: !2, line: 342, column: 10)
!536 = !DILocation(line: 343, column: 4, scope: !535)
!537 = !DILocation(line: 352, column: 8, scope: !497)
!538 = !DILocation(line: 352, column: 19, scope: !497)
!539 = !{!265, !160, i64 24}
!540 = !DILocation(line: 355, column: 8, scope: !497)
!541 = !DILocation(line: 355, column: 18, scope: !497)
!542 = !{!265, !267, i64 40}
!543 = !DILocation(line: 356, column: 2, scope: !497)
!544 = !DILocation(line: 357, column: 1, scope: !497)
!545 = distinct !DISubprogram(name: "read_full_contents", scope: !2, file: !2, line: 258, type: !546, scopeLine: 259, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !548)
!546 = !DISubroutineType(types: !547)
!547 = !{!150, !242}
!548 = !{!549, !550, !551, !552, !553, !554, !558, !559}
!549 = !DILocalVariable(name: "strm", arg: 1, scope: !545, file: !2, line: 258, type: !242)
!550 = !DILocalVariable(name: "filled", scope: !545, file: !2, line: 260, type: !196)
!551 = !DILocalVariable(name: "capacity", scope: !545, file: !2, line: 261, type: !196)
!552 = !DILocalVariable(name: "buf", scope: !545, file: !2, line: 262, type: !220)
!553 = !DILocalVariable(name: "ret", scope: !545, file: !2, line: 263, type: !150)
!554 = !DILocalVariable(name: "newbuf", scope: !555, file: !2, line: 270, type: !220)
!555 = distinct !DILexicalBlock(scope: !556, file: !2, line: 269, column: 27)
!556 = distinct !DILexicalBlock(scope: !557, file: !2, line: 269, column: 7)
!557 = distinct !DILexicalBlock(scope: !545, file: !2, line: 268, column: 5)
!558 = !DILabel(scope: !545, name: "err", file: !2, line: 290)
!559 = !DILabel(scope: !545, name: "oom", file: !2, line: 293)
!560 = !DILocation(line: 0, scope: !545)
!561 = !DILocation(line: 0, scope: !193, inlinedAt: !562)
!562 = distinct !DILocation(line: 265, column: 8, scope: !545)
!563 = !DILocation(line: 100, column: 12, scope: !193, inlinedAt: !562)
!564 = !DILocation(line: 103, column: 8, scope: !210, inlinedAt: !562)
!565 = !DILocation(line: 103, column: 6, scope: !193, inlinedAt: !562)
!566 = !DILocation(line: 104, column: 3, scope: !210, inlinedAt: !562)
!567 = !DILocation(line: 266, column: 6, scope: !545)
!568 = !DILocation(line: 261, column: 9, scope: !545)
!569 = !DILocation(line: 265, column: 6, scope: !545)
!570 = !DILocation(line: 269, column: 14, scope: !556)
!571 = !DILocation(line: 269, column: 7, scope: !557)
!572 = !DILocation(line: 272, column: 17, scope: !573)
!573 = distinct !DILexicalBlock(scope: !555, file: !2, line: 272, column: 8)
!574 = !DILocation(line: 272, column: 8, scope: !555)
!575 = !DILocation(line: 274, column: 13, scope: !555)
!576 = !DILocation(line: 275, column: 13, scope: !555)
!577 = !DILocation(line: 0, scope: !555)
!578 = !DILocation(line: 276, column: 15, scope: !579)
!579 = distinct !DILexicalBlock(scope: !555, file: !2, line: 276, column: 8)
!580 = !DILocation(line: 0, scope: !556)
!581 = !DILocation(line: 280, column: 44, scope: !557)
!582 = !DILocalVariable(name: "strm", arg: 1, scope: !583, file: !2, line: 364, type: !242)
!583 = distinct !DISubprogram(name: "xread", scope: !2, file: !2, line: 364, type: !584, scopeLine: 365, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !588)
!584 = !DISubroutineType(types: !585)
!585 = !{!586, !242, !12, !196}
!586 = !DIDerivedType(tag: DW_TAG_typedef, name: "ssize_t", file: !439, line: 78, baseType: !587)
!587 = !DIDerivedType(tag: DW_TAG_typedef, name: "__ssize_t", file: !470, line: 194, baseType: !471)
!588 = !{!582, !589, !590, !591, !592, !593}
!589 = !DILocalVariable(name: "buf", arg: 2, scope: !583, file: !2, line: 364, type: !12)
!590 = !DILocalVariable(name: "count", arg: 3, scope: !583, file: !2, line: 364, type: !196)
!591 = !DILocalVariable(name: "p", scope: !583, file: !2, line: 366, type: !220)
!592 = !DILocalVariable(name: "orig_count", scope: !583, file: !2, line: 367, type: !196)
!593 = !DILocalVariable(name: "res", scope: !594, file: !2, line: 370, type: !586)
!594 = distinct !DILexicalBlock(scope: !583, file: !2, line: 369, column: 21)
!595 = !DILocation(line: 0, scope: !583, inlinedAt: !596)
!596 = distinct !DILocation(line: 280, column: 9, scope: !557)
!597 = !DILocation(line: 369, column: 15, scope: !583, inlinedAt: !596)
!598 = !DILocation(line: 369, column: 2, scope: !583, inlinedAt: !596)
!599 = !DILocation(line: 280, column: 22, scope: !557)
!600 = !DILocation(line: 371, column: 7, scope: !594, inlinedAt: !596)
!601 = !DILocation(line: 370, column: 28, scope: !594, inlinedAt: !596)
!602 = !DILocation(line: 370, column: 35, scope: !594, inlinedAt: !596)
!603 = !DILocation(line: 370, column: 17, scope: !594, inlinedAt: !596)
!604 = !DILocation(line: 0, scope: !594, inlinedAt: !596)
!605 = !DILocation(line: 371, column: 11, scope: !606, inlinedAt: !596)
!606 = distinct !DILexicalBlock(scope: !594, file: !2, line: 371, column: 7)
!607 = !DILocation(line: 373, column: 11, scope: !608, inlinedAt: !596)
!608 = distinct !DILexicalBlock(scope: !594, file: !2, line: 373, column: 7)
!609 = !DILocation(line: 373, column: 7, scope: !594, inlinedAt: !596)
!610 = !DILocation(line: 374, column: 8, scope: !611, inlinedAt: !596)
!611 = distinct !DILexicalBlock(scope: !612, file: !2, line: 374, column: 8)
!612 = distinct !DILexicalBlock(scope: !608, file: !2, line: 373, column: 16)
!613 = !DILocation(line: 374, column: 24, scope: !611, inlinedAt: !596)
!614 = distinct !{!614, !598, !615}
!615 = !DILocation(line: 381, column: 2, scope: !583, inlinedAt: !596)
!616 = !DILocation(line: 376, column: 46, scope: !612, inlinedAt: !596)
!617 = !DILocation(line: 376, column: 4, scope: !612, inlinedAt: !596)
!618 = !DILocation(line: 281, column: 7, scope: !557)
!619 = !DILocation(line: 379, column: 5, scope: !594, inlinedAt: !596)
!620 = !DILocation(line: 380, column: 9, scope: !594, inlinedAt: !596)
!621 = !DILocation(line: 382, column: 20, scope: !583, inlinedAt: !596)
!622 = !DILocation(line: 280, column: 9, scope: !557)
!623 = !DILocation(line: 281, column: 11, scope: !624)
!624 = distinct !DILexicalBlock(scope: !557, file: !2, line: 281, column: 7)
!625 = !DILocation(line: 283, column: 10, scope: !557)
!626 = !DILocation(line: 284, column: 15, scope: !545)
!627 = !DILocation(line: 284, column: 2, scope: !557)
!628 = distinct !{!628, !629, !630}
!629 = !DILocation(line: 268, column: 2, scope: !545)
!630 = !DILocation(line: 284, column: 19, scope: !545)
!631 = !DILocation(line: 286, column: 8, scope: !545)
!632 = !DILocation(line: 286, column: 17, scope: !545)
!633 = !DILocation(line: 287, column: 8, scope: !545)
!634 = !DILocation(line: 287, column: 18, scope: !545)
!635 = !DILocation(line: 288, column: 2, scope: !545)
!636 = !DILocation(line: 290, column: 1, scope: !545)
!637 = !DILocation(line: 291, column: 2, scope: !545)
!638 = !DILocation(line: 292, column: 2, scope: !545)
!639 = !DILocation(line: 293, column: 1, scope: !545)
!640 = !DILocation(line: 295, column: 54, scope: !545)
!641 = !DILocation(line: 294, column: 2, scope: !545)
!642 = !DILocation(line: 297, column: 2, scope: !545)
!643 = !DILocation(line: 298, column: 1, scope: !545)
!644 = !DISubprogram(name: "mmap", linkageName: "mmap64", scope: !645, file: !645, line: 61, type: !646, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!645 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/sys/mman.h", directory: "", checksumkind: CSK_MD5, checksum: "64e45994f192915f7be4ea1b04420e3e")
!646 = !DISubroutineType(types: !647)
!647 = !{!12, !12, !196, !150, !150, !150, !481}
!648 = !DILocation(line: 0, scope: !583)
!649 = !DILocation(line: 369, column: 15, scope: !583)
!650 = !DILocation(line: 369, column: 2, scope: !583)
!651 = !DILocation(line: 370, column: 28, scope: !594)
!652 = !DILocation(line: 370, column: 35, scope: !594)
!653 = !DILocation(line: 370, column: 17, scope: !594)
!654 = !DILocation(line: 0, scope: !594)
!655 = !DILocation(line: 371, column: 11, scope: !606)
!656 = !DILocation(line: 371, column: 7, scope: !594)
!657 = !DILocation(line: 373, column: 11, scope: !608)
!658 = !DILocation(line: 373, column: 7, scope: !594)
!659 = !DILocation(line: 374, column: 8, scope: !611)
!660 = !DILocation(line: 374, column: 24, scope: !611)
!661 = distinct !{!661, !650, !662}
!662 = !DILocation(line: 381, column: 2, scope: !583)
!663 = !DILocation(line: 376, column: 46, scope: !612)
!664 = !DILocation(line: 376, column: 4, scope: !612)
!665 = !DILocation(line: 379, column: 5, scope: !594)
!666 = !DILocation(line: 380, column: 9, scope: !594)
!667 = !DILocation(line: 382, column: 20, scope: !583)
!668 = !DILocation(line: 382, column: 2, scope: !583)
!669 = !DILocation(line: 383, column: 1, scope: !583)
!670 = !DISubprogram(name: "read", scope: !435, file: !435, line: 371, type: !671, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!671 = !DISubroutineType(types: !672)
!672 = !{!586, !150, !12, !196}
!673 = distinct !DISubprogram(name: "full_write", scope: !2, file: !2, line: 387, type: !674, scopeLine: 388, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !678)
!674 = !DISubroutineType(types: !675)
!675 = !{!150, !242, !676, !196}
!676 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !677, size: 64)
!677 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!678 = !{!679, !680, !681, !682, !683}
!679 = !DILocalVariable(name: "strm", arg: 1, scope: !673, file: !2, line: 387, type: !242)
!680 = !DILocalVariable(name: "buf", arg: 2, scope: !673, file: !2, line: 387, type: !676)
!681 = !DILocalVariable(name: "count", arg: 3, scope: !673, file: !2, line: 387, type: !196)
!682 = !DILocalVariable(name: "p", scope: !673, file: !2, line: 389, type: !110)
!683 = !DILocalVariable(name: "res", scope: !684, file: !2, line: 392, type: !586)
!684 = distinct !DILexicalBlock(scope: !673, file: !2, line: 391, column: 21)
!685 = !DILocation(line: 0, scope: !673)
!686 = !DILocation(line: 391, column: 15, scope: !673)
!687 = !DILocation(line: 391, column: 2, scope: !673)
!688 = !DILocation(line: 392, column: 29, scope: !684)
!689 = !DILocation(line: 392, column: 36, scope: !684)
!690 = !DILocation(line: 392, column: 17, scope: !684)
!691 = !DILocation(line: 0, scope: !684)
!692 = !DILocation(line: 393, column: 11, scope: !693)
!693 = distinct !DILexicalBlock(scope: !684, file: !2, line: 393, column: 7)
!694 = !DILocation(line: 393, column: 7, scope: !684)
!695 = !DILocation(line: 394, column: 44, scope: !696)
!696 = distinct !DILexicalBlock(scope: !693, file: !2, line: 393, column: 17)
!697 = !DILocation(line: 394, column: 4, scope: !696)
!698 = !DILocation(line: 397, column: 5, scope: !684)
!699 = !DILocation(line: 398, column: 9, scope: !684)
!700 = distinct !{!700, !687, !701}
!701 = !DILocation(line: 399, column: 2, scope: !673)
!702 = !DILocation(line: 401, column: 1, scope: !673)
!703 = !DISubprogram(name: "write", scope: !435, file: !435, line: 378, type: !704, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!704 = !DISubroutineType(types: !705)
!705 = !{!586, !150, !676, !196}
!706 = distinct !DISubprogram(name: "xclose", scope: !2, file: !2, line: 405, type: !546, scopeLine: 406, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !707)
!707 = !{!708, !709}
!708 = !DILocalVariable(name: "strm", arg: 1, scope: !706, file: !2, line: 405, type: !242)
!709 = !DILocalVariable(name: "ret", scope: !706, file: !2, line: 407, type: !150)
!710 = !DILocation(line: 0, scope: !706)
!711 = !DILocation(line: 409, column: 13, scope: !712)
!712 = distinct !DILexicalBlock(scope: !706, file: !2, line: 409, column: 6)
!713 = !{i8 0, i8 2}
!714 = !{}
!715 = !DILocation(line: 409, column: 6, scope: !706)
!716 = !DILocation(line: 410, column: 19, scope: !717)
!717 = distinct !DILexicalBlock(scope: !718, file: !2, line: 410, column: 7)
!718 = distinct !DILexicalBlock(scope: !712, file: !2, line: 409, column: 33)
!719 = !DILocation(line: 410, column: 7, scope: !717)
!720 = !DILocation(line: 410, column: 23, scope: !717)
!721 = !DILocation(line: 410, column: 7, scope: !718)
!722 = !DILocation(line: 411, column: 41, scope: !723)
!723 = distinct !DILexicalBlock(scope: !717, file: !2, line: 410, column: 29)
!724 = !DILocation(line: 411, column: 4, scope: !723)
!725 = !DILocation(line: 413, column: 3, scope: !723)
!726 = !DILocation(line: 414, column: 14, scope: !718)
!727 = !DILocation(line: 414, column: 3, scope: !718)
!728 = !DILocation(line: 415, column: 2, scope: !718)
!729 = !DILocation(line: 417, column: 12, scope: !730)
!730 = distinct !DILexicalBlock(scope: !706, file: !2, line: 417, column: 6)
!731 = !DILocation(line: 417, column: 23, scope: !730)
!732 = !DILocation(line: 0, scope: !730)
!733 = !DILocation(line: 417, column: 6, scope: !706)
!734 = !DILocation(line: 422, column: 32, scope: !735)
!735 = distinct !DILexicalBlock(scope: !730, file: !2, line: 417, column: 32)
!736 = !DILocation(line: 422, column: 3, scope: !735)
!737 = !DILocation(line: 424, column: 20, scope: !735)
!738 = !DILocation(line: 425, column: 2, scope: !735)
!739 = !DILocation(line: 426, column: 3, scope: !740)
!740 = distinct !DILexicalBlock(scope: !730, file: !2, line: 425, column: 9)
!741 = !DILocation(line: 428, column: 8, scope: !706)
!742 = !DILocation(line: 428, column: 17, scope: !706)
!743 = !DILocation(line: 429, column: 11, scope: !706)
!744 = !DILocation(line: 430, column: 8, scope: !706)
!745 = !DILocation(line: 430, column: 13, scope: !706)
!746 = !DILocation(line: 431, column: 2, scope: !706)
!747 = !DISubprogram(name: "close", scope: !435, file: !435, line: 358, type: !436, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!748 = !DISubprogram(name: "munmap", scope: !645, file: !645, line: 76, type: !749, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!749 = !DISubroutineType(types: !750)
!750 = !{!150, !12, !196}
!751 = distinct !DISubprogram(name: "parse_compression_level", scope: !2, file: !2, line: 439, type: !752, scopeLine: 440, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !754)
!752 = !DISubroutineType(types: !753)
!753 = !{!150, !4, !110}
!754 = !{!755, !756, !757, !758}
!755 = !DILocalVariable(name: "opt_char", arg: 1, scope: !751, file: !2, line: 439, type: !4)
!756 = !DILocalVariable(name: "arg", arg: 2, scope: !751, file: !2, line: 439, type: !110)
!757 = !DILocalVariable(name: "level", scope: !751, file: !2, line: 441, type: !150)
!758 = !DILabel(scope: !751, name: "invalid", file: !2, line: 465)
!759 = !DILocation(line: 0, scope: !751)
!760 = !DILocation(line: 443, column: 10, scope: !761)
!761 = distinct !DILexicalBlock(scope: !751, file: !2, line: 443, column: 6)
!762 = !DILocation(line: 443, column: 6, scope: !751)
!763 = !DILocation(line: 446, column: 6, scope: !764)
!764 = distinct !DILexicalBlock(scope: !751, file: !2, line: 446, column: 6)
!765 = !DILocation(line: 446, column: 21, scope: !764)
!766 = !DILocation(line: 448, column: 19, scope: !751)
!767 = !DILocation(line: 450, column: 6, scope: !768)
!768 = distinct !DILexicalBlock(scope: !751, file: !2, line: 450, column: 6)
!769 = !DILocation(line: 450, column: 13, scope: !768)
!770 = !DILocation(line: 450, column: 6, scope: !751)
!771 = !DILocation(line: 451, column: 20, scope: !772)
!772 = distinct !DILexicalBlock(scope: !773, file: !2, line: 451, column: 7)
!773 = distinct !DILexicalBlock(scope: !768, file: !2, line: 450, column: 22)
!774 = !DILocation(line: 453, column: 7, scope: !775)
!775 = distinct !DILexicalBlock(scope: !773, file: !2, line: 453, column: 7)
!776 = !DILocation(line: 453, column: 14, scope: !775)
!777 = !DILocation(line: 453, column: 7, scope: !773)
!778 = !DILocation(line: 457, column: 18, scope: !773)
!779 = !DILocation(line: 457, column: 34, scope: !773)
!780 = !DILocation(line: 457, column: 24, scope: !773)
!781 = !DILocation(line: 458, column: 2, scope: !773)
!782 = !DILocation(line: 460, column: 16, scope: !783)
!783 = distinct !DILexicalBlock(scope: !751, file: !2, line: 460, column: 6)
!784 = !DILocation(line: 465, column: 1, scope: !751)
!785 = !DILocation(line: 466, column: 2, scope: !751)
!786 = !DILocation(line: 468, column: 2, scope: !751)
!787 = !DILocation(line: 469, column: 1, scope: !751)
!788 = distinct !DISubprogram(name: "alloc_compressor", scope: !2, file: !2, line: 473, type: !789, scopeLine: 474, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !794)
!789 = !DISubroutineType(types: !790)
!790 = !{!791, !150}
!791 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !792, size: 64)
!792 = !DICompositeType(tag: DW_TAG_structure_type, name: "libdeflate_compressor", file: !793, line: 58, flags: DIFlagFwdDecl)
!793 = !DIFile(filename: "./libdeflate.h", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-re47mvcc/src", checksumkind: CSK_MD5, checksum: "917b4481da63d094bd99c1935dce8f91")
!794 = !{!795, !796}
!795 = !DILocalVariable(name: "level", arg: 1, scope: !788, file: !2, line: 473, type: !150)
!796 = !DILocalVariable(name: "c", scope: !788, file: !2, line: 475, type: !791)
!797 = !DILocation(line: 0, scope: !788)
!798 = !DILocation(line: 477, column: 6, scope: !788)
!799 = !DILocation(line: 478, column: 8, scope: !800)
!800 = distinct !DILexicalBlock(scope: !788, file: !2, line: 478, column: 6)
!801 = !DILocation(line: 478, column: 6, scope: !788)
!802 = !DILocation(line: 479, column: 3, scope: !803)
!803 = distinct !DILexicalBlock(scope: !800, file: !2, line: 478, column: 17)
!804 = !DILocation(line: 481, column: 2, scope: !803)
!805 = !DILocation(line: 482, column: 2, scope: !788)
!806 = !DISubprogram(name: "libdeflate_alloc_compressor", scope: !793, file: !793, line: 79, type: !789, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!807 = distinct !DISubprogram(name: "alloc_decompressor", scope: !2, file: !2, line: 487, type: !808, scopeLine: 488, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !812)
!808 = !DISubroutineType(types: !809)
!809 = !{!810}
!810 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !811, size: 64)
!811 = !DICompositeType(tag: DW_TAG_structure_type, name: "libdeflate_decompressor", file: !793, line: 170, flags: DIFlagFwdDecl)
!812 = !{!813}
!813 = !DILocalVariable(name: "d", scope: !807, file: !2, line: 489, type: !810)
!814 = !DILocation(line: 491, column: 6, scope: !807)
!815 = !DILocation(line: 0, scope: !807)
!816 = !DILocation(line: 492, column: 8, scope: !817)
!817 = distinct !DILexicalBlock(scope: !807, file: !2, line: 492, column: 6)
!818 = !DILocation(line: 492, column: 6, scope: !807)
!819 = !DILocation(line: 493, column: 3, scope: !817)
!820 = !DILocation(line: 495, column: 2, scope: !807)
!821 = !DISubprogram(name: "libdeflate_alloc_decompressor", scope: !793, file: !793, line: 185, type: !808, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!822 = !DISubprogram(name: "vfprintf", scope: !439, file: !439, line: 372, type: !823, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!823 = !DISubroutineType(types: !824)
!824 = !{!150, !442, !493, !145}
!825 = !DISubprogram(name: "strerror", scope: !826, file: !826, line: 419, type: !827, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!826 = !DIFile(filename: "/usr/include/string.h", directory: "", checksumkind: CSK_MD5, checksum: "165db1185644f68894fa9e0d17055d70")
!827 = !DISubroutineType(types: !828)
!828 = !{!220, !150}
!829 = !DISubprogram(name: "strrchr", scope: !826, file: !826, line: 273, type: !830, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!830 = !DISubroutineType(types: !831)
!831 = !{!220, !110, !150}
!832 = !DISubprogram(name: "strlen", scope: !826, file: !826, line: 407, type: !833, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!833 = !DISubroutineType(types: !834)
!834 = !{!198, !110}
!835 = !DISubprogram(name: "getc", scope: !439, file: !439, line: 576, type: !836, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!836 = !DISubroutineType(types: !837)
!837 = !{!150, !443}
!838 = !DISubprogram(name: "realloc", scope: !215, file: !215, line: 683, type: !839, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!839 = !DISubroutineType(types: !840)
!840 = !{!12, !12, !196}
