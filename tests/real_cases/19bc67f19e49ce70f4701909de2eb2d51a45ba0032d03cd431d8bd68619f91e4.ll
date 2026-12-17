; ModuleID = '/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-6179wmjn/src/programs/prog_util.c'
source_filename = "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-6179wmjn/src/programs/prog_util.c"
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
@.str.21 = private unnamed_addr constant [90 x i8] c"Out of memory!  %s is too large to be processed by this program as currently implemented.\00", align 1, !dbg !112

; Function Attrs: nofree nounwind uwtable
define void @msg(ptr nocapture noundef readonly %0, ...) local_unnamed_addr #0 !dbg !126 {
  %2 = alloca [1 x %struct.__va_list_tag], align 16, !DIAssignID !143
  call void @llvm.dbg.assign(metadata i1 undef, metadata !131, metadata !DIExpression(), metadata !143, metadata ptr %2, metadata !DIExpression()), !dbg !144
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !130, metadata !DIExpression()), !dbg !144
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %2) #20, !dbg !145
  call void @llvm.va_start(ptr nonnull %2), !dbg !146
  call void @llvm.dbg.value(metadata ptr %0, metadata !147, metadata !DIExpression()), !dbg !158
  call void @llvm.dbg.value(metadata i1 false, metadata !154, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !158
  call void @llvm.dbg.value(metadata ptr %2, metadata !155, metadata !DIExpression()), !dbg !158
  %3 = tail call ptr @__errno_location() #21, !dbg !160
  %4 = load i32, ptr %3, align 4, !dbg !160, !tbaa !161
  call void @llvm.dbg.value(metadata i32 %4, metadata !156, metadata !DIExpression()), !dbg !158
  %5 = load ptr, ptr @stderr, align 8, !dbg !165, !tbaa !166
  %6 = load ptr, ptr @program_invocation_name, align 8, !dbg !168, !tbaa !166
  %7 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %5, ptr noundef nonnull @.str.18, ptr noundef %6) #22, !dbg !169
  %8 = load ptr, ptr @stderr, align 8, !dbg !170, !tbaa !166
  %9 = call i32 @vfprintf(ptr noundef %8, ptr noundef %0, ptr noundef nonnull %2) #22, !dbg !171
  %10 = load ptr, ptr @stderr, align 8, !dbg !172, !tbaa !166
  %11 = call i32 @fputc(i32 10, ptr %10), !dbg !174
  store i32 %4, ptr %3, align 4, !dbg !175, !tbaa !161
  call void @llvm.va_end(ptr %2), !dbg !176
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %2) #20, !dbg !177
  ret void, !dbg !177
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
define void @msg_errno(ptr nocapture noundef readonly %0, ...) local_unnamed_addr #3 !dbg !178 {
  %2 = alloca [1 x %struct.__va_list_tag], align 16, !DIAssignID !182
  call void @llvm.dbg.assign(metadata i1 undef, metadata !181, metadata !DIExpression(), metadata !182, metadata ptr %2, metadata !DIExpression()), !dbg !183
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !180, metadata !DIExpression()), !dbg !183
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %2) #20, !dbg !184
  call void @llvm.va_start(ptr nonnull %2), !dbg !185
  call void @llvm.dbg.value(metadata ptr %0, metadata !147, metadata !DIExpression()), !dbg !186
  call void @llvm.dbg.value(metadata i1 true, metadata !154, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !186
  call void @llvm.dbg.value(metadata ptr %2, metadata !155, metadata !DIExpression()), !dbg !186
  %3 = tail call ptr @__errno_location() #21, !dbg !188
  %4 = load i32, ptr %3, align 4, !dbg !188, !tbaa !161
  call void @llvm.dbg.value(metadata i32 %4, metadata !156, metadata !DIExpression()), !dbg !186
  %5 = load ptr, ptr @stderr, align 8, !dbg !189, !tbaa !166
  %6 = load ptr, ptr @program_invocation_name, align 8, !dbg !190, !tbaa !166
  %7 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %5, ptr noundef nonnull @.str.18, ptr noundef %6) #22, !dbg !191
  %8 = load ptr, ptr @stderr, align 8, !dbg !192, !tbaa !166
  %9 = call i32 @vfprintf(ptr noundef %8, ptr noundef %0, ptr noundef nonnull %2) #22, !dbg !193
  %10 = load ptr, ptr @stderr, align 8, !dbg !194, !tbaa !166
  %11 = call ptr @strerror(i32 noundef %4) #20, !dbg !195
  %12 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %10, ptr noundef nonnull @.str.19, ptr noundef %11) #22, !dbg !196
  store i32 %4, ptr %3, align 4, !dbg !197, !tbaa !161
  call void @llvm.va_end(ptr %2), !dbg !198
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %2) #20, !dbg !199
  ret void, !dbg !199
}

; Function Attrs: nofree nounwind uwtable
define noundef ptr @xmalloc(i64 noundef %0) local_unnamed_addr #0 !dbg !200 {
  tail call void @llvm.dbg.value(metadata i64 %0, metadata !206, metadata !DIExpression()), !dbg !208
  %2 = tail call noalias ptr @malloc(i64 noundef %0) #23, !dbg !209
  tail call void @llvm.dbg.value(metadata ptr %2, metadata !207, metadata !DIExpression()), !dbg !208
  %3 = icmp eq ptr %2, null, !dbg !210
  %4 = icmp eq i64 %0, 0
  %5 = and i1 %4, %3, !dbg !212
  br i1 %5, label %6, label %8, !dbg !212

6:                                                ; preds = %1
  %7 = tail call noalias dereferenceable_or_null(1) ptr @malloc(i64 noundef 1) #23, !dbg !213
  tail call void @llvm.dbg.value(metadata ptr %7, metadata !207, metadata !DIExpression()), !dbg !208
  br label %8, !dbg !214

8:                                                ; preds = %6, %1
  %9 = phi ptr [ %7, %6 ], [ %2, %1 ], !dbg !208
  tail call void @llvm.dbg.value(metadata ptr %9, metadata !207, metadata !DIExpression()), !dbg !208
  %10 = icmp eq ptr %9, null, !dbg !215
  br i1 %10, label %11, label %12, !dbg !217

11:                                               ; preds = %8
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str), !dbg !218
  br label %12, !dbg !218

12:                                               ; preds = %11, %8
  ret ptr %9, !dbg !219
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare !dbg !220 noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #4

; Function Attrs: nofree nounwind uwtable
define i64 @timer_ticks() local_unnamed_addr #0 !dbg !222 {
  %1 = alloca %struct.timeval, align 8, !DIAssignID !235
  call void @llvm.dbg.assign(metadata i1 undef, metadata !226, metadata !DIExpression(), metadata !235, metadata ptr %1, metadata !DIExpression()), !dbg !236
  call void @llvm.lifetime.start.p0(i64 16, ptr nonnull %1) #20, !dbg !237
  %2 = call i32 @gettimeofday(ptr noundef nonnull %1, ptr noundef null) #20, !dbg !238
  %3 = load i64, ptr %1, align 8, !dbg !239, !tbaa !240
  %4 = mul i64 %3, 1000000, !dbg !243
  %5 = getelementptr inbounds %struct.timeval, ptr %1, i64 0, i32 1, !dbg !244
  %6 = load i64, ptr %5, align 8, !dbg !244, !tbaa !245
  %7 = add i64 %4, %6, !dbg !246
  call void @llvm.lifetime.end.p0(i64 16, ptr nonnull %1) #20, !dbg !247
  ret i64 %7, !dbg !248
}

; Function Attrs: nofree nounwind
declare !dbg !249 noundef i32 @gettimeofday(ptr nocapture noundef, ptr nocapture noundef) local_unnamed_addr #5

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define noundef i64 @timer_ticks_to_ms(i64 noundef %0) local_unnamed_addr #6 !dbg !256 {
  tail call void @llvm.dbg.value(metadata i64 %0, metadata !260, metadata !DIExpression()), !dbg !261
  %2 = mul i64 %0, 1000, !dbg !262
  %3 = udiv i64 %2, 1000000, !dbg !263
  ret i64 %3, !dbg !264
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define noundef i64 @timer_MB_per_s(i64 noundef %0, i64 noundef %1) local_unnamed_addr #6 !dbg !265 {
  tail call void @llvm.dbg.value(metadata i64 %0, metadata !269, metadata !DIExpression()), !dbg !271
  tail call void @llvm.dbg.value(metadata i64 %1, metadata !270, metadata !DIExpression()), !dbg !271
  %3 = mul i64 %0, 1000000, !dbg !272
  %4 = udiv i64 %3, %1, !dbg !273
  %5 = udiv i64 %4, 1000000, !dbg !274
  ret i64 %5, !dbg !275
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read) uwtable
define ptr @get_filename(ptr noundef readonly %0) local_unnamed_addr #7 !dbg !276 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !280, metadata !DIExpression()), !dbg !282
  %2 = tail call ptr @strrchr(ptr noundef nonnull dereferenceable(1) %0, i32 noundef 47) #24, !dbg !283
  tail call void @llvm.dbg.value(metadata ptr %2, metadata !281, metadata !DIExpression()), !dbg !282
  %3 = icmp eq ptr %2, null, !dbg !284
  %4 = getelementptr inbounds i8, ptr %2, i64 1, !dbg !286
  %5 = select i1 %3, ptr %0, ptr %4, !dbg !286
  ret ptr %5, !dbg !287
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare !dbg !288 ptr @strrchr(ptr noundef, i32 noundef) local_unnamed_addr #8

; Function Attrs: nounwind uwtable
define noundef i32 @xopen_for_read(ptr noundef readonly %0, i1 noundef zeroext %1, ptr nocapture noundef %2) local_unnamed_addr #3 !dbg !293 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !307, metadata !DIExpression()), !dbg !310
  tail call void @llvm.dbg.value(metadata i1 %1, metadata !308, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !310
  tail call void @llvm.dbg.value(metadata ptr %2, metadata !309, metadata !DIExpression()), !dbg !310
  %4 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 3, !dbg !311
  %5 = icmp eq ptr %0, null, !dbg !312
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %4, i8 0, i64 16, i1 false), !dbg !314
  %6 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 2, !dbg !310
  br i1 %5, label %7, label %9, !dbg !315

7:                                                ; preds = %3
  store i8 1, ptr %6, align 8, !dbg !316, !tbaa !318
  %8 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 1, !dbg !321
  store ptr @.str.1, ptr %8, align 8, !dbg !322, !tbaa !323
  store i32 0, ptr %2, align 8, !dbg !324, !tbaa !325
  br label %38, !dbg !326

9:                                                ; preds = %3
  store i8 0, ptr %6, align 8, !dbg !327, !tbaa !318
  call void @llvm.dbg.value(metadata ptr %0, metadata !328, metadata !DIExpression()), !dbg !335
  %10 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #24, !dbg !337
  call void @llvm.dbg.value(metadata i64 %10, metadata !333, metadata !DIExpression()), !dbg !335
  %11 = add i64 %10, 3, !dbg !338
  call void @llvm.dbg.value(metadata i64 %11, metadata !206, metadata !DIExpression()), !dbg !339
  %12 = tail call noalias ptr @malloc(i64 noundef %11) #23, !dbg !341
  call void @llvm.dbg.value(metadata ptr %12, metadata !207, metadata !DIExpression()), !dbg !339
  %13 = icmp eq ptr %12, null, !dbg !342
  %14 = icmp eq i64 %11, 0
  %15 = and i1 %14, %13, !dbg !343
  br i1 %15, label %16, label %18, !dbg !343

16:                                               ; preds = %9
  %17 = tail call noalias dereferenceable_or_null(1) ptr @malloc(i64 noundef 1) #23, !dbg !344
  call void @llvm.dbg.value(metadata ptr %17, metadata !207, metadata !DIExpression()), !dbg !339
  br label %18, !dbg !345

18:                                               ; preds = %16, %9
  %19 = phi ptr [ %17, %16 ], [ %12, %9 ], !dbg !339
  call void @llvm.dbg.value(metadata ptr %19, metadata !207, metadata !DIExpression()), !dbg !339
  %20 = icmp eq ptr %19, null, !dbg !346
  br i1 %20, label %21, label %22, !dbg !347

21:                                               ; preds = %18
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str), !dbg !348
  call void @llvm.dbg.value(metadata ptr %19, metadata !334, metadata !DIExpression()), !dbg !335
  br label %27, !dbg !349

22:                                               ; preds = %18
  call void @llvm.dbg.value(metadata ptr %19, metadata !334, metadata !DIExpression()), !dbg !335
  store i8 34, ptr %19, align 1, !dbg !350, !tbaa !351
  %23 = getelementptr inbounds i8, ptr %19, i64 1, !dbg !352
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %23, ptr nonnull align 1 %0, i64 %10, i1 false), !dbg !353
  %24 = getelementptr i8, ptr %19, i64 %10, !dbg !354
  %25 = getelementptr i8, ptr %24, i64 1, !dbg !354
  store i8 34, ptr %25, align 1, !dbg !355, !tbaa !351
  %26 = getelementptr i8, ptr %24, i64 2, !dbg !356
  store i8 0, ptr %26, align 1, !dbg !357, !tbaa !351
  br label %27, !dbg !358

27:                                               ; preds = %21, %22
  %28 = phi ptr [ %19, %22 ], [ null, %21 ], !dbg !335
  %29 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 1, !dbg !359
  store ptr %28, ptr %29, align 8, !dbg !360, !tbaa !323
  %30 = icmp eq ptr %28, null, !dbg !361
  br i1 %30, label %38, label %31, !dbg !363

31:                                               ; preds = %27
  %32 = select i1 %1, i32 2304, i32 133376, !dbg !364
  %33 = tail call i32 (ptr, i32, ...) @open64(ptr noundef nonnull %0, i32 noundef %32) #20, !dbg !365
  store i32 %33, ptr %2, align 8, !dbg !366, !tbaa !325
  %34 = icmp slt i32 %33, 0, !dbg !367
  br i1 %34, label %35, label %38, !dbg !369

35:                                               ; preds = %31
  %36 = load ptr, ptr %29, align 8, !dbg !370, !tbaa !323
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.2, ptr noundef %36), !dbg !372
  %37 = load ptr, ptr %29, align 8, !dbg !373, !tbaa !323
  tail call void @free(ptr noundef %37) #20, !dbg !374
  br label %38, !dbg !375

38:                                               ; preds = %31, %27, %35, %7
  %39 = phi i32 [ 0, %7 ], [ -1, %35 ], [ -1, %27 ], [ 0, %31 ], !dbg !310
  ret i32 %39, !dbg !376
}

; Function Attrs: nofree
declare !dbg !377 noundef i32 @open64(ptr nocapture noundef readonly, i32 noundef, ...) local_unnamed_addr #9

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare !dbg !381 void @free(ptr allocptr nocapture noundef) local_unnamed_addr #10

; Function Attrs: nounwind uwtable
define noundef i32 @xopen_for_write(ptr noundef readonly %0, i1 noundef zeroext %1, ptr nocapture noundef %2) local_unnamed_addr #3 !dbg !384 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !386, metadata !DIExpression()), !dbg !392
  tail call void @llvm.dbg.value(metadata i1 %1, metadata !387, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !392
  tail call void @llvm.dbg.value(metadata ptr %2, metadata !388, metadata !DIExpression()), !dbg !392
  tail call void @llvm.dbg.value(metadata i32 -1, metadata !389, metadata !DIExpression()), !dbg !392
  %4 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 3, !dbg !393
  %5 = icmp eq ptr %0, null, !dbg !394
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %4, i8 0, i64 16, i1 false), !dbg !396
  %6 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 2, !dbg !392
  br i1 %5, label %7, label %9, !dbg !397

7:                                                ; preds = %3
  store i8 1, ptr %6, align 8, !dbg !398, !tbaa !318
  %8 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 1, !dbg !400
  store ptr @.str.3, ptr %8, align 8, !dbg !401, !tbaa !323
  store i32 1, ptr %2, align 8, !dbg !402, !tbaa !325
  br label %66, !dbg !403

9:                                                ; preds = %3
  store i8 0, ptr %6, align 8, !dbg !404, !tbaa !318
  call void @llvm.dbg.value(metadata ptr %0, metadata !328, metadata !DIExpression()), !dbg !405
  %10 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #24, !dbg !407
  call void @llvm.dbg.value(metadata i64 %10, metadata !333, metadata !DIExpression()), !dbg !405
  %11 = add i64 %10, 3, !dbg !408
  call void @llvm.dbg.value(metadata i64 %11, metadata !206, metadata !DIExpression()), !dbg !409
  %12 = tail call noalias ptr @malloc(i64 noundef %11) #23, !dbg !411
  call void @llvm.dbg.value(metadata ptr %12, metadata !207, metadata !DIExpression()), !dbg !409
  %13 = icmp eq ptr %12, null, !dbg !412
  %14 = icmp eq i64 %11, 0
  %15 = and i1 %14, %13, !dbg !413
  br i1 %15, label %16, label %18, !dbg !413

16:                                               ; preds = %9
  %17 = tail call noalias dereferenceable_or_null(1) ptr @malloc(i64 noundef 1) #23, !dbg !414
  call void @llvm.dbg.value(metadata ptr %17, metadata !207, metadata !DIExpression()), !dbg !409
  br label %18, !dbg !415

18:                                               ; preds = %16, %9
  %19 = phi ptr [ %17, %16 ], [ %12, %9 ], !dbg !409
  call void @llvm.dbg.value(metadata ptr %19, metadata !207, metadata !DIExpression()), !dbg !409
  %20 = icmp eq ptr %19, null, !dbg !416
  br i1 %20, label %21, label %22, !dbg !417

21:                                               ; preds = %18
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str), !dbg !418
  call void @llvm.dbg.value(metadata ptr %19, metadata !334, metadata !DIExpression()), !dbg !405
  br label %27, !dbg !419

22:                                               ; preds = %18
  call void @llvm.dbg.value(metadata ptr %19, metadata !334, metadata !DIExpression()), !dbg !405
  store i8 34, ptr %19, align 1, !dbg !420, !tbaa !351
  %23 = getelementptr inbounds i8, ptr %19, i64 1, !dbg !421
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %23, ptr nonnull align 1 %0, i64 %10, i1 false), !dbg !422
  %24 = getelementptr i8, ptr %19, i64 %10, !dbg !423
  %25 = getelementptr i8, ptr %24, i64 1, !dbg !423
  store i8 34, ptr %25, align 1, !dbg !424, !tbaa !351
  %26 = getelementptr i8, ptr %24, i64 2, !dbg !425
  store i8 0, ptr %26, align 1, !dbg !426, !tbaa !351
  br label %27, !dbg !427

27:                                               ; preds = %21, %22
  %28 = phi ptr [ %19, %22 ], [ null, %21 ], !dbg !405
  %29 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 1, !dbg !428
  store ptr %28, ptr %29, align 8, !dbg !429, !tbaa !323
  %30 = icmp eq ptr %28, null, !dbg !430
  br i1 %30, label %63, label %31, !dbg !432

31:                                               ; preds = %27, %58
  call void @llvm.dbg.label(metadata !390), !dbg !433
  %32 = tail call i32 (ptr, i32, ...) @open64(ptr noundef nonnull %0, i32 noundef 131265, i32 noundef 420) #20, !dbg !434
  store i32 %32, ptr %2, align 8, !dbg !435, !tbaa !325
  %33 = icmp slt i32 %32, 0, !dbg !436
  br i1 %33, label %34, label %66, !dbg !438

34:                                               ; preds = %31
  %35 = tail call ptr @__errno_location() #21, !dbg !439
  %36 = load i32, ptr %35, align 4, !dbg !439, !tbaa !161
  %37 = icmp eq i32 %36, 17, !dbg !442
  br i1 %37, label %40, label %38, !dbg !443

38:                                               ; preds = %34
  %39 = load ptr, ptr %29, align 8, !dbg !444, !tbaa !323
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.4, ptr noundef %39), !dbg !446
  br label %63, !dbg !447

40:                                               ; preds = %34
  br i1 %1, label %58, label %41, !dbg !448

41:                                               ; preds = %40
  %42 = tail call i32 @isatty(i32 noundef 2) #20, !dbg !449
  %43 = icmp eq i32 %42, 0, !dbg !449
  br i1 %43, label %47, label %44, !dbg !453

44:                                               ; preds = %41
  %45 = tail call i32 @isatty(i32 noundef 0) #20, !dbg !454
  %46 = icmp eq i32 %45, 0, !dbg !454
  br i1 %46, label %47, label %49, !dbg !455

47:                                               ; preds = %44, %41
  %48 = load ptr, ptr %29, align 8, !dbg !456, !tbaa !323
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str.5, ptr noundef %48), !dbg !458
  tail call void @llvm.dbg.value(metadata i32 -2, metadata !389, metadata !DIExpression()), !dbg !392
  br label %63, !dbg !459

49:                                               ; preds = %44
  %50 = load ptr, ptr @stderr, align 8, !dbg !460, !tbaa !166
  %51 = load ptr, ptr @program_invocation_name, align 8, !dbg !461, !tbaa !166
  %52 = load ptr, ptr %29, align 8, !dbg !462, !tbaa !323
  %53 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %50, ptr noundef nonnull @.str.6, ptr noundef %51, ptr noundef %52) #22, !dbg !463
  %54 = load ptr, ptr @stdin, align 8, !dbg !464, !tbaa !166
  %55 = tail call i32 @getc(ptr noundef %54), !dbg !471
  %56 = icmp eq i32 %55, 121, !dbg !472
  br i1 %56, label %58, label %57, !dbg !473

57:                                               ; preds = %49
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str.7), !dbg !474
  br label %63, !dbg !476

58:                                               ; preds = %49, %40
  %59 = tail call i32 @unlink(ptr noundef nonnull %0) #20, !dbg !477
  %60 = icmp eq i32 %59, 0, !dbg !479
  br i1 %60, label %31, label %61, !dbg !480

61:                                               ; preds = %58
  %62 = load ptr, ptr %29, align 8, !dbg !481, !tbaa !323
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.8, ptr noundef %62), !dbg !483
  br label %63, !dbg !484

63:                                               ; preds = %27, %61, %57, %47, %38
  %64 = phi i32 [ -1, %27 ], [ -1, %38 ], [ -1, %61 ], [ -1, %57 ], [ -2, %47 ], !dbg !392
  tail call void @llvm.dbg.value(metadata i32 %64, metadata !389, metadata !DIExpression()), !dbg !392
  call void @llvm.dbg.label(metadata !391), !dbg !485
  %65 = load ptr, ptr %29, align 8, !dbg !486, !tbaa !323
  tail call void @free(ptr noundef %65) #20, !dbg !487
  br label %66, !dbg !488

66:                                               ; preds = %31, %63, %7
  %67 = phi i32 [ 0, %7 ], [ %64, %63 ], [ 0, %31 ], !dbg !392
  ret i32 %67, !dbg !489
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.label(metadata) #11

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare !dbg !490 ptr @__errno_location() local_unnamed_addr #12

; Function Attrs: nounwind
declare !dbg !495 i32 @isatty(i32 noundef) local_unnamed_addr #13

; Function Attrs: nofree nounwind
declare !dbg !499 noundef i32 @fprintf(ptr nocapture noundef, ptr nocapture noundef readonly, ...) local_unnamed_addr #5

; Function Attrs: nofree nounwind
declare !dbg !553 noundef i32 @unlink(ptr nocapture noundef readonly) local_unnamed_addr #5

; Function Attrs: nounwind uwtable
define i32 @map_file_contents(ptr noundef %0, i64 noundef %1) local_unnamed_addr #3 !dbg !556 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !560, metadata !DIExpression()), !dbg !562
  tail call void @llvm.dbg.value(metadata i64 %1, metadata !561, metadata !DIExpression()), !dbg !562
  %3 = icmp eq i64 %1, 0, !dbg !563
  br i1 %3, label %4, label %6, !dbg !565

4:                                                ; preds = %2
  %5 = tail call fastcc i32 @read_full_contents(ptr noundef %0), !dbg !566
  br label %25, !dbg !567

6:                                                ; preds = %2
  %7 = load i32, ptr %0, align 8, !dbg !568, !tbaa !325
  %8 = tail call ptr @mmap64(ptr noundef null, i64 noundef %1, i32 noundef 1, i32 noundef 1, i32 noundef %7, i64 noundef 0) #20, !dbg !569
  %9 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 4, !dbg !570
  store ptr %8, ptr %9, align 8, !dbg !571, !tbaa !572
  %10 = icmp eq ptr %8, inttoptr (i64 -1 to ptr), !dbg !573
  br i1 %10, label %11, label %22, !dbg !575

11:                                               ; preds = %6
  store ptr null, ptr %9, align 8, !dbg !576, !tbaa !572
  %12 = tail call ptr @__errno_location() #21, !dbg !578
  %13 = load i32, ptr %12, align 4, !dbg !578, !tbaa !161
  switch i32 %13, label %19 [
    i32 19, label %14
    i32 12, label %16
  ], !dbg !580

14:                                               ; preds = %11
  %15 = tail call fastcc i32 @read_full_contents(ptr noundef nonnull %0), !dbg !581
  br label %25, !dbg !582

16:                                               ; preds = %11
  %17 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1, !dbg !583
  %18 = load ptr, ptr %17, align 8, !dbg !583, !tbaa !323
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str.9, ptr noundef %18), !dbg !586
  br label %25, !dbg !587

19:                                               ; preds = %11
  %20 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1, !dbg !588
  %21 = load ptr, ptr %20, align 8, !dbg !588, !tbaa !323
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.10, ptr noundef %21), !dbg !590
  br label %25

22:                                               ; preds = %6
  %23 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 3, !dbg !591
  store ptr %0, ptr %23, align 8, !dbg !592, !tbaa !593
  %24 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 5, !dbg !594
  store i64 %1, ptr %24, align 8, !dbg !595, !tbaa !596
  br label %25, !dbg !597

25:                                               ; preds = %16, %19, %22, %14, %4
  %26 = phi i32 [ %5, %4 ], [ %15, %14 ], [ 0, %22 ], [ -1, %19 ], [ -1, %16 ], !dbg !562
  ret i32 %26, !dbg !598
}

; Function Attrs: nounwind uwtable
define internal fastcc i32 @read_full_contents(ptr nocapture noundef %0) unnamed_addr #3 !dbg !599 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !603, metadata !DIExpression()), !dbg !614
  tail call void @llvm.dbg.value(metadata i64 0, metadata !604, metadata !DIExpression()), !dbg !614
  tail call void @llvm.dbg.value(metadata i64 4096, metadata !605, metadata !DIExpression()), !dbg !614
  call void @llvm.dbg.value(metadata i64 4096, metadata !206, metadata !DIExpression()), !dbg !615
  %2 = tail call noalias dereferenceable_or_null(4096) ptr @malloc(i64 noundef 4096) #23, !dbg !617
  call void @llvm.dbg.value(metadata ptr %2, metadata !207, metadata !DIExpression()), !dbg !615
  call void @llvm.dbg.value(metadata ptr %2, metadata !207, metadata !DIExpression()), !dbg !615
  %3 = icmp eq ptr %2, null, !dbg !618
  br i1 %3, label %6, label %4, !dbg !619

4:                                                ; preds = %1
  %5 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1
  br label %7, !dbg !620

6:                                                ; preds = %1
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str), !dbg !621
  tail call void @llvm.dbg.value(metadata ptr %2, metadata !606, metadata !DIExpression()), !dbg !614
  br label %75, !dbg !622

7:                                                ; preds = %4, %62
  %8 = phi i64 [ %64, %62 ], [ 0, %4 ], !dbg !614
  %9 = phi i64 [ %26, %62 ], [ 4096, %4 ], !dbg !623
  %10 = phi ptr [ %27, %62 ], [ %2, %4 ], !dbg !624
  tail call void @llvm.dbg.value(metadata ptr %10, metadata !606, metadata !DIExpression()), !dbg !614
  tail call void @llvm.dbg.value(metadata i64 %9, metadata !605, metadata !DIExpression()), !dbg !614
  tail call void @llvm.dbg.value(metadata i64 %8, metadata !604, metadata !DIExpression()), !dbg !614
  %11 = icmp eq i64 %8, %9, !dbg !625
  br i1 %11, label %12, label %25, !dbg !626

12:                                               ; preds = %7
  %13 = icmp eq i64 %9, -1, !dbg !627
  br i1 %13, label %20, label %14, !dbg !629

14:                                               ; preds = %12
  %15 = tail call i64 @llvm.uadd.sat.i64(i64 %9, i64 %9), !dbg !630
  tail call void @llvm.dbg.value(metadata i64 %15, metadata !605, metadata !DIExpression()), !dbg !614
  %16 = tail call ptr @realloc(ptr noundef %10, i64 noundef %15) #25, !dbg !631
  tail call void @llvm.dbg.value(metadata ptr %16, metadata !608, metadata !DIExpression()), !dbg !632
  %17 = icmp eq ptr %16, null, !dbg !633
  %18 = select i1 %17, ptr %10, ptr %16, !dbg !635
  %19 = select i1 %17, i32 4, i32 0, !dbg !635
  br label %20, !dbg !635

20:                                               ; preds = %14, %12
  %21 = phi i64 [ -1, %12 ], [ %15, %14 ], !dbg !614
  %22 = phi ptr [ %10, %12 ], [ %18, %14 ], !dbg !614
  %23 = phi i32 [ 4, %12 ], [ %19, %14 ]
  tail call void @llvm.dbg.value(metadata ptr %22, metadata !606, metadata !DIExpression()), !dbg !614
  tail call void @llvm.dbg.value(metadata i64 %21, metadata !605, metadata !DIExpression()), !dbg !614
  %24 = icmp eq i32 %23, 0
  br i1 %24, label %25, label %72

25:                                               ; preds = %20, %7
  %26 = phi i64 [ %21, %20 ], [ %9, %7 ], !dbg !623
  %27 = phi ptr [ %22, %20 ], [ %10, %7 ], !dbg !624
  tail call void @llvm.dbg.value(metadata ptr %27, metadata !606, metadata !DIExpression()), !dbg !614
  tail call void @llvm.dbg.value(metadata i64 %26, metadata !605, metadata !DIExpression()), !dbg !614
  %28 = sub i64 %26, %8, !dbg !636
  call void @llvm.dbg.value(metadata ptr %0, metadata !637, metadata !DIExpression()), !dbg !650
  call void @llvm.dbg.value(metadata !DIArgList(ptr %27, i64 %8), metadata !644, metadata !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 1, DW_OP_mul, DW_OP_plus, DW_OP_stack_value)), !dbg !650
  call void @llvm.dbg.value(metadata i64 %28, metadata !645, metadata !DIExpression()), !dbg !650
  call void @llvm.dbg.value(metadata !DIArgList(ptr %27, i64 %8), metadata !646, metadata !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 1, DW_OP_mul, DW_OP_plus, DW_OP_stack_value)), !dbg !650
  call void @llvm.dbg.value(metadata i64 %28, metadata !647, metadata !DIExpression()), !dbg !650
  %29 = icmp eq i64 %28, 0, !dbg !652
  br i1 %29, label %55, label %30, !dbg !653

30:                                               ; preds = %25
  %31 = getelementptr inbounds i8, ptr %27, i64 %8, !dbg !654
  call void @llvm.dbg.value(metadata ptr %31, metadata !644, metadata !DIExpression()), !dbg !650
  call void @llvm.dbg.value(metadata ptr %31, metadata !646, metadata !DIExpression()), !dbg !650
  br label %32, !dbg !653

32:                                               ; preds = %53, %30
  %33 = phi i64 [ %28, %30 ], [ %51, %53 ]
  %34 = phi ptr [ %31, %30 ], [ %50, %53 ]
  call void @llvm.dbg.value(metadata i64 %33, metadata !645, metadata !DIExpression()), !dbg !650
  call void @llvm.dbg.value(metadata ptr %34, metadata !646, metadata !DIExpression()), !dbg !650
  %35 = load i32, ptr %0, align 8, !dbg !655, !tbaa !325
  %36 = tail call i64 @llvm.umin.i64(i64 %33, i64 2147483647), !dbg !656
  %37 = tail call i64 @read(i32 noundef %35, ptr noundef %34, i64 noundef %36) #20, !dbg !657
  call void @llvm.dbg.value(metadata i64 %37, metadata !648, metadata !DIExpression()), !dbg !658
  %38 = icmp eq i64 %37, 0, !dbg !659
  br i1 %38, label %49, label %39, !dbg !661

39:                                               ; preds = %32
  %40 = icmp slt i64 %37, 0, !dbg !662
  br i1 %40, label %41, label %46, !dbg !664

41:                                               ; preds = %39
  %42 = tail call ptr @__errno_location() #21, !dbg !665
  %43 = load i32, ptr %42, align 4, !dbg !665, !tbaa !161
  switch i32 %43, label %44 [
    i32 11, label %49
    i32 4, label %49
  ], !dbg !668, !llvm.loop !669

44:                                               ; preds = %41
  %45 = load ptr, ptr %5, align 8, !dbg !672, !tbaa !323
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.11, ptr noundef %45), !dbg !673
  br label %49, !dbg !674

46:                                               ; preds = %39
  %47 = getelementptr inbounds i8, ptr %34, i64 %37, !dbg !675
  call void @llvm.dbg.value(metadata ptr %47, metadata !646, metadata !DIExpression()), !dbg !650
  %48 = sub i64 %33, %37, !dbg !676
  call void @llvm.dbg.value(metadata i64 %48, metadata !645, metadata !DIExpression()), !dbg !650
  br label %49, !dbg !670

49:                                               ; preds = %46, %44, %41, %41, %32
  %50 = phi ptr [ %34, %44 ], [ %47, %46 ], [ %34, %32 ], [ %34, %41 ], [ %34, %41 ], !dbg !650
  %51 = phi i64 [ %33, %44 ], [ %48, %46 ], [ %33, %32 ], [ %33, %41 ], [ %33, %41 ]
  %52 = phi i32 [ 1, %44 ], [ 0, %46 ], [ 3, %32 ], [ 2, %41 ], [ 2, %41 ]
  call void @llvm.dbg.value(metadata i64 %51, metadata !645, metadata !DIExpression()), !dbg !650
  call void @llvm.dbg.value(metadata ptr %50, metadata !646, metadata !DIExpression()), !dbg !650
  switch i32 %52, label %58 [
    i32 0, label %53
    i32 3, label %55
    i32 2, label %53
  ]

53:                                               ; preds = %49, %49
  call void @llvm.dbg.value(metadata i64 %51, metadata !645, metadata !DIExpression()), !dbg !650
  call void @llvm.dbg.value(metadata ptr %50, metadata !646, metadata !DIExpression()), !dbg !650
  %54 = icmp eq i64 %51, 0, !dbg !652
  br i1 %54, label %55, label %32, !dbg !653, !llvm.loop !677

55:                                               ; preds = %53, %49, %25
  %56 = phi i64 [ 0, %25 ], [ 0, %53 ], [ %51, %49 ]
  call void @llvm.dbg.value(metadata i64 %56, metadata !645, metadata !DIExpression()), !dbg !650
  %57 = sub i64 %28, %56, !dbg !678
  br label %58, !dbg !679

58:                                               ; preds = %49, %55
  %59 = phi i64 [ %57, %55 ], [ -1, %49 ]
  %60 = trunc i64 %59 to i32, !dbg !680
  tail call void @llvm.dbg.value(metadata i32 %60, metadata !607, metadata !DIExpression()), !dbg !614
  %61 = icmp slt i32 %60, 0, !dbg !681
  br i1 %61, label %69, label %62, !dbg !683

62:                                               ; preds = %58
  %63 = and i64 %59, 4294967295
  %64 = add i64 %63, %8, !dbg !684
  tail call void @llvm.dbg.value(metadata i64 %64, metadata !604, metadata !DIExpression()), !dbg !614
  %65 = icmp eq i32 %60, 0, !dbg !685
  br i1 %65, label %66, label %7, !dbg !686, !llvm.loop !687

66:                                               ; preds = %62
  %67 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 4, !dbg !689
  store ptr %27, ptr %67, align 8, !dbg !690, !tbaa !572
  %68 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 5, !dbg !691
  store i64 %64, ptr %68, align 8, !dbg !692, !tbaa !596
  br label %75, !dbg !693

69:                                               ; preds = %58, %72
  %70 = phi ptr [ %22, %72 ], [ %27, %58 ], !dbg !624
  %71 = phi i32 [ -1, %72 ], [ %60, %58 ], !dbg !614
  tail call void @llvm.dbg.value(metadata i32 %71, metadata !607, metadata !DIExpression()), !dbg !614
  tail call void @llvm.dbg.value(metadata ptr %70, metadata !606, metadata !DIExpression()), !dbg !614
  call void @llvm.dbg.label(metadata !612), !dbg !694
  tail call void @free(ptr noundef %70) #20, !dbg !695
  br label %75, !dbg !696

72:                                               ; preds = %20
  call void @llvm.dbg.label(metadata !613), !dbg !697
  %73 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1, !dbg !698
  %74 = load ptr, ptr %73, align 8, !dbg !698, !tbaa !323
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str.21, ptr noundef %74), !dbg !699
  tail call void @llvm.dbg.value(metadata i32 -1, metadata !607, metadata !DIExpression()), !dbg !614
  br label %69, !dbg !700

75:                                               ; preds = %6, %69, %66
  %76 = phi i32 [ %71, %69 ], [ 0, %66 ], [ -1, %6 ]
  ret i32 %76, !dbg !701
}

; Function Attrs: nounwind
declare !dbg !702 ptr @mmap64(ptr noundef, i64 noundef, i32 noundef, i32 noundef, i32 noundef, i64 noundef) local_unnamed_addr #13

; Function Attrs: nounwind uwtable
define i64 @xread(ptr nocapture noundef readonly %0, ptr nocapture noundef %1, i64 noundef %2) local_unnamed_addr #3 !dbg !638 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !637, metadata !DIExpression()), !dbg !706
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !644, metadata !DIExpression()), !dbg !706
  tail call void @llvm.dbg.value(metadata i64 %2, metadata !645, metadata !DIExpression()), !dbg !706
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !646, metadata !DIExpression()), !dbg !706
  tail call void @llvm.dbg.value(metadata i64 %2, metadata !647, metadata !DIExpression()), !dbg !706
  %4 = icmp eq i64 %2, 0, !dbg !707
  br i1 %4, label %30, label %5, !dbg !708

5:                                                ; preds = %3
  %6 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1
  br label %7, !dbg !708

7:                                                ; preds = %5, %28
  %8 = phi i64 [ %2, %5 ], [ %26, %28 ]
  %9 = phi ptr [ %1, %5 ], [ %25, %28 ]
  tail call void @llvm.dbg.value(metadata i64 %8, metadata !645, metadata !DIExpression()), !dbg !706
  tail call void @llvm.dbg.value(metadata ptr %9, metadata !646, metadata !DIExpression()), !dbg !706
  %10 = load i32, ptr %0, align 8, !dbg !709, !tbaa !325
  %11 = tail call i64 @llvm.umin.i64(i64 %8, i64 2147483647), !dbg !710
  %12 = tail call i64 @read(i32 noundef %10, ptr noundef %9, i64 noundef %11) #20, !dbg !711
  tail call void @llvm.dbg.value(metadata i64 %12, metadata !648, metadata !DIExpression()), !dbg !712
  %13 = icmp eq i64 %12, 0, !dbg !713
  br i1 %13, label %24, label %14, !dbg !714

14:                                               ; preds = %7
  %15 = icmp slt i64 %12, 0, !dbg !715
  br i1 %15, label %16, label %21, !dbg !716

16:                                               ; preds = %14
  %17 = tail call ptr @__errno_location() #21, !dbg !717
  %18 = load i32, ptr %17, align 4, !dbg !717, !tbaa !161
  switch i32 %18, label %19 [
    i32 11, label %24
    i32 4, label %24
  ], !dbg !718, !llvm.loop !719

19:                                               ; preds = %16
  %20 = load ptr, ptr %6, align 8, !dbg !721, !tbaa !323
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.11, ptr noundef %20), !dbg !722
  br label %24, !dbg !723

21:                                               ; preds = %14
  %22 = getelementptr inbounds i8, ptr %9, i64 %12, !dbg !724
  tail call void @llvm.dbg.value(metadata ptr %22, metadata !646, metadata !DIExpression()), !dbg !706
  %23 = sub i64 %8, %12, !dbg !725
  tail call void @llvm.dbg.value(metadata i64 %23, metadata !645, metadata !DIExpression()), !dbg !706
  br label %24, !dbg !720

24:                                               ; preds = %16, %16, %7, %21, %19
  %25 = phi ptr [ %9, %19 ], [ %22, %21 ], [ %9, %7 ], [ %9, %16 ], [ %9, %16 ], !dbg !706
  %26 = phi i64 [ %8, %19 ], [ %23, %21 ], [ %8, %7 ], [ %8, %16 ], [ %8, %16 ]
  %27 = phi i32 [ 1, %19 ], [ 0, %21 ], [ 3, %7 ], [ 2, %16 ], [ 2, %16 ]
  tail call void @llvm.dbg.value(metadata i64 %26, metadata !645, metadata !DIExpression()), !dbg !706
  tail call void @llvm.dbg.value(metadata ptr %25, metadata !646, metadata !DIExpression()), !dbg !706
  switch i32 %27, label %33 [
    i32 0, label %28
    i32 3, label %30
    i32 2, label %28
  ]

28:                                               ; preds = %24, %24
  tail call void @llvm.dbg.value(metadata i64 %26, metadata !645, metadata !DIExpression()), !dbg !706
  tail call void @llvm.dbg.value(metadata ptr %25, metadata !646, metadata !DIExpression()), !dbg !706
  %29 = icmp eq i64 %26, 0, !dbg !707
  br i1 %29, label %30, label %7, !dbg !708, !llvm.loop !719

30:                                               ; preds = %28, %24, %3
  %31 = phi i64 [ 0, %3 ], [ 0, %28 ], [ %26, %24 ]
  tail call void @llvm.dbg.value(metadata i64 %31, metadata !645, metadata !DIExpression()), !dbg !706
  %32 = sub i64 %2, %31, !dbg !726
  br label %33, !dbg !727

33:                                               ; preds = %24, %30
  %34 = phi i64 [ %32, %30 ], [ -1, %24 ]
  ret i64 %34, !dbg !728
}

; Function Attrs: nofree
declare !dbg !729 noundef i64 @read(i32 noundef, ptr nocapture noundef, i64 noundef) local_unnamed_addr #9

; Function Attrs: nounwind uwtable
define noundef i32 @full_write(ptr nocapture noundef readonly %0, ptr nocapture noundef readonly %1, i64 noundef %2) local_unnamed_addr #3 !dbg !732 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !738, metadata !DIExpression()), !dbg !744
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !739, metadata !DIExpression()), !dbg !744
  tail call void @llvm.dbg.value(metadata i64 %2, metadata !740, metadata !DIExpression()), !dbg !744
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !741, metadata !DIExpression()), !dbg !744
  %4 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1
  br label %5, !dbg !745

5:                                                ; preds = %19, %3
  %6 = phi i64 [ %2, %3 ], [ %20, %19 ]
  %7 = phi ptr [ %1, %3 ], [ %21, %19 ], !dbg !746
  tail call void @llvm.dbg.value(metadata ptr %7, metadata !741, metadata !DIExpression()), !dbg !744
  tail call void @llvm.dbg.value(metadata i64 %6, metadata !740, metadata !DIExpression()), !dbg !744
  %8 = icmp eq i64 %6, 0, !dbg !747
  br i1 %8, label %22, label %9, !dbg !745

9:                                                ; preds = %5
  %10 = load i32, ptr %0, align 8, !dbg !748, !tbaa !325
  %11 = tail call i64 @llvm.umin.i64(i64 %6, i64 2147483647), !dbg !749
  %12 = tail call i64 @write(i32 noundef %10, ptr noundef %7, i64 noundef %11) #20, !dbg !750
  tail call void @llvm.dbg.value(metadata i64 %12, metadata !742, metadata !DIExpression()), !dbg !751
  %13 = icmp sgt i64 %12, 0, !dbg !752
  br i1 %13, label %16, label %14, !dbg !754

14:                                               ; preds = %9
  %15 = load ptr, ptr %4, align 8, !dbg !755, !tbaa !323
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.12, ptr noundef %15), !dbg !757
  br label %19, !dbg !758

16:                                               ; preds = %9
  %17 = getelementptr inbounds i8, ptr %7, i64 %12, !dbg !759
  tail call void @llvm.dbg.value(metadata ptr %17, metadata !741, metadata !DIExpression()), !dbg !744
  %18 = sub i64 %6, %12, !dbg !760
  tail call void @llvm.dbg.value(metadata i64 %18, metadata !740, metadata !DIExpression()), !dbg !744
  br label %19, !dbg !761

19:                                               ; preds = %16, %14
  %20 = phi i64 [ %6, %14 ], [ %18, %16 ]
  %21 = phi ptr [ %7, %14 ], [ %17, %16 ], !dbg !744
  tail call void @llvm.dbg.value(metadata ptr %21, metadata !741, metadata !DIExpression()), !dbg !744
  tail call void @llvm.dbg.value(metadata i64 %20, metadata !740, metadata !DIExpression()), !dbg !744
  br i1 %13, label %5, label %22, !llvm.loop !762

22:                                               ; preds = %5, %19
  %23 = phi i32 [ -1, %19 ], [ 0, %5 ], !dbg !744
  ret i32 %23, !dbg !763
}

; Function Attrs: nofree
declare !dbg !764 noundef i64 @write(i32 noundef, ptr nocapture noundef readonly, i64 noundef) local_unnamed_addr #9

; Function Attrs: nounwind uwtable
define noundef i32 @xclose(ptr nocapture noundef %0) local_unnamed_addr #3 !dbg !767 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !769, metadata !DIExpression()), !dbg !771
  tail call void @llvm.dbg.value(metadata i32 0, metadata !770, metadata !DIExpression()), !dbg !771
  %2 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 2, !dbg !772
  %3 = load i8, ptr %2, align 8, !dbg !772, !tbaa !318, !range !774, !noundef !775
  %4 = icmp eq i8 %3, 0, !dbg !772
  br i1 %4, label %5, label %16, !dbg !776

5:                                                ; preds = %1
  %6 = load i32, ptr %0, align 8, !dbg !777, !tbaa !325
  %7 = tail call i32 @close(i32 noundef %6) #20, !dbg !780
  %8 = icmp eq i32 %7, 0, !dbg !781
  br i1 %8, label %12, label %9, !dbg !782

9:                                                ; preds = %5
  %10 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1, !dbg !783
  %11 = load ptr, ptr %10, align 8, !dbg !783, !tbaa !323
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.13, ptr noundef %11), !dbg !785
  tail call void @llvm.dbg.value(metadata i32 -1, metadata !770, metadata !DIExpression()), !dbg !771
  br label %12, !dbg !786

12:                                               ; preds = %9, %5
  %13 = phi i32 [ -1, %9 ], [ 0, %5 ], !dbg !771
  tail call void @llvm.dbg.value(metadata i32 %13, metadata !770, metadata !DIExpression()), !dbg !771
  %14 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1, !dbg !787
  %15 = load ptr, ptr %14, align 8, !dbg !787, !tbaa !323
  tail call void @free(ptr noundef %15) #20, !dbg !788
  br label %16, !dbg !789

16:                                               ; preds = %12, %1
  %17 = phi i32 [ 0, %1 ], [ %13, %12 ], !dbg !771
  tail call void @llvm.dbg.value(metadata i32 %17, metadata !770, metadata !DIExpression()), !dbg !771
  %18 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 3, !dbg !790
  %19 = load ptr, ptr %18, align 8, !dbg !790, !tbaa !593
  %20 = icmp eq ptr %19, null, !dbg !792
  %21 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 4, !dbg !793
  %22 = load ptr, ptr %21, align 8, !dbg !793, !tbaa !572
  br i1 %20, label %27, label %23, !dbg !794

23:                                               ; preds = %16
  %24 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 5, !dbg !795
  %25 = load i64, ptr %24, align 8, !dbg !795, !tbaa !596
  %26 = tail call i32 @munmap(ptr noundef %22, i64 noundef %25) #20, !dbg !797
  store ptr null, ptr %18, align 8, !dbg !798, !tbaa !593
  br label %28, !dbg !799

27:                                               ; preds = %16
  tail call void @free(ptr noundef %22) #20, !dbg !800
  br label %28

28:                                               ; preds = %27, %23
  %29 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 4, !dbg !802
  store ptr null, ptr %29, align 8, !dbg !803, !tbaa !572
  store i32 -1, ptr %0, align 8, !dbg !804, !tbaa !325
  %30 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1, !dbg !805
  store ptr null, ptr %30, align 8, !dbg !806, !tbaa !323
  ret i32 %17, !dbg !807
}

declare !dbg !808 i32 @close(i32 noundef) local_unnamed_addr #14

; Function Attrs: nounwind
declare !dbg !809 i32 @munmap(ptr noundef, i64 noundef) local_unnamed_addr #13

; Function Attrs: nofree nounwind uwtable
define i32 @parse_compression_level(i8 noundef signext %0, ptr noundef %1) local_unnamed_addr #0 !dbg !812 {
  tail call void @llvm.dbg.value(metadata i8 %0, metadata !816, metadata !DIExpression()), !dbg !820
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !817, metadata !DIExpression()), !dbg !820
  %3 = sext i8 %0 to i32, !dbg !821
  %4 = add nsw i32 %3, -48, !dbg !822
  %5 = sext i32 %4 to i64, !dbg !821
  tail call void @llvm.dbg.value(metadata i64 %5, metadata !818, metadata !DIExpression()), !dbg !820
  %6 = icmp eq ptr %1, null, !dbg !823
  %7 = select i1 %6, ptr @.str.14, ptr %1, !dbg !825
  tail call void @llvm.dbg.value(metadata ptr %7, metadata !817, metadata !DIExpression()), !dbg !820
  tail call void @llvm.dbg.value(metadata ptr %7, metadata !819, metadata !DIExpression()), !dbg !820
  tail call void @llvm.dbg.value(metadata i64 %5, metadata !818, metadata !DIExpression()), !dbg !820
  %8 = load i8, ptr %7, align 1, !dbg !826, !tbaa !351
  %9 = add i8 %8, -48, !dbg !829
  %10 = icmp ult i8 %9, 10, !dbg !829
  br i1 %10, label %11, label %23, !dbg !829

11:                                               ; preds = %2, %11
  %12 = phi i8 [ %20, %11 ], [ %8, %2 ]
  %13 = phi ptr [ %19, %11 ], [ %7, %2 ]
  %14 = phi i64 [ %18, %11 ], [ %5, %2 ]
  tail call void @llvm.dbg.value(metadata ptr %13, metadata !819, metadata !DIExpression()), !dbg !820
  tail call void @llvm.dbg.value(metadata i64 %14, metadata !818, metadata !DIExpression()), !dbg !820
  %15 = mul i64 %14, 10, !dbg !830
  %16 = add nsw i8 %12, -48, !dbg !831
  %17 = zext nneg i8 %16 to i64, !dbg !831
  %18 = add i64 %15, %17, !dbg !832
  tail call void @llvm.dbg.value(metadata i64 %18, metadata !818, metadata !DIExpression()), !dbg !820
  %19 = getelementptr inbounds i8, ptr %13, i64 1, !dbg !833
  tail call void @llvm.dbg.value(metadata ptr %19, metadata !819, metadata !DIExpression()), !dbg !820
  %20 = load i8, ptr %19, align 1, !dbg !826, !tbaa !351
  %21 = add i8 %20, -48, !dbg !829
  %22 = icmp ult i8 %21, 10, !dbg !829
  br i1 %22, label %11, label %23, !dbg !829, !llvm.loop !834

23:                                               ; preds = %11, %2
  %24 = phi i64 [ %5, %2 ], [ %18, %11 ], !dbg !820
  %25 = phi i8 [ %8, %2 ], [ %20, %11 ], !dbg !826
  %26 = add i64 %24, -1, !dbg !837
  %27 = icmp ult i64 %26, 12, !dbg !837
  %28 = icmp eq i8 %25, 0
  %29 = and i1 %27, %28, !dbg !837
  br i1 %29, label %31, label %30, !dbg !837

30:                                               ; preds = %23
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str.15, i32 noundef %3, ptr noundef nonnull %7), !dbg !839
  br label %33, !dbg !841

31:                                               ; preds = %23
  %32 = trunc i64 %24 to i32, !dbg !842
  br label %33, !dbg !843

33:                                               ; preds = %31, %30
  %34 = phi i32 [ 0, %30 ], [ %32, %31 ], !dbg !820
  ret i32 %34, !dbg !844
}

; Function Attrs: nounwind uwtable
define ptr @alloc_compressor(i32 noundef %0) local_unnamed_addr #3 !dbg !845 {
  tail call void @llvm.dbg.value(metadata i32 %0, metadata !852, metadata !DIExpression()), !dbg !854
  %2 = tail call ptr @libdeflate_alloc_compressor(i32 noundef %0) #20, !dbg !855
  tail call void @llvm.dbg.value(metadata ptr %2, metadata !853, metadata !DIExpression()), !dbg !854
  %3 = icmp eq ptr %2, null, !dbg !856
  br i1 %3, label %4, label %5, !dbg !858

4:                                                ; preds = %1
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.16, i32 noundef %0), !dbg !859
  br label %5, !dbg !861

5:                                                ; preds = %4, %1
  ret ptr %2, !dbg !862
}

declare !dbg !863 ptr @libdeflate_alloc_compressor(i32 noundef) local_unnamed_addr #14

; Function Attrs: nounwind uwtable
define ptr @alloc_decompressor() local_unnamed_addr #3 !dbg !864 {
  %1 = tail call ptr @libdeflate_alloc_decompressor() #20, !dbg !871
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !870, metadata !DIExpression()), !dbg !872
  %2 = icmp eq ptr %1, null, !dbg !873
  br i1 %2, label %3, label %4, !dbg !875

3:                                                ; preds = %0
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.17), !dbg !876
  br label %4, !dbg !876

4:                                                ; preds = %3, %0
  ret ptr %1, !dbg !877
}

declare !dbg !878 ptr @libdeflate_alloc_decompressor() local_unnamed_addr #14

; Function Attrs: nofree nounwind
declare !dbg !879 noundef i32 @vfprintf(ptr nocapture noundef, ptr nocapture noundef readonly, ptr noundef) local_unnamed_addr #5

; Function Attrs: nounwind
declare !dbg !882 ptr @strerror(i32 noundef) local_unnamed_addr #13

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare !dbg !885 i64 @strlen(ptr nocapture noundef) local_unnamed_addr #8

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #15

; Function Attrs: nofree nounwind
declare !dbg !888 noundef i32 @getc(ptr nocapture noundef) local_unnamed_addr #5

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare !dbg !891 noalias noundef ptr @realloc(ptr allocptr nocapture noundef, i64 noundef) local_unnamed_addr #16

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.assign(metadata, metadata, metadata, metadata, metadata, metadata) #11

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.value(metadata, metadata, metadata) #17

; Function Attrs: nofree nounwind
declare noundef i32 @fputc(i32 noundef, ptr nocapture noundef) local_unnamed_addr #18

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #17

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.uadd.sat.i64(i64, i64) #17

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #19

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
attributes #16 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #17 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #18 = { nofree nounwind }
attributes #19 = { nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #20 = { nounwind }
attributes #21 = { nounwind willreturn memory(none) }
attributes #22 = { cold }
attributes #23 = { nounwind allocsize(0) }
attributes #24 = { nounwind willreturn memory(read) }
attributes #25 = { nounwind allocsize(1) }

!llvm.dbg.cu = !{!36}
!llvm.module.flags = !{!119, !120, !121, !122, !123, !124}
!llvm.ident = !{!125}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 106, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "programs/prog_util.c", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-6179wmjn/src", checksumkind: CSK_MD5, checksum: "2610b10268f21ea36b7782f83d505f33")
!3 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 112, elements: !5)
!4 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!5 = !{!6}
!6 = !DISubrange(count: 14)
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!8 = distinct !DIGlobalVariable(scope: null, file: !2, line: 212, type: !9, isLocal: true, isDefinition: true)
!9 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 120, elements: !10)
!10 = !{!11}
!11 = !DISubrange(count: 15)
!12 = !DIGlobalVariableExpression(var: !13, expr: !DIExpression())
!13 = distinct !DIGlobalVariable(scope: null, file: !2, line: 229, type: !14, isLocal: true, isDefinition: true)
!14 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 208, elements: !15)
!15 = !{!16}
!16 = !DISubrange(count: 26)
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression())
!18 = distinct !DIGlobalVariable(scope: null, file: !2, line: 252, type: !19, isLocal: true, isDefinition: true)
!19 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 128, elements: !20)
!20 = !{!21}
!21 = !DISubrange(count: 16)
!22 = !DIGlobalVariableExpression(var: !23, expr: !DIExpression())
!23 = distinct !DIGlobalVariable(scope: null, file: !2, line: 270, type: !14, isLocal: true, isDefinition: true)
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(scope: null, file: !2, line: 275, type: !26, isLocal: true, isDefinition: true)
!26 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 312, elements: !27)
!27 = !{!28}
!28 = !DISubrange(count: 39)
!29 = !DIGlobalVariableExpression(var: !30, expr: !DIExpression())
!30 = distinct !DIGlobalVariable(scope: null, file: !2, line: 280, type: !31, isLocal: true, isDefinition: true)
!31 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 328, elements: !32)
!32 = !{!33}
!33 = !DISubrange(count: 41)
!34 = !DIGlobalVariableExpression(var: !35, expr: !DIExpression())
!35 = distinct !DIGlobalVariable(name: "program_invocation_name", scope: !36, file: !2, line: 59, type: !117, isLocal: false, isDefinition: true)
!36 = distinct !DICompileUnit(language: DW_LANG_C99, file: !37, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !38, globals: !47, splitDebugInlining: false, nameTableKind: None)
!37 = !DIFile(filename: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-6179wmjn/src/programs/prog_util.c", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-6179wmjn/src", checksumkind: CSK_MD5, checksum: "2610b10268f21ea36b7782f83d505f33")
!38 = !{!39, !40}
!39 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!40 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !41, line: 56, baseType: !42)
!41 = !DIFile(filename: "common/common_defs.h", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-6179wmjn/src", checksumkind: CSK_MD5, checksum: "7a79c137f8789642c6311807412a484f")
!42 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint64_t", file: !43, line: 27, baseType: !44)
!43 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "256fcabbefa27ca8cf5e6d37525e6e16")
!44 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint64_t", file: !45, line: 45, baseType: !46)
!45 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "e1865d9fe29fe1b5ced550b7ba458f9e")
!46 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!47 = !{!0, !7, !12, !17, !22, !24, !29, !48, !53, !58, !63, !68, !73, !75, !77, !82, !87, !92, !34, !97, !102, !107, !112}
!48 = !DIGlobalVariableExpression(var: !49, expr: !DIExpression())
!49 = distinct !DIGlobalVariable(scope: null, file: !2, line: 284, type: !50, isLocal: true, isDefinition: true)
!50 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 136, elements: !51)
!51 = !{!52}
!52 = !DISubrange(count: 17)
!53 = !DIGlobalVariableExpression(var: !54, expr: !DIExpression())
!54 = distinct !DIGlobalVariable(scope: null, file: !2, line: 289, type: !55, isLocal: true, isDefinition: true)
!55 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 160, elements: !56)
!56 = !{!57}
!57 = !DISubrange(count: 20)
!58 = !DIGlobalVariableExpression(var: !59, expr: !DIExpression())
!59 = distinct !DIGlobalVariable(scope: null, file: !2, line: 354, type: !60, isLocal: true, isDefinition: true)
!60 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 384, elements: !61)
!61 = !{!62}
!62 = !DISubrange(count: 48)
!63 = !DIGlobalVariableExpression(var: !64, expr: !DIExpression())
!64 = distinct !DIGlobalVariable(scope: null, file: !2, line: 389, type: !65, isLocal: true, isDefinition: true)
!65 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 232, elements: !66)
!66 = !{!67}
!67 = !DISubrange(count: 29)
!68 = !DIGlobalVariableExpression(var: !69, expr: !DIExpression())
!69 = distinct !DIGlobalVariable(scope: null, file: !2, line: 422, type: !70, isLocal: true, isDefinition: true)
!70 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 176, elements: !71)
!71 = !{!72}
!72 = !DISubrange(count: 22)
!73 = !DIGlobalVariableExpression(var: !74, expr: !DIExpression())
!74 = distinct !DIGlobalVariable(scope: null, file: !2, line: 440, type: !55, isLocal: true, isDefinition: true)
!75 = !DIGlobalVariableExpression(var: !76, expr: !DIExpression())
!76 = distinct !DIGlobalVariable(scope: null, file: !2, line: 457, type: !50, isLocal: true, isDefinition: true)
!77 = !DIGlobalVariableExpression(var: !78, expr: !DIExpression())
!78 = distinct !DIGlobalVariable(scope: null, file: !2, line: 491, type: !79, isLocal: true, isDefinition: true)
!79 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 8, elements: !80)
!80 = !{!81}
!81 = !DISubrange(count: 1)
!82 = !DIGlobalVariableExpression(var: !83, expr: !DIExpression())
!83 = distinct !DIGlobalVariable(scope: null, file: !2, line: 497, type: !84, isLocal: true, isDefinition: true)
!84 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 616, elements: !85)
!85 = !{!86}
!86 = !DISubrange(count: 77)
!87 = !DIGlobalVariableExpression(var: !88, expr: !DIExpression())
!88 = distinct !DIGlobalVariable(scope: null, file: !2, line: 513, type: !89, isLocal: true, isDefinition: true)
!89 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 448, elements: !90)
!90 = !{!91}
!91 = !DISubrange(count: 56)
!92 = !DIGlobalVariableExpression(var: !93, expr: !DIExpression())
!93 = distinct !DIGlobalVariable(scope: null, file: !2, line: 527, type: !94, isLocal: true, isDefinition: true)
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
!112 = !DIGlobalVariableExpression(var: !113, expr: !DIExpression())
!113 = distinct !DIGlobalVariable(scope: null, file: !2, line: 340, type: !114, isLocal: true, isDefinition: true)
!114 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 720, elements: !115)
!115 = !{!116}
!116 = !DISubrange(count: 90)
!117 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !118, size: 64)
!118 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4)
!119 = !{i32 7, !"Dwarf Version", i32 5}
!120 = !{i32 2, !"Debug Info Version", i32 3}
!121 = !{i32 1, !"wchar_size", i32 4}
!122 = !{i32 8, !"PIC Level", i32 2}
!123 = !{i32 7, !"uwtable", i32 2}
!124 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!125 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!126 = distinct !DISubprogram(name: "msg", scope: !2, file: !2, line: 78, type: !127, scopeLine: 79, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !36, retainedNodes: !129)
!127 = !DISubroutineType(types: !128)
!128 = !{null, !117, null}
!129 = !{!130, !131}
!130 = !DILocalVariable(name: "format", arg: 1, scope: !126, file: !2, line: 78, type: !117)
!131 = !DILocalVariable(name: "va", scope: !126, file: !2, line: 80, type: !132)
!132 = !DIDerivedType(tag: DW_TAG_typedef, name: "va_list", file: !133, line: 12, baseType: !134)
!133 = !DIFile(filename: "/usr/lib/llvm-18/lib/clang/18/include/__stdarg_va_list.h", directory: "", checksumkind: CSK_MD5, checksum: "7bd78a282b99fcfe41a9e3c566d14f7d")
!134 = !DIDerivedType(tag: DW_TAG_typedef, name: "__builtin_va_list", file: !2, baseType: !135)
!135 = !DICompositeType(tag: DW_TAG_array_type, baseType: !136, size: 192, elements: !80)
!136 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "__va_list_tag", size: 192, elements: !137)
!137 = !{!138, !140, !141, !142}
!138 = !DIDerivedType(tag: DW_TAG_member, name: "gp_offset", scope: !136, file: !2, line: 80, baseType: !139, size: 32)
!139 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!140 = !DIDerivedType(tag: DW_TAG_member, name: "fp_offset", scope: !136, file: !2, line: 80, baseType: !139, size: 32, offset: 32)
!141 = !DIDerivedType(tag: DW_TAG_member, name: "overflow_arg_area", scope: !136, file: !2, line: 80, baseType: !39, size: 64, offset: 64)
!142 = !DIDerivedType(tag: DW_TAG_member, name: "reg_save_area", scope: !136, file: !2, line: 80, baseType: !39, size: 64, offset: 128)
!143 = distinct !DIAssignID()
!144 = !DILocation(line: 0, scope: !126)
!145 = !DILocation(line: 80, column: 2, scope: !126)
!146 = !DILocation(line: 82, column: 2, scope: !126)
!147 = !DILocalVariable(name: "format", arg: 1, scope: !148, file: !2, line: 62, type: !117)
!148 = distinct !DISubprogram(name: "do_msg", scope: !2, file: !2, line: 62, type: !149, scopeLine: 63, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !36, retainedNodes: !153)
!149 = !DISubroutineType(types: !150)
!150 = !{null, !117, !151, !152}
!151 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!152 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !136, size: 64)
!153 = !{!147, !154, !155, !156}
!154 = !DILocalVariable(name: "with_errno", arg: 2, scope: !148, file: !2, line: 62, type: !151)
!155 = !DILocalVariable(name: "va", arg: 3, scope: !148, file: !2, line: 62, type: !152)
!156 = !DILocalVariable(name: "saved_errno", scope: !148, file: !2, line: 64, type: !157)
!157 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!158 = !DILocation(line: 0, scope: !148, inlinedAt: !159)
!159 = distinct !DILocation(line: 83, column: 2, scope: !126)
!160 = !DILocation(line: 64, column: 20, scope: !148, inlinedAt: !159)
!161 = !{!162, !162, i64 0}
!162 = !{!"int", !163, i64 0}
!163 = !{!"omnipotent char", !164, i64 0}
!164 = !{!"Simple C/C++ TBAA"}
!165 = !DILocation(line: 66, column: 10, scope: !148, inlinedAt: !159)
!166 = !{!167, !167, i64 0}
!167 = !{!"any pointer", !163, i64 0}
!168 = !DILocation(line: 66, column: 29, scope: !148, inlinedAt: !159)
!169 = !DILocation(line: 66, column: 2, scope: !148, inlinedAt: !159)
!170 = !DILocation(line: 67, column: 11, scope: !148, inlinedAt: !159)
!171 = !DILocation(line: 67, column: 2, scope: !148, inlinedAt: !159)
!172 = !DILocation(line: 71, column: 11, scope: !173, inlinedAt: !159)
!173 = distinct !DILexicalBlock(scope: !148, file: !2, line: 68, column: 6)
!174 = !DILocation(line: 71, column: 3, scope: !173, inlinedAt: !159)
!175 = !DILocation(line: 73, column: 8, scope: !148, inlinedAt: !159)
!176 = !DILocation(line: 84, column: 2, scope: !126)
!177 = !DILocation(line: 85, column: 1, scope: !126)
!178 = distinct !DISubprogram(name: "msg_errno", scope: !2, file: !2, line: 89, type: !127, scopeLine: 90, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !36, retainedNodes: !179)
!179 = !{!180, !181}
!180 = !DILocalVariable(name: "format", arg: 1, scope: !178, file: !2, line: 89, type: !117)
!181 = !DILocalVariable(name: "va", scope: !178, file: !2, line: 91, type: !132)
!182 = distinct !DIAssignID()
!183 = !DILocation(line: 0, scope: !178)
!184 = !DILocation(line: 91, column: 2, scope: !178)
!185 = !DILocation(line: 93, column: 2, scope: !178)
!186 = !DILocation(line: 0, scope: !148, inlinedAt: !187)
!187 = distinct !DILocation(line: 94, column: 2, scope: !178)
!188 = !DILocation(line: 64, column: 20, scope: !148, inlinedAt: !187)
!189 = !DILocation(line: 66, column: 10, scope: !148, inlinedAt: !187)
!190 = !DILocation(line: 66, column: 29, scope: !148, inlinedAt: !187)
!191 = !DILocation(line: 66, column: 2, scope: !148, inlinedAt: !187)
!192 = !DILocation(line: 67, column: 11, scope: !148, inlinedAt: !187)
!193 = !DILocation(line: 67, column: 2, scope: !148, inlinedAt: !187)
!194 = !DILocation(line: 69, column: 11, scope: !173, inlinedAt: !187)
!195 = !DILocation(line: 69, column: 29, scope: !173, inlinedAt: !187)
!196 = !DILocation(line: 69, column: 3, scope: !173, inlinedAt: !187)
!197 = !DILocation(line: 73, column: 8, scope: !148, inlinedAt: !187)
!198 = !DILocation(line: 95, column: 2, scope: !178)
!199 = !DILocation(line: 96, column: 1, scope: !178)
!200 = distinct !DISubprogram(name: "xmalloc", scope: !2, file: !2, line: 100, type: !201, scopeLine: 101, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !36, retainedNodes: !205)
!201 = !DISubroutineType(types: !202)
!202 = !{!39, !203}
!203 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !204, line: 18, baseType: !46)
!204 = !DIFile(filename: "/usr/lib/llvm-18/lib/clang/18/include/__stddef_size_t.h", directory: "", checksumkind: CSK_MD5, checksum: "2c44e821a2b1951cde2eb0fb2e656867")
!205 = !{!206, !207}
!206 = !DILocalVariable(name: "size", arg: 1, scope: !200, file: !2, line: 100, type: !203)
!207 = !DILocalVariable(name: "p", scope: !200, file: !2, line: 102, type: !39)
!208 = !DILocation(line: 0, scope: !200)
!209 = !DILocation(line: 102, column: 12, scope: !200)
!210 = !DILocation(line: 103, column: 8, scope: !211)
!211 = distinct !DILexicalBlock(scope: !200, file: !2, line: 103, column: 6)
!212 = !DILocation(line: 103, column: 16, scope: !211)
!213 = !DILocation(line: 104, column: 7, scope: !211)
!214 = !DILocation(line: 104, column: 3, scope: !211)
!215 = !DILocation(line: 105, column: 8, scope: !216)
!216 = distinct !DILexicalBlock(scope: !200, file: !2, line: 105, column: 6)
!217 = !DILocation(line: 105, column: 6, scope: !200)
!218 = !DILocation(line: 106, column: 3, scope: !216)
!219 = !DILocation(line: 107, column: 2, scope: !200)
!220 = !DISubprogram(name: "malloc", scope: !221, file: !221, line: 672, type: !201, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!221 = !DIFile(filename: "/usr/include/stdlib.h", directory: "", checksumkind: CSK_MD5, checksum: "7fa2ecb2348a66f8b44ab9a15abd0b72")
!222 = distinct !DISubprogram(name: "timer_ticks", scope: !2, file: !2, line: 115, type: !223, scopeLine: 116, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !36, retainedNodes: !225)
!223 = !DISubroutineType(types: !224)
!224 = !{!40}
!225 = !{!226}
!226 = !DILocalVariable(name: "tv", scope: !222, file: !2, line: 126, type: !227)
!227 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "timeval", file: !228, line: 8, size: 128, elements: !229)
!228 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/types/struct_timeval.h", directory: "", checksumkind: CSK_MD5, checksum: "9b45d950050c215f216850b27bd1e8f3")
!229 = !{!230, !233}
!230 = !DIDerivedType(tag: DW_TAG_member, name: "tv_sec", scope: !227, file: !228, line: 14, baseType: !231, size: 64)
!231 = !DIDerivedType(tag: DW_TAG_typedef, name: "__time_t", file: !45, line: 160, baseType: !232)
!232 = !DIBasicType(name: "long", size: 64, encoding: DW_ATE_signed)
!233 = !DIDerivedType(tag: DW_TAG_member, name: "tv_usec", scope: !227, file: !228, line: 15, baseType: !234, size: 64, offset: 64)
!234 = !DIDerivedType(tag: DW_TAG_typedef, name: "__suseconds_t", file: !45, line: 162, baseType: !232)
!235 = distinct !DIAssignID()
!236 = !DILocation(line: 0, scope: !222)
!237 = !DILocation(line: 126, column: 2, scope: !222)
!238 = !DILocation(line: 127, column: 2, scope: !222)
!239 = !DILocation(line: 128, column: 28, scope: !222)
!240 = !{!241, !242, i64 0}
!241 = !{!"timeval", !242, i64 0, !242, i64 8}
!242 = !{!"long", !163, i64 0}
!243 = !DILocation(line: 128, column: 18, scope: !222)
!244 = !DILocation(line: 128, column: 41, scope: !222)
!245 = !{!241, !242, i64 8}
!246 = !DILocation(line: 128, column: 36, scope: !222)
!247 = !DILocation(line: 130, column: 1, scope: !222)
!248 = !DILocation(line: 128, column: 2, scope: !222)
!249 = !DISubprogram(name: "gettimeofday", scope: !250, file: !250, line: 67, type: !251, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!250 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/sys/time.h", directory: "", checksumkind: CSK_MD5, checksum: "56372c3f0df8d1bebc689293534b3d5f")
!251 = !DISubroutineType(types: !252)
!252 = !{!157, !253, !255}
!253 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !254)
!254 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !227, size: 64)
!255 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !39)
!256 = distinct !DISubprogram(name: "timer_ticks_to_ms", scope: !2, file: !2, line: 152, type: !257, scopeLine: 153, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !36, retainedNodes: !259)
!257 = !DISubroutineType(types: !258)
!258 = !{!40, !40}
!259 = !{!260}
!260 = !DILocalVariable(name: "ticks", arg: 1, scope: !256, file: !2, line: 152, type: !40)
!261 = !DILocation(line: 0, scope: !256)
!262 = !DILocation(line: 154, column: 15, scope: !256)
!263 = !DILocation(line: 154, column: 22, scope: !256)
!264 = !DILocation(line: 154, column: 2, scope: !256)
!265 = distinct !DISubprogram(name: "timer_MB_per_s", scope: !2, file: !2, line: 160, type: !266, scopeLine: 161, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !36, retainedNodes: !268)
!266 = !DISubroutineType(types: !267)
!267 = !{!40, !40, !40}
!268 = !{!269, !270}
!269 = !DILocalVariable(name: "bytes", arg: 1, scope: !265, file: !2, line: 160, type: !40)
!270 = !DILocalVariable(name: "ticks", arg: 2, scope: !265, file: !2, line: 160, type: !40)
!271 = !DILocation(line: 0, scope: !265)
!272 = !DILocation(line: 162, column: 15, scope: !265)
!273 = !DILocation(line: 162, column: 35, scope: !265)
!274 = !DILocation(line: 162, column: 43, scope: !265)
!275 = !DILocation(line: 162, column: 2, scope: !265)
!276 = distinct !DISubprogram(name: "get_filename", scope: !2, file: !2, line: 173, type: !277, scopeLine: 174, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !36, retainedNodes: !279)
!277 = !DISubroutineType(types: !278)
!278 = !{!117, !117}
!279 = !{!280, !281}
!280 = !DILocalVariable(name: "path", arg: 1, scope: !276, file: !2, line: 173, type: !117)
!281 = !DILocalVariable(name: "slash", scope: !276, file: !2, line: 175, type: !117)
!282 = !DILocation(line: 0, scope: !276)
!283 = !DILocation(line: 175, column: 23, scope: !276)
!284 = !DILocation(line: 181, column: 12, scope: !285)
!285 = distinct !DILexicalBlock(scope: !276, file: !2, line: 181, column: 6)
!286 = !DILocation(line: 181, column: 6, scope: !276)
!287 = !DILocation(line: 184, column: 1, scope: !276)
!288 = !DISubprogram(name: "strrchr", scope: !289, file: !289, line: 273, type: !290, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!289 = !DIFile(filename: "/usr/include/string.h", directory: "", checksumkind: CSK_MD5, checksum: "165db1185644f68894fa9e0d17055d70")
!290 = !DISubroutineType(types: !291)
!291 = !{!292, !117, !157}
!292 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!293 = distinct !DISubprogram(name: "xopen_for_read", scope: !2, file: !2, line: 205, type: !294, scopeLine: 206, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !36, retainedNodes: !306)
!294 = !DISubroutineType(types: !295)
!295 = !{!157, !117, !151, !296}
!296 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !297, size: 64)
!297 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "file_stream", file: !298, line: 130, size: 384, elements: !299)
!298 = !DIFile(filename: "programs/prog_util.h", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-6179wmjn/src", checksumkind: CSK_MD5, checksum: "6cf6e164bb979d17a4e9e050067e3467")
!299 = !{!300, !301, !302, !303, !304, !305}
!300 = !DIDerivedType(tag: DW_TAG_member, name: "fd", scope: !297, file: !298, line: 131, baseType: !157, size: 32)
!301 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !297, file: !298, line: 132, baseType: !292, size: 64, offset: 64)
!302 = !DIDerivedType(tag: DW_TAG_member, name: "is_standard_stream", scope: !297, file: !298, line: 133, baseType: !151, size: 8, offset: 128)
!303 = !DIDerivedType(tag: DW_TAG_member, name: "mmap_token", scope: !297, file: !298, line: 134, baseType: !39, size: 64, offset: 192)
!304 = !DIDerivedType(tag: DW_TAG_member, name: "mmap_mem", scope: !297, file: !298, line: 135, baseType: !39, size: 64, offset: 256)
!305 = !DIDerivedType(tag: DW_TAG_member, name: "mmap_size", scope: !297, file: !298, line: 136, baseType: !203, size: 64, offset: 320)
!306 = !{!307, !308, !309}
!307 = !DILocalVariable(name: "path", arg: 1, scope: !293, file: !2, line: 205, type: !117)
!308 = !DILocalVariable(name: "symlink_ok", arg: 2, scope: !293, file: !2, line: 205, type: !151)
!309 = !DILocalVariable(name: "strm", arg: 3, scope: !293, file: !2, line: 205, type: !296)
!310 = !DILocation(line: 0, scope: !293)
!311 = !DILocation(line: 207, column: 8, scope: !293)
!312 = !DILocation(line: 210, column: 11, scope: !313)
!313 = distinct !DILexicalBlock(scope: !293, file: !2, line: 210, column: 6)
!314 = !DILocation(line: 208, column: 17, scope: !293)
!315 = !DILocation(line: 210, column: 6, scope: !293)
!316 = !DILocation(line: 211, column: 28, scope: !317)
!317 = distinct !DILexicalBlock(scope: !313, file: !2, line: 210, column: 20)
!318 = !{!319, !320, i64 16}
!319 = !{!"file_stream", !162, i64 0, !167, i64 8, !320, i64 16, !167, i64 24, !167, i64 32, !242, i64 40}
!320 = !{!"_Bool", !163, i64 0}
!321 = !DILocation(line: 212, column: 9, scope: !317)
!322 = !DILocation(line: 212, column: 14, scope: !317)
!323 = !{!319, !167, i64 8}
!324 = !DILocation(line: 213, column: 12, scope: !317)
!325 = !{!319, !162, i64 0}
!326 = !DILocation(line: 217, column: 3, scope: !317)
!327 = !DILocation(line: 220, column: 27, scope: !293)
!328 = !DILocalVariable(name: "path", arg: 1, scope: !329, file: !2, line: 188, type: !117)
!329 = distinct !DISubprogram(name: "quote_path", scope: !2, file: !2, line: 188, type: !330, scopeLine: 189, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !36, retainedNodes: !332)
!330 = !DISubroutineType(types: !331)
!331 = !{!292, !117}
!332 = !{!328, !333, !334}
!333 = !DILocalVariable(name: "len", scope: !329, file: !2, line: 190, type: !203)
!334 = !DILocalVariable(name: "result", scope: !329, file: !2, line: 191, type: !292)
!335 = !DILocation(line: 0, scope: !329, inlinedAt: !336)
!336 = distinct !DILocation(line: 222, column: 15, scope: !293)
!337 = !DILocation(line: 190, column: 15, scope: !329, inlinedAt: !336)
!338 = !DILocation(line: 193, column: 32, scope: !329, inlinedAt: !336)
!339 = !DILocation(line: 0, scope: !200, inlinedAt: !340)
!340 = distinct !DILocation(line: 193, column: 11, scope: !329, inlinedAt: !336)
!341 = !DILocation(line: 102, column: 12, scope: !200, inlinedAt: !340)
!342 = !DILocation(line: 103, column: 8, scope: !211, inlinedAt: !340)
!343 = !DILocation(line: 103, column: 16, scope: !211, inlinedAt: !340)
!344 = !DILocation(line: 104, column: 7, scope: !211, inlinedAt: !340)
!345 = !DILocation(line: 104, column: 3, scope: !211, inlinedAt: !340)
!346 = !DILocation(line: 105, column: 8, scope: !216, inlinedAt: !340)
!347 = !DILocation(line: 105, column: 6, scope: !200, inlinedAt: !340)
!348 = !DILocation(line: 106, column: 3, scope: !216, inlinedAt: !340)
!349 = !DILocation(line: 194, column: 6, scope: !329, inlinedAt: !336)
!350 = !DILocation(line: 196, column: 12, scope: !329, inlinedAt: !336)
!351 = !{!163, !163, i64 0}
!352 = !DILocation(line: 197, column: 11, scope: !329, inlinedAt: !336)
!353 = !DILocation(line: 197, column: 2, scope: !329, inlinedAt: !336)
!354 = !DILocation(line: 198, column: 2, scope: !329, inlinedAt: !336)
!355 = !DILocation(line: 198, column: 18, scope: !329, inlinedAt: !336)
!356 = !DILocation(line: 199, column: 2, scope: !329, inlinedAt: !336)
!357 = !DILocation(line: 199, column: 22, scope: !329, inlinedAt: !336)
!358 = !DILocation(line: 200, column: 2, scope: !329, inlinedAt: !336)
!359 = !DILocation(line: 222, column: 8, scope: !293)
!360 = !DILocation(line: 222, column: 13, scope: !293)
!361 = !DILocation(line: 223, column: 17, scope: !362)
!362 = distinct !DILexicalBlock(scope: !293, file: !2, line: 223, column: 6)
!363 = !DILocation(line: 223, column: 6, scope: !293)
!364 = !DILocation(line: 226, column: 69, scope: !293)
!365 = !DILocation(line: 226, column: 13, scope: !293)
!366 = !DILocation(line: 226, column: 11, scope: !293)
!367 = !DILocation(line: 228, column: 15, scope: !368)
!368 = distinct !DILexicalBlock(scope: !293, file: !2, line: 228, column: 6)
!369 = !DILocation(line: 228, column: 6, scope: !293)
!370 = !DILocation(line: 229, column: 51, scope: !371)
!371 = distinct !DILexicalBlock(scope: !368, file: !2, line: 228, column: 20)
!372 = !DILocation(line: 229, column: 3, scope: !371)
!373 = !DILocation(line: 230, column: 14, scope: !371)
!374 = !DILocation(line: 230, column: 3, scope: !371)
!375 = !DILocation(line: 231, column: 3, scope: !371)
!376 = !DILocation(line: 239, column: 1, scope: !293)
!377 = !DISubprogram(name: "open", linkageName: "open64", scope: !378, file: !378, line: 212, type: !379, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!378 = !DIFile(filename: "/usr/include/fcntl.h", directory: "", checksumkind: CSK_MD5, checksum: "aa7b606679f16283f5b29fcd37124425")
!379 = !DISubroutineType(types: !380)
!380 = !{!157, !117, !157, null}
!381 = !DISubprogram(name: "free", scope: !221, file: !221, line: 687, type: !382, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!382 = !DISubroutineType(types: !383)
!383 = !{null, !39}
!384 = distinct !DISubprogram(name: "xopen_for_write", scope: !2, file: !2, line: 243, type: !294, scopeLine: 244, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !36, retainedNodes: !385)
!385 = !{!386, !387, !388, !389, !390, !391}
!386 = !DILocalVariable(name: "path", arg: 1, scope: !384, file: !2, line: 243, type: !117)
!387 = !DILocalVariable(name: "overwrite", arg: 2, scope: !384, file: !2, line: 243, type: !151)
!388 = !DILocalVariable(name: "strm", arg: 3, scope: !384, file: !2, line: 243, type: !296)
!389 = !DILocalVariable(name: "ret", scope: !384, file: !2, line: 245, type: !157)
!390 = !DILabel(scope: !384, name: "retry", file: !2, line: 265)
!391 = !DILabel(scope: !384, name: "err", file: !2, line: 297)
!392 = !DILocation(line: 0, scope: !384)
!393 = !DILocation(line: 247, column: 8, scope: !384)
!394 = !DILocation(line: 250, column: 11, scope: !395)
!395 = distinct !DILexicalBlock(scope: !384, file: !2, line: 250, column: 6)
!396 = !DILocation(line: 248, column: 17, scope: !384)
!397 = !DILocation(line: 250, column: 6, scope: !384)
!398 = !DILocation(line: 251, column: 28, scope: !399)
!399 = distinct !DILexicalBlock(scope: !395, file: !2, line: 250, column: 20)
!400 = !DILocation(line: 252, column: 9, scope: !399)
!401 = !DILocation(line: 252, column: 14, scope: !399)
!402 = !DILocation(line: 253, column: 12, scope: !399)
!403 = !DILocation(line: 257, column: 3, scope: !399)
!404 = !DILocation(line: 260, column: 27, scope: !384)
!405 = !DILocation(line: 0, scope: !329, inlinedAt: !406)
!406 = distinct !DILocation(line: 262, column: 15, scope: !384)
!407 = !DILocation(line: 190, column: 15, scope: !329, inlinedAt: !406)
!408 = !DILocation(line: 193, column: 32, scope: !329, inlinedAt: !406)
!409 = !DILocation(line: 0, scope: !200, inlinedAt: !410)
!410 = distinct !DILocation(line: 193, column: 11, scope: !329, inlinedAt: !406)
!411 = !DILocation(line: 102, column: 12, scope: !200, inlinedAt: !410)
!412 = !DILocation(line: 103, column: 8, scope: !211, inlinedAt: !410)
!413 = !DILocation(line: 103, column: 16, scope: !211, inlinedAt: !410)
!414 = !DILocation(line: 104, column: 7, scope: !211, inlinedAt: !410)
!415 = !DILocation(line: 104, column: 3, scope: !211, inlinedAt: !410)
!416 = !DILocation(line: 105, column: 8, scope: !216, inlinedAt: !410)
!417 = !DILocation(line: 105, column: 6, scope: !200, inlinedAt: !410)
!418 = !DILocation(line: 106, column: 3, scope: !216, inlinedAt: !410)
!419 = !DILocation(line: 194, column: 6, scope: !329, inlinedAt: !406)
!420 = !DILocation(line: 196, column: 12, scope: !329, inlinedAt: !406)
!421 = !DILocation(line: 197, column: 11, scope: !329, inlinedAt: !406)
!422 = !DILocation(line: 197, column: 2, scope: !329, inlinedAt: !406)
!423 = !DILocation(line: 198, column: 2, scope: !329, inlinedAt: !406)
!424 = !DILocation(line: 198, column: 18, scope: !329, inlinedAt: !406)
!425 = !DILocation(line: 199, column: 2, scope: !329, inlinedAt: !406)
!426 = !DILocation(line: 199, column: 22, scope: !329, inlinedAt: !406)
!427 = !DILocation(line: 200, column: 2, scope: !329, inlinedAt: !406)
!428 = !DILocation(line: 262, column: 8, scope: !384)
!429 = !DILocation(line: 262, column: 13, scope: !384)
!430 = !DILocation(line: 263, column: 17, scope: !431)
!431 = distinct !DILexicalBlock(scope: !384, file: !2, line: 263, column: 6)
!432 = !DILocation(line: 263, column: 6, scope: !384)
!433 = !DILocation(line: 265, column: 1, scope: !384)
!434 = !DILocation(line: 266, column: 13, scope: !384)
!435 = !DILocation(line: 266, column: 11, scope: !384)
!436 = !DILocation(line: 268, column: 15, scope: !437)
!437 = distinct !DILexicalBlock(scope: !384, file: !2, line: 268, column: 6)
!438 = !DILocation(line: 268, column: 6, scope: !384)
!439 = !DILocation(line: 269, column: 7, scope: !440)
!440 = distinct !DILexicalBlock(scope: !441, file: !2, line: 269, column: 7)
!441 = distinct !DILexicalBlock(scope: !437, file: !2, line: 268, column: 20)
!442 = !DILocation(line: 269, column: 13, scope: !440)
!443 = !DILocation(line: 269, column: 7, scope: !441)
!444 = !DILocation(line: 270, column: 52, scope: !445)
!445 = distinct !DILexicalBlock(scope: !440, file: !2, line: 269, column: 24)
!446 = !DILocation(line: 270, column: 4, scope: !445)
!447 = !DILocation(line: 271, column: 4, scope: !445)
!448 = !DILocation(line: 273, column: 7, scope: !441)
!449 = !DILocation(line: 274, column: 9, scope: !450)
!450 = distinct !DILexicalBlock(scope: !451, file: !2, line: 274, column: 8)
!451 = distinct !DILexicalBlock(scope: !452, file: !2, line: 273, column: 19)
!452 = distinct !DILexicalBlock(scope: !441, file: !2, line: 273, column: 7)
!453 = !DILocation(line: 274, column: 31, scope: !450)
!454 = !DILocation(line: 274, column: 35, scope: !450)
!455 = !DILocation(line: 274, column: 8, scope: !451)
!456 = !DILocation(line: 276, column: 15, scope: !457)
!457 = distinct !DILexicalBlock(scope: !450, file: !2, line: 274, column: 57)
!458 = !DILocation(line: 275, column: 5, scope: !457)
!459 = !DILocation(line: 278, column: 5, scope: !457)
!460 = !DILocation(line: 280, column: 12, scope: !451)
!461 = !DILocation(line: 282, column: 5, scope: !451)
!462 = !DILocation(line: 282, column: 36, scope: !451)
!463 = !DILocation(line: 280, column: 4, scope: !451)
!464 = !DILocation(line: 49, column: 16, scope: !465, inlinedAt: !469)
!465 = distinct !DISubprogram(name: "getchar", scope: !466, file: !466, line: 47, type: !467, scopeLine: 48, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !36)
!466 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/stdio.h", directory: "", checksumkind: CSK_MD5, checksum: "482f6cda8975d1ad2408a10cdc1e14ac")
!467 = !DISubroutineType(types: !468)
!468 = !{!157}
!469 = distinct !DILocation(line: 283, column: 8, scope: !470)
!470 = distinct !DILexicalBlock(scope: !451, file: !2, line: 283, column: 8)
!471 = !DILocation(line: 49, column: 10, scope: !465, inlinedAt: !469)
!472 = !DILocation(line: 283, column: 18, scope: !470)
!473 = !DILocation(line: 283, column: 8, scope: !451)
!474 = !DILocation(line: 284, column: 5, scope: !475)
!475 = distinct !DILexicalBlock(scope: !470, file: !2, line: 283, column: 26)
!476 = !DILocation(line: 285, column: 5, scope: !475)
!477 = !DILocation(line: 288, column: 7, scope: !478)
!478 = distinct !DILexicalBlock(scope: !441, file: !2, line: 288, column: 7)
!479 = !DILocation(line: 288, column: 21, scope: !478)
!480 = !DILocation(line: 288, column: 7, scope: !441)
!481 = !DILocation(line: 289, column: 44, scope: !482)
!482 = distinct !DILexicalBlock(scope: !478, file: !2, line: 288, column: 27)
!483 = !DILocation(line: 289, column: 4, scope: !482)
!484 = !DILocation(line: 290, column: 4, scope: !482)
!485 = !DILocation(line: 297, column: 1, scope: !384)
!486 = !DILocation(line: 298, column: 13, scope: !384)
!487 = !DILocation(line: 298, column: 2, scope: !384)
!488 = !DILocation(line: 299, column: 2, scope: !384)
!489 = !DILocation(line: 300, column: 1, scope: !384)
!490 = !DISubprogram(name: "__errno_location", scope: !491, file: !491, line: 37, type: !492, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!491 = !DIFile(filename: "/usr/include/errno.h", directory: "", checksumkind: CSK_MD5, checksum: "047d5cf117ed2ec1460c1b2e072a4e50")
!492 = !DISubroutineType(types: !493)
!493 = !{!494}
!494 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !157, size: 64)
!495 = !DISubprogram(name: "isatty", scope: !496, file: !496, line: 809, type: !497, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!496 = !DIFile(filename: "/usr/include/unistd.h", directory: "", checksumkind: CSK_MD5, checksum: "877e832a8bb8424f9180387a13787475")
!497 = !DISubroutineType(types: !498)
!498 = !{!157, !157}
!499 = !DISubprogram(name: "fprintf", scope: !500, file: !500, line: 357, type: !501, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!500 = !DIFile(filename: "/usr/include/stdio.h", directory: "", checksumkind: CSK_MD5, checksum: "1e435c46987a169d9f9186f63a512303")
!501 = !DISubroutineType(types: !502)
!502 = !{!157, !503, !552, null}
!503 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !504)
!504 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !505, size: 64)
!505 = !DIDerivedType(tag: DW_TAG_typedef, name: "FILE", file: !506, line: 7, baseType: !507)
!506 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/types/FILE.h", directory: "", checksumkind: CSK_MD5, checksum: "571f9fb6223c42439075fdde11a0de5d")
!507 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_IO_FILE", file: !508, line: 49, size: 1728, elements: !509)
!508 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/types/struct_FILE.h", directory: "", checksumkind: CSK_MD5, checksum: "7a6d4a00a37ee6b9a40cd04bd01f5d00")
!509 = !{!510, !511, !512, !513, !514, !515, !516, !517, !518, !519, !520, !521, !522, !525, !527, !528, !529, !531, !533, !535, !536, !539, !541, !544, !547, !548, !549, !550, !551}
!510 = !DIDerivedType(tag: DW_TAG_member, name: "_flags", scope: !507, file: !508, line: 51, baseType: !157, size: 32)
!511 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_read_ptr", scope: !507, file: !508, line: 54, baseType: !292, size: 64, offset: 64)
!512 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_read_end", scope: !507, file: !508, line: 55, baseType: !292, size: 64, offset: 128)
!513 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_read_base", scope: !507, file: !508, line: 56, baseType: !292, size: 64, offset: 192)
!514 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_write_base", scope: !507, file: !508, line: 57, baseType: !292, size: 64, offset: 256)
!515 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_write_ptr", scope: !507, file: !508, line: 58, baseType: !292, size: 64, offset: 320)
!516 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_write_end", scope: !507, file: !508, line: 59, baseType: !292, size: 64, offset: 384)
!517 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_buf_base", scope: !507, file: !508, line: 60, baseType: !292, size: 64, offset: 448)
!518 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_buf_end", scope: !507, file: !508, line: 61, baseType: !292, size: 64, offset: 512)
!519 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_save_base", scope: !507, file: !508, line: 64, baseType: !292, size: 64, offset: 576)
!520 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_backup_base", scope: !507, file: !508, line: 65, baseType: !292, size: 64, offset: 640)
!521 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_save_end", scope: !507, file: !508, line: 66, baseType: !292, size: 64, offset: 704)
!522 = !DIDerivedType(tag: DW_TAG_member, name: "_markers", scope: !507, file: !508, line: 68, baseType: !523, size: 64, offset: 768)
!523 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !524, size: 64)
!524 = !DICompositeType(tag: DW_TAG_structure_type, name: "_IO_marker", file: !508, line: 36, flags: DIFlagFwdDecl)
!525 = !DIDerivedType(tag: DW_TAG_member, name: "_chain", scope: !507, file: !508, line: 70, baseType: !526, size: 64, offset: 832)
!526 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !507, size: 64)
!527 = !DIDerivedType(tag: DW_TAG_member, name: "_fileno", scope: !507, file: !508, line: 72, baseType: !157, size: 32, offset: 896)
!528 = !DIDerivedType(tag: DW_TAG_member, name: "_flags2", scope: !507, file: !508, line: 73, baseType: !157, size: 32, offset: 928)
!529 = !DIDerivedType(tag: DW_TAG_member, name: "_old_offset", scope: !507, file: !508, line: 74, baseType: !530, size: 64, offset: 960)
!530 = !DIDerivedType(tag: DW_TAG_typedef, name: "__off_t", file: !45, line: 152, baseType: !232)
!531 = !DIDerivedType(tag: DW_TAG_member, name: "_cur_column", scope: !507, file: !508, line: 77, baseType: !532, size: 16, offset: 1024)
!532 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!533 = !DIDerivedType(tag: DW_TAG_member, name: "_vtable_offset", scope: !507, file: !508, line: 78, baseType: !534, size: 8, offset: 1040)
!534 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!535 = !DIDerivedType(tag: DW_TAG_member, name: "_shortbuf", scope: !507, file: !508, line: 79, baseType: !79, size: 8, offset: 1048)
!536 = !DIDerivedType(tag: DW_TAG_member, name: "_lock", scope: !507, file: !508, line: 81, baseType: !537, size: 64, offset: 1088)
!537 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !538, size: 64)
!538 = !DIDerivedType(tag: DW_TAG_typedef, name: "_IO_lock_t", file: !508, line: 43, baseType: null)
!539 = !DIDerivedType(tag: DW_TAG_member, name: "_offset", scope: !507, file: !508, line: 89, baseType: !540, size: 64, offset: 1152)
!540 = !DIDerivedType(tag: DW_TAG_typedef, name: "__off64_t", file: !45, line: 153, baseType: !232)
!541 = !DIDerivedType(tag: DW_TAG_member, name: "_codecvt", scope: !507, file: !508, line: 91, baseType: !542, size: 64, offset: 1216)
!542 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !543, size: 64)
!543 = !DICompositeType(tag: DW_TAG_structure_type, name: "_IO_codecvt", file: !508, line: 37, flags: DIFlagFwdDecl)
!544 = !DIDerivedType(tag: DW_TAG_member, name: "_wide_data", scope: !507, file: !508, line: 92, baseType: !545, size: 64, offset: 1280)
!545 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !546, size: 64)
!546 = !DICompositeType(tag: DW_TAG_structure_type, name: "_IO_wide_data", file: !508, line: 38, flags: DIFlagFwdDecl)
!547 = !DIDerivedType(tag: DW_TAG_member, name: "_freeres_list", scope: !507, file: !508, line: 93, baseType: !526, size: 64, offset: 1344)
!548 = !DIDerivedType(tag: DW_TAG_member, name: "_freeres_buf", scope: !507, file: !508, line: 94, baseType: !39, size: 64, offset: 1408)
!549 = !DIDerivedType(tag: DW_TAG_member, name: "__pad5", scope: !507, file: !508, line: 95, baseType: !203, size: 64, offset: 1472)
!550 = !DIDerivedType(tag: DW_TAG_member, name: "_mode", scope: !507, file: !508, line: 96, baseType: !157, size: 32, offset: 1536)
!551 = !DIDerivedType(tag: DW_TAG_member, name: "_unused2", scope: !507, file: !508, line: 98, baseType: !55, size: 160, offset: 1568)
!552 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !117)
!553 = !DISubprogram(name: "unlink", scope: !496, file: !496, line: 858, type: !554, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!554 = !DISubroutineType(types: !555)
!555 = !{!157, !117}
!556 = distinct !DISubprogram(name: "map_file_contents", scope: !2, file: !2, line: 348, type: !557, scopeLine: 349, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !36, retainedNodes: !559)
!557 = !DISubroutineType(types: !558)
!558 = !{!157, !296, !40}
!559 = !{!560, !561}
!560 = !DILocalVariable(name: "strm", arg: 1, scope: !556, file: !2, line: 348, type: !296)
!561 = !DILocalVariable(name: "size", arg: 2, scope: !556, file: !2, line: 348, type: !40)
!562 = !DILocation(line: 0, scope: !556)
!563 = !DILocation(line: 350, column: 11, scope: !564)
!564 = distinct !DILexicalBlock(scope: !556, file: !2, line: 350, column: 6)
!565 = !DILocation(line: 350, column: 6, scope: !556)
!566 = !DILocation(line: 351, column: 10, scope: !564)
!567 = !DILocation(line: 351, column: 3, scope: !564)
!568 = !DILocation(line: 380, column: 65, scope: !556)
!569 = !DILocation(line: 380, column: 19, scope: !556)
!570 = !DILocation(line: 380, column: 8, scope: !556)
!571 = !DILocation(line: 380, column: 17, scope: !556)
!572 = !{!319, !167, i64 32}
!573 = !DILocation(line: 381, column: 21, scope: !574)
!574 = distinct !DILexicalBlock(scope: !556, file: !2, line: 381, column: 6)
!575 = !DILocation(line: 381, column: 6, scope: !556)
!576 = !DILocation(line: 382, column: 18, scope: !577)
!577 = distinct !DILexicalBlock(scope: !574, file: !2, line: 381, column: 36)
!578 = !DILocation(line: 383, column: 7, scope: !579)
!579 = distinct !DILexicalBlock(scope: !577, file: !2, line: 383, column: 7)
!580 = !DILocation(line: 383, column: 7, scope: !577)
!581 = !DILocation(line: 384, column: 11, scope: !579)
!582 = !DILocation(line: 384, column: 4, scope: !579)
!583 = !DILocation(line: 387, column: 25, scope: !584)
!584 = distinct !DILexicalBlock(scope: !585, file: !2, line: 385, column: 24)
!585 = distinct !DILexicalBlock(scope: !577, file: !2, line: 385, column: 7)
!586 = !DILocation(line: 386, column: 4, scope: !584)
!587 = !DILocation(line: 388, column: 3, scope: !584)
!588 = !DILocation(line: 390, column: 13, scope: !589)
!589 = distinct !DILexicalBlock(scope: !585, file: !2, line: 388, column: 10)
!590 = !DILocation(line: 389, column: 4, scope: !589)
!591 = !DILocation(line: 398, column: 8, scope: !556)
!592 = !DILocation(line: 398, column: 19, scope: !556)
!593 = !{!319, !167, i64 24}
!594 = !DILocation(line: 401, column: 8, scope: !556)
!595 = !DILocation(line: 401, column: 18, scope: !556)
!596 = !{!319, !242, i64 40}
!597 = !DILocation(line: 402, column: 2, scope: !556)
!598 = !DILocation(line: 403, column: 1, scope: !556)
!599 = distinct !DISubprogram(name: "read_full_contents", scope: !2, file: !2, line: 304, type: !600, scopeLine: 305, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !36, retainedNodes: !602)
!600 = !DISubroutineType(types: !601)
!601 = !{!157, !296}
!602 = !{!603, !604, !605, !606, !607, !608, !612, !613}
!603 = !DILocalVariable(name: "strm", arg: 1, scope: !599, file: !2, line: 304, type: !296)
!604 = !DILocalVariable(name: "filled", scope: !599, file: !2, line: 306, type: !203)
!605 = !DILocalVariable(name: "capacity", scope: !599, file: !2, line: 307, type: !203)
!606 = !DILocalVariable(name: "buf", scope: !599, file: !2, line: 308, type: !292)
!607 = !DILocalVariable(name: "ret", scope: !599, file: !2, line: 309, type: !157)
!608 = !DILocalVariable(name: "newbuf", scope: !609, file: !2, line: 316, type: !292)
!609 = distinct !DILexicalBlock(scope: !610, file: !2, line: 315, column: 27)
!610 = distinct !DILexicalBlock(scope: !611, file: !2, line: 315, column: 7)
!611 = distinct !DILexicalBlock(scope: !599, file: !2, line: 314, column: 5)
!612 = !DILabel(scope: !599, name: "err", file: !2, line: 336)
!613 = !DILabel(scope: !599, name: "oom", file: !2, line: 339)
!614 = !DILocation(line: 0, scope: !599)
!615 = !DILocation(line: 0, scope: !200, inlinedAt: !616)
!616 = distinct !DILocation(line: 311, column: 8, scope: !599)
!617 = !DILocation(line: 102, column: 12, scope: !200, inlinedAt: !616)
!618 = !DILocation(line: 105, column: 8, scope: !216, inlinedAt: !616)
!619 = !DILocation(line: 105, column: 6, scope: !200, inlinedAt: !616)
!620 = !DILocation(line: 314, column: 2, scope: !599)
!621 = !DILocation(line: 106, column: 3, scope: !216, inlinedAt: !616)
!622 = !DILocation(line: 312, column: 6, scope: !599)
!623 = !DILocation(line: 307, column: 9, scope: !599)
!624 = !DILocation(line: 311, column: 6, scope: !599)
!625 = !DILocation(line: 315, column: 14, scope: !610)
!626 = !DILocation(line: 315, column: 7, scope: !611)
!627 = !DILocation(line: 318, column: 17, scope: !628)
!628 = distinct !DILexicalBlock(scope: !609, file: !2, line: 318, column: 8)
!629 = !DILocation(line: 318, column: 8, scope: !609)
!630 = !DILocation(line: 320, column: 13, scope: !609)
!631 = !DILocation(line: 321, column: 13, scope: !609)
!632 = !DILocation(line: 0, scope: !609)
!633 = !DILocation(line: 322, column: 15, scope: !634)
!634 = distinct !DILexicalBlock(scope: !609, file: !2, line: 322, column: 8)
!635 = !DILocation(line: 0, scope: !610)
!636 = !DILocation(line: 326, column: 44, scope: !611)
!637 = !DILocalVariable(name: "strm", arg: 1, scope: !638, file: !2, line: 410, type: !296)
!638 = distinct !DISubprogram(name: "xread", scope: !2, file: !2, line: 410, type: !639, scopeLine: 411, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !36, retainedNodes: !643)
!639 = !DISubroutineType(types: !640)
!640 = !{!641, !296, !39, !203}
!641 = !DIDerivedType(tag: DW_TAG_typedef, name: "ssize_t", file: !500, line: 78, baseType: !642)
!642 = !DIDerivedType(tag: DW_TAG_typedef, name: "__ssize_t", file: !45, line: 194, baseType: !232)
!643 = !{!637, !644, !645, !646, !647, !648}
!644 = !DILocalVariable(name: "buf", arg: 2, scope: !638, file: !2, line: 410, type: !39)
!645 = !DILocalVariable(name: "count", arg: 3, scope: !638, file: !2, line: 410, type: !203)
!646 = !DILocalVariable(name: "p", scope: !638, file: !2, line: 412, type: !292)
!647 = !DILocalVariable(name: "orig_count", scope: !638, file: !2, line: 413, type: !203)
!648 = !DILocalVariable(name: "res", scope: !649, file: !2, line: 416, type: !641)
!649 = distinct !DILexicalBlock(scope: !638, file: !2, line: 415, column: 21)
!650 = !DILocation(line: 0, scope: !638, inlinedAt: !651)
!651 = distinct !DILocation(line: 326, column: 9, scope: !611)
!652 = !DILocation(line: 415, column: 15, scope: !638, inlinedAt: !651)
!653 = !DILocation(line: 415, column: 2, scope: !638, inlinedAt: !651)
!654 = !DILocation(line: 326, column: 22, scope: !611)
!655 = !DILocation(line: 416, column: 28, scope: !649, inlinedAt: !651)
!656 = !DILocation(line: 416, column: 35, scope: !649, inlinedAt: !651)
!657 = !DILocation(line: 416, column: 17, scope: !649, inlinedAt: !651)
!658 = !DILocation(line: 0, scope: !649, inlinedAt: !651)
!659 = !DILocation(line: 417, column: 11, scope: !660, inlinedAt: !651)
!660 = distinct !DILexicalBlock(scope: !649, file: !2, line: 417, column: 7)
!661 = !DILocation(line: 417, column: 7, scope: !649, inlinedAt: !651)
!662 = !DILocation(line: 419, column: 11, scope: !663, inlinedAt: !651)
!663 = distinct !DILexicalBlock(scope: !649, file: !2, line: 419, column: 7)
!664 = !DILocation(line: 419, column: 7, scope: !649, inlinedAt: !651)
!665 = !DILocation(line: 420, column: 8, scope: !666, inlinedAt: !651)
!666 = distinct !DILexicalBlock(scope: !667, file: !2, line: 420, column: 8)
!667 = distinct !DILexicalBlock(scope: !663, file: !2, line: 419, column: 16)
!668 = !DILocation(line: 420, column: 24, scope: !666, inlinedAt: !651)
!669 = distinct !{!669, !653, !670, !671}
!670 = !DILocation(line: 427, column: 2, scope: !638, inlinedAt: !651)
!671 = !{!"llvm.loop.unroll.disable"}
!672 = !DILocation(line: 422, column: 46, scope: !667, inlinedAt: !651)
!673 = !DILocation(line: 422, column: 4, scope: !667, inlinedAt: !651)
!674 = !DILocation(line: 423, column: 4, scope: !667, inlinedAt: !651)
!675 = !DILocation(line: 425, column: 5, scope: !649, inlinedAt: !651)
!676 = !DILocation(line: 426, column: 9, scope: !649, inlinedAt: !651)
!677 = distinct !{!677, !653, !670, !671}
!678 = !DILocation(line: 428, column: 20, scope: !638, inlinedAt: !651)
!679 = !DILocation(line: 428, column: 2, scope: !638, inlinedAt: !651)
!680 = !DILocation(line: 326, column: 9, scope: !611)
!681 = !DILocation(line: 327, column: 11, scope: !682)
!682 = distinct !DILexicalBlock(scope: !611, file: !2, line: 327, column: 7)
!683 = !DILocation(line: 327, column: 7, scope: !611)
!684 = !DILocation(line: 329, column: 10, scope: !611)
!685 = !DILocation(line: 330, column: 15, scope: !599)
!686 = !DILocation(line: 330, column: 2, scope: !611)
!687 = distinct !{!687, !620, !688, !671}
!688 = !DILocation(line: 330, column: 19, scope: !599)
!689 = !DILocation(line: 332, column: 8, scope: !599)
!690 = !DILocation(line: 332, column: 17, scope: !599)
!691 = !DILocation(line: 333, column: 8, scope: !599)
!692 = !DILocation(line: 333, column: 18, scope: !599)
!693 = !DILocation(line: 334, column: 2, scope: !599)
!694 = !DILocation(line: 336, column: 1, scope: !599)
!695 = !DILocation(line: 337, column: 2, scope: !599)
!696 = !DILocation(line: 338, column: 2, scope: !599)
!697 = !DILocation(line: 339, column: 1, scope: !599)
!698 = !DILocation(line: 341, column: 54, scope: !599)
!699 = !DILocation(line: 340, column: 2, scope: !599)
!700 = !DILocation(line: 343, column: 2, scope: !599)
!701 = !DILocation(line: 344, column: 1, scope: !599)
!702 = !DISubprogram(name: "mmap", linkageName: "mmap64", scope: !703, file: !703, line: 61, type: !704, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!703 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/sys/mman.h", directory: "", checksumkind: CSK_MD5, checksum: "64e45994f192915f7be4ea1b04420e3e")
!704 = !DISubroutineType(types: !705)
!705 = !{!39, !39, !203, !157, !157, !157, !540}
!706 = !DILocation(line: 0, scope: !638)
!707 = !DILocation(line: 415, column: 15, scope: !638)
!708 = !DILocation(line: 415, column: 2, scope: !638)
!709 = !DILocation(line: 416, column: 28, scope: !649)
!710 = !DILocation(line: 416, column: 35, scope: !649)
!711 = !DILocation(line: 416, column: 17, scope: !649)
!712 = !DILocation(line: 0, scope: !649)
!713 = !DILocation(line: 417, column: 11, scope: !660)
!714 = !DILocation(line: 417, column: 7, scope: !649)
!715 = !DILocation(line: 419, column: 11, scope: !663)
!716 = !DILocation(line: 419, column: 7, scope: !649)
!717 = !DILocation(line: 420, column: 8, scope: !666)
!718 = !DILocation(line: 420, column: 24, scope: !666)
!719 = distinct !{!719, !708, !720, !671}
!720 = !DILocation(line: 427, column: 2, scope: !638)
!721 = !DILocation(line: 422, column: 46, scope: !667)
!722 = !DILocation(line: 422, column: 4, scope: !667)
!723 = !DILocation(line: 423, column: 4, scope: !667)
!724 = !DILocation(line: 425, column: 5, scope: !649)
!725 = !DILocation(line: 426, column: 9, scope: !649)
!726 = !DILocation(line: 428, column: 20, scope: !638)
!727 = !DILocation(line: 428, column: 2, scope: !638)
!728 = !DILocation(line: 429, column: 1, scope: !638)
!729 = !DISubprogram(name: "read", scope: !496, file: !496, line: 371, type: !730, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!730 = !DISubroutineType(types: !731)
!731 = !{!641, !157, !39, !203}
!732 = distinct !DISubprogram(name: "full_write", scope: !2, file: !2, line: 433, type: !733, scopeLine: 434, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !36, retainedNodes: !737)
!733 = !DISubroutineType(types: !734)
!734 = !{!157, !296, !735, !203}
!735 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !736, size: 64)
!736 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!737 = !{!738, !739, !740, !741, !742}
!738 = !DILocalVariable(name: "strm", arg: 1, scope: !732, file: !2, line: 433, type: !296)
!739 = !DILocalVariable(name: "buf", arg: 2, scope: !732, file: !2, line: 433, type: !735)
!740 = !DILocalVariable(name: "count", arg: 3, scope: !732, file: !2, line: 433, type: !203)
!741 = !DILocalVariable(name: "p", scope: !732, file: !2, line: 435, type: !117)
!742 = !DILocalVariable(name: "res", scope: !743, file: !2, line: 438, type: !641)
!743 = distinct !DILexicalBlock(scope: !732, file: !2, line: 437, column: 21)
!744 = !DILocation(line: 0, scope: !732)
!745 = !DILocation(line: 437, column: 2, scope: !732)
!746 = !DILocation(line: 435, column: 14, scope: !732)
!747 = !DILocation(line: 437, column: 15, scope: !732)
!748 = !DILocation(line: 438, column: 29, scope: !743)
!749 = !DILocation(line: 438, column: 36, scope: !743)
!750 = !DILocation(line: 438, column: 17, scope: !743)
!751 = !DILocation(line: 0, scope: !743)
!752 = !DILocation(line: 439, column: 11, scope: !753)
!753 = distinct !DILexicalBlock(scope: !743, file: !2, line: 439, column: 7)
!754 = !DILocation(line: 439, column: 7, scope: !743)
!755 = !DILocation(line: 440, column: 44, scope: !756)
!756 = distinct !DILexicalBlock(scope: !753, file: !2, line: 439, column: 17)
!757 = !DILocation(line: 440, column: 4, scope: !756)
!758 = !DILocation(line: 441, column: 4, scope: !756)
!759 = !DILocation(line: 443, column: 5, scope: !743)
!760 = !DILocation(line: 444, column: 9, scope: !743)
!761 = !DILocation(line: 445, column: 2, scope: !732)
!762 = distinct !{!762, !745, !761, !671}
!763 = !DILocation(line: 447, column: 1, scope: !732)
!764 = !DISubprogram(name: "write", scope: !496, file: !496, line: 378, type: !765, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!765 = !DISubroutineType(types: !766)
!766 = !{!641, !157, !735, !203}
!767 = distinct !DISubprogram(name: "xclose", scope: !2, file: !2, line: 451, type: !600, scopeLine: 452, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !36, retainedNodes: !768)
!768 = !{!769, !770}
!769 = !DILocalVariable(name: "strm", arg: 1, scope: !767, file: !2, line: 451, type: !296)
!770 = !DILocalVariable(name: "ret", scope: !767, file: !2, line: 453, type: !157)
!771 = !DILocation(line: 0, scope: !767)
!772 = !DILocation(line: 455, column: 13, scope: !773)
!773 = distinct !DILexicalBlock(scope: !767, file: !2, line: 455, column: 6)
!774 = !{i8 0, i8 2}
!775 = !{}
!776 = !DILocation(line: 455, column: 6, scope: !767)
!777 = !DILocation(line: 456, column: 19, scope: !778)
!778 = distinct !DILexicalBlock(scope: !779, file: !2, line: 456, column: 7)
!779 = distinct !DILexicalBlock(scope: !773, file: !2, line: 455, column: 33)
!780 = !DILocation(line: 456, column: 7, scope: !778)
!781 = !DILocation(line: 456, column: 23, scope: !778)
!782 = !DILocation(line: 456, column: 7, scope: !779)
!783 = !DILocation(line: 457, column: 41, scope: !784)
!784 = distinct !DILexicalBlock(scope: !778, file: !2, line: 456, column: 29)
!785 = !DILocation(line: 457, column: 4, scope: !784)
!786 = !DILocation(line: 459, column: 3, scope: !784)
!787 = !DILocation(line: 460, column: 14, scope: !779)
!788 = !DILocation(line: 460, column: 3, scope: !779)
!789 = !DILocation(line: 461, column: 2, scope: !779)
!790 = !DILocation(line: 463, column: 12, scope: !791)
!791 = distinct !DILexicalBlock(scope: !767, file: !2, line: 463, column: 6)
!792 = !DILocation(line: 463, column: 23, scope: !791)
!793 = !DILocation(line: 0, scope: !791)
!794 = !DILocation(line: 463, column: 6, scope: !767)
!795 = !DILocation(line: 468, column: 32, scope: !796)
!796 = distinct !DILexicalBlock(scope: !791, file: !2, line: 463, column: 32)
!797 = !DILocation(line: 468, column: 3, scope: !796)
!798 = !DILocation(line: 470, column: 20, scope: !796)
!799 = !DILocation(line: 471, column: 2, scope: !796)
!800 = !DILocation(line: 472, column: 3, scope: !801)
!801 = distinct !DILexicalBlock(scope: !791, file: !2, line: 471, column: 9)
!802 = !DILocation(line: 474, column: 8, scope: !767)
!803 = !DILocation(line: 474, column: 17, scope: !767)
!804 = !DILocation(line: 475, column: 11, scope: !767)
!805 = !DILocation(line: 476, column: 8, scope: !767)
!806 = !DILocation(line: 476, column: 13, scope: !767)
!807 = !DILocation(line: 477, column: 2, scope: !767)
!808 = !DISubprogram(name: "close", scope: !496, file: !496, line: 358, type: !497, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!809 = !DISubprogram(name: "munmap", scope: !703, file: !703, line: 76, type: !810, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!810 = !DISubroutineType(types: !811)
!811 = !{!157, !39, !203}
!812 = distinct !DISubprogram(name: "parse_compression_level", scope: !2, file: !2, line: 485, type: !813, scopeLine: 486, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !36, retainedNodes: !815)
!813 = !DISubroutineType(types: !814)
!814 = !{!157, !4, !117}
!815 = !{!816, !817, !818, !819}
!816 = !DILocalVariable(name: "opt_char", arg: 1, scope: !812, file: !2, line: 485, type: !4)
!817 = !DILocalVariable(name: "arg", arg: 2, scope: !812, file: !2, line: 485, type: !117)
!818 = !DILocalVariable(name: "level", scope: !812, file: !2, line: 487, type: !46)
!819 = !DILocalVariable(name: "p", scope: !812, file: !2, line: 488, type: !117)
!820 = !DILocation(line: 0, scope: !812)
!821 = !DILocation(line: 487, column: 24, scope: !812)
!822 = !DILocation(line: 487, column: 33, scope: !812)
!823 = !DILocation(line: 490, column: 10, scope: !824)
!824 = distinct !DILexicalBlock(scope: !812, file: !2, line: 490, column: 6)
!825 = !DILocation(line: 490, column: 6, scope: !812)
!826 = !DILocation(line: 493, column: 16, scope: !827)
!827 = distinct !DILexicalBlock(scope: !828, file: !2, line: 493, column: 2)
!828 = distinct !DILexicalBlock(scope: !812, file: !2, line: 493, column: 2)
!829 = !DILocation(line: 493, column: 26, scope: !827)
!830 = !DILocation(line: 494, column: 18, scope: !827)
!831 = !DILocation(line: 494, column: 30, scope: !827)
!832 = !DILocation(line: 494, column: 24, scope: !827)
!833 = !DILocation(line: 493, column: 41, scope: !827)
!834 = distinct !{!834, !835, !836, !671}
!835 = !DILocation(line: 493, column: 2, scope: !828)
!836 = !DILocation(line: 494, column: 35, scope: !828)
!837 = !DILocation(line: 496, column: 16, scope: !838)
!838 = distinct !DILexicalBlock(scope: !812, file: !2, line: 496, column: 6)
!839 = !DILocation(line: 497, column: 3, scope: !840)
!840 = distinct !DILexicalBlock(scope: !838, file: !2, line: 496, column: 45)
!841 = !DILocation(line: 499, column: 3, scope: !840)
!842 = !DILocation(line: 502, column: 9, scope: !812)
!843 = !DILocation(line: 502, column: 2, scope: !812)
!844 = !DILocation(line: 503, column: 1, scope: !812)
!845 = distinct !DISubprogram(name: "alloc_compressor", scope: !2, file: !2, line: 507, type: !846, scopeLine: 508, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !36, retainedNodes: !851)
!846 = !DISubroutineType(types: !847)
!847 = !{!848, !157}
!848 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !849, size: 64)
!849 = !DICompositeType(tag: DW_TAG_structure_type, name: "libdeflate_compressor", file: !850, line: 38, flags: DIFlagFwdDecl)
!850 = !DIFile(filename: "./libdeflate.h", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-6179wmjn/src", checksumkind: CSK_MD5, checksum: "a38c1975a166b4592476e0a59888dd91")
!851 = !{!852, !853}
!852 = !DILocalVariable(name: "level", arg: 1, scope: !845, file: !2, line: 507, type: !157)
!853 = !DILocalVariable(name: "c", scope: !845, file: !2, line: 509, type: !848)
!854 = !DILocation(line: 0, scope: !845)
!855 = !DILocation(line: 511, column: 6, scope: !845)
!856 = !DILocation(line: 512, column: 8, scope: !857)
!857 = distinct !DILexicalBlock(scope: !845, file: !2, line: 512, column: 6)
!858 = !DILocation(line: 512, column: 6, scope: !845)
!859 = !DILocation(line: 513, column: 3, scope: !860)
!860 = distinct !DILexicalBlock(scope: !857, file: !2, line: 512, column: 17)
!861 = !DILocation(line: 515, column: 2, scope: !860)
!862 = !DILocation(line: 516, column: 2, scope: !845)
!863 = !DISubprogram(name: "libdeflate_alloc_compressor", scope: !850, file: !850, line: 55, type: !846, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!864 = distinct !DISubprogram(name: "alloc_decompressor", scope: !2, file: !2, line: 521, type: !865, scopeLine: 522, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !36, retainedNodes: !869)
!865 = !DISubroutineType(types: !866)
!866 = !{!867}
!867 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !868, size: 64)
!868 = !DICompositeType(tag: DW_TAG_structure_type, name: "libdeflate_decompressor", file: !850, line: 146, flags: DIFlagFwdDecl)
!869 = !{!870}
!870 = !DILocalVariable(name: "d", scope: !864, file: !2, line: 523, type: !867)
!871 = !DILocation(line: 525, column: 6, scope: !864)
!872 = !DILocation(line: 0, scope: !864)
!873 = !DILocation(line: 526, column: 8, scope: !874)
!874 = distinct !DILexicalBlock(scope: !864, file: !2, line: 526, column: 6)
!875 = !DILocation(line: 526, column: 6, scope: !864)
!876 = !DILocation(line: 527, column: 3, scope: !874)
!877 = !DILocation(line: 529, column: 2, scope: !864)
!878 = !DISubprogram(name: "libdeflate_alloc_decompressor", scope: !850, file: !850, line: 161, type: !865, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!879 = !DISubprogram(name: "vfprintf", scope: !500, file: !500, line: 372, type: !880, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!880 = !DISubroutineType(types: !881)
!881 = !{!157, !503, !552, !152}
!882 = !DISubprogram(name: "strerror", scope: !289, file: !289, line: 419, type: !883, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!883 = !DISubroutineType(types: !884)
!884 = !{!292, !157}
!885 = !DISubprogram(name: "strlen", scope: !289, file: !289, line: 407, type: !886, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!886 = !DISubroutineType(types: !887)
!887 = !{!46, !117}
!888 = !DISubprogram(name: "getc", scope: !500, file: !500, line: 576, type: !889, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!889 = !DISubroutineType(types: !890)
!890 = !{!157, !504}
!891 = !DISubprogram(name: "realloc", scope: !221, file: !221, line: 683, type: !892, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!892 = !DISubroutineType(types: !893)
!893 = !{!39, !39, !203}
