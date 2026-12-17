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
@stderr = external global ptr, align 8
@.str.6 = private unnamed_addr constant [41 x i8] c"%s: %s already exists; overwrite? (y/n) \00", align 1, !dbg !29
@program_invocation_name = global ptr null, align 8, !dbg !34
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
@.str.20 = private unnamed_addr constant [2 x i8] c"\0A\00", align 1, !dbg !107
@.str.21 = private unnamed_addr constant [90 x i8] c"Out of memory!  %s is too large to be processed by this program as currently implemented.\00", align 1, !dbg !112

; Function Attrs: noinline nounwind optnone uwtable
define void @msg(ptr noundef %0, ...) #0 !dbg !125 {
  %2 = alloca ptr, align 8
  %3 = alloca [1 x %struct.__va_list_tag], align 16
  store ptr %0, ptr %2, align 8
  call void @llvm.dbg.declare(metadata ptr %2, metadata !129, metadata !DIExpression()), !dbg !130
  call void @llvm.dbg.declare(metadata ptr %3, metadata !131, metadata !DIExpression()), !dbg !143
  %4 = getelementptr inbounds [1 x %struct.__va_list_tag], ptr %3, i64 0, i64 0, !dbg !144
  call void @llvm.va_start(ptr %4), !dbg !144
  %5 = load ptr, ptr %2, align 8, !dbg !145
  %6 = getelementptr inbounds [1 x %struct.__va_list_tag], ptr %3, i64 0, i64 0, !dbg !146
  call void @do_msg(ptr noundef %5, i1 noundef zeroext false, ptr noundef %6), !dbg !147
  %7 = getelementptr inbounds [1 x %struct.__va_list_tag], ptr %3, i64 0, i64 0, !dbg !148
  call void @llvm.va_end(ptr %7), !dbg !148
  ret void, !dbg !149
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start(ptr) #2

; Function Attrs: noinline nounwind optnone uwtable
define internal void @do_msg(ptr noundef %0, i1 noundef zeroext %1, ptr noundef %2) #0 !dbg !150 {
  %4 = alloca ptr, align 8
  %5 = alloca i8, align 1
  %6 = alloca ptr, align 8
  %7 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  call void @llvm.dbg.declare(metadata ptr %4, metadata !155, metadata !DIExpression()), !dbg !156
  %8 = zext i1 %1 to i8
  store i8 %8, ptr %5, align 1
  call void @llvm.dbg.declare(metadata ptr %5, metadata !157, metadata !DIExpression()), !dbg !158
  store ptr %2, ptr %6, align 8
  call void @llvm.dbg.declare(metadata ptr %6, metadata !159, metadata !DIExpression()), !dbg !160
  call void @llvm.dbg.declare(metadata ptr %7, metadata !161, metadata !DIExpression()), !dbg !163
  %9 = call ptr @__errno_location() #10, !dbg !164
  %10 = load i32, ptr %9, align 4, !dbg !164
  store i32 %10, ptr %7, align 4, !dbg !163
  %11 = load ptr, ptr @stderr, align 8, !dbg !165
  %12 = load ptr, ptr @program_invocation_name, align 8, !dbg !166
  %13 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %11, ptr noundef @.str.18, ptr noundef %12), !dbg !167
  %14 = load ptr, ptr @stderr, align 8, !dbg !168
  %15 = load ptr, ptr %4, align 8, !dbg !169
  %16 = load ptr, ptr %6, align 8, !dbg !170
  %17 = call i32 @vfprintf(ptr noundef %14, ptr noundef %15, ptr noundef %16), !dbg !171
  %18 = load i8, ptr %5, align 1, !dbg !172
  %19 = trunc i8 %18 to i1, !dbg !172
  br i1 %19, label %20, label %25, !dbg !174

20:                                               ; preds = %3
  %21 = load ptr, ptr @stderr, align 8, !dbg !175
  %22 = load i32, ptr %7, align 4, !dbg !176
  %23 = call ptr @strerror(i32 noundef %22) #11, !dbg !177
  %24 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %21, ptr noundef @.str.19, ptr noundef %23), !dbg !178
  br label %28, !dbg !178

25:                                               ; preds = %3
  %26 = load ptr, ptr @stderr, align 8, !dbg !179
  %27 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %26, ptr noundef @.str.20), !dbg !180
  br label %28

28:                                               ; preds = %25, %20
  %29 = load i32, ptr %7, align 4, !dbg !181
  %30 = call ptr @__errno_location() #10, !dbg !182
  store i32 %29, ptr %30, align 4, !dbg !183
  ret void, !dbg !184
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end(ptr) #2

; Function Attrs: noinline nounwind optnone uwtable
define void @msg_errno(ptr noundef %0, ...) #0 !dbg !185 {
  %2 = alloca ptr, align 8
  %3 = alloca [1 x %struct.__va_list_tag], align 16
  store ptr %0, ptr %2, align 8
  call void @llvm.dbg.declare(metadata ptr %2, metadata !186, metadata !DIExpression()), !dbg !187
  call void @llvm.dbg.declare(metadata ptr %3, metadata !188, metadata !DIExpression()), !dbg !189
  %4 = getelementptr inbounds [1 x %struct.__va_list_tag], ptr %3, i64 0, i64 0, !dbg !190
  call void @llvm.va_start(ptr %4), !dbg !190
  %5 = load ptr, ptr %2, align 8, !dbg !191
  %6 = getelementptr inbounds [1 x %struct.__va_list_tag], ptr %3, i64 0, i64 0, !dbg !192
  call void @do_msg(ptr noundef %5, i1 noundef zeroext true, ptr noundef %6), !dbg !193
  %7 = getelementptr inbounds [1 x %struct.__va_list_tag], ptr %3, i64 0, i64 0, !dbg !194
  call void @llvm.va_end(ptr %7), !dbg !194
  ret void, !dbg !195
}

; Function Attrs: noinline nounwind optnone uwtable
define ptr @xmalloc(i64 noundef %0) #0 !dbg !196 {
  %2 = alloca i64, align 8
  %3 = alloca ptr, align 8
  store i64 %0, ptr %2, align 8
  call void @llvm.dbg.declare(metadata ptr %2, metadata !201, metadata !DIExpression()), !dbg !202
  call void @llvm.dbg.declare(metadata ptr %3, metadata !203, metadata !DIExpression()), !dbg !204
  %4 = load i64, ptr %2, align 8, !dbg !205
  %5 = call noalias ptr @malloc(i64 noundef %4) #12, !dbg !206
  store ptr %5, ptr %3, align 8, !dbg !204
  %6 = load ptr, ptr %3, align 8, !dbg !207
  %7 = icmp eq ptr %6, null, !dbg !209
  br i1 %7, label %8, label %13, !dbg !210

8:                                                ; preds = %1
  %9 = load i64, ptr %2, align 8, !dbg !211
  %10 = icmp eq i64 %9, 0, !dbg !212
  br i1 %10, label %11, label %13, !dbg !213

11:                                               ; preds = %8
  %12 = call noalias ptr @malloc(i64 noundef 1) #12, !dbg !214
  store ptr %12, ptr %3, align 8, !dbg !215
  br label %13, !dbg !216

13:                                               ; preds = %11, %8, %1
  %14 = load ptr, ptr %3, align 8, !dbg !217
  %15 = icmp eq ptr %14, null, !dbg !219
  br i1 %15, label %16, label %17, !dbg !220

16:                                               ; preds = %13
  call void (ptr, ...) @msg(ptr noundef @.str), !dbg !221
  br label %17, !dbg !221

17:                                               ; preds = %16, %13
  %18 = load ptr, ptr %3, align 8, !dbg !222
  ret ptr %18, !dbg !223
}

; Function Attrs: nounwind allocsize(0)
declare noalias ptr @malloc(i64 noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define i64 @timer_ticks() #0 !dbg !224 {
  %1 = alloca %struct.timeval, align 8
  call void @llvm.dbg.declare(metadata ptr %1, metadata !227, metadata !DIExpression()), !dbg !236
  %2 = call i32 @gettimeofday(ptr noundef %1, ptr noundef null) #11, !dbg !237
  %3 = getelementptr inbounds %struct.timeval, ptr %1, i32 0, i32 0, !dbg !238
  %4 = load i64, ptr %3, align 8, !dbg !238
  %5 = mul i64 1000000, %4, !dbg !239
  %6 = getelementptr inbounds %struct.timeval, ptr %1, i32 0, i32 1, !dbg !240
  %7 = load i64, ptr %6, align 8, !dbg !240
  %8 = add i64 %5, %7, !dbg !241
  ret i64 %8, !dbg !242
}

; Function Attrs: nounwind
declare i32 @gettimeofday(ptr noundef, ptr noundef) #4

; Function Attrs: noinline nounwind optnone uwtable
define i64 @timer_ticks_to_ms(i64 noundef %0) #0 !dbg !243 {
  %2 = alloca i64, align 8
  store i64 %0, ptr %2, align 8
  call void @llvm.dbg.declare(metadata ptr %2, metadata !246, metadata !DIExpression()), !dbg !247
  %3 = load i64, ptr %2, align 8, !dbg !248
  %4 = mul i64 %3, 1000, !dbg !249
  %5 = call i64 @timer_frequency(), !dbg !250
  %6 = udiv i64 %4, %5, !dbg !251
  ret i64 %6, !dbg !252
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i64 @timer_frequency() #0 !dbg !253 {
  ret i64 1000000, !dbg !254
}

; Function Attrs: noinline nounwind optnone uwtable
define i64 @timer_MB_per_s(i64 noundef %0, i64 noundef %1) #0 !dbg !255 {
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  store i64 %0, ptr %3, align 8
  call void @llvm.dbg.declare(metadata ptr %3, metadata !258, metadata !DIExpression()), !dbg !259
  store i64 %1, ptr %4, align 8
  call void @llvm.dbg.declare(metadata ptr %4, metadata !260, metadata !DIExpression()), !dbg !261
  %5 = load i64, ptr %3, align 8, !dbg !262
  %6 = call i64 @timer_frequency(), !dbg !263
  %7 = mul i64 %5, %6, !dbg !264
  %8 = load i64, ptr %4, align 8, !dbg !265
  %9 = udiv i64 %7, %8, !dbg !266
  %10 = udiv i64 %9, 1000000, !dbg !267
  ret i64 %10, !dbg !268
}

; Function Attrs: noinline nounwind optnone uwtable
define ptr @get_filename(ptr noundef %0) #0 !dbg !269 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  call void @llvm.dbg.declare(metadata ptr %3, metadata !272, metadata !DIExpression()), !dbg !273
  call void @llvm.dbg.declare(metadata ptr %4, metadata !274, metadata !DIExpression()), !dbg !275
  %5 = load ptr, ptr %3, align 8, !dbg !276
  %6 = call ptr @strrchr(ptr noundef %5, i32 noundef 47) #13, !dbg !277
  store ptr %6, ptr %4, align 8, !dbg !275
  %7 = load ptr, ptr %4, align 8, !dbg !278
  %8 = icmp ne ptr %7, null, !dbg !280
  br i1 %8, label %9, label %12, !dbg !281

9:                                                ; preds = %1
  %10 = load ptr, ptr %4, align 8, !dbg !282
  %11 = getelementptr inbounds i8, ptr %10, i64 1, !dbg !283
  store ptr %11, ptr %2, align 8, !dbg !284
  br label %14, !dbg !284

12:                                               ; preds = %1
  %13 = load ptr, ptr %3, align 8, !dbg !285
  store ptr %13, ptr %2, align 8, !dbg !286
  br label %14, !dbg !286

14:                                               ; preds = %12, %9
  %15 = load ptr, ptr %2, align 8, !dbg !287
  ret ptr %15, !dbg !287
}

; Function Attrs: nounwind willreturn memory(read)
declare ptr @strrchr(ptr noundef, i32 noundef) #5

; Function Attrs: noinline nounwind optnone uwtable
define i32 @xopen_for_read(ptr noundef %0, i1 noundef zeroext %1, ptr noundef %2) #0 !dbg !288 {
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca i8, align 1
  %7 = alloca ptr, align 8
  store ptr %0, ptr %5, align 8
  call void @llvm.dbg.declare(metadata ptr %5, metadata !302, metadata !DIExpression()), !dbg !303
  %8 = zext i1 %1 to i8
  store i8 %8, ptr %6, align 1
  call void @llvm.dbg.declare(metadata ptr %6, metadata !304, metadata !DIExpression()), !dbg !305
  store ptr %2, ptr %7, align 8
  call void @llvm.dbg.declare(metadata ptr %7, metadata !306, metadata !DIExpression()), !dbg !307
  %9 = load ptr, ptr %7, align 8, !dbg !308
  %10 = getelementptr inbounds %struct.file_stream, ptr %9, i32 0, i32 3, !dbg !309
  store ptr null, ptr %10, align 8, !dbg !310
  %11 = load ptr, ptr %7, align 8, !dbg !311
  %12 = getelementptr inbounds %struct.file_stream, ptr %11, i32 0, i32 4, !dbg !312
  store ptr null, ptr %12, align 8, !dbg !313
  %13 = load ptr, ptr %5, align 8, !dbg !314
  %14 = icmp eq ptr %13, null, !dbg !316
  br i1 %14, label %15, label %22, !dbg !317

15:                                               ; preds = %3
  %16 = load ptr, ptr %7, align 8, !dbg !318
  %17 = getelementptr inbounds %struct.file_stream, ptr %16, i32 0, i32 2, !dbg !320
  store i8 1, ptr %17, align 8, !dbg !321
  %18 = load ptr, ptr %7, align 8, !dbg !322
  %19 = getelementptr inbounds %struct.file_stream, ptr %18, i32 0, i32 1, !dbg !323
  store ptr @.str.1, ptr %19, align 8, !dbg !324
  %20 = load ptr, ptr %7, align 8, !dbg !325
  %21 = getelementptr inbounds %struct.file_stream, ptr %20, i32 0, i32 0, !dbg !326
  store i32 0, ptr %21, align 8, !dbg !327
  store i32 0, ptr %4, align 4, !dbg !328
  br label %57, !dbg !328

22:                                               ; preds = %3
  %23 = load ptr, ptr %7, align 8, !dbg !329
  %24 = getelementptr inbounds %struct.file_stream, ptr %23, i32 0, i32 2, !dbg !330
  store i8 0, ptr %24, align 8, !dbg !331
  %25 = load ptr, ptr %5, align 8, !dbg !332
  %26 = call ptr @quote_path(ptr noundef %25), !dbg !333
  %27 = load ptr, ptr %7, align 8, !dbg !334
  %28 = getelementptr inbounds %struct.file_stream, ptr %27, i32 0, i32 1, !dbg !335
  store ptr %26, ptr %28, align 8, !dbg !336
  %29 = load ptr, ptr %7, align 8, !dbg !337
  %30 = getelementptr inbounds %struct.file_stream, ptr %29, i32 0, i32 1, !dbg !339
  %31 = load ptr, ptr %30, align 8, !dbg !339
  %32 = icmp eq ptr %31, null, !dbg !340
  br i1 %32, label %33, label %34, !dbg !341

33:                                               ; preds = %22
  store i32 -1, ptr %4, align 4, !dbg !342
  br label %57, !dbg !342

34:                                               ; preds = %22
  %35 = load ptr, ptr %5, align 8, !dbg !343
  %36 = load i8, ptr %6, align 1, !dbg !344
  %37 = trunc i8 %36 to i1, !dbg !344
  %38 = zext i1 %37 to i64, !dbg !344
  %39 = select i1 %37, i32 0, i32 131072, !dbg !344
  %40 = or i32 2304, %39, !dbg !345
  %41 = or i32 %40, 0, !dbg !346
  %42 = call i32 (ptr, i32, ...) @open64(ptr noundef %35, i32 noundef %41), !dbg !347
  %43 = load ptr, ptr %7, align 8, !dbg !348
  %44 = getelementptr inbounds %struct.file_stream, ptr %43, i32 0, i32 0, !dbg !349
  store i32 %42, ptr %44, align 8, !dbg !350
  %45 = load ptr, ptr %7, align 8, !dbg !351
  %46 = getelementptr inbounds %struct.file_stream, ptr %45, i32 0, i32 0, !dbg !353
  %47 = load i32, ptr %46, align 8, !dbg !353
  %48 = icmp slt i32 %47, 0, !dbg !354
  br i1 %48, label %49, label %56, !dbg !355

49:                                               ; preds = %34
  %50 = load ptr, ptr %7, align 8, !dbg !356
  %51 = getelementptr inbounds %struct.file_stream, ptr %50, i32 0, i32 1, !dbg !358
  %52 = load ptr, ptr %51, align 8, !dbg !358
  call void (ptr, ...) @msg_errno(ptr noundef @.str.2, ptr noundef %52), !dbg !359
  %53 = load ptr, ptr %7, align 8, !dbg !360
  %54 = getelementptr inbounds %struct.file_stream, ptr %53, i32 0, i32 1, !dbg !361
  %55 = load ptr, ptr %54, align 8, !dbg !361
  call void @free(ptr noundef %55) #11, !dbg !362
  store i32 -1, ptr %4, align 4, !dbg !363
  br label %57, !dbg !363

56:                                               ; preds = %34
  store i32 0, ptr %4, align 4, !dbg !364
  br label %57, !dbg !364

57:                                               ; preds = %56, %49, %33, %15
  %58 = load i32, ptr %4, align 4, !dbg !365
  ret i32 %58, !dbg !365
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @quote_path(ptr noundef %0) #0 !dbg !366 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca i64, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  call void @llvm.dbg.declare(metadata ptr %3, metadata !369, metadata !DIExpression()), !dbg !370
  call void @llvm.dbg.declare(metadata ptr %4, metadata !371, metadata !DIExpression()), !dbg !372
  %6 = load ptr, ptr %3, align 8, !dbg !373
  %7 = call i64 @strlen(ptr noundef %6) #13, !dbg !374
  store i64 %7, ptr %4, align 8, !dbg !372
  call void @llvm.dbg.declare(metadata ptr %5, metadata !375, metadata !DIExpression()), !dbg !376
  %8 = load i64, ptr %4, align 8, !dbg !377
  %9 = add i64 1, %8, !dbg !378
  %10 = add i64 %9, 1, !dbg !379
  %11 = add i64 %10, 1, !dbg !380
  %12 = mul i64 %11, 1, !dbg !381
  %13 = call ptr @xmalloc(i64 noundef %12), !dbg !382
  store ptr %13, ptr %5, align 8, !dbg !383
  %14 = load ptr, ptr %5, align 8, !dbg !384
  %15 = icmp eq ptr %14, null, !dbg !386
  br i1 %15, label %16, label %17, !dbg !387

16:                                               ; preds = %1
  store ptr null, ptr %2, align 8, !dbg !388
  br label %34, !dbg !388

17:                                               ; preds = %1
  %18 = load ptr, ptr %5, align 8, !dbg !389
  %19 = getelementptr inbounds i8, ptr %18, i64 0, !dbg !389
  store i8 34, ptr %19, align 1, !dbg !390
  %20 = load ptr, ptr %5, align 8, !dbg !391
  %21 = getelementptr inbounds i8, ptr %20, i64 1, !dbg !391
  %22 = load ptr, ptr %3, align 8, !dbg !392
  %23 = load i64, ptr %4, align 8, !dbg !393
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %21, ptr align 1 %22, i64 %23, i1 false), !dbg !394
  %24 = load ptr, ptr %5, align 8, !dbg !395
  %25 = load i64, ptr %4, align 8, !dbg !396
  %26 = add i64 1, %25, !dbg !397
  %27 = getelementptr inbounds i8, ptr %24, i64 %26, !dbg !395
  store i8 34, ptr %27, align 1, !dbg !398
  %28 = load ptr, ptr %5, align 8, !dbg !399
  %29 = load i64, ptr %4, align 8, !dbg !400
  %30 = add i64 1, %29, !dbg !401
  %31 = add i64 %30, 1, !dbg !402
  %32 = getelementptr inbounds i8, ptr %28, i64 %31, !dbg !399
  store i8 0, ptr %32, align 1, !dbg !403
  %33 = load ptr, ptr %5, align 8, !dbg !404
  store ptr %33, ptr %2, align 8, !dbg !405
  br label %34, !dbg !405

34:                                               ; preds = %17, %16
  %35 = load ptr, ptr %2, align 8, !dbg !406
  ret ptr %35, !dbg !406
}

declare i32 @open64(ptr noundef, i32 noundef, ...) #6

; Function Attrs: nounwind
declare void @free(ptr noundef) #4

; Function Attrs: noinline nounwind optnone uwtable
define i32 @xopen_for_write(ptr noundef %0, i1 noundef zeroext %1, ptr noundef %2) #0 !dbg !407 {
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca i8, align 1
  %7 = alloca ptr, align 8
  %8 = alloca i32, align 4
  store ptr %0, ptr %5, align 8
  call void @llvm.dbg.declare(metadata ptr %5, metadata !408, metadata !DIExpression()), !dbg !409
  %9 = zext i1 %1 to i8
  store i8 %9, ptr %6, align 1
  call void @llvm.dbg.declare(metadata ptr %6, metadata !410, metadata !DIExpression()), !dbg !411
  store ptr %2, ptr %7, align 8
  call void @llvm.dbg.declare(metadata ptr %7, metadata !412, metadata !DIExpression()), !dbg !413
  call void @llvm.dbg.declare(metadata ptr %8, metadata !414, metadata !DIExpression()), !dbg !415
  store i32 -1, ptr %8, align 4, !dbg !415
  %10 = load ptr, ptr %7, align 8, !dbg !416
  %11 = getelementptr inbounds %struct.file_stream, ptr %10, i32 0, i32 3, !dbg !417
  store ptr null, ptr %11, align 8, !dbg !418
  %12 = load ptr, ptr %7, align 8, !dbg !419
  %13 = getelementptr inbounds %struct.file_stream, ptr %12, i32 0, i32 4, !dbg !420
  store ptr null, ptr %13, align 8, !dbg !421
  %14 = load ptr, ptr %5, align 8, !dbg !422
  %15 = icmp eq ptr %14, null, !dbg !424
  br i1 %15, label %16, label %23, !dbg !425

16:                                               ; preds = %3
  %17 = load ptr, ptr %7, align 8, !dbg !426
  %18 = getelementptr inbounds %struct.file_stream, ptr %17, i32 0, i32 2, !dbg !428
  store i8 1, ptr %18, align 8, !dbg !429
  %19 = load ptr, ptr %7, align 8, !dbg !430
  %20 = getelementptr inbounds %struct.file_stream, ptr %19, i32 0, i32 1, !dbg !431
  store ptr @.str.3, ptr %20, align 8, !dbg !432
  %21 = load ptr, ptr %7, align 8, !dbg !433
  %22 = getelementptr inbounds %struct.file_stream, ptr %21, i32 0, i32 0, !dbg !434
  store i32 1, ptr %22, align 8, !dbg !435
  store i32 0, ptr %4, align 4, !dbg !436
  br label %92, !dbg !436

23:                                               ; preds = %3
  %24 = load ptr, ptr %7, align 8, !dbg !437
  %25 = getelementptr inbounds %struct.file_stream, ptr %24, i32 0, i32 2, !dbg !438
  store i8 0, ptr %25, align 8, !dbg !439
  %26 = load ptr, ptr %5, align 8, !dbg !440
  %27 = call ptr @quote_path(ptr noundef %26), !dbg !441
  %28 = load ptr, ptr %7, align 8, !dbg !442
  %29 = getelementptr inbounds %struct.file_stream, ptr %28, i32 0, i32 1, !dbg !443
  store ptr %27, ptr %29, align 8, !dbg !444
  %30 = load ptr, ptr %7, align 8, !dbg !445
  %31 = getelementptr inbounds %struct.file_stream, ptr %30, i32 0, i32 1, !dbg !447
  %32 = load ptr, ptr %31, align 8, !dbg !447
  %33 = icmp eq ptr %32, null, !dbg !448
  br i1 %33, label %34, label %35, !dbg !449

34:                                               ; preds = %23
  br label %87, !dbg !450

35:                                               ; preds = %23
  br label %36, !dbg !451

36:                                               ; preds = %85, %35
  call void @llvm.dbg.label(metadata !452), !dbg !453
  %37 = load ptr, ptr %5, align 8, !dbg !454
  %38 = call i32 (ptr, i32, ...) @open64(ptr noundef %37, i32 noundef 131265, i32 noundef 420), !dbg !455
  %39 = load ptr, ptr %7, align 8, !dbg !456
  %40 = getelementptr inbounds %struct.file_stream, ptr %39, i32 0, i32 0, !dbg !457
  store i32 %38, ptr %40, align 8, !dbg !458
  %41 = load ptr, ptr %7, align 8, !dbg !459
  %42 = getelementptr inbounds %struct.file_stream, ptr %41, i32 0, i32 0, !dbg !461
  %43 = load i32, ptr %42, align 8, !dbg !461
  %44 = icmp slt i32 %43, 0, !dbg !462
  br i1 %44, label %45, label %86, !dbg !463

45:                                               ; preds = %36
  %46 = call ptr @__errno_location() #10, !dbg !464
  %47 = load i32, ptr %46, align 4, !dbg !464
  %48 = icmp ne i32 %47, 17, !dbg !467
  br i1 %48, label %49, label %53, !dbg !468

49:                                               ; preds = %45
  %50 = load ptr, ptr %7, align 8, !dbg !469
  %51 = getelementptr inbounds %struct.file_stream, ptr %50, i32 0, i32 1, !dbg !471
  %52 = load ptr, ptr %51, align 8, !dbg !471
  call void (ptr, ...) @msg_errno(ptr noundef @.str.4, ptr noundef %52), !dbg !472
  br label %87, !dbg !473

53:                                               ; preds = %45
  %54 = load i8, ptr %6, align 1, !dbg !474
  %55 = trunc i8 %54 to i1, !dbg !474
  br i1 %55, label %77, label %56, !dbg !476

56:                                               ; preds = %53
  %57 = call i32 @isatty(i32 noundef 2) #11, !dbg !477
  %58 = icmp ne i32 %57, 0, !dbg !477
  br i1 %58, label %59, label %62, !dbg !480

59:                                               ; preds = %56
  %60 = call i32 @isatty(i32 noundef 0) #11, !dbg !481
  %61 = icmp ne i32 %60, 0, !dbg !481
  br i1 %61, label %66, label %62, !dbg !482

62:                                               ; preds = %59, %56
  %63 = load ptr, ptr %7, align 8, !dbg !483
  %64 = getelementptr inbounds %struct.file_stream, ptr %63, i32 0, i32 1, !dbg !485
  %65 = load ptr, ptr %64, align 8, !dbg !485
  call void (ptr, ...) @msg(ptr noundef @.str.5, ptr noundef %65), !dbg !486
  store i32 -2, ptr %8, align 4, !dbg !487
  br label %87, !dbg !488

66:                                               ; preds = %59
  %67 = load ptr, ptr @stderr, align 8, !dbg !489
  %68 = load ptr, ptr @program_invocation_name, align 8, !dbg !490
  %69 = load ptr, ptr %7, align 8, !dbg !491
  %70 = getelementptr inbounds %struct.file_stream, ptr %69, i32 0, i32 1, !dbg !492
  %71 = load ptr, ptr %70, align 8, !dbg !492
  %72 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %67, ptr noundef @.str.6, ptr noundef %68, ptr noundef %71), !dbg !493
  %73 = call i32 @getchar(), !dbg !494
  %74 = icmp ne i32 %73, 121, !dbg !496
  br i1 %74, label %75, label %76, !dbg !497

75:                                               ; preds = %66
  call void (ptr, ...) @msg(ptr noundef @.str.7), !dbg !498
  br label %87, !dbg !500

76:                                               ; preds = %66
  br label %77, !dbg !501

77:                                               ; preds = %76, %53
  %78 = load ptr, ptr %5, align 8, !dbg !502
  %79 = call i32 @unlink(ptr noundef %78) #11, !dbg !504
  %80 = icmp ne i32 %79, 0, !dbg !505
  br i1 %80, label %81, label %85, !dbg !506

81:                                               ; preds = %77
  %82 = load ptr, ptr %7, align 8, !dbg !507
  %83 = getelementptr inbounds %struct.file_stream, ptr %82, i32 0, i32 1, !dbg !509
  %84 = load ptr, ptr %83, align 8, !dbg !509
  call void (ptr, ...) @msg_errno(ptr noundef @.str.8, ptr noundef %84), !dbg !510
  br label %87, !dbg !511

85:                                               ; preds = %77
  br label %36, !dbg !512

86:                                               ; preds = %36
  store i32 0, ptr %4, align 4, !dbg !513
  br label %92, !dbg !513

87:                                               ; preds = %81, %75, %62, %49, %34
  call void @llvm.dbg.label(metadata !514), !dbg !515
  %88 = load ptr, ptr %7, align 8, !dbg !516
  %89 = getelementptr inbounds %struct.file_stream, ptr %88, i32 0, i32 1, !dbg !517
  %90 = load ptr, ptr %89, align 8, !dbg !517
  call void @free(ptr noundef %90) #11, !dbg !518
  %91 = load i32, ptr %8, align 4, !dbg !519
  store i32 %91, ptr %4, align 4, !dbg !520
  br label %92, !dbg !520

92:                                               ; preds = %87, %86, %16
  %93 = load i32, ptr %4, align 4, !dbg !521
  ret i32 %93, !dbg !521
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.label(metadata) #1

; Function Attrs: nounwind willreturn memory(none)
declare ptr @__errno_location() #7

; Function Attrs: nounwind
declare i32 @isatty(i32 noundef) #4

declare i32 @fprintf(ptr noundef, ptr noundef, ...) #6

declare i32 @getchar() #6

; Function Attrs: nounwind
declare i32 @unlink(ptr noundef) #4

; Function Attrs: noinline nounwind optnone uwtable
define i32 @map_file_contents(ptr noundef %0, i64 noundef %1) #0 !dbg !522 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca i64, align 8
  store ptr %0, ptr %4, align 8
  call void @llvm.dbg.declare(metadata ptr %4, metadata !525, metadata !DIExpression()), !dbg !526
  store i64 %1, ptr %5, align 8
  call void @llvm.dbg.declare(metadata ptr %5, metadata !527, metadata !DIExpression()), !dbg !528
  %6 = load i64, ptr %5, align 8, !dbg !529
  %7 = icmp eq i64 %6, 0, !dbg !531
  br i1 %7, label %8, label %11, !dbg !532

8:                                                ; preds = %2
  %9 = load ptr, ptr %4, align 8, !dbg !533
  %10 = call i32 @read_full_contents(ptr noundef %9), !dbg !534
  store i32 %10, ptr %3, align 4, !dbg !535
  br label %59, !dbg !535

11:                                               ; preds = %2
  %12 = load i64, ptr %5, align 8, !dbg !536
  %13 = icmp ugt i64 %12, -1, !dbg !538
  br i1 %13, label %14, label %18, !dbg !539

14:                                               ; preds = %11
  %15 = load ptr, ptr %4, align 8, !dbg !540
  %16 = getelementptr inbounds %struct.file_stream, ptr %15, i32 0, i32 1, !dbg !542
  %17 = load ptr, ptr %16, align 8, !dbg !542
  call void (ptr, ...) @msg(ptr noundef @.str.9, ptr noundef %17), !dbg !543
  store i32 -1, ptr %3, align 4, !dbg !544
  br label %59, !dbg !544

18:                                               ; preds = %11
  %19 = load i64, ptr %5, align 8, !dbg !545
  %20 = load ptr, ptr %4, align 8, !dbg !546
  %21 = getelementptr inbounds %struct.file_stream, ptr %20, i32 0, i32 0, !dbg !547
  %22 = load i32, ptr %21, align 8, !dbg !547
  %23 = call ptr @mmap64(ptr noundef null, i64 noundef %19, i32 noundef 1, i32 noundef 1, i32 noundef %22, i64 noundef 0) #11, !dbg !548
  %24 = load ptr, ptr %4, align 8, !dbg !549
  %25 = getelementptr inbounds %struct.file_stream, ptr %24, i32 0, i32 4, !dbg !550
  store ptr %23, ptr %25, align 8, !dbg !551
  %26 = load ptr, ptr %4, align 8, !dbg !552
  %27 = getelementptr inbounds %struct.file_stream, ptr %26, i32 0, i32 4, !dbg !554
  %28 = load ptr, ptr %27, align 8, !dbg !554
  %29 = icmp eq ptr %28, inttoptr (i64 -1 to ptr), !dbg !555
  br i1 %29, label %30, label %52, !dbg !556

30:                                               ; preds = %18
  %31 = load ptr, ptr %4, align 8, !dbg !557
  %32 = getelementptr inbounds %struct.file_stream, ptr %31, i32 0, i32 4, !dbg !559
  store ptr null, ptr %32, align 8, !dbg !560
  %33 = call ptr @__errno_location() #10, !dbg !561
  %34 = load i32, ptr %33, align 4, !dbg !561
  %35 = icmp eq i32 %34, 19, !dbg !563
  br i1 %35, label %36, label %39, !dbg !564

36:                                               ; preds = %30
  %37 = load ptr, ptr %4, align 8, !dbg !565
  %38 = call i32 @read_full_contents(ptr noundef %37), !dbg !566
  store i32 %38, ptr %3, align 4, !dbg !567
  br label %59, !dbg !567

39:                                               ; preds = %30
  %40 = call ptr @__errno_location() #10, !dbg !568
  %41 = load i32, ptr %40, align 4, !dbg !568
  %42 = icmp eq i32 %41, 12, !dbg !570
  br i1 %42, label %43, label %47, !dbg !571

43:                                               ; preds = %39
  %44 = load ptr, ptr %4, align 8, !dbg !572
  %45 = getelementptr inbounds %struct.file_stream, ptr %44, i32 0, i32 1, !dbg !574
  %46 = load ptr, ptr %45, align 8, !dbg !574
  call void (ptr, ...) @msg(ptr noundef @.str.9, ptr noundef %46), !dbg !575
  br label %51, !dbg !576

47:                                               ; preds = %39
  %48 = load ptr, ptr %4, align 8, !dbg !577
  %49 = getelementptr inbounds %struct.file_stream, ptr %48, i32 0, i32 1, !dbg !579
  %50 = load ptr, ptr %49, align 8, !dbg !579
  call void (ptr, ...) @msg_errno(ptr noundef @.str.10, ptr noundef %50), !dbg !580
  br label %51

51:                                               ; preds = %47, %43
  store i32 -1, ptr %3, align 4, !dbg !581
  br label %59, !dbg !581

52:                                               ; preds = %18
  %53 = load ptr, ptr %4, align 8, !dbg !582
  %54 = load ptr, ptr %4, align 8, !dbg !583
  %55 = getelementptr inbounds %struct.file_stream, ptr %54, i32 0, i32 3, !dbg !584
  store ptr %53, ptr %55, align 8, !dbg !585
  %56 = load i64, ptr %5, align 8, !dbg !586
  %57 = load ptr, ptr %4, align 8, !dbg !587
  %58 = getelementptr inbounds %struct.file_stream, ptr %57, i32 0, i32 5, !dbg !588
  store i64 %56, ptr %58, align 8, !dbg !589
  store i32 0, ptr %3, align 4, !dbg !590
  br label %59, !dbg !590

59:                                               ; preds = %52, %51, %36, %14, %8
  %60 = load i32, ptr %3, align 4, !dbg !591
  ret i32 %60, !dbg !591
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @read_full_contents(ptr noundef %0) #0 !dbg !592 {
  %2 = alloca i32, align 4
  %3 = alloca ptr, align 8
  %4 = alloca i64, align 8
  %5 = alloca i64, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i32, align 4
  %8 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  call void @llvm.dbg.declare(metadata ptr %3, metadata !595, metadata !DIExpression()), !dbg !596
  call void @llvm.dbg.declare(metadata ptr %4, metadata !597, metadata !DIExpression()), !dbg !598
  store i64 0, ptr %4, align 8, !dbg !598
  call void @llvm.dbg.declare(metadata ptr %5, metadata !599, metadata !DIExpression()), !dbg !600
  store i64 4096, ptr %5, align 8, !dbg !600
  call void @llvm.dbg.declare(metadata ptr %6, metadata !601, metadata !DIExpression()), !dbg !602
  call void @llvm.dbg.declare(metadata ptr %7, metadata !603, metadata !DIExpression()), !dbg !604
  %9 = load i64, ptr %5, align 8, !dbg !605
  %10 = call ptr @xmalloc(i64 noundef %9), !dbg !606
  store ptr %10, ptr %6, align 8, !dbg !607
  %11 = load ptr, ptr %6, align 8, !dbg !608
  %12 = icmp eq ptr %11, null, !dbg !610
  br i1 %12, label %13, label %14, !dbg !611

13:                                               ; preds = %1
  store i32 -1, ptr %2, align 4, !dbg !612
  br label %80, !dbg !612

14:                                               ; preds = %1
  br label %15, !dbg !613

15:                                               ; preds = %63, %14
  %16 = load i64, ptr %4, align 8, !dbg !614
  %17 = load i64, ptr %5, align 8, !dbg !617
  %18 = icmp eq i64 %16, %17, !dbg !618
  br i1 %18, label %19, label %45, !dbg !619

19:                                               ; preds = %15
  call void @llvm.dbg.declare(metadata ptr %8, metadata !620, metadata !DIExpression()), !dbg !622
  %20 = load i64, ptr %5, align 8, !dbg !623
  %21 = icmp eq i64 %20, -1, !dbg !625
  br i1 %21, label %22, label %23, !dbg !626

22:                                               ; preds = %19
  br label %76, !dbg !627

23:                                               ; preds = %19
  %24 = load i64, ptr %5, align 8, !dbg !628
  %25 = sub i64 -1, %24, !dbg !628
  %26 = load i64, ptr %5, align 8, !dbg !628
  %27 = icmp ule i64 %25, %26, !dbg !628
  br i1 %27, label %28, label %31, !dbg !628

28:                                               ; preds = %23
  %29 = load i64, ptr %5, align 8, !dbg !628
  %30 = sub i64 -1, %29, !dbg !628
  br label %33, !dbg !628

31:                                               ; preds = %23
  %32 = load i64, ptr %5, align 8, !dbg !628
  br label %33, !dbg !628

33:                                               ; preds = %31, %28
  %34 = phi i64 [ %30, %28 ], [ %32, %31 ], !dbg !628
  %35 = load i64, ptr %5, align 8, !dbg !629
  %36 = add i64 %35, %34, !dbg !629
  store i64 %36, ptr %5, align 8, !dbg !629
  %37 = load ptr, ptr %6, align 8, !dbg !630
  %38 = load i64, ptr %5, align 8, !dbg !631
  %39 = call ptr @realloc(ptr noundef %37, i64 noundef %38) #14, !dbg !632
  store ptr %39, ptr %8, align 8, !dbg !633
  %40 = load ptr, ptr %8, align 8, !dbg !634
  %41 = icmp eq ptr %40, null, !dbg !636
  br i1 %41, label %42, label %43, !dbg !637

42:                                               ; preds = %33
  br label %76, !dbg !638

43:                                               ; preds = %33
  %44 = load ptr, ptr %8, align 8, !dbg !639
  store ptr %44, ptr %6, align 8, !dbg !640
  br label %45, !dbg !641

45:                                               ; preds = %43, %15
  %46 = load ptr, ptr %3, align 8, !dbg !642
  %47 = load ptr, ptr %6, align 8, !dbg !643
  %48 = load i64, ptr %4, align 8, !dbg !644
  %49 = getelementptr inbounds i8, ptr %47, i64 %48, !dbg !643
  %50 = load i64, ptr %5, align 8, !dbg !645
  %51 = load i64, ptr %4, align 8, !dbg !646
  %52 = sub i64 %50, %51, !dbg !647
  %53 = call i64 @xread(ptr noundef %46, ptr noundef %49, i64 noundef %52), !dbg !648
  %54 = trunc i64 %53 to i32, !dbg !648
  store i32 %54, ptr %7, align 4, !dbg !649
  %55 = load i32, ptr %7, align 4, !dbg !650
  %56 = icmp slt i32 %55, 0, !dbg !652
  br i1 %56, label %57, label %58, !dbg !653

57:                                               ; preds = %45
  br label %73, !dbg !654

58:                                               ; preds = %45
  %59 = load i32, ptr %7, align 4, !dbg !655
  %60 = sext i32 %59 to i64, !dbg !655
  %61 = load i64, ptr %4, align 8, !dbg !656
  %62 = add i64 %61, %60, !dbg !656
  store i64 %62, ptr %4, align 8, !dbg !656
  br label %63, !dbg !657

63:                                               ; preds = %58
  %64 = load i32, ptr %7, align 4, !dbg !658
  %65 = icmp ne i32 %64, 0, !dbg !659
  br i1 %65, label %15, label %66, !dbg !657, !llvm.loop !660

66:                                               ; preds = %63
  %67 = load ptr, ptr %6, align 8, !dbg !662
  %68 = load ptr, ptr %3, align 8, !dbg !663
  %69 = getelementptr inbounds %struct.file_stream, ptr %68, i32 0, i32 4, !dbg !664
  store ptr %67, ptr %69, align 8, !dbg !665
  %70 = load i64, ptr %4, align 8, !dbg !666
  %71 = load ptr, ptr %3, align 8, !dbg !667
  %72 = getelementptr inbounds %struct.file_stream, ptr %71, i32 0, i32 5, !dbg !668
  store i64 %70, ptr %72, align 8, !dbg !669
  store i32 0, ptr %2, align 4, !dbg !670
  br label %80, !dbg !670

73:                                               ; preds = %76, %57
  call void @llvm.dbg.label(metadata !671), !dbg !672
  %74 = load ptr, ptr %6, align 8, !dbg !673
  call void @free(ptr noundef %74) #11, !dbg !674
  %75 = load i32, ptr %7, align 4, !dbg !675
  store i32 %75, ptr %2, align 4, !dbg !676
  br label %80, !dbg !676

76:                                               ; preds = %42, %22
  call void @llvm.dbg.label(metadata !677), !dbg !678
  %77 = load ptr, ptr %3, align 8, !dbg !679
  %78 = getelementptr inbounds %struct.file_stream, ptr %77, i32 0, i32 1, !dbg !680
  %79 = load ptr, ptr %78, align 8, !dbg !680
  call void (ptr, ...) @msg(ptr noundef @.str.21, ptr noundef %79), !dbg !681
  store i32 -1, ptr %7, align 4, !dbg !682
  br label %73, !dbg !683

80:                                               ; preds = %73, %66, %13
  %81 = load i32, ptr %2, align 4, !dbg !684
  ret i32 %81, !dbg !684
}

; Function Attrs: nounwind
declare ptr @mmap64(ptr noundef, i64 noundef, i32 noundef, i32 noundef, i32 noundef, i64 noundef) #4

; Function Attrs: noinline nounwind optnone uwtable
define i64 @xread(ptr noundef %0, ptr noundef %1, i64 noundef %2) #0 !dbg !685 {
  %4 = alloca i64, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i64, align 8
  %8 = alloca ptr, align 8
  %9 = alloca i64, align 8
  %10 = alloca i64, align 8
  store ptr %0, ptr %5, align 8
  call void @llvm.dbg.declare(metadata ptr %5, metadata !691, metadata !DIExpression()), !dbg !692
  store ptr %1, ptr %6, align 8
  call void @llvm.dbg.declare(metadata ptr %6, metadata !693, metadata !DIExpression()), !dbg !694
  store i64 %2, ptr %7, align 8
  call void @llvm.dbg.declare(metadata ptr %7, metadata !695, metadata !DIExpression()), !dbg !696
  call void @llvm.dbg.declare(metadata ptr %8, metadata !697, metadata !DIExpression()), !dbg !698
  %11 = load ptr, ptr %6, align 8, !dbg !699
  store ptr %11, ptr %8, align 8, !dbg !698
  call void @llvm.dbg.declare(metadata ptr %9, metadata !700, metadata !DIExpression()), !dbg !701
  %12 = load i64, ptr %7, align 8, !dbg !702
  store i64 %12, ptr %9, align 8, !dbg !701
  br label %13, !dbg !703

13:                                               ; preds = %48, %43, %3
  %14 = load i64, ptr %7, align 8, !dbg !704
  %15 = icmp ne i64 %14, 0, !dbg !705
  br i1 %15, label %16, label %55, !dbg !703

16:                                               ; preds = %13
  call void @llvm.dbg.declare(metadata ptr %10, metadata !706, metadata !DIExpression()), !dbg !708
  %17 = load ptr, ptr %5, align 8, !dbg !709
  %18 = getelementptr inbounds %struct.file_stream, ptr %17, i32 0, i32 0, !dbg !710
  %19 = load i32, ptr %18, align 8, !dbg !710
  %20 = load ptr, ptr %8, align 8, !dbg !711
  %21 = load i64, ptr %7, align 8, !dbg !712
  %22 = icmp ule i64 %21, 2147483647, !dbg !712
  br i1 %22, label %23, label %25, !dbg !712

23:                                               ; preds = %16
  %24 = load i64, ptr %7, align 8, !dbg !712
  br label %26, !dbg !712

25:                                               ; preds = %16
  br label %26, !dbg !712

26:                                               ; preds = %25, %23
  %27 = phi i64 [ %24, %23 ], [ 2147483647, %25 ], !dbg !712
  %28 = call i64 @read(i32 noundef %19, ptr noundef %20, i64 noundef %27), !dbg !713
  store i64 %28, ptr %10, align 8, !dbg !708
  %29 = load i64, ptr %10, align 8, !dbg !714
  %30 = icmp eq i64 %29, 0, !dbg !716
  br i1 %30, label %31, label %32, !dbg !717

31:                                               ; preds = %26
  br label %55, !dbg !718

32:                                               ; preds = %26
  %33 = load i64, ptr %10, align 8, !dbg !719
  %34 = icmp slt i64 %33, 0, !dbg !721
  br i1 %34, label %35, label %48, !dbg !722

35:                                               ; preds = %32
  %36 = call ptr @__errno_location() #10, !dbg !723
  %37 = load i32, ptr %36, align 4, !dbg !723
  %38 = icmp eq i32 %37, 11, !dbg !726
  br i1 %38, label %43, label %39, !dbg !727

39:                                               ; preds = %35
  %40 = call ptr @__errno_location() #10, !dbg !728
  %41 = load i32, ptr %40, align 4, !dbg !728
  %42 = icmp eq i32 %41, 4, !dbg !729
  br i1 %42, label %43, label %44, !dbg !730

43:                                               ; preds = %39, %35
  br label %13, !dbg !731, !llvm.loop !732

44:                                               ; preds = %39
  %45 = load ptr, ptr %5, align 8, !dbg !734
  %46 = getelementptr inbounds %struct.file_stream, ptr %45, i32 0, i32 1, !dbg !735
  %47 = load ptr, ptr %46, align 8, !dbg !735
  call void (ptr, ...) @msg_errno(ptr noundef @.str.11, ptr noundef %47), !dbg !736
  store i64 -1, ptr %4, align 8, !dbg !737
  br label %59, !dbg !737

48:                                               ; preds = %32
  %49 = load i64, ptr %10, align 8, !dbg !738
  %50 = load ptr, ptr %8, align 8, !dbg !739
  %51 = getelementptr inbounds i8, ptr %50, i64 %49, !dbg !739
  store ptr %51, ptr %8, align 8, !dbg !739
  %52 = load i64, ptr %10, align 8, !dbg !740
  %53 = load i64, ptr %7, align 8, !dbg !741
  %54 = sub i64 %53, %52, !dbg !741
  store i64 %54, ptr %7, align 8, !dbg !741
  br label %13, !dbg !703, !llvm.loop !732

55:                                               ; preds = %31, %13
  %56 = load i64, ptr %9, align 8, !dbg !742
  %57 = load i64, ptr %7, align 8, !dbg !743
  %58 = sub i64 %56, %57, !dbg !744
  store i64 %58, ptr %4, align 8, !dbg !745
  br label %59, !dbg !745

59:                                               ; preds = %55, %44
  %60 = load i64, ptr %4, align 8, !dbg !746
  ret i64 %60, !dbg !746
}

declare i64 @read(i32 noundef, ptr noundef, i64 noundef) #6

; Function Attrs: noinline nounwind optnone uwtable
define i32 @full_write(ptr noundef %0, ptr noundef %1, i64 noundef %2) #0 !dbg !747 {
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i64, align 8
  %8 = alloca ptr, align 8
  %9 = alloca i64, align 8
  store ptr %0, ptr %5, align 8
  call void @llvm.dbg.declare(metadata ptr %5, metadata !752, metadata !DIExpression()), !dbg !753
  store ptr %1, ptr %6, align 8
  call void @llvm.dbg.declare(metadata ptr %6, metadata !754, metadata !DIExpression()), !dbg !755
  store i64 %2, ptr %7, align 8
  call void @llvm.dbg.declare(metadata ptr %7, metadata !756, metadata !DIExpression()), !dbg !757
  call void @llvm.dbg.declare(metadata ptr %8, metadata !758, metadata !DIExpression()), !dbg !759
  %10 = load ptr, ptr %6, align 8, !dbg !760
  store ptr %10, ptr %8, align 8, !dbg !759
  br label %11, !dbg !761

11:                                               ; preds = %33, %3
  %12 = load i64, ptr %7, align 8, !dbg !762
  %13 = icmp ne i64 %12, 0, !dbg !763
  br i1 %13, label %14, label %40, !dbg !761

14:                                               ; preds = %11
  call void @llvm.dbg.declare(metadata ptr %9, metadata !764, metadata !DIExpression()), !dbg !766
  %15 = load ptr, ptr %5, align 8, !dbg !767
  %16 = getelementptr inbounds %struct.file_stream, ptr %15, i32 0, i32 0, !dbg !768
  %17 = load i32, ptr %16, align 8, !dbg !768
  %18 = load ptr, ptr %8, align 8, !dbg !769
  %19 = load i64, ptr %7, align 8, !dbg !770
  %20 = icmp ule i64 %19, 2147483647, !dbg !770
  br i1 %20, label %21, label %23, !dbg !770

21:                                               ; preds = %14
  %22 = load i64, ptr %7, align 8, !dbg !770
  br label %24, !dbg !770

23:                                               ; preds = %14
  br label %24, !dbg !770

24:                                               ; preds = %23, %21
  %25 = phi i64 [ %22, %21 ], [ 2147483647, %23 ], !dbg !770
  %26 = call i64 @write(i32 noundef %17, ptr noundef %18, i64 noundef %25), !dbg !771
  store i64 %26, ptr %9, align 8, !dbg !766
  %27 = load i64, ptr %9, align 8, !dbg !772
  %28 = icmp sle i64 %27, 0, !dbg !774
  br i1 %28, label %29, label %33, !dbg !775

29:                                               ; preds = %24
  %30 = load ptr, ptr %5, align 8, !dbg !776
  %31 = getelementptr inbounds %struct.file_stream, ptr %30, i32 0, i32 1, !dbg !778
  %32 = load ptr, ptr %31, align 8, !dbg !778
  call void (ptr, ...) @msg_errno(ptr noundef @.str.12, ptr noundef %32), !dbg !779
  store i32 -1, ptr %4, align 4, !dbg !780
  br label %41, !dbg !780

33:                                               ; preds = %24
  %34 = load i64, ptr %9, align 8, !dbg !781
  %35 = load ptr, ptr %8, align 8, !dbg !782
  %36 = getelementptr inbounds i8, ptr %35, i64 %34, !dbg !782
  store ptr %36, ptr %8, align 8, !dbg !782
  %37 = load i64, ptr %9, align 8, !dbg !783
  %38 = load i64, ptr %7, align 8, !dbg !784
  %39 = sub i64 %38, %37, !dbg !784
  store i64 %39, ptr %7, align 8, !dbg !784
  br label %11, !dbg !761, !llvm.loop !785

40:                                               ; preds = %11
  store i32 0, ptr %4, align 4, !dbg !787
  br label %41, !dbg !787

41:                                               ; preds = %40, %29
  %42 = load i32, ptr %4, align 4, !dbg !788
  ret i32 %42, !dbg !788
}

declare i64 @write(i32 noundef, ptr noundef, i64 noundef) #6

; Function Attrs: noinline nounwind optnone uwtable
define i32 @xclose(ptr noundef %0) #0 !dbg !789 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
  call void @llvm.dbg.declare(metadata ptr %2, metadata !790, metadata !DIExpression()), !dbg !791
  call void @llvm.dbg.declare(metadata ptr %3, metadata !792, metadata !DIExpression()), !dbg !793
  store i32 0, ptr %3, align 4, !dbg !793
  %4 = load ptr, ptr %2, align 8, !dbg !794
  %5 = getelementptr inbounds %struct.file_stream, ptr %4, i32 0, i32 2, !dbg !796
  %6 = load i8, ptr %5, align 8, !dbg !796
  %7 = trunc i8 %6 to i1, !dbg !796
  br i1 %7, label %22, label %8, !dbg !797

8:                                                ; preds = %1
  %9 = load ptr, ptr %2, align 8, !dbg !798
  %10 = getelementptr inbounds %struct.file_stream, ptr %9, i32 0, i32 0, !dbg !801
  %11 = load i32, ptr %10, align 8, !dbg !801
  %12 = call i32 @close(i32 noundef %11), !dbg !802
  %13 = icmp ne i32 %12, 0, !dbg !803
  br i1 %13, label %14, label %18, !dbg !804

14:                                               ; preds = %8
  %15 = load ptr, ptr %2, align 8, !dbg !805
  %16 = getelementptr inbounds %struct.file_stream, ptr %15, i32 0, i32 1, !dbg !807
  %17 = load ptr, ptr %16, align 8, !dbg !807
  call void (ptr, ...) @msg_errno(ptr noundef @.str.13, ptr noundef %17), !dbg !808
  store i32 -1, ptr %3, align 4, !dbg !809
  br label %18, !dbg !810

18:                                               ; preds = %14, %8
  %19 = load ptr, ptr %2, align 8, !dbg !811
  %20 = getelementptr inbounds %struct.file_stream, ptr %19, i32 0, i32 1, !dbg !812
  %21 = load ptr, ptr %20, align 8, !dbg !812
  call void @free(ptr noundef %21) #11, !dbg !813
  br label %22, !dbg !814

22:                                               ; preds = %18, %1
  %23 = load ptr, ptr %2, align 8, !dbg !815
  %24 = getelementptr inbounds %struct.file_stream, ptr %23, i32 0, i32 3, !dbg !817
  %25 = load ptr, ptr %24, align 8, !dbg !817
  %26 = icmp ne ptr %25, null, !dbg !818
  br i1 %26, label %27, label %37, !dbg !819

27:                                               ; preds = %22
  %28 = load ptr, ptr %2, align 8, !dbg !820
  %29 = getelementptr inbounds %struct.file_stream, ptr %28, i32 0, i32 4, !dbg !822
  %30 = load ptr, ptr %29, align 8, !dbg !822
  %31 = load ptr, ptr %2, align 8, !dbg !823
  %32 = getelementptr inbounds %struct.file_stream, ptr %31, i32 0, i32 5, !dbg !824
  %33 = load i64, ptr %32, align 8, !dbg !824
  %34 = call i32 @munmap(ptr noundef %30, i64 noundef %33) #11, !dbg !825
  %35 = load ptr, ptr %2, align 8, !dbg !826
  %36 = getelementptr inbounds %struct.file_stream, ptr %35, i32 0, i32 3, !dbg !827
  store ptr null, ptr %36, align 8, !dbg !828
  br label %41, !dbg !829

37:                                               ; preds = %22
  %38 = load ptr, ptr %2, align 8, !dbg !830
  %39 = getelementptr inbounds %struct.file_stream, ptr %38, i32 0, i32 4, !dbg !832
  %40 = load ptr, ptr %39, align 8, !dbg !832
  call void @free(ptr noundef %40) #11, !dbg !833
  br label %41

41:                                               ; preds = %37, %27
  %42 = load ptr, ptr %2, align 8, !dbg !834
  %43 = getelementptr inbounds %struct.file_stream, ptr %42, i32 0, i32 4, !dbg !835
  store ptr null, ptr %43, align 8, !dbg !836
  %44 = load ptr, ptr %2, align 8, !dbg !837
  %45 = getelementptr inbounds %struct.file_stream, ptr %44, i32 0, i32 0, !dbg !838
  store i32 -1, ptr %45, align 8, !dbg !839
  %46 = load ptr, ptr %2, align 8, !dbg !840
  %47 = getelementptr inbounds %struct.file_stream, ptr %46, i32 0, i32 1, !dbg !841
  store ptr null, ptr %47, align 8, !dbg !842
  %48 = load i32, ptr %3, align 4, !dbg !843
  ret i32 %48, !dbg !844
}

declare i32 @close(i32 noundef) #6

; Function Attrs: nounwind
declare i32 @munmap(ptr noundef, i64 noundef) #4

; Function Attrs: noinline nounwind optnone uwtable
define i32 @parse_compression_level(i8 noundef signext %0, ptr noundef %1) #0 !dbg !845 {
  %3 = alloca i32, align 4
  %4 = alloca i8, align 1
  %5 = alloca ptr, align 8
  %6 = alloca i64, align 8
  %7 = alloca ptr, align 8
  store i8 %0, ptr %4, align 1
  call void @llvm.dbg.declare(metadata ptr %4, metadata !848, metadata !DIExpression()), !dbg !849
  store ptr %1, ptr %5, align 8
  call void @llvm.dbg.declare(metadata ptr %5, metadata !850, metadata !DIExpression()), !dbg !851
  call void @llvm.dbg.declare(metadata ptr %6, metadata !852, metadata !DIExpression()), !dbg !853
  %8 = load i8, ptr %4, align 1, !dbg !854
  %9 = sext i8 %8 to i32, !dbg !854
  %10 = sub nsw i32 %9, 48, !dbg !855
  %11 = sext i32 %10 to i64, !dbg !854
  store i64 %11, ptr %6, align 8, !dbg !853
  call void @llvm.dbg.declare(metadata ptr %7, metadata !856, metadata !DIExpression()), !dbg !857
  %12 = load ptr, ptr %5, align 8, !dbg !858
  %13 = icmp eq ptr %12, null, !dbg !860
  br i1 %13, label %14, label %15, !dbg !861

14:                                               ; preds = %2
  store ptr @.str.14, ptr %5, align 8, !dbg !862
  br label %15, !dbg !863

15:                                               ; preds = %14, %2
  %16 = load ptr, ptr %5, align 8, !dbg !864
  store ptr %16, ptr %7, align 8, !dbg !866
  br label %17, !dbg !867

17:                                               ; preds = %38, %15
  %18 = load ptr, ptr %7, align 8, !dbg !868
  %19 = load i8, ptr %18, align 1, !dbg !870
  %20 = sext i8 %19 to i32, !dbg !870
  %21 = icmp sge i32 %20, 48, !dbg !871
  br i1 %21, label %22, label %27, !dbg !872

22:                                               ; preds = %17
  %23 = load ptr, ptr %7, align 8, !dbg !873
  %24 = load i8, ptr %23, align 1, !dbg !874
  %25 = sext i8 %24 to i32, !dbg !874
  %26 = icmp sle i32 %25, 57, !dbg !875
  br label %27

27:                                               ; preds = %22, %17
  %28 = phi i1 [ false, %17 ], [ %26, %22 ], !dbg !876
  br i1 %28, label %29, label %41, !dbg !877

29:                                               ; preds = %27
  %30 = load i64, ptr %6, align 8, !dbg !878
  %31 = mul i64 %30, 10, !dbg !879
  %32 = load ptr, ptr %7, align 8, !dbg !880
  %33 = load i8, ptr %32, align 1, !dbg !881
  %34 = sext i8 %33 to i32, !dbg !881
  %35 = sub nsw i32 %34, 48, !dbg !882
  %36 = sext i32 %35 to i64, !dbg !883
  %37 = add i64 %31, %36, !dbg !884
  store i64 %37, ptr %6, align 8, !dbg !885
  br label %38, !dbg !886

38:                                               ; preds = %29
  %39 = load ptr, ptr %7, align 8, !dbg !887
  %40 = getelementptr inbounds i8, ptr %39, i32 1, !dbg !887
  store ptr %40, ptr %7, align 8, !dbg !887
  br label %17, !dbg !888, !llvm.loop !889

41:                                               ; preds = %27
  %42 = load i64, ptr %6, align 8, !dbg !891
  %43 = icmp ult i64 %42, 1, !dbg !893
  br i1 %43, label %52, label %44, !dbg !894

44:                                               ; preds = %41
  %45 = load i64, ptr %6, align 8, !dbg !895
  %46 = icmp ugt i64 %45, 12, !dbg !896
  br i1 %46, label %52, label %47, !dbg !897

47:                                               ; preds = %44
  %48 = load ptr, ptr %7, align 8, !dbg !898
  %49 = load i8, ptr %48, align 1, !dbg !899
  %50 = sext i8 %49 to i32, !dbg !899
  %51 = icmp ne i32 %50, 0, !dbg !900
  br i1 %51, label %52, label %56, !dbg !901

52:                                               ; preds = %47, %44, %41
  %53 = load i8, ptr %4, align 1, !dbg !902
  %54 = sext i8 %53 to i32, !dbg !902
  %55 = load ptr, ptr %5, align 8, !dbg !904
  call void (ptr, ...) @msg(ptr noundef @.str.15, i32 noundef %54, ptr noundef %55), !dbg !905
  store i32 0, ptr %3, align 4, !dbg !906
  br label %59, !dbg !906

56:                                               ; preds = %47
  %57 = load i64, ptr %6, align 8, !dbg !907
  %58 = trunc i64 %57 to i32, !dbg !907
  store i32 %58, ptr %3, align 4, !dbg !908
  br label %59, !dbg !908

59:                                               ; preds = %56, %52
  %60 = load i32, ptr %3, align 4, !dbg !909
  ret i32 %60, !dbg !909
}

; Function Attrs: noinline nounwind optnone uwtable
define ptr @alloc_compressor(i32 noundef %0) #0 !dbg !910 {
  %2 = alloca i32, align 4
  %3 = alloca ptr, align 8
  store i32 %0, ptr %2, align 4
  call void @llvm.dbg.declare(metadata ptr %2, metadata !916, metadata !DIExpression()), !dbg !917
  call void @llvm.dbg.declare(metadata ptr %3, metadata !918, metadata !DIExpression()), !dbg !919
  %4 = load i32, ptr %2, align 4, !dbg !920
  %5 = call ptr @libdeflate_alloc_compressor(i32 noundef %4), !dbg !921
  store ptr %5, ptr %3, align 8, !dbg !922
  %6 = load ptr, ptr %3, align 8, !dbg !923
  %7 = icmp eq ptr %6, null, !dbg !925
  br i1 %7, label %8, label %10, !dbg !926

8:                                                ; preds = %1
  %9 = load i32, ptr %2, align 4, !dbg !927
  call void (ptr, ...) @msg_errno(ptr noundef @.str.16, i32 noundef %9), !dbg !929
  br label %10, !dbg !930

10:                                               ; preds = %8, %1
  %11 = load ptr, ptr %3, align 8, !dbg !931
  ret ptr %11, !dbg !932
}

declare ptr @libdeflate_alloc_compressor(i32 noundef) #6

; Function Attrs: noinline nounwind optnone uwtable
define ptr @alloc_decompressor() #0 !dbg !933 {
  %1 = alloca ptr, align 8
  call void @llvm.dbg.declare(metadata ptr %1, metadata !938, metadata !DIExpression()), !dbg !939
  %2 = call ptr @libdeflate_alloc_decompressor(), !dbg !940
  store ptr %2, ptr %1, align 8, !dbg !941
  %3 = load ptr, ptr %1, align 8, !dbg !942
  %4 = icmp eq ptr %3, null, !dbg !944
  br i1 %4, label %5, label %6, !dbg !945

5:                                                ; preds = %0
  call void (ptr, ...) @msg_errno(ptr noundef @.str.17), !dbg !946
  br label %6, !dbg !946

6:                                                ; preds = %5, %0
  %7 = load ptr, ptr %1, align 8, !dbg !947
  ret ptr %7, !dbg !948
}

declare ptr @libdeflate_alloc_decompressor() #6

declare i32 @vfprintf(ptr noundef, ptr noundef, ptr noundef) #6

; Function Attrs: nounwind
declare ptr @strerror(i32 noundef) #4

; Function Attrs: nounwind willreturn memory(read)
declare i64 @strlen(ptr noundef) #5

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #8

; Function Attrs: nounwind allocsize(1)
declare ptr @realloc(ptr noundef, i64 noundef) #9

attributes #0 = { noinline nounwind optnone uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { nocallback nofree nosync nounwind willreturn }
attributes #3 = { nounwind allocsize(0) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { nounwind willreturn memory(read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { nounwind willreturn memory(none) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #8 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #9 = { nounwind allocsize(1) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #10 = { nounwind willreturn memory(none) }
attributes #11 = { nounwind }
attributes #12 = { nounwind allocsize(0) }
attributes #13 = { nounwind willreturn memory(read) }
attributes #14 = { nounwind allocsize(1) }

!llvm.dbg.cu = !{!36}
!llvm.module.flags = !{!119, !120, !121, !122, !123}
!llvm.ident = !{!124}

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
!36 = distinct !DICompileUnit(language: DW_LANG_C99, file: !37, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !38, globals: !47, splitDebugInlining: false, nameTableKind: None)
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
!124 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!125 = distinct !DISubprogram(name: "msg", scope: !2, file: !2, line: 78, type: !126, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !36, retainedNodes: !128)
!126 = !DISubroutineType(types: !127)
!127 = !{null, !117, null}
!128 = !{}
!129 = !DILocalVariable(name: "format", arg: 1, scope: !125, file: !2, line: 78, type: !117)
!130 = !DILocation(line: 78, column: 17, scope: !125)
!131 = !DILocalVariable(name: "va", scope: !125, file: !2, line: 80, type: !132)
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
!143 = !DILocation(line: 80, column: 10, scope: !125)
!144 = !DILocation(line: 82, column: 2, scope: !125)
!145 = !DILocation(line: 83, column: 9, scope: !125)
!146 = !DILocation(line: 83, column: 24, scope: !125)
!147 = !DILocation(line: 83, column: 2, scope: !125)
!148 = !DILocation(line: 84, column: 2, scope: !125)
!149 = !DILocation(line: 85, column: 1, scope: !125)
!150 = distinct !DISubprogram(name: "do_msg", scope: !2, file: !2, line: 62, type: !151, scopeLine: 63, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !36, retainedNodes: !128)
!151 = !DISubroutineType(types: !152)
!152 = !{null, !117, !153, !154}
!153 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!154 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !136, size: 64)
!155 = !DILocalVariable(name: "format", arg: 1, scope: !150, file: !2, line: 62, type: !117)
!156 = !DILocation(line: 62, column: 20, scope: !150)
!157 = !DILocalVariable(name: "with_errno", arg: 2, scope: !150, file: !2, line: 62, type: !153)
!158 = !DILocation(line: 62, column: 33, scope: !150)
!159 = !DILocalVariable(name: "va", arg: 3, scope: !150, file: !2, line: 62, type: !154)
!160 = !DILocation(line: 62, column: 53, scope: !150)
!161 = !DILocalVariable(name: "saved_errno", scope: !150, file: !2, line: 64, type: !162)
!162 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!163 = !DILocation(line: 64, column: 6, scope: !150)
!164 = !DILocation(line: 64, column: 20, scope: !150)
!165 = !DILocation(line: 66, column: 10, scope: !150)
!166 = !DILocation(line: 66, column: 29, scope: !150)
!167 = !DILocation(line: 66, column: 2, scope: !150)
!168 = !DILocation(line: 67, column: 11, scope: !150)
!169 = !DILocation(line: 67, column: 19, scope: !150)
!170 = !DILocation(line: 67, column: 27, scope: !150)
!171 = !DILocation(line: 67, column: 2, scope: !150)
!172 = !DILocation(line: 68, column: 6, scope: !173)
!173 = distinct !DILexicalBlock(scope: !150, file: !2, line: 68, column: 6)
!174 = !DILocation(line: 68, column: 6, scope: !150)
!175 = !DILocation(line: 69, column: 11, scope: !173)
!176 = !DILocation(line: 69, column: 38, scope: !173)
!177 = !DILocation(line: 69, column: 29, scope: !173)
!178 = !DILocation(line: 69, column: 3, scope: !173)
!179 = !DILocation(line: 71, column: 11, scope: !173)
!180 = !DILocation(line: 71, column: 3, scope: !173)
!181 = !DILocation(line: 73, column: 10, scope: !150)
!182 = !DILocation(line: 73, column: 2, scope: !150)
!183 = !DILocation(line: 73, column: 8, scope: !150)
!184 = !DILocation(line: 74, column: 1, scope: !150)
!185 = distinct !DISubprogram(name: "msg_errno", scope: !2, file: !2, line: 89, type: !126, scopeLine: 90, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !36, retainedNodes: !128)
!186 = !DILocalVariable(name: "format", arg: 1, scope: !185, file: !2, line: 89, type: !117)
!187 = !DILocation(line: 89, column: 23, scope: !185)
!188 = !DILocalVariable(name: "va", scope: !185, file: !2, line: 91, type: !132)
!189 = !DILocation(line: 91, column: 10, scope: !185)
!190 = !DILocation(line: 93, column: 2, scope: !185)
!191 = !DILocation(line: 94, column: 9, scope: !185)
!192 = !DILocation(line: 94, column: 23, scope: !185)
!193 = !DILocation(line: 94, column: 2, scope: !185)
!194 = !DILocation(line: 95, column: 2, scope: !185)
!195 = !DILocation(line: 96, column: 1, scope: !185)
!196 = distinct !DISubprogram(name: "xmalloc", scope: !2, file: !2, line: 100, type: !197, scopeLine: 101, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !36, retainedNodes: !128)
!197 = !DISubroutineType(types: !198)
!198 = !{!39, !199}
!199 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !200, line: 18, baseType: !46)
!200 = !DIFile(filename: "/usr/lib/llvm-18/lib/clang/18/include/__stddef_size_t.h", directory: "", checksumkind: CSK_MD5, checksum: "2c44e821a2b1951cde2eb0fb2e656867")
!201 = !DILocalVariable(name: "size", arg: 1, scope: !196, file: !2, line: 100, type: !199)
!202 = !DILocation(line: 100, column: 16, scope: !196)
!203 = !DILocalVariable(name: "p", scope: !196, file: !2, line: 102, type: !39)
!204 = !DILocation(line: 102, column: 8, scope: !196)
!205 = !DILocation(line: 102, column: 19, scope: !196)
!206 = !DILocation(line: 102, column: 12, scope: !196)
!207 = !DILocation(line: 103, column: 6, scope: !208)
!208 = distinct !DILexicalBlock(scope: !196, file: !2, line: 103, column: 6)
!209 = !DILocation(line: 103, column: 8, scope: !208)
!210 = !DILocation(line: 103, column: 16, scope: !208)
!211 = !DILocation(line: 103, column: 19, scope: !208)
!212 = !DILocation(line: 103, column: 24, scope: !208)
!213 = !DILocation(line: 103, column: 6, scope: !196)
!214 = !DILocation(line: 104, column: 7, scope: !208)
!215 = !DILocation(line: 104, column: 5, scope: !208)
!216 = !DILocation(line: 104, column: 3, scope: !208)
!217 = !DILocation(line: 105, column: 6, scope: !218)
!218 = distinct !DILexicalBlock(scope: !196, file: !2, line: 105, column: 6)
!219 = !DILocation(line: 105, column: 8, scope: !218)
!220 = !DILocation(line: 105, column: 6, scope: !196)
!221 = !DILocation(line: 106, column: 3, scope: !218)
!222 = !DILocation(line: 107, column: 9, scope: !196)
!223 = !DILocation(line: 107, column: 2, scope: !196)
!224 = distinct !DISubprogram(name: "timer_ticks", scope: !2, file: !2, line: 115, type: !225, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !36, retainedNodes: !128)
!225 = !DISubroutineType(types: !226)
!226 = !{!40}
!227 = !DILocalVariable(name: "tv", scope: !224, file: !2, line: 126, type: !228)
!228 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "timeval", file: !229, line: 8, size: 128, elements: !230)
!229 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/types/struct_timeval.h", directory: "", checksumkind: CSK_MD5, checksum: "9b45d950050c215f216850b27bd1e8f3")
!230 = !{!231, !234}
!231 = !DIDerivedType(tag: DW_TAG_member, name: "tv_sec", scope: !228, file: !229, line: 14, baseType: !232, size: 64)
!232 = !DIDerivedType(tag: DW_TAG_typedef, name: "__time_t", file: !45, line: 160, baseType: !233)
!233 = !DIBasicType(name: "long", size: 64, encoding: DW_ATE_signed)
!234 = !DIDerivedType(tag: DW_TAG_member, name: "tv_usec", scope: !228, file: !229, line: 15, baseType: !235, size: 64, offset: 64)
!235 = !DIDerivedType(tag: DW_TAG_typedef, name: "__suseconds_t", file: !45, line: 162, baseType: !233)
!236 = !DILocation(line: 126, column: 17, scope: !224)
!237 = !DILocation(line: 127, column: 2, scope: !224)
!238 = !DILocation(line: 128, column: 28, scope: !224)
!239 = !DILocation(line: 128, column: 18, scope: !224)
!240 = !DILocation(line: 128, column: 41, scope: !224)
!241 = !DILocation(line: 128, column: 36, scope: !224)
!242 = !DILocation(line: 128, column: 2, scope: !224)
!243 = distinct !DISubprogram(name: "timer_ticks_to_ms", scope: !2, file: !2, line: 152, type: !244, scopeLine: 153, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !36, retainedNodes: !128)
!244 = !DISubroutineType(types: !245)
!245 = !{!40, !40}
!246 = !DILocalVariable(name: "ticks", arg: 1, scope: !243, file: !2, line: 152, type: !40)
!247 = !DILocation(line: 152, column: 27, scope: !243)
!248 = !DILocation(line: 154, column: 9, scope: !243)
!249 = !DILocation(line: 154, column: 15, scope: !243)
!250 = !DILocation(line: 154, column: 24, scope: !243)
!251 = !DILocation(line: 154, column: 22, scope: !243)
!252 = !DILocation(line: 154, column: 2, scope: !243)
!253 = distinct !DISubprogram(name: "timer_frequency", scope: !2, file: !2, line: 136, type: !225, scopeLine: 137, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !36)
!254 = !DILocation(line: 145, column: 2, scope: !253)
!255 = distinct !DISubprogram(name: "timer_MB_per_s", scope: !2, file: !2, line: 160, type: !256, scopeLine: 161, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !36, retainedNodes: !128)
!256 = !DISubroutineType(types: !257)
!257 = !{!40, !40, !40}
!258 = !DILocalVariable(name: "bytes", arg: 1, scope: !255, file: !2, line: 160, type: !40)
!259 = !DILocation(line: 160, column: 24, scope: !255)
!260 = !DILocalVariable(name: "ticks", arg: 2, scope: !255, file: !2, line: 160, type: !40)
!261 = !DILocation(line: 160, column: 35, scope: !255)
!262 = !DILocation(line: 162, column: 9, scope: !255)
!263 = !DILocation(line: 162, column: 17, scope: !255)
!264 = !DILocation(line: 162, column: 15, scope: !255)
!265 = !DILocation(line: 162, column: 37, scope: !255)
!266 = !DILocation(line: 162, column: 35, scope: !255)
!267 = !DILocation(line: 162, column: 43, scope: !255)
!268 = !DILocation(line: 162, column: 2, scope: !255)
!269 = distinct !DISubprogram(name: "get_filename", scope: !2, file: !2, line: 173, type: !270, scopeLine: 174, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !36, retainedNodes: !128)
!270 = !DISubroutineType(types: !271)
!271 = !{!117, !117}
!272 = !DILocalVariable(name: "path", arg: 1, scope: !269, file: !2, line: 173, type: !117)
!273 = !DILocation(line: 173, column: 27, scope: !269)
!274 = !DILocalVariable(name: "slash", scope: !269, file: !2, line: 175, type: !117)
!275 = !DILocation(line: 175, column: 15, scope: !269)
!276 = !DILocation(line: 175, column: 32, scope: !269)
!277 = !DILocation(line: 175, column: 23, scope: !269)
!278 = !DILocation(line: 181, column: 6, scope: !279)
!279 = distinct !DILexicalBlock(scope: !269, file: !2, line: 181, column: 6)
!280 = !DILocation(line: 181, column: 12, scope: !279)
!281 = !DILocation(line: 181, column: 6, scope: !269)
!282 = !DILocation(line: 182, column: 10, scope: !279)
!283 = !DILocation(line: 182, column: 16, scope: !279)
!284 = !DILocation(line: 182, column: 3, scope: !279)
!285 = !DILocation(line: 183, column: 9, scope: !269)
!286 = !DILocation(line: 183, column: 2, scope: !269)
!287 = !DILocation(line: 184, column: 1, scope: !269)
!288 = distinct !DISubprogram(name: "xopen_for_read", scope: !2, file: !2, line: 205, type: !289, scopeLine: 206, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !36, retainedNodes: !128)
!289 = !DISubroutineType(types: !290)
!290 = !{!162, !117, !153, !291}
!291 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !292, size: 64)
!292 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "file_stream", file: !293, line: 130, size: 384, elements: !294)
!293 = !DIFile(filename: "programs/prog_util.h", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-6179wmjn/src", checksumkind: CSK_MD5, checksum: "6cf6e164bb979d17a4e9e050067e3467")
!294 = !{!295, !296, !298, !299, !300, !301}
!295 = !DIDerivedType(tag: DW_TAG_member, name: "fd", scope: !292, file: !293, line: 131, baseType: !162, size: 32)
!296 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !292, file: !293, line: 132, baseType: !297, size: 64, offset: 64)
!297 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!298 = !DIDerivedType(tag: DW_TAG_member, name: "is_standard_stream", scope: !292, file: !293, line: 133, baseType: !153, size: 8, offset: 128)
!299 = !DIDerivedType(tag: DW_TAG_member, name: "mmap_token", scope: !292, file: !293, line: 134, baseType: !39, size: 64, offset: 192)
!300 = !DIDerivedType(tag: DW_TAG_member, name: "mmap_mem", scope: !292, file: !293, line: 135, baseType: !39, size: 64, offset: 256)
!301 = !DIDerivedType(tag: DW_TAG_member, name: "mmap_size", scope: !292, file: !293, line: 136, baseType: !199, size: 64, offset: 320)
!302 = !DILocalVariable(name: "path", arg: 1, scope: !288, file: !2, line: 205, type: !117)
!303 = !DILocation(line: 205, column: 29, scope: !288)
!304 = !DILocalVariable(name: "symlink_ok", arg: 2, scope: !288, file: !2, line: 205, type: !153)
!305 = !DILocation(line: 205, column: 40, scope: !288)
!306 = !DILocalVariable(name: "strm", arg: 3, scope: !288, file: !2, line: 205, type: !291)
!307 = !DILocation(line: 205, column: 72, scope: !288)
!308 = !DILocation(line: 207, column: 2, scope: !288)
!309 = !DILocation(line: 207, column: 8, scope: !288)
!310 = !DILocation(line: 207, column: 19, scope: !288)
!311 = !DILocation(line: 208, column: 2, scope: !288)
!312 = !DILocation(line: 208, column: 8, scope: !288)
!313 = !DILocation(line: 208, column: 17, scope: !288)
!314 = !DILocation(line: 210, column: 6, scope: !315)
!315 = distinct !DILexicalBlock(scope: !288, file: !2, line: 210, column: 6)
!316 = !DILocation(line: 210, column: 11, scope: !315)
!317 = !DILocation(line: 210, column: 6, scope: !288)
!318 = !DILocation(line: 211, column: 3, scope: !319)
!319 = distinct !DILexicalBlock(scope: !315, file: !2, line: 210, column: 20)
!320 = !DILocation(line: 211, column: 9, scope: !319)
!321 = !DILocation(line: 211, column: 28, scope: !319)
!322 = !DILocation(line: 212, column: 3, scope: !319)
!323 = !DILocation(line: 212, column: 9, scope: !319)
!324 = !DILocation(line: 212, column: 14, scope: !319)
!325 = !DILocation(line: 213, column: 3, scope: !319)
!326 = !DILocation(line: 213, column: 9, scope: !319)
!327 = !DILocation(line: 213, column: 12, scope: !319)
!328 = !DILocation(line: 217, column: 3, scope: !319)
!329 = !DILocation(line: 220, column: 2, scope: !288)
!330 = !DILocation(line: 220, column: 8, scope: !288)
!331 = !DILocation(line: 220, column: 27, scope: !288)
!332 = !DILocation(line: 222, column: 26, scope: !288)
!333 = !DILocation(line: 222, column: 15, scope: !288)
!334 = !DILocation(line: 222, column: 2, scope: !288)
!335 = !DILocation(line: 222, column: 8, scope: !288)
!336 = !DILocation(line: 222, column: 13, scope: !288)
!337 = !DILocation(line: 223, column: 6, scope: !338)
!338 = distinct !DILexicalBlock(scope: !288, file: !2, line: 223, column: 6)
!339 = !DILocation(line: 223, column: 12, scope: !338)
!340 = !DILocation(line: 223, column: 17, scope: !338)
!341 = !DILocation(line: 223, column: 6, scope: !288)
!342 = !DILocation(line: 224, column: 3, scope: !338)
!343 = !DILocation(line: 226, column: 19, scope: !288)
!344 = !DILocation(line: 227, column: 6, scope: !288)
!345 = !DILocation(line: 226, column: 69, scope: !288)
!346 = !DILocation(line: 227, column: 35, scope: !288)
!347 = !DILocation(line: 226, column: 13, scope: !288)
!348 = !DILocation(line: 226, column: 2, scope: !288)
!349 = !DILocation(line: 226, column: 8, scope: !288)
!350 = !DILocation(line: 226, column: 11, scope: !288)
!351 = !DILocation(line: 228, column: 6, scope: !352)
!352 = distinct !DILexicalBlock(scope: !288, file: !2, line: 228, column: 6)
!353 = !DILocation(line: 228, column: 12, scope: !352)
!354 = !DILocation(line: 228, column: 15, scope: !352)
!355 = !DILocation(line: 228, column: 6, scope: !288)
!356 = !DILocation(line: 229, column: 45, scope: !357)
!357 = distinct !DILexicalBlock(scope: !352, file: !2, line: 228, column: 20)
!358 = !DILocation(line: 229, column: 51, scope: !357)
!359 = !DILocation(line: 229, column: 3, scope: !357)
!360 = !DILocation(line: 230, column: 8, scope: !357)
!361 = !DILocation(line: 230, column: 14, scope: !357)
!362 = !DILocation(line: 230, column: 3, scope: !357)
!363 = !DILocation(line: 231, column: 3, scope: !357)
!364 = !DILocation(line: 238, column: 2, scope: !288)
!365 = !DILocation(line: 239, column: 1, scope: !288)
!366 = distinct !DISubprogram(name: "quote_path", scope: !2, file: !2, line: 188, type: !367, scopeLine: 189, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !36, retainedNodes: !128)
!367 = !DISubroutineType(types: !368)
!368 = !{!297, !117}
!369 = !DILocalVariable(name: "path", arg: 1, scope: !366, file: !2, line: 188, type: !117)
!370 = !DILocation(line: 188, column: 25, scope: !366)
!371 = !DILocalVariable(name: "len", scope: !366, file: !2, line: 190, type: !199)
!372 = !DILocation(line: 190, column: 9, scope: !366)
!373 = !DILocation(line: 190, column: 23, scope: !366)
!374 = !DILocation(line: 190, column: 15, scope: !366)
!375 = !DILocalVariable(name: "result", scope: !366, file: !2, line: 191, type: !297)
!376 = !DILocation(line: 191, column: 9, scope: !366)
!377 = !DILocation(line: 193, column: 24, scope: !366)
!378 = !DILocation(line: 193, column: 22, scope: !366)
!379 = !DILocation(line: 193, column: 28, scope: !366)
!380 = !DILocation(line: 193, column: 32, scope: !366)
!381 = !DILocation(line: 193, column: 37, scope: !366)
!382 = !DILocation(line: 193, column: 11, scope: !366)
!383 = !DILocation(line: 193, column: 9, scope: !366)
!384 = !DILocation(line: 194, column: 6, scope: !385)
!385 = distinct !DILexicalBlock(scope: !366, file: !2, line: 194, column: 6)
!386 = !DILocation(line: 194, column: 13, scope: !385)
!387 = !DILocation(line: 194, column: 6, scope: !366)
!388 = !DILocation(line: 195, column: 3, scope: !385)
!389 = !DILocation(line: 196, column: 2, scope: !366)
!390 = !DILocation(line: 196, column: 12, scope: !366)
!391 = !DILocation(line: 197, column: 11, scope: !366)
!392 = !DILocation(line: 197, column: 22, scope: !366)
!393 = !DILocation(line: 197, column: 28, scope: !366)
!394 = !DILocation(line: 197, column: 2, scope: !366)
!395 = !DILocation(line: 198, column: 2, scope: !366)
!396 = !DILocation(line: 198, column: 13, scope: !366)
!397 = !DILocation(line: 198, column: 11, scope: !366)
!398 = !DILocation(line: 198, column: 18, scope: !366)
!399 = !DILocation(line: 199, column: 2, scope: !366)
!400 = !DILocation(line: 199, column: 13, scope: !366)
!401 = !DILocation(line: 199, column: 11, scope: !366)
!402 = !DILocation(line: 199, column: 17, scope: !366)
!403 = !DILocation(line: 199, column: 22, scope: !366)
!404 = !DILocation(line: 200, column: 9, scope: !366)
!405 = !DILocation(line: 200, column: 2, scope: !366)
!406 = !DILocation(line: 201, column: 1, scope: !366)
!407 = distinct !DISubprogram(name: "xopen_for_write", scope: !2, file: !2, line: 243, type: !289, scopeLine: 244, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !36, retainedNodes: !128)
!408 = !DILocalVariable(name: "path", arg: 1, scope: !407, file: !2, line: 243, type: !117)
!409 = !DILocation(line: 243, column: 30, scope: !407)
!410 = !DILocalVariable(name: "overwrite", arg: 2, scope: !407, file: !2, line: 243, type: !153)
!411 = !DILocation(line: 243, column: 41, scope: !407)
!412 = !DILocalVariable(name: "strm", arg: 3, scope: !407, file: !2, line: 243, type: !291)
!413 = !DILocation(line: 243, column: 72, scope: !407)
!414 = !DILocalVariable(name: "ret", scope: !407, file: !2, line: 245, type: !162)
!415 = !DILocation(line: 245, column: 6, scope: !407)
!416 = !DILocation(line: 247, column: 2, scope: !407)
!417 = !DILocation(line: 247, column: 8, scope: !407)
!418 = !DILocation(line: 247, column: 19, scope: !407)
!419 = !DILocation(line: 248, column: 2, scope: !407)
!420 = !DILocation(line: 248, column: 8, scope: !407)
!421 = !DILocation(line: 248, column: 17, scope: !407)
!422 = !DILocation(line: 250, column: 6, scope: !423)
!423 = distinct !DILexicalBlock(scope: !407, file: !2, line: 250, column: 6)
!424 = !DILocation(line: 250, column: 11, scope: !423)
!425 = !DILocation(line: 250, column: 6, scope: !407)
!426 = !DILocation(line: 251, column: 3, scope: !427)
!427 = distinct !DILexicalBlock(scope: !423, file: !2, line: 250, column: 20)
!428 = !DILocation(line: 251, column: 9, scope: !427)
!429 = !DILocation(line: 251, column: 28, scope: !427)
!430 = !DILocation(line: 252, column: 3, scope: !427)
!431 = !DILocation(line: 252, column: 9, scope: !427)
!432 = !DILocation(line: 252, column: 14, scope: !427)
!433 = !DILocation(line: 253, column: 3, scope: !427)
!434 = !DILocation(line: 253, column: 9, scope: !427)
!435 = !DILocation(line: 253, column: 12, scope: !427)
!436 = !DILocation(line: 257, column: 3, scope: !427)
!437 = !DILocation(line: 260, column: 2, scope: !407)
!438 = !DILocation(line: 260, column: 8, scope: !407)
!439 = !DILocation(line: 260, column: 27, scope: !407)
!440 = !DILocation(line: 262, column: 26, scope: !407)
!441 = !DILocation(line: 262, column: 15, scope: !407)
!442 = !DILocation(line: 262, column: 2, scope: !407)
!443 = !DILocation(line: 262, column: 8, scope: !407)
!444 = !DILocation(line: 262, column: 13, scope: !407)
!445 = !DILocation(line: 263, column: 6, scope: !446)
!446 = distinct !DILexicalBlock(scope: !407, file: !2, line: 263, column: 6)
!447 = !DILocation(line: 263, column: 12, scope: !446)
!448 = !DILocation(line: 263, column: 17, scope: !446)
!449 = !DILocation(line: 263, column: 6, scope: !407)
!450 = !DILocation(line: 264, column: 3, scope: !446)
!451 = !DILocation(line: 263, column: 20, scope: !446)
!452 = !DILabel(scope: !407, name: "retry", file: !2, line: 265)
!453 = !DILocation(line: 265, column: 1, scope: !407)
!454 = !DILocation(line: 266, column: 19, scope: !407)
!455 = !DILocation(line: 266, column: 13, scope: !407)
!456 = !DILocation(line: 266, column: 2, scope: !407)
!457 = !DILocation(line: 266, column: 8, scope: !407)
!458 = !DILocation(line: 266, column: 11, scope: !407)
!459 = !DILocation(line: 268, column: 6, scope: !460)
!460 = distinct !DILexicalBlock(scope: !407, file: !2, line: 268, column: 6)
!461 = !DILocation(line: 268, column: 12, scope: !460)
!462 = !DILocation(line: 268, column: 15, scope: !460)
!463 = !DILocation(line: 268, column: 6, scope: !407)
!464 = !DILocation(line: 269, column: 7, scope: !465)
!465 = distinct !DILexicalBlock(scope: !466, file: !2, line: 269, column: 7)
!466 = distinct !DILexicalBlock(scope: !460, file: !2, line: 268, column: 20)
!467 = !DILocation(line: 269, column: 13, scope: !465)
!468 = !DILocation(line: 269, column: 7, scope: !466)
!469 = !DILocation(line: 270, column: 46, scope: !470)
!470 = distinct !DILexicalBlock(scope: !465, file: !2, line: 269, column: 24)
!471 = !DILocation(line: 270, column: 52, scope: !470)
!472 = !DILocation(line: 270, column: 4, scope: !470)
!473 = !DILocation(line: 271, column: 4, scope: !470)
!474 = !DILocation(line: 273, column: 8, scope: !475)
!475 = distinct !DILexicalBlock(scope: !466, file: !2, line: 273, column: 7)
!476 = !DILocation(line: 273, column: 7, scope: !466)
!477 = !DILocation(line: 274, column: 9, scope: !478)
!478 = distinct !DILexicalBlock(scope: !479, file: !2, line: 274, column: 8)
!479 = distinct !DILexicalBlock(scope: !475, file: !2, line: 273, column: 19)
!480 = !DILocation(line: 274, column: 31, scope: !478)
!481 = !DILocation(line: 274, column: 35, scope: !478)
!482 = !DILocation(line: 274, column: 8, scope: !479)
!483 = !DILocation(line: 276, column: 9, scope: !484)
!484 = distinct !DILexicalBlock(scope: !478, file: !2, line: 274, column: 57)
!485 = !DILocation(line: 276, column: 15, scope: !484)
!486 = !DILocation(line: 275, column: 5, scope: !484)
!487 = !DILocation(line: 277, column: 9, scope: !484)
!488 = !DILocation(line: 278, column: 5, scope: !484)
!489 = !DILocation(line: 280, column: 12, scope: !479)
!490 = !DILocation(line: 282, column: 5, scope: !479)
!491 = !DILocation(line: 282, column: 30, scope: !479)
!492 = !DILocation(line: 282, column: 36, scope: !479)
!493 = !DILocation(line: 280, column: 4, scope: !479)
!494 = !DILocation(line: 283, column: 8, scope: !495)
!495 = distinct !DILexicalBlock(scope: !479, file: !2, line: 283, column: 8)
!496 = !DILocation(line: 283, column: 18, scope: !495)
!497 = !DILocation(line: 283, column: 8, scope: !479)
!498 = !DILocation(line: 284, column: 5, scope: !499)
!499 = distinct !DILexicalBlock(scope: !495, file: !2, line: 283, column: 26)
!500 = !DILocation(line: 285, column: 5, scope: !499)
!501 = !DILocation(line: 287, column: 3, scope: !479)
!502 = !DILocation(line: 288, column: 15, scope: !503)
!503 = distinct !DILexicalBlock(scope: !466, file: !2, line: 288, column: 7)
!504 = !DILocation(line: 288, column: 7, scope: !503)
!505 = !DILocation(line: 288, column: 21, scope: !503)
!506 = !DILocation(line: 288, column: 7, scope: !466)
!507 = !DILocation(line: 289, column: 38, scope: !508)
!508 = distinct !DILexicalBlock(scope: !503, file: !2, line: 288, column: 27)
!509 = !DILocation(line: 289, column: 44, scope: !508)
!510 = !DILocation(line: 289, column: 4, scope: !508)
!511 = !DILocation(line: 290, column: 4, scope: !508)
!512 = !DILocation(line: 292, column: 3, scope: !466)
!513 = !DILocation(line: 295, column: 2, scope: !407)
!514 = !DILabel(scope: !407, name: "err", file: !2, line: 297)
!515 = !DILocation(line: 297, column: 1, scope: !407)
!516 = !DILocation(line: 298, column: 7, scope: !407)
!517 = !DILocation(line: 298, column: 13, scope: !407)
!518 = !DILocation(line: 298, column: 2, scope: !407)
!519 = !DILocation(line: 299, column: 9, scope: !407)
!520 = !DILocation(line: 299, column: 2, scope: !407)
!521 = !DILocation(line: 300, column: 1, scope: !407)
!522 = distinct !DISubprogram(name: "map_file_contents", scope: !2, file: !2, line: 348, type: !523, scopeLine: 349, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !36, retainedNodes: !128)
!523 = !DISubroutineType(types: !524)
!524 = !{!162, !291, !40}
!525 = !DILocalVariable(name: "strm", arg: 1, scope: !522, file: !2, line: 348, type: !291)
!526 = !DILocation(line: 348, column: 39, scope: !522)
!527 = !DILocalVariable(name: "size", arg: 2, scope: !522, file: !2, line: 348, type: !40)
!528 = !DILocation(line: 348, column: 49, scope: !522)
!529 = !DILocation(line: 350, column: 6, scope: !530)
!530 = distinct !DILexicalBlock(scope: !522, file: !2, line: 350, column: 6)
!531 = !DILocation(line: 350, column: 11, scope: !530)
!532 = !DILocation(line: 350, column: 6, scope: !522)
!533 = !DILocation(line: 351, column: 29, scope: !530)
!534 = !DILocation(line: 351, column: 10, scope: !530)
!535 = !DILocation(line: 351, column: 3, scope: !530)
!536 = !DILocation(line: 353, column: 6, scope: !537)
!537 = distinct !DILexicalBlock(scope: !522, file: !2, line: 353, column: 6)
!538 = !DILocation(line: 353, column: 11, scope: !537)
!539 = !DILocation(line: 353, column: 6, scope: !522)
!540 = !DILocation(line: 355, column: 7, scope: !541)
!541 = distinct !DILexicalBlock(scope: !537, file: !2, line: 353, column: 23)
!542 = !DILocation(line: 355, column: 13, scope: !541)
!543 = !DILocation(line: 354, column: 3, scope: !541)
!544 = !DILocation(line: 356, column: 3, scope: !541)
!545 = !DILocation(line: 380, column: 30, scope: !522)
!546 = !DILocation(line: 380, column: 59, scope: !522)
!547 = !DILocation(line: 380, column: 65, scope: !522)
!548 = !DILocation(line: 380, column: 19, scope: !522)
!549 = !DILocation(line: 380, column: 2, scope: !522)
!550 = !DILocation(line: 380, column: 8, scope: !522)
!551 = !DILocation(line: 380, column: 17, scope: !522)
!552 = !DILocation(line: 381, column: 6, scope: !553)
!553 = distinct !DILexicalBlock(scope: !522, file: !2, line: 381, column: 6)
!554 = !DILocation(line: 381, column: 12, scope: !553)
!555 = !DILocation(line: 381, column: 21, scope: !553)
!556 = !DILocation(line: 381, column: 6, scope: !522)
!557 = !DILocation(line: 382, column: 3, scope: !558)
!558 = distinct !DILexicalBlock(scope: !553, file: !2, line: 381, column: 36)
!559 = !DILocation(line: 382, column: 9, scope: !558)
!560 = !DILocation(line: 382, column: 18, scope: !558)
!561 = !DILocation(line: 383, column: 7, scope: !562)
!562 = distinct !DILexicalBlock(scope: !558, file: !2, line: 383, column: 7)
!563 = !DILocation(line: 383, column: 13, scope: !562)
!564 = !DILocation(line: 383, column: 7, scope: !558)
!565 = !DILocation(line: 384, column: 30, scope: !562)
!566 = !DILocation(line: 384, column: 11, scope: !562)
!567 = !DILocation(line: 384, column: 4, scope: !562)
!568 = !DILocation(line: 385, column: 7, scope: !569)
!569 = distinct !DILexicalBlock(scope: !558, file: !2, line: 385, column: 7)
!570 = !DILocation(line: 385, column: 13, scope: !569)
!571 = !DILocation(line: 385, column: 7, scope: !558)
!572 = !DILocation(line: 387, column: 19, scope: !573)
!573 = distinct !DILexicalBlock(scope: !569, file: !2, line: 385, column: 24)
!574 = !DILocation(line: 387, column: 25, scope: !573)
!575 = !DILocation(line: 386, column: 4, scope: !573)
!576 = !DILocation(line: 388, column: 3, scope: !573)
!577 = !DILocation(line: 390, column: 7, scope: !578)
!578 = distinct !DILexicalBlock(scope: !569, file: !2, line: 388, column: 10)
!579 = !DILocation(line: 390, column: 13, scope: !578)
!580 = !DILocation(line: 389, column: 4, scope: !578)
!581 = !DILocation(line: 392, column: 3, scope: !558)
!582 = !DILocation(line: 398, column: 21, scope: !522)
!583 = !DILocation(line: 398, column: 2, scope: !522)
!584 = !DILocation(line: 398, column: 8, scope: !522)
!585 = !DILocation(line: 398, column: 19, scope: !522)
!586 = !DILocation(line: 401, column: 20, scope: !522)
!587 = !DILocation(line: 401, column: 2, scope: !522)
!588 = !DILocation(line: 401, column: 8, scope: !522)
!589 = !DILocation(line: 401, column: 18, scope: !522)
!590 = !DILocation(line: 402, column: 2, scope: !522)
!591 = !DILocation(line: 403, column: 1, scope: !522)
!592 = distinct !DISubprogram(name: "read_full_contents", scope: !2, file: !2, line: 304, type: !593, scopeLine: 305, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !36, retainedNodes: !128)
!593 = !DISubroutineType(types: !594)
!594 = !{!162, !291}
!595 = !DILocalVariable(name: "strm", arg: 1, scope: !592, file: !2, line: 304, type: !291)
!596 = !DILocation(line: 304, column: 40, scope: !592)
!597 = !DILocalVariable(name: "filled", scope: !592, file: !2, line: 306, type: !199)
!598 = !DILocation(line: 306, column: 9, scope: !592)
!599 = !DILocalVariable(name: "capacity", scope: !592, file: !2, line: 307, type: !199)
!600 = !DILocation(line: 307, column: 9, scope: !592)
!601 = !DILocalVariable(name: "buf", scope: !592, file: !2, line: 308, type: !297)
!602 = !DILocation(line: 308, column: 8, scope: !592)
!603 = !DILocalVariable(name: "ret", scope: !592, file: !2, line: 309, type: !162)
!604 = !DILocation(line: 309, column: 6, scope: !592)
!605 = !DILocation(line: 311, column: 16, scope: !592)
!606 = !DILocation(line: 311, column: 8, scope: !592)
!607 = !DILocation(line: 311, column: 6, scope: !592)
!608 = !DILocation(line: 312, column: 6, scope: !609)
!609 = distinct !DILexicalBlock(scope: !592, file: !2, line: 312, column: 6)
!610 = !DILocation(line: 312, column: 10, scope: !609)
!611 = !DILocation(line: 312, column: 6, scope: !592)
!612 = !DILocation(line: 313, column: 3, scope: !609)
!613 = !DILocation(line: 314, column: 2, scope: !592)
!614 = !DILocation(line: 315, column: 7, scope: !615)
!615 = distinct !DILexicalBlock(scope: !616, file: !2, line: 315, column: 7)
!616 = distinct !DILexicalBlock(scope: !592, file: !2, line: 314, column: 5)
!617 = !DILocation(line: 315, column: 17, scope: !615)
!618 = !DILocation(line: 315, column: 14, scope: !615)
!619 = !DILocation(line: 315, column: 7, scope: !616)
!620 = !DILocalVariable(name: "newbuf", scope: !621, file: !2, line: 316, type: !297)
!621 = distinct !DILexicalBlock(scope: !615, file: !2, line: 315, column: 27)
!622 = !DILocation(line: 316, column: 10, scope: !621)
!623 = !DILocation(line: 318, column: 8, scope: !624)
!624 = distinct !DILexicalBlock(scope: !621, file: !2, line: 318, column: 8)
!625 = !DILocation(line: 318, column: 17, scope: !624)
!626 = !DILocation(line: 318, column: 8, scope: !621)
!627 = !DILocation(line: 319, column: 5, scope: !624)
!628 = !DILocation(line: 320, column: 16, scope: !621)
!629 = !DILocation(line: 320, column: 13, scope: !621)
!630 = !DILocation(line: 321, column: 21, scope: !621)
!631 = !DILocation(line: 321, column: 26, scope: !621)
!632 = !DILocation(line: 321, column: 13, scope: !621)
!633 = !DILocation(line: 321, column: 11, scope: !621)
!634 = !DILocation(line: 322, column: 8, scope: !635)
!635 = distinct !DILexicalBlock(scope: !621, file: !2, line: 322, column: 8)
!636 = !DILocation(line: 322, column: 15, scope: !635)
!637 = !DILocation(line: 322, column: 8, scope: !621)
!638 = !DILocation(line: 323, column: 5, scope: !635)
!639 = !DILocation(line: 324, column: 10, scope: !621)
!640 = !DILocation(line: 324, column: 8, scope: !621)
!641 = !DILocation(line: 325, column: 3, scope: !621)
!642 = !DILocation(line: 326, column: 15, scope: !616)
!643 = !DILocation(line: 326, column: 22, scope: !616)
!644 = !DILocation(line: 326, column: 26, scope: !616)
!645 = !DILocation(line: 326, column: 35, scope: !616)
!646 = !DILocation(line: 326, column: 46, scope: !616)
!647 = !DILocation(line: 326, column: 44, scope: !616)
!648 = !DILocation(line: 326, column: 9, scope: !616)
!649 = !DILocation(line: 326, column: 7, scope: !616)
!650 = !DILocation(line: 327, column: 7, scope: !651)
!651 = distinct !DILexicalBlock(scope: !616, file: !2, line: 327, column: 7)
!652 = !DILocation(line: 327, column: 11, scope: !651)
!653 = !DILocation(line: 327, column: 7, scope: !616)
!654 = !DILocation(line: 328, column: 4, scope: !651)
!655 = !DILocation(line: 329, column: 13, scope: !616)
!656 = !DILocation(line: 329, column: 10, scope: !616)
!657 = !DILocation(line: 330, column: 2, scope: !616)
!658 = !DILocation(line: 330, column: 11, scope: !592)
!659 = !DILocation(line: 330, column: 15, scope: !592)
!660 = distinct !{!660, !613, !661}
!661 = !DILocation(line: 330, column: 19, scope: !592)
!662 = !DILocation(line: 332, column: 19, scope: !592)
!663 = !DILocation(line: 332, column: 2, scope: !592)
!664 = !DILocation(line: 332, column: 8, scope: !592)
!665 = !DILocation(line: 332, column: 17, scope: !592)
!666 = !DILocation(line: 333, column: 20, scope: !592)
!667 = !DILocation(line: 333, column: 2, scope: !592)
!668 = !DILocation(line: 333, column: 8, scope: !592)
!669 = !DILocation(line: 333, column: 18, scope: !592)
!670 = !DILocation(line: 334, column: 2, scope: !592)
!671 = !DILabel(scope: !592, name: "err", file: !2, line: 336)
!672 = !DILocation(line: 336, column: 1, scope: !592)
!673 = !DILocation(line: 337, column: 7, scope: !592)
!674 = !DILocation(line: 337, column: 2, scope: !592)
!675 = !DILocation(line: 338, column: 9, scope: !592)
!676 = !DILocation(line: 338, column: 2, scope: !592)
!677 = !DILabel(scope: !592, name: "oom", file: !2, line: 339)
!678 = !DILocation(line: 339, column: 1, scope: !592)
!679 = !DILocation(line: 341, column: 48, scope: !592)
!680 = !DILocation(line: 341, column: 54, scope: !592)
!681 = !DILocation(line: 340, column: 2, scope: !592)
!682 = !DILocation(line: 342, column: 6, scope: !592)
!683 = !DILocation(line: 343, column: 2, scope: !592)
!684 = !DILocation(line: 344, column: 1, scope: !592)
!685 = distinct !DISubprogram(name: "xread", scope: !2, file: !2, line: 410, type: !686, scopeLine: 411, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !36, retainedNodes: !128)
!686 = !DISubroutineType(types: !687)
!687 = !{!688, !291, !39, !199}
!688 = !DIDerivedType(tag: DW_TAG_typedef, name: "ssize_t", file: !689, line: 78, baseType: !690)
!689 = !DIFile(filename: "/usr/include/stdio.h", directory: "", checksumkind: CSK_MD5, checksum: "1e435c46987a169d9f9186f63a512303")
!690 = !DIDerivedType(tag: DW_TAG_typedef, name: "__ssize_t", file: !45, line: 194, baseType: !233)
!691 = !DILocalVariable(name: "strm", arg: 1, scope: !685, file: !2, line: 410, type: !291)
!692 = !DILocation(line: 410, column: 27, scope: !685)
!693 = !DILocalVariable(name: "buf", arg: 2, scope: !685, file: !2, line: 410, type: !39)
!694 = !DILocation(line: 410, column: 39, scope: !685)
!695 = !DILocalVariable(name: "count", arg: 3, scope: !685, file: !2, line: 410, type: !199)
!696 = !DILocation(line: 410, column: 51, scope: !685)
!697 = !DILocalVariable(name: "p", scope: !685, file: !2, line: 412, type: !297)
!698 = !DILocation(line: 412, column: 8, scope: !685)
!699 = !DILocation(line: 412, column: 12, scope: !685)
!700 = !DILocalVariable(name: "orig_count", scope: !685, file: !2, line: 413, type: !199)
!701 = !DILocation(line: 413, column: 9, scope: !685)
!702 = !DILocation(line: 413, column: 22, scope: !685)
!703 = !DILocation(line: 415, column: 2, scope: !685)
!704 = !DILocation(line: 415, column: 9, scope: !685)
!705 = !DILocation(line: 415, column: 15, scope: !685)
!706 = !DILocalVariable(name: "res", scope: !707, file: !2, line: 416, type: !688)
!707 = distinct !DILexicalBlock(scope: !685, file: !2, line: 415, column: 21)
!708 = !DILocation(line: 416, column: 11, scope: !707)
!709 = !DILocation(line: 416, column: 22, scope: !707)
!710 = !DILocation(line: 416, column: 28, scope: !707)
!711 = !DILocation(line: 416, column: 32, scope: !707)
!712 = !DILocation(line: 416, column: 35, scope: !707)
!713 = !DILocation(line: 416, column: 17, scope: !707)
!714 = !DILocation(line: 417, column: 7, scope: !715)
!715 = distinct !DILexicalBlock(scope: !707, file: !2, line: 417, column: 7)
!716 = !DILocation(line: 417, column: 11, scope: !715)
!717 = !DILocation(line: 417, column: 7, scope: !707)
!718 = !DILocation(line: 418, column: 4, scope: !715)
!719 = !DILocation(line: 419, column: 7, scope: !720)
!720 = distinct !DILexicalBlock(scope: !707, file: !2, line: 419, column: 7)
!721 = !DILocation(line: 419, column: 11, scope: !720)
!722 = !DILocation(line: 419, column: 7, scope: !707)
!723 = !DILocation(line: 420, column: 8, scope: !724)
!724 = distinct !DILexicalBlock(scope: !725, file: !2, line: 420, column: 8)
!725 = distinct !DILexicalBlock(scope: !720, file: !2, line: 419, column: 16)
!726 = !DILocation(line: 420, column: 14, scope: !724)
!727 = !DILocation(line: 420, column: 24, scope: !724)
!728 = !DILocation(line: 420, column: 27, scope: !724)
!729 = !DILocation(line: 420, column: 33, scope: !724)
!730 = !DILocation(line: 420, column: 8, scope: !725)
!731 = !DILocation(line: 421, column: 5, scope: !724)
!732 = distinct !{!732, !703, !733}
!733 = !DILocation(line: 427, column: 2, scope: !685)
!734 = !DILocation(line: 422, column: 40, scope: !725)
!735 = !DILocation(line: 422, column: 46, scope: !725)
!736 = !DILocation(line: 422, column: 4, scope: !725)
!737 = !DILocation(line: 423, column: 4, scope: !725)
!738 = !DILocation(line: 425, column: 8, scope: !707)
!739 = !DILocation(line: 425, column: 5, scope: !707)
!740 = !DILocation(line: 426, column: 12, scope: !707)
!741 = !DILocation(line: 426, column: 9, scope: !707)
!742 = !DILocation(line: 428, column: 9, scope: !685)
!743 = !DILocation(line: 428, column: 22, scope: !685)
!744 = !DILocation(line: 428, column: 20, scope: !685)
!745 = !DILocation(line: 428, column: 2, scope: !685)
!746 = !DILocation(line: 429, column: 1, scope: !685)
!747 = distinct !DISubprogram(name: "full_write", scope: !2, file: !2, line: 433, type: !748, scopeLine: 434, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !36, retainedNodes: !128)
!748 = !DISubroutineType(types: !749)
!749 = !{!162, !291, !750, !199}
!750 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !751, size: 64)
!751 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!752 = !DILocalVariable(name: "strm", arg: 1, scope: !747, file: !2, line: 433, type: !291)
!753 = !DILocation(line: 433, column: 32, scope: !747)
!754 = !DILocalVariable(name: "buf", arg: 2, scope: !747, file: !2, line: 433, type: !750)
!755 = !DILocation(line: 433, column: 50, scope: !747)
!756 = !DILocalVariable(name: "count", arg: 3, scope: !747, file: !2, line: 433, type: !199)
!757 = !DILocation(line: 433, column: 62, scope: !747)
!758 = !DILocalVariable(name: "p", scope: !747, file: !2, line: 435, type: !117)
!759 = !DILocation(line: 435, column: 14, scope: !747)
!760 = !DILocation(line: 435, column: 18, scope: !747)
!761 = !DILocation(line: 437, column: 2, scope: !747)
!762 = !DILocation(line: 437, column: 9, scope: !747)
!763 = !DILocation(line: 437, column: 15, scope: !747)
!764 = !DILocalVariable(name: "res", scope: !765, file: !2, line: 438, type: !688)
!765 = distinct !DILexicalBlock(scope: !747, file: !2, line: 437, column: 21)
!766 = !DILocation(line: 438, column: 11, scope: !765)
!767 = !DILocation(line: 438, column: 23, scope: !765)
!768 = !DILocation(line: 438, column: 29, scope: !765)
!769 = !DILocation(line: 438, column: 33, scope: !765)
!770 = !DILocation(line: 438, column: 36, scope: !765)
!771 = !DILocation(line: 438, column: 17, scope: !765)
!772 = !DILocation(line: 439, column: 7, scope: !773)
!773 = distinct !DILexicalBlock(scope: !765, file: !2, line: 439, column: 7)
!774 = !DILocation(line: 439, column: 11, scope: !773)
!775 = !DILocation(line: 439, column: 7, scope: !765)
!776 = !DILocation(line: 440, column: 38, scope: !777)
!777 = distinct !DILexicalBlock(scope: !773, file: !2, line: 439, column: 17)
!778 = !DILocation(line: 440, column: 44, scope: !777)
!779 = !DILocation(line: 440, column: 4, scope: !777)
!780 = !DILocation(line: 441, column: 4, scope: !777)
!781 = !DILocation(line: 443, column: 8, scope: !765)
!782 = !DILocation(line: 443, column: 5, scope: !765)
!783 = !DILocation(line: 444, column: 12, scope: !765)
!784 = !DILocation(line: 444, column: 9, scope: !765)
!785 = distinct !{!785, !761, !786}
!786 = !DILocation(line: 445, column: 2, scope: !747)
!787 = !DILocation(line: 446, column: 2, scope: !747)
!788 = !DILocation(line: 447, column: 1, scope: !747)
!789 = distinct !DISubprogram(name: "xclose", scope: !2, file: !2, line: 451, type: !593, scopeLine: 452, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !36, retainedNodes: !128)
!790 = !DILocalVariable(name: "strm", arg: 1, scope: !789, file: !2, line: 451, type: !291)
!791 = !DILocation(line: 451, column: 28, scope: !789)
!792 = !DILocalVariable(name: "ret", scope: !789, file: !2, line: 453, type: !162)
!793 = !DILocation(line: 453, column: 6, scope: !789)
!794 = !DILocation(line: 455, column: 7, scope: !795)
!795 = distinct !DILexicalBlock(scope: !789, file: !2, line: 455, column: 6)
!796 = !DILocation(line: 455, column: 13, scope: !795)
!797 = !DILocation(line: 455, column: 6, scope: !789)
!798 = !DILocation(line: 456, column: 13, scope: !799)
!799 = distinct !DILexicalBlock(scope: !800, file: !2, line: 456, column: 7)
!800 = distinct !DILexicalBlock(scope: !795, file: !2, line: 455, column: 33)
!801 = !DILocation(line: 456, column: 19, scope: !799)
!802 = !DILocation(line: 456, column: 7, scope: !799)
!803 = !DILocation(line: 456, column: 23, scope: !799)
!804 = !DILocation(line: 456, column: 7, scope: !800)
!805 = !DILocation(line: 457, column: 35, scope: !806)
!806 = distinct !DILexicalBlock(scope: !799, file: !2, line: 456, column: 29)
!807 = !DILocation(line: 457, column: 41, scope: !806)
!808 = !DILocation(line: 457, column: 4, scope: !806)
!809 = !DILocation(line: 458, column: 8, scope: !806)
!810 = !DILocation(line: 459, column: 3, scope: !806)
!811 = !DILocation(line: 460, column: 8, scope: !800)
!812 = !DILocation(line: 460, column: 14, scope: !800)
!813 = !DILocation(line: 460, column: 3, scope: !800)
!814 = !DILocation(line: 461, column: 2, scope: !800)
!815 = !DILocation(line: 463, column: 6, scope: !816)
!816 = distinct !DILexicalBlock(scope: !789, file: !2, line: 463, column: 6)
!817 = !DILocation(line: 463, column: 12, scope: !816)
!818 = !DILocation(line: 463, column: 23, scope: !816)
!819 = !DILocation(line: 463, column: 6, scope: !789)
!820 = !DILocation(line: 468, column: 10, scope: !821)
!821 = distinct !DILexicalBlock(scope: !816, file: !2, line: 463, column: 32)
!822 = !DILocation(line: 468, column: 16, scope: !821)
!823 = !DILocation(line: 468, column: 26, scope: !821)
!824 = !DILocation(line: 468, column: 32, scope: !821)
!825 = !DILocation(line: 468, column: 3, scope: !821)
!826 = !DILocation(line: 470, column: 3, scope: !821)
!827 = !DILocation(line: 470, column: 9, scope: !821)
!828 = !DILocation(line: 470, column: 20, scope: !821)
!829 = !DILocation(line: 471, column: 2, scope: !821)
!830 = !DILocation(line: 472, column: 8, scope: !831)
!831 = distinct !DILexicalBlock(scope: !816, file: !2, line: 471, column: 9)
!832 = !DILocation(line: 472, column: 14, scope: !831)
!833 = !DILocation(line: 472, column: 3, scope: !831)
!834 = !DILocation(line: 474, column: 2, scope: !789)
!835 = !DILocation(line: 474, column: 8, scope: !789)
!836 = !DILocation(line: 474, column: 17, scope: !789)
!837 = !DILocation(line: 475, column: 2, scope: !789)
!838 = !DILocation(line: 475, column: 8, scope: !789)
!839 = !DILocation(line: 475, column: 11, scope: !789)
!840 = !DILocation(line: 476, column: 2, scope: !789)
!841 = !DILocation(line: 476, column: 8, scope: !789)
!842 = !DILocation(line: 476, column: 13, scope: !789)
!843 = !DILocation(line: 477, column: 9, scope: !789)
!844 = !DILocation(line: 477, column: 2, scope: !789)
!845 = distinct !DISubprogram(name: "parse_compression_level", scope: !2, file: !2, line: 485, type: !846, scopeLine: 486, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !36, retainedNodes: !128)
!846 = !DISubroutineType(types: !847)
!847 = !{!162, !4, !117}
!848 = !DILocalVariable(name: "opt_char", arg: 1, scope: !845, file: !2, line: 485, type: !4)
!849 = !DILocation(line: 485, column: 31, scope: !845)
!850 = !DILocalVariable(name: "arg", arg: 2, scope: !845, file: !2, line: 485, type: !117)
!851 = !DILocation(line: 485, column: 54, scope: !845)
!852 = !DILocalVariable(name: "level", scope: !845, file: !2, line: 487, type: !46)
!853 = !DILocation(line: 487, column: 16, scope: !845)
!854 = !DILocation(line: 487, column: 24, scope: !845)
!855 = !DILocation(line: 487, column: 33, scope: !845)
!856 = !DILocalVariable(name: "p", scope: !845, file: !2, line: 488, type: !117)
!857 = !DILocation(line: 488, column: 15, scope: !845)
!858 = !DILocation(line: 490, column: 6, scope: !859)
!859 = distinct !DILexicalBlock(scope: !845, file: !2, line: 490, column: 6)
!860 = !DILocation(line: 490, column: 10, scope: !859)
!861 = !DILocation(line: 490, column: 6, scope: !845)
!862 = !DILocation(line: 491, column: 7, scope: !859)
!863 = !DILocation(line: 491, column: 3, scope: !859)
!864 = !DILocation(line: 493, column: 11, scope: !865)
!865 = distinct !DILexicalBlock(scope: !845, file: !2, line: 493, column: 2)
!866 = !DILocation(line: 493, column: 9, scope: !865)
!867 = !DILocation(line: 493, column: 7, scope: !865)
!868 = !DILocation(line: 493, column: 17, scope: !869)
!869 = distinct !DILexicalBlock(scope: !865, file: !2, line: 493, column: 2)
!870 = !DILocation(line: 493, column: 16, scope: !869)
!871 = !DILocation(line: 493, column: 19, scope: !869)
!872 = !DILocation(line: 493, column: 26, scope: !869)
!873 = !DILocation(line: 493, column: 30, scope: !869)
!874 = !DILocation(line: 493, column: 29, scope: !869)
!875 = !DILocation(line: 493, column: 32, scope: !869)
!876 = !DILocation(line: 0, scope: !869)
!877 = !DILocation(line: 493, column: 2, scope: !865)
!878 = !DILocation(line: 494, column: 12, scope: !869)
!879 = !DILocation(line: 494, column: 18, scope: !869)
!880 = !DILocation(line: 494, column: 28, scope: !869)
!881 = !DILocation(line: 494, column: 27, scope: !869)
!882 = !DILocation(line: 494, column: 30, scope: !869)
!883 = !DILocation(line: 494, column: 26, scope: !869)
!884 = !DILocation(line: 494, column: 24, scope: !869)
!885 = !DILocation(line: 494, column: 9, scope: !869)
!886 = !DILocation(line: 494, column: 3, scope: !869)
!887 = !DILocation(line: 493, column: 41, scope: !869)
!888 = !DILocation(line: 493, column: 2, scope: !869)
!889 = distinct !{!889, !877, !890}
!890 = !DILocation(line: 494, column: 35, scope: !865)
!891 = !DILocation(line: 496, column: 6, scope: !892)
!892 = distinct !DILexicalBlock(scope: !845, file: !2, line: 496, column: 6)
!893 = !DILocation(line: 496, column: 12, scope: !892)
!894 = !DILocation(line: 496, column: 16, scope: !892)
!895 = !DILocation(line: 496, column: 19, scope: !892)
!896 = !DILocation(line: 496, column: 25, scope: !892)
!897 = !DILocation(line: 496, column: 30, scope: !892)
!898 = !DILocation(line: 496, column: 34, scope: !892)
!899 = !DILocation(line: 496, column: 33, scope: !892)
!900 = !DILocation(line: 496, column: 36, scope: !892)
!901 = !DILocation(line: 496, column: 6, scope: !845)
!902 = !DILocation(line: 498, column: 51, scope: !903)
!903 = distinct !DILexicalBlock(scope: !892, file: !2, line: 496, column: 45)
!904 = !DILocation(line: 498, column: 61, scope: !903)
!905 = !DILocation(line: 497, column: 3, scope: !903)
!906 = !DILocation(line: 499, column: 3, scope: !903)
!907 = !DILocation(line: 502, column: 9, scope: !845)
!908 = !DILocation(line: 502, column: 2, scope: !845)
!909 = !DILocation(line: 503, column: 1, scope: !845)
!910 = distinct !DISubprogram(name: "alloc_compressor", scope: !2, file: !2, line: 507, type: !911, scopeLine: 508, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !36, retainedNodes: !128)
!911 = !DISubroutineType(types: !912)
!912 = !{!913, !162}
!913 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !914, size: 64)
!914 = !DICompositeType(tag: DW_TAG_structure_type, name: "libdeflate_compressor", file: !915, line: 38, flags: DIFlagFwdDecl)
!915 = !DIFile(filename: "./libdeflate.h", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-6179wmjn/src", checksumkind: CSK_MD5, checksum: "a38c1975a166b4592476e0a59888dd91")
!916 = !DILocalVariable(name: "level", arg: 1, scope: !910, file: !2, line: 507, type: !162)
!917 = !DILocation(line: 507, column: 22, scope: !910)
!918 = !DILocalVariable(name: "c", scope: !910, file: !2, line: 509, type: !913)
!919 = !DILocation(line: 509, column: 32, scope: !910)
!920 = !DILocation(line: 511, column: 34, scope: !910)
!921 = !DILocation(line: 511, column: 6, scope: !910)
!922 = !DILocation(line: 511, column: 4, scope: !910)
!923 = !DILocation(line: 512, column: 6, scope: !924)
!924 = distinct !DILexicalBlock(scope: !910, file: !2, line: 512, column: 6)
!925 = !DILocation(line: 512, column: 8, scope: !924)
!926 = !DILocation(line: 512, column: 6, scope: !910)
!927 = !DILocation(line: 514, column: 30, scope: !928)
!928 = distinct !DILexicalBlock(scope: !924, file: !2, line: 512, column: 17)
!929 = !DILocation(line: 513, column: 3, scope: !928)
!930 = !DILocation(line: 515, column: 2, scope: !928)
!931 = !DILocation(line: 516, column: 9, scope: !910)
!932 = !DILocation(line: 516, column: 2, scope: !910)
!933 = distinct !DISubprogram(name: "alloc_decompressor", scope: !2, file: !2, line: 521, type: !934, scopeLine: 522, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !36, retainedNodes: !128)
!934 = !DISubroutineType(types: !935)
!935 = !{!936}
!936 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !937, size: 64)
!937 = !DICompositeType(tag: DW_TAG_structure_type, name: "libdeflate_decompressor", file: !915, line: 146, flags: DIFlagFwdDecl)
!938 = !DILocalVariable(name: "d", scope: !933, file: !2, line: 523, type: !936)
!939 = !DILocation(line: 523, column: 34, scope: !933)
!940 = !DILocation(line: 525, column: 6, scope: !933)
!941 = !DILocation(line: 525, column: 4, scope: !933)
!942 = !DILocation(line: 526, column: 6, scope: !943)
!943 = distinct !DILexicalBlock(scope: !933, file: !2, line: 526, column: 6)
!944 = !DILocation(line: 526, column: 8, scope: !943)
!945 = !DILocation(line: 526, column: 6, scope: !933)
!946 = !DILocation(line: 527, column: 3, scope: !943)
!947 = !DILocation(line: 529, column: 9, scope: !933)
!948 = !DILocation(line: 529, column: 2, scope: !933)
