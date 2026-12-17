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
  call void @llvm.va_end(ptr nonnull %2), !dbg !171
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
  call void @llvm.va_end(ptr nonnull %2), !dbg !193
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
  call void @llvm.va_end(ptr nonnull %2), !dbg !223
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
  br label %35, !dbg !306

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
  br i1 %20, label %21, label %23, !dbg !327

21:                                               ; preds = %18
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str), !dbg !328
  call void @llvm.dbg.value(metadata ptr %19, metadata !314, metadata !DIExpression()), !dbg !315
  %22 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 1, !dbg !329
  store ptr null, ptr %22, align 8, !dbg !330, !tbaa !303
  br label %35, !dbg !331

23:                                               ; preds = %18
  call void @llvm.dbg.value(metadata ptr %19, metadata !314, metadata !DIExpression()), !dbg !315
  store i8 34, ptr %19, align 1, !dbg !332, !tbaa !333
  %24 = getelementptr inbounds i8, ptr %19, i64 1, !dbg !334
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %24, ptr nonnull align 1 %0, i64 %10, i1 false), !dbg !335
  %25 = getelementptr i8, ptr %19, i64 %10, !dbg !336
  %26 = getelementptr i8, ptr %25, i64 1, !dbg !336
  store i8 34, ptr %26, align 1, !dbg !337, !tbaa !333
  %27 = getelementptr i8, ptr %25, i64 2, !dbg !338
  store i8 0, ptr %27, align 1, !dbg !339, !tbaa !333
  %28 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 1, !dbg !329
  store ptr %19, ptr %28, align 8, !dbg !330, !tbaa !303
  %29 = select i1 %1, i32 2304, i32 133376, !dbg !340
  %30 = tail call i32 (ptr, i32, ...) @open64(ptr noundef nonnull %0, i32 noundef %29) #19, !dbg !341
  store i32 %30, ptr %2, align 8, !dbg !342, !tbaa !305
  %31 = icmp slt i32 %30, 0, !dbg !343
  br i1 %31, label %32, label %35, !dbg !345

32:                                               ; preds = %23
  %33 = load ptr, ptr %28, align 8, !dbg !346, !tbaa !303
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.2, ptr noundef %33), !dbg !348
  %34 = load ptr, ptr %28, align 8, !dbg !349, !tbaa !303
  tail call void @free(ptr noundef %34) #19, !dbg !350
  br label %35, !dbg !351

35:                                               ; preds = %21, %23, %32, %7
  %36 = phi i32 [ 0, %7 ], [ -1, %32 ], [ 0, %23 ], [ -1, %21 ], !dbg !290
  ret i32 %36, !dbg !352
}

; Function Attrs: nofree
declare !dbg !353 noundef i32 @open64(ptr nocapture noundef readonly, i32 noundef, ...) local_unnamed_addr #6

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare !dbg !357 void @free(ptr allocptr nocapture noundef) local_unnamed_addr #7

; Function Attrs: nounwind uwtable
define noundef i32 @xopen_for_write(ptr noundef readonly %0, i1 noundef zeroext %1, ptr nocapture noundef %2) local_unnamed_addr #3 !dbg !360 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !362, metadata !DIExpression()), !dbg !368
  tail call void @llvm.dbg.value(metadata i1 %1, metadata !363, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !368
  tail call void @llvm.dbg.value(metadata ptr %2, metadata !364, metadata !DIExpression()), !dbg !368
  tail call void @llvm.dbg.value(metadata i32 -1, metadata !365, metadata !DIExpression()), !dbg !368
  %4 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 3, !dbg !369
  %5 = icmp eq ptr %0, null, !dbg !370
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %4, i8 0, i64 16, i1 false), !dbg !372
  %6 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 2, !dbg !368
  br i1 %5, label %7, label %9, !dbg !373

7:                                                ; preds = %3
  store i8 1, ptr %6, align 8, !dbg !374, !tbaa !298
  %8 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 1, !dbg !376
  store ptr @.str.3, ptr %8, align 8, !dbg !377, !tbaa !303
  store i32 1, ptr %2, align 8, !dbg !378, !tbaa !305
  br label %74, !dbg !379

9:                                                ; preds = %3
  store i8 0, ptr %6, align 8, !dbg !380, !tbaa !298
  call void @llvm.dbg.value(metadata ptr %0, metadata !308, metadata !DIExpression()), !dbg !381
  %10 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #23, !dbg !383
  call void @llvm.dbg.value(metadata i64 %10, metadata !313, metadata !DIExpression()), !dbg !381
  %11 = add i64 %10, 3, !dbg !384
  call void @llvm.dbg.value(metadata i64 %11, metadata !234, metadata !DIExpression()), !dbg !385
  %12 = tail call noalias ptr @malloc(i64 noundef %11) #22, !dbg !387
  call void @llvm.dbg.value(metadata ptr %12, metadata !235, metadata !DIExpression()), !dbg !385
  %13 = icmp eq ptr %12, null, !dbg !388
  %14 = icmp eq i64 %11, 0
  %15 = and i1 %14, %13, !dbg !389
  br i1 %15, label %16, label %18, !dbg !389

16:                                               ; preds = %9
  %17 = tail call noalias dereferenceable_or_null(1) ptr @malloc(i64 noundef 1) #22, !dbg !390
  call void @llvm.dbg.value(metadata ptr %17, metadata !235, metadata !DIExpression()), !dbg !385
  br label %18, !dbg !391

18:                                               ; preds = %16, %9
  %19 = phi ptr [ %17, %16 ], [ %12, %9 ], !dbg !385
  call void @llvm.dbg.value(metadata ptr %19, metadata !235, metadata !DIExpression()), !dbg !385
  %20 = icmp eq ptr %19, null, !dbg !392
  br i1 %20, label %21, label %23, !dbg !393

21:                                               ; preds = %18
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str), !dbg !394
  call void @llvm.dbg.value(metadata ptr %19, metadata !314, metadata !DIExpression()), !dbg !381
  %22 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 1, !dbg !395
  store ptr null, ptr %22, align 8, !dbg !396, !tbaa !303
  br label %70, !dbg !397

23:                                               ; preds = %18
  call void @llvm.dbg.value(metadata ptr %19, metadata !314, metadata !DIExpression()), !dbg !381
  store i8 34, ptr %19, align 1, !dbg !398, !tbaa !333
  %24 = getelementptr inbounds i8, ptr %19, i64 1, !dbg !399
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %24, ptr nonnull align 1 %0, i64 %10, i1 false), !dbg !400
  %25 = getelementptr i8, ptr %19, i64 %10, !dbg !401
  %26 = getelementptr i8, ptr %25, i64 1, !dbg !401
  store i8 34, ptr %26, align 1, !dbg !402, !tbaa !333
  %27 = getelementptr i8, ptr %25, i64 2, !dbg !403
  store i8 0, ptr %27, align 1, !dbg !404, !tbaa !333
  %28 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 1, !dbg !395
  store ptr %19, ptr %28, align 8, !dbg !396, !tbaa !303
  br i1 %1, label %29, label %39, !dbg !405

29:                                               ; preds = %23, %36
  call void @llvm.dbg.label(metadata !366), !dbg !408
  %30 = tail call i32 (ptr, i32, ...) @open64(ptr noundef nonnull %0, i32 noundef 131265, i32 noundef 420) #19, !dbg !409
  store i32 %30, ptr %2, align 8, !dbg !410, !tbaa !305
  %31 = icmp slt i32 %30, 0, !dbg !411
  br i1 %31, label %32, label %74, !dbg !412

32:                                               ; preds = %29
  %33 = tail call ptr @__errno_location() #20, !dbg !413
  %34 = load i32, ptr %33, align 4, !dbg !413, !tbaa !156
  %35 = icmp eq i32 %34, 17, !dbg !415
  br i1 %35, label %36, label %46, !dbg !416

36:                                               ; preds = %32
  %37 = tail call i32 @unlink(ptr noundef nonnull %0) #19, !dbg !417
  %38 = icmp eq i32 %37, 0, !dbg !419
  br i1 %38, label %29, label %68, !dbg !420

39:                                               ; preds = %23, %65
  call void @llvm.dbg.label(metadata !366), !dbg !408
  %40 = tail call i32 (ptr, i32, ...) @open64(ptr noundef nonnull %0, i32 noundef 131265, i32 noundef 420) #19, !dbg !409
  store i32 %40, ptr %2, align 8, !dbg !410, !tbaa !305
  %41 = icmp slt i32 %40, 0, !dbg !411
  br i1 %41, label %42, label %74, !dbg !412

42:                                               ; preds = %39
  %43 = tail call ptr @__errno_location() #20, !dbg !413
  %44 = load i32, ptr %43, align 4, !dbg !413, !tbaa !156
  %45 = icmp eq i32 %44, 17, !dbg !415
  br i1 %45, label %48, label %46, !dbg !416

46:                                               ; preds = %42, %32
  %47 = load ptr, ptr %28, align 8, !dbg !421, !tbaa !303
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.4, ptr noundef %47), !dbg !423
  br label %70, !dbg !424

48:                                               ; preds = %42
  %49 = tail call i32 @isatty(i32 noundef 2) #19, !dbg !425
  %50 = icmp eq i32 %49, 0, !dbg !425
  br i1 %50, label %54, label %51, !dbg !429

51:                                               ; preds = %48
  %52 = tail call i32 @isatty(i32 noundef 0) #19, !dbg !430
  %53 = icmp eq i32 %52, 0, !dbg !430
  br i1 %53, label %54, label %56, !dbg !431

54:                                               ; preds = %51, %48
  %55 = load ptr, ptr %28, align 8, !dbg !432, !tbaa !303
  tail call void (ptr, ...) @warn(ptr noundef nonnull @.str.5, ptr noundef %55), !dbg !434
  tail call void @llvm.dbg.value(metadata i32 -2, metadata !365, metadata !DIExpression()), !dbg !368
  br label %70, !dbg !435

56:                                               ; preds = %51
  %57 = load ptr, ptr @stderr, align 8, !dbg !436, !tbaa !161
  %58 = load ptr, ptr @prog_invocation_name, align 8, !dbg !437, !tbaa !161
  %59 = load ptr, ptr %28, align 8, !dbg !438, !tbaa !303
  %60 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %57, ptr noundef nonnull @.str.6, ptr noundef %58, ptr noundef %59) #21, !dbg !439
  %61 = load ptr, ptr @stdin, align 8, !dbg !440, !tbaa !161
  %62 = tail call i32 @getc(ptr noundef %61), !dbg !447
  %63 = icmp eq i32 %62, 121, !dbg !448
  br i1 %63, label %65, label %64, !dbg !449

64:                                               ; preds = %56
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str.7), !dbg !450
  br label %70, !dbg !452

65:                                               ; preds = %56
  %66 = tail call i32 @unlink(ptr noundef nonnull %0) #19, !dbg !417
  %67 = icmp eq i32 %66, 0, !dbg !419
  br i1 %67, label %39, label %68, !dbg !420

68:                                               ; preds = %65, %36
  %69 = load ptr, ptr %28, align 8, !dbg !453, !tbaa !303
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.8, ptr noundef %69), !dbg !455
  br label %70, !dbg !456

70:                                               ; preds = %21, %68, %64, %54, %46
  %71 = phi ptr [ %28, %46 ], [ %28, %68 ], [ %28, %64 ], [ %28, %54 ], [ %22, %21 ]
  %72 = phi i32 [ -1, %46 ], [ -1, %68 ], [ -1, %64 ], [ -2, %54 ], [ -1, %21 ], !dbg !368
  tail call void @llvm.dbg.value(metadata i32 %72, metadata !365, metadata !DIExpression()), !dbg !368
  call void @llvm.dbg.label(metadata !367), !dbg !457
  %73 = load ptr, ptr %71, align 8, !dbg !458, !tbaa !303
  tail call void @free(ptr noundef %73) #19, !dbg !459
  br label %74, !dbg !460

74:                                               ; preds = %39, %29, %70, %7
  %75 = phi i32 [ 0, %7 ], [ %72, %70 ], [ 0, %29 ], [ 0, %39 ], !dbg !368
  ret i32 %75, !dbg !461
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.label(metadata) #8

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare !dbg !462 ptr @__errno_location() local_unnamed_addr #9

; Function Attrs: nounwind
declare !dbg !467 i32 @isatty(i32 noundef) local_unnamed_addr #10

; Function Attrs: nofree nounwind
declare !dbg !471 noundef i32 @fprintf(ptr nocapture noundef, ptr nocapture noundef readonly, ...) local_unnamed_addr #11

; Function Attrs: nofree nounwind
declare !dbg !527 noundef i32 @unlink(ptr nocapture noundef readonly) local_unnamed_addr #11

; Function Attrs: nounwind uwtable
define i32 @map_file_contents(ptr noundef %0, i64 noundef %1) local_unnamed_addr #3 !dbg !530 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !539, metadata !DIExpression()), !dbg !541
  tail call void @llvm.dbg.value(metadata i64 %1, metadata !540, metadata !DIExpression()), !dbg !541
  %3 = icmp eq i64 %1, 0, !dbg !542
  br i1 %3, label %4, label %6, !dbg !544

4:                                                ; preds = %2
  %5 = tail call fastcc i32 @read_full_contents(ptr noundef %0), !dbg !545
  br label %25, !dbg !546

6:                                                ; preds = %2
  %7 = load i32, ptr %0, align 8, !dbg !547, !tbaa !305
  %8 = tail call ptr @mmap64(ptr noundef null, i64 noundef %1, i32 noundef 1, i32 noundef 1, i32 noundef %7, i64 noundef 0) #19, !dbg !548
  %9 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 4, !dbg !549
  store ptr %8, ptr %9, align 8, !dbg !550, !tbaa !551
  %10 = icmp eq ptr %8, inttoptr (i64 -1 to ptr), !dbg !552
  br i1 %10, label %11, label %22, !dbg !554

11:                                               ; preds = %6
  store ptr null, ptr %9, align 8, !dbg !555, !tbaa !551
  %12 = tail call ptr @__errno_location() #20, !dbg !557
  %13 = load i32, ptr %12, align 4, !dbg !557, !tbaa !156
  switch i32 %13, label %19 [
    i32 19, label %14
    i32 12, label %16
  ], !dbg !559

14:                                               ; preds = %11
  %15 = tail call fastcc i32 @read_full_contents(ptr noundef nonnull %0), !dbg !560
  br label %25, !dbg !561

16:                                               ; preds = %11
  %17 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1, !dbg !562
  %18 = load ptr, ptr %17, align 8, !dbg !562, !tbaa !303
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str.9, ptr noundef %18), !dbg !565
  br label %25, !dbg !566

19:                                               ; preds = %11
  %20 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1, !dbg !567
  %21 = load ptr, ptr %20, align 8, !dbg !567, !tbaa !303
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.10, ptr noundef %21), !dbg !569
  br label %25

22:                                               ; preds = %6
  %23 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 3, !dbg !570
  store ptr %0, ptr %23, align 8, !dbg !571, !tbaa !572
  %24 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 5, !dbg !573
  store i64 %1, ptr %24, align 8, !dbg !574, !tbaa !575
  br label %25, !dbg !576

25:                                               ; preds = %16, %19, %22, %14, %4
  %26 = phi i32 [ %5, %4 ], [ %15, %14 ], [ 0, %22 ], [ -1, %19 ], [ -1, %16 ], !dbg !541
  ret i32 %26, !dbg !577
}

; Function Attrs: nounwind uwtable
define internal fastcc i32 @read_full_contents(ptr nocapture noundef %0) unnamed_addr #3 !dbg !578 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !582, metadata !DIExpression()), !dbg !593
  tail call void @llvm.dbg.value(metadata i64 0, metadata !583, metadata !DIExpression()), !dbg !593
  tail call void @llvm.dbg.value(metadata i64 4096, metadata !584, metadata !DIExpression()), !dbg !593
  call void @llvm.dbg.value(metadata i64 4096, metadata !234, metadata !DIExpression()), !dbg !594
  %2 = tail call noalias dereferenceable_or_null(4096) ptr @malloc(i64 noundef 4096) #22, !dbg !596
  call void @llvm.dbg.value(metadata ptr %2, metadata !235, metadata !DIExpression()), !dbg !594
  call void @llvm.dbg.value(metadata ptr %2, metadata !235, metadata !DIExpression()), !dbg !594
  %3 = icmp eq ptr %2, null, !dbg !597
  br i1 %3, label %4, label %5, !dbg !598

4:                                                ; preds = %1
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str), !dbg !599
  tail call void @llvm.dbg.value(metadata ptr %2, metadata !585, metadata !DIExpression()), !dbg !593
  br label %63, !dbg !600

5:                                                ; preds = %1, %50
  %6 = phi i64 [ %52, %50 ], [ 0, %1 ], !dbg !593
  %7 = phi i64 [ %17, %50 ], [ 4096, %1 ], !dbg !601
  %8 = phi ptr [ %18, %50 ], [ %2, %1 ], !dbg !602
  tail call void @llvm.dbg.value(metadata ptr %8, metadata !585, metadata !DIExpression()), !dbg !593
  tail call void @llvm.dbg.value(metadata i64 %7, metadata !584, metadata !DIExpression()), !dbg !593
  tail call void @llvm.dbg.value(metadata i64 %6, metadata !583, metadata !DIExpression()), !dbg !593
  %9 = icmp eq i64 %6, %7, !dbg !603
  br i1 %9, label %10, label %16, !dbg !604

10:                                               ; preds = %5
  %11 = icmp eq i64 %6, -1, !dbg !605
  br i1 %11, label %60, label %12, !dbg !607

12:                                               ; preds = %10
  %13 = tail call i64 @llvm.uadd.sat.i64(i64 %6, i64 %6), !dbg !608
  tail call void @llvm.dbg.value(metadata i64 %13, metadata !584, metadata !DIExpression()), !dbg !593
  %14 = tail call ptr @realloc(ptr noundef %8, i64 noundef %13) #24, !dbg !609
  tail call void @llvm.dbg.value(metadata ptr %14, metadata !587, metadata !DIExpression()), !dbg !610
  %15 = icmp eq ptr %14, null, !dbg !611
  br i1 %15, label %60, label %16, !dbg !613

16:                                               ; preds = %12, %5
  %17 = phi i64 [ %7, %5 ], [ %13, %12 ], !dbg !601
  %18 = phi ptr [ %8, %5 ], [ %14, %12 ], !dbg !602
  tail call void @llvm.dbg.value(metadata ptr %18, metadata !585, metadata !DIExpression()), !dbg !593
  tail call void @llvm.dbg.value(metadata i64 %17, metadata !584, metadata !DIExpression()), !dbg !593
  %19 = sub i64 %17, %6, !dbg !614
  call void @llvm.dbg.value(metadata ptr %0, metadata !615, metadata !DIExpression()), !dbg !628
  call void @llvm.dbg.value(metadata !DIArgList(ptr %18, i64 %6), metadata !622, metadata !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 1, DW_OP_mul, DW_OP_plus, DW_OP_stack_value)), !dbg !628
  call void @llvm.dbg.value(metadata i64 %19, metadata !623, metadata !DIExpression()), !dbg !628
  call void @llvm.dbg.value(metadata !DIArgList(ptr %18, i64 %6), metadata !624, metadata !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 1, DW_OP_mul, DW_OP_plus, DW_OP_stack_value)), !dbg !628
  call void @llvm.dbg.value(metadata i64 %19, metadata !625, metadata !DIExpression()), !dbg !628
  %20 = icmp eq i64 %19, 0, !dbg !630
  br i1 %20, label %45, label %21, !dbg !631

21:                                               ; preds = %16
  %22 = getelementptr inbounds i8, ptr %18, i64 %6, !dbg !632
  call void @llvm.dbg.value(metadata ptr %22, metadata !622, metadata !DIExpression()), !dbg !628
  call void @llvm.dbg.value(metadata ptr %22, metadata !624, metadata !DIExpression()), !dbg !628
  br label %23, !dbg !633

23:                                               ; preds = %21, %41
  %24 = phi i64 [ %43, %41 ], [ %19, %21 ]
  %25 = phi ptr [ %42, %41 ], [ %22, %21 ]
  call void @llvm.dbg.value(metadata i64 %24, metadata !623, metadata !DIExpression()), !dbg !628
  call void @llvm.dbg.value(metadata ptr %25, metadata !624, metadata !DIExpression()), !dbg !628
  %26 = load i32, ptr %0, align 8, !dbg !634, !tbaa !305
  %27 = tail call i64 @llvm.umin.i64(i64 %24, i64 2147483647), !dbg !635
  %28 = tail call i64 @read(i32 noundef %26, ptr noundef %25, i64 noundef %27) #19, !dbg !636
  call void @llvm.dbg.value(metadata i64 %28, metadata !626, metadata !DIExpression()), !dbg !637
  %29 = icmp eq i64 %28, 0, !dbg !638
  br i1 %29, label %45, label %30, !dbg !633

30:                                               ; preds = %23
  %31 = icmp slt i64 %28, 0, !dbg !640
  br i1 %31, label %32, label %38, !dbg !642

32:                                               ; preds = %30
  %33 = tail call ptr @__errno_location() #20, !dbg !643
  %34 = load i32, ptr %33, align 4, !dbg !643, !tbaa !156
  switch i32 %34, label %35 [
    i32 11, label %41
    i32 4, label %41
  ], !dbg !646, !llvm.loop !647

35:                                               ; preds = %32
  %36 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1, !dbg !649
  %37 = load ptr, ptr %36, align 8, !dbg !649, !tbaa !303
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.11, ptr noundef %37), !dbg !650
  call void @llvm.dbg.value(metadata i64 poison, metadata !623, metadata !DIExpression()), !dbg !628
  call void @llvm.dbg.value(metadata ptr poison, metadata !624, metadata !DIExpression()), !dbg !628
  tail call void @llvm.dbg.value(metadata i32 -1, metadata !586, metadata !DIExpression()), !dbg !593
  br label %57, !dbg !651

38:                                               ; preds = %30
  %39 = getelementptr inbounds i8, ptr %25, i64 %28, !dbg !652
  call void @llvm.dbg.value(metadata ptr %39, metadata !624, metadata !DIExpression()), !dbg !628
  %40 = sub i64 %24, %28, !dbg !653
  call void @llvm.dbg.value(metadata i64 %40, metadata !623, metadata !DIExpression()), !dbg !628
  br label %41, !dbg !648

41:                                               ; preds = %38, %32, %32
  %42 = phi ptr [ %39, %38 ], [ %25, %32 ], [ %25, %32 ], !dbg !628
  %43 = phi i64 [ %40, %38 ], [ %24, %32 ], [ %24, %32 ]
  call void @llvm.dbg.value(metadata i64 %43, metadata !623, metadata !DIExpression()), !dbg !628
  call void @llvm.dbg.value(metadata ptr %42, metadata !624, metadata !DIExpression()), !dbg !628
  %44 = icmp eq i64 %43, 0, !dbg !630
  br i1 %44, label %45, label %23, !dbg !631

45:                                               ; preds = %23, %41, %16
  %46 = phi i64 [ 0, %16 ], [ 0, %41 ], [ %24, %23 ]
  call void @llvm.dbg.value(metadata i64 %46, metadata !623, metadata !DIExpression()), !dbg !628
  %47 = sub i64 %19, %46, !dbg !654
  %48 = trunc i64 %47 to i32, !dbg !655
  tail call void @llvm.dbg.value(metadata i32 %48, metadata !586, metadata !DIExpression()), !dbg !593
  %49 = icmp slt i32 %48, 0, !dbg !656
  br i1 %49, label %57, label %50, !dbg !651

50:                                               ; preds = %45
  %51 = and i64 %47, 4294967295
  %52 = add i64 %51, %6, !dbg !658
  tail call void @llvm.dbg.value(metadata i64 %52, metadata !583, metadata !DIExpression()), !dbg !593
  %53 = icmp eq i32 %48, 0, !dbg !659
  br i1 %53, label %54, label %5, !dbg !660, !llvm.loop !661

54:                                               ; preds = %50
  %55 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 4, !dbg !664
  store ptr %18, ptr %55, align 8, !dbg !665, !tbaa !551
  %56 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 5, !dbg !666
  store i64 %52, ptr %56, align 8, !dbg !667, !tbaa !575
  br label %63, !dbg !668

57:                                               ; preds = %45, %35, %60
  %58 = phi ptr [ %8, %60 ], [ %18, %35 ], [ %18, %45 ], !dbg !602
  %59 = phi i32 [ -1, %60 ], [ -1, %35 ], [ %48, %45 ], !dbg !593
  tail call void @llvm.dbg.value(metadata i32 %59, metadata !586, metadata !DIExpression()), !dbg !593
  tail call void @llvm.dbg.value(metadata ptr %58, metadata !585, metadata !DIExpression()), !dbg !593
  call void @llvm.dbg.label(metadata !591), !dbg !669
  tail call void @free(ptr noundef %58) #19, !dbg !670
  br label %63, !dbg !671

60:                                               ; preds = %12, %10
  tail call void @llvm.dbg.value(metadata ptr %8, metadata !585, metadata !DIExpression()), !dbg !593
  tail call void @llvm.dbg.value(metadata i64 poison, metadata !584, metadata !DIExpression()), !dbg !593
  call void @llvm.dbg.label(metadata !592), !dbg !672
  %61 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1, !dbg !673
  %62 = load ptr, ptr %61, align 8, !dbg !673, !tbaa !303
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str.21, ptr noundef %62), !dbg !674
  tail call void @llvm.dbg.value(metadata i32 -1, metadata !586, metadata !DIExpression()), !dbg !593
  br label %57, !dbg !675

63:                                               ; preds = %4, %57, %54
  %64 = phi i32 [ %59, %57 ], [ 0, %54 ], [ -1, %4 ]
  ret i32 %64, !dbg !676
}

; Function Attrs: nounwind
declare !dbg !677 ptr @mmap64(ptr noundef, i64 noundef, i32 noundef, i32 noundef, i32 noundef, i64 noundef) local_unnamed_addr #10

; Function Attrs: nounwind uwtable
define i64 @xread(ptr nocapture noundef readonly %0, ptr nocapture noundef %1, i64 noundef %2) local_unnamed_addr #3 !dbg !616 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !615, metadata !DIExpression()), !dbg !681
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !622, metadata !DIExpression()), !dbg !681
  tail call void @llvm.dbg.value(metadata i64 %2, metadata !623, metadata !DIExpression()), !dbg !681
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !624, metadata !DIExpression()), !dbg !681
  tail call void @llvm.dbg.value(metadata i64 %2, metadata !625, metadata !DIExpression()), !dbg !681
  %4 = icmp eq i64 %2, 0, !dbg !682
  br i1 %4, label %27, label %5, !dbg !683

5:                                                ; preds = %3, %23
  %6 = phi i64 [ %25, %23 ], [ %2, %3 ]
  %7 = phi ptr [ %24, %23 ], [ %1, %3 ]
  tail call void @llvm.dbg.value(metadata i64 %6, metadata !623, metadata !DIExpression()), !dbg !681
  tail call void @llvm.dbg.value(metadata ptr %7, metadata !624, metadata !DIExpression()), !dbg !681
  %8 = load i32, ptr %0, align 8, !dbg !684, !tbaa !305
  %9 = tail call i64 @llvm.umin.i64(i64 %6, i64 2147483647), !dbg !685
  %10 = tail call i64 @read(i32 noundef %8, ptr noundef %7, i64 noundef %9) #19, !dbg !686
  tail call void @llvm.dbg.value(metadata i64 %10, metadata !626, metadata !DIExpression()), !dbg !687
  %11 = icmp eq i64 %10, 0, !dbg !688
  br i1 %11, label %27, label %12, !dbg !689

12:                                               ; preds = %5
  %13 = icmp slt i64 %10, 0, !dbg !690
  br i1 %13, label %14, label %20, !dbg !691

14:                                               ; preds = %12
  %15 = tail call ptr @__errno_location() #20, !dbg !692
  %16 = load i32, ptr %15, align 4, !dbg !692, !tbaa !156
  switch i32 %16, label %17 [
    i32 11, label %23
    i32 4, label %23
  ], !dbg !693, !llvm.loop !694

17:                                               ; preds = %14
  %18 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1, !dbg !696
  %19 = load ptr, ptr %18, align 8, !dbg !696, !tbaa !303
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.11, ptr noundef %19), !dbg !697
  tail call void @llvm.dbg.value(metadata i64 poison, metadata !623, metadata !DIExpression()), !dbg !681
  tail call void @llvm.dbg.value(metadata ptr poison, metadata !624, metadata !DIExpression()), !dbg !681
  br label %30

20:                                               ; preds = %12
  %21 = getelementptr inbounds i8, ptr %7, i64 %10, !dbg !698
  tail call void @llvm.dbg.value(metadata ptr %21, metadata !624, metadata !DIExpression()), !dbg !681
  %22 = sub i64 %6, %10, !dbg !699
  tail call void @llvm.dbg.value(metadata i64 %22, metadata !623, metadata !DIExpression()), !dbg !681
  br label %23, !dbg !695

23:                                               ; preds = %14, %14, %20
  %24 = phi ptr [ %21, %20 ], [ %7, %14 ], [ %7, %14 ], !dbg !681
  %25 = phi i64 [ %22, %20 ], [ %6, %14 ], [ %6, %14 ]
  tail call void @llvm.dbg.value(metadata i64 %25, metadata !623, metadata !DIExpression()), !dbg !681
  tail call void @llvm.dbg.value(metadata ptr %24, metadata !624, metadata !DIExpression()), !dbg !681
  %26 = icmp eq i64 %25, 0, !dbg !682
  br i1 %26, label %27, label %5, !dbg !683

27:                                               ; preds = %23, %5, %3
  %28 = phi i64 [ 0, %3 ], [ %6, %5 ], [ 0, %23 ]
  tail call void @llvm.dbg.value(metadata i64 %28, metadata !623, metadata !DIExpression()), !dbg !681
  %29 = sub i64 %2, %28, !dbg !700
  br label %30, !dbg !701

30:                                               ; preds = %17, %27
  %31 = phi i64 [ %29, %27 ], [ -1, %17 ]
  ret i64 %31, !dbg !702
}

; Function Attrs: nofree
declare !dbg !703 noundef i64 @read(i32 noundef, ptr nocapture noundef, i64 noundef) local_unnamed_addr #6

; Function Attrs: nounwind uwtable
define noundef i32 @full_write(ptr nocapture noundef readonly %0, ptr nocapture noundef readonly %1, i64 noundef %2) local_unnamed_addr #3 !dbg !706 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !712, metadata !DIExpression()), !dbg !718
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !713, metadata !DIExpression()), !dbg !718
  tail call void @llvm.dbg.value(metadata i64 %2, metadata !714, metadata !DIExpression()), !dbg !718
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !715, metadata !DIExpression()), !dbg !718
  %4 = icmp eq i64 %2, 0, !dbg !719
  br i1 %4, label %19, label %5, !dbg !720

5:                                                ; preds = %3, %15
  %6 = phi ptr [ %16, %15 ], [ %1, %3 ]
  %7 = phi i64 [ %17, %15 ], [ %2, %3 ]
  tail call void @llvm.dbg.value(metadata ptr %6, metadata !715, metadata !DIExpression()), !dbg !718
  tail call void @llvm.dbg.value(metadata i64 %7, metadata !714, metadata !DIExpression()), !dbg !718
  %8 = load i32, ptr %0, align 8, !dbg !721, !tbaa !305
  %9 = tail call i64 @llvm.umin.i64(i64 %7, i64 2147483647), !dbg !722
  %10 = tail call i64 @write(i32 noundef %8, ptr noundef %6, i64 noundef %9) #19, !dbg !723
  tail call void @llvm.dbg.value(metadata i64 %10, metadata !716, metadata !DIExpression()), !dbg !724
  %11 = icmp sgt i64 %10, 0, !dbg !725
  br i1 %11, label %15, label %12, !dbg !727

12:                                               ; preds = %5
  %13 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1, !dbg !728
  %14 = load ptr, ptr %13, align 8, !dbg !728, !tbaa !303
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.12, ptr noundef %14), !dbg !730
  tail call void @llvm.dbg.value(metadata ptr poison, metadata !715, metadata !DIExpression()), !dbg !718
  tail call void @llvm.dbg.value(metadata i64 poison, metadata !714, metadata !DIExpression()), !dbg !718
  br label %19

15:                                               ; preds = %5
  %16 = getelementptr inbounds i8, ptr %6, i64 %10, !dbg !731
  tail call void @llvm.dbg.value(metadata ptr %16, metadata !715, metadata !DIExpression()), !dbg !718
  %17 = sub i64 %7, %10, !dbg !732
  tail call void @llvm.dbg.value(metadata i64 %17, metadata !714, metadata !DIExpression()), !dbg !718
  %18 = icmp eq i64 %17, 0, !dbg !719
  br i1 %18, label %19, label %5, !dbg !720, !llvm.loop !733

19:                                               ; preds = %15, %3, %12
  %20 = phi i32 [ -1, %12 ], [ 0, %3 ], [ 0, %15 ], !dbg !718
  ret i32 %20, !dbg !735
}

; Function Attrs: nofree
declare !dbg !736 noundef i64 @write(i32 noundef, ptr nocapture noundef readonly, i64 noundef) local_unnamed_addr #6

; Function Attrs: nounwind uwtable
define noundef i32 @xclose(ptr nocapture noundef %0) local_unnamed_addr #3 !dbg !739 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !741, metadata !DIExpression()), !dbg !743
  tail call void @llvm.dbg.value(metadata i32 0, metadata !742, metadata !DIExpression()), !dbg !743
  %2 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 2, !dbg !744
  %3 = load i8, ptr %2, align 8, !dbg !744, !tbaa !298, !range !207, !noundef !208
  %4 = icmp eq i8 %3, 0, !dbg !744
  br i1 %4, label %5, label %16, !dbg !746

5:                                                ; preds = %1
  %6 = load i32, ptr %0, align 8, !dbg !747, !tbaa !305
  %7 = tail call i32 @close(i32 noundef %6) #19, !dbg !750
  %8 = icmp eq i32 %7, 0, !dbg !751
  br i1 %8, label %12, label %9, !dbg !752

9:                                                ; preds = %5
  %10 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1, !dbg !753
  %11 = load ptr, ptr %10, align 8, !dbg !753, !tbaa !303
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.13, ptr noundef %11), !dbg !755
  tail call void @llvm.dbg.value(metadata i32 -1, metadata !742, metadata !DIExpression()), !dbg !743
  br label %12, !dbg !756

12:                                               ; preds = %9, %5
  %13 = phi i32 [ -1, %9 ], [ 0, %5 ], !dbg !743
  tail call void @llvm.dbg.value(metadata i32 %13, metadata !742, metadata !DIExpression()), !dbg !743
  %14 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1, !dbg !757
  %15 = load ptr, ptr %14, align 8, !dbg !757, !tbaa !303
  tail call void @free(ptr noundef %15) #19, !dbg !758
  br label %16, !dbg !759

16:                                               ; preds = %12, %1
  %17 = phi i32 [ 0, %1 ], [ %13, %12 ], !dbg !743
  tail call void @llvm.dbg.value(metadata i32 %17, metadata !742, metadata !DIExpression()), !dbg !743
  %18 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 3, !dbg !760
  %19 = load ptr, ptr %18, align 8, !dbg !760, !tbaa !572
  %20 = icmp eq ptr %19, null, !dbg !762
  %21 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 4, !dbg !763
  %22 = load ptr, ptr %21, align 8, !dbg !763, !tbaa !551
  br i1 %20, label %27, label %23, !dbg !764

23:                                               ; preds = %16
  %24 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 5, !dbg !765
  %25 = load i64, ptr %24, align 8, !dbg !765, !tbaa !575
  %26 = tail call i32 @munmap(ptr noundef %22, i64 noundef %25) #19, !dbg !767
  store ptr null, ptr %18, align 8, !dbg !768, !tbaa !572
  br label %28, !dbg !769

27:                                               ; preds = %16
  tail call void @free(ptr noundef %22) #19, !dbg !770
  br label %28

28:                                               ; preds = %27, %23
  %29 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 4, !dbg !772
  store ptr null, ptr %29, align 8, !dbg !773, !tbaa !551
  store i32 -1, ptr %0, align 8, !dbg !774, !tbaa !305
  %30 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1, !dbg !775
  store ptr null, ptr %30, align 8, !dbg !776, !tbaa !303
  ret i32 %17, !dbg !777
}

declare !dbg !778 i32 @close(i32 noundef) local_unnamed_addr #12

; Function Attrs: nounwind
declare !dbg !779 i32 @munmap(ptr noundef, i64 noundef) local_unnamed_addr #10

; Function Attrs: nofree nounwind uwtable
define i32 @parse_compression_level(i8 noundef signext %0, ptr noundef %1) local_unnamed_addr #0 !dbg !782 {
  tail call void @llvm.dbg.value(metadata i8 %0, metadata !786, metadata !DIExpression()), !dbg !790
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !787, metadata !DIExpression()), !dbg !790
  %3 = icmp eq ptr %1, null, !dbg !791
  %4 = select i1 %3, ptr @.str.14, ptr %1, !dbg !793
  tail call void @llvm.dbg.value(metadata ptr %4, metadata !787, metadata !DIExpression()), !dbg !790
  %5 = sext i8 %0 to i32, !dbg !794
  %6 = add i8 %0, -58, !dbg !796
  %7 = icmp ult i8 %6, -10, !dbg !796
  br i1 %7, label %29, label %8, !dbg !796

8:                                                ; preds = %2
  %9 = add nsw i32 %5, -48, !dbg !797
  tail call void @llvm.dbg.value(metadata i32 %9, metadata !788, metadata !DIExpression()), !dbg !790
  %10 = load i8, ptr %4, align 1, !dbg !798, !tbaa !333
  %11 = icmp eq i8 %10, 0, !dbg !800
  br i1 %11, label %26, label %12, !dbg !801

12:                                               ; preds = %8
  %13 = add i8 %10, -58, !dbg !802
  %14 = icmp ult i8 %13, -10, !dbg !802
  br i1 %14, label %29, label %15, !dbg !802

15:                                               ; preds = %12
  %16 = getelementptr inbounds i8, ptr %4, i64 1, !dbg !805
  %17 = load i8, ptr %16, align 1, !dbg !805, !tbaa !333
  %18 = icmp ne i8 %17, 0, !dbg !807
  %19 = icmp eq i32 %9, 0
  %20 = select i1 %18, i1 true, i1 %19, !dbg !808
  br i1 %20, label %29, label %21, !dbg !808

21:                                               ; preds = %15
  %22 = mul nuw nsw i32 %9, 10, !dbg !809
  %23 = add nsw i8 %10, -48, !dbg !810
  %24 = zext nneg i8 %23 to i32, !dbg !810
  %25 = add nuw nsw i32 %22, %24, !dbg !811
  tail call void @llvm.dbg.value(metadata i32 %25, metadata !788, metadata !DIExpression()), !dbg !790
  br label %26, !dbg !812

26:                                               ; preds = %21, %8
  %27 = phi i32 [ %25, %21 ], [ %9, %8 ], !dbg !790
  tail call void @llvm.dbg.value(metadata i32 %27, metadata !788, metadata !DIExpression()), !dbg !790
  %28 = icmp sgt i32 %27, 12
  br i1 %28, label %29, label %30, !dbg !813

29:                                               ; preds = %26, %15, %12, %2
  call void @llvm.dbg.label(metadata !789), !dbg !815
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str.15, i32 noundef %5, ptr noundef nonnull %4), !dbg !816
  br label %30, !dbg !817

30:                                               ; preds = %26, %29
  %31 = phi i32 [ -1, %29 ], [ %27, %26 ], !dbg !790
  ret i32 %31, !dbg !818
}

; Function Attrs: nounwind uwtable
define ptr @alloc_compressor(i32 noundef %0) local_unnamed_addr #3 !dbg !819 {
  tail call void @llvm.dbg.value(metadata i32 %0, metadata !826, metadata !DIExpression()), !dbg !828
  %2 = tail call ptr @libdeflate_alloc_compressor(i32 noundef %0) #19, !dbg !829
  tail call void @llvm.dbg.value(metadata ptr %2, metadata !827, metadata !DIExpression()), !dbg !828
  %3 = icmp eq ptr %2, null, !dbg !830
  br i1 %3, label %4, label %5, !dbg !832

4:                                                ; preds = %1
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.16, i32 noundef %0), !dbg !833
  br label %5, !dbg !835

5:                                                ; preds = %4, %1
  ret ptr %2, !dbg !836
}

declare !dbg !837 ptr @libdeflate_alloc_compressor(i32 noundef) local_unnamed_addr #12

; Function Attrs: nounwind uwtable
define ptr @alloc_decompressor() local_unnamed_addr #3 !dbg !838 {
  %1 = tail call ptr @libdeflate_alloc_decompressor() #19, !dbg !845
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !844, metadata !DIExpression()), !dbg !846
  %2 = icmp eq ptr %1, null, !dbg !847
  br i1 %2, label %3, label %4, !dbg !849

3:                                                ; preds = %0
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.17), !dbg !850
  br label %4, !dbg !850

4:                                                ; preds = %3, %0
  ret ptr %1, !dbg !851
}

declare !dbg !852 ptr @libdeflate_alloc_decompressor() local_unnamed_addr #12

; Function Attrs: nofree nounwind
declare !dbg !853 noundef i32 @vfprintf(ptr nocapture noundef, ptr nocapture noundef readonly, ptr noundef) local_unnamed_addr #11

; Function Attrs: nounwind
declare !dbg !856 ptr @strerror(i32 noundef) local_unnamed_addr #10

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare !dbg !860 ptr @strrchr(ptr noundef, i32 noundef) local_unnamed_addr #13

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare !dbg !863 i64 @strlen(ptr nocapture noundef) local_unnamed_addr #13

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #14

; Function Attrs: nofree nounwind
declare !dbg !866 noundef i32 @getc(ptr nocapture noundef) local_unnamed_addr #11

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare !dbg !869 noalias noundef ptr @realloc(ptr allocptr nocapture noundef, i64 noundef) local_unnamed_addr #15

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
!167 = !DILocation(line: 0, scope: !168, inlinedAt: !154)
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
!189 = !DILocation(line: 0, scope: !168, inlinedAt: !182)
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
!220 = !DILocation(line: 0, scope: !168, inlinedAt: !213)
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
!329 = !DILocation(line: 193, column: 8, scope: !273)
!330 = !DILocation(line: 193, column: 13, scope: !273)
!331 = !DILocation(line: 194, column: 6, scope: !273)
!332 = !DILocation(line: 167, column: 12, scope: !309, inlinedAt: !316)
!333 = !{!158, !158, i64 0}
!334 = !DILocation(line: 168, column: 11, scope: !309, inlinedAt: !316)
!335 = !DILocation(line: 168, column: 2, scope: !309, inlinedAt: !316)
!336 = !DILocation(line: 169, column: 2, scope: !309, inlinedAt: !316)
!337 = !DILocation(line: 169, column: 18, scope: !309, inlinedAt: !316)
!338 = !DILocation(line: 170, column: 2, scope: !309, inlinedAt: !316)
!339 = !DILocation(line: 170, column: 22, scope: !309, inlinedAt: !316)
!340 = !DILocation(line: 197, column: 69, scope: !273)
!341 = !DILocation(line: 197, column: 13, scope: !273)
!342 = !DILocation(line: 197, column: 11, scope: !273)
!343 = !DILocation(line: 199, column: 15, scope: !344)
!344 = distinct !DILexicalBlock(scope: !273, file: !9, line: 199, column: 6)
!345 = !DILocation(line: 199, column: 6, scope: !273)
!346 = !DILocation(line: 200, column: 51, scope: !347)
!347 = distinct !DILexicalBlock(scope: !344, file: !9, line: 199, column: 20)
!348 = !DILocation(line: 200, column: 3, scope: !347)
!349 = !DILocation(line: 201, column: 14, scope: !347)
!350 = !DILocation(line: 201, column: 3, scope: !347)
!351 = !DILocation(line: 202, column: 3, scope: !347)
!352 = !DILocation(line: 210, column: 1, scope: !273)
!353 = !DISubprogram(name: "open", linkageName: "open64", scope: !354, file: !354, line: 212, type: !355, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!354 = !DIFile(filename: "/usr/include/fcntl.h", directory: "", checksumkind: CSK_MD5, checksum: "aa7b606679f16283f5b29fcd37124425")
!355 = !DISubroutineType(types: !356)
!356 = !{!152, !92, !152, null}
!357 = !DISubprogram(name: "free", scope: !249, file: !249, line: 687, type: !358, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!358 = !DISubroutineType(types: !359)
!359 = !{null, !5}
!360 = distinct !DISubprogram(name: "xopen_for_write", scope: !9, file: !9, line: 214, type: !274, scopeLine: 215, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !361)
!361 = !{!362, !363, !364, !365, !366, !367}
!362 = !DILocalVariable(name: "path", arg: 1, scope: !360, file: !9, line: 214, type: !92)
!363 = !DILocalVariable(name: "overwrite", arg: 2, scope: !360, file: !9, line: 214, type: !114)
!364 = !DILocalVariable(name: "strm", arg: 3, scope: !360, file: !9, line: 214, type: !276)
!365 = !DILocalVariable(name: "ret", scope: !360, file: !9, line: 216, type: !152)
!366 = !DILabel(scope: !360, name: "retry", file: !9, line: 236)
!367 = !DILabel(scope: !360, name: "err", file: !9, line: 268)
!368 = !DILocation(line: 0, scope: !360)
!369 = !DILocation(line: 218, column: 8, scope: !360)
!370 = !DILocation(line: 221, column: 11, scope: !371)
!371 = distinct !DILexicalBlock(scope: !360, file: !9, line: 221, column: 6)
!372 = !DILocation(line: 219, column: 17, scope: !360)
!373 = !DILocation(line: 221, column: 6, scope: !360)
!374 = !DILocation(line: 222, column: 28, scope: !375)
!375 = distinct !DILexicalBlock(scope: !371, file: !9, line: 221, column: 20)
!376 = !DILocation(line: 223, column: 9, scope: !375)
!377 = !DILocation(line: 223, column: 14, scope: !375)
!378 = !DILocation(line: 224, column: 12, scope: !375)
!379 = !DILocation(line: 228, column: 3, scope: !375)
!380 = !DILocation(line: 231, column: 27, scope: !360)
!381 = !DILocation(line: 0, scope: !309, inlinedAt: !382)
!382 = distinct !DILocation(line: 233, column: 15, scope: !360)
!383 = !DILocation(line: 161, column: 15, scope: !309, inlinedAt: !382)
!384 = !DILocation(line: 164, column: 32, scope: !309, inlinedAt: !382)
!385 = !DILocation(line: 0, scope: !227, inlinedAt: !386)
!386 = distinct !DILocation(line: 164, column: 11, scope: !309, inlinedAt: !382)
!387 = !DILocation(line: 117, column: 12, scope: !227, inlinedAt: !386)
!388 = !DILocation(line: 118, column: 8, scope: !239, inlinedAt: !386)
!389 = !DILocation(line: 118, column: 16, scope: !239, inlinedAt: !386)
!390 = !DILocation(line: 119, column: 7, scope: !239, inlinedAt: !386)
!391 = !DILocation(line: 119, column: 3, scope: !239, inlinedAt: !386)
!392 = !DILocation(line: 120, column: 8, scope: !244, inlinedAt: !386)
!393 = !DILocation(line: 120, column: 6, scope: !227, inlinedAt: !386)
!394 = !DILocation(line: 121, column: 3, scope: !244, inlinedAt: !386)
!395 = !DILocation(line: 233, column: 8, scope: !360)
!396 = !DILocation(line: 233, column: 13, scope: !360)
!397 = !DILocation(line: 234, column: 6, scope: !360)
!398 = !DILocation(line: 167, column: 12, scope: !309, inlinedAt: !382)
!399 = !DILocation(line: 168, column: 11, scope: !309, inlinedAt: !382)
!400 = !DILocation(line: 168, column: 2, scope: !309, inlinedAt: !382)
!401 = !DILocation(line: 169, column: 2, scope: !309, inlinedAt: !382)
!402 = !DILocation(line: 169, column: 18, scope: !309, inlinedAt: !382)
!403 = !DILocation(line: 170, column: 2, scope: !309, inlinedAt: !382)
!404 = !DILocation(line: 170, column: 22, scope: !309, inlinedAt: !382)
!405 = !DILocation(line: 244, column: 7, scope: !406)
!406 = distinct !DILexicalBlock(scope: !407, file: !9, line: 239, column: 20)
!407 = distinct !DILexicalBlock(scope: !360, file: !9, line: 239, column: 6)
!408 = !DILocation(line: 236, column: 1, scope: !360)
!409 = !DILocation(line: 237, column: 13, scope: !360)
!410 = !DILocation(line: 237, column: 11, scope: !360)
!411 = !DILocation(line: 239, column: 15, scope: !407)
!412 = !DILocation(line: 239, column: 6, scope: !360)
!413 = !DILocation(line: 240, column: 7, scope: !414)
!414 = distinct !DILexicalBlock(scope: !406, file: !9, line: 240, column: 7)
!415 = !DILocation(line: 240, column: 13, scope: !414)
!416 = !DILocation(line: 240, column: 7, scope: !406)
!417 = !DILocation(line: 259, column: 7, scope: !418)
!418 = distinct !DILexicalBlock(scope: !406, file: !9, line: 259, column: 7)
!419 = !DILocation(line: 259, column: 21, scope: !418)
!420 = !DILocation(line: 259, column: 7, scope: !406)
!421 = !DILocation(line: 241, column: 52, scope: !422)
!422 = distinct !DILexicalBlock(scope: !414, file: !9, line: 240, column: 24)
!423 = !DILocation(line: 241, column: 4, scope: !422)
!424 = !DILocation(line: 242, column: 4, scope: !422)
!425 = !DILocation(line: 245, column: 9, scope: !426)
!426 = distinct !DILexicalBlock(scope: !427, file: !9, line: 245, column: 8)
!427 = distinct !DILexicalBlock(scope: !428, file: !9, line: 244, column: 19)
!428 = distinct !DILexicalBlock(scope: !406, file: !9, line: 244, column: 7)
!429 = !DILocation(line: 245, column: 31, scope: !426)
!430 = !DILocation(line: 245, column: 35, scope: !426)
!431 = !DILocation(line: 245, column: 8, scope: !427)
!432 = !DILocation(line: 247, column: 16, scope: !433)
!433 = distinct !DILexicalBlock(scope: !426, file: !9, line: 245, column: 57)
!434 = !DILocation(line: 246, column: 5, scope: !433)
!435 = !DILocation(line: 249, column: 5, scope: !433)
!436 = !DILocation(line: 251, column: 12, scope: !427)
!437 = !DILocation(line: 253, column: 5, scope: !427)
!438 = !DILocation(line: 253, column: 33, scope: !427)
!439 = !DILocation(line: 251, column: 4, scope: !427)
!440 = !DILocation(line: 49, column: 16, scope: !441, inlinedAt: !445)
!441 = distinct !DISubprogram(name: "getchar", scope: !442, file: !442, line: 47, type: !443, scopeLine: 48, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2)
!442 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/stdio.h", directory: "", checksumkind: CSK_MD5, checksum: "482f6cda8975d1ad2408a10cdc1e14ac")
!443 = !DISubroutineType(types: !444)
!444 = !{!152}
!445 = distinct !DILocation(line: 254, column: 8, scope: !446)
!446 = distinct !DILexicalBlock(scope: !427, file: !9, line: 254, column: 8)
!447 = !DILocation(line: 49, column: 10, scope: !441, inlinedAt: !445)
!448 = !DILocation(line: 254, column: 18, scope: !446)
!449 = !DILocation(line: 254, column: 8, scope: !427)
!450 = !DILocation(line: 255, column: 5, scope: !451)
!451 = distinct !DILexicalBlock(scope: !446, file: !9, line: 254, column: 26)
!452 = !DILocation(line: 256, column: 5, scope: !451)
!453 = !DILocation(line: 260, column: 44, scope: !454)
!454 = distinct !DILexicalBlock(scope: !418, file: !9, line: 259, column: 27)
!455 = !DILocation(line: 260, column: 4, scope: !454)
!456 = !DILocation(line: 261, column: 4, scope: !454)
!457 = !DILocation(line: 268, column: 1, scope: !360)
!458 = !DILocation(line: 269, column: 13, scope: !360)
!459 = !DILocation(line: 269, column: 2, scope: !360)
!460 = !DILocation(line: 270, column: 2, scope: !360)
!461 = !DILocation(line: 271, column: 1, scope: !360)
!462 = !DISubprogram(name: "__errno_location", scope: !463, file: !463, line: 37, type: !464, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!463 = !DIFile(filename: "/usr/include/errno.h", directory: "", checksumkind: CSK_MD5, checksum: "047d5cf117ed2ec1460c1b2e072a4e50")
!464 = !DISubroutineType(types: !465)
!465 = !{!466}
!466 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !152, size: 64)
!467 = !DISubprogram(name: "isatty", scope: !468, file: !468, line: 809, type: !469, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!468 = !DIFile(filename: "/usr/include/unistd.h", directory: "", checksumkind: CSK_MD5, checksum: "877e832a8bb8424f9180387a13787475")
!469 = !DISubroutineType(types: !470)
!470 = !{!152, !152}
!471 = !DISubprogram(name: "fprintf", scope: !472, file: !472, line: 357, type: !473, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!472 = !DIFile(filename: "/usr/include/stdio.h", directory: "", checksumkind: CSK_MD5, checksum: "1e435c46987a169d9f9186f63a512303")
!473 = !DISubroutineType(types: !474)
!474 = !{!152, !475, !526, null}
!475 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !476)
!476 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !477, size: 64)
!477 = !DIDerivedType(tag: DW_TAG_typedef, name: "FILE", file: !478, line: 7, baseType: !479)
!478 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/types/FILE.h", directory: "", checksumkind: CSK_MD5, checksum: "571f9fb6223c42439075fdde11a0de5d")
!479 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_IO_FILE", file: !480, line: 49, size: 1728, elements: !481)
!480 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/types/struct_FILE.h", directory: "", checksumkind: CSK_MD5, checksum: "7a6d4a00a37ee6b9a40cd04bd01f5d00")
!481 = !{!482, !483, !484, !485, !486, !487, !488, !489, !490, !491, !492, !493, !494, !497, !499, !500, !501, !505, !507, !509, !510, !513, !515, !518, !521, !522, !523, !524, !525}
!482 = !DIDerivedType(tag: DW_TAG_member, name: "_flags", scope: !479, file: !480, line: 51, baseType: !152, size: 32)
!483 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_read_ptr", scope: !479, file: !480, line: 54, baseType: !254, size: 64, offset: 64)
!484 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_read_end", scope: !479, file: !480, line: 55, baseType: !254, size: 64, offset: 128)
!485 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_read_base", scope: !479, file: !480, line: 56, baseType: !254, size: 64, offset: 192)
!486 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_write_base", scope: !479, file: !480, line: 57, baseType: !254, size: 64, offset: 256)
!487 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_write_ptr", scope: !479, file: !480, line: 58, baseType: !254, size: 64, offset: 320)
!488 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_write_end", scope: !479, file: !480, line: 59, baseType: !254, size: 64, offset: 384)
!489 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_buf_base", scope: !479, file: !480, line: 60, baseType: !254, size: 64, offset: 448)
!490 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_buf_end", scope: !479, file: !480, line: 61, baseType: !254, size: 64, offset: 512)
!491 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_save_base", scope: !479, file: !480, line: 64, baseType: !254, size: 64, offset: 576)
!492 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_backup_base", scope: !479, file: !480, line: 65, baseType: !254, size: 64, offset: 640)
!493 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_save_end", scope: !479, file: !480, line: 66, baseType: !254, size: 64, offset: 704)
!494 = !DIDerivedType(tag: DW_TAG_member, name: "_markers", scope: !479, file: !480, line: 68, baseType: !495, size: 64, offset: 768)
!495 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !496, size: 64)
!496 = !DICompositeType(tag: DW_TAG_structure_type, name: "_IO_marker", file: !480, line: 36, flags: DIFlagFwdDecl)
!497 = !DIDerivedType(tag: DW_TAG_member, name: "_chain", scope: !479, file: !480, line: 70, baseType: !498, size: 64, offset: 832)
!498 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !479, size: 64)
!499 = !DIDerivedType(tag: DW_TAG_member, name: "_fileno", scope: !479, file: !480, line: 72, baseType: !152, size: 32, offset: 896)
!500 = !DIDerivedType(tag: DW_TAG_member, name: "_flags2", scope: !479, file: !480, line: 73, baseType: !152, size: 32, offset: 928)
!501 = !DIDerivedType(tag: DW_TAG_member, name: "_old_offset", scope: !479, file: !480, line: 74, baseType: !502, size: 64, offset: 960)
!502 = !DIDerivedType(tag: DW_TAG_typedef, name: "__off_t", file: !503, line: 152, baseType: !504)
!503 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "e1865d9fe29fe1b5ced550b7ba458f9e")
!504 = !DIBasicType(name: "long", size: 64, encoding: DW_ATE_signed)
!505 = !DIDerivedType(tag: DW_TAG_member, name: "_cur_column", scope: !479, file: !480, line: 77, baseType: !506, size: 16, offset: 1024)
!506 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!507 = !DIDerivedType(tag: DW_TAG_member, name: "_vtable_offset", scope: !479, file: !480, line: 78, baseType: !508, size: 8, offset: 1040)
!508 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!509 = !DIDerivedType(tag: DW_TAG_member, name: "_shortbuf", scope: !479, file: !480, line: 79, baseType: !72, size: 8, offset: 1048)
!510 = !DIDerivedType(tag: DW_TAG_member, name: "_lock", scope: !479, file: !480, line: 81, baseType: !511, size: 64, offset: 1088)
!511 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !512, size: 64)
!512 = !DIDerivedType(tag: DW_TAG_typedef, name: "_IO_lock_t", file: !480, line: 43, baseType: null)
!513 = !DIDerivedType(tag: DW_TAG_member, name: "_offset", scope: !479, file: !480, line: 89, baseType: !514, size: 64, offset: 1152)
!514 = !DIDerivedType(tag: DW_TAG_typedef, name: "__off64_t", file: !503, line: 153, baseType: !504)
!515 = !DIDerivedType(tag: DW_TAG_member, name: "_codecvt", scope: !479, file: !480, line: 91, baseType: !516, size: 64, offset: 1216)
!516 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !517, size: 64)
!517 = !DICompositeType(tag: DW_TAG_structure_type, name: "_IO_codecvt", file: !480, line: 37, flags: DIFlagFwdDecl)
!518 = !DIDerivedType(tag: DW_TAG_member, name: "_wide_data", scope: !479, file: !480, line: 92, baseType: !519, size: 64, offset: 1280)
!519 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !520, size: 64)
!520 = !DICompositeType(tag: DW_TAG_structure_type, name: "_IO_wide_data", file: !480, line: 38, flags: DIFlagFwdDecl)
!521 = !DIDerivedType(tag: DW_TAG_member, name: "_freeres_list", scope: !479, file: !480, line: 93, baseType: !498, size: 64, offset: 1344)
!522 = !DIDerivedType(tag: DW_TAG_member, name: "_freeres_buf", scope: !479, file: !480, line: 94, baseType: !5, size: 64, offset: 1408)
!523 = !DIDerivedType(tag: DW_TAG_member, name: "__pad5", scope: !479, file: !480, line: 95, baseType: !230, size: 64, offset: 1472)
!524 = !DIDerivedType(tag: DW_TAG_member, name: "_mode", scope: !479, file: !480, line: 96, baseType: !152, size: 32, offset: 1536)
!525 = !DIDerivedType(tag: DW_TAG_member, name: "_unused2", scope: !479, file: !480, line: 98, baseType: !48, size: 160, offset: 1568)
!526 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !92)
!527 = !DISubprogram(name: "unlink", scope: !468, file: !468, line: 858, type: !528, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!528 = !DISubroutineType(types: !529)
!529 = !{!152, !92}
!530 = distinct !DISubprogram(name: "map_file_contents", scope: !9, file: !9, line: 319, type: !531, scopeLine: 320, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !538)
!531 = !DISubroutineType(types: !532)
!532 = !{!152, !276, !533}
!533 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !534, line: 54, baseType: !535)
!534 = !DIFile(filename: "programs/../common/common_defs.h", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-a95k3b19/src", checksumkind: CSK_MD5, checksum: "8fb9924cfb41ec198685f08ad8d0a8eb")
!535 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint64_t", file: !536, line: 27, baseType: !537)
!536 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "256fcabbefa27ca8cf5e6d37525e6e16")
!537 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint64_t", file: !503, line: 45, baseType: !232)
!538 = !{!539, !540}
!539 = !DILocalVariable(name: "strm", arg: 1, scope: !530, file: !9, line: 319, type: !276)
!540 = !DILocalVariable(name: "size", arg: 2, scope: !530, file: !9, line: 319, type: !533)
!541 = !DILocation(line: 0, scope: !530)
!542 = !DILocation(line: 321, column: 11, scope: !543)
!543 = distinct !DILexicalBlock(scope: !530, file: !9, line: 321, column: 6)
!544 = !DILocation(line: 321, column: 6, scope: !530)
!545 = !DILocation(line: 322, column: 10, scope: !543)
!546 = !DILocation(line: 322, column: 3, scope: !543)
!547 = !DILocation(line: 351, column: 65, scope: !530)
!548 = !DILocation(line: 351, column: 19, scope: !530)
!549 = !DILocation(line: 351, column: 8, scope: !530)
!550 = !DILocation(line: 351, column: 17, scope: !530)
!551 = !{!299, !162, i64 32}
!552 = !DILocation(line: 352, column: 21, scope: !553)
!553 = distinct !DILexicalBlock(scope: !530, file: !9, line: 352, column: 6)
!554 = !DILocation(line: 352, column: 6, scope: !530)
!555 = !DILocation(line: 353, column: 18, scope: !556)
!556 = distinct !DILexicalBlock(scope: !553, file: !9, line: 352, column: 36)
!557 = !DILocation(line: 354, column: 7, scope: !558)
!558 = distinct !DILexicalBlock(scope: !556, file: !9, line: 354, column: 7)
!559 = !DILocation(line: 354, column: 7, scope: !556)
!560 = !DILocation(line: 355, column: 11, scope: !558)
!561 = !DILocation(line: 355, column: 4, scope: !558)
!562 = !DILocation(line: 358, column: 25, scope: !563)
!563 = distinct !DILexicalBlock(scope: !564, file: !9, line: 356, column: 24)
!564 = distinct !DILexicalBlock(scope: !556, file: !9, line: 356, column: 7)
!565 = !DILocation(line: 357, column: 4, scope: !563)
!566 = !DILocation(line: 359, column: 3, scope: !563)
!567 = !DILocation(line: 361, column: 13, scope: !568)
!568 = distinct !DILexicalBlock(scope: !564, file: !9, line: 359, column: 10)
!569 = !DILocation(line: 360, column: 4, scope: !568)
!570 = !DILocation(line: 369, column: 8, scope: !530)
!571 = !DILocation(line: 369, column: 19, scope: !530)
!572 = !{!299, !162, i64 24}
!573 = !DILocation(line: 372, column: 8, scope: !530)
!574 = !DILocation(line: 372, column: 18, scope: !530)
!575 = !{!299, !300, i64 40}
!576 = !DILocation(line: 373, column: 2, scope: !530)
!577 = !DILocation(line: 374, column: 1, scope: !530)
!578 = distinct !DISubprogram(name: "read_full_contents", scope: !9, file: !9, line: 275, type: !579, scopeLine: 276, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !581)
!579 = !DISubroutineType(types: !580)
!580 = !{!152, !276}
!581 = !{!582, !583, !584, !585, !586, !587, !591, !592}
!582 = !DILocalVariable(name: "strm", arg: 1, scope: !578, file: !9, line: 275, type: !276)
!583 = !DILocalVariable(name: "filled", scope: !578, file: !9, line: 277, type: !230)
!584 = !DILocalVariable(name: "capacity", scope: !578, file: !9, line: 278, type: !230)
!585 = !DILocalVariable(name: "buf", scope: !578, file: !9, line: 279, type: !254)
!586 = !DILocalVariable(name: "ret", scope: !578, file: !9, line: 280, type: !152)
!587 = !DILocalVariable(name: "newbuf", scope: !588, file: !9, line: 287, type: !254)
!588 = distinct !DILexicalBlock(scope: !589, file: !9, line: 286, column: 27)
!589 = distinct !DILexicalBlock(scope: !590, file: !9, line: 286, column: 7)
!590 = distinct !DILexicalBlock(scope: !578, file: !9, line: 285, column: 5)
!591 = !DILabel(scope: !578, name: "err", file: !9, line: 307)
!592 = !DILabel(scope: !578, name: "oom", file: !9, line: 310)
!593 = !DILocation(line: 0, scope: !578)
!594 = !DILocation(line: 0, scope: !227, inlinedAt: !595)
!595 = distinct !DILocation(line: 282, column: 8, scope: !578)
!596 = !DILocation(line: 117, column: 12, scope: !227, inlinedAt: !595)
!597 = !DILocation(line: 120, column: 8, scope: !244, inlinedAt: !595)
!598 = !DILocation(line: 120, column: 6, scope: !227, inlinedAt: !595)
!599 = !DILocation(line: 121, column: 3, scope: !244, inlinedAt: !595)
!600 = !DILocation(line: 283, column: 6, scope: !578)
!601 = !DILocation(line: 278, column: 9, scope: !578)
!602 = !DILocation(line: 282, column: 6, scope: !578)
!603 = !DILocation(line: 286, column: 14, scope: !589)
!604 = !DILocation(line: 286, column: 7, scope: !590)
!605 = !DILocation(line: 289, column: 17, scope: !606)
!606 = distinct !DILexicalBlock(scope: !588, file: !9, line: 289, column: 8)
!607 = !DILocation(line: 289, column: 8, scope: !588)
!608 = !DILocation(line: 291, column: 13, scope: !588)
!609 = !DILocation(line: 292, column: 13, scope: !588)
!610 = !DILocation(line: 0, scope: !588)
!611 = !DILocation(line: 293, column: 15, scope: !612)
!612 = distinct !DILexicalBlock(scope: !588, file: !9, line: 293, column: 8)
!613 = !DILocation(line: 0, scope: !589)
!614 = !DILocation(line: 297, column: 44, scope: !590)
!615 = !DILocalVariable(name: "strm", arg: 1, scope: !616, file: !9, line: 381, type: !276)
!616 = distinct !DISubprogram(name: "xread", scope: !9, file: !9, line: 381, type: !617, scopeLine: 382, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !621)
!617 = !DISubroutineType(types: !618)
!618 = !{!619, !276, !5, !230}
!619 = !DIDerivedType(tag: DW_TAG_typedef, name: "ssize_t", file: !472, line: 78, baseType: !620)
!620 = !DIDerivedType(tag: DW_TAG_typedef, name: "__ssize_t", file: !503, line: 194, baseType: !504)
!621 = !{!615, !622, !623, !624, !625, !626}
!622 = !DILocalVariable(name: "buf", arg: 2, scope: !616, file: !9, line: 381, type: !5)
!623 = !DILocalVariable(name: "count", arg: 3, scope: !616, file: !9, line: 381, type: !230)
!624 = !DILocalVariable(name: "p", scope: !616, file: !9, line: 383, type: !254)
!625 = !DILocalVariable(name: "orig_count", scope: !616, file: !9, line: 384, type: !230)
!626 = !DILocalVariable(name: "res", scope: !627, file: !9, line: 387, type: !619)
!627 = distinct !DILexicalBlock(scope: !616, file: !9, line: 386, column: 21)
!628 = !DILocation(line: 0, scope: !616, inlinedAt: !629)
!629 = distinct !DILocation(line: 297, column: 9, scope: !590)
!630 = !DILocation(line: 386, column: 15, scope: !616, inlinedAt: !629)
!631 = !DILocation(line: 386, column: 2, scope: !616, inlinedAt: !629)
!632 = !DILocation(line: 297, column: 22, scope: !590)
!633 = !DILocation(line: 388, column: 7, scope: !627, inlinedAt: !629)
!634 = !DILocation(line: 387, column: 28, scope: !627, inlinedAt: !629)
!635 = !DILocation(line: 387, column: 35, scope: !627, inlinedAt: !629)
!636 = !DILocation(line: 387, column: 17, scope: !627, inlinedAt: !629)
!637 = !DILocation(line: 0, scope: !627, inlinedAt: !629)
!638 = !DILocation(line: 388, column: 11, scope: !639, inlinedAt: !629)
!639 = distinct !DILexicalBlock(scope: !627, file: !9, line: 388, column: 7)
!640 = !DILocation(line: 390, column: 11, scope: !641, inlinedAt: !629)
!641 = distinct !DILexicalBlock(scope: !627, file: !9, line: 390, column: 7)
!642 = !DILocation(line: 390, column: 7, scope: !627, inlinedAt: !629)
!643 = !DILocation(line: 391, column: 8, scope: !644, inlinedAt: !629)
!644 = distinct !DILexicalBlock(scope: !645, file: !9, line: 391, column: 8)
!645 = distinct !DILexicalBlock(scope: !641, file: !9, line: 390, column: 16)
!646 = !DILocation(line: 391, column: 24, scope: !644, inlinedAt: !629)
!647 = distinct !{!647, !631, !648}
!648 = !DILocation(line: 398, column: 2, scope: !616, inlinedAt: !629)
!649 = !DILocation(line: 393, column: 46, scope: !645, inlinedAt: !629)
!650 = !DILocation(line: 393, column: 4, scope: !645, inlinedAt: !629)
!651 = !DILocation(line: 298, column: 7, scope: !590)
!652 = !DILocation(line: 396, column: 5, scope: !627, inlinedAt: !629)
!653 = !DILocation(line: 397, column: 9, scope: !627, inlinedAt: !629)
!654 = !DILocation(line: 399, column: 20, scope: !616, inlinedAt: !629)
!655 = !DILocation(line: 297, column: 9, scope: !590)
!656 = !DILocation(line: 298, column: 11, scope: !657)
!657 = distinct !DILexicalBlock(scope: !590, file: !9, line: 298, column: 7)
!658 = !DILocation(line: 300, column: 10, scope: !590)
!659 = !DILocation(line: 301, column: 15, scope: !578)
!660 = !DILocation(line: 301, column: 2, scope: !590)
!661 = distinct !{!661, !662, !663}
!662 = !DILocation(line: 285, column: 2, scope: !578)
!663 = !DILocation(line: 301, column: 19, scope: !578)
!664 = !DILocation(line: 303, column: 8, scope: !578)
!665 = !DILocation(line: 303, column: 17, scope: !578)
!666 = !DILocation(line: 304, column: 8, scope: !578)
!667 = !DILocation(line: 304, column: 18, scope: !578)
!668 = !DILocation(line: 305, column: 2, scope: !578)
!669 = !DILocation(line: 307, column: 1, scope: !578)
!670 = !DILocation(line: 308, column: 2, scope: !578)
!671 = !DILocation(line: 309, column: 2, scope: !578)
!672 = !DILocation(line: 310, column: 1, scope: !578)
!673 = !DILocation(line: 312, column: 54, scope: !578)
!674 = !DILocation(line: 311, column: 2, scope: !578)
!675 = !DILocation(line: 314, column: 2, scope: !578)
!676 = !DILocation(line: 315, column: 1, scope: !578)
!677 = !DISubprogram(name: "mmap", linkageName: "mmap64", scope: !678, file: !678, line: 61, type: !679, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!678 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/sys/mman.h", directory: "", checksumkind: CSK_MD5, checksum: "64e45994f192915f7be4ea1b04420e3e")
!679 = !DISubroutineType(types: !680)
!680 = !{!5, !5, !230, !152, !152, !152, !514}
!681 = !DILocation(line: 0, scope: !616)
!682 = !DILocation(line: 386, column: 15, scope: !616)
!683 = !DILocation(line: 386, column: 2, scope: !616)
!684 = !DILocation(line: 387, column: 28, scope: !627)
!685 = !DILocation(line: 387, column: 35, scope: !627)
!686 = !DILocation(line: 387, column: 17, scope: !627)
!687 = !DILocation(line: 0, scope: !627)
!688 = !DILocation(line: 388, column: 11, scope: !639)
!689 = !DILocation(line: 388, column: 7, scope: !627)
!690 = !DILocation(line: 390, column: 11, scope: !641)
!691 = !DILocation(line: 390, column: 7, scope: !627)
!692 = !DILocation(line: 391, column: 8, scope: !644)
!693 = !DILocation(line: 391, column: 24, scope: !644)
!694 = distinct !{!694, !683, !695}
!695 = !DILocation(line: 398, column: 2, scope: !616)
!696 = !DILocation(line: 393, column: 46, scope: !645)
!697 = !DILocation(line: 393, column: 4, scope: !645)
!698 = !DILocation(line: 396, column: 5, scope: !627)
!699 = !DILocation(line: 397, column: 9, scope: !627)
!700 = !DILocation(line: 399, column: 20, scope: !616)
!701 = !DILocation(line: 399, column: 2, scope: !616)
!702 = !DILocation(line: 400, column: 1, scope: !616)
!703 = !DISubprogram(name: "read", scope: !468, file: !468, line: 371, type: !704, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!704 = !DISubroutineType(types: !705)
!705 = !{!619, !152, !5, !230}
!706 = distinct !DISubprogram(name: "full_write", scope: !9, file: !9, line: 404, type: !707, scopeLine: 405, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !711)
!707 = !DISubroutineType(types: !708)
!708 = !{!152, !276, !709, !230}
!709 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !710, size: 64)
!710 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!711 = !{!712, !713, !714, !715, !716}
!712 = !DILocalVariable(name: "strm", arg: 1, scope: !706, file: !9, line: 404, type: !276)
!713 = !DILocalVariable(name: "buf", arg: 2, scope: !706, file: !9, line: 404, type: !709)
!714 = !DILocalVariable(name: "count", arg: 3, scope: !706, file: !9, line: 404, type: !230)
!715 = !DILocalVariable(name: "p", scope: !706, file: !9, line: 406, type: !92)
!716 = !DILocalVariable(name: "res", scope: !717, file: !9, line: 409, type: !619)
!717 = distinct !DILexicalBlock(scope: !706, file: !9, line: 408, column: 21)
!718 = !DILocation(line: 0, scope: !706)
!719 = !DILocation(line: 408, column: 15, scope: !706)
!720 = !DILocation(line: 408, column: 2, scope: !706)
!721 = !DILocation(line: 409, column: 29, scope: !717)
!722 = !DILocation(line: 409, column: 36, scope: !717)
!723 = !DILocation(line: 409, column: 17, scope: !717)
!724 = !DILocation(line: 0, scope: !717)
!725 = !DILocation(line: 410, column: 11, scope: !726)
!726 = distinct !DILexicalBlock(scope: !717, file: !9, line: 410, column: 7)
!727 = !DILocation(line: 410, column: 7, scope: !717)
!728 = !DILocation(line: 411, column: 44, scope: !729)
!729 = distinct !DILexicalBlock(scope: !726, file: !9, line: 410, column: 17)
!730 = !DILocation(line: 411, column: 4, scope: !729)
!731 = !DILocation(line: 414, column: 5, scope: !717)
!732 = !DILocation(line: 415, column: 9, scope: !717)
!733 = distinct !{!733, !720, !734}
!734 = !DILocation(line: 416, column: 2, scope: !706)
!735 = !DILocation(line: 418, column: 1, scope: !706)
!736 = !DISubprogram(name: "write", scope: !468, file: !468, line: 378, type: !737, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!737 = !DISubroutineType(types: !738)
!738 = !{!619, !152, !709, !230}
!739 = distinct !DISubprogram(name: "xclose", scope: !9, file: !9, line: 422, type: !579, scopeLine: 423, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !740)
!740 = !{!741, !742}
!741 = !DILocalVariable(name: "strm", arg: 1, scope: !739, file: !9, line: 422, type: !276)
!742 = !DILocalVariable(name: "ret", scope: !739, file: !9, line: 424, type: !152)
!743 = !DILocation(line: 0, scope: !739)
!744 = !DILocation(line: 426, column: 13, scope: !745)
!745 = distinct !DILexicalBlock(scope: !739, file: !9, line: 426, column: 6)
!746 = !DILocation(line: 426, column: 6, scope: !739)
!747 = !DILocation(line: 427, column: 19, scope: !748)
!748 = distinct !DILexicalBlock(scope: !749, file: !9, line: 427, column: 7)
!749 = distinct !DILexicalBlock(scope: !745, file: !9, line: 426, column: 33)
!750 = !DILocation(line: 427, column: 7, scope: !748)
!751 = !DILocation(line: 427, column: 23, scope: !748)
!752 = !DILocation(line: 427, column: 7, scope: !749)
!753 = !DILocation(line: 428, column: 41, scope: !754)
!754 = distinct !DILexicalBlock(scope: !748, file: !9, line: 427, column: 29)
!755 = !DILocation(line: 428, column: 4, scope: !754)
!756 = !DILocation(line: 430, column: 3, scope: !754)
!757 = !DILocation(line: 431, column: 14, scope: !749)
!758 = !DILocation(line: 431, column: 3, scope: !749)
!759 = !DILocation(line: 432, column: 2, scope: !749)
!760 = !DILocation(line: 434, column: 12, scope: !761)
!761 = distinct !DILexicalBlock(scope: !739, file: !9, line: 434, column: 6)
!762 = !DILocation(line: 434, column: 23, scope: !761)
!763 = !DILocation(line: 0, scope: !761)
!764 = !DILocation(line: 434, column: 6, scope: !739)
!765 = !DILocation(line: 439, column: 32, scope: !766)
!766 = distinct !DILexicalBlock(scope: !761, file: !9, line: 434, column: 32)
!767 = !DILocation(line: 439, column: 3, scope: !766)
!768 = !DILocation(line: 441, column: 20, scope: !766)
!769 = !DILocation(line: 442, column: 2, scope: !766)
!770 = !DILocation(line: 443, column: 3, scope: !771)
!771 = distinct !DILexicalBlock(scope: !761, file: !9, line: 442, column: 9)
!772 = !DILocation(line: 445, column: 8, scope: !739)
!773 = !DILocation(line: 445, column: 17, scope: !739)
!774 = !DILocation(line: 446, column: 11, scope: !739)
!775 = !DILocation(line: 447, column: 8, scope: !739)
!776 = !DILocation(line: 447, column: 13, scope: !739)
!777 = !DILocation(line: 448, column: 2, scope: !739)
!778 = !DISubprogram(name: "close", scope: !468, file: !468, line: 358, type: !469, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!779 = !DISubprogram(name: "munmap", scope: !678, file: !678, line: 76, type: !780, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!780 = !DISubroutineType(types: !781)
!781 = !{!152, !5, !230}
!782 = distinct !DISubprogram(name: "parse_compression_level", scope: !9, file: !9, line: 456, type: !783, scopeLine: 457, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !785)
!783 = !DISubroutineType(types: !784)
!784 = !{!152, !11, !92}
!785 = !{!786, !787, !788, !789}
!786 = !DILocalVariable(name: "opt_char", arg: 1, scope: !782, file: !9, line: 456, type: !11)
!787 = !DILocalVariable(name: "arg", arg: 2, scope: !782, file: !9, line: 456, type: !92)
!788 = !DILocalVariable(name: "level", scope: !782, file: !9, line: 458, type: !152)
!789 = !DILabel(scope: !782, name: "invalid", file: !9, line: 482)
!790 = !DILocation(line: 0, scope: !782)
!791 = !DILocation(line: 460, column: 10, scope: !792)
!792 = distinct !DILexicalBlock(scope: !782, file: !9, line: 460, column: 6)
!793 = !DILocation(line: 460, column: 6, scope: !782)
!794 = !DILocation(line: 463, column: 6, scope: !795)
!795 = distinct !DILexicalBlock(scope: !782, file: !9, line: 463, column: 6)
!796 = !DILocation(line: 463, column: 21, scope: !795)
!797 = !DILocation(line: 465, column: 19, scope: !782)
!798 = !DILocation(line: 467, column: 6, scope: !799)
!799 = distinct !DILexicalBlock(scope: !782, file: !9, line: 467, column: 6)
!800 = !DILocation(line: 467, column: 13, scope: !799)
!801 = !DILocation(line: 467, column: 6, scope: !782)
!802 = !DILocation(line: 468, column: 20, scope: !803)
!803 = distinct !DILexicalBlock(scope: !804, file: !9, line: 468, column: 7)
!804 = distinct !DILexicalBlock(scope: !799, file: !9, line: 467, column: 22)
!805 = !DILocation(line: 470, column: 7, scope: !806)
!806 = distinct !DILexicalBlock(scope: !804, file: !9, line: 470, column: 7)
!807 = !DILocation(line: 470, column: 14, scope: !806)
!808 = !DILocation(line: 470, column: 7, scope: !804)
!809 = !DILocation(line: 474, column: 18, scope: !804)
!810 = !DILocation(line: 474, column: 34, scope: !804)
!811 = !DILocation(line: 474, column: 24, scope: !804)
!812 = !DILocation(line: 475, column: 2, scope: !804)
!813 = !DILocation(line: 477, column: 16, scope: !814)
!814 = distinct !DILexicalBlock(scope: !782, file: !9, line: 477, column: 6)
!815 = !DILocation(line: 482, column: 1, scope: !782)
!816 = !DILocation(line: 483, column: 2, scope: !782)
!817 = !DILocation(line: 485, column: 2, scope: !782)
!818 = !DILocation(line: 486, column: 1, scope: !782)
!819 = distinct !DISubprogram(name: "alloc_compressor", scope: !9, file: !9, line: 490, type: !820, scopeLine: 491, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !825)
!820 = !DISubroutineType(types: !821)
!821 = !{!822, !152}
!822 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !823, size: 64)
!823 = !DICompositeType(tag: DW_TAG_structure_type, name: "libdeflate_compressor", file: !824, line: 58, flags: DIFlagFwdDecl)
!824 = !DIFile(filename: "./libdeflate.h", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-a95k3b19/src", checksumkind: CSK_MD5, checksum: "917b4481da63d094bd99c1935dce8f91")
!825 = !{!826, !827}
!826 = !DILocalVariable(name: "level", arg: 1, scope: !819, file: !9, line: 490, type: !152)
!827 = !DILocalVariable(name: "c", scope: !819, file: !9, line: 492, type: !822)
!828 = !DILocation(line: 0, scope: !819)
!829 = !DILocation(line: 494, column: 6, scope: !819)
!830 = !DILocation(line: 495, column: 8, scope: !831)
!831 = distinct !DILexicalBlock(scope: !819, file: !9, line: 495, column: 6)
!832 = !DILocation(line: 495, column: 6, scope: !819)
!833 = !DILocation(line: 496, column: 3, scope: !834)
!834 = distinct !DILexicalBlock(scope: !831, file: !9, line: 495, column: 17)
!835 = !DILocation(line: 498, column: 2, scope: !834)
!836 = !DILocation(line: 499, column: 2, scope: !819)
!837 = !DISubprogram(name: "libdeflate_alloc_compressor", scope: !824, file: !824, line: 79, type: !820, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!838 = distinct !DISubprogram(name: "alloc_decompressor", scope: !9, file: !9, line: 504, type: !839, scopeLine: 505, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !843)
!839 = !DISubroutineType(types: !840)
!840 = !{!841}
!841 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !842, size: 64)
!842 = !DICompositeType(tag: DW_TAG_structure_type, name: "libdeflate_decompressor", file: !824, line: 170, flags: DIFlagFwdDecl)
!843 = !{!844}
!844 = !DILocalVariable(name: "d", scope: !838, file: !9, line: 506, type: !841)
!845 = !DILocation(line: 508, column: 6, scope: !838)
!846 = !DILocation(line: 0, scope: !838)
!847 = !DILocation(line: 509, column: 8, scope: !848)
!848 = distinct !DILexicalBlock(scope: !838, file: !9, line: 509, column: 6)
!849 = !DILocation(line: 509, column: 6, scope: !838)
!850 = !DILocation(line: 510, column: 3, scope: !848)
!851 = !DILocation(line: 512, column: 2, scope: !838)
!852 = !DISubprogram(name: "libdeflate_alloc_decompressor", scope: !824, file: !824, line: 185, type: !839, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!853 = !DISubprogram(name: "vfprintf", scope: !472, file: !472, line: 372, type: !854, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!854 = !DISubroutineType(types: !855)
!855 = !{!152, !475, !526, !147}
!856 = !DISubprogram(name: "strerror", scope: !857, file: !857, line: 419, type: !858, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!857 = !DIFile(filename: "/usr/include/string.h", directory: "", checksumkind: CSK_MD5, checksum: "165db1185644f68894fa9e0d17055d70")
!858 = !DISubroutineType(types: !859)
!859 = !{!254, !152}
!860 = !DISubprogram(name: "strrchr", scope: !857, file: !857, line: 273, type: !861, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!861 = !DISubroutineType(types: !862)
!862 = !{!254, !92, !152}
!863 = !DISubprogram(name: "strlen", scope: !857, file: !857, line: 407, type: !864, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!864 = !DISubroutineType(types: !865)
!865 = !{!232, !92}
!866 = !DISubprogram(name: "getc", scope: !472, file: !472, line: 576, type: !867, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!867 = !DISubroutineType(types: !868)
!868 = !{!152, !476}
!869 = !DISubprogram(name: "realloc", scope: !249, file: !249, line: 683, type: !870, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!870 = !DISubroutineType(types: !871)
!871 = !{!5, !5, !230}
