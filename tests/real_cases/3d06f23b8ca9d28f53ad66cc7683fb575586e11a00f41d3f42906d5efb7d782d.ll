; ModuleID = '/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-a95k3b19/src/programs/prog_util.c'
source_filename = "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-a95k3b19/src/programs/prog_util.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%struct.__va_list_tag = type { i32, i32, ptr, ptr }
%struct.file_stream = type { i32, ptr, i8, ptr, ptr, i64 }

@suppress_warnings = local_unnamed_addr global i8 0, align 1, !dbg !0
@.str = private unnamed_addr constant [14 x i8] c"Out of memory\00", align 1, !dbg !7
@prog_invocation_name = local_unnamed_addr global ptr null, align 8, !dbg !90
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
@.str.18 = private unnamed_addr constant [5 x i8] c"%s: \00", align 1, !dbg !94
@.str.19 = private unnamed_addr constant [6 x i8] c": %s\0A\00", align 1, !dbg !99
@stdin = external local_unnamed_addr global ptr, align 8
@.str.21 = private unnamed_addr constant [90 x i8] c"Out of memory!  %s is too large to be processed by this program as currently implemented.\00", align 1, !dbg !109

; Function Attrs: nofree nounwind uwtable
define void @msg(ptr nocapture noundef readonly %0, ...) local_unnamed_addr #0 !dbg !122 {
  %2 = alloca [1 x %struct.__va_list_tag], align 16, !DIAssignID !139
  call void @llvm.dbg.assign(metadata i1 undef, metadata !127, metadata !DIExpression(), metadata !139, metadata ptr %2, metadata !DIExpression()), !dbg !140
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !126, metadata !DIExpression()), !dbg !140
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %2) #19, !dbg !141
  call void @llvm.va_start(ptr nonnull %2), !dbg !142
  call void @llvm.dbg.value(metadata ptr %0, metadata !143, metadata !DIExpression()), !dbg !153
  call void @llvm.dbg.value(metadata i1 false, metadata !149, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !153
  call void @llvm.dbg.value(metadata ptr %2, metadata !150, metadata !DIExpression()), !dbg !153
  %3 = tail call ptr @__errno_location() #20, !dbg !155
  %4 = load i32, ptr %3, align 4, !dbg !155, !tbaa !156
  call void @llvm.dbg.value(metadata i32 %4, metadata !151, metadata !DIExpression()), !dbg !153
  %5 = load ptr, ptr @stderr, align 8, !dbg !160, !tbaa !161
  %6 = load ptr, ptr @prog_invocation_name, align 8, !dbg !163, !tbaa !161
  %7 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %5, ptr noundef nonnull @.str.18, ptr noundef %6) #21, !dbg !164
  %8 = load ptr, ptr @stderr, align 8, !dbg !165, !tbaa !161
  %9 = call i32 @vfprintf(ptr noundef %8, ptr noundef %0, ptr noundef nonnull %2) #21, !dbg !166
  %10 = load ptr, ptr @stderr, align 8, !dbg !167, !tbaa !161
  %11 = call i32 @fputc(i32 10, ptr %10), !dbg !169
  store i32 %4, ptr %3, align 4, !dbg !170, !tbaa !156
  call void @llvm.va_end(ptr %2), !dbg !171
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %2) #19, !dbg !172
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
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %2) #19, !dbg !179
  call void @llvm.va_start(ptr nonnull %2), !dbg !180
  call void @llvm.dbg.value(metadata ptr %0, metadata !143, metadata !DIExpression()), !dbg !181
  call void @llvm.dbg.value(metadata i1 true, metadata !149, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !181
  call void @llvm.dbg.value(metadata ptr %2, metadata !150, metadata !DIExpression()), !dbg !181
  %3 = tail call ptr @__errno_location() #20, !dbg !183
  %4 = load i32, ptr %3, align 4, !dbg !183, !tbaa !156
  call void @llvm.dbg.value(metadata i32 %4, metadata !151, metadata !DIExpression()), !dbg !181
  %5 = load ptr, ptr @stderr, align 8, !dbg !184, !tbaa !161
  %6 = load ptr, ptr @prog_invocation_name, align 8, !dbg !185, !tbaa !161
  %7 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %5, ptr noundef nonnull @.str.18, ptr noundef %6) #21, !dbg !186
  %8 = load ptr, ptr @stderr, align 8, !dbg !187, !tbaa !161
  %9 = call i32 @vfprintf(ptr noundef %8, ptr noundef %0, ptr noundef nonnull %2) #21, !dbg !188
  %10 = load ptr, ptr @stderr, align 8, !dbg !189, !tbaa !161
  %11 = call ptr @strerror(i32 noundef %4) #19, !dbg !190
  %12 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %10, ptr noundef nonnull @.str.19, ptr noundef %11) #21, !dbg !191
  store i32 %4, ptr %3, align 4, !dbg !192, !tbaa !156
  call void @llvm.va_end(ptr %2), !dbg !193
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %2) #19, !dbg !194
  ret void, !dbg !194
}

; Function Attrs: nofree nounwind uwtable
define void @warn(ptr nocapture noundef readonly %0, ...) local_unnamed_addr #0 !dbg !195 {
  %2 = alloca [1 x %struct.__va_list_tag], align 16, !DIAssignID !201
  call void @llvm.dbg.assign(metadata i1 undef, metadata !198, metadata !DIExpression(), metadata !201, metadata ptr %2, metadata !DIExpression()), !dbg !202
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !197, metadata !DIExpression()), !dbg !203
  %3 = load i8, ptr @suppress_warnings, align 1, !dbg !204, !tbaa !205, !range !207, !noundef !208
  %4 = icmp eq i8 %3, 0, !dbg !204
  br i1 %4, label %5, label %15, !dbg !209

5:                                                ; preds = %1
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %2) #19, !dbg !210
  call void @llvm.va_start(ptr nonnull %2), !dbg !211
  call void @llvm.dbg.value(metadata ptr %0, metadata !143, metadata !DIExpression()), !dbg !212
  call void @llvm.dbg.value(metadata i1 false, metadata !149, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !212
  call void @llvm.dbg.value(metadata ptr %2, metadata !150, metadata !DIExpression()), !dbg !212
  %6 = tail call ptr @__errno_location() #20, !dbg !214
  %7 = load i32, ptr %6, align 4, !dbg !214, !tbaa !156
  call void @llvm.dbg.value(metadata i32 %7, metadata !151, metadata !DIExpression()), !dbg !212
  %8 = load ptr, ptr @stderr, align 8, !dbg !215, !tbaa !161
  %9 = load ptr, ptr @prog_invocation_name, align 8, !dbg !216, !tbaa !161
  %10 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %8, ptr noundef nonnull @.str.18, ptr noundef %9) #21, !dbg !217
  %11 = load ptr, ptr @stderr, align 8, !dbg !218, !tbaa !161
  %12 = call i32 @vfprintf(ptr noundef %11, ptr noundef %0, ptr noundef nonnull %2) #21, !dbg !219
  %13 = load ptr, ptr @stderr, align 8, !dbg !220, !tbaa !161
  %14 = call i32 @fputc(i32 10, ptr %13), !dbg !221
  store i32 %7, ptr %6, align 4, !dbg !222, !tbaa !156
  call void @llvm.va_end(ptr %2), !dbg !223
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %2) #19, !dbg !224
  br label %15, !dbg !225

15:                                               ; preds = %5, %1
  ret void, !dbg !226
}

; Function Attrs: nofree nounwind uwtable
define noundef ptr @xmalloc(i64 noundef %0) local_unnamed_addr #0 !dbg !227 {
  tail call void @llvm.dbg.value(metadata i64 %0, metadata !234, metadata !DIExpression()), !dbg !236
  %2 = tail call noalias ptr @malloc(i64 noundef %0) #22, !dbg !237
  tail call void @llvm.dbg.value(metadata ptr %2, metadata !235, metadata !DIExpression()), !dbg !236
  %3 = icmp eq ptr %2, null, !dbg !238
  %4 = icmp eq i64 %0, 0
  %5 = and i1 %4, %3, !dbg !240
  br i1 %5, label %6, label %8, !dbg !240

6:                                                ; preds = %1
  %7 = tail call noalias dereferenceable_or_null(1) ptr @malloc(i64 noundef 1) #22, !dbg !241
  tail call void @llvm.dbg.value(metadata ptr %7, metadata !235, metadata !DIExpression()), !dbg !236
  br label %8, !dbg !242

8:                                                ; preds = %6, %1
  %9 = phi ptr [ %7, %6 ], [ %2, %1 ], !dbg !236
  tail call void @llvm.dbg.value(metadata ptr %9, metadata !235, metadata !DIExpression()), !dbg !236
  %10 = icmp eq ptr %9, null, !dbg !243
  br i1 %10, label %11, label %12, !dbg !245

11:                                               ; preds = %8
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str), !dbg !246
  br label %12, !dbg !246

12:                                               ; preds = %11, %8
  ret ptr %9, !dbg !247
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare !dbg !248 noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, inaccessiblemem: none) uwtable
define void @begin_program(ptr nocapture noundef readonly %0) local_unnamed_addr #5 !dbg !250 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !256, metadata !DIExpression()), !dbg !257
  %2 = load ptr, ptr %0, align 8, !dbg !258, !tbaa !161
  call void @llvm.dbg.value(metadata ptr %2, metadata !259, metadata !DIExpression()), !dbg !265
  %3 = tail call ptr @strrchr(ptr noundef nonnull dereferenceable(1) %2, i32 noundef 47) #23, !dbg !267
  call void @llvm.dbg.value(metadata ptr %3, metadata !264, metadata !DIExpression()), !dbg !265
  %4 = icmp eq ptr %3, null, !dbg !268
  %5 = getelementptr inbounds i8, ptr %3, i64 1, !dbg !270
  %6 = select i1 %4, ptr %2, ptr %5, !dbg !270
  store ptr %6, ptr @prog_invocation_name, align 8, !dbg !271, !tbaa !161
  ret void, !dbg !272
}

; Function Attrs: nounwind uwtable
define noundef i32 @xopen_for_read(ptr noundef readonly %0, i1 noundef zeroext %1, ptr nocapture noundef %2) local_unnamed_addr #3 !dbg !273 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !287, metadata !DIExpression()), !dbg !290
  tail call void @llvm.dbg.value(metadata i1 %1, metadata !288, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !290
  tail call void @llvm.dbg.value(metadata ptr %2, metadata !289, metadata !DIExpression()), !dbg !290
  %4 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 3, !dbg !291
  %5 = icmp eq ptr %0, null, !dbg !292
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %4, i8 0, i64 16, i1 false), !dbg !294
  %6 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 2, !dbg !290
  br i1 %5, label %7, label %9, !dbg !295

7:                                                ; preds = %3
  store i8 1, ptr %6, align 8, !dbg !296, !tbaa !298
  %8 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 1, !dbg !301
  store ptr @.str.1, ptr %8, align 8, !dbg !302, !tbaa !303
  store i32 0, ptr %2, align 8, !dbg !304, !tbaa !305
  br label %38, !dbg !306

9:                                                ; preds = %3
  store i8 0, ptr %6, align 8, !dbg !307, !tbaa !298
  call void @llvm.dbg.value(metadata ptr %0, metadata !308, metadata !DIExpression()), !dbg !315
  %10 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #23, !dbg !317
  call void @llvm.dbg.value(metadata i64 %10, metadata !313, metadata !DIExpression()), !dbg !315
  %11 = add i64 %10, 3, !dbg !318
  call void @llvm.dbg.value(metadata i64 %11, metadata !234, metadata !DIExpression()), !dbg !319
  %12 = tail call noalias ptr @malloc(i64 noundef %11) #22, !dbg !321
  call void @llvm.dbg.value(metadata ptr %12, metadata !235, metadata !DIExpression()), !dbg !319
  %13 = icmp eq ptr %12, null, !dbg !322
  %14 = icmp eq i64 %11, 0
  %15 = and i1 %14, %13, !dbg !323
  br i1 %15, label %16, label %18, !dbg !323

16:                                               ; preds = %9
  %17 = tail call noalias dereferenceable_or_null(1) ptr @malloc(i64 noundef 1) #22, !dbg !324
  call void @llvm.dbg.value(metadata ptr %17, metadata !235, metadata !DIExpression()), !dbg !319
  br label %18, !dbg !325

18:                                               ; preds = %16, %9
  %19 = phi ptr [ %17, %16 ], [ %12, %9 ], !dbg !319
  call void @llvm.dbg.value(metadata ptr %19, metadata !235, metadata !DIExpression()), !dbg !319
  %20 = icmp eq ptr %19, null, !dbg !326
  br i1 %20, label %21, label %22, !dbg !327

21:                                               ; preds = %18
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str), !dbg !328
  call void @llvm.dbg.value(metadata ptr %19, metadata !314, metadata !DIExpression()), !dbg !315
  br label %27, !dbg !329

22:                                               ; preds = %18
  call void @llvm.dbg.value(metadata ptr %19, metadata !314, metadata !DIExpression()), !dbg !315
  store i8 34, ptr %19, align 1, !dbg !330, !tbaa !331
  %23 = getelementptr inbounds i8, ptr %19, i64 1, !dbg !332
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %23, ptr nonnull align 1 %0, i64 %10, i1 false), !dbg !333
  %24 = getelementptr i8, ptr %19, i64 %10, !dbg !334
  %25 = getelementptr i8, ptr %24, i64 1, !dbg !334
  store i8 34, ptr %25, align 1, !dbg !335, !tbaa !331
  %26 = getelementptr i8, ptr %24, i64 2, !dbg !336
  store i8 0, ptr %26, align 1, !dbg !337, !tbaa !331
  br label %27, !dbg !338

27:                                               ; preds = %21, %22
  %28 = phi ptr [ %19, %22 ], [ null, %21 ], !dbg !315
  %29 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 1, !dbg !339
  store ptr %28, ptr %29, align 8, !dbg !340, !tbaa !303
  %30 = icmp eq ptr %28, null, !dbg !341
  br i1 %30, label %38, label %31, !dbg !343

31:                                               ; preds = %27
  %32 = select i1 %1, i32 2304, i32 133376, !dbg !344
  %33 = tail call i32 (ptr, i32, ...) @open64(ptr noundef nonnull %0, i32 noundef %32) #19, !dbg !345
  store i32 %33, ptr %2, align 8, !dbg !346, !tbaa !305
  %34 = icmp slt i32 %33, 0, !dbg !347
  br i1 %34, label %35, label %38, !dbg !349

35:                                               ; preds = %31
  %36 = load ptr, ptr %29, align 8, !dbg !350, !tbaa !303
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.2, ptr noundef %36), !dbg !352
  %37 = load ptr, ptr %29, align 8, !dbg !353, !tbaa !303
  tail call void @free(ptr noundef %37) #19, !dbg !354
  br label %38, !dbg !355

38:                                               ; preds = %31, %27, %35, %7
  %39 = phi i32 [ 0, %7 ], [ -1, %35 ], [ -1, %27 ], [ 0, %31 ], !dbg !290
  ret i32 %39, !dbg !356
}

; Function Attrs: nofree
declare !dbg !357 noundef i32 @open64(ptr nocapture noundef readonly, i32 noundef, ...) local_unnamed_addr #6

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare !dbg !361 void @free(ptr allocptr nocapture noundef) local_unnamed_addr #7

; Function Attrs: nounwind uwtable
define noundef i32 @xopen_for_write(ptr noundef readonly %0, i1 noundef zeroext %1, ptr nocapture noundef %2) local_unnamed_addr #3 !dbg !364 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !366, metadata !DIExpression()), !dbg !372
  tail call void @llvm.dbg.value(metadata i1 %1, metadata !367, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !372
  tail call void @llvm.dbg.value(metadata ptr %2, metadata !368, metadata !DIExpression()), !dbg !372
  tail call void @llvm.dbg.value(metadata i32 -1, metadata !369, metadata !DIExpression()), !dbg !372
  %4 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 3, !dbg !373
  %5 = icmp eq ptr %0, null, !dbg !374
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %4, i8 0, i64 16, i1 false), !dbg !376
  %6 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 2, !dbg !372
  br i1 %5, label %7, label %9, !dbg !377

7:                                                ; preds = %3
  store i8 1, ptr %6, align 8, !dbg !378, !tbaa !298
  %8 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 1, !dbg !380
  store ptr @.str.3, ptr %8, align 8, !dbg !381, !tbaa !303
  store i32 1, ptr %2, align 8, !dbg !382, !tbaa !305
  br label %66, !dbg !383

9:                                                ; preds = %3
  store i8 0, ptr %6, align 8, !dbg !384, !tbaa !298
  call void @llvm.dbg.value(metadata ptr %0, metadata !308, metadata !DIExpression()), !dbg !385
  %10 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #23, !dbg !387
  call void @llvm.dbg.value(metadata i64 %10, metadata !313, metadata !DIExpression()), !dbg !385
  %11 = add i64 %10, 3, !dbg !388
  call void @llvm.dbg.value(metadata i64 %11, metadata !234, metadata !DIExpression()), !dbg !389
  %12 = tail call noalias ptr @malloc(i64 noundef %11) #22, !dbg !391
  call void @llvm.dbg.value(metadata ptr %12, metadata !235, metadata !DIExpression()), !dbg !389
  %13 = icmp eq ptr %12, null, !dbg !392
  %14 = icmp eq i64 %11, 0
  %15 = and i1 %14, %13, !dbg !393
  br i1 %15, label %16, label %18, !dbg !393

16:                                               ; preds = %9
  %17 = tail call noalias dereferenceable_or_null(1) ptr @malloc(i64 noundef 1) #22, !dbg !394
  call void @llvm.dbg.value(metadata ptr %17, metadata !235, metadata !DIExpression()), !dbg !389
  br label %18, !dbg !395

18:                                               ; preds = %16, %9
  %19 = phi ptr [ %17, %16 ], [ %12, %9 ], !dbg !389
  call void @llvm.dbg.value(metadata ptr %19, metadata !235, metadata !DIExpression()), !dbg !389
  %20 = icmp eq ptr %19, null, !dbg !396
  br i1 %20, label %21, label %22, !dbg !397

21:                                               ; preds = %18
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str), !dbg !398
  call void @llvm.dbg.value(metadata ptr %19, metadata !314, metadata !DIExpression()), !dbg !385
  br label %27, !dbg !399

22:                                               ; preds = %18
  call void @llvm.dbg.value(metadata ptr %19, metadata !314, metadata !DIExpression()), !dbg !385
  store i8 34, ptr %19, align 1, !dbg !400, !tbaa !331
  %23 = getelementptr inbounds i8, ptr %19, i64 1, !dbg !401
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %23, ptr nonnull align 1 %0, i64 %10, i1 false), !dbg !402
  %24 = getelementptr i8, ptr %19, i64 %10, !dbg !403
  %25 = getelementptr i8, ptr %24, i64 1, !dbg !403
  store i8 34, ptr %25, align 1, !dbg !404, !tbaa !331
  %26 = getelementptr i8, ptr %24, i64 2, !dbg !405
  store i8 0, ptr %26, align 1, !dbg !406, !tbaa !331
  br label %27, !dbg !407

27:                                               ; preds = %21, %22
  %28 = phi ptr [ %19, %22 ], [ null, %21 ], !dbg !385
  %29 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 1, !dbg !408
  store ptr %28, ptr %29, align 8, !dbg !409, !tbaa !303
  %30 = icmp eq ptr %28, null, !dbg !410
  br i1 %30, label %63, label %31, !dbg !412

31:                                               ; preds = %27, %58
  call void @llvm.dbg.label(metadata !370), !dbg !413
  %32 = tail call i32 (ptr, i32, ...) @open64(ptr noundef nonnull %0, i32 noundef 131265, i32 noundef 420) #19, !dbg !414
  store i32 %32, ptr %2, align 8, !dbg !415, !tbaa !305
  %33 = icmp slt i32 %32, 0, !dbg !416
  br i1 %33, label %34, label %66, !dbg !418

34:                                               ; preds = %31
  %35 = tail call ptr @__errno_location() #20, !dbg !419
  %36 = load i32, ptr %35, align 4, !dbg !419, !tbaa !156
  %37 = icmp eq i32 %36, 17, !dbg !422
  br i1 %37, label %40, label %38, !dbg !423

38:                                               ; preds = %34
  %39 = load ptr, ptr %29, align 8, !dbg !424, !tbaa !303
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.4, ptr noundef %39), !dbg !426
  br label %63, !dbg !427

40:                                               ; preds = %34
  br i1 %1, label %58, label %41, !dbg !428

41:                                               ; preds = %40
  %42 = tail call i32 @isatty(i32 noundef 2) #19, !dbg !429
  %43 = icmp eq i32 %42, 0, !dbg !429
  br i1 %43, label %47, label %44, !dbg !433

44:                                               ; preds = %41
  %45 = tail call i32 @isatty(i32 noundef 0) #19, !dbg !434
  %46 = icmp eq i32 %45, 0, !dbg !434
  br i1 %46, label %47, label %49, !dbg !435

47:                                               ; preds = %44, %41
  %48 = load ptr, ptr %29, align 8, !dbg !436, !tbaa !303
  tail call void (ptr, ...) @warn(ptr noundef nonnull @.str.5, ptr noundef %48), !dbg !438
  tail call void @llvm.dbg.value(metadata i32 -2, metadata !369, metadata !DIExpression()), !dbg !372
  br label %63, !dbg !439

49:                                               ; preds = %44
  %50 = load ptr, ptr @stderr, align 8, !dbg !440, !tbaa !161
  %51 = load ptr, ptr @prog_invocation_name, align 8, !dbg !441, !tbaa !161
  %52 = load ptr, ptr %29, align 8, !dbg !442, !tbaa !303
  %53 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %50, ptr noundef nonnull @.str.6, ptr noundef %51, ptr noundef %52) #21, !dbg !443
  %54 = load ptr, ptr @stdin, align 8, !dbg !444, !tbaa !161
  %55 = tail call i32 @getc(ptr noundef %54), !dbg !451
  %56 = icmp eq i32 %55, 121, !dbg !452
  br i1 %56, label %58, label %57, !dbg !453

57:                                               ; preds = %49
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str.7), !dbg !454
  br label %63, !dbg !456

58:                                               ; preds = %49, %40
  %59 = tail call i32 @unlink(ptr noundef nonnull %0) #19, !dbg !457
  %60 = icmp eq i32 %59, 0, !dbg !459
  br i1 %60, label %31, label %61, !dbg !460

61:                                               ; preds = %58
  %62 = load ptr, ptr %29, align 8, !dbg !461, !tbaa !303
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.8, ptr noundef %62), !dbg !463
  br label %63, !dbg !464

63:                                               ; preds = %27, %61, %57, %47, %38
  %64 = phi i32 [ -1, %27 ], [ -1, %38 ], [ -1, %61 ], [ -1, %57 ], [ -2, %47 ], !dbg !372
  tail call void @llvm.dbg.value(metadata i32 %64, metadata !369, metadata !DIExpression()), !dbg !372
  call void @llvm.dbg.label(metadata !371), !dbg !465
  %65 = load ptr, ptr %29, align 8, !dbg !466, !tbaa !303
  tail call void @free(ptr noundef %65) #19, !dbg !467
  br label %66, !dbg !468

66:                                               ; preds = %31, %63, %7
  %67 = phi i32 [ 0, %7 ], [ %64, %63 ], [ 0, %31 ], !dbg !372
  ret i32 %67, !dbg !469
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.label(metadata) #8

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare !dbg !470 ptr @__errno_location() local_unnamed_addr #9

; Function Attrs: nounwind
declare !dbg !475 i32 @isatty(i32 noundef) local_unnamed_addr #10

; Function Attrs: nofree nounwind
declare !dbg !479 noundef i32 @fprintf(ptr nocapture noundef, ptr nocapture noundef readonly, ...) local_unnamed_addr #11

; Function Attrs: nofree nounwind
declare !dbg !535 noundef i32 @unlink(ptr nocapture noundef readonly) local_unnamed_addr #11

; Function Attrs: nounwind uwtable
define i32 @map_file_contents(ptr noundef %0, i64 noundef %1) local_unnamed_addr #3 !dbg !538 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !547, metadata !DIExpression()), !dbg !549
  tail call void @llvm.dbg.value(metadata i64 %1, metadata !548, metadata !DIExpression()), !dbg !549
  %3 = icmp eq i64 %1, 0, !dbg !550
  br i1 %3, label %4, label %6, !dbg !552

4:                                                ; preds = %2
  %5 = tail call fastcc i32 @read_full_contents(ptr noundef %0), !dbg !553
  br label %25, !dbg !554

6:                                                ; preds = %2
  %7 = load i32, ptr %0, align 8, !dbg !555, !tbaa !305
  %8 = tail call ptr @mmap64(ptr noundef null, i64 noundef %1, i32 noundef 1, i32 noundef 1, i32 noundef %7, i64 noundef 0) #19, !dbg !556
  %9 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 4, !dbg !557
  store ptr %8, ptr %9, align 8, !dbg !558, !tbaa !559
  %10 = icmp eq ptr %8, inttoptr (i64 -1 to ptr), !dbg !560
  br i1 %10, label %11, label %22, !dbg !562

11:                                               ; preds = %6
  store ptr null, ptr %9, align 8, !dbg !563, !tbaa !559
  %12 = tail call ptr @__errno_location() #20, !dbg !565
  %13 = load i32, ptr %12, align 4, !dbg !565, !tbaa !156
  switch i32 %13, label %19 [
    i32 19, label %14
    i32 12, label %16
  ], !dbg !567

14:                                               ; preds = %11
  %15 = tail call fastcc i32 @read_full_contents(ptr noundef nonnull %0), !dbg !568
  br label %25, !dbg !569

16:                                               ; preds = %11
  %17 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1, !dbg !570
  %18 = load ptr, ptr %17, align 8, !dbg !570, !tbaa !303
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str.9, ptr noundef %18), !dbg !573
  br label %25, !dbg !574

19:                                               ; preds = %11
  %20 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1, !dbg !575
  %21 = load ptr, ptr %20, align 8, !dbg !575, !tbaa !303
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.10, ptr noundef %21), !dbg !577
  br label %25

22:                                               ; preds = %6
  %23 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 3, !dbg !578
  store ptr %0, ptr %23, align 8, !dbg !579, !tbaa !580
  %24 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 5, !dbg !581
  store i64 %1, ptr %24, align 8, !dbg !582, !tbaa !583
  br label %25, !dbg !584

25:                                               ; preds = %16, %19, %22, %14, %4
  %26 = phi i32 [ %5, %4 ], [ %15, %14 ], [ 0, %22 ], [ -1, %19 ], [ -1, %16 ], !dbg !549
  ret i32 %26, !dbg !585
}

; Function Attrs: nounwind uwtable
define internal fastcc i32 @read_full_contents(ptr nocapture noundef %0) unnamed_addr #3 !dbg !586 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !590, metadata !DIExpression()), !dbg !601
  tail call void @llvm.dbg.value(metadata i64 0, metadata !591, metadata !DIExpression()), !dbg !601
  tail call void @llvm.dbg.value(metadata i64 4096, metadata !592, metadata !DIExpression()), !dbg !601
  call void @llvm.dbg.value(metadata i64 4096, metadata !234, metadata !DIExpression()), !dbg !602
  %2 = tail call noalias dereferenceable_or_null(4096) ptr @malloc(i64 noundef 4096) #22, !dbg !604
  call void @llvm.dbg.value(metadata ptr %2, metadata !235, metadata !DIExpression()), !dbg !602
  call void @llvm.dbg.value(metadata ptr %2, metadata !235, metadata !DIExpression()), !dbg !602
  %3 = icmp eq ptr %2, null, !dbg !605
  br i1 %3, label %6, label %4, !dbg !606

4:                                                ; preds = %1
  %5 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1
  br label %7, !dbg !607

6:                                                ; preds = %1
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str), !dbg !608
  tail call void @llvm.dbg.value(metadata ptr %2, metadata !593, metadata !DIExpression()), !dbg !601
  br label %75, !dbg !609

7:                                                ; preds = %4, %62
  %8 = phi i64 [ %64, %62 ], [ 0, %4 ], !dbg !601
  %9 = phi i64 [ %26, %62 ], [ 4096, %4 ], !dbg !610
  %10 = phi ptr [ %27, %62 ], [ %2, %4 ], !dbg !611
  tail call void @llvm.dbg.value(metadata ptr %10, metadata !593, metadata !DIExpression()), !dbg !601
  tail call void @llvm.dbg.value(metadata i64 %9, metadata !592, metadata !DIExpression()), !dbg !601
  tail call void @llvm.dbg.value(metadata i64 %8, metadata !591, metadata !DIExpression()), !dbg !601
  %11 = icmp eq i64 %8, %9, !dbg !612
  br i1 %11, label %12, label %25, !dbg !613

12:                                               ; preds = %7
  %13 = icmp eq i64 %9, -1, !dbg !614
  br i1 %13, label %20, label %14, !dbg !616

14:                                               ; preds = %12
  %15 = tail call i64 @llvm.uadd.sat.i64(i64 %9, i64 %9), !dbg !617
  tail call void @llvm.dbg.value(metadata i64 %15, metadata !592, metadata !DIExpression()), !dbg !601
  %16 = tail call ptr @realloc(ptr noundef %10, i64 noundef %15) #24, !dbg !618
  tail call void @llvm.dbg.value(metadata ptr %16, metadata !595, metadata !DIExpression()), !dbg !619
  %17 = icmp eq ptr %16, null, !dbg !620
  %18 = select i1 %17, ptr %10, ptr %16, !dbg !622
  %19 = select i1 %17, i32 4, i32 0, !dbg !622
  br label %20, !dbg !622

20:                                               ; preds = %14, %12
  %21 = phi i64 [ -1, %12 ], [ %15, %14 ], !dbg !601
  %22 = phi ptr [ %10, %12 ], [ %18, %14 ], !dbg !601
  %23 = phi i32 [ 4, %12 ], [ %19, %14 ]
  tail call void @llvm.dbg.value(metadata ptr %22, metadata !593, metadata !DIExpression()), !dbg !601
  tail call void @llvm.dbg.value(metadata i64 %21, metadata !592, metadata !DIExpression()), !dbg !601
  %24 = icmp eq i32 %23, 0
  br i1 %24, label %25, label %72

25:                                               ; preds = %20, %7
  %26 = phi i64 [ %21, %20 ], [ %9, %7 ], !dbg !610
  %27 = phi ptr [ %22, %20 ], [ %10, %7 ], !dbg !611
  tail call void @llvm.dbg.value(metadata ptr %27, metadata !593, metadata !DIExpression()), !dbg !601
  tail call void @llvm.dbg.value(metadata i64 %26, metadata !592, metadata !DIExpression()), !dbg !601
  %28 = sub i64 %26, %8, !dbg !623
  call void @llvm.dbg.value(metadata ptr %0, metadata !624, metadata !DIExpression()), !dbg !637
  call void @llvm.dbg.value(metadata !DIArgList(ptr %27, i64 %8), metadata !631, metadata !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 1, DW_OP_mul, DW_OP_plus, DW_OP_stack_value)), !dbg !637
  call void @llvm.dbg.value(metadata i64 %28, metadata !632, metadata !DIExpression()), !dbg !637
  call void @llvm.dbg.value(metadata !DIArgList(ptr %27, i64 %8), metadata !633, metadata !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 1, DW_OP_mul, DW_OP_plus, DW_OP_stack_value)), !dbg !637
  call void @llvm.dbg.value(metadata i64 %28, metadata !634, metadata !DIExpression()), !dbg !637
  %29 = icmp eq i64 %28, 0, !dbg !639
  br i1 %29, label %55, label %30, !dbg !640

30:                                               ; preds = %25
  %31 = getelementptr inbounds i8, ptr %27, i64 %8, !dbg !641
  call void @llvm.dbg.value(metadata ptr %31, metadata !631, metadata !DIExpression()), !dbg !637
  call void @llvm.dbg.value(metadata ptr %31, metadata !633, metadata !DIExpression()), !dbg !637
  br label %32, !dbg !640

32:                                               ; preds = %53, %30
  %33 = phi i64 [ %28, %30 ], [ %51, %53 ]
  %34 = phi ptr [ %31, %30 ], [ %50, %53 ]
  call void @llvm.dbg.value(metadata i64 %33, metadata !632, metadata !DIExpression()), !dbg !637
  call void @llvm.dbg.value(metadata ptr %34, metadata !633, metadata !DIExpression()), !dbg !637
  %35 = load i32, ptr %0, align 8, !dbg !642, !tbaa !305
  %36 = tail call i64 @llvm.umin.i64(i64 %33, i64 2147483647), !dbg !643
  %37 = tail call i64 @read(i32 noundef %35, ptr noundef %34, i64 noundef %36) #19, !dbg !644
  call void @llvm.dbg.value(metadata i64 %37, metadata !635, metadata !DIExpression()), !dbg !645
  %38 = icmp eq i64 %37, 0, !dbg !646
  br i1 %38, label %49, label %39, !dbg !648

39:                                               ; preds = %32
  %40 = icmp slt i64 %37, 0, !dbg !649
  br i1 %40, label %41, label %46, !dbg !651

41:                                               ; preds = %39
  %42 = tail call ptr @__errno_location() #20, !dbg !652
  %43 = load i32, ptr %42, align 4, !dbg !652, !tbaa !156
  switch i32 %43, label %44 [
    i32 11, label %49
    i32 4, label %49
  ], !dbg !655, !llvm.loop !656

44:                                               ; preds = %41
  %45 = load ptr, ptr %5, align 8, !dbg !659, !tbaa !303
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.11, ptr noundef %45), !dbg !660
  br label %49, !dbg !661

46:                                               ; preds = %39
  %47 = getelementptr inbounds i8, ptr %34, i64 %37, !dbg !662
  call void @llvm.dbg.value(metadata ptr %47, metadata !633, metadata !DIExpression()), !dbg !637
  %48 = sub i64 %33, %37, !dbg !663
  call void @llvm.dbg.value(metadata i64 %48, metadata !632, metadata !DIExpression()), !dbg !637
  br label %49, !dbg !657

49:                                               ; preds = %46, %44, %41, %41, %32
  %50 = phi ptr [ %34, %44 ], [ %47, %46 ], [ %34, %32 ], [ %34, %41 ], [ %34, %41 ], !dbg !637
  %51 = phi i64 [ %33, %44 ], [ %48, %46 ], [ %33, %32 ], [ %33, %41 ], [ %33, %41 ]
  %52 = phi i32 [ 1, %44 ], [ 0, %46 ], [ 3, %32 ], [ 2, %41 ], [ 2, %41 ]
  call void @llvm.dbg.value(metadata i64 %51, metadata !632, metadata !DIExpression()), !dbg !637
  call void @llvm.dbg.value(metadata ptr %50, metadata !633, metadata !DIExpression()), !dbg !637
  switch i32 %52, label %58 [
    i32 0, label %53
    i32 3, label %55
    i32 2, label %53
  ]

53:                                               ; preds = %49, %49
  call void @llvm.dbg.value(metadata i64 %51, metadata !632, metadata !DIExpression()), !dbg !637
  call void @llvm.dbg.value(metadata ptr %50, metadata !633, metadata !DIExpression()), !dbg !637
  %54 = icmp eq i64 %51, 0, !dbg !639
  br i1 %54, label %55, label %32, !dbg !640, !llvm.loop !664

55:                                               ; preds = %53, %49, %25
  %56 = phi i64 [ 0, %25 ], [ 0, %53 ], [ %51, %49 ]
  call void @llvm.dbg.value(metadata i64 %56, metadata !632, metadata !DIExpression()), !dbg !637
  %57 = sub i64 %28, %56, !dbg !665
  br label %58, !dbg !666

58:                                               ; preds = %49, %55
  %59 = phi i64 [ %57, %55 ], [ -1, %49 ]
  %60 = trunc i64 %59 to i32, !dbg !667
  tail call void @llvm.dbg.value(metadata i32 %60, metadata !594, metadata !DIExpression()), !dbg !601
  %61 = icmp slt i32 %60, 0, !dbg !668
  br i1 %61, label %69, label %62, !dbg !670

62:                                               ; preds = %58
  %63 = and i64 %59, 4294967295
  %64 = add i64 %63, %8, !dbg !671
  tail call void @llvm.dbg.value(metadata i64 %64, metadata !591, metadata !DIExpression()), !dbg !601
  %65 = icmp eq i32 %60, 0, !dbg !672
  br i1 %65, label %66, label %7, !dbg !673, !llvm.loop !674

66:                                               ; preds = %62
  %67 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 4, !dbg !676
  store ptr %27, ptr %67, align 8, !dbg !677, !tbaa !559
  %68 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 5, !dbg !678
  store i64 %64, ptr %68, align 8, !dbg !679, !tbaa !583
  br label %75, !dbg !680

69:                                               ; preds = %58, %72
  %70 = phi ptr [ %22, %72 ], [ %27, %58 ], !dbg !611
  %71 = phi i32 [ -1, %72 ], [ %60, %58 ], !dbg !601
  tail call void @llvm.dbg.value(metadata i32 %71, metadata !594, metadata !DIExpression()), !dbg !601
  tail call void @llvm.dbg.value(metadata ptr %70, metadata !593, metadata !DIExpression()), !dbg !601
  call void @llvm.dbg.label(metadata !599), !dbg !681
  tail call void @free(ptr noundef %70) #19, !dbg !682
  br label %75, !dbg !683

72:                                               ; preds = %20
  call void @llvm.dbg.label(metadata !600), !dbg !684
  %73 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1, !dbg !685
  %74 = load ptr, ptr %73, align 8, !dbg !685, !tbaa !303
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str.21, ptr noundef %74), !dbg !686
  tail call void @llvm.dbg.value(metadata i32 -1, metadata !594, metadata !DIExpression()), !dbg !601
  br label %69, !dbg !687

75:                                               ; preds = %6, %69, %66
  %76 = phi i32 [ %71, %69 ], [ 0, %66 ], [ -1, %6 ]
  ret i32 %76, !dbg !688
}

; Function Attrs: nounwind
declare !dbg !689 ptr @mmap64(ptr noundef, i64 noundef, i32 noundef, i32 noundef, i32 noundef, i64 noundef) local_unnamed_addr #10

; Function Attrs: nounwind uwtable
define i64 @xread(ptr nocapture noundef readonly %0, ptr nocapture noundef %1, i64 noundef %2) local_unnamed_addr #3 !dbg !625 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !624, metadata !DIExpression()), !dbg !693
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !631, metadata !DIExpression()), !dbg !693
  tail call void @llvm.dbg.value(metadata i64 %2, metadata !632, metadata !DIExpression()), !dbg !693
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !633, metadata !DIExpression()), !dbg !693
  tail call void @llvm.dbg.value(metadata i64 %2, metadata !634, metadata !DIExpression()), !dbg !693
  %4 = icmp eq i64 %2, 0, !dbg !694
  br i1 %4, label %30, label %5, !dbg !695

5:                                                ; preds = %3
  %6 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1
  br label %7, !dbg !695

7:                                                ; preds = %5, %28
  %8 = phi i64 [ %2, %5 ], [ %26, %28 ]
  %9 = phi ptr [ %1, %5 ], [ %25, %28 ]
  tail call void @llvm.dbg.value(metadata i64 %8, metadata !632, metadata !DIExpression()), !dbg !693
  tail call void @llvm.dbg.value(metadata ptr %9, metadata !633, metadata !DIExpression()), !dbg !693
  %10 = load i32, ptr %0, align 8, !dbg !696, !tbaa !305
  %11 = tail call i64 @llvm.umin.i64(i64 %8, i64 2147483647), !dbg !697
  %12 = tail call i64 @read(i32 noundef %10, ptr noundef %9, i64 noundef %11) #19, !dbg !698
  tail call void @llvm.dbg.value(metadata i64 %12, metadata !635, metadata !DIExpression()), !dbg !699
  %13 = icmp eq i64 %12, 0, !dbg !700
  br i1 %13, label %24, label %14, !dbg !701

14:                                               ; preds = %7
  %15 = icmp slt i64 %12, 0, !dbg !702
  br i1 %15, label %16, label %21, !dbg !703

16:                                               ; preds = %14
  %17 = tail call ptr @__errno_location() #20, !dbg !704
  %18 = load i32, ptr %17, align 4, !dbg !704, !tbaa !156
  switch i32 %18, label %19 [
    i32 11, label %24
    i32 4, label %24
  ], !dbg !705, !llvm.loop !706

19:                                               ; preds = %16
  %20 = load ptr, ptr %6, align 8, !dbg !708, !tbaa !303
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.11, ptr noundef %20), !dbg !709
  br label %24, !dbg !710

21:                                               ; preds = %14
  %22 = getelementptr inbounds i8, ptr %9, i64 %12, !dbg !711
  tail call void @llvm.dbg.value(metadata ptr %22, metadata !633, metadata !DIExpression()), !dbg !693
  %23 = sub i64 %8, %12, !dbg !712
  tail call void @llvm.dbg.value(metadata i64 %23, metadata !632, metadata !DIExpression()), !dbg !693
  br label %24, !dbg !707

24:                                               ; preds = %16, %16, %7, %21, %19
  %25 = phi ptr [ %9, %19 ], [ %22, %21 ], [ %9, %7 ], [ %9, %16 ], [ %9, %16 ], !dbg !693
  %26 = phi i64 [ %8, %19 ], [ %23, %21 ], [ %8, %7 ], [ %8, %16 ], [ %8, %16 ]
  %27 = phi i32 [ 1, %19 ], [ 0, %21 ], [ 3, %7 ], [ 2, %16 ], [ 2, %16 ]
  tail call void @llvm.dbg.value(metadata i64 %26, metadata !632, metadata !DIExpression()), !dbg !693
  tail call void @llvm.dbg.value(metadata ptr %25, metadata !633, metadata !DIExpression()), !dbg !693
  switch i32 %27, label %33 [
    i32 0, label %28
    i32 3, label %30
    i32 2, label %28
  ]

28:                                               ; preds = %24, %24
  tail call void @llvm.dbg.value(metadata i64 %26, metadata !632, metadata !DIExpression()), !dbg !693
  tail call void @llvm.dbg.value(metadata ptr %25, metadata !633, metadata !DIExpression()), !dbg !693
  %29 = icmp eq i64 %26, 0, !dbg !694
  br i1 %29, label %30, label %7, !dbg !695, !llvm.loop !706

30:                                               ; preds = %28, %24, %3
  %31 = phi i64 [ 0, %3 ], [ 0, %28 ], [ %26, %24 ]
  tail call void @llvm.dbg.value(metadata i64 %31, metadata !632, metadata !DIExpression()), !dbg !693
  %32 = sub i64 %2, %31, !dbg !713
  br label %33, !dbg !714

33:                                               ; preds = %24, %30
  %34 = phi i64 [ %32, %30 ], [ -1, %24 ]
  ret i64 %34, !dbg !715
}

; Function Attrs: nofree
declare !dbg !716 noundef i64 @read(i32 noundef, ptr nocapture noundef, i64 noundef) local_unnamed_addr #6

; Function Attrs: nounwind uwtable
define noundef i32 @full_write(ptr nocapture noundef readonly %0, ptr nocapture noundef readonly %1, i64 noundef %2) local_unnamed_addr #3 !dbg !719 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !725, metadata !DIExpression()), !dbg !731
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !726, metadata !DIExpression()), !dbg !731
  tail call void @llvm.dbg.value(metadata i64 %2, metadata !727, metadata !DIExpression()), !dbg !731
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !728, metadata !DIExpression()), !dbg !731
  %4 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1
  br label %5, !dbg !732

5:                                                ; preds = %19, %3
  %6 = phi i64 [ %2, %3 ], [ %20, %19 ]
  %7 = phi ptr [ %1, %3 ], [ %21, %19 ], !dbg !733
  tail call void @llvm.dbg.value(metadata ptr %7, metadata !728, metadata !DIExpression()), !dbg !731
  tail call void @llvm.dbg.value(metadata i64 %6, metadata !727, metadata !DIExpression()), !dbg !731
  %8 = icmp eq i64 %6, 0, !dbg !734
  br i1 %8, label %22, label %9, !dbg !732

9:                                                ; preds = %5
  %10 = load i32, ptr %0, align 8, !dbg !735, !tbaa !305
  %11 = tail call i64 @llvm.umin.i64(i64 %6, i64 2147483647), !dbg !736
  %12 = tail call i64 @write(i32 noundef %10, ptr noundef %7, i64 noundef %11) #19, !dbg !737
  tail call void @llvm.dbg.value(metadata i64 %12, metadata !729, metadata !DIExpression()), !dbg !738
  %13 = icmp sgt i64 %12, 0, !dbg !739
  br i1 %13, label %16, label %14, !dbg !741

14:                                               ; preds = %9
  %15 = load ptr, ptr %4, align 8, !dbg !742, !tbaa !303
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.12, ptr noundef %15), !dbg !744
  br label %19, !dbg !745

16:                                               ; preds = %9
  %17 = getelementptr inbounds i8, ptr %7, i64 %12, !dbg !746
  tail call void @llvm.dbg.value(metadata ptr %17, metadata !728, metadata !DIExpression()), !dbg !731
  %18 = sub i64 %6, %12, !dbg !747
  tail call void @llvm.dbg.value(metadata i64 %18, metadata !727, metadata !DIExpression()), !dbg !731
  br label %19, !dbg !748

19:                                               ; preds = %16, %14
  %20 = phi i64 [ %6, %14 ], [ %18, %16 ]
  %21 = phi ptr [ %7, %14 ], [ %17, %16 ], !dbg !731
  tail call void @llvm.dbg.value(metadata ptr %21, metadata !728, metadata !DIExpression()), !dbg !731
  tail call void @llvm.dbg.value(metadata i64 %20, metadata !727, metadata !DIExpression()), !dbg !731
  br i1 %13, label %5, label %22, !llvm.loop !749

22:                                               ; preds = %5, %19
  %23 = phi i32 [ -1, %19 ], [ 0, %5 ], !dbg !731
  ret i32 %23, !dbg !750
}

; Function Attrs: nofree
declare !dbg !751 noundef i64 @write(i32 noundef, ptr nocapture noundef readonly, i64 noundef) local_unnamed_addr #6

; Function Attrs: nounwind uwtable
define noundef i32 @xclose(ptr nocapture noundef %0) local_unnamed_addr #3 !dbg !754 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !756, metadata !DIExpression()), !dbg !758
  tail call void @llvm.dbg.value(metadata i32 0, metadata !757, metadata !DIExpression()), !dbg !758
  %2 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 2, !dbg !759
  %3 = load i8, ptr %2, align 8, !dbg !759, !tbaa !298, !range !207, !noundef !208
  %4 = icmp eq i8 %3, 0, !dbg !759
  br i1 %4, label %5, label %16, !dbg !761

5:                                                ; preds = %1
  %6 = load i32, ptr %0, align 8, !dbg !762, !tbaa !305
  %7 = tail call i32 @close(i32 noundef %6) #19, !dbg !765
  %8 = icmp eq i32 %7, 0, !dbg !766
  br i1 %8, label %12, label %9, !dbg !767

9:                                                ; preds = %5
  %10 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1, !dbg !768
  %11 = load ptr, ptr %10, align 8, !dbg !768, !tbaa !303
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.13, ptr noundef %11), !dbg !770
  tail call void @llvm.dbg.value(metadata i32 -1, metadata !757, metadata !DIExpression()), !dbg !758
  br label %12, !dbg !771

12:                                               ; preds = %9, %5
  %13 = phi i32 [ -1, %9 ], [ 0, %5 ], !dbg !758
  tail call void @llvm.dbg.value(metadata i32 %13, metadata !757, metadata !DIExpression()), !dbg !758
  %14 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1, !dbg !772
  %15 = load ptr, ptr %14, align 8, !dbg !772, !tbaa !303
  tail call void @free(ptr noundef %15) #19, !dbg !773
  br label %16, !dbg !774

16:                                               ; preds = %12, %1
  %17 = phi i32 [ 0, %1 ], [ %13, %12 ], !dbg !758
  tail call void @llvm.dbg.value(metadata i32 %17, metadata !757, metadata !DIExpression()), !dbg !758
  %18 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 3, !dbg !775
  %19 = load ptr, ptr %18, align 8, !dbg !775, !tbaa !580
  %20 = icmp eq ptr %19, null, !dbg !777
  %21 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 4, !dbg !778
  %22 = load ptr, ptr %21, align 8, !dbg !778, !tbaa !559
  br i1 %20, label %27, label %23, !dbg !779

23:                                               ; preds = %16
  %24 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 5, !dbg !780
  %25 = load i64, ptr %24, align 8, !dbg !780, !tbaa !583
  %26 = tail call i32 @munmap(ptr noundef %22, i64 noundef %25) #19, !dbg !782
  store ptr null, ptr %18, align 8, !dbg !783, !tbaa !580
  br label %28, !dbg !784

27:                                               ; preds = %16
  tail call void @free(ptr noundef %22) #19, !dbg !785
  br label %28

28:                                               ; preds = %27, %23
  %29 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 4, !dbg !787
  store ptr null, ptr %29, align 8, !dbg !788, !tbaa !559
  store i32 -1, ptr %0, align 8, !dbg !789, !tbaa !305
  %30 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1, !dbg !790
  store ptr null, ptr %30, align 8, !dbg !791, !tbaa !303
  ret i32 %17, !dbg !792
}

declare !dbg !793 i32 @close(i32 noundef) local_unnamed_addr #12

; Function Attrs: nounwind
declare !dbg !794 i32 @munmap(ptr noundef, i64 noundef) local_unnamed_addr #10

; Function Attrs: nofree nounwind uwtable
define i32 @parse_compression_level(i8 noundef signext %0, ptr noundef %1) local_unnamed_addr #0 !dbg !797 {
  tail call void @llvm.dbg.value(metadata i8 %0, metadata !801, metadata !DIExpression()), !dbg !805
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !802, metadata !DIExpression()), !dbg !805
  %3 = icmp eq ptr %1, null, !dbg !806
  %4 = select i1 %3, ptr @.str.14, ptr %1, !dbg !808
  tail call void @llvm.dbg.value(metadata ptr %4, metadata !802, metadata !DIExpression()), !dbg !805
  %5 = sext i8 %0 to i32, !dbg !809
  %6 = add i8 %0, -58, !dbg !811
  %7 = icmp ult i8 %6, -10, !dbg !811
  br i1 %7, label %29, label %8, !dbg !811

8:                                                ; preds = %2
  %9 = add nsw i32 %5, -48, !dbg !812
  tail call void @llvm.dbg.value(metadata i32 %9, metadata !803, metadata !DIExpression()), !dbg !805
  %10 = load i8, ptr %4, align 1, !dbg !813, !tbaa !331
  %11 = icmp eq i8 %10, 0, !dbg !815
  br i1 %11, label %26, label %12, !dbg !816

12:                                               ; preds = %8
  %13 = add i8 %10, -58, !dbg !817
  %14 = icmp ult i8 %13, -10, !dbg !817
  br i1 %14, label %29, label %15, !dbg !817

15:                                               ; preds = %12
  %16 = getelementptr inbounds i8, ptr %4, i64 1, !dbg !820
  %17 = load i8, ptr %16, align 1, !dbg !820, !tbaa !331
  %18 = icmp ne i8 %17, 0, !dbg !822
  %19 = icmp eq i32 %9, 0
  %20 = select i1 %18, i1 true, i1 %19, !dbg !823
  br i1 %20, label %29, label %21, !dbg !823

21:                                               ; preds = %15
  %22 = mul nuw nsw i32 %9, 10, !dbg !824
  %23 = add nsw i8 %10, -48, !dbg !825
  %24 = zext nneg i8 %23 to i32, !dbg !825
  %25 = add nuw nsw i32 %22, %24, !dbg !826
  tail call void @llvm.dbg.value(metadata i32 %25, metadata !803, metadata !DIExpression()), !dbg !805
  br label %26, !dbg !827

26:                                               ; preds = %21, %8
  %27 = phi i32 [ %25, %21 ], [ %9, %8 ], !dbg !805
  tail call void @llvm.dbg.value(metadata i32 %27, metadata !803, metadata !DIExpression()), !dbg !805
  %28 = icmp sgt i32 %27, 12
  br i1 %28, label %29, label %30, !dbg !828

29:                                               ; preds = %26, %15, %12, %2
  call void @llvm.dbg.label(metadata !804), !dbg !830
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str.15, i32 noundef %5, ptr noundef nonnull %4), !dbg !831
  br label %30, !dbg !832

30:                                               ; preds = %26, %29
  %31 = phi i32 [ -1, %29 ], [ %27, %26 ], !dbg !805
  ret i32 %31, !dbg !833
}

; Function Attrs: nounwind uwtable
define ptr @alloc_compressor(i32 noundef %0) local_unnamed_addr #3 !dbg !834 {
  tail call void @llvm.dbg.value(metadata i32 %0, metadata !841, metadata !DIExpression()), !dbg !843
  %2 = tail call ptr @libdeflate_alloc_compressor(i32 noundef %0) #19, !dbg !844
  tail call void @llvm.dbg.value(metadata ptr %2, metadata !842, metadata !DIExpression()), !dbg !843
  %3 = icmp eq ptr %2, null, !dbg !845
  br i1 %3, label %4, label %5, !dbg !847

4:                                                ; preds = %1
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.16, i32 noundef %0), !dbg !848
  br label %5, !dbg !850

5:                                                ; preds = %4, %1
  ret ptr %2, !dbg !851
}

declare !dbg !852 ptr @libdeflate_alloc_compressor(i32 noundef) local_unnamed_addr #12

; Function Attrs: nounwind uwtable
define ptr @alloc_decompressor() local_unnamed_addr #3 !dbg !853 {
  %1 = tail call ptr @libdeflate_alloc_decompressor() #19, !dbg !860
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !859, metadata !DIExpression()), !dbg !861
  %2 = icmp eq ptr %1, null, !dbg !862
  br i1 %2, label %3, label %4, !dbg !864

3:                                                ; preds = %0
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.17), !dbg !865
  br label %4, !dbg !865

4:                                                ; preds = %3, %0
  ret ptr %1, !dbg !866
}

declare !dbg !867 ptr @libdeflate_alloc_decompressor() local_unnamed_addr #12

; Function Attrs: nofree nounwind
declare !dbg !868 noundef i32 @vfprintf(ptr nocapture noundef, ptr nocapture noundef readonly, ptr noundef) local_unnamed_addr #11

; Function Attrs: nounwind
declare !dbg !871 ptr @strerror(i32 noundef) local_unnamed_addr #10

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare !dbg !875 ptr @strrchr(ptr noundef, i32 noundef) local_unnamed_addr #13

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare !dbg !878 i64 @strlen(ptr nocapture noundef) local_unnamed_addr #13

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #14

; Function Attrs: nofree nounwind
declare !dbg !881 noundef i32 @getc(ptr nocapture noundef) local_unnamed_addr #11

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare !dbg !884 noalias noundef ptr @realloc(ptr allocptr nocapture noundef, i64 noundef) local_unnamed_addr #15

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

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!115, !116, !117, !118, !119, !120}
!llvm.ident = !{!121}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "suppress_warnings", scope: !2, file: !9, line: 60, type: !114, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !6, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-a95k3b19/src/programs/prog_util.c", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-a95k3b19/src", checksumkind: CSK_MD5, checksum: "5b20795e333b9adc2680bf3b1b05b09d")
!4 = !{!5}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!6 = !{!7, !14, !19, !24, !29, !31, !36, !41, !46, !51, !56, !61, !66, !68, !70, !75, !80, !85, !90, !0, !94, !99, !104, !109}
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!8 = distinct !DIGlobalVariable(scope: null, file: !9, line: 121, type: !10, isLocal: true, isDefinition: true)
!9 = !DIFile(filename: "programs/prog_util.c", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-a95k3b19/src", checksumkind: CSK_MD5, checksum: "5b20795e333b9adc2680bf3b1b05b09d")
!10 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 112, elements: !12)
!11 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!12 = !{!13}
!13 = !DISubrange(count: 14)
!14 = !DIGlobalVariableExpression(var: !15, expr: !DIExpression())
!15 = distinct !DIGlobalVariable(scope: null, file: !9, line: 183, type: !16, isLocal: true, isDefinition: true)
!16 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 120, elements: !17)
!17 = !{!18}
!18 = !DISubrange(count: 15)
!19 = !DIGlobalVariableExpression(var: !20, expr: !DIExpression())
!20 = distinct !DIGlobalVariable(scope: null, file: !9, line: 200, type: !21, isLocal: true, isDefinition: true)
!21 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 208, elements: !22)
!22 = !{!23}
!23 = !DISubrange(count: 26)
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(scope: null, file: !9, line: 223, type: !26, isLocal: true, isDefinition: true)
!26 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 128, elements: !27)
!27 = !{!28}
!28 = !DISubrange(count: 16)
!29 = !DIGlobalVariableExpression(var: !30, expr: !DIExpression())
!30 = distinct !DIGlobalVariable(scope: null, file: !9, line: 241, type: !21, isLocal: true, isDefinition: true)
!31 = !DIGlobalVariableExpression(var: !32, expr: !DIExpression())
!32 = distinct !DIGlobalVariable(scope: null, file: !9, line: 246, type: !33, isLocal: true, isDefinition: true)
!33 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 312, elements: !34)
!34 = !{!35}
!35 = !DISubrange(count: 39)
!36 = !DIGlobalVariableExpression(var: !37, expr: !DIExpression())
!37 = distinct !DIGlobalVariable(scope: null, file: !9, line: 251, type: !38, isLocal: true, isDefinition: true)
!38 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 328, elements: !39)
!39 = !{!40}
!40 = !DISubrange(count: 41)
!41 = !DIGlobalVariableExpression(var: !42, expr: !DIExpression())
!42 = distinct !DIGlobalVariable(scope: null, file: !9, line: 255, type: !43, isLocal: true, isDefinition: true)
!43 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 136, elements: !44)
!44 = !{!45}
!45 = !DISubrange(count: 17)
!46 = !DIGlobalVariableExpression(var: !47, expr: !DIExpression())
!47 = distinct !DIGlobalVariable(scope: null, file: !9, line: 260, type: !48, isLocal: true, isDefinition: true)
!48 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 160, elements: !49)
!49 = !{!50}
!50 = !DISubrange(count: 20)
!51 = !DIGlobalVariableExpression(var: !52, expr: !DIExpression())
!52 = distinct !DIGlobalVariable(scope: null, file: !9, line: 325, type: !53, isLocal: true, isDefinition: true)
!53 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 384, elements: !54)
!54 = !{!55}
!55 = !DISubrange(count: 48)
!56 = !DIGlobalVariableExpression(var: !57, expr: !DIExpression())
!57 = distinct !DIGlobalVariable(scope: null, file: !9, line: 360, type: !58, isLocal: true, isDefinition: true)
!58 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 232, elements: !59)
!59 = !{!60}
!60 = !DISubrange(count: 29)
!61 = !DIGlobalVariableExpression(var: !62, expr: !DIExpression())
!62 = distinct !DIGlobalVariable(scope: null, file: !9, line: 393, type: !63, isLocal: true, isDefinition: true)
!63 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 176, elements: !64)
!64 = !{!65}
!65 = !DISubrange(count: 22)
!66 = !DIGlobalVariableExpression(var: !67, expr: !DIExpression())
!67 = distinct !DIGlobalVariable(scope: null, file: !9, line: 411, type: !48, isLocal: true, isDefinition: true)
!68 = !DIGlobalVariableExpression(var: !69, expr: !DIExpression())
!69 = distinct !DIGlobalVariable(scope: null, file: !9, line: 428, type: !43, isLocal: true, isDefinition: true)
!70 = !DIGlobalVariableExpression(var: !71, expr: !DIExpression())
!71 = distinct !DIGlobalVariable(scope: null, file: !9, line: 461, type: !72, isLocal: true, isDefinition: true)
!72 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 8, elements: !73)
!73 = !{!74}
!74 = !DISubrange(count: 1)
!75 = !DIGlobalVariableExpression(var: !76, expr: !DIExpression())
!76 = distinct !DIGlobalVariable(scope: null, file: !9, line: 483, type: !77, isLocal: true, isDefinition: true)
!77 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 616, elements: !78)
!78 = !{!79}
!79 = !DISubrange(count: 77)
!80 = !DIGlobalVariableExpression(var: !81, expr: !DIExpression())
!81 = distinct !DIGlobalVariable(scope: null, file: !9, line: 496, type: !82, isLocal: true, isDefinition: true)
!82 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 448, elements: !83)
!83 = !{!84}
!84 = !DISubrange(count: 56)
!85 = !DIGlobalVariableExpression(var: !86, expr: !DIExpression())
!86 = distinct !DIGlobalVariable(scope: null, file: !9, line: 510, type: !87, isLocal: true, isDefinition: true)
!87 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 256, elements: !88)
!88 = !{!89}
!89 = !DISubrange(count: 32)
!90 = !DIGlobalVariableExpression(var: !91, expr: !DIExpression())
!91 = distinct !DIGlobalVariable(name: "prog_invocation_name", scope: !2, file: !9, line: 57, type: !92, isLocal: false, isDefinition: true)
!92 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !93, size: 64)
!93 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !11)
!94 = !DIGlobalVariableExpression(var: !95, expr: !DIExpression())
!95 = distinct !DIGlobalVariable(scope: null, file: !9, line: 67, type: !96, isLocal: true, isDefinition: true)
!96 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 40, elements: !97)
!97 = !{!98}
!98 = !DISubrange(count: 5)
!99 = !DIGlobalVariableExpression(var: !100, expr: !DIExpression())
!100 = distinct !DIGlobalVariable(scope: null, file: !9, line: 70, type: !101, isLocal: true, isDefinition: true)
!101 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 48, elements: !102)
!102 = !{!103}
!103 = !DISubrange(count: 6)
!104 = !DIGlobalVariableExpression(var: !105, expr: !DIExpression())
!105 = distinct !DIGlobalVariable(scope: null, file: !9, line: 72, type: !106, isLocal: true, isDefinition: true)
!106 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 16, elements: !107)
!107 = !{!108}
!108 = !DISubrange(count: 2)
!109 = !DIGlobalVariableExpression(var: !110, expr: !DIExpression())
!110 = distinct !DIGlobalVariable(scope: null, file: !9, line: 311, type: !111, isLocal: true, isDefinition: true)
!111 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 720, elements: !112)
!112 = !{!113}
!113 = !DISubrange(count: 90)
!114 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!115 = !{i32 7, !"Dwarf Version", i32 5}
!116 = !{i32 2, !"Debug Info Version", i32 3}
!117 = !{i32 1, !"wchar_size", i32 4}
!118 = !{i32 8, !"PIC Level", i32 2}
!119 = !{i32 7, !"uwtable", i32 2}
!120 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!121 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!122 = distinct !DISubprogram(name: "msg", scope: !9, file: !9, line: 79, type: !123, scopeLine: 80, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !125)
!123 = !DISubroutineType(types: !124)
!124 = !{null, !92, null}
!125 = !{!126, !127}
!126 = !DILocalVariable(name: "format", arg: 1, scope: !122, file: !9, line: 79, type: !92)
!127 = !DILocalVariable(name: "va", scope: !122, file: !9, line: 81, type: !128)
!128 = !DIDerivedType(tag: DW_TAG_typedef, name: "va_list", file: !129, line: 12, baseType: !130)
!129 = !DIFile(filename: "/usr/lib/llvm-18/lib/clang/18/include/__stdarg_va_list.h", directory: "", checksumkind: CSK_MD5, checksum: "7bd78a282b99fcfe41a9e3c566d14f7d")
!130 = !DIDerivedType(tag: DW_TAG_typedef, name: "__builtin_va_list", file: !9, baseType: !131)
!131 = !DICompositeType(tag: DW_TAG_array_type, baseType: !132, size: 192, elements: !73)
!132 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "__va_list_tag", size: 192, elements: !133)
!133 = !{!134, !136, !137, !138}
!134 = !DIDerivedType(tag: DW_TAG_member, name: "gp_offset", scope: !132, file: !9, line: 81, baseType: !135, size: 32)
!135 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!136 = !DIDerivedType(tag: DW_TAG_member, name: "fp_offset", scope: !132, file: !9, line: 81, baseType: !135, size: 32, offset: 32)
!137 = !DIDerivedType(tag: DW_TAG_member, name: "overflow_arg_area", scope: !132, file: !9, line: 81, baseType: !5, size: 64, offset: 64)
!138 = !DIDerivedType(tag: DW_TAG_member, name: "reg_save_area", scope: !132, file: !9, line: 81, baseType: !5, size: 64, offset: 128)
!139 = distinct !DIAssignID()
!140 = !DILocation(line: 0, scope: !122)
!141 = !DILocation(line: 81, column: 2, scope: !122)
!142 = !DILocation(line: 83, column: 2, scope: !122)
!143 = !DILocalVariable(name: "format", arg: 1, scope: !144, file: !9, line: 63, type: !92)
!144 = distinct !DISubprogram(name: "do_msg", scope: !9, file: !9, line: 63, type: !145, scopeLine: 64, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !148)
!145 = !DISubroutineType(types: !146)
!146 = !{null, !92, !114, !147}
!147 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !132, size: 64)
!148 = !{!143, !149, !150, !151}
!149 = !DILocalVariable(name: "with_errno", arg: 2, scope: !144, file: !9, line: 63, type: !114)
!150 = !DILocalVariable(name: "va", arg: 3, scope: !144, file: !9, line: 63, type: !147)
!151 = !DILocalVariable(name: "saved_errno", scope: !144, file: !9, line: 65, type: !152)
!152 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!153 = !DILocation(line: 0, scope: !144, inlinedAt: !154)
!154 = distinct !DILocation(line: 84, column: 2, scope: !122)
!155 = !DILocation(line: 65, column: 20, scope: !144, inlinedAt: !154)
!156 = !{!157, !157, i64 0}
!157 = !{!"int", !158, i64 0}
!158 = !{!"omnipotent char", !159, i64 0}
!159 = !{!"Simple C/C++ TBAA"}
!160 = !DILocation(line: 67, column: 10, scope: !144, inlinedAt: !154)
!161 = !{!162, !162, i64 0}
!162 = !{!"any pointer", !158, i64 0}
!163 = !DILocation(line: 67, column: 29, scope: !144, inlinedAt: !154)
!164 = !DILocation(line: 67, column: 2, scope: !144, inlinedAt: !154)
!165 = !DILocation(line: 68, column: 11, scope: !144, inlinedAt: !154)
!166 = !DILocation(line: 68, column: 2, scope: !144, inlinedAt: !154)
!167 = !DILocation(line: 72, column: 11, scope: !168, inlinedAt: !154)
!168 = distinct !DILexicalBlock(scope: !144, file: !9, line: 69, column: 6)
!169 = !DILocation(line: 72, column: 3, scope: !168, inlinedAt: !154)
!170 = !DILocation(line: 74, column: 8, scope: !144, inlinedAt: !154)
!171 = !DILocation(line: 85, column: 2, scope: !122)
!172 = !DILocation(line: 86, column: 1, scope: !122)
!173 = distinct !DISubprogram(name: "msg_errno", scope: !9, file: !9, line: 90, type: !123, scopeLine: 91, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !174)
!174 = !{!175, !176}
!175 = !DILocalVariable(name: "format", arg: 1, scope: !173, file: !9, line: 90, type: !92)
!176 = !DILocalVariable(name: "va", scope: !173, file: !9, line: 92, type: !128)
!177 = distinct !DIAssignID()
!178 = !DILocation(line: 0, scope: !173)
!179 = !DILocation(line: 92, column: 2, scope: !173)
!180 = !DILocation(line: 94, column: 2, scope: !173)
!181 = !DILocation(line: 0, scope: !144, inlinedAt: !182)
!182 = distinct !DILocation(line: 95, column: 2, scope: !173)
!183 = !DILocation(line: 65, column: 20, scope: !144, inlinedAt: !182)
!184 = !DILocation(line: 67, column: 10, scope: !144, inlinedAt: !182)
!185 = !DILocation(line: 67, column: 29, scope: !144, inlinedAt: !182)
!186 = !DILocation(line: 67, column: 2, scope: !144, inlinedAt: !182)
!187 = !DILocation(line: 68, column: 11, scope: !144, inlinedAt: !182)
!188 = !DILocation(line: 68, column: 2, scope: !144, inlinedAt: !182)
!189 = !DILocation(line: 70, column: 11, scope: !168, inlinedAt: !182)
!190 = !DILocation(line: 70, column: 29, scope: !168, inlinedAt: !182)
!191 = !DILocation(line: 70, column: 3, scope: !168, inlinedAt: !182)
!192 = !DILocation(line: 74, column: 8, scope: !144, inlinedAt: !182)
!193 = !DILocation(line: 96, column: 2, scope: !173)
!194 = !DILocation(line: 97, column: 1, scope: !173)
!195 = distinct !DISubprogram(name: "warn", scope: !9, file: !9, line: 102, type: !123, scopeLine: 103, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !196)
!196 = !{!197, !198}
!197 = !DILocalVariable(name: "format", arg: 1, scope: !195, file: !9, line: 102, type: !92)
!198 = !DILocalVariable(name: "va", scope: !199, file: !9, line: 105, type: !128)
!199 = distinct !DILexicalBlock(scope: !200, file: !9, line: 104, column: 26)
!200 = distinct !DILexicalBlock(scope: !195, file: !9, line: 104, column: 6)
!201 = distinct !DIAssignID()
!202 = !DILocation(line: 0, scope: !199)
!203 = !DILocation(line: 0, scope: !195)
!204 = !DILocation(line: 104, column: 7, scope: !200)
!205 = !{!206, !206, i64 0}
!206 = !{!"_Bool", !158, i64 0}
!207 = !{i8 0, i8 2}
!208 = !{}
!209 = !DILocation(line: 104, column: 6, scope: !195)
!210 = !DILocation(line: 105, column: 3, scope: !199)
!211 = !DILocation(line: 107, column: 3, scope: !199)
!212 = !DILocation(line: 0, scope: !144, inlinedAt: !213)
!213 = distinct !DILocation(line: 108, column: 3, scope: !199)
!214 = !DILocation(line: 65, column: 20, scope: !144, inlinedAt: !213)
!215 = !DILocation(line: 67, column: 10, scope: !144, inlinedAt: !213)
!216 = !DILocation(line: 67, column: 29, scope: !144, inlinedAt: !213)
!217 = !DILocation(line: 67, column: 2, scope: !144, inlinedAt: !213)
!218 = !DILocation(line: 68, column: 11, scope: !144, inlinedAt: !213)
!219 = !DILocation(line: 68, column: 2, scope: !144, inlinedAt: !213)
!220 = !DILocation(line: 72, column: 11, scope: !168, inlinedAt: !213)
!221 = !DILocation(line: 72, column: 3, scope: !168, inlinedAt: !213)
!222 = !DILocation(line: 74, column: 8, scope: !144, inlinedAt: !213)
!223 = !DILocation(line: 109, column: 3, scope: !199)
!224 = !DILocation(line: 110, column: 2, scope: !200)
!225 = !DILocation(line: 110, column: 2, scope: !199)
!226 = !DILocation(line: 111, column: 1, scope: !195)
!227 = distinct !DISubprogram(name: "xmalloc", scope: !9, file: !9, line: 115, type: !228, scopeLine: 116, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !233)
!228 = !DISubroutineType(types: !229)
!229 = !{!5, !230}
!230 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !231, line: 18, baseType: !232)
!231 = !DIFile(filename: "/usr/lib/llvm-18/lib/clang/18/include/__stddef_size_t.h", directory: "", checksumkind: CSK_MD5, checksum: "2c44e821a2b1951cde2eb0fb2e656867")
!232 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!233 = !{!234, !235}
!234 = !DILocalVariable(name: "size", arg: 1, scope: !227, file: !9, line: 115, type: !230)
!235 = !DILocalVariable(name: "p", scope: !227, file: !9, line: 117, type: !5)
!236 = !DILocation(line: 0, scope: !227)
!237 = !DILocation(line: 117, column: 12, scope: !227)
!238 = !DILocation(line: 118, column: 8, scope: !239)
!239 = distinct !DILexicalBlock(scope: !227, file: !9, line: 118, column: 6)
!240 = !DILocation(line: 118, column: 16, scope: !239)
!241 = !DILocation(line: 119, column: 7, scope: !239)
!242 = !DILocation(line: 119, column: 3, scope: !239)
!243 = !DILocation(line: 120, column: 8, scope: !244)
!244 = distinct !DILexicalBlock(scope: !227, file: !9, line: 120, column: 6)
!245 = !DILocation(line: 120, column: 6, scope: !227)
!246 = !DILocation(line: 121, column: 3, scope: !244)
!247 = !DILocation(line: 122, column: 2, scope: !227)
!248 = !DISubprogram(name: "malloc", scope: !249, file: !249, line: 672, type: !228, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!249 = !DIFile(filename: "/usr/include/stdlib.h", directory: "", checksumkind: CSK_MD5, checksum: "7fa2ecb2348a66f8b44ab9a15abd0b72")
!250 = distinct !DISubprogram(name: "begin_program", scope: !9, file: !9, line: 147, type: !251, scopeLine: 148, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !255)
!251 = !DISubroutineType(types: !252)
!252 = !{null, !253}
!253 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !254, size: 64)
!254 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 64)
!255 = !{!256}
!256 = !DILocalVariable(name: "argv", arg: 1, scope: !250, file: !9, line: 147, type: !253)
!257 = !DILocation(line: 0, scope: !250)
!258 = !DILocation(line: 149, column: 38, scope: !250)
!259 = !DILocalVariable(name: "path", arg: 1, scope: !260, file: !9, line: 133, type: !92)
!260 = distinct !DISubprogram(name: "get_filename", scope: !9, file: !9, line: 133, type: !261, scopeLine: 134, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !263)
!261 = !DISubroutineType(types: !262)
!262 = !{!92, !92}
!263 = !{!259, !264}
!264 = !DILocalVariable(name: "slash", scope: !260, file: !9, line: 135, type: !92)
!265 = !DILocation(line: 0, scope: !260, inlinedAt: !266)
!266 = distinct !DILocation(line: 149, column: 25, scope: !250)
!267 = !DILocation(line: 135, column: 23, scope: !260, inlinedAt: !266)
!268 = !DILocation(line: 141, column: 12, scope: !269, inlinedAt: !266)
!269 = distinct !DILexicalBlock(scope: !260, file: !9, line: 141, column: 6)
!270 = !DILocation(line: 141, column: 6, scope: !260, inlinedAt: !266)
!271 = !DILocation(line: 149, column: 23, scope: !250)
!272 = !DILocation(line: 155, column: 1, scope: !250)
!273 = distinct !DISubprogram(name: "xopen_for_read", scope: !9, file: !9, line: 176, type: !274, scopeLine: 177, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !286)
!274 = !DISubroutineType(types: !275)
!275 = !{!152, !92, !114, !276}
!276 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !277, size: 64)
!277 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "file_stream", file: !278, line: 150, size: 384, elements: !279)
!278 = !DIFile(filename: "programs/prog_util.h", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-a95k3b19/src", checksumkind: CSK_MD5, checksum: "616532eb03431915e156680bc988cb8e")
!279 = !{!280, !281, !282, !283, !284, !285}
!280 = !DIDerivedType(tag: DW_TAG_member, name: "fd", scope: !277, file: !278, line: 151, baseType: !152, size: 32)
!281 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !277, file: !278, line: 152, baseType: !254, size: 64, offset: 64)
!282 = !DIDerivedType(tag: DW_TAG_member, name: "is_standard_stream", scope: !277, file: !278, line: 153, baseType: !114, size: 8, offset: 128)
!283 = !DIDerivedType(tag: DW_TAG_member, name: "mmap_token", scope: !277, file: !278, line: 154, baseType: !5, size: 64, offset: 192)
!284 = !DIDerivedType(tag: DW_TAG_member, name: "mmap_mem", scope: !277, file: !278, line: 155, baseType: !5, size: 64, offset: 256)
!285 = !DIDerivedType(tag: DW_TAG_member, name: "mmap_size", scope: !277, file: !278, line: 156, baseType: !230, size: 64, offset: 320)
!286 = !{!287, !288, !289}
!287 = !DILocalVariable(name: "path", arg: 1, scope: !273, file: !9, line: 176, type: !92)
!288 = !DILocalVariable(name: "symlink_ok", arg: 2, scope: !273, file: !9, line: 176, type: !114)
!289 = !DILocalVariable(name: "strm", arg: 3, scope: !273, file: !9, line: 176, type: !276)
!290 = !DILocation(line: 0, scope: !273)
!291 = !DILocation(line: 178, column: 8, scope: !273)
!292 = !DILocation(line: 181, column: 11, scope: !293)
!293 = distinct !DILexicalBlock(scope: !273, file: !9, line: 181, column: 6)
!294 = !DILocation(line: 179, column: 17, scope: !273)
!295 = !DILocation(line: 181, column: 6, scope: !273)
!296 = !DILocation(line: 182, column: 28, scope: !297)
!297 = distinct !DILexicalBlock(scope: !293, file: !9, line: 181, column: 20)
!298 = !{!299, !206, i64 16}
!299 = !{!"file_stream", !157, i64 0, !162, i64 8, !206, i64 16, !162, i64 24, !162, i64 32, !300, i64 40}
!300 = !{!"long", !158, i64 0}
!301 = !DILocation(line: 183, column: 9, scope: !297)
!302 = !DILocation(line: 183, column: 14, scope: !297)
!303 = !{!299, !162, i64 8}
!304 = !DILocation(line: 184, column: 12, scope: !297)
!305 = !{!299, !157, i64 0}
!306 = !DILocation(line: 188, column: 3, scope: !297)
!307 = !DILocation(line: 191, column: 27, scope: !273)
!308 = !DILocalVariable(name: "path", arg: 1, scope: !309, file: !9, line: 159, type: !92)
!309 = distinct !DISubprogram(name: "quote_path", scope: !9, file: !9, line: 159, type: !310, scopeLine: 160, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !312)
!310 = !DISubroutineType(types: !311)
!311 = !{!254, !92}
!312 = !{!308, !313, !314}
!313 = !DILocalVariable(name: "len", scope: !309, file: !9, line: 161, type: !230)
!314 = !DILocalVariable(name: "result", scope: !309, file: !9, line: 162, type: !254)
!315 = !DILocation(line: 0, scope: !309, inlinedAt: !316)
!316 = distinct !DILocation(line: 193, column: 15, scope: !273)
!317 = !DILocation(line: 161, column: 15, scope: !309, inlinedAt: !316)
!318 = !DILocation(line: 164, column: 32, scope: !309, inlinedAt: !316)
!319 = !DILocation(line: 0, scope: !227, inlinedAt: !320)
!320 = distinct !DILocation(line: 164, column: 11, scope: !309, inlinedAt: !316)
!321 = !DILocation(line: 117, column: 12, scope: !227, inlinedAt: !320)
!322 = !DILocation(line: 118, column: 8, scope: !239, inlinedAt: !320)
!323 = !DILocation(line: 118, column: 16, scope: !239, inlinedAt: !320)
!324 = !DILocation(line: 119, column: 7, scope: !239, inlinedAt: !320)
!325 = !DILocation(line: 119, column: 3, scope: !239, inlinedAt: !320)
!326 = !DILocation(line: 120, column: 8, scope: !244, inlinedAt: !320)
!327 = !DILocation(line: 120, column: 6, scope: !227, inlinedAt: !320)
!328 = !DILocation(line: 121, column: 3, scope: !244, inlinedAt: !320)
!329 = !DILocation(line: 165, column: 6, scope: !309, inlinedAt: !316)
!330 = !DILocation(line: 167, column: 12, scope: !309, inlinedAt: !316)
!331 = !{!158, !158, i64 0}
!332 = !DILocation(line: 168, column: 11, scope: !309, inlinedAt: !316)
!333 = !DILocation(line: 168, column: 2, scope: !309, inlinedAt: !316)
!334 = !DILocation(line: 169, column: 2, scope: !309, inlinedAt: !316)
!335 = !DILocation(line: 169, column: 18, scope: !309, inlinedAt: !316)
!336 = !DILocation(line: 170, column: 2, scope: !309, inlinedAt: !316)
!337 = !DILocation(line: 170, column: 22, scope: !309, inlinedAt: !316)
!338 = !DILocation(line: 171, column: 2, scope: !309, inlinedAt: !316)
!339 = !DILocation(line: 193, column: 8, scope: !273)
!340 = !DILocation(line: 193, column: 13, scope: !273)
!341 = !DILocation(line: 194, column: 17, scope: !342)
!342 = distinct !DILexicalBlock(scope: !273, file: !9, line: 194, column: 6)
!343 = !DILocation(line: 194, column: 6, scope: !273)
!344 = !DILocation(line: 197, column: 69, scope: !273)
!345 = !DILocation(line: 197, column: 13, scope: !273)
!346 = !DILocation(line: 197, column: 11, scope: !273)
!347 = !DILocation(line: 199, column: 15, scope: !348)
!348 = distinct !DILexicalBlock(scope: !273, file: !9, line: 199, column: 6)
!349 = !DILocation(line: 199, column: 6, scope: !273)
!350 = !DILocation(line: 200, column: 51, scope: !351)
!351 = distinct !DILexicalBlock(scope: !348, file: !9, line: 199, column: 20)
!352 = !DILocation(line: 200, column: 3, scope: !351)
!353 = !DILocation(line: 201, column: 14, scope: !351)
!354 = !DILocation(line: 201, column: 3, scope: !351)
!355 = !DILocation(line: 202, column: 3, scope: !351)
!356 = !DILocation(line: 210, column: 1, scope: !273)
!357 = !DISubprogram(name: "open", linkageName: "open64", scope: !358, file: !358, line: 212, type: !359, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!358 = !DIFile(filename: "/usr/include/fcntl.h", directory: "", checksumkind: CSK_MD5, checksum: "aa7b606679f16283f5b29fcd37124425")
!359 = !DISubroutineType(types: !360)
!360 = !{!152, !92, !152, null}
!361 = !DISubprogram(name: "free", scope: !249, file: !249, line: 687, type: !362, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!362 = !DISubroutineType(types: !363)
!363 = !{null, !5}
!364 = distinct !DISubprogram(name: "xopen_for_write", scope: !9, file: !9, line: 214, type: !274, scopeLine: 215, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !365)
!365 = !{!366, !367, !368, !369, !370, !371}
!366 = !DILocalVariable(name: "path", arg: 1, scope: !364, file: !9, line: 214, type: !92)
!367 = !DILocalVariable(name: "overwrite", arg: 2, scope: !364, file: !9, line: 214, type: !114)
!368 = !DILocalVariable(name: "strm", arg: 3, scope: !364, file: !9, line: 214, type: !276)
!369 = !DILocalVariable(name: "ret", scope: !364, file: !9, line: 216, type: !152)
!370 = !DILabel(scope: !364, name: "retry", file: !9, line: 236)
!371 = !DILabel(scope: !364, name: "err", file: !9, line: 268)
!372 = !DILocation(line: 0, scope: !364)
!373 = !DILocation(line: 218, column: 8, scope: !364)
!374 = !DILocation(line: 221, column: 11, scope: !375)
!375 = distinct !DILexicalBlock(scope: !364, file: !9, line: 221, column: 6)
!376 = !DILocation(line: 219, column: 17, scope: !364)
!377 = !DILocation(line: 221, column: 6, scope: !364)
!378 = !DILocation(line: 222, column: 28, scope: !379)
!379 = distinct !DILexicalBlock(scope: !375, file: !9, line: 221, column: 20)
!380 = !DILocation(line: 223, column: 9, scope: !379)
!381 = !DILocation(line: 223, column: 14, scope: !379)
!382 = !DILocation(line: 224, column: 12, scope: !379)
!383 = !DILocation(line: 228, column: 3, scope: !379)
!384 = !DILocation(line: 231, column: 27, scope: !364)
!385 = !DILocation(line: 0, scope: !309, inlinedAt: !386)
!386 = distinct !DILocation(line: 233, column: 15, scope: !364)
!387 = !DILocation(line: 161, column: 15, scope: !309, inlinedAt: !386)
!388 = !DILocation(line: 164, column: 32, scope: !309, inlinedAt: !386)
!389 = !DILocation(line: 0, scope: !227, inlinedAt: !390)
!390 = distinct !DILocation(line: 164, column: 11, scope: !309, inlinedAt: !386)
!391 = !DILocation(line: 117, column: 12, scope: !227, inlinedAt: !390)
!392 = !DILocation(line: 118, column: 8, scope: !239, inlinedAt: !390)
!393 = !DILocation(line: 118, column: 16, scope: !239, inlinedAt: !390)
!394 = !DILocation(line: 119, column: 7, scope: !239, inlinedAt: !390)
!395 = !DILocation(line: 119, column: 3, scope: !239, inlinedAt: !390)
!396 = !DILocation(line: 120, column: 8, scope: !244, inlinedAt: !390)
!397 = !DILocation(line: 120, column: 6, scope: !227, inlinedAt: !390)
!398 = !DILocation(line: 121, column: 3, scope: !244, inlinedAt: !390)
!399 = !DILocation(line: 165, column: 6, scope: !309, inlinedAt: !386)
!400 = !DILocation(line: 167, column: 12, scope: !309, inlinedAt: !386)
!401 = !DILocation(line: 168, column: 11, scope: !309, inlinedAt: !386)
!402 = !DILocation(line: 168, column: 2, scope: !309, inlinedAt: !386)
!403 = !DILocation(line: 169, column: 2, scope: !309, inlinedAt: !386)
!404 = !DILocation(line: 169, column: 18, scope: !309, inlinedAt: !386)
!405 = !DILocation(line: 170, column: 2, scope: !309, inlinedAt: !386)
!406 = !DILocation(line: 170, column: 22, scope: !309, inlinedAt: !386)
!407 = !DILocation(line: 171, column: 2, scope: !309, inlinedAt: !386)
!408 = !DILocation(line: 233, column: 8, scope: !364)
!409 = !DILocation(line: 233, column: 13, scope: !364)
!410 = !DILocation(line: 234, column: 17, scope: !411)
!411 = distinct !DILexicalBlock(scope: !364, file: !9, line: 234, column: 6)
!412 = !DILocation(line: 234, column: 6, scope: !364)
!413 = !DILocation(line: 236, column: 1, scope: !364)
!414 = !DILocation(line: 237, column: 13, scope: !364)
!415 = !DILocation(line: 237, column: 11, scope: !364)
!416 = !DILocation(line: 239, column: 15, scope: !417)
!417 = distinct !DILexicalBlock(scope: !364, file: !9, line: 239, column: 6)
!418 = !DILocation(line: 239, column: 6, scope: !364)
!419 = !DILocation(line: 240, column: 7, scope: !420)
!420 = distinct !DILexicalBlock(scope: !421, file: !9, line: 240, column: 7)
!421 = distinct !DILexicalBlock(scope: !417, file: !9, line: 239, column: 20)
!422 = !DILocation(line: 240, column: 13, scope: !420)
!423 = !DILocation(line: 240, column: 7, scope: !421)
!424 = !DILocation(line: 241, column: 52, scope: !425)
!425 = distinct !DILexicalBlock(scope: !420, file: !9, line: 240, column: 24)
!426 = !DILocation(line: 241, column: 4, scope: !425)
!427 = !DILocation(line: 242, column: 4, scope: !425)
!428 = !DILocation(line: 244, column: 7, scope: !421)
!429 = !DILocation(line: 245, column: 9, scope: !430)
!430 = distinct !DILexicalBlock(scope: !431, file: !9, line: 245, column: 8)
!431 = distinct !DILexicalBlock(scope: !432, file: !9, line: 244, column: 19)
!432 = distinct !DILexicalBlock(scope: !421, file: !9, line: 244, column: 7)
!433 = !DILocation(line: 245, column: 31, scope: !430)
!434 = !DILocation(line: 245, column: 35, scope: !430)
!435 = !DILocation(line: 245, column: 8, scope: !431)
!436 = !DILocation(line: 247, column: 16, scope: !437)
!437 = distinct !DILexicalBlock(scope: !430, file: !9, line: 245, column: 57)
!438 = !DILocation(line: 246, column: 5, scope: !437)
!439 = !DILocation(line: 249, column: 5, scope: !437)
!440 = !DILocation(line: 251, column: 12, scope: !431)
!441 = !DILocation(line: 253, column: 5, scope: !431)
!442 = !DILocation(line: 253, column: 33, scope: !431)
!443 = !DILocation(line: 251, column: 4, scope: !431)
!444 = !DILocation(line: 49, column: 16, scope: !445, inlinedAt: !449)
!445 = distinct !DISubprogram(name: "getchar", scope: !446, file: !446, line: 47, type: !447, scopeLine: 48, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2)
!446 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/stdio.h", directory: "", checksumkind: CSK_MD5, checksum: "482f6cda8975d1ad2408a10cdc1e14ac")
!447 = !DISubroutineType(types: !448)
!448 = !{!152}
!449 = distinct !DILocation(line: 254, column: 8, scope: !450)
!450 = distinct !DILexicalBlock(scope: !431, file: !9, line: 254, column: 8)
!451 = !DILocation(line: 49, column: 10, scope: !445, inlinedAt: !449)
!452 = !DILocation(line: 254, column: 18, scope: !450)
!453 = !DILocation(line: 254, column: 8, scope: !431)
!454 = !DILocation(line: 255, column: 5, scope: !455)
!455 = distinct !DILexicalBlock(scope: !450, file: !9, line: 254, column: 26)
!456 = !DILocation(line: 256, column: 5, scope: !455)
!457 = !DILocation(line: 259, column: 7, scope: !458)
!458 = distinct !DILexicalBlock(scope: !421, file: !9, line: 259, column: 7)
!459 = !DILocation(line: 259, column: 21, scope: !458)
!460 = !DILocation(line: 259, column: 7, scope: !421)
!461 = !DILocation(line: 260, column: 44, scope: !462)
!462 = distinct !DILexicalBlock(scope: !458, file: !9, line: 259, column: 27)
!463 = !DILocation(line: 260, column: 4, scope: !462)
!464 = !DILocation(line: 261, column: 4, scope: !462)
!465 = !DILocation(line: 268, column: 1, scope: !364)
!466 = !DILocation(line: 269, column: 13, scope: !364)
!467 = !DILocation(line: 269, column: 2, scope: !364)
!468 = !DILocation(line: 270, column: 2, scope: !364)
!469 = !DILocation(line: 271, column: 1, scope: !364)
!470 = !DISubprogram(name: "__errno_location", scope: !471, file: !471, line: 37, type: !472, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!471 = !DIFile(filename: "/usr/include/errno.h", directory: "", checksumkind: CSK_MD5, checksum: "047d5cf117ed2ec1460c1b2e072a4e50")
!472 = !DISubroutineType(types: !473)
!473 = !{!474}
!474 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !152, size: 64)
!475 = !DISubprogram(name: "isatty", scope: !476, file: !476, line: 809, type: !477, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!476 = !DIFile(filename: "/usr/include/unistd.h", directory: "", checksumkind: CSK_MD5, checksum: "877e832a8bb8424f9180387a13787475")
!477 = !DISubroutineType(types: !478)
!478 = !{!152, !152}
!479 = !DISubprogram(name: "fprintf", scope: !480, file: !480, line: 357, type: !481, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!480 = !DIFile(filename: "/usr/include/stdio.h", directory: "", checksumkind: CSK_MD5, checksum: "1e435c46987a169d9f9186f63a512303")
!481 = !DISubroutineType(types: !482)
!482 = !{!152, !483, !534, null}
!483 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !484)
!484 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !485, size: 64)
!485 = !DIDerivedType(tag: DW_TAG_typedef, name: "FILE", file: !486, line: 7, baseType: !487)
!486 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/types/FILE.h", directory: "", checksumkind: CSK_MD5, checksum: "571f9fb6223c42439075fdde11a0de5d")
!487 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_IO_FILE", file: !488, line: 49, size: 1728, elements: !489)
!488 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/types/struct_FILE.h", directory: "", checksumkind: CSK_MD5, checksum: "7a6d4a00a37ee6b9a40cd04bd01f5d00")
!489 = !{!490, !491, !492, !493, !494, !495, !496, !497, !498, !499, !500, !501, !502, !505, !507, !508, !509, !513, !515, !517, !518, !521, !523, !526, !529, !530, !531, !532, !533}
!490 = !DIDerivedType(tag: DW_TAG_member, name: "_flags", scope: !487, file: !488, line: 51, baseType: !152, size: 32)
!491 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_read_ptr", scope: !487, file: !488, line: 54, baseType: !254, size: 64, offset: 64)
!492 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_read_end", scope: !487, file: !488, line: 55, baseType: !254, size: 64, offset: 128)
!493 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_read_base", scope: !487, file: !488, line: 56, baseType: !254, size: 64, offset: 192)
!494 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_write_base", scope: !487, file: !488, line: 57, baseType: !254, size: 64, offset: 256)
!495 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_write_ptr", scope: !487, file: !488, line: 58, baseType: !254, size: 64, offset: 320)
!496 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_write_end", scope: !487, file: !488, line: 59, baseType: !254, size: 64, offset: 384)
!497 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_buf_base", scope: !487, file: !488, line: 60, baseType: !254, size: 64, offset: 448)
!498 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_buf_end", scope: !487, file: !488, line: 61, baseType: !254, size: 64, offset: 512)
!499 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_save_base", scope: !487, file: !488, line: 64, baseType: !254, size: 64, offset: 576)
!500 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_backup_base", scope: !487, file: !488, line: 65, baseType: !254, size: 64, offset: 640)
!501 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_save_end", scope: !487, file: !488, line: 66, baseType: !254, size: 64, offset: 704)
!502 = !DIDerivedType(tag: DW_TAG_member, name: "_markers", scope: !487, file: !488, line: 68, baseType: !503, size: 64, offset: 768)
!503 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !504, size: 64)
!504 = !DICompositeType(tag: DW_TAG_structure_type, name: "_IO_marker", file: !488, line: 36, flags: DIFlagFwdDecl)
!505 = !DIDerivedType(tag: DW_TAG_member, name: "_chain", scope: !487, file: !488, line: 70, baseType: !506, size: 64, offset: 832)
!506 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !487, size: 64)
!507 = !DIDerivedType(tag: DW_TAG_member, name: "_fileno", scope: !487, file: !488, line: 72, baseType: !152, size: 32, offset: 896)
!508 = !DIDerivedType(tag: DW_TAG_member, name: "_flags2", scope: !487, file: !488, line: 73, baseType: !152, size: 32, offset: 928)
!509 = !DIDerivedType(tag: DW_TAG_member, name: "_old_offset", scope: !487, file: !488, line: 74, baseType: !510, size: 64, offset: 960)
!510 = !DIDerivedType(tag: DW_TAG_typedef, name: "__off_t", file: !511, line: 152, baseType: !512)
!511 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "e1865d9fe29fe1b5ced550b7ba458f9e")
!512 = !DIBasicType(name: "long", size: 64, encoding: DW_ATE_signed)
!513 = !DIDerivedType(tag: DW_TAG_member, name: "_cur_column", scope: !487, file: !488, line: 77, baseType: !514, size: 16, offset: 1024)
!514 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!515 = !DIDerivedType(tag: DW_TAG_member, name: "_vtable_offset", scope: !487, file: !488, line: 78, baseType: !516, size: 8, offset: 1040)
!516 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!517 = !DIDerivedType(tag: DW_TAG_member, name: "_shortbuf", scope: !487, file: !488, line: 79, baseType: !72, size: 8, offset: 1048)
!518 = !DIDerivedType(tag: DW_TAG_member, name: "_lock", scope: !487, file: !488, line: 81, baseType: !519, size: 64, offset: 1088)
!519 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !520, size: 64)
!520 = !DIDerivedType(tag: DW_TAG_typedef, name: "_IO_lock_t", file: !488, line: 43, baseType: null)
!521 = !DIDerivedType(tag: DW_TAG_member, name: "_offset", scope: !487, file: !488, line: 89, baseType: !522, size: 64, offset: 1152)
!522 = !DIDerivedType(tag: DW_TAG_typedef, name: "__off64_t", file: !511, line: 153, baseType: !512)
!523 = !DIDerivedType(tag: DW_TAG_member, name: "_codecvt", scope: !487, file: !488, line: 91, baseType: !524, size: 64, offset: 1216)
!524 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !525, size: 64)
!525 = !DICompositeType(tag: DW_TAG_structure_type, name: "_IO_codecvt", file: !488, line: 37, flags: DIFlagFwdDecl)
!526 = !DIDerivedType(tag: DW_TAG_member, name: "_wide_data", scope: !487, file: !488, line: 92, baseType: !527, size: 64, offset: 1280)
!527 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !528, size: 64)
!528 = !DICompositeType(tag: DW_TAG_structure_type, name: "_IO_wide_data", file: !488, line: 38, flags: DIFlagFwdDecl)
!529 = !DIDerivedType(tag: DW_TAG_member, name: "_freeres_list", scope: !487, file: !488, line: 93, baseType: !506, size: 64, offset: 1344)
!530 = !DIDerivedType(tag: DW_TAG_member, name: "_freeres_buf", scope: !487, file: !488, line: 94, baseType: !5, size: 64, offset: 1408)
!531 = !DIDerivedType(tag: DW_TAG_member, name: "__pad5", scope: !487, file: !488, line: 95, baseType: !230, size: 64, offset: 1472)
!532 = !DIDerivedType(tag: DW_TAG_member, name: "_mode", scope: !487, file: !488, line: 96, baseType: !152, size: 32, offset: 1536)
!533 = !DIDerivedType(tag: DW_TAG_member, name: "_unused2", scope: !487, file: !488, line: 98, baseType: !48, size: 160, offset: 1568)
!534 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !92)
!535 = !DISubprogram(name: "unlink", scope: !476, file: !476, line: 858, type: !536, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!536 = !DISubroutineType(types: !537)
!537 = !{!152, !92}
!538 = distinct !DISubprogram(name: "map_file_contents", scope: !9, file: !9, line: 319, type: !539, scopeLine: 320, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !546)
!539 = !DISubroutineType(types: !540)
!540 = !{!152, !276, !541}
!541 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !542, line: 54, baseType: !543)
!542 = !DIFile(filename: "programs/../common/common_defs.h", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-a95k3b19/src", checksumkind: CSK_MD5, checksum: "8fb9924cfb41ec198685f08ad8d0a8eb")
!543 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint64_t", file: !544, line: 27, baseType: !545)
!544 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "256fcabbefa27ca8cf5e6d37525e6e16")
!545 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint64_t", file: !511, line: 45, baseType: !232)
!546 = !{!547, !548}
!547 = !DILocalVariable(name: "strm", arg: 1, scope: !538, file: !9, line: 319, type: !276)
!548 = !DILocalVariable(name: "size", arg: 2, scope: !538, file: !9, line: 319, type: !541)
!549 = !DILocation(line: 0, scope: !538)
!550 = !DILocation(line: 321, column: 11, scope: !551)
!551 = distinct !DILexicalBlock(scope: !538, file: !9, line: 321, column: 6)
!552 = !DILocation(line: 321, column: 6, scope: !538)
!553 = !DILocation(line: 322, column: 10, scope: !551)
!554 = !DILocation(line: 322, column: 3, scope: !551)
!555 = !DILocation(line: 351, column: 65, scope: !538)
!556 = !DILocation(line: 351, column: 19, scope: !538)
!557 = !DILocation(line: 351, column: 8, scope: !538)
!558 = !DILocation(line: 351, column: 17, scope: !538)
!559 = !{!299, !162, i64 32}
!560 = !DILocation(line: 352, column: 21, scope: !561)
!561 = distinct !DILexicalBlock(scope: !538, file: !9, line: 352, column: 6)
!562 = !DILocation(line: 352, column: 6, scope: !538)
!563 = !DILocation(line: 353, column: 18, scope: !564)
!564 = distinct !DILexicalBlock(scope: !561, file: !9, line: 352, column: 36)
!565 = !DILocation(line: 354, column: 7, scope: !566)
!566 = distinct !DILexicalBlock(scope: !564, file: !9, line: 354, column: 7)
!567 = !DILocation(line: 354, column: 7, scope: !564)
!568 = !DILocation(line: 355, column: 11, scope: !566)
!569 = !DILocation(line: 355, column: 4, scope: !566)
!570 = !DILocation(line: 358, column: 25, scope: !571)
!571 = distinct !DILexicalBlock(scope: !572, file: !9, line: 356, column: 24)
!572 = distinct !DILexicalBlock(scope: !564, file: !9, line: 356, column: 7)
!573 = !DILocation(line: 357, column: 4, scope: !571)
!574 = !DILocation(line: 359, column: 3, scope: !571)
!575 = !DILocation(line: 361, column: 13, scope: !576)
!576 = distinct !DILexicalBlock(scope: !572, file: !9, line: 359, column: 10)
!577 = !DILocation(line: 360, column: 4, scope: !576)
!578 = !DILocation(line: 369, column: 8, scope: !538)
!579 = !DILocation(line: 369, column: 19, scope: !538)
!580 = !{!299, !162, i64 24}
!581 = !DILocation(line: 372, column: 8, scope: !538)
!582 = !DILocation(line: 372, column: 18, scope: !538)
!583 = !{!299, !300, i64 40}
!584 = !DILocation(line: 373, column: 2, scope: !538)
!585 = !DILocation(line: 374, column: 1, scope: !538)
!586 = distinct !DISubprogram(name: "read_full_contents", scope: !9, file: !9, line: 275, type: !587, scopeLine: 276, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !589)
!587 = !DISubroutineType(types: !588)
!588 = !{!152, !276}
!589 = !{!590, !591, !592, !593, !594, !595, !599, !600}
!590 = !DILocalVariable(name: "strm", arg: 1, scope: !586, file: !9, line: 275, type: !276)
!591 = !DILocalVariable(name: "filled", scope: !586, file: !9, line: 277, type: !230)
!592 = !DILocalVariable(name: "capacity", scope: !586, file: !9, line: 278, type: !230)
!593 = !DILocalVariable(name: "buf", scope: !586, file: !9, line: 279, type: !254)
!594 = !DILocalVariable(name: "ret", scope: !586, file: !9, line: 280, type: !152)
!595 = !DILocalVariable(name: "newbuf", scope: !596, file: !9, line: 287, type: !254)
!596 = distinct !DILexicalBlock(scope: !597, file: !9, line: 286, column: 27)
!597 = distinct !DILexicalBlock(scope: !598, file: !9, line: 286, column: 7)
!598 = distinct !DILexicalBlock(scope: !586, file: !9, line: 285, column: 5)
!599 = !DILabel(scope: !586, name: "err", file: !9, line: 307)
!600 = !DILabel(scope: !586, name: "oom", file: !9, line: 310)
!601 = !DILocation(line: 0, scope: !586)
!602 = !DILocation(line: 0, scope: !227, inlinedAt: !603)
!603 = distinct !DILocation(line: 282, column: 8, scope: !586)
!604 = !DILocation(line: 117, column: 12, scope: !227, inlinedAt: !603)
!605 = !DILocation(line: 120, column: 8, scope: !244, inlinedAt: !603)
!606 = !DILocation(line: 120, column: 6, scope: !227, inlinedAt: !603)
!607 = !DILocation(line: 285, column: 2, scope: !586)
!608 = !DILocation(line: 121, column: 3, scope: !244, inlinedAt: !603)
!609 = !DILocation(line: 283, column: 6, scope: !586)
!610 = !DILocation(line: 278, column: 9, scope: !586)
!611 = !DILocation(line: 282, column: 6, scope: !586)
!612 = !DILocation(line: 286, column: 14, scope: !597)
!613 = !DILocation(line: 286, column: 7, scope: !598)
!614 = !DILocation(line: 289, column: 17, scope: !615)
!615 = distinct !DILexicalBlock(scope: !596, file: !9, line: 289, column: 8)
!616 = !DILocation(line: 289, column: 8, scope: !596)
!617 = !DILocation(line: 291, column: 13, scope: !596)
!618 = !DILocation(line: 292, column: 13, scope: !596)
!619 = !DILocation(line: 0, scope: !596)
!620 = !DILocation(line: 293, column: 15, scope: !621)
!621 = distinct !DILexicalBlock(scope: !596, file: !9, line: 293, column: 8)
!622 = !DILocation(line: 0, scope: !597)
!623 = !DILocation(line: 297, column: 44, scope: !598)
!624 = !DILocalVariable(name: "strm", arg: 1, scope: !625, file: !9, line: 381, type: !276)
!625 = distinct !DISubprogram(name: "xread", scope: !9, file: !9, line: 381, type: !626, scopeLine: 382, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !630)
!626 = !DISubroutineType(types: !627)
!627 = !{!628, !276, !5, !230}
!628 = !DIDerivedType(tag: DW_TAG_typedef, name: "ssize_t", file: !480, line: 78, baseType: !629)
!629 = !DIDerivedType(tag: DW_TAG_typedef, name: "__ssize_t", file: !511, line: 194, baseType: !512)
!630 = !{!624, !631, !632, !633, !634, !635}
!631 = !DILocalVariable(name: "buf", arg: 2, scope: !625, file: !9, line: 381, type: !5)
!632 = !DILocalVariable(name: "count", arg: 3, scope: !625, file: !9, line: 381, type: !230)
!633 = !DILocalVariable(name: "p", scope: !625, file: !9, line: 383, type: !254)
!634 = !DILocalVariable(name: "orig_count", scope: !625, file: !9, line: 384, type: !230)
!635 = !DILocalVariable(name: "res", scope: !636, file: !9, line: 387, type: !628)
!636 = distinct !DILexicalBlock(scope: !625, file: !9, line: 386, column: 21)
!637 = !DILocation(line: 0, scope: !625, inlinedAt: !638)
!638 = distinct !DILocation(line: 297, column: 9, scope: !598)
!639 = !DILocation(line: 386, column: 15, scope: !625, inlinedAt: !638)
!640 = !DILocation(line: 386, column: 2, scope: !625, inlinedAt: !638)
!641 = !DILocation(line: 297, column: 22, scope: !598)
!642 = !DILocation(line: 387, column: 28, scope: !636, inlinedAt: !638)
!643 = !DILocation(line: 387, column: 35, scope: !636, inlinedAt: !638)
!644 = !DILocation(line: 387, column: 17, scope: !636, inlinedAt: !638)
!645 = !DILocation(line: 0, scope: !636, inlinedAt: !638)
!646 = !DILocation(line: 388, column: 11, scope: !647, inlinedAt: !638)
!647 = distinct !DILexicalBlock(scope: !636, file: !9, line: 388, column: 7)
!648 = !DILocation(line: 388, column: 7, scope: !636, inlinedAt: !638)
!649 = !DILocation(line: 390, column: 11, scope: !650, inlinedAt: !638)
!650 = distinct !DILexicalBlock(scope: !636, file: !9, line: 390, column: 7)
!651 = !DILocation(line: 390, column: 7, scope: !636, inlinedAt: !638)
!652 = !DILocation(line: 391, column: 8, scope: !653, inlinedAt: !638)
!653 = distinct !DILexicalBlock(scope: !654, file: !9, line: 391, column: 8)
!654 = distinct !DILexicalBlock(scope: !650, file: !9, line: 390, column: 16)
!655 = !DILocation(line: 391, column: 24, scope: !653, inlinedAt: !638)
!656 = distinct !{!656, !640, !657, !658}
!657 = !DILocation(line: 398, column: 2, scope: !625, inlinedAt: !638)
!658 = !{!"llvm.loop.unroll.disable"}
!659 = !DILocation(line: 393, column: 46, scope: !654, inlinedAt: !638)
!660 = !DILocation(line: 393, column: 4, scope: !654, inlinedAt: !638)
!661 = !DILocation(line: 394, column: 4, scope: !654, inlinedAt: !638)
!662 = !DILocation(line: 396, column: 5, scope: !636, inlinedAt: !638)
!663 = !DILocation(line: 397, column: 9, scope: !636, inlinedAt: !638)
!664 = distinct !{!664, !640, !657, !658}
!665 = !DILocation(line: 399, column: 20, scope: !625, inlinedAt: !638)
!666 = !DILocation(line: 399, column: 2, scope: !625, inlinedAt: !638)
!667 = !DILocation(line: 297, column: 9, scope: !598)
!668 = !DILocation(line: 298, column: 11, scope: !669)
!669 = distinct !DILexicalBlock(scope: !598, file: !9, line: 298, column: 7)
!670 = !DILocation(line: 298, column: 7, scope: !598)
!671 = !DILocation(line: 300, column: 10, scope: !598)
!672 = !DILocation(line: 301, column: 15, scope: !586)
!673 = !DILocation(line: 301, column: 2, scope: !598)
!674 = distinct !{!674, !607, !675, !658}
!675 = !DILocation(line: 301, column: 19, scope: !586)
!676 = !DILocation(line: 303, column: 8, scope: !586)
!677 = !DILocation(line: 303, column: 17, scope: !586)
!678 = !DILocation(line: 304, column: 8, scope: !586)
!679 = !DILocation(line: 304, column: 18, scope: !586)
!680 = !DILocation(line: 305, column: 2, scope: !586)
!681 = !DILocation(line: 307, column: 1, scope: !586)
!682 = !DILocation(line: 308, column: 2, scope: !586)
!683 = !DILocation(line: 309, column: 2, scope: !586)
!684 = !DILocation(line: 310, column: 1, scope: !586)
!685 = !DILocation(line: 312, column: 54, scope: !586)
!686 = !DILocation(line: 311, column: 2, scope: !586)
!687 = !DILocation(line: 314, column: 2, scope: !586)
!688 = !DILocation(line: 315, column: 1, scope: !586)
!689 = !DISubprogram(name: "mmap", linkageName: "mmap64", scope: !690, file: !690, line: 61, type: !691, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!690 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/sys/mman.h", directory: "", checksumkind: CSK_MD5, checksum: "64e45994f192915f7be4ea1b04420e3e")
!691 = !DISubroutineType(types: !692)
!692 = !{!5, !5, !230, !152, !152, !152, !522}
!693 = !DILocation(line: 0, scope: !625)
!694 = !DILocation(line: 386, column: 15, scope: !625)
!695 = !DILocation(line: 386, column: 2, scope: !625)
!696 = !DILocation(line: 387, column: 28, scope: !636)
!697 = !DILocation(line: 387, column: 35, scope: !636)
!698 = !DILocation(line: 387, column: 17, scope: !636)
!699 = !DILocation(line: 0, scope: !636)
!700 = !DILocation(line: 388, column: 11, scope: !647)
!701 = !DILocation(line: 388, column: 7, scope: !636)
!702 = !DILocation(line: 390, column: 11, scope: !650)
!703 = !DILocation(line: 390, column: 7, scope: !636)
!704 = !DILocation(line: 391, column: 8, scope: !653)
!705 = !DILocation(line: 391, column: 24, scope: !653)
!706 = distinct !{!706, !695, !707, !658}
!707 = !DILocation(line: 398, column: 2, scope: !625)
!708 = !DILocation(line: 393, column: 46, scope: !654)
!709 = !DILocation(line: 393, column: 4, scope: !654)
!710 = !DILocation(line: 394, column: 4, scope: !654)
!711 = !DILocation(line: 396, column: 5, scope: !636)
!712 = !DILocation(line: 397, column: 9, scope: !636)
!713 = !DILocation(line: 399, column: 20, scope: !625)
!714 = !DILocation(line: 399, column: 2, scope: !625)
!715 = !DILocation(line: 400, column: 1, scope: !625)
!716 = !DISubprogram(name: "read", scope: !476, file: !476, line: 371, type: !717, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!717 = !DISubroutineType(types: !718)
!718 = !{!628, !152, !5, !230}
!719 = distinct !DISubprogram(name: "full_write", scope: !9, file: !9, line: 404, type: !720, scopeLine: 405, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !724)
!720 = !DISubroutineType(types: !721)
!721 = !{!152, !276, !722, !230}
!722 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !723, size: 64)
!723 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!724 = !{!725, !726, !727, !728, !729}
!725 = !DILocalVariable(name: "strm", arg: 1, scope: !719, file: !9, line: 404, type: !276)
!726 = !DILocalVariable(name: "buf", arg: 2, scope: !719, file: !9, line: 404, type: !722)
!727 = !DILocalVariable(name: "count", arg: 3, scope: !719, file: !9, line: 404, type: !230)
!728 = !DILocalVariable(name: "p", scope: !719, file: !9, line: 406, type: !92)
!729 = !DILocalVariable(name: "res", scope: !730, file: !9, line: 409, type: !628)
!730 = distinct !DILexicalBlock(scope: !719, file: !9, line: 408, column: 21)
!731 = !DILocation(line: 0, scope: !719)
!732 = !DILocation(line: 408, column: 2, scope: !719)
!733 = !DILocation(line: 406, column: 14, scope: !719)
!734 = !DILocation(line: 408, column: 15, scope: !719)
!735 = !DILocation(line: 409, column: 29, scope: !730)
!736 = !DILocation(line: 409, column: 36, scope: !730)
!737 = !DILocation(line: 409, column: 17, scope: !730)
!738 = !DILocation(line: 0, scope: !730)
!739 = !DILocation(line: 410, column: 11, scope: !740)
!740 = distinct !DILexicalBlock(scope: !730, file: !9, line: 410, column: 7)
!741 = !DILocation(line: 410, column: 7, scope: !730)
!742 = !DILocation(line: 411, column: 44, scope: !743)
!743 = distinct !DILexicalBlock(scope: !740, file: !9, line: 410, column: 17)
!744 = !DILocation(line: 411, column: 4, scope: !743)
!745 = !DILocation(line: 412, column: 4, scope: !743)
!746 = !DILocation(line: 414, column: 5, scope: !730)
!747 = !DILocation(line: 415, column: 9, scope: !730)
!748 = !DILocation(line: 416, column: 2, scope: !719)
!749 = distinct !{!749, !732, !748, !658}
!750 = !DILocation(line: 418, column: 1, scope: !719)
!751 = !DISubprogram(name: "write", scope: !476, file: !476, line: 378, type: !752, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!752 = !DISubroutineType(types: !753)
!753 = !{!628, !152, !722, !230}
!754 = distinct !DISubprogram(name: "xclose", scope: !9, file: !9, line: 422, type: !587, scopeLine: 423, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !755)
!755 = !{!756, !757}
!756 = !DILocalVariable(name: "strm", arg: 1, scope: !754, file: !9, line: 422, type: !276)
!757 = !DILocalVariable(name: "ret", scope: !754, file: !9, line: 424, type: !152)
!758 = !DILocation(line: 0, scope: !754)
!759 = !DILocation(line: 426, column: 13, scope: !760)
!760 = distinct !DILexicalBlock(scope: !754, file: !9, line: 426, column: 6)
!761 = !DILocation(line: 426, column: 6, scope: !754)
!762 = !DILocation(line: 427, column: 19, scope: !763)
!763 = distinct !DILexicalBlock(scope: !764, file: !9, line: 427, column: 7)
!764 = distinct !DILexicalBlock(scope: !760, file: !9, line: 426, column: 33)
!765 = !DILocation(line: 427, column: 7, scope: !763)
!766 = !DILocation(line: 427, column: 23, scope: !763)
!767 = !DILocation(line: 427, column: 7, scope: !764)
!768 = !DILocation(line: 428, column: 41, scope: !769)
!769 = distinct !DILexicalBlock(scope: !763, file: !9, line: 427, column: 29)
!770 = !DILocation(line: 428, column: 4, scope: !769)
!771 = !DILocation(line: 430, column: 3, scope: !769)
!772 = !DILocation(line: 431, column: 14, scope: !764)
!773 = !DILocation(line: 431, column: 3, scope: !764)
!774 = !DILocation(line: 432, column: 2, scope: !764)
!775 = !DILocation(line: 434, column: 12, scope: !776)
!776 = distinct !DILexicalBlock(scope: !754, file: !9, line: 434, column: 6)
!777 = !DILocation(line: 434, column: 23, scope: !776)
!778 = !DILocation(line: 0, scope: !776)
!779 = !DILocation(line: 434, column: 6, scope: !754)
!780 = !DILocation(line: 439, column: 32, scope: !781)
!781 = distinct !DILexicalBlock(scope: !776, file: !9, line: 434, column: 32)
!782 = !DILocation(line: 439, column: 3, scope: !781)
!783 = !DILocation(line: 441, column: 20, scope: !781)
!784 = !DILocation(line: 442, column: 2, scope: !781)
!785 = !DILocation(line: 443, column: 3, scope: !786)
!786 = distinct !DILexicalBlock(scope: !776, file: !9, line: 442, column: 9)
!787 = !DILocation(line: 445, column: 8, scope: !754)
!788 = !DILocation(line: 445, column: 17, scope: !754)
!789 = !DILocation(line: 446, column: 11, scope: !754)
!790 = !DILocation(line: 447, column: 8, scope: !754)
!791 = !DILocation(line: 447, column: 13, scope: !754)
!792 = !DILocation(line: 448, column: 2, scope: !754)
!793 = !DISubprogram(name: "close", scope: !476, file: !476, line: 358, type: !477, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!794 = !DISubprogram(name: "munmap", scope: !690, file: !690, line: 76, type: !795, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!795 = !DISubroutineType(types: !796)
!796 = !{!152, !5, !230}
!797 = distinct !DISubprogram(name: "parse_compression_level", scope: !9, file: !9, line: 456, type: !798, scopeLine: 457, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !800)
!798 = !DISubroutineType(types: !799)
!799 = !{!152, !11, !92}
!800 = !{!801, !802, !803, !804}
!801 = !DILocalVariable(name: "opt_char", arg: 1, scope: !797, file: !9, line: 456, type: !11)
!802 = !DILocalVariable(name: "arg", arg: 2, scope: !797, file: !9, line: 456, type: !92)
!803 = !DILocalVariable(name: "level", scope: !797, file: !9, line: 458, type: !152)
!804 = !DILabel(scope: !797, name: "invalid", file: !9, line: 482)
!805 = !DILocation(line: 0, scope: !797)
!806 = !DILocation(line: 460, column: 10, scope: !807)
!807 = distinct !DILexicalBlock(scope: !797, file: !9, line: 460, column: 6)
!808 = !DILocation(line: 460, column: 6, scope: !797)
!809 = !DILocation(line: 463, column: 6, scope: !810)
!810 = distinct !DILexicalBlock(scope: !797, file: !9, line: 463, column: 6)
!811 = !DILocation(line: 463, column: 21, scope: !810)
!812 = !DILocation(line: 465, column: 19, scope: !797)
!813 = !DILocation(line: 467, column: 6, scope: !814)
!814 = distinct !DILexicalBlock(scope: !797, file: !9, line: 467, column: 6)
!815 = !DILocation(line: 467, column: 13, scope: !814)
!816 = !DILocation(line: 467, column: 6, scope: !797)
!817 = !DILocation(line: 468, column: 20, scope: !818)
!818 = distinct !DILexicalBlock(scope: !819, file: !9, line: 468, column: 7)
!819 = distinct !DILexicalBlock(scope: !814, file: !9, line: 467, column: 22)
!820 = !DILocation(line: 470, column: 7, scope: !821)
!821 = distinct !DILexicalBlock(scope: !819, file: !9, line: 470, column: 7)
!822 = !DILocation(line: 470, column: 14, scope: !821)
!823 = !DILocation(line: 470, column: 7, scope: !819)
!824 = !DILocation(line: 474, column: 18, scope: !819)
!825 = !DILocation(line: 474, column: 34, scope: !819)
!826 = !DILocation(line: 474, column: 24, scope: !819)
!827 = !DILocation(line: 475, column: 2, scope: !819)
!828 = !DILocation(line: 477, column: 16, scope: !829)
!829 = distinct !DILexicalBlock(scope: !797, file: !9, line: 477, column: 6)
!830 = !DILocation(line: 482, column: 1, scope: !797)
!831 = !DILocation(line: 483, column: 2, scope: !797)
!832 = !DILocation(line: 485, column: 2, scope: !797)
!833 = !DILocation(line: 486, column: 1, scope: !797)
!834 = distinct !DISubprogram(name: "alloc_compressor", scope: !9, file: !9, line: 490, type: !835, scopeLine: 491, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !840)
!835 = !DISubroutineType(types: !836)
!836 = !{!837, !152}
!837 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !838, size: 64)
!838 = !DICompositeType(tag: DW_TAG_structure_type, name: "libdeflate_compressor", file: !839, line: 58, flags: DIFlagFwdDecl)
!839 = !DIFile(filename: "./libdeflate.h", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-a95k3b19/src", checksumkind: CSK_MD5, checksum: "917b4481da63d094bd99c1935dce8f91")
!840 = !{!841, !842}
!841 = !DILocalVariable(name: "level", arg: 1, scope: !834, file: !9, line: 490, type: !152)
!842 = !DILocalVariable(name: "c", scope: !834, file: !9, line: 492, type: !837)
!843 = !DILocation(line: 0, scope: !834)
!844 = !DILocation(line: 494, column: 6, scope: !834)
!845 = !DILocation(line: 495, column: 8, scope: !846)
!846 = distinct !DILexicalBlock(scope: !834, file: !9, line: 495, column: 6)
!847 = !DILocation(line: 495, column: 6, scope: !834)
!848 = !DILocation(line: 496, column: 3, scope: !849)
!849 = distinct !DILexicalBlock(scope: !846, file: !9, line: 495, column: 17)
!850 = !DILocation(line: 498, column: 2, scope: !849)
!851 = !DILocation(line: 499, column: 2, scope: !834)
!852 = !DISubprogram(name: "libdeflate_alloc_compressor", scope: !839, file: !839, line: 79, type: !835, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!853 = distinct !DISubprogram(name: "alloc_decompressor", scope: !9, file: !9, line: 504, type: !854, scopeLine: 505, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !858)
!854 = !DISubroutineType(types: !855)
!855 = !{!856}
!856 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !857, size: 64)
!857 = !DICompositeType(tag: DW_TAG_structure_type, name: "libdeflate_decompressor", file: !839, line: 170, flags: DIFlagFwdDecl)
!858 = !{!859}
!859 = !DILocalVariable(name: "d", scope: !853, file: !9, line: 506, type: !856)
!860 = !DILocation(line: 508, column: 6, scope: !853)
!861 = !DILocation(line: 0, scope: !853)
!862 = !DILocation(line: 509, column: 8, scope: !863)
!863 = distinct !DILexicalBlock(scope: !853, file: !9, line: 509, column: 6)
!864 = !DILocation(line: 509, column: 6, scope: !853)
!865 = !DILocation(line: 510, column: 3, scope: !863)
!866 = !DILocation(line: 512, column: 2, scope: !853)
!867 = !DISubprogram(name: "libdeflate_alloc_decompressor", scope: !839, file: !839, line: 185, type: !854, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!868 = !DISubprogram(name: "vfprintf", scope: !480, file: !480, line: 372, type: !869, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!869 = !DISubroutineType(types: !870)
!870 = !{!152, !483, !534, !147}
!871 = !DISubprogram(name: "strerror", scope: !872, file: !872, line: 419, type: !873, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!872 = !DIFile(filename: "/usr/include/string.h", directory: "", checksumkind: CSK_MD5, checksum: "165db1185644f68894fa9e0d17055d70")
!873 = !DISubroutineType(types: !874)
!874 = !{!254, !152}
!875 = !DISubprogram(name: "strrchr", scope: !872, file: !872, line: 273, type: !876, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!876 = !DISubroutineType(types: !877)
!877 = !{!254, !92, !152}
!878 = !DISubprogram(name: "strlen", scope: !872, file: !872, line: 407, type: !879, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!879 = !DISubroutineType(types: !880)
!880 = !{!232, !92}
!881 = !DISubprogram(name: "getc", scope: !480, file: !480, line: 576, type: !882, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!882 = !DISubroutineType(types: !883)
!883 = !{!152, !484}
!884 = !DISubprogram(name: "realloc", scope: !249, file: !249, line: 683, type: !885, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!885 = !DISubroutineType(types: !886)
!886 = !{!5, !5, !230}
