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
  call void @llvm.va_end(ptr %2), !dbg !169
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
  call void @llvm.va_end(ptr %2), !dbg !191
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
  br label %38, !dbg !273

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
  br i1 %20, label %21, label %22, !dbg !294

21:                                               ; preds = %18
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str), !dbg !295
  call void @llvm.dbg.value(metadata ptr %19, metadata !281, metadata !DIExpression()), !dbg !282
  br label %27, !dbg !296

22:                                               ; preds = %18
  call void @llvm.dbg.value(metadata ptr %19, metadata !281, metadata !DIExpression()), !dbg !282
  store i8 34, ptr %19, align 1, !dbg !297, !tbaa !298
  %23 = getelementptr inbounds i8, ptr %19, i64 1, !dbg !299
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %23, ptr nonnull align 1 %0, i64 %10, i1 false), !dbg !300
  %24 = getelementptr i8, ptr %19, i64 %10, !dbg !301
  %25 = getelementptr i8, ptr %24, i64 1, !dbg !301
  store i8 34, ptr %25, align 1, !dbg !302, !tbaa !298
  %26 = getelementptr i8, ptr %24, i64 2, !dbg !303
  store i8 0, ptr %26, align 1, !dbg !304, !tbaa !298
  br label %27, !dbg !305

27:                                               ; preds = %21, %22
  %28 = phi ptr [ %19, %22 ], [ null, %21 ], !dbg !282
  %29 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 1, !dbg !306
  store ptr %28, ptr %29, align 8, !dbg !307, !tbaa !270
  %30 = icmp eq ptr %28, null, !dbg !308
  br i1 %30, label %38, label %31, !dbg !310

31:                                               ; preds = %27
  %32 = select i1 %1, i32 2304, i32 133376, !dbg !311
  %33 = tail call i32 (ptr, i32, ...) @open64(ptr noundef nonnull %0, i32 noundef %32) #19, !dbg !312
  store i32 %33, ptr %2, align 8, !dbg !313, !tbaa !272
  %34 = icmp slt i32 %33, 0, !dbg !314
  br i1 %34, label %35, label %38, !dbg !316

35:                                               ; preds = %31
  %36 = load ptr, ptr %29, align 8, !dbg !317, !tbaa !270
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.2, ptr noundef %36), !dbg !319
  %37 = load ptr, ptr %29, align 8, !dbg !320, !tbaa !270
  tail call void @free(ptr noundef %37) #19, !dbg !321
  br label %38, !dbg !322

38:                                               ; preds = %31, %27, %35, %7
  %39 = phi i32 [ 0, %7 ], [ -1, %35 ], [ -1, %27 ], [ 0, %31 ], !dbg !256
  ret i32 %39, !dbg !323
}

; Function Attrs: nofree
declare !dbg !324 noundef i32 @open64(ptr nocapture noundef readonly, i32 noundef, ...) local_unnamed_addr #6

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare !dbg !328 void @free(ptr allocptr nocapture noundef) local_unnamed_addr #7

; Function Attrs: nounwind uwtable
define noundef i32 @xopen_for_write(ptr noundef readonly %0, i1 noundef zeroext %1, ptr nocapture noundef %2) local_unnamed_addr #3 !dbg !331 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !333, metadata !DIExpression()), !dbg !339
  tail call void @llvm.dbg.value(metadata i1 %1, metadata !334, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !339
  tail call void @llvm.dbg.value(metadata ptr %2, metadata !335, metadata !DIExpression()), !dbg !339
  tail call void @llvm.dbg.value(metadata i32 -1, metadata !336, metadata !DIExpression()), !dbg !339
  %4 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 3, !dbg !340
  %5 = icmp eq ptr %0, null, !dbg !341
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %4, i8 0, i64 16, i1 false), !dbg !343
  %6 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 2, !dbg !339
  br i1 %5, label %7, label %9, !dbg !344

7:                                                ; preds = %3
  store i8 1, ptr %6, align 8, !dbg !345, !tbaa !264
  %8 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 1, !dbg !347
  store ptr @.str.3, ptr %8, align 8, !dbg !348, !tbaa !270
  store i32 1, ptr %2, align 8, !dbg !349, !tbaa !272
  br label %66, !dbg !350

9:                                                ; preds = %3
  store i8 0, ptr %6, align 8, !dbg !351, !tbaa !264
  call void @llvm.dbg.value(metadata ptr %0, metadata !275, metadata !DIExpression()), !dbg !352
  %10 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #23, !dbg !354
  call void @llvm.dbg.value(metadata i64 %10, metadata !280, metadata !DIExpression()), !dbg !352
  %11 = add i64 %10, 3, !dbg !355
  call void @llvm.dbg.value(metadata i64 %11, metadata !200, metadata !DIExpression()), !dbg !356
  %12 = tail call noalias ptr @malloc(i64 noundef %11) #22, !dbg !358
  call void @llvm.dbg.value(metadata ptr %12, metadata !201, metadata !DIExpression()), !dbg !356
  %13 = icmp eq ptr %12, null, !dbg !359
  %14 = icmp eq i64 %11, 0
  %15 = and i1 %14, %13, !dbg !360
  br i1 %15, label %16, label %18, !dbg !360

16:                                               ; preds = %9
  %17 = tail call noalias dereferenceable_or_null(1) ptr @malloc(i64 noundef 1) #22, !dbg !361
  call void @llvm.dbg.value(metadata ptr %17, metadata !201, metadata !DIExpression()), !dbg !356
  br label %18, !dbg !362

18:                                               ; preds = %16, %9
  %19 = phi ptr [ %17, %16 ], [ %12, %9 ], !dbg !356
  call void @llvm.dbg.value(metadata ptr %19, metadata !201, metadata !DIExpression()), !dbg !356
  %20 = icmp eq ptr %19, null, !dbg !363
  br i1 %20, label %21, label %22, !dbg !364

21:                                               ; preds = %18
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str), !dbg !365
  call void @llvm.dbg.value(metadata ptr %19, metadata !281, metadata !DIExpression()), !dbg !352
  br label %27, !dbg !366

22:                                               ; preds = %18
  call void @llvm.dbg.value(metadata ptr %19, metadata !281, metadata !DIExpression()), !dbg !352
  store i8 34, ptr %19, align 1, !dbg !367, !tbaa !298
  %23 = getelementptr inbounds i8, ptr %19, i64 1, !dbg !368
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %23, ptr nonnull align 1 %0, i64 %10, i1 false), !dbg !369
  %24 = getelementptr i8, ptr %19, i64 %10, !dbg !370
  %25 = getelementptr i8, ptr %24, i64 1, !dbg !370
  store i8 34, ptr %25, align 1, !dbg !371, !tbaa !298
  %26 = getelementptr i8, ptr %24, i64 2, !dbg !372
  store i8 0, ptr %26, align 1, !dbg !373, !tbaa !298
  br label %27, !dbg !374

27:                                               ; preds = %21, %22
  %28 = phi ptr [ %19, %22 ], [ null, %21 ], !dbg !352
  %29 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 1, !dbg !375
  store ptr %28, ptr %29, align 8, !dbg !376, !tbaa !270
  %30 = icmp eq ptr %28, null, !dbg !377
  br i1 %30, label %63, label %31, !dbg !379

31:                                               ; preds = %27, %58
  call void @llvm.dbg.label(metadata !337), !dbg !380
  %32 = tail call i32 (ptr, i32, ...) @open64(ptr noundef nonnull %0, i32 noundef 131265, i32 noundef 420) #19, !dbg !381
  store i32 %32, ptr %2, align 8, !dbg !382, !tbaa !272
  %33 = icmp slt i32 %32, 0, !dbg !383
  br i1 %33, label %34, label %66, !dbg !385

34:                                               ; preds = %31
  %35 = tail call ptr @__errno_location() #20, !dbg !386
  %36 = load i32, ptr %35, align 4, !dbg !386, !tbaa !154
  %37 = icmp eq i32 %36, 17, !dbg !389
  br i1 %37, label %40, label %38, !dbg !390

38:                                               ; preds = %34
  %39 = load ptr, ptr %29, align 8, !dbg !391, !tbaa !270
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.4, ptr noundef %39), !dbg !393
  br label %63, !dbg !394

40:                                               ; preds = %34
  br i1 %1, label %58, label %41, !dbg !395

41:                                               ; preds = %40
  %42 = tail call i32 @isatty(i32 noundef 2) #19, !dbg !396
  %43 = icmp eq i32 %42, 0, !dbg !396
  br i1 %43, label %47, label %44, !dbg !400

44:                                               ; preds = %41
  %45 = tail call i32 @isatty(i32 noundef 0) #19, !dbg !401
  %46 = icmp eq i32 %45, 0, !dbg !401
  br i1 %46, label %47, label %49, !dbg !402

47:                                               ; preds = %44, %41
  %48 = load ptr, ptr %29, align 8, !dbg !403, !tbaa !270
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str.5, ptr noundef %48), !dbg !405
  tail call void @llvm.dbg.value(metadata i32 -2, metadata !336, metadata !DIExpression()), !dbg !339
  br label %63, !dbg !406

49:                                               ; preds = %44
  %50 = load ptr, ptr @stderr, align 8, !dbg !407, !tbaa !159
  %51 = load ptr, ptr @prog_invocation_name, align 8, !dbg !408, !tbaa !159
  %52 = load ptr, ptr %29, align 8, !dbg !409, !tbaa !270
  %53 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %50, ptr noundef nonnull @.str.6, ptr noundef %51, ptr noundef %52) #21, !dbg !410
  %54 = load ptr, ptr @stdin, align 8, !dbg !411, !tbaa !159
  %55 = tail call i32 @getc(ptr noundef %54), !dbg !418
  %56 = icmp eq i32 %55, 121, !dbg !419
  br i1 %56, label %58, label %57, !dbg !420

57:                                               ; preds = %49
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str.7), !dbg !421
  br label %63, !dbg !423

58:                                               ; preds = %49, %40
  %59 = tail call i32 @unlink(ptr noundef nonnull %0) #19, !dbg !424
  %60 = icmp eq i32 %59, 0, !dbg !426
  br i1 %60, label %31, label %61, !dbg !427

61:                                               ; preds = %58
  %62 = load ptr, ptr %29, align 8, !dbg !428, !tbaa !270
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.8, ptr noundef %62), !dbg !430
  br label %63, !dbg !431

63:                                               ; preds = %27, %61, %57, %47, %38
  %64 = phi i32 [ -1, %27 ], [ -1, %38 ], [ -1, %61 ], [ -1, %57 ], [ -2, %47 ], !dbg !339
  tail call void @llvm.dbg.value(metadata i32 %64, metadata !336, metadata !DIExpression()), !dbg !339
  call void @llvm.dbg.label(metadata !338), !dbg !432
  %65 = load ptr, ptr %29, align 8, !dbg !433, !tbaa !270
  tail call void @free(ptr noundef %65) #19, !dbg !434
  br label %66, !dbg !435

66:                                               ; preds = %31, %63, %7
  %67 = phi i32 [ 0, %7 ], [ %64, %63 ], [ 0, %31 ], !dbg !339
  ret i32 %67, !dbg !436
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.label(metadata) #8

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare !dbg !437 ptr @__errno_location() local_unnamed_addr #9

; Function Attrs: nounwind
declare !dbg !442 i32 @isatty(i32 noundef) local_unnamed_addr #10

; Function Attrs: nofree nounwind
declare !dbg !446 noundef i32 @fprintf(ptr nocapture noundef, ptr nocapture noundef readonly, ...) local_unnamed_addr #11

; Function Attrs: nofree nounwind
declare !dbg !502 noundef i32 @unlink(ptr nocapture noundef readonly) local_unnamed_addr #11

; Function Attrs: nounwind uwtable
define i32 @map_file_contents(ptr noundef %0, i64 noundef %1) local_unnamed_addr #3 !dbg !505 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !514, metadata !DIExpression()), !dbg !516
  tail call void @llvm.dbg.value(metadata i64 %1, metadata !515, metadata !DIExpression()), !dbg !516
  %3 = icmp eq i64 %1, 0, !dbg !517
  br i1 %3, label %4, label %6, !dbg !519

4:                                                ; preds = %2
  %5 = tail call fastcc i32 @read_full_contents(ptr noundef %0), !dbg !520
  br label %25, !dbg !521

6:                                                ; preds = %2
  %7 = load i32, ptr %0, align 8, !dbg !522, !tbaa !272
  %8 = tail call ptr @mmap64(ptr noundef null, i64 noundef %1, i32 noundef 1, i32 noundef 1, i32 noundef %7, i64 noundef 0) #19, !dbg !523
  %9 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 4, !dbg !524
  store ptr %8, ptr %9, align 8, !dbg !525, !tbaa !526
  %10 = icmp eq ptr %8, inttoptr (i64 -1 to ptr), !dbg !527
  br i1 %10, label %11, label %22, !dbg !529

11:                                               ; preds = %6
  store ptr null, ptr %9, align 8, !dbg !530, !tbaa !526
  %12 = tail call ptr @__errno_location() #20, !dbg !532
  %13 = load i32, ptr %12, align 4, !dbg !532, !tbaa !154
  switch i32 %13, label %19 [
    i32 19, label %14
    i32 12, label %16
  ], !dbg !534

14:                                               ; preds = %11
  %15 = tail call fastcc i32 @read_full_contents(ptr noundef nonnull %0), !dbg !535
  br label %25, !dbg !536

16:                                               ; preds = %11
  %17 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1, !dbg !537
  %18 = load ptr, ptr %17, align 8, !dbg !537, !tbaa !270
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str.9, ptr noundef %18), !dbg !540
  br label %25, !dbg !541

19:                                               ; preds = %11
  %20 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1, !dbg !542
  %21 = load ptr, ptr %20, align 8, !dbg !542, !tbaa !270
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.10, ptr noundef %21), !dbg !544
  br label %25

22:                                               ; preds = %6
  %23 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 3, !dbg !545
  store ptr %0, ptr %23, align 8, !dbg !546, !tbaa !547
  %24 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 5, !dbg !548
  store i64 %1, ptr %24, align 8, !dbg !549, !tbaa !550
  br label %25, !dbg !551

25:                                               ; preds = %16, %19, %22, %14, %4
  %26 = phi i32 [ %5, %4 ], [ %15, %14 ], [ 0, %22 ], [ -1, %19 ], [ -1, %16 ], !dbg !516
  ret i32 %26, !dbg !552
}

; Function Attrs: nounwind uwtable
define internal fastcc i32 @read_full_contents(ptr nocapture noundef %0) unnamed_addr #3 !dbg !553 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !557, metadata !DIExpression()), !dbg !568
  tail call void @llvm.dbg.value(metadata i64 0, metadata !558, metadata !DIExpression()), !dbg !568
  tail call void @llvm.dbg.value(metadata i64 4096, metadata !559, metadata !DIExpression()), !dbg !568
  call void @llvm.dbg.value(metadata i64 4096, metadata !200, metadata !DIExpression()), !dbg !569
  %2 = tail call noalias dereferenceable_or_null(4096) ptr @malloc(i64 noundef 4096) #22, !dbg !571
  call void @llvm.dbg.value(metadata ptr %2, metadata !201, metadata !DIExpression()), !dbg !569
  call void @llvm.dbg.value(metadata ptr %2, metadata !201, metadata !DIExpression()), !dbg !569
  %3 = icmp eq ptr %2, null, !dbg !572
  br i1 %3, label %6, label %4, !dbg !573

4:                                                ; preds = %1
  %5 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1
  br label %7, !dbg !574

6:                                                ; preds = %1
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str), !dbg !575
  tail call void @llvm.dbg.value(metadata ptr %2, metadata !560, metadata !DIExpression()), !dbg !568
  br label %75, !dbg !576

7:                                                ; preds = %4, %62
  %8 = phi i64 [ %64, %62 ], [ 0, %4 ], !dbg !568
  %9 = phi i64 [ %26, %62 ], [ 4096, %4 ], !dbg !577
  %10 = phi ptr [ %27, %62 ], [ %2, %4 ], !dbg !578
  tail call void @llvm.dbg.value(metadata ptr %10, metadata !560, metadata !DIExpression()), !dbg !568
  tail call void @llvm.dbg.value(metadata i64 %9, metadata !559, metadata !DIExpression()), !dbg !568
  tail call void @llvm.dbg.value(metadata i64 %8, metadata !558, metadata !DIExpression()), !dbg !568
  %11 = icmp eq i64 %8, %9, !dbg !579
  br i1 %11, label %12, label %25, !dbg !580

12:                                               ; preds = %7
  %13 = icmp eq i64 %9, -1, !dbg !581
  br i1 %13, label %20, label %14, !dbg !583

14:                                               ; preds = %12
  %15 = tail call i64 @llvm.uadd.sat.i64(i64 %9, i64 %9), !dbg !584
  tail call void @llvm.dbg.value(metadata i64 %15, metadata !559, metadata !DIExpression()), !dbg !568
  %16 = tail call ptr @realloc(ptr noundef %10, i64 noundef %15) #24, !dbg !585
  tail call void @llvm.dbg.value(metadata ptr %16, metadata !562, metadata !DIExpression()), !dbg !586
  %17 = icmp eq ptr %16, null, !dbg !587
  %18 = select i1 %17, ptr %10, ptr %16, !dbg !589
  %19 = select i1 %17, i32 4, i32 0, !dbg !589
  br label %20, !dbg !589

20:                                               ; preds = %14, %12
  %21 = phi i64 [ -1, %12 ], [ %15, %14 ], !dbg !568
  %22 = phi ptr [ %10, %12 ], [ %18, %14 ], !dbg !568
  %23 = phi i32 [ 4, %12 ], [ %19, %14 ]
  tail call void @llvm.dbg.value(metadata ptr %22, metadata !560, metadata !DIExpression()), !dbg !568
  tail call void @llvm.dbg.value(metadata i64 %21, metadata !559, metadata !DIExpression()), !dbg !568
  %24 = icmp eq i32 %23, 0
  br i1 %24, label %25, label %72

25:                                               ; preds = %20, %7
  %26 = phi i64 [ %21, %20 ], [ %9, %7 ], !dbg !577
  %27 = phi ptr [ %22, %20 ], [ %10, %7 ], !dbg !578
  tail call void @llvm.dbg.value(metadata ptr %27, metadata !560, metadata !DIExpression()), !dbg !568
  tail call void @llvm.dbg.value(metadata i64 %26, metadata !559, metadata !DIExpression()), !dbg !568
  %28 = sub i64 %26, %8, !dbg !590
  call void @llvm.dbg.value(metadata ptr %0, metadata !591, metadata !DIExpression()), !dbg !604
  call void @llvm.dbg.value(metadata !DIArgList(ptr %27, i64 %8), metadata !598, metadata !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 1, DW_OP_mul, DW_OP_plus, DW_OP_stack_value)), !dbg !604
  call void @llvm.dbg.value(metadata i64 %28, metadata !599, metadata !DIExpression()), !dbg !604
  call void @llvm.dbg.value(metadata !DIArgList(ptr %27, i64 %8), metadata !600, metadata !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 1, DW_OP_mul, DW_OP_plus, DW_OP_stack_value)), !dbg !604
  call void @llvm.dbg.value(metadata i64 %28, metadata !601, metadata !DIExpression()), !dbg !604
  %29 = icmp eq i64 %28, 0, !dbg !606
  br i1 %29, label %55, label %30, !dbg !607

30:                                               ; preds = %25
  %31 = getelementptr inbounds i8, ptr %27, i64 %8, !dbg !608
  call void @llvm.dbg.value(metadata ptr %31, metadata !598, metadata !DIExpression()), !dbg !604
  call void @llvm.dbg.value(metadata ptr %31, metadata !600, metadata !DIExpression()), !dbg !604
  br label %32, !dbg !607

32:                                               ; preds = %53, %30
  %33 = phi i64 [ %28, %30 ], [ %51, %53 ]
  %34 = phi ptr [ %31, %30 ], [ %50, %53 ]
  call void @llvm.dbg.value(metadata i64 %33, metadata !599, metadata !DIExpression()), !dbg !604
  call void @llvm.dbg.value(metadata ptr %34, metadata !600, metadata !DIExpression()), !dbg !604
  %35 = load i32, ptr %0, align 8, !dbg !609, !tbaa !272
  %36 = tail call i64 @llvm.umin.i64(i64 %33, i64 2147483647), !dbg !610
  %37 = tail call i64 @read(i32 noundef %35, ptr noundef %34, i64 noundef %36) #19, !dbg !611
  call void @llvm.dbg.value(metadata i64 %37, metadata !602, metadata !DIExpression()), !dbg !612
  %38 = icmp eq i64 %37, 0, !dbg !613
  br i1 %38, label %49, label %39, !dbg !615

39:                                               ; preds = %32
  %40 = icmp slt i64 %37, 0, !dbg !616
  br i1 %40, label %41, label %46, !dbg !618

41:                                               ; preds = %39
  %42 = tail call ptr @__errno_location() #20, !dbg !619
  %43 = load i32, ptr %42, align 4, !dbg !619, !tbaa !154
  switch i32 %43, label %44 [
    i32 11, label %49
    i32 4, label %49
  ], !dbg !622, !llvm.loop !623

44:                                               ; preds = %41
  %45 = load ptr, ptr %5, align 8, !dbg !626, !tbaa !270
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.11, ptr noundef %45), !dbg !627
  br label %49, !dbg !628

46:                                               ; preds = %39
  %47 = getelementptr inbounds i8, ptr %34, i64 %37, !dbg !629
  call void @llvm.dbg.value(metadata ptr %47, metadata !600, metadata !DIExpression()), !dbg !604
  %48 = sub i64 %33, %37, !dbg !630
  call void @llvm.dbg.value(metadata i64 %48, metadata !599, metadata !DIExpression()), !dbg !604
  br label %49, !dbg !624

49:                                               ; preds = %46, %44, %41, %41, %32
  %50 = phi ptr [ %34, %44 ], [ %47, %46 ], [ %34, %32 ], [ %34, %41 ], [ %34, %41 ], !dbg !604
  %51 = phi i64 [ %33, %44 ], [ %48, %46 ], [ %33, %32 ], [ %33, %41 ], [ %33, %41 ]
  %52 = phi i32 [ 1, %44 ], [ 0, %46 ], [ 3, %32 ], [ 2, %41 ], [ 2, %41 ]
  call void @llvm.dbg.value(metadata i64 %51, metadata !599, metadata !DIExpression()), !dbg !604
  call void @llvm.dbg.value(metadata ptr %50, metadata !600, metadata !DIExpression()), !dbg !604
  switch i32 %52, label %58 [
    i32 0, label %53
    i32 3, label %55
    i32 2, label %53
  ]

53:                                               ; preds = %49, %49
  call void @llvm.dbg.value(metadata i64 %51, metadata !599, metadata !DIExpression()), !dbg !604
  call void @llvm.dbg.value(metadata ptr %50, metadata !600, metadata !DIExpression()), !dbg !604
  %54 = icmp eq i64 %51, 0, !dbg !606
  br i1 %54, label %55, label %32, !dbg !607, !llvm.loop !631

55:                                               ; preds = %53, %49, %25
  %56 = phi i64 [ 0, %25 ], [ 0, %53 ], [ %51, %49 ]
  call void @llvm.dbg.value(metadata i64 %56, metadata !599, metadata !DIExpression()), !dbg !604
  %57 = sub i64 %28, %56, !dbg !632
  br label %58, !dbg !633

58:                                               ; preds = %49, %55
  %59 = phi i64 [ %57, %55 ], [ -1, %49 ]
  %60 = trunc i64 %59 to i32, !dbg !634
  tail call void @llvm.dbg.value(metadata i32 %60, metadata !561, metadata !DIExpression()), !dbg !568
  %61 = icmp slt i32 %60, 0, !dbg !635
  br i1 %61, label %69, label %62, !dbg !637

62:                                               ; preds = %58
  %63 = and i64 %59, 4294967295
  %64 = add i64 %63, %8, !dbg !638
  tail call void @llvm.dbg.value(metadata i64 %64, metadata !558, metadata !DIExpression()), !dbg !568
  %65 = icmp eq i32 %60, 0, !dbg !639
  br i1 %65, label %66, label %7, !dbg !640, !llvm.loop !641

66:                                               ; preds = %62
  %67 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 4, !dbg !643
  store ptr %27, ptr %67, align 8, !dbg !644, !tbaa !526
  %68 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 5, !dbg !645
  store i64 %64, ptr %68, align 8, !dbg !646, !tbaa !550
  br label %75, !dbg !647

69:                                               ; preds = %58, %72
  %70 = phi ptr [ %22, %72 ], [ %27, %58 ], !dbg !578
  %71 = phi i32 [ -1, %72 ], [ %60, %58 ], !dbg !568
  tail call void @llvm.dbg.value(metadata i32 %71, metadata !561, metadata !DIExpression()), !dbg !568
  tail call void @llvm.dbg.value(metadata ptr %70, metadata !560, metadata !DIExpression()), !dbg !568
  call void @llvm.dbg.label(metadata !566), !dbg !648
  tail call void @free(ptr noundef %70) #19, !dbg !649
  br label %75, !dbg !650

72:                                               ; preds = %20
  call void @llvm.dbg.label(metadata !567), !dbg !651
  %73 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1, !dbg !652
  %74 = load ptr, ptr %73, align 8, !dbg !652, !tbaa !270
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str.21, ptr noundef %74), !dbg !653
  tail call void @llvm.dbg.value(metadata i32 -1, metadata !561, metadata !DIExpression()), !dbg !568
  br label %69, !dbg !654

75:                                               ; preds = %6, %69, %66
  %76 = phi i32 [ %71, %69 ], [ 0, %66 ], [ -1, %6 ]
  ret i32 %76, !dbg !655
}

; Function Attrs: nounwind
declare !dbg !656 ptr @mmap64(ptr noundef, i64 noundef, i32 noundef, i32 noundef, i32 noundef, i64 noundef) local_unnamed_addr #10

; Function Attrs: nounwind uwtable
define i64 @xread(ptr nocapture noundef readonly %0, ptr nocapture noundef %1, i64 noundef %2) local_unnamed_addr #3 !dbg !592 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !591, metadata !DIExpression()), !dbg !660
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !598, metadata !DIExpression()), !dbg !660
  tail call void @llvm.dbg.value(metadata i64 %2, metadata !599, metadata !DIExpression()), !dbg !660
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !600, metadata !DIExpression()), !dbg !660
  tail call void @llvm.dbg.value(metadata i64 %2, metadata !601, metadata !DIExpression()), !dbg !660
  %4 = icmp eq i64 %2, 0, !dbg !661
  br i1 %4, label %30, label %5, !dbg !662

5:                                                ; preds = %3
  %6 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1
  br label %7, !dbg !662

7:                                                ; preds = %5, %28
  %8 = phi i64 [ %2, %5 ], [ %26, %28 ]
  %9 = phi ptr [ %1, %5 ], [ %25, %28 ]
  tail call void @llvm.dbg.value(metadata i64 %8, metadata !599, metadata !DIExpression()), !dbg !660
  tail call void @llvm.dbg.value(metadata ptr %9, metadata !600, metadata !DIExpression()), !dbg !660
  %10 = load i32, ptr %0, align 8, !dbg !663, !tbaa !272
  %11 = tail call i64 @llvm.umin.i64(i64 %8, i64 2147483647), !dbg !664
  %12 = tail call i64 @read(i32 noundef %10, ptr noundef %9, i64 noundef %11) #19, !dbg !665
  tail call void @llvm.dbg.value(metadata i64 %12, metadata !602, metadata !DIExpression()), !dbg !666
  %13 = icmp eq i64 %12, 0, !dbg !667
  br i1 %13, label %24, label %14, !dbg !668

14:                                               ; preds = %7
  %15 = icmp slt i64 %12, 0, !dbg !669
  br i1 %15, label %16, label %21, !dbg !670

16:                                               ; preds = %14
  %17 = tail call ptr @__errno_location() #20, !dbg !671
  %18 = load i32, ptr %17, align 4, !dbg !671, !tbaa !154
  switch i32 %18, label %19 [
    i32 11, label %24
    i32 4, label %24
  ], !dbg !672, !llvm.loop !673

19:                                               ; preds = %16
  %20 = load ptr, ptr %6, align 8, !dbg !675, !tbaa !270
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.11, ptr noundef %20), !dbg !676
  br label %24, !dbg !677

21:                                               ; preds = %14
  %22 = getelementptr inbounds i8, ptr %9, i64 %12, !dbg !678
  tail call void @llvm.dbg.value(metadata ptr %22, metadata !600, metadata !DIExpression()), !dbg !660
  %23 = sub i64 %8, %12, !dbg !679
  tail call void @llvm.dbg.value(metadata i64 %23, metadata !599, metadata !DIExpression()), !dbg !660
  br label %24, !dbg !674

24:                                               ; preds = %16, %16, %7, %21, %19
  %25 = phi ptr [ %9, %19 ], [ %22, %21 ], [ %9, %7 ], [ %9, %16 ], [ %9, %16 ], !dbg !660
  %26 = phi i64 [ %8, %19 ], [ %23, %21 ], [ %8, %7 ], [ %8, %16 ], [ %8, %16 ]
  %27 = phi i32 [ 1, %19 ], [ 0, %21 ], [ 3, %7 ], [ 2, %16 ], [ 2, %16 ]
  tail call void @llvm.dbg.value(metadata i64 %26, metadata !599, metadata !DIExpression()), !dbg !660
  tail call void @llvm.dbg.value(metadata ptr %25, metadata !600, metadata !DIExpression()), !dbg !660
  switch i32 %27, label %33 [
    i32 0, label %28
    i32 3, label %30
    i32 2, label %28
  ]

28:                                               ; preds = %24, %24
  tail call void @llvm.dbg.value(metadata i64 %26, metadata !599, metadata !DIExpression()), !dbg !660
  tail call void @llvm.dbg.value(metadata ptr %25, metadata !600, metadata !DIExpression()), !dbg !660
  %29 = icmp eq i64 %26, 0, !dbg !661
  br i1 %29, label %30, label %7, !dbg !662, !llvm.loop !673

30:                                               ; preds = %28, %24, %3
  %31 = phi i64 [ 0, %3 ], [ 0, %28 ], [ %26, %24 ]
  tail call void @llvm.dbg.value(metadata i64 %31, metadata !599, metadata !DIExpression()), !dbg !660
  %32 = sub i64 %2, %31, !dbg !680
  br label %33, !dbg !681

33:                                               ; preds = %24, %30
  %34 = phi i64 [ %32, %30 ], [ -1, %24 ]
  ret i64 %34, !dbg !682
}

; Function Attrs: nofree
declare !dbg !683 noundef i64 @read(i32 noundef, ptr nocapture noundef, i64 noundef) local_unnamed_addr #6

; Function Attrs: nounwind uwtable
define noundef i32 @full_write(ptr nocapture noundef readonly %0, ptr nocapture noundef readonly %1, i64 noundef %2) local_unnamed_addr #3 !dbg !686 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !692, metadata !DIExpression()), !dbg !698
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !693, metadata !DIExpression()), !dbg !698
  tail call void @llvm.dbg.value(metadata i64 %2, metadata !694, metadata !DIExpression()), !dbg !698
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !695, metadata !DIExpression()), !dbg !698
  %4 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1
  br label %5, !dbg !699

5:                                                ; preds = %19, %3
  %6 = phi i64 [ %2, %3 ], [ %20, %19 ]
  %7 = phi ptr [ %1, %3 ], [ %21, %19 ], !dbg !700
  tail call void @llvm.dbg.value(metadata ptr %7, metadata !695, metadata !DIExpression()), !dbg !698
  tail call void @llvm.dbg.value(metadata i64 %6, metadata !694, metadata !DIExpression()), !dbg !698
  %8 = icmp eq i64 %6, 0, !dbg !701
  br i1 %8, label %22, label %9, !dbg !699

9:                                                ; preds = %5
  %10 = load i32, ptr %0, align 8, !dbg !702, !tbaa !272
  %11 = tail call i64 @llvm.umin.i64(i64 %6, i64 2147483647), !dbg !703
  %12 = tail call i64 @write(i32 noundef %10, ptr noundef %7, i64 noundef %11) #19, !dbg !704
  tail call void @llvm.dbg.value(metadata i64 %12, metadata !696, metadata !DIExpression()), !dbg !705
  %13 = icmp sgt i64 %12, 0, !dbg !706
  br i1 %13, label %16, label %14, !dbg !708

14:                                               ; preds = %9
  %15 = load ptr, ptr %4, align 8, !dbg !709, !tbaa !270
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.12, ptr noundef %15), !dbg !711
  br label %19, !dbg !712

16:                                               ; preds = %9
  %17 = getelementptr inbounds i8, ptr %7, i64 %12, !dbg !713
  tail call void @llvm.dbg.value(metadata ptr %17, metadata !695, metadata !DIExpression()), !dbg !698
  %18 = sub i64 %6, %12, !dbg !714
  tail call void @llvm.dbg.value(metadata i64 %18, metadata !694, metadata !DIExpression()), !dbg !698
  br label %19, !dbg !715

19:                                               ; preds = %16, %14
  %20 = phi i64 [ %6, %14 ], [ %18, %16 ]
  %21 = phi ptr [ %7, %14 ], [ %17, %16 ], !dbg !698
  tail call void @llvm.dbg.value(metadata ptr %21, metadata !695, metadata !DIExpression()), !dbg !698
  tail call void @llvm.dbg.value(metadata i64 %20, metadata !694, metadata !DIExpression()), !dbg !698
  br i1 %13, label %5, label %22, !llvm.loop !716

22:                                               ; preds = %5, %19
  %23 = phi i32 [ -1, %19 ], [ 0, %5 ], !dbg !698
  ret i32 %23, !dbg !717
}

; Function Attrs: nofree
declare !dbg !718 noundef i64 @write(i32 noundef, ptr nocapture noundef readonly, i64 noundef) local_unnamed_addr #6

; Function Attrs: nounwind uwtable
define noundef i32 @xclose(ptr nocapture noundef %0) local_unnamed_addr #3 !dbg !721 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !723, metadata !DIExpression()), !dbg !725
  tail call void @llvm.dbg.value(metadata i32 0, metadata !724, metadata !DIExpression()), !dbg !725
  %2 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 2, !dbg !726
  %3 = load i8, ptr %2, align 8, !dbg !726, !tbaa !264, !range !728, !noundef !729
  %4 = icmp eq i8 %3, 0, !dbg !726
  br i1 %4, label %5, label %16, !dbg !730

5:                                                ; preds = %1
  %6 = load i32, ptr %0, align 8, !dbg !731, !tbaa !272
  %7 = tail call i32 @close(i32 noundef %6) #19, !dbg !734
  %8 = icmp eq i32 %7, 0, !dbg !735
  br i1 %8, label %12, label %9, !dbg !736

9:                                                ; preds = %5
  %10 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1, !dbg !737
  %11 = load ptr, ptr %10, align 8, !dbg !737, !tbaa !270
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.13, ptr noundef %11), !dbg !739
  tail call void @llvm.dbg.value(metadata i32 -1, metadata !724, metadata !DIExpression()), !dbg !725
  br label %12, !dbg !740

12:                                               ; preds = %9, %5
  %13 = phi i32 [ -1, %9 ], [ 0, %5 ], !dbg !725
  tail call void @llvm.dbg.value(metadata i32 %13, metadata !724, metadata !DIExpression()), !dbg !725
  %14 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1, !dbg !741
  %15 = load ptr, ptr %14, align 8, !dbg !741, !tbaa !270
  tail call void @free(ptr noundef %15) #19, !dbg !742
  br label %16, !dbg !743

16:                                               ; preds = %12, %1
  %17 = phi i32 [ 0, %1 ], [ %13, %12 ], !dbg !725
  tail call void @llvm.dbg.value(metadata i32 %17, metadata !724, metadata !DIExpression()), !dbg !725
  %18 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 3, !dbg !744
  %19 = load ptr, ptr %18, align 8, !dbg !744, !tbaa !547
  %20 = icmp eq ptr %19, null, !dbg !746
  %21 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 4, !dbg !747
  %22 = load ptr, ptr %21, align 8, !dbg !747, !tbaa !526
  br i1 %20, label %27, label %23, !dbg !748

23:                                               ; preds = %16
  %24 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 5, !dbg !749
  %25 = load i64, ptr %24, align 8, !dbg !749, !tbaa !550
  %26 = tail call i32 @munmap(ptr noundef %22, i64 noundef %25) #19, !dbg !751
  store ptr null, ptr %18, align 8, !dbg !752, !tbaa !547
  br label %28, !dbg !753

27:                                               ; preds = %16
  tail call void @free(ptr noundef %22) #19, !dbg !754
  br label %28

28:                                               ; preds = %27, %23
  %29 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 4, !dbg !756
  store ptr null, ptr %29, align 8, !dbg !757, !tbaa !526
  store i32 -1, ptr %0, align 8, !dbg !758, !tbaa !272
  %30 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1, !dbg !759
  store ptr null, ptr %30, align 8, !dbg !760, !tbaa !270
  ret i32 %17, !dbg !761
}

declare !dbg !762 i32 @close(i32 noundef) local_unnamed_addr #12

; Function Attrs: nounwind
declare !dbg !763 i32 @munmap(ptr noundef, i64 noundef) local_unnamed_addr #10

; Function Attrs: nofree nounwind uwtable
define i32 @parse_compression_level(i8 noundef signext %0, ptr noundef %1) local_unnamed_addr #0 !dbg !766 {
  tail call void @llvm.dbg.value(metadata i8 %0, metadata !770, metadata !DIExpression()), !dbg !774
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !771, metadata !DIExpression()), !dbg !774
  %3 = icmp eq ptr %1, null, !dbg !775
  %4 = select i1 %3, ptr @.str.14, ptr %1, !dbg !777
  tail call void @llvm.dbg.value(metadata ptr %4, metadata !771, metadata !DIExpression()), !dbg !774
  %5 = sext i8 %0 to i32, !dbg !778
  %6 = add i8 %0, -58, !dbg !780
  %7 = icmp ult i8 %6, -10, !dbg !780
  br i1 %7, label %29, label %8, !dbg !780

8:                                                ; preds = %2
  %9 = add nsw i32 %5, -48, !dbg !781
  tail call void @llvm.dbg.value(metadata i32 %9, metadata !772, metadata !DIExpression()), !dbg !774
  %10 = load i8, ptr %4, align 1, !dbg !782, !tbaa !298
  %11 = icmp eq i8 %10, 0, !dbg !784
  br i1 %11, label %26, label %12, !dbg !785

12:                                               ; preds = %8
  %13 = add i8 %10, -58, !dbg !786
  %14 = icmp ult i8 %13, -10, !dbg !786
  br i1 %14, label %29, label %15, !dbg !786

15:                                               ; preds = %12
  %16 = getelementptr inbounds i8, ptr %4, i64 1, !dbg !789
  %17 = load i8, ptr %16, align 1, !dbg !789, !tbaa !298
  %18 = icmp ne i8 %17, 0, !dbg !791
  %19 = icmp eq i32 %9, 0
  %20 = select i1 %18, i1 true, i1 %19, !dbg !792
  br i1 %20, label %29, label %21, !dbg !792

21:                                               ; preds = %15
  %22 = mul nuw nsw i32 %9, 10, !dbg !793
  %23 = add nsw i8 %10, -48, !dbg !794
  %24 = zext nneg i8 %23 to i32, !dbg !794
  %25 = add nuw nsw i32 %22, %24, !dbg !795
  tail call void @llvm.dbg.value(metadata i32 %25, metadata !772, metadata !DIExpression()), !dbg !774
  br label %26, !dbg !796

26:                                               ; preds = %21, %8
  %27 = phi i32 [ %25, %21 ], [ %9, %8 ], !dbg !774
  tail call void @llvm.dbg.value(metadata i32 %27, metadata !772, metadata !DIExpression()), !dbg !774
  %28 = icmp sgt i32 %27, 12
  br i1 %28, label %29, label %30, !dbg !797

29:                                               ; preds = %26, %15, %12, %2
  call void @llvm.dbg.label(metadata !773), !dbg !799
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str.15, i32 noundef %5, ptr noundef nonnull %4), !dbg !800
  br label %30, !dbg !801

30:                                               ; preds = %26, %29
  %31 = phi i32 [ -1, %29 ], [ %27, %26 ], !dbg !774
  ret i32 %31, !dbg !802
}

; Function Attrs: nounwind uwtable
define ptr @alloc_compressor(i32 noundef %0) local_unnamed_addr #3 !dbg !803 {
  tail call void @llvm.dbg.value(metadata i32 %0, metadata !810, metadata !DIExpression()), !dbg !812
  %2 = tail call ptr @libdeflate_alloc_compressor(i32 noundef %0) #19, !dbg !813
  tail call void @llvm.dbg.value(metadata ptr %2, metadata !811, metadata !DIExpression()), !dbg !812
  %3 = icmp eq ptr %2, null, !dbg !814
  br i1 %3, label %4, label %5, !dbg !816

4:                                                ; preds = %1
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.16, i32 noundef %0), !dbg !817
  br label %5, !dbg !819

5:                                                ; preds = %4, %1
  ret ptr %2, !dbg !820
}

declare !dbg !821 ptr @libdeflate_alloc_compressor(i32 noundef) local_unnamed_addr #12

; Function Attrs: nounwind uwtable
define ptr @alloc_decompressor() local_unnamed_addr #3 !dbg !822 {
  %1 = tail call ptr @libdeflate_alloc_decompressor() #19, !dbg !829
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !828, metadata !DIExpression()), !dbg !830
  %2 = icmp eq ptr %1, null, !dbg !831
  br i1 %2, label %3, label %4, !dbg !833

3:                                                ; preds = %0
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.17), !dbg !834
  br label %4, !dbg !834

4:                                                ; preds = %3, %0
  ret ptr %1, !dbg !835
}

declare !dbg !836 ptr @libdeflate_alloc_decompressor() local_unnamed_addr #12

; Function Attrs: nofree nounwind
declare !dbg !837 noundef i32 @vfprintf(ptr nocapture noundef, ptr nocapture noundef readonly, ptr noundef) local_unnamed_addr #11

; Function Attrs: nounwind
declare !dbg !840 ptr @strerror(i32 noundef) local_unnamed_addr #10

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare !dbg !844 ptr @strrchr(ptr noundef, i32 noundef) local_unnamed_addr #13

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare !dbg !847 i64 @strlen(ptr nocapture noundef) local_unnamed_addr #13

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #14

; Function Attrs: nofree nounwind
declare !dbg !850 noundef i32 @getc(ptr nocapture noundef) local_unnamed_addr #11

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare !dbg !853 noalias noundef ptr @realloc(ptr allocptr nocapture noundef, i64 noundef) local_unnamed_addr #15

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
!165 = !DILocation(line: 69, column: 11, scope: !166, inlinedAt: !152)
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
!187 = !DILocation(line: 67, column: 11, scope: !166, inlinedAt: !180)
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
!296 = !DILocation(line: 148, column: 6, scope: !276, inlinedAt: !283)
!297 = !DILocation(line: 150, column: 12, scope: !276, inlinedAt: !283)
!298 = !{!156, !156, i64 0}
!299 = !DILocation(line: 151, column: 11, scope: !276, inlinedAt: !283)
!300 = !DILocation(line: 151, column: 2, scope: !276, inlinedAt: !283)
!301 = !DILocation(line: 152, column: 2, scope: !276, inlinedAt: !283)
!302 = !DILocation(line: 152, column: 18, scope: !276, inlinedAt: !283)
!303 = !DILocation(line: 153, column: 2, scope: !276, inlinedAt: !283)
!304 = !DILocation(line: 153, column: 22, scope: !276, inlinedAt: !283)
!305 = !DILocation(line: 154, column: 2, scope: !276, inlinedAt: !283)
!306 = !DILocation(line: 176, column: 8, scope: !239)
!307 = !DILocation(line: 176, column: 13, scope: !239)
!308 = !DILocation(line: 177, column: 17, scope: !309)
!309 = distinct !DILexicalBlock(scope: !239, file: !2, line: 177, column: 6)
!310 = !DILocation(line: 177, column: 6, scope: !239)
!311 = !DILocation(line: 180, column: 69, scope: !239)
!312 = !DILocation(line: 180, column: 13, scope: !239)
!313 = !DILocation(line: 180, column: 11, scope: !239)
!314 = !DILocation(line: 182, column: 15, scope: !315)
!315 = distinct !DILexicalBlock(scope: !239, file: !2, line: 182, column: 6)
!316 = !DILocation(line: 182, column: 6, scope: !239)
!317 = !DILocation(line: 183, column: 51, scope: !318)
!318 = distinct !DILexicalBlock(scope: !315, file: !2, line: 182, column: 20)
!319 = !DILocation(line: 183, column: 3, scope: !318)
!320 = !DILocation(line: 184, column: 14, scope: !318)
!321 = !DILocation(line: 184, column: 3, scope: !318)
!322 = !DILocation(line: 185, column: 3, scope: !318)
!323 = !DILocation(line: 193, column: 1, scope: !239)
!324 = !DISubprogram(name: "open", linkageName: "open64", scope: !325, file: !325, line: 212, type: !326, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!325 = !DIFile(filename: "/usr/include/fcntl.h", directory: "", checksumkind: CSK_MD5, checksum: "aa7b606679f16283f5b29fcd37124425")
!326 = !DISubroutineType(types: !327)
!327 = !{!150, !110, !150, null}
!328 = !DISubprogram(name: "free", scope: !215, file: !215, line: 687, type: !329, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!329 = !DISubroutineType(types: !330)
!330 = !{null, !12}
!331 = distinct !DISubprogram(name: "xopen_for_write", scope: !2, file: !2, line: 197, type: !240, scopeLine: 198, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !332)
!332 = !{!333, !334, !335, !336, !337, !338}
!333 = !DILocalVariable(name: "path", arg: 1, scope: !331, file: !2, line: 197, type: !110)
!334 = !DILocalVariable(name: "overwrite", arg: 2, scope: !331, file: !2, line: 197, type: !144)
!335 = !DILocalVariable(name: "strm", arg: 3, scope: !331, file: !2, line: 197, type: !242)
!336 = !DILocalVariable(name: "ret", scope: !331, file: !2, line: 199, type: !150)
!337 = !DILabel(scope: !331, name: "retry", file: !2, line: 219)
!338 = !DILabel(scope: !331, name: "err", file: !2, line: 251)
!339 = !DILocation(line: 0, scope: !331)
!340 = !DILocation(line: 201, column: 8, scope: !331)
!341 = !DILocation(line: 204, column: 11, scope: !342)
!342 = distinct !DILexicalBlock(scope: !331, file: !2, line: 204, column: 6)
!343 = !DILocation(line: 202, column: 17, scope: !331)
!344 = !DILocation(line: 204, column: 6, scope: !331)
!345 = !DILocation(line: 205, column: 28, scope: !346)
!346 = distinct !DILexicalBlock(scope: !342, file: !2, line: 204, column: 20)
!347 = !DILocation(line: 206, column: 9, scope: !346)
!348 = !DILocation(line: 206, column: 14, scope: !346)
!349 = !DILocation(line: 207, column: 12, scope: !346)
!350 = !DILocation(line: 211, column: 3, scope: !346)
!351 = !DILocation(line: 214, column: 27, scope: !331)
!352 = !DILocation(line: 0, scope: !276, inlinedAt: !353)
!353 = distinct !DILocation(line: 216, column: 15, scope: !331)
!354 = !DILocation(line: 144, column: 15, scope: !276, inlinedAt: !353)
!355 = !DILocation(line: 147, column: 32, scope: !276, inlinedAt: !353)
!356 = !DILocation(line: 0, scope: !193, inlinedAt: !357)
!357 = distinct !DILocation(line: 147, column: 11, scope: !276, inlinedAt: !353)
!358 = !DILocation(line: 100, column: 12, scope: !193, inlinedAt: !357)
!359 = !DILocation(line: 101, column: 8, scope: !205, inlinedAt: !357)
!360 = !DILocation(line: 101, column: 16, scope: !205, inlinedAt: !357)
!361 = !DILocation(line: 102, column: 7, scope: !205, inlinedAt: !357)
!362 = !DILocation(line: 102, column: 3, scope: !205, inlinedAt: !357)
!363 = !DILocation(line: 103, column: 8, scope: !210, inlinedAt: !357)
!364 = !DILocation(line: 103, column: 6, scope: !193, inlinedAt: !357)
!365 = !DILocation(line: 104, column: 3, scope: !210, inlinedAt: !357)
!366 = !DILocation(line: 148, column: 6, scope: !276, inlinedAt: !353)
!367 = !DILocation(line: 150, column: 12, scope: !276, inlinedAt: !353)
!368 = !DILocation(line: 151, column: 11, scope: !276, inlinedAt: !353)
!369 = !DILocation(line: 151, column: 2, scope: !276, inlinedAt: !353)
!370 = !DILocation(line: 152, column: 2, scope: !276, inlinedAt: !353)
!371 = !DILocation(line: 152, column: 18, scope: !276, inlinedAt: !353)
!372 = !DILocation(line: 153, column: 2, scope: !276, inlinedAt: !353)
!373 = !DILocation(line: 153, column: 22, scope: !276, inlinedAt: !353)
!374 = !DILocation(line: 154, column: 2, scope: !276, inlinedAt: !353)
!375 = !DILocation(line: 216, column: 8, scope: !331)
!376 = !DILocation(line: 216, column: 13, scope: !331)
!377 = !DILocation(line: 217, column: 17, scope: !378)
!378 = distinct !DILexicalBlock(scope: !331, file: !2, line: 217, column: 6)
!379 = !DILocation(line: 217, column: 6, scope: !331)
!380 = !DILocation(line: 219, column: 1, scope: !331)
!381 = !DILocation(line: 220, column: 13, scope: !331)
!382 = !DILocation(line: 220, column: 11, scope: !331)
!383 = !DILocation(line: 222, column: 15, scope: !384)
!384 = distinct !DILexicalBlock(scope: !331, file: !2, line: 222, column: 6)
!385 = !DILocation(line: 222, column: 6, scope: !331)
!386 = !DILocation(line: 223, column: 7, scope: !387)
!387 = distinct !DILexicalBlock(scope: !388, file: !2, line: 223, column: 7)
!388 = distinct !DILexicalBlock(scope: !384, file: !2, line: 222, column: 20)
!389 = !DILocation(line: 223, column: 13, scope: !387)
!390 = !DILocation(line: 223, column: 7, scope: !388)
!391 = !DILocation(line: 224, column: 52, scope: !392)
!392 = distinct !DILexicalBlock(scope: !387, file: !2, line: 223, column: 24)
!393 = !DILocation(line: 224, column: 4, scope: !392)
!394 = !DILocation(line: 225, column: 4, scope: !392)
!395 = !DILocation(line: 227, column: 7, scope: !388)
!396 = !DILocation(line: 228, column: 9, scope: !397)
!397 = distinct !DILexicalBlock(scope: !398, file: !2, line: 228, column: 8)
!398 = distinct !DILexicalBlock(scope: !399, file: !2, line: 227, column: 19)
!399 = distinct !DILexicalBlock(scope: !388, file: !2, line: 227, column: 7)
!400 = !DILocation(line: 228, column: 31, scope: !397)
!401 = !DILocation(line: 228, column: 35, scope: !397)
!402 = !DILocation(line: 228, column: 8, scope: !398)
!403 = !DILocation(line: 230, column: 15, scope: !404)
!404 = distinct !DILexicalBlock(scope: !397, file: !2, line: 228, column: 57)
!405 = !DILocation(line: 229, column: 5, scope: !404)
!406 = !DILocation(line: 232, column: 5, scope: !404)
!407 = !DILocation(line: 234, column: 12, scope: !398)
!408 = !DILocation(line: 236, column: 5, scope: !398)
!409 = !DILocation(line: 236, column: 33, scope: !398)
!410 = !DILocation(line: 234, column: 4, scope: !398)
!411 = !DILocation(line: 49, column: 16, scope: !412, inlinedAt: !416)
!412 = distinct !DISubprogram(name: "getchar", scope: !413, file: !413, line: 47, type: !414, scopeLine: 48, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9)
!413 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/stdio.h", directory: "", checksumkind: CSK_MD5, checksum: "482f6cda8975d1ad2408a10cdc1e14ac")
!414 = !DISubroutineType(types: !415)
!415 = !{!150}
!416 = distinct !DILocation(line: 237, column: 8, scope: !417)
!417 = distinct !DILexicalBlock(scope: !398, file: !2, line: 237, column: 8)
!418 = !DILocation(line: 49, column: 10, scope: !412, inlinedAt: !416)
!419 = !DILocation(line: 237, column: 18, scope: !417)
!420 = !DILocation(line: 237, column: 8, scope: !398)
!421 = !DILocation(line: 238, column: 5, scope: !422)
!422 = distinct !DILexicalBlock(scope: !417, file: !2, line: 237, column: 26)
!423 = !DILocation(line: 239, column: 5, scope: !422)
!424 = !DILocation(line: 242, column: 7, scope: !425)
!425 = distinct !DILexicalBlock(scope: !388, file: !2, line: 242, column: 7)
!426 = !DILocation(line: 242, column: 21, scope: !425)
!427 = !DILocation(line: 242, column: 7, scope: !388)
!428 = !DILocation(line: 243, column: 44, scope: !429)
!429 = distinct !DILexicalBlock(scope: !425, file: !2, line: 242, column: 27)
!430 = !DILocation(line: 243, column: 4, scope: !429)
!431 = !DILocation(line: 244, column: 4, scope: !429)
!432 = !DILocation(line: 251, column: 1, scope: !331)
!433 = !DILocation(line: 252, column: 13, scope: !331)
!434 = !DILocation(line: 252, column: 2, scope: !331)
!435 = !DILocation(line: 253, column: 2, scope: !331)
!436 = !DILocation(line: 254, column: 1, scope: !331)
!437 = !DISubprogram(name: "__errno_location", scope: !438, file: !438, line: 37, type: !439, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!438 = !DIFile(filename: "/usr/include/errno.h", directory: "", checksumkind: CSK_MD5, checksum: "047d5cf117ed2ec1460c1b2e072a4e50")
!439 = !DISubroutineType(types: !440)
!440 = !{!441}
!441 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !150, size: 64)
!442 = !DISubprogram(name: "isatty", scope: !443, file: !443, line: 809, type: !444, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!443 = !DIFile(filename: "/usr/include/unistd.h", directory: "", checksumkind: CSK_MD5, checksum: "877e832a8bb8424f9180387a13787475")
!444 = !DISubroutineType(types: !445)
!445 = !{!150, !150}
!446 = !DISubprogram(name: "fprintf", scope: !447, file: !447, line: 357, type: !448, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!447 = !DIFile(filename: "/usr/include/stdio.h", directory: "", checksumkind: CSK_MD5, checksum: "1e435c46987a169d9f9186f63a512303")
!448 = !DISubroutineType(types: !449)
!449 = !{!150, !450, !501, null}
!450 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !451)
!451 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !452, size: 64)
!452 = !DIDerivedType(tag: DW_TAG_typedef, name: "FILE", file: !453, line: 7, baseType: !454)
!453 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/types/FILE.h", directory: "", checksumkind: CSK_MD5, checksum: "571f9fb6223c42439075fdde11a0de5d")
!454 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_IO_FILE", file: !455, line: 49, size: 1728, elements: !456)
!455 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/types/struct_FILE.h", directory: "", checksumkind: CSK_MD5, checksum: "7a6d4a00a37ee6b9a40cd04bd01f5d00")
!456 = !{!457, !458, !459, !460, !461, !462, !463, !464, !465, !466, !467, !468, !469, !472, !474, !475, !476, !480, !482, !484, !485, !488, !490, !493, !496, !497, !498, !499, !500}
!457 = !DIDerivedType(tag: DW_TAG_member, name: "_flags", scope: !454, file: !455, line: 51, baseType: !150, size: 32)
!458 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_read_ptr", scope: !454, file: !455, line: 54, baseType: !220, size: 64, offset: 64)
!459 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_read_end", scope: !454, file: !455, line: 55, baseType: !220, size: 64, offset: 128)
!460 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_read_base", scope: !454, file: !455, line: 56, baseType: !220, size: 64, offset: 192)
!461 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_write_base", scope: !454, file: !455, line: 57, baseType: !220, size: 64, offset: 256)
!462 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_write_ptr", scope: !454, file: !455, line: 58, baseType: !220, size: 64, offset: 320)
!463 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_write_end", scope: !454, file: !455, line: 59, baseType: !220, size: 64, offset: 384)
!464 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_buf_base", scope: !454, file: !455, line: 60, baseType: !220, size: 64, offset: 448)
!465 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_buf_end", scope: !454, file: !455, line: 61, baseType: !220, size: 64, offset: 512)
!466 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_save_base", scope: !454, file: !455, line: 64, baseType: !220, size: 64, offset: 576)
!467 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_backup_base", scope: !454, file: !455, line: 65, baseType: !220, size: 64, offset: 640)
!468 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_save_end", scope: !454, file: !455, line: 66, baseType: !220, size: 64, offset: 704)
!469 = !DIDerivedType(tag: DW_TAG_member, name: "_markers", scope: !454, file: !455, line: 68, baseType: !470, size: 64, offset: 768)
!470 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !471, size: 64)
!471 = !DICompositeType(tag: DW_TAG_structure_type, name: "_IO_marker", file: !455, line: 36, flags: DIFlagFwdDecl)
!472 = !DIDerivedType(tag: DW_TAG_member, name: "_chain", scope: !454, file: !455, line: 70, baseType: !473, size: 64, offset: 832)
!473 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !454, size: 64)
!474 = !DIDerivedType(tag: DW_TAG_member, name: "_fileno", scope: !454, file: !455, line: 72, baseType: !150, size: 32, offset: 896)
!475 = !DIDerivedType(tag: DW_TAG_member, name: "_flags2", scope: !454, file: !455, line: 73, baseType: !150, size: 32, offset: 928)
!476 = !DIDerivedType(tag: DW_TAG_member, name: "_old_offset", scope: !454, file: !455, line: 74, baseType: !477, size: 64, offset: 960)
!477 = !DIDerivedType(tag: DW_TAG_typedef, name: "__off_t", file: !478, line: 152, baseType: !479)
!478 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "e1865d9fe29fe1b5ced550b7ba458f9e")
!479 = !DIBasicType(name: "long", size: 64, encoding: DW_ATE_signed)
!480 = !DIDerivedType(tag: DW_TAG_member, name: "_cur_column", scope: !454, file: !455, line: 77, baseType: !481, size: 16, offset: 1024)
!481 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!482 = !DIDerivedType(tag: DW_TAG_member, name: "_vtable_offset", scope: !454, file: !455, line: 78, baseType: !483, size: 8, offset: 1040)
!483 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!484 = !DIDerivedType(tag: DW_TAG_member, name: "_shortbuf", scope: !454, file: !455, line: 79, baseType: !72, size: 8, offset: 1048)
!485 = !DIDerivedType(tag: DW_TAG_member, name: "_lock", scope: !454, file: !455, line: 81, baseType: !486, size: 64, offset: 1088)
!486 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !487, size: 64)
!487 = !DIDerivedType(tag: DW_TAG_typedef, name: "_IO_lock_t", file: !455, line: 43, baseType: null)
!488 = !DIDerivedType(tag: DW_TAG_member, name: "_offset", scope: !454, file: !455, line: 89, baseType: !489, size: 64, offset: 1152)
!489 = !DIDerivedType(tag: DW_TAG_typedef, name: "__off64_t", file: !478, line: 153, baseType: !479)
!490 = !DIDerivedType(tag: DW_TAG_member, name: "_codecvt", scope: !454, file: !455, line: 91, baseType: !491, size: 64, offset: 1216)
!491 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !492, size: 64)
!492 = !DICompositeType(tag: DW_TAG_structure_type, name: "_IO_codecvt", file: !455, line: 37, flags: DIFlagFwdDecl)
!493 = !DIDerivedType(tag: DW_TAG_member, name: "_wide_data", scope: !454, file: !455, line: 92, baseType: !494, size: 64, offset: 1280)
!494 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !495, size: 64)
!495 = !DICompositeType(tag: DW_TAG_structure_type, name: "_IO_wide_data", file: !455, line: 38, flags: DIFlagFwdDecl)
!496 = !DIDerivedType(tag: DW_TAG_member, name: "_freeres_list", scope: !454, file: !455, line: 93, baseType: !473, size: 64, offset: 1344)
!497 = !DIDerivedType(tag: DW_TAG_member, name: "_freeres_buf", scope: !454, file: !455, line: 94, baseType: !12, size: 64, offset: 1408)
!498 = !DIDerivedType(tag: DW_TAG_member, name: "__pad5", scope: !454, file: !455, line: 95, baseType: !196, size: 64, offset: 1472)
!499 = !DIDerivedType(tag: DW_TAG_member, name: "_mode", scope: !454, file: !455, line: 96, baseType: !150, size: 32, offset: 1536)
!500 = !DIDerivedType(tag: DW_TAG_member, name: "_unused2", scope: !454, file: !455, line: 98, baseType: !48, size: 160, offset: 1568)
!501 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !110)
!502 = !DISubprogram(name: "unlink", scope: !443, file: !443, line: 858, type: !503, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!503 = !DISubroutineType(types: !504)
!504 = !{!150, !110}
!505 = distinct !DISubprogram(name: "map_file_contents", scope: !2, file: !2, line: 302, type: !506, scopeLine: 303, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !513)
!506 = !DISubroutineType(types: !507)
!507 = !{!150, !242, !508}
!508 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !509, line: 54, baseType: !510)
!509 = !DIFile(filename: "programs/../common/common_defs.h", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-re47mvcc/src", checksumkind: CSK_MD5, checksum: "8fb9924cfb41ec198685f08ad8d0a8eb")
!510 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint64_t", file: !511, line: 27, baseType: !512)
!511 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "256fcabbefa27ca8cf5e6d37525e6e16")
!512 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint64_t", file: !478, line: 45, baseType: !198)
!513 = !{!514, !515}
!514 = !DILocalVariable(name: "strm", arg: 1, scope: !505, file: !2, line: 302, type: !242)
!515 = !DILocalVariable(name: "size", arg: 2, scope: !505, file: !2, line: 302, type: !508)
!516 = !DILocation(line: 0, scope: !505)
!517 = !DILocation(line: 304, column: 11, scope: !518)
!518 = distinct !DILexicalBlock(scope: !505, file: !2, line: 304, column: 6)
!519 = !DILocation(line: 304, column: 6, scope: !505)
!520 = !DILocation(line: 305, column: 10, scope: !518)
!521 = !DILocation(line: 305, column: 3, scope: !518)
!522 = !DILocation(line: 334, column: 65, scope: !505)
!523 = !DILocation(line: 334, column: 19, scope: !505)
!524 = !DILocation(line: 334, column: 8, scope: !505)
!525 = !DILocation(line: 334, column: 17, scope: !505)
!526 = !{!265, !160, i64 32}
!527 = !DILocation(line: 335, column: 21, scope: !528)
!528 = distinct !DILexicalBlock(scope: !505, file: !2, line: 335, column: 6)
!529 = !DILocation(line: 335, column: 6, scope: !505)
!530 = !DILocation(line: 336, column: 18, scope: !531)
!531 = distinct !DILexicalBlock(scope: !528, file: !2, line: 335, column: 36)
!532 = !DILocation(line: 337, column: 7, scope: !533)
!533 = distinct !DILexicalBlock(scope: !531, file: !2, line: 337, column: 7)
!534 = !DILocation(line: 337, column: 7, scope: !531)
!535 = !DILocation(line: 338, column: 11, scope: !533)
!536 = !DILocation(line: 338, column: 4, scope: !533)
!537 = !DILocation(line: 341, column: 25, scope: !538)
!538 = distinct !DILexicalBlock(scope: !539, file: !2, line: 339, column: 24)
!539 = distinct !DILexicalBlock(scope: !531, file: !2, line: 339, column: 7)
!540 = !DILocation(line: 340, column: 4, scope: !538)
!541 = !DILocation(line: 342, column: 3, scope: !538)
!542 = !DILocation(line: 344, column: 13, scope: !543)
!543 = distinct !DILexicalBlock(scope: !539, file: !2, line: 342, column: 10)
!544 = !DILocation(line: 343, column: 4, scope: !543)
!545 = !DILocation(line: 352, column: 8, scope: !505)
!546 = !DILocation(line: 352, column: 19, scope: !505)
!547 = !{!265, !160, i64 24}
!548 = !DILocation(line: 355, column: 8, scope: !505)
!549 = !DILocation(line: 355, column: 18, scope: !505)
!550 = !{!265, !267, i64 40}
!551 = !DILocation(line: 356, column: 2, scope: !505)
!552 = !DILocation(line: 357, column: 1, scope: !505)
!553 = distinct !DISubprogram(name: "read_full_contents", scope: !2, file: !2, line: 258, type: !554, scopeLine: 259, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !556)
!554 = !DISubroutineType(types: !555)
!555 = !{!150, !242}
!556 = !{!557, !558, !559, !560, !561, !562, !566, !567}
!557 = !DILocalVariable(name: "strm", arg: 1, scope: !553, file: !2, line: 258, type: !242)
!558 = !DILocalVariable(name: "filled", scope: !553, file: !2, line: 260, type: !196)
!559 = !DILocalVariable(name: "capacity", scope: !553, file: !2, line: 261, type: !196)
!560 = !DILocalVariable(name: "buf", scope: !553, file: !2, line: 262, type: !220)
!561 = !DILocalVariable(name: "ret", scope: !553, file: !2, line: 263, type: !150)
!562 = !DILocalVariable(name: "newbuf", scope: !563, file: !2, line: 270, type: !220)
!563 = distinct !DILexicalBlock(scope: !564, file: !2, line: 269, column: 27)
!564 = distinct !DILexicalBlock(scope: !565, file: !2, line: 269, column: 7)
!565 = distinct !DILexicalBlock(scope: !553, file: !2, line: 268, column: 5)
!566 = !DILabel(scope: !553, name: "err", file: !2, line: 290)
!567 = !DILabel(scope: !553, name: "oom", file: !2, line: 293)
!568 = !DILocation(line: 0, scope: !553)
!569 = !DILocation(line: 0, scope: !193, inlinedAt: !570)
!570 = distinct !DILocation(line: 265, column: 8, scope: !553)
!571 = !DILocation(line: 100, column: 12, scope: !193, inlinedAt: !570)
!572 = !DILocation(line: 103, column: 8, scope: !210, inlinedAt: !570)
!573 = !DILocation(line: 103, column: 6, scope: !193, inlinedAt: !570)
!574 = !DILocation(line: 268, column: 2, scope: !553)
!575 = !DILocation(line: 104, column: 3, scope: !210, inlinedAt: !570)
!576 = !DILocation(line: 266, column: 6, scope: !553)
!577 = !DILocation(line: 261, column: 9, scope: !553)
!578 = !DILocation(line: 265, column: 6, scope: !553)
!579 = !DILocation(line: 269, column: 14, scope: !564)
!580 = !DILocation(line: 269, column: 7, scope: !565)
!581 = !DILocation(line: 272, column: 17, scope: !582)
!582 = distinct !DILexicalBlock(scope: !563, file: !2, line: 272, column: 8)
!583 = !DILocation(line: 272, column: 8, scope: !563)
!584 = !DILocation(line: 274, column: 13, scope: !563)
!585 = !DILocation(line: 275, column: 13, scope: !563)
!586 = !DILocation(line: 0, scope: !563)
!587 = !DILocation(line: 276, column: 15, scope: !588)
!588 = distinct !DILexicalBlock(scope: !563, file: !2, line: 276, column: 8)
!589 = !DILocation(line: 0, scope: !564)
!590 = !DILocation(line: 280, column: 44, scope: !565)
!591 = !DILocalVariable(name: "strm", arg: 1, scope: !592, file: !2, line: 364, type: !242)
!592 = distinct !DISubprogram(name: "xread", scope: !2, file: !2, line: 364, type: !593, scopeLine: 365, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !597)
!593 = !DISubroutineType(types: !594)
!594 = !{!595, !242, !12, !196}
!595 = !DIDerivedType(tag: DW_TAG_typedef, name: "ssize_t", file: !447, line: 78, baseType: !596)
!596 = !DIDerivedType(tag: DW_TAG_typedef, name: "__ssize_t", file: !478, line: 194, baseType: !479)
!597 = !{!591, !598, !599, !600, !601, !602}
!598 = !DILocalVariable(name: "buf", arg: 2, scope: !592, file: !2, line: 364, type: !12)
!599 = !DILocalVariable(name: "count", arg: 3, scope: !592, file: !2, line: 364, type: !196)
!600 = !DILocalVariable(name: "p", scope: !592, file: !2, line: 366, type: !220)
!601 = !DILocalVariable(name: "orig_count", scope: !592, file: !2, line: 367, type: !196)
!602 = !DILocalVariable(name: "res", scope: !603, file: !2, line: 370, type: !595)
!603 = distinct !DILexicalBlock(scope: !592, file: !2, line: 369, column: 21)
!604 = !DILocation(line: 0, scope: !592, inlinedAt: !605)
!605 = distinct !DILocation(line: 280, column: 9, scope: !565)
!606 = !DILocation(line: 369, column: 15, scope: !592, inlinedAt: !605)
!607 = !DILocation(line: 369, column: 2, scope: !592, inlinedAt: !605)
!608 = !DILocation(line: 280, column: 22, scope: !565)
!609 = !DILocation(line: 370, column: 28, scope: !603, inlinedAt: !605)
!610 = !DILocation(line: 370, column: 35, scope: !603, inlinedAt: !605)
!611 = !DILocation(line: 370, column: 17, scope: !603, inlinedAt: !605)
!612 = !DILocation(line: 0, scope: !603, inlinedAt: !605)
!613 = !DILocation(line: 371, column: 11, scope: !614, inlinedAt: !605)
!614 = distinct !DILexicalBlock(scope: !603, file: !2, line: 371, column: 7)
!615 = !DILocation(line: 371, column: 7, scope: !603, inlinedAt: !605)
!616 = !DILocation(line: 373, column: 11, scope: !617, inlinedAt: !605)
!617 = distinct !DILexicalBlock(scope: !603, file: !2, line: 373, column: 7)
!618 = !DILocation(line: 373, column: 7, scope: !603, inlinedAt: !605)
!619 = !DILocation(line: 374, column: 8, scope: !620, inlinedAt: !605)
!620 = distinct !DILexicalBlock(scope: !621, file: !2, line: 374, column: 8)
!621 = distinct !DILexicalBlock(scope: !617, file: !2, line: 373, column: 16)
!622 = !DILocation(line: 374, column: 24, scope: !620, inlinedAt: !605)
!623 = distinct !{!623, !607, !624, !625}
!624 = !DILocation(line: 381, column: 2, scope: !592, inlinedAt: !605)
!625 = !{!"llvm.loop.unroll.disable"}
!626 = !DILocation(line: 376, column: 46, scope: !621, inlinedAt: !605)
!627 = !DILocation(line: 376, column: 4, scope: !621, inlinedAt: !605)
!628 = !DILocation(line: 377, column: 4, scope: !621, inlinedAt: !605)
!629 = !DILocation(line: 379, column: 5, scope: !603, inlinedAt: !605)
!630 = !DILocation(line: 380, column: 9, scope: !603, inlinedAt: !605)
!631 = distinct !{!631, !607, !624, !625}
!632 = !DILocation(line: 382, column: 20, scope: !592, inlinedAt: !605)
!633 = !DILocation(line: 382, column: 2, scope: !592, inlinedAt: !605)
!634 = !DILocation(line: 280, column: 9, scope: !565)
!635 = !DILocation(line: 281, column: 11, scope: !636)
!636 = distinct !DILexicalBlock(scope: !565, file: !2, line: 281, column: 7)
!637 = !DILocation(line: 281, column: 7, scope: !565)
!638 = !DILocation(line: 283, column: 10, scope: !565)
!639 = !DILocation(line: 284, column: 15, scope: !553)
!640 = !DILocation(line: 284, column: 2, scope: !565)
!641 = distinct !{!641, !574, !642, !625}
!642 = !DILocation(line: 284, column: 19, scope: !553)
!643 = !DILocation(line: 286, column: 8, scope: !553)
!644 = !DILocation(line: 286, column: 17, scope: !553)
!645 = !DILocation(line: 287, column: 8, scope: !553)
!646 = !DILocation(line: 287, column: 18, scope: !553)
!647 = !DILocation(line: 288, column: 2, scope: !553)
!648 = !DILocation(line: 290, column: 1, scope: !553)
!649 = !DILocation(line: 291, column: 2, scope: !553)
!650 = !DILocation(line: 292, column: 2, scope: !553)
!651 = !DILocation(line: 293, column: 1, scope: !553)
!652 = !DILocation(line: 295, column: 54, scope: !553)
!653 = !DILocation(line: 294, column: 2, scope: !553)
!654 = !DILocation(line: 297, column: 2, scope: !553)
!655 = !DILocation(line: 298, column: 1, scope: !553)
!656 = !DISubprogram(name: "mmap", linkageName: "mmap64", scope: !657, file: !657, line: 61, type: !658, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!657 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/sys/mman.h", directory: "", checksumkind: CSK_MD5, checksum: "64e45994f192915f7be4ea1b04420e3e")
!658 = !DISubroutineType(types: !659)
!659 = !{!12, !12, !196, !150, !150, !150, !489}
!660 = !DILocation(line: 0, scope: !592)
!661 = !DILocation(line: 369, column: 15, scope: !592)
!662 = !DILocation(line: 369, column: 2, scope: !592)
!663 = !DILocation(line: 370, column: 28, scope: !603)
!664 = !DILocation(line: 370, column: 35, scope: !603)
!665 = !DILocation(line: 370, column: 17, scope: !603)
!666 = !DILocation(line: 0, scope: !603)
!667 = !DILocation(line: 371, column: 11, scope: !614)
!668 = !DILocation(line: 371, column: 7, scope: !603)
!669 = !DILocation(line: 373, column: 11, scope: !617)
!670 = !DILocation(line: 373, column: 7, scope: !603)
!671 = !DILocation(line: 374, column: 8, scope: !620)
!672 = !DILocation(line: 374, column: 24, scope: !620)
!673 = distinct !{!673, !662, !674, !625}
!674 = !DILocation(line: 381, column: 2, scope: !592)
!675 = !DILocation(line: 376, column: 46, scope: !621)
!676 = !DILocation(line: 376, column: 4, scope: !621)
!677 = !DILocation(line: 377, column: 4, scope: !621)
!678 = !DILocation(line: 379, column: 5, scope: !603)
!679 = !DILocation(line: 380, column: 9, scope: !603)
!680 = !DILocation(line: 382, column: 20, scope: !592)
!681 = !DILocation(line: 382, column: 2, scope: !592)
!682 = !DILocation(line: 383, column: 1, scope: !592)
!683 = !DISubprogram(name: "read", scope: !443, file: !443, line: 371, type: !684, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!684 = !DISubroutineType(types: !685)
!685 = !{!595, !150, !12, !196}
!686 = distinct !DISubprogram(name: "full_write", scope: !2, file: !2, line: 387, type: !687, scopeLine: 388, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !691)
!687 = !DISubroutineType(types: !688)
!688 = !{!150, !242, !689, !196}
!689 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !690, size: 64)
!690 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!691 = !{!692, !693, !694, !695, !696}
!692 = !DILocalVariable(name: "strm", arg: 1, scope: !686, file: !2, line: 387, type: !242)
!693 = !DILocalVariable(name: "buf", arg: 2, scope: !686, file: !2, line: 387, type: !689)
!694 = !DILocalVariable(name: "count", arg: 3, scope: !686, file: !2, line: 387, type: !196)
!695 = !DILocalVariable(name: "p", scope: !686, file: !2, line: 389, type: !110)
!696 = !DILocalVariable(name: "res", scope: !697, file: !2, line: 392, type: !595)
!697 = distinct !DILexicalBlock(scope: !686, file: !2, line: 391, column: 21)
!698 = !DILocation(line: 0, scope: !686)
!699 = !DILocation(line: 391, column: 2, scope: !686)
!700 = !DILocation(line: 389, column: 14, scope: !686)
!701 = !DILocation(line: 391, column: 15, scope: !686)
!702 = !DILocation(line: 392, column: 29, scope: !697)
!703 = !DILocation(line: 392, column: 36, scope: !697)
!704 = !DILocation(line: 392, column: 17, scope: !697)
!705 = !DILocation(line: 0, scope: !697)
!706 = !DILocation(line: 393, column: 11, scope: !707)
!707 = distinct !DILexicalBlock(scope: !697, file: !2, line: 393, column: 7)
!708 = !DILocation(line: 393, column: 7, scope: !697)
!709 = !DILocation(line: 394, column: 44, scope: !710)
!710 = distinct !DILexicalBlock(scope: !707, file: !2, line: 393, column: 17)
!711 = !DILocation(line: 394, column: 4, scope: !710)
!712 = !DILocation(line: 395, column: 4, scope: !710)
!713 = !DILocation(line: 397, column: 5, scope: !697)
!714 = !DILocation(line: 398, column: 9, scope: !697)
!715 = !DILocation(line: 399, column: 2, scope: !686)
!716 = distinct !{!716, !699, !715, !625}
!717 = !DILocation(line: 401, column: 1, scope: !686)
!718 = !DISubprogram(name: "write", scope: !443, file: !443, line: 378, type: !719, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!719 = !DISubroutineType(types: !720)
!720 = !{!595, !150, !689, !196}
!721 = distinct !DISubprogram(name: "xclose", scope: !2, file: !2, line: 405, type: !554, scopeLine: 406, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !722)
!722 = !{!723, !724}
!723 = !DILocalVariable(name: "strm", arg: 1, scope: !721, file: !2, line: 405, type: !242)
!724 = !DILocalVariable(name: "ret", scope: !721, file: !2, line: 407, type: !150)
!725 = !DILocation(line: 0, scope: !721)
!726 = !DILocation(line: 409, column: 13, scope: !727)
!727 = distinct !DILexicalBlock(scope: !721, file: !2, line: 409, column: 6)
!728 = !{i8 0, i8 2}
!729 = !{}
!730 = !DILocation(line: 409, column: 6, scope: !721)
!731 = !DILocation(line: 410, column: 19, scope: !732)
!732 = distinct !DILexicalBlock(scope: !733, file: !2, line: 410, column: 7)
!733 = distinct !DILexicalBlock(scope: !727, file: !2, line: 409, column: 33)
!734 = !DILocation(line: 410, column: 7, scope: !732)
!735 = !DILocation(line: 410, column: 23, scope: !732)
!736 = !DILocation(line: 410, column: 7, scope: !733)
!737 = !DILocation(line: 411, column: 41, scope: !738)
!738 = distinct !DILexicalBlock(scope: !732, file: !2, line: 410, column: 29)
!739 = !DILocation(line: 411, column: 4, scope: !738)
!740 = !DILocation(line: 413, column: 3, scope: !738)
!741 = !DILocation(line: 414, column: 14, scope: !733)
!742 = !DILocation(line: 414, column: 3, scope: !733)
!743 = !DILocation(line: 415, column: 2, scope: !733)
!744 = !DILocation(line: 417, column: 12, scope: !745)
!745 = distinct !DILexicalBlock(scope: !721, file: !2, line: 417, column: 6)
!746 = !DILocation(line: 417, column: 23, scope: !745)
!747 = !DILocation(line: 0, scope: !745)
!748 = !DILocation(line: 417, column: 6, scope: !721)
!749 = !DILocation(line: 422, column: 32, scope: !750)
!750 = distinct !DILexicalBlock(scope: !745, file: !2, line: 417, column: 32)
!751 = !DILocation(line: 422, column: 3, scope: !750)
!752 = !DILocation(line: 424, column: 20, scope: !750)
!753 = !DILocation(line: 425, column: 2, scope: !750)
!754 = !DILocation(line: 426, column: 3, scope: !755)
!755 = distinct !DILexicalBlock(scope: !745, file: !2, line: 425, column: 9)
!756 = !DILocation(line: 428, column: 8, scope: !721)
!757 = !DILocation(line: 428, column: 17, scope: !721)
!758 = !DILocation(line: 429, column: 11, scope: !721)
!759 = !DILocation(line: 430, column: 8, scope: !721)
!760 = !DILocation(line: 430, column: 13, scope: !721)
!761 = !DILocation(line: 431, column: 2, scope: !721)
!762 = !DISubprogram(name: "close", scope: !443, file: !443, line: 358, type: !444, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!763 = !DISubprogram(name: "munmap", scope: !657, file: !657, line: 76, type: !764, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!764 = !DISubroutineType(types: !765)
!765 = !{!150, !12, !196}
!766 = distinct !DISubprogram(name: "parse_compression_level", scope: !2, file: !2, line: 439, type: !767, scopeLine: 440, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !769)
!767 = !DISubroutineType(types: !768)
!768 = !{!150, !4, !110}
!769 = !{!770, !771, !772, !773}
!770 = !DILocalVariable(name: "opt_char", arg: 1, scope: !766, file: !2, line: 439, type: !4)
!771 = !DILocalVariable(name: "arg", arg: 2, scope: !766, file: !2, line: 439, type: !110)
!772 = !DILocalVariable(name: "level", scope: !766, file: !2, line: 441, type: !150)
!773 = !DILabel(scope: !766, name: "invalid", file: !2, line: 465)
!774 = !DILocation(line: 0, scope: !766)
!775 = !DILocation(line: 443, column: 10, scope: !776)
!776 = distinct !DILexicalBlock(scope: !766, file: !2, line: 443, column: 6)
!777 = !DILocation(line: 443, column: 6, scope: !766)
!778 = !DILocation(line: 446, column: 6, scope: !779)
!779 = distinct !DILexicalBlock(scope: !766, file: !2, line: 446, column: 6)
!780 = !DILocation(line: 446, column: 21, scope: !779)
!781 = !DILocation(line: 448, column: 19, scope: !766)
!782 = !DILocation(line: 450, column: 6, scope: !783)
!783 = distinct !DILexicalBlock(scope: !766, file: !2, line: 450, column: 6)
!784 = !DILocation(line: 450, column: 13, scope: !783)
!785 = !DILocation(line: 450, column: 6, scope: !766)
!786 = !DILocation(line: 451, column: 20, scope: !787)
!787 = distinct !DILexicalBlock(scope: !788, file: !2, line: 451, column: 7)
!788 = distinct !DILexicalBlock(scope: !783, file: !2, line: 450, column: 22)
!789 = !DILocation(line: 453, column: 7, scope: !790)
!790 = distinct !DILexicalBlock(scope: !788, file: !2, line: 453, column: 7)
!791 = !DILocation(line: 453, column: 14, scope: !790)
!792 = !DILocation(line: 453, column: 7, scope: !788)
!793 = !DILocation(line: 457, column: 18, scope: !788)
!794 = !DILocation(line: 457, column: 34, scope: !788)
!795 = !DILocation(line: 457, column: 24, scope: !788)
!796 = !DILocation(line: 458, column: 2, scope: !788)
!797 = !DILocation(line: 460, column: 16, scope: !798)
!798 = distinct !DILexicalBlock(scope: !766, file: !2, line: 460, column: 6)
!799 = !DILocation(line: 465, column: 1, scope: !766)
!800 = !DILocation(line: 466, column: 2, scope: !766)
!801 = !DILocation(line: 468, column: 2, scope: !766)
!802 = !DILocation(line: 469, column: 1, scope: !766)
!803 = distinct !DISubprogram(name: "alloc_compressor", scope: !2, file: !2, line: 473, type: !804, scopeLine: 474, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !809)
!804 = !DISubroutineType(types: !805)
!805 = !{!806, !150}
!806 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !807, size: 64)
!807 = !DICompositeType(tag: DW_TAG_structure_type, name: "libdeflate_compressor", file: !808, line: 58, flags: DIFlagFwdDecl)
!808 = !DIFile(filename: "./libdeflate.h", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-re47mvcc/src", checksumkind: CSK_MD5, checksum: "917b4481da63d094bd99c1935dce8f91")
!809 = !{!810, !811}
!810 = !DILocalVariable(name: "level", arg: 1, scope: !803, file: !2, line: 473, type: !150)
!811 = !DILocalVariable(name: "c", scope: !803, file: !2, line: 475, type: !806)
!812 = !DILocation(line: 0, scope: !803)
!813 = !DILocation(line: 477, column: 6, scope: !803)
!814 = !DILocation(line: 478, column: 8, scope: !815)
!815 = distinct !DILexicalBlock(scope: !803, file: !2, line: 478, column: 6)
!816 = !DILocation(line: 478, column: 6, scope: !803)
!817 = !DILocation(line: 479, column: 3, scope: !818)
!818 = distinct !DILexicalBlock(scope: !815, file: !2, line: 478, column: 17)
!819 = !DILocation(line: 481, column: 2, scope: !818)
!820 = !DILocation(line: 482, column: 2, scope: !803)
!821 = !DISubprogram(name: "libdeflate_alloc_compressor", scope: !808, file: !808, line: 79, type: !804, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!822 = distinct !DISubprogram(name: "alloc_decompressor", scope: !2, file: !2, line: 487, type: !823, scopeLine: 488, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !827)
!823 = !DISubroutineType(types: !824)
!824 = !{!825}
!825 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !826, size: 64)
!826 = !DICompositeType(tag: DW_TAG_structure_type, name: "libdeflate_decompressor", file: !808, line: 170, flags: DIFlagFwdDecl)
!827 = !{!828}
!828 = !DILocalVariable(name: "d", scope: !822, file: !2, line: 489, type: !825)
!829 = !DILocation(line: 491, column: 6, scope: !822)
!830 = !DILocation(line: 0, scope: !822)
!831 = !DILocation(line: 492, column: 8, scope: !832)
!832 = distinct !DILexicalBlock(scope: !822, file: !2, line: 492, column: 6)
!833 = !DILocation(line: 492, column: 6, scope: !822)
!834 = !DILocation(line: 493, column: 3, scope: !832)
!835 = !DILocation(line: 495, column: 2, scope: !822)
!836 = !DISubprogram(name: "libdeflate_alloc_decompressor", scope: !808, file: !808, line: 185, type: !823, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!837 = !DISubprogram(name: "vfprintf", scope: !447, file: !447, line: 372, type: !838, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!838 = !DISubroutineType(types: !839)
!839 = !{!150, !450, !501, !145}
!840 = !DISubprogram(name: "strerror", scope: !841, file: !841, line: 419, type: !842, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!841 = !DIFile(filename: "/usr/include/string.h", directory: "", checksumkind: CSK_MD5, checksum: "165db1185644f68894fa9e0d17055d70")
!842 = !DISubroutineType(types: !843)
!843 = !{!220, !150}
!844 = !DISubprogram(name: "strrchr", scope: !841, file: !841, line: 273, type: !845, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!845 = !DISubroutineType(types: !846)
!846 = !{!220, !110, !150}
!847 = !DISubprogram(name: "strlen", scope: !841, file: !841, line: 407, type: !848, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!848 = !DISubroutineType(types: !849)
!849 = !{!198, !110}
!850 = !DISubprogram(name: "getc", scope: !447, file: !447, line: 576, type: !851, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!851 = !DISubroutineType(types: !852)
!852 = !{!150, !451}
!853 = !DISubprogram(name: "realloc", scope: !215, file: !215, line: 683, type: !854, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!854 = !DISubroutineType(types: !855)
!855 = !{!12, !12, !196}
