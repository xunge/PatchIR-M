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
  call void @llvm.va_end(ptr nonnull %2), !dbg !176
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
  call void @llvm.va_end(ptr nonnull %2), !dbg !198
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
  br label %35, !dbg !326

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
  br i1 %20, label %21, label %23, !dbg !347

21:                                               ; preds = %18
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str), !dbg !348
  call void @llvm.dbg.value(metadata ptr %19, metadata !334, metadata !DIExpression()), !dbg !335
  %22 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 1, !dbg !349
  store ptr null, ptr %22, align 8, !dbg !350, !tbaa !323
  br label %35, !dbg !351

23:                                               ; preds = %18
  call void @llvm.dbg.value(metadata ptr %19, metadata !334, metadata !DIExpression()), !dbg !335
  store i8 34, ptr %19, align 1, !dbg !352, !tbaa !353
  %24 = getelementptr inbounds i8, ptr %19, i64 1, !dbg !354
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %24, ptr nonnull align 1 %0, i64 %10, i1 false), !dbg !355
  %25 = getelementptr i8, ptr %19, i64 %10, !dbg !356
  %26 = getelementptr i8, ptr %25, i64 1, !dbg !356
  store i8 34, ptr %26, align 1, !dbg !357, !tbaa !353
  %27 = getelementptr i8, ptr %25, i64 2, !dbg !358
  store i8 0, ptr %27, align 1, !dbg !359, !tbaa !353
  %28 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 1, !dbg !349
  store ptr %19, ptr %28, align 8, !dbg !350, !tbaa !323
  %29 = select i1 %1, i32 2304, i32 133376, !dbg !360
  %30 = tail call i32 (ptr, i32, ...) @open64(ptr noundef nonnull %0, i32 noundef %29) #20, !dbg !361
  store i32 %30, ptr %2, align 8, !dbg !362, !tbaa !325
  %31 = icmp slt i32 %30, 0, !dbg !363
  br i1 %31, label %32, label %35, !dbg !365

32:                                               ; preds = %23
  %33 = load ptr, ptr %28, align 8, !dbg !366, !tbaa !323
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.2, ptr noundef %33), !dbg !368
  %34 = load ptr, ptr %28, align 8, !dbg !369, !tbaa !323
  tail call void @free(ptr noundef %34) #20, !dbg !370
  br label %35, !dbg !371

35:                                               ; preds = %21, %23, %32, %7
  %36 = phi i32 [ 0, %7 ], [ -1, %32 ], [ 0, %23 ], [ -1, %21 ], !dbg !310
  ret i32 %36, !dbg !372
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
  %4 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 3, !dbg !389
  %5 = icmp eq ptr %0, null, !dbg !390
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %4, i8 0, i64 16, i1 false), !dbg !392
  %6 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 2, !dbg !388
  br i1 %5, label %7, label %9, !dbg !393

7:                                                ; preds = %3
  store i8 1, ptr %6, align 8, !dbg !394, !tbaa !318
  %8 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 1, !dbg !396
  store ptr @.str.3, ptr %8, align 8, !dbg !397, !tbaa !323
  store i32 1, ptr %2, align 8, !dbg !398, !tbaa !325
  br label %74, !dbg !399

9:                                                ; preds = %3
  store i8 0, ptr %6, align 8, !dbg !400, !tbaa !318
  call void @llvm.dbg.value(metadata ptr %0, metadata !328, metadata !DIExpression()), !dbg !401
  %10 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #24, !dbg !403
  call void @llvm.dbg.value(metadata i64 %10, metadata !333, metadata !DIExpression()), !dbg !401
  %11 = add i64 %10, 3, !dbg !404
  call void @llvm.dbg.value(metadata i64 %11, metadata !206, metadata !DIExpression()), !dbg !405
  %12 = tail call noalias ptr @malloc(i64 noundef %11) #23, !dbg !407
  call void @llvm.dbg.value(metadata ptr %12, metadata !207, metadata !DIExpression()), !dbg !405
  %13 = icmp eq ptr %12, null, !dbg !408
  %14 = icmp eq i64 %11, 0
  %15 = and i1 %14, %13, !dbg !409
  br i1 %15, label %16, label %18, !dbg !409

16:                                               ; preds = %9
  %17 = tail call noalias dereferenceable_or_null(1) ptr @malloc(i64 noundef 1) #23, !dbg !410
  call void @llvm.dbg.value(metadata ptr %17, metadata !207, metadata !DIExpression()), !dbg !405
  br label %18, !dbg !411

18:                                               ; preds = %16, %9
  %19 = phi ptr [ %17, %16 ], [ %12, %9 ], !dbg !405
  call void @llvm.dbg.value(metadata ptr %19, metadata !207, metadata !DIExpression()), !dbg !405
  %20 = icmp eq ptr %19, null, !dbg !412
  br i1 %20, label %21, label %23, !dbg !413

21:                                               ; preds = %18
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str), !dbg !414
  call void @llvm.dbg.value(metadata ptr %19, metadata !334, metadata !DIExpression()), !dbg !401
  %22 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 1, !dbg !415
  store ptr null, ptr %22, align 8, !dbg !416, !tbaa !323
  br label %70, !dbg !417

23:                                               ; preds = %18
  call void @llvm.dbg.value(metadata ptr %19, metadata !334, metadata !DIExpression()), !dbg !401
  store i8 34, ptr %19, align 1, !dbg !418, !tbaa !353
  %24 = getelementptr inbounds i8, ptr %19, i64 1, !dbg !419
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %24, ptr nonnull align 1 %0, i64 %10, i1 false), !dbg !420
  %25 = getelementptr i8, ptr %19, i64 %10, !dbg !421
  %26 = getelementptr i8, ptr %25, i64 1, !dbg !421
  store i8 34, ptr %26, align 1, !dbg !422, !tbaa !353
  %27 = getelementptr i8, ptr %25, i64 2, !dbg !423
  store i8 0, ptr %27, align 1, !dbg !424, !tbaa !353
  %28 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 1, !dbg !415
  store ptr %19, ptr %28, align 8, !dbg !416, !tbaa !323
  br i1 %1, label %29, label %39, !dbg !425

29:                                               ; preds = %23, %36
  call void @llvm.dbg.label(metadata !386), !dbg !428
  %30 = tail call i32 (ptr, i32, ...) @open64(ptr noundef nonnull %0, i32 noundef 131265, i32 noundef 420) #20, !dbg !429
  store i32 %30, ptr %2, align 8, !dbg !430, !tbaa !325
  %31 = icmp slt i32 %30, 0, !dbg !431
  br i1 %31, label %32, label %74, !dbg !432

32:                                               ; preds = %29
  %33 = tail call ptr @__errno_location() #21, !dbg !433
  %34 = load i32, ptr %33, align 4, !dbg !433, !tbaa !161
  %35 = icmp eq i32 %34, 17, !dbg !435
  br i1 %35, label %36, label %46, !dbg !436

36:                                               ; preds = %32
  %37 = tail call i32 @unlink(ptr noundef nonnull %0) #20, !dbg !437
  %38 = icmp eq i32 %37, 0, !dbg !439
  br i1 %38, label %29, label %68, !dbg !440

39:                                               ; preds = %23, %65
  call void @llvm.dbg.label(metadata !386), !dbg !428
  %40 = tail call i32 (ptr, i32, ...) @open64(ptr noundef nonnull %0, i32 noundef 131265, i32 noundef 420) #20, !dbg !429
  store i32 %40, ptr %2, align 8, !dbg !430, !tbaa !325
  %41 = icmp slt i32 %40, 0, !dbg !431
  br i1 %41, label %42, label %74, !dbg !432

42:                                               ; preds = %39
  %43 = tail call ptr @__errno_location() #21, !dbg !433
  %44 = load i32, ptr %43, align 4, !dbg !433, !tbaa !161
  %45 = icmp eq i32 %44, 17, !dbg !435
  br i1 %45, label %48, label %46, !dbg !436

46:                                               ; preds = %42, %32
  %47 = load ptr, ptr %28, align 8, !dbg !441, !tbaa !323
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.4, ptr noundef %47), !dbg !443
  br label %70, !dbg !444

48:                                               ; preds = %42
  %49 = tail call i32 @isatty(i32 noundef 2) #20, !dbg !445
  %50 = icmp eq i32 %49, 0, !dbg !445
  br i1 %50, label %54, label %51, !dbg !449

51:                                               ; preds = %48
  %52 = tail call i32 @isatty(i32 noundef 0) #20, !dbg !450
  %53 = icmp eq i32 %52, 0, !dbg !450
  br i1 %53, label %54, label %56, !dbg !451

54:                                               ; preds = %51, %48
  %55 = load ptr, ptr %28, align 8, !dbg !452, !tbaa !323
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str.5, ptr noundef %55), !dbg !454
  tail call void @llvm.dbg.value(metadata i32 -2, metadata !385, metadata !DIExpression()), !dbg !388
  br label %70, !dbg !455

56:                                               ; preds = %51
  %57 = load ptr, ptr @stderr, align 8, !dbg !456, !tbaa !166
  %58 = load ptr, ptr @program_invocation_name, align 8, !dbg !457, !tbaa !166
  %59 = load ptr, ptr %28, align 8, !dbg !458, !tbaa !323
  %60 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %57, ptr noundef nonnull @.str.6, ptr noundef %58, ptr noundef %59) #22, !dbg !459
  %61 = load ptr, ptr @stdin, align 8, !dbg !460, !tbaa !166
  %62 = tail call i32 @getc(ptr noundef %61), !dbg !467
  %63 = icmp eq i32 %62, 121, !dbg !468
  br i1 %63, label %65, label %64, !dbg !469

64:                                               ; preds = %56
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str.7), !dbg !470
  br label %70, !dbg !472

65:                                               ; preds = %56
  %66 = tail call i32 @unlink(ptr noundef nonnull %0) #20, !dbg !437
  %67 = icmp eq i32 %66, 0, !dbg !439
  br i1 %67, label %39, label %68, !dbg !440

68:                                               ; preds = %65, %36
  %69 = load ptr, ptr %28, align 8, !dbg !473, !tbaa !323
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.8, ptr noundef %69), !dbg !475
  br label %70, !dbg !476

70:                                               ; preds = %21, %68, %64, %54, %46
  %71 = phi ptr [ %28, %46 ], [ %28, %68 ], [ %28, %64 ], [ %28, %54 ], [ %22, %21 ]
  %72 = phi i32 [ -1, %46 ], [ -1, %68 ], [ -1, %64 ], [ -2, %54 ], [ -1, %21 ], !dbg !388
  tail call void @llvm.dbg.value(metadata i32 %72, metadata !385, metadata !DIExpression()), !dbg !388
  call void @llvm.dbg.label(metadata !387), !dbg !477
  %73 = load ptr, ptr %71, align 8, !dbg !478, !tbaa !323
  tail call void @free(ptr noundef %73) #20, !dbg !479
  br label %74, !dbg !480

74:                                               ; preds = %39, %29, %70, %7
  %75 = phi i32 [ 0, %7 ], [ %72, %70 ], [ 0, %29 ], [ 0, %39 ], !dbg !388
  ret i32 %75, !dbg !481
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.label(metadata) #11

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare !dbg !482 ptr @__errno_location() local_unnamed_addr #12

; Function Attrs: nounwind
declare !dbg !487 i32 @isatty(i32 noundef) local_unnamed_addr #13

; Function Attrs: nofree nounwind
declare !dbg !491 noundef i32 @fprintf(ptr nocapture noundef, ptr nocapture noundef readonly, ...) local_unnamed_addr #5

; Function Attrs: nofree nounwind
declare !dbg !545 noundef i32 @unlink(ptr nocapture noundef readonly) local_unnamed_addr #5

; Function Attrs: nounwind uwtable
define i32 @map_file_contents(ptr noundef %0, i64 noundef %1) local_unnamed_addr #3 !dbg !548 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !552, metadata !DIExpression()), !dbg !554
  tail call void @llvm.dbg.value(metadata i64 %1, metadata !553, metadata !DIExpression()), !dbg !554
  %3 = icmp eq i64 %1, 0, !dbg !555
  br i1 %3, label %4, label %6, !dbg !557

4:                                                ; preds = %2
  %5 = tail call fastcc i32 @read_full_contents(ptr noundef %0), !dbg !558
  br label %25, !dbg !559

6:                                                ; preds = %2
  %7 = load i32, ptr %0, align 8, !dbg !560, !tbaa !325
  %8 = tail call ptr @mmap64(ptr noundef null, i64 noundef %1, i32 noundef 1, i32 noundef 1, i32 noundef %7, i64 noundef 0) #20, !dbg !561
  %9 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 4, !dbg !562
  store ptr %8, ptr %9, align 8, !dbg !563, !tbaa !564
  %10 = icmp eq ptr %8, inttoptr (i64 -1 to ptr), !dbg !565
  br i1 %10, label %11, label %22, !dbg !567

11:                                               ; preds = %6
  store ptr null, ptr %9, align 8, !dbg !568, !tbaa !564
  %12 = tail call ptr @__errno_location() #21, !dbg !570
  %13 = load i32, ptr %12, align 4, !dbg !570, !tbaa !161
  switch i32 %13, label %19 [
    i32 19, label %14
    i32 12, label %16
  ], !dbg !572

14:                                               ; preds = %11
  %15 = tail call fastcc i32 @read_full_contents(ptr noundef nonnull %0), !dbg !573
  br label %25, !dbg !574

16:                                               ; preds = %11
  %17 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1, !dbg !575
  %18 = load ptr, ptr %17, align 8, !dbg !575, !tbaa !323
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str.9, ptr noundef %18), !dbg !578
  br label %25, !dbg !579

19:                                               ; preds = %11
  %20 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1, !dbg !580
  %21 = load ptr, ptr %20, align 8, !dbg !580, !tbaa !323
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.10, ptr noundef %21), !dbg !582
  br label %25

22:                                               ; preds = %6
  %23 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 3, !dbg !583
  store ptr %0, ptr %23, align 8, !dbg !584, !tbaa !585
  %24 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 5, !dbg !586
  store i64 %1, ptr %24, align 8, !dbg !587, !tbaa !588
  br label %25, !dbg !589

25:                                               ; preds = %16, %19, %22, %14, %4
  %26 = phi i32 [ %5, %4 ], [ %15, %14 ], [ 0, %22 ], [ -1, %19 ], [ -1, %16 ], !dbg !554
  ret i32 %26, !dbg !590
}

; Function Attrs: nounwind uwtable
define internal fastcc i32 @read_full_contents(ptr nocapture noundef %0) unnamed_addr #3 !dbg !591 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !595, metadata !DIExpression()), !dbg !606
  tail call void @llvm.dbg.value(metadata i64 0, metadata !596, metadata !DIExpression()), !dbg !606
  tail call void @llvm.dbg.value(metadata i64 4096, metadata !597, metadata !DIExpression()), !dbg !606
  call void @llvm.dbg.value(metadata i64 4096, metadata !206, metadata !DIExpression()), !dbg !607
  %2 = tail call noalias dereferenceable_or_null(4096) ptr @malloc(i64 noundef 4096) #23, !dbg !609
  call void @llvm.dbg.value(metadata ptr %2, metadata !207, metadata !DIExpression()), !dbg !607
  call void @llvm.dbg.value(metadata ptr %2, metadata !207, metadata !DIExpression()), !dbg !607
  %3 = icmp eq ptr %2, null, !dbg !610
  br i1 %3, label %4, label %5, !dbg !611

4:                                                ; preds = %1
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str), !dbg !612
  tail call void @llvm.dbg.value(metadata ptr %2, metadata !598, metadata !DIExpression()), !dbg !606
  br label %63, !dbg !613

5:                                                ; preds = %1, %50
  %6 = phi i64 [ %52, %50 ], [ 0, %1 ], !dbg !606
  %7 = phi i64 [ %17, %50 ], [ 4096, %1 ], !dbg !614
  %8 = phi ptr [ %18, %50 ], [ %2, %1 ], !dbg !615
  tail call void @llvm.dbg.value(metadata ptr %8, metadata !598, metadata !DIExpression()), !dbg !606
  tail call void @llvm.dbg.value(metadata i64 %7, metadata !597, metadata !DIExpression()), !dbg !606
  tail call void @llvm.dbg.value(metadata i64 %6, metadata !596, metadata !DIExpression()), !dbg !606
  %9 = icmp eq i64 %6, %7, !dbg !616
  br i1 %9, label %10, label %16, !dbg !617

10:                                               ; preds = %5
  %11 = icmp eq i64 %6, -1, !dbg !618
  br i1 %11, label %60, label %12, !dbg !620

12:                                               ; preds = %10
  %13 = tail call i64 @llvm.uadd.sat.i64(i64 %6, i64 %6), !dbg !621
  tail call void @llvm.dbg.value(metadata i64 %13, metadata !597, metadata !DIExpression()), !dbg !606
  %14 = tail call ptr @realloc(ptr noundef %8, i64 noundef %13) #25, !dbg !622
  tail call void @llvm.dbg.value(metadata ptr %14, metadata !600, metadata !DIExpression()), !dbg !623
  %15 = icmp eq ptr %14, null, !dbg !624
  br i1 %15, label %60, label %16, !dbg !626

16:                                               ; preds = %12, %5
  %17 = phi i64 [ %7, %5 ], [ %13, %12 ], !dbg !614
  %18 = phi ptr [ %8, %5 ], [ %14, %12 ], !dbg !615
  tail call void @llvm.dbg.value(metadata ptr %18, metadata !598, metadata !DIExpression()), !dbg !606
  tail call void @llvm.dbg.value(metadata i64 %17, metadata !597, metadata !DIExpression()), !dbg !606
  %19 = sub i64 %17, %6, !dbg !627
  call void @llvm.dbg.value(metadata ptr %0, metadata !628, metadata !DIExpression()), !dbg !641
  call void @llvm.dbg.value(metadata !DIArgList(ptr %18, i64 %6), metadata !635, metadata !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 1, DW_OP_mul, DW_OP_plus, DW_OP_stack_value)), !dbg !641
  call void @llvm.dbg.value(metadata i64 %19, metadata !636, metadata !DIExpression()), !dbg !641
  call void @llvm.dbg.value(metadata !DIArgList(ptr %18, i64 %6), metadata !637, metadata !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 1, DW_OP_mul, DW_OP_plus, DW_OP_stack_value)), !dbg !641
  call void @llvm.dbg.value(metadata i64 %19, metadata !638, metadata !DIExpression()), !dbg !641
  %20 = icmp eq i64 %19, 0, !dbg !643
  br i1 %20, label %45, label %21, !dbg !644

21:                                               ; preds = %16
  %22 = getelementptr inbounds i8, ptr %18, i64 %6, !dbg !645
  call void @llvm.dbg.value(metadata ptr %22, metadata !635, metadata !DIExpression()), !dbg !641
  call void @llvm.dbg.value(metadata ptr %22, metadata !637, metadata !DIExpression()), !dbg !641
  br label %23, !dbg !646

23:                                               ; preds = %21, %41
  %24 = phi i64 [ %43, %41 ], [ %19, %21 ]
  %25 = phi ptr [ %42, %41 ], [ %22, %21 ]
  call void @llvm.dbg.value(metadata i64 %24, metadata !636, metadata !DIExpression()), !dbg !641
  call void @llvm.dbg.value(metadata ptr %25, metadata !637, metadata !DIExpression()), !dbg !641
  %26 = load i32, ptr %0, align 8, !dbg !647, !tbaa !325
  %27 = tail call i64 @llvm.umin.i64(i64 %24, i64 2147483647), !dbg !648
  %28 = tail call i64 @read(i32 noundef %26, ptr noundef %25, i64 noundef %27) #20, !dbg !649
  call void @llvm.dbg.value(metadata i64 %28, metadata !639, metadata !DIExpression()), !dbg !650
  %29 = icmp eq i64 %28, 0, !dbg !651
  br i1 %29, label %45, label %30, !dbg !646

30:                                               ; preds = %23
  %31 = icmp slt i64 %28, 0, !dbg !653
  br i1 %31, label %32, label %38, !dbg !655

32:                                               ; preds = %30
  %33 = tail call ptr @__errno_location() #21, !dbg !656
  %34 = load i32, ptr %33, align 4, !dbg !656, !tbaa !161
  switch i32 %34, label %35 [
    i32 11, label %41
    i32 4, label %41
  ], !dbg !659, !llvm.loop !660

35:                                               ; preds = %32
  %36 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1, !dbg !662
  %37 = load ptr, ptr %36, align 8, !dbg !662, !tbaa !323
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.11, ptr noundef %37), !dbg !663
  call void @llvm.dbg.value(metadata i64 poison, metadata !636, metadata !DIExpression()), !dbg !641
  call void @llvm.dbg.value(metadata ptr poison, metadata !637, metadata !DIExpression()), !dbg !641
  tail call void @llvm.dbg.value(metadata i32 -1, metadata !599, metadata !DIExpression()), !dbg !606
  br label %57, !dbg !664

38:                                               ; preds = %30
  %39 = getelementptr inbounds i8, ptr %25, i64 %28, !dbg !665
  call void @llvm.dbg.value(metadata ptr %39, metadata !637, metadata !DIExpression()), !dbg !641
  %40 = sub i64 %24, %28, !dbg !666
  call void @llvm.dbg.value(metadata i64 %40, metadata !636, metadata !DIExpression()), !dbg !641
  br label %41, !dbg !661

41:                                               ; preds = %38, %32, %32
  %42 = phi ptr [ %39, %38 ], [ %25, %32 ], [ %25, %32 ], !dbg !641
  %43 = phi i64 [ %40, %38 ], [ %24, %32 ], [ %24, %32 ]
  call void @llvm.dbg.value(metadata i64 %43, metadata !636, metadata !DIExpression()), !dbg !641
  call void @llvm.dbg.value(metadata ptr %42, metadata !637, metadata !DIExpression()), !dbg !641
  %44 = icmp eq i64 %43, 0, !dbg !643
  br i1 %44, label %45, label %23, !dbg !644

45:                                               ; preds = %23, %41, %16
  %46 = phi i64 [ 0, %16 ], [ 0, %41 ], [ %24, %23 ]
  call void @llvm.dbg.value(metadata i64 %46, metadata !636, metadata !DIExpression()), !dbg !641
  %47 = sub i64 %19, %46, !dbg !667
  %48 = trunc i64 %47 to i32, !dbg !668
  tail call void @llvm.dbg.value(metadata i32 %48, metadata !599, metadata !DIExpression()), !dbg !606
  %49 = icmp slt i32 %48, 0, !dbg !669
  br i1 %49, label %57, label %50, !dbg !664

50:                                               ; preds = %45
  %51 = and i64 %47, 4294967295
  %52 = add i64 %51, %6, !dbg !671
  tail call void @llvm.dbg.value(metadata i64 %52, metadata !596, metadata !DIExpression()), !dbg !606
  %53 = icmp eq i32 %48, 0, !dbg !672
  br i1 %53, label %54, label %5, !dbg !673, !llvm.loop !674

54:                                               ; preds = %50
  %55 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 4, !dbg !677
  store ptr %18, ptr %55, align 8, !dbg !678, !tbaa !564
  %56 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 5, !dbg !679
  store i64 %52, ptr %56, align 8, !dbg !680, !tbaa !588
  br label %63, !dbg !681

57:                                               ; preds = %45, %35, %60
  %58 = phi ptr [ %8, %60 ], [ %18, %35 ], [ %18, %45 ], !dbg !615
  %59 = phi i32 [ -1, %60 ], [ -1, %35 ], [ %48, %45 ], !dbg !606
  tail call void @llvm.dbg.value(metadata i32 %59, metadata !599, metadata !DIExpression()), !dbg !606
  tail call void @llvm.dbg.value(metadata ptr %58, metadata !598, metadata !DIExpression()), !dbg !606
  call void @llvm.dbg.label(metadata !604), !dbg !682
  tail call void @free(ptr noundef %58) #20, !dbg !683
  br label %63, !dbg !684

60:                                               ; preds = %12, %10
  tail call void @llvm.dbg.value(metadata ptr %8, metadata !598, metadata !DIExpression()), !dbg !606
  tail call void @llvm.dbg.value(metadata i64 poison, metadata !597, metadata !DIExpression()), !dbg !606
  call void @llvm.dbg.label(metadata !605), !dbg !685
  %61 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1, !dbg !686
  %62 = load ptr, ptr %61, align 8, !dbg !686, !tbaa !323
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str.21, ptr noundef %62), !dbg !687
  tail call void @llvm.dbg.value(metadata i32 -1, metadata !599, metadata !DIExpression()), !dbg !606
  br label %57, !dbg !688

63:                                               ; preds = %4, %57, %54
  %64 = phi i32 [ %59, %57 ], [ 0, %54 ], [ -1, %4 ]
  ret i32 %64, !dbg !689
}

; Function Attrs: nounwind
declare !dbg !690 ptr @mmap64(ptr noundef, i64 noundef, i32 noundef, i32 noundef, i32 noundef, i64 noundef) local_unnamed_addr #13

; Function Attrs: nounwind uwtable
define i64 @xread(ptr nocapture noundef readonly %0, ptr nocapture noundef %1, i64 noundef %2) local_unnamed_addr #3 !dbg !629 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !628, metadata !DIExpression()), !dbg !694
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !635, metadata !DIExpression()), !dbg !694
  tail call void @llvm.dbg.value(metadata i64 %2, metadata !636, metadata !DIExpression()), !dbg !694
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !637, metadata !DIExpression()), !dbg !694
  tail call void @llvm.dbg.value(metadata i64 %2, metadata !638, metadata !DIExpression()), !dbg !694
  %4 = icmp eq i64 %2, 0, !dbg !695
  br i1 %4, label %27, label %5, !dbg !696

5:                                                ; preds = %3, %23
  %6 = phi i64 [ %25, %23 ], [ %2, %3 ]
  %7 = phi ptr [ %24, %23 ], [ %1, %3 ]
  tail call void @llvm.dbg.value(metadata i64 %6, metadata !636, metadata !DIExpression()), !dbg !694
  tail call void @llvm.dbg.value(metadata ptr %7, metadata !637, metadata !DIExpression()), !dbg !694
  %8 = load i32, ptr %0, align 8, !dbg !697, !tbaa !325
  %9 = tail call i64 @llvm.umin.i64(i64 %6, i64 2147483647), !dbg !698
  %10 = tail call i64 @read(i32 noundef %8, ptr noundef %7, i64 noundef %9) #20, !dbg !699
  tail call void @llvm.dbg.value(metadata i64 %10, metadata !639, metadata !DIExpression()), !dbg !700
  %11 = icmp eq i64 %10, 0, !dbg !701
  br i1 %11, label %27, label %12, !dbg !702

12:                                               ; preds = %5
  %13 = icmp slt i64 %10, 0, !dbg !703
  br i1 %13, label %14, label %20, !dbg !704

14:                                               ; preds = %12
  %15 = tail call ptr @__errno_location() #21, !dbg !705
  %16 = load i32, ptr %15, align 4, !dbg !705, !tbaa !161
  switch i32 %16, label %17 [
    i32 11, label %23
    i32 4, label %23
  ], !dbg !706, !llvm.loop !707

17:                                               ; preds = %14
  %18 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1, !dbg !709
  %19 = load ptr, ptr %18, align 8, !dbg !709, !tbaa !323
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.11, ptr noundef %19), !dbg !710
  tail call void @llvm.dbg.value(metadata i64 poison, metadata !636, metadata !DIExpression()), !dbg !694
  tail call void @llvm.dbg.value(metadata ptr poison, metadata !637, metadata !DIExpression()), !dbg !694
  br label %30

20:                                               ; preds = %12
  %21 = getelementptr inbounds i8, ptr %7, i64 %10, !dbg !711
  tail call void @llvm.dbg.value(metadata ptr %21, metadata !637, metadata !DIExpression()), !dbg !694
  %22 = sub i64 %6, %10, !dbg !712
  tail call void @llvm.dbg.value(metadata i64 %22, metadata !636, metadata !DIExpression()), !dbg !694
  br label %23, !dbg !708

23:                                               ; preds = %14, %14, %20
  %24 = phi ptr [ %21, %20 ], [ %7, %14 ], [ %7, %14 ], !dbg !694
  %25 = phi i64 [ %22, %20 ], [ %6, %14 ], [ %6, %14 ]
  tail call void @llvm.dbg.value(metadata i64 %25, metadata !636, metadata !DIExpression()), !dbg !694
  tail call void @llvm.dbg.value(metadata ptr %24, metadata !637, metadata !DIExpression()), !dbg !694
  %26 = icmp eq i64 %25, 0, !dbg !695
  br i1 %26, label %27, label %5, !dbg !696

27:                                               ; preds = %23, %5, %3
  %28 = phi i64 [ 0, %3 ], [ %6, %5 ], [ 0, %23 ]
  tail call void @llvm.dbg.value(metadata i64 %28, metadata !636, metadata !DIExpression()), !dbg !694
  %29 = sub i64 %2, %28, !dbg !713
  br label %30, !dbg !714

30:                                               ; preds = %17, %27
  %31 = phi i64 [ %29, %27 ], [ -1, %17 ]
  ret i64 %31, !dbg !715
}

; Function Attrs: nofree
declare !dbg !716 noundef i64 @read(i32 noundef, ptr nocapture noundef, i64 noundef) local_unnamed_addr #9

; Function Attrs: nounwind uwtable
define noundef i32 @full_write(ptr nocapture noundef readonly %0, ptr nocapture noundef readonly %1, i64 noundef %2) local_unnamed_addr #3 !dbg !719 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !725, metadata !DIExpression()), !dbg !731
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !726, metadata !DIExpression()), !dbg !731
  tail call void @llvm.dbg.value(metadata i64 %2, metadata !727, metadata !DIExpression()), !dbg !731
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !728, metadata !DIExpression()), !dbg !731
  %4 = icmp eq i64 %2, 0, !dbg !732
  br i1 %4, label %19, label %5, !dbg !733

5:                                                ; preds = %3, %15
  %6 = phi ptr [ %16, %15 ], [ %1, %3 ]
  %7 = phi i64 [ %17, %15 ], [ %2, %3 ]
  tail call void @llvm.dbg.value(metadata ptr %6, metadata !728, metadata !DIExpression()), !dbg !731
  tail call void @llvm.dbg.value(metadata i64 %7, metadata !727, metadata !DIExpression()), !dbg !731
  %8 = load i32, ptr %0, align 8, !dbg !734, !tbaa !325
  %9 = tail call i64 @llvm.umin.i64(i64 %7, i64 2147483647), !dbg !735
  %10 = tail call i64 @write(i32 noundef %8, ptr noundef %6, i64 noundef %9) #20, !dbg !736
  tail call void @llvm.dbg.value(metadata i64 %10, metadata !729, metadata !DIExpression()), !dbg !737
  %11 = icmp sgt i64 %10, 0, !dbg !738
  br i1 %11, label %15, label %12, !dbg !740

12:                                               ; preds = %5
  %13 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1, !dbg !741
  %14 = load ptr, ptr %13, align 8, !dbg !741, !tbaa !323
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.12, ptr noundef %14), !dbg !743
  tail call void @llvm.dbg.value(metadata ptr poison, metadata !728, metadata !DIExpression()), !dbg !731
  tail call void @llvm.dbg.value(metadata i64 poison, metadata !727, metadata !DIExpression()), !dbg !731
  br label %19

15:                                               ; preds = %5
  %16 = getelementptr inbounds i8, ptr %6, i64 %10, !dbg !744
  tail call void @llvm.dbg.value(metadata ptr %16, metadata !728, metadata !DIExpression()), !dbg !731
  %17 = sub i64 %7, %10, !dbg !745
  tail call void @llvm.dbg.value(metadata i64 %17, metadata !727, metadata !DIExpression()), !dbg !731
  %18 = icmp eq i64 %17, 0, !dbg !732
  br i1 %18, label %19, label %5, !dbg !733, !llvm.loop !746

19:                                               ; preds = %15, %3, %12
  %20 = phi i32 [ -1, %12 ], [ 0, %3 ], [ 0, %15 ], !dbg !731
  ret i32 %20, !dbg !748
}

; Function Attrs: nofree
declare !dbg !749 noundef i64 @write(i32 noundef, ptr nocapture noundef readonly, i64 noundef) local_unnamed_addr #9

; Function Attrs: nounwind uwtable
define noundef i32 @xclose(ptr nocapture noundef %0) local_unnamed_addr #3 !dbg !752 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !754, metadata !DIExpression()), !dbg !756
  tail call void @llvm.dbg.value(metadata i32 0, metadata !755, metadata !DIExpression()), !dbg !756
  %2 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 2, !dbg !757
  %3 = load i8, ptr %2, align 8, !dbg !757, !tbaa !318, !range !759, !noundef !760
  %4 = icmp eq i8 %3, 0, !dbg !757
  br i1 %4, label %5, label %16, !dbg !761

5:                                                ; preds = %1
  %6 = load i32, ptr %0, align 8, !dbg !762, !tbaa !325
  %7 = tail call i32 @close(i32 noundef %6) #20, !dbg !765
  %8 = icmp eq i32 %7, 0, !dbg !766
  br i1 %8, label %12, label %9, !dbg !767

9:                                                ; preds = %5
  %10 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1, !dbg !768
  %11 = load ptr, ptr %10, align 8, !dbg !768, !tbaa !323
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.13, ptr noundef %11), !dbg !770
  tail call void @llvm.dbg.value(metadata i32 -1, metadata !755, metadata !DIExpression()), !dbg !756
  br label %12, !dbg !771

12:                                               ; preds = %9, %5
  %13 = phi i32 [ -1, %9 ], [ 0, %5 ], !dbg !756
  tail call void @llvm.dbg.value(metadata i32 %13, metadata !755, metadata !DIExpression()), !dbg !756
  %14 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1, !dbg !772
  %15 = load ptr, ptr %14, align 8, !dbg !772, !tbaa !323
  tail call void @free(ptr noundef %15) #20, !dbg !773
  br label %16, !dbg !774

16:                                               ; preds = %12, %1
  %17 = phi i32 [ 0, %1 ], [ %13, %12 ], !dbg !756
  tail call void @llvm.dbg.value(metadata i32 %17, metadata !755, metadata !DIExpression()), !dbg !756
  %18 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 3, !dbg !775
  %19 = load ptr, ptr %18, align 8, !dbg !775, !tbaa !585
  %20 = icmp eq ptr %19, null, !dbg !777
  %21 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 4, !dbg !778
  %22 = load ptr, ptr %21, align 8, !dbg !778, !tbaa !564
  br i1 %20, label %27, label %23, !dbg !779

23:                                               ; preds = %16
  %24 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 5, !dbg !780
  %25 = load i64, ptr %24, align 8, !dbg !780, !tbaa !588
  %26 = tail call i32 @munmap(ptr noundef %22, i64 noundef %25) #20, !dbg !782
  store ptr null, ptr %18, align 8, !dbg !783, !tbaa !585
  br label %28, !dbg !784

27:                                               ; preds = %16
  tail call void @free(ptr noundef %22) #20, !dbg !785
  br label %28

28:                                               ; preds = %27, %23
  %29 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 4, !dbg !787
  store ptr null, ptr %29, align 8, !dbg !788, !tbaa !564
  store i32 -1, ptr %0, align 8, !dbg !789, !tbaa !325
  %30 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1, !dbg !790
  store ptr null, ptr %30, align 8, !dbg !791, !tbaa !323
  ret i32 %17, !dbg !792
}

declare !dbg !793 i32 @close(i32 noundef) local_unnamed_addr #14

; Function Attrs: nounwind
declare !dbg !794 i32 @munmap(ptr noundef, i64 noundef) local_unnamed_addr #13

; Function Attrs: nofree nounwind uwtable
define i32 @parse_compression_level(i8 noundef signext %0, ptr noundef %1) local_unnamed_addr #0 !dbg !797 {
  tail call void @llvm.dbg.value(metadata i8 %0, metadata !801, metadata !DIExpression()), !dbg !805
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !802, metadata !DIExpression()), !dbg !805
  %3 = sext i8 %0 to i32, !dbg !806
  %4 = add nsw i32 %3, -48, !dbg !807
  %5 = sext i32 %4 to i64, !dbg !806
  tail call void @llvm.dbg.value(metadata i64 %5, metadata !803, metadata !DIExpression()), !dbg !805
  %6 = icmp eq ptr %1, null, !dbg !808
  %7 = select i1 %6, ptr @.str.14, ptr %1, !dbg !810
  tail call void @llvm.dbg.value(metadata ptr %7, metadata !802, metadata !DIExpression()), !dbg !805
  tail call void @llvm.dbg.value(metadata ptr %7, metadata !804, metadata !DIExpression()), !dbg !805
  tail call void @llvm.dbg.value(metadata i64 %5, metadata !803, metadata !DIExpression()), !dbg !805
  %8 = load i8, ptr %7, align 1, !dbg !811, !tbaa !353
  %9 = add i8 %8, -48, !dbg !814
  %10 = icmp ult i8 %9, 10, !dbg !814
  br i1 %10, label %11, label %23, !dbg !814

11:                                               ; preds = %2, %11
  %12 = phi i8 [ %20, %11 ], [ %8, %2 ]
  %13 = phi ptr [ %19, %11 ], [ %7, %2 ]
  %14 = phi i64 [ %18, %11 ], [ %5, %2 ]
  tail call void @llvm.dbg.value(metadata ptr %13, metadata !804, metadata !DIExpression()), !dbg !805
  tail call void @llvm.dbg.value(metadata i64 %14, metadata !803, metadata !DIExpression()), !dbg !805
  %15 = mul i64 %14, 10, !dbg !815
  %16 = add nsw i8 %12, -48, !dbg !816
  %17 = zext nneg i8 %16 to i64, !dbg !816
  %18 = add i64 %15, %17, !dbg !817
  tail call void @llvm.dbg.value(metadata i64 %18, metadata !803, metadata !DIExpression()), !dbg !805
  %19 = getelementptr inbounds i8, ptr %13, i64 1, !dbg !818
  tail call void @llvm.dbg.value(metadata ptr %19, metadata !804, metadata !DIExpression()), !dbg !805
  %20 = load i8, ptr %19, align 1, !dbg !811, !tbaa !353
  %21 = add i8 %20, -48, !dbg !814
  %22 = icmp ult i8 %21, 10, !dbg !814
  br i1 %22, label %11, label %23, !dbg !814, !llvm.loop !819

23:                                               ; preds = %11, %2
  %24 = phi i64 [ %5, %2 ], [ %18, %11 ], !dbg !805
  %25 = phi i8 [ %8, %2 ], [ %20, %11 ], !dbg !811
  %26 = add i64 %24, -1, !dbg !822
  %27 = icmp ult i64 %26, 12, !dbg !822
  %28 = icmp eq i8 %25, 0
  %29 = and i1 %27, %28, !dbg !822
  br i1 %29, label %31, label %30, !dbg !822

30:                                               ; preds = %23
  tail call void (ptr, ...) @msg(ptr noundef nonnull @.str.15, i32 noundef %3, ptr noundef nonnull %7), !dbg !824
  br label %33, !dbg !826

31:                                               ; preds = %23
  %32 = trunc i64 %24 to i32, !dbg !827
  br label %33, !dbg !828

33:                                               ; preds = %31, %30
  %34 = phi i32 [ 0, %30 ], [ %32, %31 ], !dbg !805
  ret i32 %34, !dbg !829
}

; Function Attrs: nounwind uwtable
define ptr @alloc_compressor(i32 noundef %0) local_unnamed_addr #3 !dbg !830 {
  tail call void @llvm.dbg.value(metadata i32 %0, metadata !837, metadata !DIExpression()), !dbg !839
  %2 = tail call ptr @libdeflate_alloc_compressor(i32 noundef %0) #20, !dbg !840
  tail call void @llvm.dbg.value(metadata ptr %2, metadata !838, metadata !DIExpression()), !dbg !839
  %3 = icmp eq ptr %2, null, !dbg !841
  br i1 %3, label %4, label %5, !dbg !843

4:                                                ; preds = %1
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.16, i32 noundef %0), !dbg !844
  br label %5, !dbg !846

5:                                                ; preds = %4, %1
  ret ptr %2, !dbg !847
}

declare !dbg !848 ptr @libdeflate_alloc_compressor(i32 noundef) local_unnamed_addr #14

; Function Attrs: nounwind uwtable
define ptr @alloc_decompressor() local_unnamed_addr #3 !dbg !849 {
  %1 = tail call ptr @libdeflate_alloc_decompressor() #20, !dbg !856
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !855, metadata !DIExpression()), !dbg !857
  %2 = icmp eq ptr %1, null, !dbg !858
  br i1 %2, label %3, label %4, !dbg !860

3:                                                ; preds = %0
  tail call void (ptr, ...) @msg_errno(ptr noundef nonnull @.str.17), !dbg !861
  br label %4, !dbg !861

4:                                                ; preds = %3, %0
  ret ptr %1, !dbg !862
}

declare !dbg !863 ptr @libdeflate_alloc_decompressor() local_unnamed_addr #14

; Function Attrs: nofree nounwind
declare !dbg !864 noundef i32 @vfprintf(ptr nocapture noundef, ptr nocapture noundef readonly, ptr noundef) local_unnamed_addr #5

; Function Attrs: nounwind
declare !dbg !867 ptr @strerror(i32 noundef) local_unnamed_addr #13

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare !dbg !870 i64 @strlen(ptr nocapture noundef) local_unnamed_addr #8

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #15

; Function Attrs: nofree nounwind
declare !dbg !873 noundef i32 @getc(ptr nocapture noundef) local_unnamed_addr #5

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare !dbg !876 noalias noundef ptr @realloc(ptr allocptr nocapture noundef, i64 noundef) local_unnamed_addr #16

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
!172 = !DILocation(line: 0, scope: !173, inlinedAt: !159)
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
!194 = !DILocation(line: 0, scope: !173, inlinedAt: !187)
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
!349 = !DILocation(line: 222, column: 8, scope: !293)
!350 = !DILocation(line: 222, column: 13, scope: !293)
!351 = !DILocation(line: 223, column: 6, scope: !293)
!352 = !DILocation(line: 196, column: 12, scope: !329, inlinedAt: !336)
!353 = !{!163, !163, i64 0}
!354 = !DILocation(line: 197, column: 11, scope: !329, inlinedAt: !336)
!355 = !DILocation(line: 197, column: 2, scope: !329, inlinedAt: !336)
!356 = !DILocation(line: 198, column: 2, scope: !329, inlinedAt: !336)
!357 = !DILocation(line: 198, column: 18, scope: !329, inlinedAt: !336)
!358 = !DILocation(line: 199, column: 2, scope: !329, inlinedAt: !336)
!359 = !DILocation(line: 199, column: 22, scope: !329, inlinedAt: !336)
!360 = !DILocation(line: 226, column: 69, scope: !293)
!361 = !DILocation(line: 226, column: 13, scope: !293)
!362 = !DILocation(line: 226, column: 11, scope: !293)
!363 = !DILocation(line: 228, column: 15, scope: !364)
!364 = distinct !DILexicalBlock(scope: !293, file: !2, line: 228, column: 6)
!365 = !DILocation(line: 228, column: 6, scope: !293)
!366 = !DILocation(line: 229, column: 51, scope: !367)
!367 = distinct !DILexicalBlock(scope: !364, file: !2, line: 228, column: 20)
!368 = !DILocation(line: 229, column: 3, scope: !367)
!369 = !DILocation(line: 230, column: 14, scope: !367)
!370 = !DILocation(line: 230, column: 3, scope: !367)
!371 = !DILocation(line: 231, column: 3, scope: !367)
!372 = !DILocation(line: 239, column: 1, scope: !293)
!373 = !DISubprogram(name: "open", linkageName: "open64", scope: !374, file: !374, line: 212, type: !375, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!374 = !DIFile(filename: "/usr/include/fcntl.h", directory: "", checksumkind: CSK_MD5, checksum: "aa7b606679f16283f5b29fcd37124425")
!375 = !DISubroutineType(types: !376)
!376 = !{!157, !117, !157, null}
!377 = !DISubprogram(name: "free", scope: !221, file: !221, line: 687, type: !378, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!378 = !DISubroutineType(types: !379)
!379 = !{null, !39}
!380 = distinct !DISubprogram(name: "xopen_for_write", scope: !2, file: !2, line: 243, type: !294, scopeLine: 244, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !36, retainedNodes: !381)
!381 = !{!382, !383, !384, !385, !386, !387}
!382 = !DILocalVariable(name: "path", arg: 1, scope: !380, file: !2, line: 243, type: !117)
!383 = !DILocalVariable(name: "overwrite", arg: 2, scope: !380, file: !2, line: 243, type: !151)
!384 = !DILocalVariable(name: "strm", arg: 3, scope: !380, file: !2, line: 243, type: !296)
!385 = !DILocalVariable(name: "ret", scope: !380, file: !2, line: 245, type: !157)
!386 = !DILabel(scope: !380, name: "retry", file: !2, line: 265)
!387 = !DILabel(scope: !380, name: "err", file: !2, line: 297)
!388 = !DILocation(line: 0, scope: !380)
!389 = !DILocation(line: 247, column: 8, scope: !380)
!390 = !DILocation(line: 250, column: 11, scope: !391)
!391 = distinct !DILexicalBlock(scope: !380, file: !2, line: 250, column: 6)
!392 = !DILocation(line: 248, column: 17, scope: !380)
!393 = !DILocation(line: 250, column: 6, scope: !380)
!394 = !DILocation(line: 251, column: 28, scope: !395)
!395 = distinct !DILexicalBlock(scope: !391, file: !2, line: 250, column: 20)
!396 = !DILocation(line: 252, column: 9, scope: !395)
!397 = !DILocation(line: 252, column: 14, scope: !395)
!398 = !DILocation(line: 253, column: 12, scope: !395)
!399 = !DILocation(line: 257, column: 3, scope: !395)
!400 = !DILocation(line: 260, column: 27, scope: !380)
!401 = !DILocation(line: 0, scope: !329, inlinedAt: !402)
!402 = distinct !DILocation(line: 262, column: 15, scope: !380)
!403 = !DILocation(line: 190, column: 15, scope: !329, inlinedAt: !402)
!404 = !DILocation(line: 193, column: 32, scope: !329, inlinedAt: !402)
!405 = !DILocation(line: 0, scope: !200, inlinedAt: !406)
!406 = distinct !DILocation(line: 193, column: 11, scope: !329, inlinedAt: !402)
!407 = !DILocation(line: 102, column: 12, scope: !200, inlinedAt: !406)
!408 = !DILocation(line: 103, column: 8, scope: !211, inlinedAt: !406)
!409 = !DILocation(line: 103, column: 16, scope: !211, inlinedAt: !406)
!410 = !DILocation(line: 104, column: 7, scope: !211, inlinedAt: !406)
!411 = !DILocation(line: 104, column: 3, scope: !211, inlinedAt: !406)
!412 = !DILocation(line: 105, column: 8, scope: !216, inlinedAt: !406)
!413 = !DILocation(line: 105, column: 6, scope: !200, inlinedAt: !406)
!414 = !DILocation(line: 106, column: 3, scope: !216, inlinedAt: !406)
!415 = !DILocation(line: 262, column: 8, scope: !380)
!416 = !DILocation(line: 262, column: 13, scope: !380)
!417 = !DILocation(line: 263, column: 6, scope: !380)
!418 = !DILocation(line: 196, column: 12, scope: !329, inlinedAt: !402)
!419 = !DILocation(line: 197, column: 11, scope: !329, inlinedAt: !402)
!420 = !DILocation(line: 197, column: 2, scope: !329, inlinedAt: !402)
!421 = !DILocation(line: 198, column: 2, scope: !329, inlinedAt: !402)
!422 = !DILocation(line: 198, column: 18, scope: !329, inlinedAt: !402)
!423 = !DILocation(line: 199, column: 2, scope: !329, inlinedAt: !402)
!424 = !DILocation(line: 199, column: 22, scope: !329, inlinedAt: !402)
!425 = !DILocation(line: 273, column: 7, scope: !426)
!426 = distinct !DILexicalBlock(scope: !427, file: !2, line: 268, column: 20)
!427 = distinct !DILexicalBlock(scope: !380, file: !2, line: 268, column: 6)
!428 = !DILocation(line: 265, column: 1, scope: !380)
!429 = !DILocation(line: 266, column: 13, scope: !380)
!430 = !DILocation(line: 266, column: 11, scope: !380)
!431 = !DILocation(line: 268, column: 15, scope: !427)
!432 = !DILocation(line: 268, column: 6, scope: !380)
!433 = !DILocation(line: 269, column: 7, scope: !434)
!434 = distinct !DILexicalBlock(scope: !426, file: !2, line: 269, column: 7)
!435 = !DILocation(line: 269, column: 13, scope: !434)
!436 = !DILocation(line: 269, column: 7, scope: !426)
!437 = !DILocation(line: 288, column: 7, scope: !438)
!438 = distinct !DILexicalBlock(scope: !426, file: !2, line: 288, column: 7)
!439 = !DILocation(line: 288, column: 21, scope: !438)
!440 = !DILocation(line: 288, column: 7, scope: !426)
!441 = !DILocation(line: 270, column: 52, scope: !442)
!442 = distinct !DILexicalBlock(scope: !434, file: !2, line: 269, column: 24)
!443 = !DILocation(line: 270, column: 4, scope: !442)
!444 = !DILocation(line: 271, column: 4, scope: !442)
!445 = !DILocation(line: 274, column: 9, scope: !446)
!446 = distinct !DILexicalBlock(scope: !447, file: !2, line: 274, column: 8)
!447 = distinct !DILexicalBlock(scope: !448, file: !2, line: 273, column: 19)
!448 = distinct !DILexicalBlock(scope: !426, file: !2, line: 273, column: 7)
!449 = !DILocation(line: 274, column: 31, scope: !446)
!450 = !DILocation(line: 274, column: 35, scope: !446)
!451 = !DILocation(line: 274, column: 8, scope: !447)
!452 = !DILocation(line: 276, column: 15, scope: !453)
!453 = distinct !DILexicalBlock(scope: !446, file: !2, line: 274, column: 57)
!454 = !DILocation(line: 275, column: 5, scope: !453)
!455 = !DILocation(line: 278, column: 5, scope: !453)
!456 = !DILocation(line: 280, column: 12, scope: !447)
!457 = !DILocation(line: 282, column: 5, scope: !447)
!458 = !DILocation(line: 282, column: 36, scope: !447)
!459 = !DILocation(line: 280, column: 4, scope: !447)
!460 = !DILocation(line: 49, column: 16, scope: !461, inlinedAt: !465)
!461 = distinct !DISubprogram(name: "getchar", scope: !462, file: !462, line: 47, type: !463, scopeLine: 48, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !36)
!462 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/stdio.h", directory: "", checksumkind: CSK_MD5, checksum: "482f6cda8975d1ad2408a10cdc1e14ac")
!463 = !DISubroutineType(types: !464)
!464 = !{!157}
!465 = distinct !DILocation(line: 283, column: 8, scope: !466)
!466 = distinct !DILexicalBlock(scope: !447, file: !2, line: 283, column: 8)
!467 = !DILocation(line: 49, column: 10, scope: !461, inlinedAt: !465)
!468 = !DILocation(line: 283, column: 18, scope: !466)
!469 = !DILocation(line: 283, column: 8, scope: !447)
!470 = !DILocation(line: 284, column: 5, scope: !471)
!471 = distinct !DILexicalBlock(scope: !466, file: !2, line: 283, column: 26)
!472 = !DILocation(line: 285, column: 5, scope: !471)
!473 = !DILocation(line: 289, column: 44, scope: !474)
!474 = distinct !DILexicalBlock(scope: !438, file: !2, line: 288, column: 27)
!475 = !DILocation(line: 289, column: 4, scope: !474)
!476 = !DILocation(line: 290, column: 4, scope: !474)
!477 = !DILocation(line: 297, column: 1, scope: !380)
!478 = !DILocation(line: 298, column: 13, scope: !380)
!479 = !DILocation(line: 298, column: 2, scope: !380)
!480 = !DILocation(line: 299, column: 2, scope: !380)
!481 = !DILocation(line: 300, column: 1, scope: !380)
!482 = !DISubprogram(name: "__errno_location", scope: !483, file: !483, line: 37, type: !484, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!483 = !DIFile(filename: "/usr/include/errno.h", directory: "", checksumkind: CSK_MD5, checksum: "047d5cf117ed2ec1460c1b2e072a4e50")
!484 = !DISubroutineType(types: !485)
!485 = !{!486}
!486 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !157, size: 64)
!487 = !DISubprogram(name: "isatty", scope: !488, file: !488, line: 809, type: !489, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!488 = !DIFile(filename: "/usr/include/unistd.h", directory: "", checksumkind: CSK_MD5, checksum: "877e832a8bb8424f9180387a13787475")
!489 = !DISubroutineType(types: !490)
!490 = !{!157, !157}
!491 = !DISubprogram(name: "fprintf", scope: !492, file: !492, line: 357, type: !493, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!492 = !DIFile(filename: "/usr/include/stdio.h", directory: "", checksumkind: CSK_MD5, checksum: "1e435c46987a169d9f9186f63a512303")
!493 = !DISubroutineType(types: !494)
!494 = !{!157, !495, !544, null}
!495 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !496)
!496 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !497, size: 64)
!497 = !DIDerivedType(tag: DW_TAG_typedef, name: "FILE", file: !498, line: 7, baseType: !499)
!498 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/types/FILE.h", directory: "", checksumkind: CSK_MD5, checksum: "571f9fb6223c42439075fdde11a0de5d")
!499 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_IO_FILE", file: !500, line: 49, size: 1728, elements: !501)
!500 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/types/struct_FILE.h", directory: "", checksumkind: CSK_MD5, checksum: "7a6d4a00a37ee6b9a40cd04bd01f5d00")
!501 = !{!502, !503, !504, !505, !506, !507, !508, !509, !510, !511, !512, !513, !514, !517, !519, !520, !521, !523, !525, !527, !528, !531, !533, !536, !539, !540, !541, !542, !543}
!502 = !DIDerivedType(tag: DW_TAG_member, name: "_flags", scope: !499, file: !500, line: 51, baseType: !157, size: 32)
!503 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_read_ptr", scope: !499, file: !500, line: 54, baseType: !292, size: 64, offset: 64)
!504 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_read_end", scope: !499, file: !500, line: 55, baseType: !292, size: 64, offset: 128)
!505 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_read_base", scope: !499, file: !500, line: 56, baseType: !292, size: 64, offset: 192)
!506 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_write_base", scope: !499, file: !500, line: 57, baseType: !292, size: 64, offset: 256)
!507 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_write_ptr", scope: !499, file: !500, line: 58, baseType: !292, size: 64, offset: 320)
!508 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_write_end", scope: !499, file: !500, line: 59, baseType: !292, size: 64, offset: 384)
!509 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_buf_base", scope: !499, file: !500, line: 60, baseType: !292, size: 64, offset: 448)
!510 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_buf_end", scope: !499, file: !500, line: 61, baseType: !292, size: 64, offset: 512)
!511 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_save_base", scope: !499, file: !500, line: 64, baseType: !292, size: 64, offset: 576)
!512 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_backup_base", scope: !499, file: !500, line: 65, baseType: !292, size: 64, offset: 640)
!513 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_save_end", scope: !499, file: !500, line: 66, baseType: !292, size: 64, offset: 704)
!514 = !DIDerivedType(tag: DW_TAG_member, name: "_markers", scope: !499, file: !500, line: 68, baseType: !515, size: 64, offset: 768)
!515 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !516, size: 64)
!516 = !DICompositeType(tag: DW_TAG_structure_type, name: "_IO_marker", file: !500, line: 36, flags: DIFlagFwdDecl)
!517 = !DIDerivedType(tag: DW_TAG_member, name: "_chain", scope: !499, file: !500, line: 70, baseType: !518, size: 64, offset: 832)
!518 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !499, size: 64)
!519 = !DIDerivedType(tag: DW_TAG_member, name: "_fileno", scope: !499, file: !500, line: 72, baseType: !157, size: 32, offset: 896)
!520 = !DIDerivedType(tag: DW_TAG_member, name: "_flags2", scope: !499, file: !500, line: 73, baseType: !157, size: 32, offset: 928)
!521 = !DIDerivedType(tag: DW_TAG_member, name: "_old_offset", scope: !499, file: !500, line: 74, baseType: !522, size: 64, offset: 960)
!522 = !DIDerivedType(tag: DW_TAG_typedef, name: "__off_t", file: !45, line: 152, baseType: !232)
!523 = !DIDerivedType(tag: DW_TAG_member, name: "_cur_column", scope: !499, file: !500, line: 77, baseType: !524, size: 16, offset: 1024)
!524 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!525 = !DIDerivedType(tag: DW_TAG_member, name: "_vtable_offset", scope: !499, file: !500, line: 78, baseType: !526, size: 8, offset: 1040)
!526 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!527 = !DIDerivedType(tag: DW_TAG_member, name: "_shortbuf", scope: !499, file: !500, line: 79, baseType: !79, size: 8, offset: 1048)
!528 = !DIDerivedType(tag: DW_TAG_member, name: "_lock", scope: !499, file: !500, line: 81, baseType: !529, size: 64, offset: 1088)
!529 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !530, size: 64)
!530 = !DIDerivedType(tag: DW_TAG_typedef, name: "_IO_lock_t", file: !500, line: 43, baseType: null)
!531 = !DIDerivedType(tag: DW_TAG_member, name: "_offset", scope: !499, file: !500, line: 89, baseType: !532, size: 64, offset: 1152)
!532 = !DIDerivedType(tag: DW_TAG_typedef, name: "__off64_t", file: !45, line: 153, baseType: !232)
!533 = !DIDerivedType(tag: DW_TAG_member, name: "_codecvt", scope: !499, file: !500, line: 91, baseType: !534, size: 64, offset: 1216)
!534 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !535, size: 64)
!535 = !DICompositeType(tag: DW_TAG_structure_type, name: "_IO_codecvt", file: !500, line: 37, flags: DIFlagFwdDecl)
!536 = !DIDerivedType(tag: DW_TAG_member, name: "_wide_data", scope: !499, file: !500, line: 92, baseType: !537, size: 64, offset: 1280)
!537 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !538, size: 64)
!538 = !DICompositeType(tag: DW_TAG_structure_type, name: "_IO_wide_data", file: !500, line: 38, flags: DIFlagFwdDecl)
!539 = !DIDerivedType(tag: DW_TAG_member, name: "_freeres_list", scope: !499, file: !500, line: 93, baseType: !518, size: 64, offset: 1344)
!540 = !DIDerivedType(tag: DW_TAG_member, name: "_freeres_buf", scope: !499, file: !500, line: 94, baseType: !39, size: 64, offset: 1408)
!541 = !DIDerivedType(tag: DW_TAG_member, name: "__pad5", scope: !499, file: !500, line: 95, baseType: !203, size: 64, offset: 1472)
!542 = !DIDerivedType(tag: DW_TAG_member, name: "_mode", scope: !499, file: !500, line: 96, baseType: !157, size: 32, offset: 1536)
!543 = !DIDerivedType(tag: DW_TAG_member, name: "_unused2", scope: !499, file: !500, line: 98, baseType: !55, size: 160, offset: 1568)
!544 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !117)
!545 = !DISubprogram(name: "unlink", scope: !488, file: !488, line: 858, type: !546, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!546 = !DISubroutineType(types: !547)
!547 = !{!157, !117}
!548 = distinct !DISubprogram(name: "map_file_contents", scope: !2, file: !2, line: 348, type: !549, scopeLine: 349, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !36, retainedNodes: !551)
!549 = !DISubroutineType(types: !550)
!550 = !{!157, !296, !40}
!551 = !{!552, !553}
!552 = !DILocalVariable(name: "strm", arg: 1, scope: !548, file: !2, line: 348, type: !296)
!553 = !DILocalVariable(name: "size", arg: 2, scope: !548, file: !2, line: 348, type: !40)
!554 = !DILocation(line: 0, scope: !548)
!555 = !DILocation(line: 350, column: 11, scope: !556)
!556 = distinct !DILexicalBlock(scope: !548, file: !2, line: 350, column: 6)
!557 = !DILocation(line: 350, column: 6, scope: !548)
!558 = !DILocation(line: 351, column: 10, scope: !556)
!559 = !DILocation(line: 351, column: 3, scope: !556)
!560 = !DILocation(line: 380, column: 65, scope: !548)
!561 = !DILocation(line: 380, column: 19, scope: !548)
!562 = !DILocation(line: 380, column: 8, scope: !548)
!563 = !DILocation(line: 380, column: 17, scope: !548)
!564 = !{!319, !167, i64 32}
!565 = !DILocation(line: 381, column: 21, scope: !566)
!566 = distinct !DILexicalBlock(scope: !548, file: !2, line: 381, column: 6)
!567 = !DILocation(line: 381, column: 6, scope: !548)
!568 = !DILocation(line: 382, column: 18, scope: !569)
!569 = distinct !DILexicalBlock(scope: !566, file: !2, line: 381, column: 36)
!570 = !DILocation(line: 383, column: 7, scope: !571)
!571 = distinct !DILexicalBlock(scope: !569, file: !2, line: 383, column: 7)
!572 = !DILocation(line: 383, column: 7, scope: !569)
!573 = !DILocation(line: 384, column: 11, scope: !571)
!574 = !DILocation(line: 384, column: 4, scope: !571)
!575 = !DILocation(line: 387, column: 25, scope: !576)
!576 = distinct !DILexicalBlock(scope: !577, file: !2, line: 385, column: 24)
!577 = distinct !DILexicalBlock(scope: !569, file: !2, line: 385, column: 7)
!578 = !DILocation(line: 386, column: 4, scope: !576)
!579 = !DILocation(line: 388, column: 3, scope: !576)
!580 = !DILocation(line: 390, column: 13, scope: !581)
!581 = distinct !DILexicalBlock(scope: !577, file: !2, line: 388, column: 10)
!582 = !DILocation(line: 389, column: 4, scope: !581)
!583 = !DILocation(line: 398, column: 8, scope: !548)
!584 = !DILocation(line: 398, column: 19, scope: !548)
!585 = !{!319, !167, i64 24}
!586 = !DILocation(line: 401, column: 8, scope: !548)
!587 = !DILocation(line: 401, column: 18, scope: !548)
!588 = !{!319, !242, i64 40}
!589 = !DILocation(line: 402, column: 2, scope: !548)
!590 = !DILocation(line: 403, column: 1, scope: !548)
!591 = distinct !DISubprogram(name: "read_full_contents", scope: !2, file: !2, line: 304, type: !592, scopeLine: 305, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !36, retainedNodes: !594)
!592 = !DISubroutineType(types: !593)
!593 = !{!157, !296}
!594 = !{!595, !596, !597, !598, !599, !600, !604, !605}
!595 = !DILocalVariable(name: "strm", arg: 1, scope: !591, file: !2, line: 304, type: !296)
!596 = !DILocalVariable(name: "filled", scope: !591, file: !2, line: 306, type: !203)
!597 = !DILocalVariable(name: "capacity", scope: !591, file: !2, line: 307, type: !203)
!598 = !DILocalVariable(name: "buf", scope: !591, file: !2, line: 308, type: !292)
!599 = !DILocalVariable(name: "ret", scope: !591, file: !2, line: 309, type: !157)
!600 = !DILocalVariable(name: "newbuf", scope: !601, file: !2, line: 316, type: !292)
!601 = distinct !DILexicalBlock(scope: !602, file: !2, line: 315, column: 27)
!602 = distinct !DILexicalBlock(scope: !603, file: !2, line: 315, column: 7)
!603 = distinct !DILexicalBlock(scope: !591, file: !2, line: 314, column: 5)
!604 = !DILabel(scope: !591, name: "err", file: !2, line: 336)
!605 = !DILabel(scope: !591, name: "oom", file: !2, line: 339)
!606 = !DILocation(line: 0, scope: !591)
!607 = !DILocation(line: 0, scope: !200, inlinedAt: !608)
!608 = distinct !DILocation(line: 311, column: 8, scope: !591)
!609 = !DILocation(line: 102, column: 12, scope: !200, inlinedAt: !608)
!610 = !DILocation(line: 105, column: 8, scope: !216, inlinedAt: !608)
!611 = !DILocation(line: 105, column: 6, scope: !200, inlinedAt: !608)
!612 = !DILocation(line: 106, column: 3, scope: !216, inlinedAt: !608)
!613 = !DILocation(line: 312, column: 6, scope: !591)
!614 = !DILocation(line: 307, column: 9, scope: !591)
!615 = !DILocation(line: 311, column: 6, scope: !591)
!616 = !DILocation(line: 315, column: 14, scope: !602)
!617 = !DILocation(line: 315, column: 7, scope: !603)
!618 = !DILocation(line: 318, column: 17, scope: !619)
!619 = distinct !DILexicalBlock(scope: !601, file: !2, line: 318, column: 8)
!620 = !DILocation(line: 318, column: 8, scope: !601)
!621 = !DILocation(line: 320, column: 13, scope: !601)
!622 = !DILocation(line: 321, column: 13, scope: !601)
!623 = !DILocation(line: 0, scope: !601)
!624 = !DILocation(line: 322, column: 15, scope: !625)
!625 = distinct !DILexicalBlock(scope: !601, file: !2, line: 322, column: 8)
!626 = !DILocation(line: 0, scope: !602)
!627 = !DILocation(line: 326, column: 44, scope: !603)
!628 = !DILocalVariable(name: "strm", arg: 1, scope: !629, file: !2, line: 410, type: !296)
!629 = distinct !DISubprogram(name: "xread", scope: !2, file: !2, line: 410, type: !630, scopeLine: 411, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !36, retainedNodes: !634)
!630 = !DISubroutineType(types: !631)
!631 = !{!632, !296, !39, !203}
!632 = !DIDerivedType(tag: DW_TAG_typedef, name: "ssize_t", file: !492, line: 78, baseType: !633)
!633 = !DIDerivedType(tag: DW_TAG_typedef, name: "__ssize_t", file: !45, line: 194, baseType: !232)
!634 = !{!628, !635, !636, !637, !638, !639}
!635 = !DILocalVariable(name: "buf", arg: 2, scope: !629, file: !2, line: 410, type: !39)
!636 = !DILocalVariable(name: "count", arg: 3, scope: !629, file: !2, line: 410, type: !203)
!637 = !DILocalVariable(name: "p", scope: !629, file: !2, line: 412, type: !292)
!638 = !DILocalVariable(name: "orig_count", scope: !629, file: !2, line: 413, type: !203)
!639 = !DILocalVariable(name: "res", scope: !640, file: !2, line: 416, type: !632)
!640 = distinct !DILexicalBlock(scope: !629, file: !2, line: 415, column: 21)
!641 = !DILocation(line: 0, scope: !629, inlinedAt: !642)
!642 = distinct !DILocation(line: 326, column: 9, scope: !603)
!643 = !DILocation(line: 415, column: 15, scope: !629, inlinedAt: !642)
!644 = !DILocation(line: 415, column: 2, scope: !629, inlinedAt: !642)
!645 = !DILocation(line: 326, column: 22, scope: !603)
!646 = !DILocation(line: 417, column: 7, scope: !640, inlinedAt: !642)
!647 = !DILocation(line: 416, column: 28, scope: !640, inlinedAt: !642)
!648 = !DILocation(line: 416, column: 35, scope: !640, inlinedAt: !642)
!649 = !DILocation(line: 416, column: 17, scope: !640, inlinedAt: !642)
!650 = !DILocation(line: 0, scope: !640, inlinedAt: !642)
!651 = !DILocation(line: 417, column: 11, scope: !652, inlinedAt: !642)
!652 = distinct !DILexicalBlock(scope: !640, file: !2, line: 417, column: 7)
!653 = !DILocation(line: 419, column: 11, scope: !654, inlinedAt: !642)
!654 = distinct !DILexicalBlock(scope: !640, file: !2, line: 419, column: 7)
!655 = !DILocation(line: 419, column: 7, scope: !640, inlinedAt: !642)
!656 = !DILocation(line: 420, column: 8, scope: !657, inlinedAt: !642)
!657 = distinct !DILexicalBlock(scope: !658, file: !2, line: 420, column: 8)
!658 = distinct !DILexicalBlock(scope: !654, file: !2, line: 419, column: 16)
!659 = !DILocation(line: 420, column: 24, scope: !657, inlinedAt: !642)
!660 = distinct !{!660, !644, !661}
!661 = !DILocation(line: 427, column: 2, scope: !629, inlinedAt: !642)
!662 = !DILocation(line: 422, column: 46, scope: !658, inlinedAt: !642)
!663 = !DILocation(line: 422, column: 4, scope: !658, inlinedAt: !642)
!664 = !DILocation(line: 327, column: 7, scope: !603)
!665 = !DILocation(line: 425, column: 5, scope: !640, inlinedAt: !642)
!666 = !DILocation(line: 426, column: 9, scope: !640, inlinedAt: !642)
!667 = !DILocation(line: 428, column: 20, scope: !629, inlinedAt: !642)
!668 = !DILocation(line: 326, column: 9, scope: !603)
!669 = !DILocation(line: 327, column: 11, scope: !670)
!670 = distinct !DILexicalBlock(scope: !603, file: !2, line: 327, column: 7)
!671 = !DILocation(line: 329, column: 10, scope: !603)
!672 = !DILocation(line: 330, column: 15, scope: !591)
!673 = !DILocation(line: 330, column: 2, scope: !603)
!674 = distinct !{!674, !675, !676}
!675 = !DILocation(line: 314, column: 2, scope: !591)
!676 = !DILocation(line: 330, column: 19, scope: !591)
!677 = !DILocation(line: 332, column: 8, scope: !591)
!678 = !DILocation(line: 332, column: 17, scope: !591)
!679 = !DILocation(line: 333, column: 8, scope: !591)
!680 = !DILocation(line: 333, column: 18, scope: !591)
!681 = !DILocation(line: 334, column: 2, scope: !591)
!682 = !DILocation(line: 336, column: 1, scope: !591)
!683 = !DILocation(line: 337, column: 2, scope: !591)
!684 = !DILocation(line: 338, column: 2, scope: !591)
!685 = !DILocation(line: 339, column: 1, scope: !591)
!686 = !DILocation(line: 341, column: 54, scope: !591)
!687 = !DILocation(line: 340, column: 2, scope: !591)
!688 = !DILocation(line: 343, column: 2, scope: !591)
!689 = !DILocation(line: 344, column: 1, scope: !591)
!690 = !DISubprogram(name: "mmap", linkageName: "mmap64", scope: !691, file: !691, line: 61, type: !692, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!691 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/sys/mman.h", directory: "", checksumkind: CSK_MD5, checksum: "64e45994f192915f7be4ea1b04420e3e")
!692 = !DISubroutineType(types: !693)
!693 = !{!39, !39, !203, !157, !157, !157, !532}
!694 = !DILocation(line: 0, scope: !629)
!695 = !DILocation(line: 415, column: 15, scope: !629)
!696 = !DILocation(line: 415, column: 2, scope: !629)
!697 = !DILocation(line: 416, column: 28, scope: !640)
!698 = !DILocation(line: 416, column: 35, scope: !640)
!699 = !DILocation(line: 416, column: 17, scope: !640)
!700 = !DILocation(line: 0, scope: !640)
!701 = !DILocation(line: 417, column: 11, scope: !652)
!702 = !DILocation(line: 417, column: 7, scope: !640)
!703 = !DILocation(line: 419, column: 11, scope: !654)
!704 = !DILocation(line: 419, column: 7, scope: !640)
!705 = !DILocation(line: 420, column: 8, scope: !657)
!706 = !DILocation(line: 420, column: 24, scope: !657)
!707 = distinct !{!707, !696, !708}
!708 = !DILocation(line: 427, column: 2, scope: !629)
!709 = !DILocation(line: 422, column: 46, scope: !658)
!710 = !DILocation(line: 422, column: 4, scope: !658)
!711 = !DILocation(line: 425, column: 5, scope: !640)
!712 = !DILocation(line: 426, column: 9, scope: !640)
!713 = !DILocation(line: 428, column: 20, scope: !629)
!714 = !DILocation(line: 428, column: 2, scope: !629)
!715 = !DILocation(line: 429, column: 1, scope: !629)
!716 = !DISubprogram(name: "read", scope: !488, file: !488, line: 371, type: !717, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!717 = !DISubroutineType(types: !718)
!718 = !{!632, !157, !39, !203}
!719 = distinct !DISubprogram(name: "full_write", scope: !2, file: !2, line: 433, type: !720, scopeLine: 434, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !36, retainedNodes: !724)
!720 = !DISubroutineType(types: !721)
!721 = !{!157, !296, !722, !203}
!722 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !723, size: 64)
!723 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!724 = !{!725, !726, !727, !728, !729}
!725 = !DILocalVariable(name: "strm", arg: 1, scope: !719, file: !2, line: 433, type: !296)
!726 = !DILocalVariable(name: "buf", arg: 2, scope: !719, file: !2, line: 433, type: !722)
!727 = !DILocalVariable(name: "count", arg: 3, scope: !719, file: !2, line: 433, type: !203)
!728 = !DILocalVariable(name: "p", scope: !719, file: !2, line: 435, type: !117)
!729 = !DILocalVariable(name: "res", scope: !730, file: !2, line: 438, type: !632)
!730 = distinct !DILexicalBlock(scope: !719, file: !2, line: 437, column: 21)
!731 = !DILocation(line: 0, scope: !719)
!732 = !DILocation(line: 437, column: 15, scope: !719)
!733 = !DILocation(line: 437, column: 2, scope: !719)
!734 = !DILocation(line: 438, column: 29, scope: !730)
!735 = !DILocation(line: 438, column: 36, scope: !730)
!736 = !DILocation(line: 438, column: 17, scope: !730)
!737 = !DILocation(line: 0, scope: !730)
!738 = !DILocation(line: 439, column: 11, scope: !739)
!739 = distinct !DILexicalBlock(scope: !730, file: !2, line: 439, column: 7)
!740 = !DILocation(line: 439, column: 7, scope: !730)
!741 = !DILocation(line: 440, column: 44, scope: !742)
!742 = distinct !DILexicalBlock(scope: !739, file: !2, line: 439, column: 17)
!743 = !DILocation(line: 440, column: 4, scope: !742)
!744 = !DILocation(line: 443, column: 5, scope: !730)
!745 = !DILocation(line: 444, column: 9, scope: !730)
!746 = distinct !{!746, !733, !747}
!747 = !DILocation(line: 445, column: 2, scope: !719)
!748 = !DILocation(line: 447, column: 1, scope: !719)
!749 = !DISubprogram(name: "write", scope: !488, file: !488, line: 378, type: !750, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!750 = !DISubroutineType(types: !751)
!751 = !{!632, !157, !722, !203}
!752 = distinct !DISubprogram(name: "xclose", scope: !2, file: !2, line: 451, type: !592, scopeLine: 452, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !36, retainedNodes: !753)
!753 = !{!754, !755}
!754 = !DILocalVariable(name: "strm", arg: 1, scope: !752, file: !2, line: 451, type: !296)
!755 = !DILocalVariable(name: "ret", scope: !752, file: !2, line: 453, type: !157)
!756 = !DILocation(line: 0, scope: !752)
!757 = !DILocation(line: 455, column: 13, scope: !758)
!758 = distinct !DILexicalBlock(scope: !752, file: !2, line: 455, column: 6)
!759 = !{i8 0, i8 2}
!760 = !{}
!761 = !DILocation(line: 455, column: 6, scope: !752)
!762 = !DILocation(line: 456, column: 19, scope: !763)
!763 = distinct !DILexicalBlock(scope: !764, file: !2, line: 456, column: 7)
!764 = distinct !DILexicalBlock(scope: !758, file: !2, line: 455, column: 33)
!765 = !DILocation(line: 456, column: 7, scope: !763)
!766 = !DILocation(line: 456, column: 23, scope: !763)
!767 = !DILocation(line: 456, column: 7, scope: !764)
!768 = !DILocation(line: 457, column: 41, scope: !769)
!769 = distinct !DILexicalBlock(scope: !763, file: !2, line: 456, column: 29)
!770 = !DILocation(line: 457, column: 4, scope: !769)
!771 = !DILocation(line: 459, column: 3, scope: !769)
!772 = !DILocation(line: 460, column: 14, scope: !764)
!773 = !DILocation(line: 460, column: 3, scope: !764)
!774 = !DILocation(line: 461, column: 2, scope: !764)
!775 = !DILocation(line: 463, column: 12, scope: !776)
!776 = distinct !DILexicalBlock(scope: !752, file: !2, line: 463, column: 6)
!777 = !DILocation(line: 463, column: 23, scope: !776)
!778 = !DILocation(line: 0, scope: !776)
!779 = !DILocation(line: 463, column: 6, scope: !752)
!780 = !DILocation(line: 468, column: 32, scope: !781)
!781 = distinct !DILexicalBlock(scope: !776, file: !2, line: 463, column: 32)
!782 = !DILocation(line: 468, column: 3, scope: !781)
!783 = !DILocation(line: 470, column: 20, scope: !781)
!784 = !DILocation(line: 471, column: 2, scope: !781)
!785 = !DILocation(line: 472, column: 3, scope: !786)
!786 = distinct !DILexicalBlock(scope: !776, file: !2, line: 471, column: 9)
!787 = !DILocation(line: 474, column: 8, scope: !752)
!788 = !DILocation(line: 474, column: 17, scope: !752)
!789 = !DILocation(line: 475, column: 11, scope: !752)
!790 = !DILocation(line: 476, column: 8, scope: !752)
!791 = !DILocation(line: 476, column: 13, scope: !752)
!792 = !DILocation(line: 477, column: 2, scope: !752)
!793 = !DISubprogram(name: "close", scope: !488, file: !488, line: 358, type: !489, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!794 = !DISubprogram(name: "munmap", scope: !691, file: !691, line: 76, type: !795, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!795 = !DISubroutineType(types: !796)
!796 = !{!157, !39, !203}
!797 = distinct !DISubprogram(name: "parse_compression_level", scope: !2, file: !2, line: 485, type: !798, scopeLine: 486, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !36, retainedNodes: !800)
!798 = !DISubroutineType(types: !799)
!799 = !{!157, !4, !117}
!800 = !{!801, !802, !803, !804}
!801 = !DILocalVariable(name: "opt_char", arg: 1, scope: !797, file: !2, line: 485, type: !4)
!802 = !DILocalVariable(name: "arg", arg: 2, scope: !797, file: !2, line: 485, type: !117)
!803 = !DILocalVariable(name: "level", scope: !797, file: !2, line: 487, type: !46)
!804 = !DILocalVariable(name: "p", scope: !797, file: !2, line: 488, type: !117)
!805 = !DILocation(line: 0, scope: !797)
!806 = !DILocation(line: 487, column: 24, scope: !797)
!807 = !DILocation(line: 487, column: 33, scope: !797)
!808 = !DILocation(line: 490, column: 10, scope: !809)
!809 = distinct !DILexicalBlock(scope: !797, file: !2, line: 490, column: 6)
!810 = !DILocation(line: 490, column: 6, scope: !797)
!811 = !DILocation(line: 493, column: 16, scope: !812)
!812 = distinct !DILexicalBlock(scope: !813, file: !2, line: 493, column: 2)
!813 = distinct !DILexicalBlock(scope: !797, file: !2, line: 493, column: 2)
!814 = !DILocation(line: 493, column: 26, scope: !812)
!815 = !DILocation(line: 494, column: 18, scope: !812)
!816 = !DILocation(line: 494, column: 30, scope: !812)
!817 = !DILocation(line: 494, column: 24, scope: !812)
!818 = !DILocation(line: 493, column: 41, scope: !812)
!819 = distinct !{!819, !820, !821}
!820 = !DILocation(line: 493, column: 2, scope: !813)
!821 = !DILocation(line: 494, column: 35, scope: !813)
!822 = !DILocation(line: 496, column: 16, scope: !823)
!823 = distinct !DILexicalBlock(scope: !797, file: !2, line: 496, column: 6)
!824 = !DILocation(line: 497, column: 3, scope: !825)
!825 = distinct !DILexicalBlock(scope: !823, file: !2, line: 496, column: 45)
!826 = !DILocation(line: 499, column: 3, scope: !825)
!827 = !DILocation(line: 502, column: 9, scope: !797)
!828 = !DILocation(line: 502, column: 2, scope: !797)
!829 = !DILocation(line: 503, column: 1, scope: !797)
!830 = distinct !DISubprogram(name: "alloc_compressor", scope: !2, file: !2, line: 507, type: !831, scopeLine: 508, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !36, retainedNodes: !836)
!831 = !DISubroutineType(types: !832)
!832 = !{!833, !157}
!833 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !834, size: 64)
!834 = !DICompositeType(tag: DW_TAG_structure_type, name: "libdeflate_compressor", file: !835, line: 38, flags: DIFlagFwdDecl)
!835 = !DIFile(filename: "./libdeflate.h", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-6179wmjn/src", checksumkind: CSK_MD5, checksum: "a38c1975a166b4592476e0a59888dd91")
!836 = !{!837, !838}
!837 = !DILocalVariable(name: "level", arg: 1, scope: !830, file: !2, line: 507, type: !157)
!838 = !DILocalVariable(name: "c", scope: !830, file: !2, line: 509, type: !833)
!839 = !DILocation(line: 0, scope: !830)
!840 = !DILocation(line: 511, column: 6, scope: !830)
!841 = !DILocation(line: 512, column: 8, scope: !842)
!842 = distinct !DILexicalBlock(scope: !830, file: !2, line: 512, column: 6)
!843 = !DILocation(line: 512, column: 6, scope: !830)
!844 = !DILocation(line: 513, column: 3, scope: !845)
!845 = distinct !DILexicalBlock(scope: !842, file: !2, line: 512, column: 17)
!846 = !DILocation(line: 515, column: 2, scope: !845)
!847 = !DILocation(line: 516, column: 2, scope: !830)
!848 = !DISubprogram(name: "libdeflate_alloc_compressor", scope: !835, file: !835, line: 55, type: !831, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!849 = distinct !DISubprogram(name: "alloc_decompressor", scope: !2, file: !2, line: 521, type: !850, scopeLine: 522, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !36, retainedNodes: !854)
!850 = !DISubroutineType(types: !851)
!851 = !{!852}
!852 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !853, size: 64)
!853 = !DICompositeType(tag: DW_TAG_structure_type, name: "libdeflate_decompressor", file: !835, line: 146, flags: DIFlagFwdDecl)
!854 = !{!855}
!855 = !DILocalVariable(name: "d", scope: !849, file: !2, line: 523, type: !852)
!856 = !DILocation(line: 525, column: 6, scope: !849)
!857 = !DILocation(line: 0, scope: !849)
!858 = !DILocation(line: 526, column: 8, scope: !859)
!859 = distinct !DILexicalBlock(scope: !849, file: !2, line: 526, column: 6)
!860 = !DILocation(line: 526, column: 6, scope: !849)
!861 = !DILocation(line: 527, column: 3, scope: !859)
!862 = !DILocation(line: 529, column: 2, scope: !849)
!863 = !DISubprogram(name: "libdeflate_alloc_decompressor", scope: !835, file: !835, line: 161, type: !850, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!864 = !DISubprogram(name: "vfprintf", scope: !492, file: !492, line: 372, type: !865, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!865 = !DISubroutineType(types: !866)
!866 = !{!157, !495, !544, !152}
!867 = !DISubprogram(name: "strerror", scope: !289, file: !289, line: 419, type: !868, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!868 = !DISubroutineType(types: !869)
!869 = !{!292, !157}
!870 = !DISubprogram(name: "strlen", scope: !289, file: !289, line: 407, type: !871, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!871 = !DISubroutineType(types: !872)
!872 = !{!46, !117}
!873 = !DISubprogram(name: "getc", scope: !492, file: !492, line: 576, type: !874, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!874 = !DISubroutineType(types: !875)
!875 = !{!157, !496}
!876 = !DISubprogram(name: "realloc", scope: !221, file: !221, line: 683, type: !877, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!877 = !DISubroutineType(types: !878)
!878 = !{!39, !39, !203}
