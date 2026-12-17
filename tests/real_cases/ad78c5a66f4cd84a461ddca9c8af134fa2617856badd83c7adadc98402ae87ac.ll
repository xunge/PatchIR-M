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

; Function Attrs: noinline nounwind optnone uwtable
define void @msg(ptr noundef %0, ...) #0 !dbg !120 {
  %2 = alloca ptr, align 8
  %3 = alloca [1 x %struct.__va_list_tag], align 16
  store ptr %0, ptr %2, align 8
  call void @llvm.dbg.declare(metadata ptr %2, metadata !124, metadata !DIExpression()), !dbg !125
  call void @llvm.dbg.declare(metadata ptr %3, metadata !126, metadata !DIExpression()), !dbg !138
  %4 = getelementptr inbounds [1 x %struct.__va_list_tag], ptr %3, i64 0, i64 0, !dbg !139
  call void @llvm.va_start(ptr %4), !dbg !139
  %5 = load ptr, ptr %2, align 8, !dbg !140
  %6 = getelementptr inbounds [1 x %struct.__va_list_tag], ptr %3, i64 0, i64 0, !dbg !141
  call void @do_msg(ptr noundef %5, i1 noundef zeroext false, ptr noundef %6), !dbg !142
  %7 = getelementptr inbounds [1 x %struct.__va_list_tag], ptr %3, i64 0, i64 0, !dbg !143
  call void @llvm.va_end(ptr %7), !dbg !143
  ret void, !dbg !144
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start(ptr) #2

; Function Attrs: noinline nounwind optnone uwtable
define internal void @do_msg(ptr noundef %0, i1 noundef zeroext %1, ptr noundef %2) #0 !dbg !145 {
  %4 = alloca ptr, align 8
  %5 = alloca i8, align 1
  %6 = alloca ptr, align 8
  %7 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  call void @llvm.dbg.declare(metadata ptr %4, metadata !150, metadata !DIExpression()), !dbg !151
  %8 = zext i1 %1 to i8
  store i8 %8, ptr %5, align 1
  call void @llvm.dbg.declare(metadata ptr %5, metadata !152, metadata !DIExpression()), !dbg !153
  store ptr %2, ptr %6, align 8
  call void @llvm.dbg.declare(metadata ptr %6, metadata !154, metadata !DIExpression()), !dbg !155
  call void @llvm.dbg.declare(metadata ptr %7, metadata !156, metadata !DIExpression()), !dbg !158
  %9 = call ptr @__errno_location() #9, !dbg !159
  %10 = load i32, ptr %9, align 4, !dbg !159
  store i32 %10, ptr %7, align 4, !dbg !158
  %11 = load ptr, ptr @stderr, align 8, !dbg !160
  %12 = load ptr, ptr @program_invocation_name, align 8, !dbg !161
  %13 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %11, ptr noundef @.str.18, ptr noundef %12), !dbg !162
  %14 = load ptr, ptr @stderr, align 8, !dbg !163
  %15 = load ptr, ptr %4, align 8, !dbg !164
  %16 = load ptr, ptr %6, align 8, !dbg !165
  %17 = call i32 @vfprintf(ptr noundef %14, ptr noundef %15, ptr noundef %16), !dbg !166
  %18 = load i8, ptr %5, align 1, !dbg !167
  %19 = trunc i8 %18 to i1, !dbg !167
  br i1 %19, label %20, label %25, !dbg !169

20:                                               ; preds = %3
  %21 = load ptr, ptr @stderr, align 8, !dbg !170
  %22 = load i32, ptr %7, align 4, !dbg !171
  %23 = call ptr @strerror(i32 noundef %22) #10, !dbg !172
  %24 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %21, ptr noundef @.str.19, ptr noundef %23), !dbg !173
  br label %28, !dbg !173

25:                                               ; preds = %3
  %26 = load ptr, ptr @stderr, align 8, !dbg !174
  %27 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %26, ptr noundef @.str.20), !dbg !175
  br label %28

28:                                               ; preds = %25, %20
  %29 = load i32, ptr %7, align 4, !dbg !176
  %30 = call ptr @__errno_location() #9, !dbg !177
  store i32 %29, ptr %30, align 4, !dbg !178
  ret void, !dbg !179
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end(ptr) #2

; Function Attrs: noinline nounwind optnone uwtable
define void @msg_errno(ptr noundef %0, ...) #0 !dbg !180 {
  %2 = alloca ptr, align 8
  %3 = alloca [1 x %struct.__va_list_tag], align 16
  store ptr %0, ptr %2, align 8
  call void @llvm.dbg.declare(metadata ptr %2, metadata !181, metadata !DIExpression()), !dbg !182
  call void @llvm.dbg.declare(metadata ptr %3, metadata !183, metadata !DIExpression()), !dbg !184
  %4 = getelementptr inbounds [1 x %struct.__va_list_tag], ptr %3, i64 0, i64 0, !dbg !185
  call void @llvm.va_start(ptr %4), !dbg !185
  %5 = load ptr, ptr %2, align 8, !dbg !186
  %6 = getelementptr inbounds [1 x %struct.__va_list_tag], ptr %3, i64 0, i64 0, !dbg !187
  call void @do_msg(ptr noundef %5, i1 noundef zeroext true, ptr noundef %6), !dbg !188
  %7 = getelementptr inbounds [1 x %struct.__va_list_tag], ptr %3, i64 0, i64 0, !dbg !189
  call void @llvm.va_end(ptr %7), !dbg !189
  ret void, !dbg !190
}

; Function Attrs: noinline nounwind optnone uwtable
define ptr @xmalloc(i64 noundef %0) #0 !dbg !191 {
  %2 = alloca i64, align 8
  %3 = alloca ptr, align 8
  store i64 %0, ptr %2, align 8
  call void @llvm.dbg.declare(metadata ptr %2, metadata !196, metadata !DIExpression()), !dbg !197
  call void @llvm.dbg.declare(metadata ptr %3, metadata !198, metadata !DIExpression()), !dbg !199
  %4 = load i64, ptr %2, align 8, !dbg !200
  %5 = call noalias ptr @malloc(i64 noundef %4) #11, !dbg !201
  store ptr %5, ptr %3, align 8, !dbg !199
  %6 = load ptr, ptr %3, align 8, !dbg !202
  %7 = icmp eq ptr %6, null, !dbg !204
  br i1 %7, label %8, label %13, !dbg !205

8:                                                ; preds = %1
  %9 = load i64, ptr %2, align 8, !dbg !206
  %10 = icmp eq i64 %9, 0, !dbg !207
  br i1 %10, label %11, label %13, !dbg !208

11:                                               ; preds = %8
  %12 = call noalias ptr @malloc(i64 noundef 1) #11, !dbg !209
  store ptr %12, ptr %3, align 8, !dbg !210
  br label %13, !dbg !211

13:                                               ; preds = %11, %8, %1
  %14 = load ptr, ptr %3, align 8, !dbg !212
  %15 = icmp eq ptr %14, null, !dbg !214
  br i1 %15, label %16, label %17, !dbg !215

16:                                               ; preds = %13
  call void (ptr, ...) @msg(ptr noundef @.str), !dbg !216
  br label %17, !dbg !216

17:                                               ; preds = %16, %13
  %18 = load ptr, ptr %3, align 8, !dbg !217
  ret ptr %18, !dbg !218
}

; Function Attrs: nounwind allocsize(0)
declare noalias ptr @malloc(i64 noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define i64 @timer_ticks() #0 !dbg !219 {
  %1 = alloca %struct.timeval, align 8
  call void @llvm.dbg.declare(metadata ptr %1, metadata !222, metadata !DIExpression()), !dbg !231
  %2 = call i32 @gettimeofday(ptr noundef %1, ptr noundef null) #10, !dbg !232
  %3 = getelementptr inbounds %struct.timeval, ptr %1, i32 0, i32 0, !dbg !233
  %4 = load i64, ptr %3, align 8, !dbg !233
  %5 = mul i64 1000000, %4, !dbg !234
  %6 = getelementptr inbounds %struct.timeval, ptr %1, i32 0, i32 1, !dbg !235
  %7 = load i64, ptr %6, align 8, !dbg !235
  %8 = add i64 %5, %7, !dbg !236
  ret i64 %8, !dbg !237
}

; Function Attrs: nounwind
declare i32 @gettimeofday(ptr noundef, ptr noundef) #4

; Function Attrs: noinline nounwind optnone uwtable
define i64 @timer_ticks_to_ms(i64 noundef %0) #0 !dbg !238 {
  %2 = alloca i64, align 8
  store i64 %0, ptr %2, align 8
  call void @llvm.dbg.declare(metadata ptr %2, metadata !241, metadata !DIExpression()), !dbg !242
  %3 = load i64, ptr %2, align 8, !dbg !243
  %4 = mul i64 %3, 1000, !dbg !244
  %5 = call i64 @timer_frequency(), !dbg !245
  %6 = udiv i64 %4, %5, !dbg !246
  ret i64 %6, !dbg !247
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i64 @timer_frequency() #0 !dbg !248 {
  ret i64 1000000, !dbg !249
}

; Function Attrs: noinline nounwind optnone uwtable
define i64 @timer_MB_per_s(i64 noundef %0, i64 noundef %1) #0 !dbg !250 {
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  store i64 %0, ptr %3, align 8
  call void @llvm.dbg.declare(metadata ptr %3, metadata !253, metadata !DIExpression()), !dbg !254
  store i64 %1, ptr %4, align 8
  call void @llvm.dbg.declare(metadata ptr %4, metadata !255, metadata !DIExpression()), !dbg !256
  %5 = load i64, ptr %3, align 8, !dbg !257
  %6 = call i64 @timer_frequency(), !dbg !258
  %7 = mul i64 %5, %6, !dbg !259
  %8 = load i64, ptr %4, align 8, !dbg !260
  %9 = udiv i64 %7, %8, !dbg !261
  %10 = udiv i64 %9, 1000000, !dbg !262
  ret i64 %10, !dbg !263
}

; Function Attrs: noinline nounwind optnone uwtable
define ptr @get_filename(ptr noundef %0) #0 !dbg !264 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  call void @llvm.dbg.declare(metadata ptr %3, metadata !267, metadata !DIExpression()), !dbg !268
  call void @llvm.dbg.declare(metadata ptr %4, metadata !269, metadata !DIExpression()), !dbg !270
  %5 = load ptr, ptr %3, align 8, !dbg !271
  %6 = call ptr @strrchr(ptr noundef %5, i32 noundef 47) #12, !dbg !272
  store ptr %6, ptr %4, align 8, !dbg !270
  %7 = load ptr, ptr %4, align 8, !dbg !273
  %8 = icmp ne ptr %7, null, !dbg !275
  br i1 %8, label %9, label %12, !dbg !276

9:                                                ; preds = %1
  %10 = load ptr, ptr %4, align 8, !dbg !277
  %11 = getelementptr inbounds i8, ptr %10, i64 1, !dbg !278
  store ptr %11, ptr %2, align 8, !dbg !279
  br label %14, !dbg !279

12:                                               ; preds = %1
  %13 = load ptr, ptr %3, align 8, !dbg !280
  store ptr %13, ptr %2, align 8, !dbg !281
  br label %14, !dbg !281

14:                                               ; preds = %12, %9
  %15 = load ptr, ptr %2, align 8, !dbg !282
  ret ptr %15, !dbg !282
}

; Function Attrs: nounwind willreturn memory(read)
declare ptr @strrchr(ptr noundef, i32 noundef) #5

; Function Attrs: noinline nounwind optnone uwtable
define i32 @xopen_for_read(ptr noundef %0, i1 noundef zeroext %1, ptr noundef %2) #0 !dbg !283 {
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca i8, align 1
  %7 = alloca ptr, align 8
  store ptr %0, ptr %5, align 8
  call void @llvm.dbg.declare(metadata ptr %5, metadata !297, metadata !DIExpression()), !dbg !298
  %8 = zext i1 %1 to i8
  store i8 %8, ptr %6, align 1
  call void @llvm.dbg.declare(metadata ptr %6, metadata !299, metadata !DIExpression()), !dbg !300
  store ptr %2, ptr %7, align 8
  call void @llvm.dbg.declare(metadata ptr %7, metadata !301, metadata !DIExpression()), !dbg !302
  %9 = load ptr, ptr %7, align 8, !dbg !303
  %10 = getelementptr inbounds %struct.file_stream, ptr %9, i32 0, i32 4, !dbg !304
  store ptr null, ptr %10, align 8, !dbg !305
  %11 = load ptr, ptr %5, align 8, !dbg !306
  %12 = icmp eq ptr %11, null, !dbg !308
  br i1 %12, label %13, label %20, !dbg !309

13:                                               ; preds = %3
  %14 = load ptr, ptr %7, align 8, !dbg !310
  %15 = getelementptr inbounds %struct.file_stream, ptr %14, i32 0, i32 2, !dbg !312
  store i8 1, ptr %15, align 8, !dbg !313
  %16 = load ptr, ptr %7, align 8, !dbg !314
  %17 = getelementptr inbounds %struct.file_stream, ptr %16, i32 0, i32 1, !dbg !315
  store ptr @.str.1, ptr %17, align 8, !dbg !316
  %18 = load ptr, ptr %7, align 8, !dbg !317
  %19 = getelementptr inbounds %struct.file_stream, ptr %18, i32 0, i32 0, !dbg !318
  store i32 0, ptr %19, align 8, !dbg !319
  store i32 0, ptr %4, align 4, !dbg !320
  br label %55, !dbg !320

20:                                               ; preds = %3
  %21 = load ptr, ptr %7, align 8, !dbg !321
  %22 = getelementptr inbounds %struct.file_stream, ptr %21, i32 0, i32 2, !dbg !322
  store i8 0, ptr %22, align 8, !dbg !323
  %23 = load ptr, ptr %5, align 8, !dbg !324
  %24 = call ptr @quote_path(ptr noundef %23), !dbg !325
  %25 = load ptr, ptr %7, align 8, !dbg !326
  %26 = getelementptr inbounds %struct.file_stream, ptr %25, i32 0, i32 1, !dbg !327
  store ptr %24, ptr %26, align 8, !dbg !328
  %27 = load ptr, ptr %7, align 8, !dbg !329
  %28 = getelementptr inbounds %struct.file_stream, ptr %27, i32 0, i32 1, !dbg !331
  %29 = load ptr, ptr %28, align 8, !dbg !331
  %30 = icmp eq ptr %29, null, !dbg !332
  br i1 %30, label %31, label %32, !dbg !333

31:                                               ; preds = %20
  store i32 -1, ptr %4, align 4, !dbg !334
  br label %55, !dbg !334

32:                                               ; preds = %20
  %33 = load ptr, ptr %5, align 8, !dbg !335
  %34 = load i8, ptr %6, align 1, !dbg !336
  %35 = trunc i8 %34 to i1, !dbg !336
  %36 = zext i1 %35 to i64, !dbg !336
  %37 = select i1 %35, i32 0, i32 131072, !dbg !336
  %38 = or i32 2304, %37, !dbg !337
  %39 = or i32 %38, 0, !dbg !338
  %40 = call i32 (ptr, i32, ...) @open64(ptr noundef %33, i32 noundef %39), !dbg !339
  %41 = load ptr, ptr %7, align 8, !dbg !340
  %42 = getelementptr inbounds %struct.file_stream, ptr %41, i32 0, i32 0, !dbg !341
  store i32 %40, ptr %42, align 8, !dbg !342
  %43 = load ptr, ptr %7, align 8, !dbg !343
  %44 = getelementptr inbounds %struct.file_stream, ptr %43, i32 0, i32 0, !dbg !345
  %45 = load i32, ptr %44, align 8, !dbg !345
  %46 = icmp slt i32 %45, 0, !dbg !346
  br i1 %46, label %47, label %54, !dbg !347

47:                                               ; preds = %32
  %48 = load ptr, ptr %7, align 8, !dbg !348
  %49 = getelementptr inbounds %struct.file_stream, ptr %48, i32 0, i32 1, !dbg !350
  %50 = load ptr, ptr %49, align 8, !dbg !350
  call void (ptr, ...) @msg_errno(ptr noundef @.str.2, ptr noundef %50), !dbg !351
  %51 = load ptr, ptr %7, align 8, !dbg !352
  %52 = getelementptr inbounds %struct.file_stream, ptr %51, i32 0, i32 1, !dbg !353
  %53 = load ptr, ptr %52, align 8, !dbg !353
  call void @free(ptr noundef %53) #10, !dbg !354
  store i32 -1, ptr %4, align 4, !dbg !355
  br label %55, !dbg !355

54:                                               ; preds = %32
  store i32 0, ptr %4, align 4, !dbg !356
  br label %55, !dbg !356

55:                                               ; preds = %54, %47, %31, %13
  %56 = load i32, ptr %4, align 4, !dbg !357
  ret i32 %56, !dbg !357
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @quote_path(ptr noundef %0) #0 !dbg !358 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca i64, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  call void @llvm.dbg.declare(metadata ptr %3, metadata !361, metadata !DIExpression()), !dbg !362
  call void @llvm.dbg.declare(metadata ptr %4, metadata !363, metadata !DIExpression()), !dbg !364
  %6 = load ptr, ptr %3, align 8, !dbg !365
  %7 = call i64 @strlen(ptr noundef %6) #12, !dbg !366
  store i64 %7, ptr %4, align 8, !dbg !364
  call void @llvm.dbg.declare(metadata ptr %5, metadata !367, metadata !DIExpression()), !dbg !368
  %8 = load i64, ptr %4, align 8, !dbg !369
  %9 = add i64 1, %8, !dbg !370
  %10 = add i64 %9, 1, !dbg !371
  %11 = add i64 %10, 1, !dbg !372
  %12 = mul i64 %11, 1, !dbg !373
  %13 = call ptr @xmalloc(i64 noundef %12), !dbg !374
  store ptr %13, ptr %5, align 8, !dbg !375
  %14 = load ptr, ptr %5, align 8, !dbg !376
  %15 = icmp eq ptr %14, null, !dbg !378
  br i1 %15, label %16, label %17, !dbg !379

16:                                               ; preds = %1
  store ptr null, ptr %2, align 8, !dbg !380
  br label %34, !dbg !380

17:                                               ; preds = %1
  %18 = load ptr, ptr %5, align 8, !dbg !381
  %19 = getelementptr inbounds i8, ptr %18, i64 0, !dbg !381
  store i8 34, ptr %19, align 1, !dbg !382
  %20 = load ptr, ptr %5, align 8, !dbg !383
  %21 = getelementptr inbounds i8, ptr %20, i64 1, !dbg !383
  %22 = load ptr, ptr %3, align 8, !dbg !384
  %23 = load i64, ptr %4, align 8, !dbg !385
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %21, ptr align 1 %22, i64 %23, i1 false), !dbg !386
  %24 = load ptr, ptr %5, align 8, !dbg !387
  %25 = load i64, ptr %4, align 8, !dbg !388
  %26 = add i64 1, %25, !dbg !389
  %27 = getelementptr inbounds i8, ptr %24, i64 %26, !dbg !387
  store i8 34, ptr %27, align 1, !dbg !390
  %28 = load ptr, ptr %5, align 8, !dbg !391
  %29 = load i64, ptr %4, align 8, !dbg !392
  %30 = add i64 1, %29, !dbg !393
  %31 = add i64 %30, 1, !dbg !394
  %32 = getelementptr inbounds i8, ptr %28, i64 %31, !dbg !391
  store i8 0, ptr %32, align 1, !dbg !395
  %33 = load ptr, ptr %5, align 8, !dbg !396
  store ptr %33, ptr %2, align 8, !dbg !397
  br label %34, !dbg !397

34:                                               ; preds = %17, %16
  %35 = load ptr, ptr %2, align 8, !dbg !398
  ret ptr %35, !dbg !398
}

declare i32 @open64(ptr noundef, i32 noundef, ...) #6

; Function Attrs: nounwind
declare void @free(ptr noundef) #4

; Function Attrs: noinline nounwind optnone uwtable
define i32 @xopen_for_write(ptr noundef %0, i1 noundef zeroext %1, ptr noundef %2) #0 !dbg !399 {
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca i8, align 1
  %7 = alloca ptr, align 8
  %8 = alloca i32, align 4
  store ptr %0, ptr %5, align 8
  call void @llvm.dbg.declare(metadata ptr %5, metadata !400, metadata !DIExpression()), !dbg !401
  %9 = zext i1 %1 to i8
  store i8 %9, ptr %6, align 1
  call void @llvm.dbg.declare(metadata ptr %6, metadata !402, metadata !DIExpression()), !dbg !403
  store ptr %2, ptr %7, align 8
  call void @llvm.dbg.declare(metadata ptr %7, metadata !404, metadata !DIExpression()), !dbg !405
  call void @llvm.dbg.declare(metadata ptr %8, metadata !406, metadata !DIExpression()), !dbg !407
  store i32 -1, ptr %8, align 4, !dbg !407
  %10 = load ptr, ptr %7, align 8, !dbg !408
  %11 = getelementptr inbounds %struct.file_stream, ptr %10, i32 0, i32 4, !dbg !409
  store ptr null, ptr %11, align 8, !dbg !410
  %12 = load ptr, ptr %5, align 8, !dbg !411
  %13 = icmp eq ptr %12, null, !dbg !413
  br i1 %13, label %14, label %21, !dbg !414

14:                                               ; preds = %3
  %15 = load ptr, ptr %7, align 8, !dbg !415
  %16 = getelementptr inbounds %struct.file_stream, ptr %15, i32 0, i32 2, !dbg !417
  store i8 1, ptr %16, align 8, !dbg !418
  %17 = load ptr, ptr %7, align 8, !dbg !419
  %18 = getelementptr inbounds %struct.file_stream, ptr %17, i32 0, i32 1, !dbg !420
  store ptr @.str.3, ptr %18, align 8, !dbg !421
  %19 = load ptr, ptr %7, align 8, !dbg !422
  %20 = getelementptr inbounds %struct.file_stream, ptr %19, i32 0, i32 0, !dbg !423
  store i32 1, ptr %20, align 8, !dbg !424
  store i32 0, ptr %4, align 4, !dbg !425
  br label %90, !dbg !425

21:                                               ; preds = %3
  %22 = load ptr, ptr %7, align 8, !dbg !426
  %23 = getelementptr inbounds %struct.file_stream, ptr %22, i32 0, i32 2, !dbg !427
  store i8 0, ptr %23, align 8, !dbg !428
  %24 = load ptr, ptr %5, align 8, !dbg !429
  %25 = call ptr @quote_path(ptr noundef %24), !dbg !430
  %26 = load ptr, ptr %7, align 8, !dbg !431
  %27 = getelementptr inbounds %struct.file_stream, ptr %26, i32 0, i32 1, !dbg !432
  store ptr %25, ptr %27, align 8, !dbg !433
  %28 = load ptr, ptr %7, align 8, !dbg !434
  %29 = getelementptr inbounds %struct.file_stream, ptr %28, i32 0, i32 1, !dbg !436
  %30 = load ptr, ptr %29, align 8, !dbg !436
  %31 = icmp eq ptr %30, null, !dbg !437
  br i1 %31, label %32, label %33, !dbg !438

32:                                               ; preds = %21
  br label %85, !dbg !439

33:                                               ; preds = %21
  br label %34, !dbg !440

34:                                               ; preds = %83, %33
  call void @llvm.dbg.label(metadata !441), !dbg !442
  %35 = load ptr, ptr %5, align 8, !dbg !443
  %36 = call i32 (ptr, i32, ...) @open64(ptr noundef %35, i32 noundef 131265, i32 noundef 420), !dbg !444
  %37 = load ptr, ptr %7, align 8, !dbg !445
  %38 = getelementptr inbounds %struct.file_stream, ptr %37, i32 0, i32 0, !dbg !446
  store i32 %36, ptr %38, align 8, !dbg !447
  %39 = load ptr, ptr %7, align 8, !dbg !448
  %40 = getelementptr inbounds %struct.file_stream, ptr %39, i32 0, i32 0, !dbg !450
  %41 = load i32, ptr %40, align 8, !dbg !450
  %42 = icmp slt i32 %41, 0, !dbg !451
  br i1 %42, label %43, label %84, !dbg !452

43:                                               ; preds = %34
  %44 = call ptr @__errno_location() #9, !dbg !453
  %45 = load i32, ptr %44, align 4, !dbg !453
  %46 = icmp ne i32 %45, 17, !dbg !456
  br i1 %46, label %47, label %51, !dbg !457

47:                                               ; preds = %43
  %48 = load ptr, ptr %7, align 8, !dbg !458
  %49 = getelementptr inbounds %struct.file_stream, ptr %48, i32 0, i32 1, !dbg !460
  %50 = load ptr, ptr %49, align 8, !dbg !460
  call void (ptr, ...) @msg_errno(ptr noundef @.str.4, ptr noundef %50), !dbg !461
  br label %85, !dbg !462

51:                                               ; preds = %43
  %52 = load i8, ptr %6, align 1, !dbg !463
  %53 = trunc i8 %52 to i1, !dbg !463
  br i1 %53, label %75, label %54, !dbg !465

54:                                               ; preds = %51
  %55 = call i32 @isatty(i32 noundef 2) #10, !dbg !466
  %56 = icmp ne i32 %55, 0, !dbg !466
  br i1 %56, label %57, label %60, !dbg !469

57:                                               ; preds = %54
  %58 = call i32 @isatty(i32 noundef 0) #10, !dbg !470
  %59 = icmp ne i32 %58, 0, !dbg !470
  br i1 %59, label %64, label %60, !dbg !471

60:                                               ; preds = %57, %54
  %61 = load ptr, ptr %7, align 8, !dbg !472
  %62 = getelementptr inbounds %struct.file_stream, ptr %61, i32 0, i32 1, !dbg !474
  %63 = load ptr, ptr %62, align 8, !dbg !474
  call void (ptr, ...) @msg(ptr noundef @.str.5, ptr noundef %63), !dbg !475
  store i32 -2, ptr %8, align 4, !dbg !476
  br label %85, !dbg !477

64:                                               ; preds = %57
  %65 = load ptr, ptr @stderr, align 8, !dbg !478
  %66 = load ptr, ptr @program_invocation_name, align 8, !dbg !479
  %67 = load ptr, ptr %7, align 8, !dbg !480
  %68 = getelementptr inbounds %struct.file_stream, ptr %67, i32 0, i32 1, !dbg !481
  %69 = load ptr, ptr %68, align 8, !dbg !481
  %70 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %65, ptr noundef @.str.6, ptr noundef %66, ptr noundef %69), !dbg !482
  %71 = call i32 @getchar(), !dbg !483
  %72 = icmp ne i32 %71, 121, !dbg !485
  br i1 %72, label %73, label %74, !dbg !486

73:                                               ; preds = %64
  call void (ptr, ...) @msg(ptr noundef @.str.7), !dbg !487
  br label %85, !dbg !489

74:                                               ; preds = %64
  br label %75, !dbg !490

75:                                               ; preds = %74, %51
  %76 = load ptr, ptr %5, align 8, !dbg !491
  %77 = call i32 @unlink(ptr noundef %76) #10, !dbg !493
  %78 = icmp ne i32 %77, 0, !dbg !494
  br i1 %78, label %79, label %83, !dbg !495

79:                                               ; preds = %75
  %80 = load ptr, ptr %7, align 8, !dbg !496
  %81 = getelementptr inbounds %struct.file_stream, ptr %80, i32 0, i32 1, !dbg !498
  %82 = load ptr, ptr %81, align 8, !dbg !498
  call void (ptr, ...) @msg_errno(ptr noundef @.str.8, ptr noundef %82), !dbg !499
  br label %85, !dbg !500

83:                                               ; preds = %75
  br label %34, !dbg !501

84:                                               ; preds = %34
  store i32 0, ptr %4, align 4, !dbg !502
  br label %90, !dbg !502

85:                                               ; preds = %79, %73, %60, %47, %32
  call void @llvm.dbg.label(metadata !503), !dbg !504
  %86 = load ptr, ptr %7, align 8, !dbg !505
  %87 = getelementptr inbounds %struct.file_stream, ptr %86, i32 0, i32 1, !dbg !506
  %88 = load ptr, ptr %87, align 8, !dbg !506
  call void @free(ptr noundef %88) #10, !dbg !507
  %89 = load i32, ptr %8, align 4, !dbg !508
  store i32 %89, ptr %4, align 4, !dbg !509
  br label %90, !dbg !509

90:                                               ; preds = %85, %84, %14
  %91 = load i32, ptr %4, align 4, !dbg !510
  ret i32 %91, !dbg !510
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
define i32 @map_file_contents(ptr noundef %0, i64 noundef %1) #0 !dbg !511 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca i64, align 8
  store ptr %0, ptr %4, align 8
  call void @llvm.dbg.declare(metadata ptr %4, metadata !514, metadata !DIExpression()), !dbg !515
  store i64 %1, ptr %5, align 8
  call void @llvm.dbg.declare(metadata ptr %5, metadata !516, metadata !DIExpression()), !dbg !517
  %6 = load i64, ptr %5, align 8, !dbg !518
  %7 = icmp eq i64 %6, 0, !dbg !520
  br i1 %7, label %8, label %11, !dbg !521

8:                                                ; preds = %2
  %9 = load ptr, ptr %4, align 8, !dbg !522
  %10 = getelementptr inbounds %struct.file_stream, ptr %9, i32 0, i32 5, !dbg !524
  store i64 0, ptr %10, align 8, !dbg !525
  store i32 0, ptr %3, align 4, !dbg !526
  br label %49, !dbg !526

11:                                               ; preds = %2
  %12 = load i64, ptr %5, align 8, !dbg !527
  %13 = icmp ugt i64 %12, -1, !dbg !529
  br i1 %13, label %14, label %18, !dbg !530

14:                                               ; preds = %11
  %15 = load ptr, ptr %4, align 8, !dbg !531
  %16 = getelementptr inbounds %struct.file_stream, ptr %15, i32 0, i32 1, !dbg !533
  %17 = load ptr, ptr %16, align 8, !dbg !533
  call void (ptr, ...) @msg(ptr noundef @.str.9, ptr noundef %17), !dbg !534
  store i32 -1, ptr %3, align 4, !dbg !535
  br label %49, !dbg !535

18:                                               ; preds = %11
  %19 = load i64, ptr %5, align 8, !dbg !536
  %20 = load ptr, ptr %4, align 8, !dbg !537
  %21 = getelementptr inbounds %struct.file_stream, ptr %20, i32 0, i32 0, !dbg !538
  %22 = load i32, ptr %21, align 8, !dbg !538
  %23 = call ptr @mmap64(ptr noundef null, i64 noundef %19, i32 noundef 1, i32 noundef 1, i32 noundef %22, i64 noundef 0) #10, !dbg !539
  %24 = load ptr, ptr %4, align 8, !dbg !540
  %25 = getelementptr inbounds %struct.file_stream, ptr %24, i32 0, i32 4, !dbg !541
  store ptr %23, ptr %25, align 8, !dbg !542
  %26 = load ptr, ptr %4, align 8, !dbg !543
  %27 = getelementptr inbounds %struct.file_stream, ptr %26, i32 0, i32 4, !dbg !545
  %28 = load ptr, ptr %27, align 8, !dbg !545
  %29 = icmp eq ptr %28, inttoptr (i64 -1 to ptr), !dbg !546
  br i1 %29, label %30, label %45, !dbg !547

30:                                               ; preds = %18
  %31 = load ptr, ptr %4, align 8, !dbg !548
  %32 = getelementptr inbounds %struct.file_stream, ptr %31, i32 0, i32 4, !dbg !550
  store ptr null, ptr %32, align 8, !dbg !551
  %33 = call ptr @__errno_location() #9, !dbg !552
  %34 = load i32, ptr %33, align 4, !dbg !552
  %35 = icmp eq i32 %34, 12, !dbg !554
  br i1 %35, label %36, label %40, !dbg !555

36:                                               ; preds = %30
  %37 = load ptr, ptr %4, align 8, !dbg !556
  %38 = getelementptr inbounds %struct.file_stream, ptr %37, i32 0, i32 1, !dbg !558
  %39 = load ptr, ptr %38, align 8, !dbg !558
  call void (ptr, ...) @msg(ptr noundef @.str.9, ptr noundef %39), !dbg !559
  br label %44, !dbg !560

40:                                               ; preds = %30
  %41 = load ptr, ptr %4, align 8, !dbg !561
  %42 = getelementptr inbounds %struct.file_stream, ptr %41, i32 0, i32 1, !dbg !563
  %43 = load ptr, ptr %42, align 8, !dbg !563
  call void (ptr, ...) @msg_errno(ptr noundef @.str.10, ptr noundef %43), !dbg !564
  br label %44

44:                                               ; preds = %40, %36
  store i32 -1, ptr %3, align 4, !dbg !565
  br label %49, !dbg !565

45:                                               ; preds = %18
  %46 = load i64, ptr %5, align 8, !dbg !566
  %47 = load ptr, ptr %4, align 8, !dbg !567
  %48 = getelementptr inbounds %struct.file_stream, ptr %47, i32 0, i32 5, !dbg !568
  store i64 %46, ptr %48, align 8, !dbg !569
  store i32 0, ptr %3, align 4, !dbg !570
  br label %49, !dbg !570

49:                                               ; preds = %45, %44, %14, %8
  %50 = load i32, ptr %3, align 4, !dbg !571
  ret i32 %50, !dbg !571
}

; Function Attrs: nounwind
declare ptr @mmap64(ptr noundef, i64 noundef, i32 noundef, i32 noundef, i32 noundef, i64 noundef) #4

; Function Attrs: noinline nounwind optnone uwtable
define i64 @xread(ptr noundef %0, ptr noundef %1, i64 noundef %2) #0 !dbg !572 {
  %4 = alloca i64, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i64, align 8
  %8 = alloca ptr, align 8
  %9 = alloca i64, align 8
  %10 = alloca i64, align 8
  store ptr %0, ptr %5, align 8
  call void @llvm.dbg.declare(metadata ptr %5, metadata !578, metadata !DIExpression()), !dbg !579
  store ptr %1, ptr %6, align 8
  call void @llvm.dbg.declare(metadata ptr %6, metadata !580, metadata !DIExpression()), !dbg !581
  store i64 %2, ptr %7, align 8
  call void @llvm.dbg.declare(metadata ptr %7, metadata !582, metadata !DIExpression()), !dbg !583
  call void @llvm.dbg.declare(metadata ptr %8, metadata !584, metadata !DIExpression()), !dbg !585
  %11 = load ptr, ptr %6, align 8, !dbg !586
  store ptr %11, ptr %8, align 8, !dbg !585
  call void @llvm.dbg.declare(metadata ptr %9, metadata !587, metadata !DIExpression()), !dbg !588
  %12 = load i64, ptr %7, align 8, !dbg !589
  store i64 %12, ptr %9, align 8, !dbg !588
  br label %13, !dbg !590

13:                                               ; preds = %48, %43, %3
  %14 = load i64, ptr %7, align 8, !dbg !591
  %15 = icmp ne i64 %14, 0, !dbg !592
  br i1 %15, label %16, label %55, !dbg !590

16:                                               ; preds = %13
  call void @llvm.dbg.declare(metadata ptr %10, metadata !593, metadata !DIExpression()), !dbg !595
  %17 = load ptr, ptr %5, align 8, !dbg !596
  %18 = getelementptr inbounds %struct.file_stream, ptr %17, i32 0, i32 0, !dbg !597
  %19 = load i32, ptr %18, align 8, !dbg !597
  %20 = load ptr, ptr %8, align 8, !dbg !598
  %21 = load i64, ptr %7, align 8, !dbg !599
  %22 = icmp ule i64 %21, 2147483647, !dbg !599
  br i1 %22, label %23, label %25, !dbg !599

23:                                               ; preds = %16
  %24 = load i64, ptr %7, align 8, !dbg !599
  br label %26, !dbg !599

25:                                               ; preds = %16
  br label %26, !dbg !599

26:                                               ; preds = %25, %23
  %27 = phi i64 [ %24, %23 ], [ 2147483647, %25 ], !dbg !599
  %28 = call i64 @read(i32 noundef %19, ptr noundef %20, i64 noundef %27), !dbg !600
  store i64 %28, ptr %10, align 8, !dbg !595
  %29 = load i64, ptr %10, align 8, !dbg !601
  %30 = icmp eq i64 %29, 0, !dbg !603
  br i1 %30, label %31, label %32, !dbg !604

31:                                               ; preds = %26
  br label %55, !dbg !605

32:                                               ; preds = %26
  %33 = load i64, ptr %10, align 8, !dbg !606
  %34 = icmp slt i64 %33, 0, !dbg !608
  br i1 %34, label %35, label %48, !dbg !609

35:                                               ; preds = %32
  %36 = call ptr @__errno_location() #9, !dbg !610
  %37 = load i32, ptr %36, align 4, !dbg !610
  %38 = icmp eq i32 %37, 11, !dbg !613
  br i1 %38, label %43, label %39, !dbg !614

39:                                               ; preds = %35
  %40 = call ptr @__errno_location() #9, !dbg !615
  %41 = load i32, ptr %40, align 4, !dbg !615
  %42 = icmp eq i32 %41, 4, !dbg !616
  br i1 %42, label %43, label %44, !dbg !617

43:                                               ; preds = %39, %35
  br label %13, !dbg !618, !llvm.loop !619

44:                                               ; preds = %39
  %45 = load ptr, ptr %5, align 8, !dbg !621
  %46 = getelementptr inbounds %struct.file_stream, ptr %45, i32 0, i32 1, !dbg !622
  %47 = load ptr, ptr %46, align 8, !dbg !622
  call void (ptr, ...) @msg_errno(ptr noundef @.str.11, ptr noundef %47), !dbg !623
  store i64 -1, ptr %4, align 8, !dbg !624
  br label %59, !dbg !624

48:                                               ; preds = %32
  %49 = load i64, ptr %10, align 8, !dbg !625
  %50 = load ptr, ptr %8, align 8, !dbg !626
  %51 = getelementptr inbounds i8, ptr %50, i64 %49, !dbg !626
  store ptr %51, ptr %8, align 8, !dbg !626
  %52 = load i64, ptr %10, align 8, !dbg !627
  %53 = load i64, ptr %7, align 8, !dbg !628
  %54 = sub i64 %53, %52, !dbg !628
  store i64 %54, ptr %7, align 8, !dbg !628
  br label %13, !dbg !590, !llvm.loop !619

55:                                               ; preds = %31, %13
  %56 = load i64, ptr %9, align 8, !dbg !629
  %57 = load i64, ptr %7, align 8, !dbg !630
  %58 = sub i64 %56, %57, !dbg !631
  store i64 %58, ptr %4, align 8, !dbg !632
  br label %59, !dbg !632

59:                                               ; preds = %55, %44
  %60 = load i64, ptr %4, align 8, !dbg !633
  ret i64 %60, !dbg !633
}

declare i64 @read(i32 noundef, ptr noundef, i64 noundef) #6

; Function Attrs: noinline nounwind optnone uwtable
define i32 @full_write(ptr noundef %0, ptr noundef %1, i64 noundef %2) #0 !dbg !634 {
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i64, align 8
  %8 = alloca ptr, align 8
  %9 = alloca i64, align 8
  store ptr %0, ptr %5, align 8
  call void @llvm.dbg.declare(metadata ptr %5, metadata !639, metadata !DIExpression()), !dbg !640
  store ptr %1, ptr %6, align 8
  call void @llvm.dbg.declare(metadata ptr %6, metadata !641, metadata !DIExpression()), !dbg !642
  store i64 %2, ptr %7, align 8
  call void @llvm.dbg.declare(metadata ptr %7, metadata !643, metadata !DIExpression()), !dbg !644
  call void @llvm.dbg.declare(metadata ptr %8, metadata !645, metadata !DIExpression()), !dbg !646
  %10 = load ptr, ptr %6, align 8, !dbg !647
  store ptr %10, ptr %8, align 8, !dbg !646
  br label %11, !dbg !648

11:                                               ; preds = %33, %3
  %12 = load i64, ptr %7, align 8, !dbg !649
  %13 = icmp ne i64 %12, 0, !dbg !650
  br i1 %13, label %14, label %40, !dbg !648

14:                                               ; preds = %11
  call void @llvm.dbg.declare(metadata ptr %9, metadata !651, metadata !DIExpression()), !dbg !653
  %15 = load ptr, ptr %5, align 8, !dbg !654
  %16 = getelementptr inbounds %struct.file_stream, ptr %15, i32 0, i32 0, !dbg !655
  %17 = load i32, ptr %16, align 8, !dbg !655
  %18 = load ptr, ptr %8, align 8, !dbg !656
  %19 = load i64, ptr %7, align 8, !dbg !657
  %20 = icmp ule i64 %19, 2147483647, !dbg !657
  br i1 %20, label %21, label %23, !dbg !657

21:                                               ; preds = %14
  %22 = load i64, ptr %7, align 8, !dbg !657
  br label %24, !dbg !657

23:                                               ; preds = %14
  br label %24, !dbg !657

24:                                               ; preds = %23, %21
  %25 = phi i64 [ %22, %21 ], [ 2147483647, %23 ], !dbg !657
  %26 = call i64 @write(i32 noundef %17, ptr noundef %18, i64 noundef %25), !dbg !658
  store i64 %26, ptr %9, align 8, !dbg !653
  %27 = load i64, ptr %9, align 8, !dbg !659
  %28 = icmp sle i64 %27, 0, !dbg !661
  br i1 %28, label %29, label %33, !dbg !662

29:                                               ; preds = %24
  %30 = load ptr, ptr %5, align 8, !dbg !663
  %31 = getelementptr inbounds %struct.file_stream, ptr %30, i32 0, i32 1, !dbg !665
  %32 = load ptr, ptr %31, align 8, !dbg !665
  call void (ptr, ...) @msg_errno(ptr noundef @.str.12, ptr noundef %32), !dbg !666
  store i32 -1, ptr %4, align 4, !dbg !667
  br label %41, !dbg !667

33:                                               ; preds = %24
  %34 = load i64, ptr %9, align 8, !dbg !668
  %35 = load ptr, ptr %8, align 8, !dbg !669
  %36 = getelementptr inbounds i8, ptr %35, i64 %34, !dbg !669
  store ptr %36, ptr %8, align 8, !dbg !669
  %37 = load i64, ptr %9, align 8, !dbg !670
  %38 = load i64, ptr %7, align 8, !dbg !671
  %39 = sub i64 %38, %37, !dbg !671
  store i64 %39, ptr %7, align 8, !dbg !671
  br label %11, !dbg !648, !llvm.loop !672

40:                                               ; preds = %11
  store i32 0, ptr %4, align 4, !dbg !674
  br label %41, !dbg !674

41:                                               ; preds = %40, %29
  %42 = load i32, ptr %4, align 4, !dbg !675
  ret i32 %42, !dbg !675
}

declare i64 @write(i32 noundef, ptr noundef, i64 noundef) #6

; Function Attrs: noinline nounwind optnone uwtable
define i32 @xclose(ptr noundef %0) #0 !dbg !676 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
  call void @llvm.dbg.declare(metadata ptr %2, metadata !679, metadata !DIExpression()), !dbg !680
  call void @llvm.dbg.declare(metadata ptr %3, metadata !681, metadata !DIExpression()), !dbg !682
  store i32 0, ptr %3, align 4, !dbg !682
  %4 = load ptr, ptr %2, align 8, !dbg !683
  %5 = getelementptr inbounds %struct.file_stream, ptr %4, i32 0, i32 0, !dbg !685
  %6 = load i32, ptr %5, align 8, !dbg !685
  %7 = icmp sge i32 %6, 0, !dbg !686
  br i1 %7, label %8, label %42, !dbg !687

8:                                                ; preds = %1
  %9 = load ptr, ptr %2, align 8, !dbg !688
  %10 = getelementptr inbounds %struct.file_stream, ptr %9, i32 0, i32 2, !dbg !689
  %11 = load i8, ptr %10, align 8, !dbg !689
  %12 = trunc i8 %11 to i1, !dbg !689
  br i1 %12, label %42, label %13, !dbg !690

13:                                               ; preds = %8
  %14 = load ptr, ptr %2, align 8, !dbg !691
  %15 = getelementptr inbounds %struct.file_stream, ptr %14, i32 0, i32 0, !dbg !694
  %16 = load i32, ptr %15, align 8, !dbg !694
  %17 = call i32 @close(i32 noundef %16), !dbg !695
  %18 = icmp ne i32 %17, 0, !dbg !696
  br i1 %18, label %19, label %23, !dbg !697

19:                                               ; preds = %13
  %20 = load ptr, ptr %2, align 8, !dbg !698
  %21 = getelementptr inbounds %struct.file_stream, ptr %20, i32 0, i32 1, !dbg !700
  %22 = load ptr, ptr %21, align 8, !dbg !700
  call void (ptr, ...) @msg_errno(ptr noundef @.str.13, ptr noundef %22), !dbg !701
  store i32 -1, ptr %3, align 4, !dbg !702
  br label %23, !dbg !703

23:                                               ; preds = %19, %13
  %24 = load ptr, ptr %2, align 8, !dbg !704
  %25 = getelementptr inbounds %struct.file_stream, ptr %24, i32 0, i32 1, !dbg !705
  %26 = load ptr, ptr %25, align 8, !dbg !705
  call void @free(ptr noundef %26) #10, !dbg !706
  %27 = load ptr, ptr %2, align 8, !dbg !707
  %28 = getelementptr inbounds %struct.file_stream, ptr %27, i32 0, i32 4, !dbg !709
  %29 = load ptr, ptr %28, align 8, !dbg !709
  %30 = icmp ne ptr %29, null, !dbg !710
  br i1 %30, label %31, label %41, !dbg !711

31:                                               ; preds = %23
  %32 = load ptr, ptr %2, align 8, !dbg !712
  %33 = getelementptr inbounds %struct.file_stream, ptr %32, i32 0, i32 4, !dbg !714
  %34 = load ptr, ptr %33, align 8, !dbg !714
  %35 = load ptr, ptr %2, align 8, !dbg !715
  %36 = getelementptr inbounds %struct.file_stream, ptr %35, i32 0, i32 5, !dbg !716
  %37 = load i64, ptr %36, align 8, !dbg !716
  %38 = call i32 @munmap(ptr noundef %34, i64 noundef %37) #10, !dbg !717
  %39 = load ptr, ptr %2, align 8, !dbg !718
  %40 = getelementptr inbounds %struct.file_stream, ptr %39, i32 0, i32 4, !dbg !719
  store ptr null, ptr %40, align 8, !dbg !720
  br label %41, !dbg !721

41:                                               ; preds = %31, %23
  br label %42, !dbg !722

42:                                               ; preds = %41, %8, %1
  %43 = load ptr, ptr %2, align 8, !dbg !723
  %44 = getelementptr inbounds %struct.file_stream, ptr %43, i32 0, i32 0, !dbg !724
  store i32 -1, ptr %44, align 8, !dbg !725
  %45 = load ptr, ptr %2, align 8, !dbg !726
  %46 = getelementptr inbounds %struct.file_stream, ptr %45, i32 0, i32 1, !dbg !727
  store ptr null, ptr %46, align 8, !dbg !728
  %47 = load i32, ptr %3, align 4, !dbg !729
  ret i32 %47, !dbg !730
}

declare i32 @close(i32 noundef) #6

; Function Attrs: nounwind
declare i32 @munmap(ptr noundef, i64 noundef) #4

; Function Attrs: noinline nounwind optnone uwtable
define i32 @parse_compression_level(i8 noundef signext %0, ptr noundef %1) #0 !dbg !731 {
  %3 = alloca i32, align 4
  %4 = alloca i8, align 1
  %5 = alloca ptr, align 8
  %6 = alloca i64, align 8
  %7 = alloca ptr, align 8
  store i8 %0, ptr %4, align 1
  call void @llvm.dbg.declare(metadata ptr %4, metadata !734, metadata !DIExpression()), !dbg !735
  store ptr %1, ptr %5, align 8
  call void @llvm.dbg.declare(metadata ptr %5, metadata !736, metadata !DIExpression()), !dbg !737
  call void @llvm.dbg.declare(metadata ptr %6, metadata !738, metadata !DIExpression()), !dbg !739
  %8 = load i8, ptr %4, align 1, !dbg !740
  %9 = sext i8 %8 to i32, !dbg !740
  %10 = sub nsw i32 %9, 48, !dbg !741
  %11 = sext i32 %10 to i64, !dbg !740
  store i64 %11, ptr %6, align 8, !dbg !739
  call void @llvm.dbg.declare(metadata ptr %7, metadata !742, metadata !DIExpression()), !dbg !743
  %12 = load ptr, ptr %5, align 8, !dbg !744
  %13 = icmp eq ptr %12, null, !dbg !746
  br i1 %13, label %14, label %15, !dbg !747

14:                                               ; preds = %2
  store ptr @.str.14, ptr %5, align 8, !dbg !748
  br label %15, !dbg !749

15:                                               ; preds = %14, %2
  %16 = load ptr, ptr %5, align 8, !dbg !750
  store ptr %16, ptr %7, align 8, !dbg !752
  br label %17, !dbg !753

17:                                               ; preds = %38, %15
  %18 = load ptr, ptr %7, align 8, !dbg !754
  %19 = load i8, ptr %18, align 1, !dbg !756
  %20 = sext i8 %19 to i32, !dbg !756
  %21 = icmp sge i32 %20, 48, !dbg !757
  br i1 %21, label %22, label %27, !dbg !758

22:                                               ; preds = %17
  %23 = load ptr, ptr %7, align 8, !dbg !759
  %24 = load i8, ptr %23, align 1, !dbg !760
  %25 = sext i8 %24 to i32, !dbg !760
  %26 = icmp sle i32 %25, 57, !dbg !761
  br label %27

27:                                               ; preds = %22, %17
  %28 = phi i1 [ false, %17 ], [ %26, %22 ], !dbg !762
  br i1 %28, label %29, label %41, !dbg !763

29:                                               ; preds = %27
  %30 = load i64, ptr %6, align 8, !dbg !764
  %31 = mul i64 %30, 10, !dbg !765
  %32 = load ptr, ptr %7, align 8, !dbg !766
  %33 = load i8, ptr %32, align 1, !dbg !767
  %34 = sext i8 %33 to i32, !dbg !767
  %35 = sub nsw i32 %34, 48, !dbg !768
  %36 = sext i32 %35 to i64, !dbg !769
  %37 = add i64 %31, %36, !dbg !770
  store i64 %37, ptr %6, align 8, !dbg !771
  br label %38, !dbg !772

38:                                               ; preds = %29
  %39 = load ptr, ptr %7, align 8, !dbg !773
  %40 = getelementptr inbounds i8, ptr %39, i32 1, !dbg !773
  store ptr %40, ptr %7, align 8, !dbg !773
  br label %17, !dbg !774, !llvm.loop !775

41:                                               ; preds = %27
  %42 = load i64, ptr %6, align 8, !dbg !777
  %43 = icmp ult i64 %42, 1, !dbg !779
  br i1 %43, label %52, label %44, !dbg !780

44:                                               ; preds = %41
  %45 = load i64, ptr %6, align 8, !dbg !781
  %46 = icmp ugt i64 %45, 12, !dbg !782
  br i1 %46, label %52, label %47, !dbg !783

47:                                               ; preds = %44
  %48 = load ptr, ptr %7, align 8, !dbg !784
  %49 = load i8, ptr %48, align 1, !dbg !785
  %50 = sext i8 %49 to i32, !dbg !785
  %51 = icmp ne i32 %50, 0, !dbg !786
  br i1 %51, label %52, label %56, !dbg !787

52:                                               ; preds = %47, %44, %41
  %53 = load i8, ptr %4, align 1, !dbg !788
  %54 = sext i8 %53 to i32, !dbg !788
  %55 = load ptr, ptr %5, align 8, !dbg !790
  call void (ptr, ...) @msg(ptr noundef @.str.15, i32 noundef %54, ptr noundef %55), !dbg !791
  store i32 0, ptr %3, align 4, !dbg !792
  br label %59, !dbg !792

56:                                               ; preds = %47
  %57 = load i64, ptr %6, align 8, !dbg !793
  %58 = trunc i64 %57 to i32, !dbg !793
  store i32 %58, ptr %3, align 4, !dbg !794
  br label %59, !dbg !794

59:                                               ; preds = %56, %52
  %60 = load i32, ptr %3, align 4, !dbg !795
  ret i32 %60, !dbg !795
}

; Function Attrs: noinline nounwind optnone uwtable
define ptr @alloc_compressor(i32 noundef %0) #0 !dbg !796 {
  %2 = alloca i32, align 4
  %3 = alloca ptr, align 8
  store i32 %0, ptr %2, align 4
  call void @llvm.dbg.declare(metadata ptr %2, metadata !802, metadata !DIExpression()), !dbg !803
  call void @llvm.dbg.declare(metadata ptr %3, metadata !804, metadata !DIExpression()), !dbg !805
  %4 = load i32, ptr %2, align 4, !dbg !806
  %5 = call ptr @libdeflate_alloc_compressor(i32 noundef %4), !dbg !807
  store ptr %5, ptr %3, align 8, !dbg !808
  %6 = load ptr, ptr %3, align 8, !dbg !809
  %7 = icmp eq ptr %6, null, !dbg !811
  br i1 %7, label %8, label %10, !dbg !812

8:                                                ; preds = %1
  %9 = load i32, ptr %2, align 4, !dbg !813
  call void (ptr, ...) @msg_errno(ptr noundef @.str.16, i32 noundef %9), !dbg !815
  br label %10, !dbg !816

10:                                               ; preds = %8, %1
  %11 = load ptr, ptr %3, align 8, !dbg !817
  ret ptr %11, !dbg !818
}

declare ptr @libdeflate_alloc_compressor(i32 noundef) #6

; Function Attrs: noinline nounwind optnone uwtable
define ptr @alloc_decompressor() #0 !dbg !819 {
  %1 = alloca ptr, align 8
  call void @llvm.dbg.declare(metadata ptr %1, metadata !824, metadata !DIExpression()), !dbg !825
  %2 = call ptr @libdeflate_alloc_decompressor(), !dbg !826
  store ptr %2, ptr %1, align 8, !dbg !827
  %3 = load ptr, ptr %1, align 8, !dbg !828
  %4 = icmp eq ptr %3, null, !dbg !830
  br i1 %4, label %5, label %6, !dbg !831

5:                                                ; preds = %0
  call void (ptr, ...) @msg_errno(ptr noundef @.str.17), !dbg !832
  br label %6, !dbg !832

6:                                                ; preds = %5, %0
  %7 = load ptr, ptr %1, align 8, !dbg !833
  ret ptr %7, !dbg !834
}

declare ptr @libdeflate_alloc_decompressor() #6

declare i32 @vfprintf(ptr noundef, ptr noundef, ptr noundef) #6

; Function Attrs: nounwind
declare ptr @strerror(i32 noundef) #4

; Function Attrs: nounwind willreturn memory(read)
declare i64 @strlen(ptr noundef) #5

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #8

attributes #0 = { noinline nounwind optnone uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { nocallback nofree nosync nounwind willreturn }
attributes #3 = { nounwind allocsize(0) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { nounwind willreturn memory(read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { nounwind willreturn memory(none) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #8 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #9 = { nounwind willreturn memory(none) }
attributes #10 = { nounwind }
attributes #11 = { nounwind allocsize(0) }
attributes #12 = { nounwind willreturn memory(read) }

!llvm.dbg.cu = !{!36}
!llvm.module.flags = !{!114, !115, !116, !117, !118}
!llvm.ident = !{!119}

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
!36 = distinct !DICompileUnit(language: DW_LANG_C99, file: !37, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !38, globals: !47, splitDebugInlining: false, nameTableKind: None)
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
!119 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!120 = distinct !DISubprogram(name: "msg", scope: !2, file: !2, line: 78, type: !121, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !36, retainedNodes: !123)
!121 = !DISubroutineType(types: !122)
!122 = !{null, !112, null}
!123 = !{}
!124 = !DILocalVariable(name: "format", arg: 1, scope: !120, file: !2, line: 78, type: !112)
!125 = !DILocation(line: 78, column: 17, scope: !120)
!126 = !DILocalVariable(name: "va", scope: !120, file: !2, line: 80, type: !127)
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
!138 = !DILocation(line: 80, column: 10, scope: !120)
!139 = !DILocation(line: 82, column: 2, scope: !120)
!140 = !DILocation(line: 83, column: 9, scope: !120)
!141 = !DILocation(line: 83, column: 24, scope: !120)
!142 = !DILocation(line: 83, column: 2, scope: !120)
!143 = !DILocation(line: 84, column: 2, scope: !120)
!144 = !DILocation(line: 85, column: 1, scope: !120)
!145 = distinct !DISubprogram(name: "do_msg", scope: !2, file: !2, line: 62, type: !146, scopeLine: 63, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !36, retainedNodes: !123)
!146 = !DISubroutineType(types: !147)
!147 = !{null, !112, !148, !149}
!148 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!149 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !131, size: 64)
!150 = !DILocalVariable(name: "format", arg: 1, scope: !145, file: !2, line: 62, type: !112)
!151 = !DILocation(line: 62, column: 20, scope: !145)
!152 = !DILocalVariable(name: "with_errno", arg: 2, scope: !145, file: !2, line: 62, type: !148)
!153 = !DILocation(line: 62, column: 33, scope: !145)
!154 = !DILocalVariable(name: "va", arg: 3, scope: !145, file: !2, line: 62, type: !149)
!155 = !DILocation(line: 62, column: 53, scope: !145)
!156 = !DILocalVariable(name: "saved_errno", scope: !145, file: !2, line: 64, type: !157)
!157 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!158 = !DILocation(line: 64, column: 6, scope: !145)
!159 = !DILocation(line: 64, column: 20, scope: !145)
!160 = !DILocation(line: 66, column: 10, scope: !145)
!161 = !DILocation(line: 66, column: 29, scope: !145)
!162 = !DILocation(line: 66, column: 2, scope: !145)
!163 = !DILocation(line: 67, column: 11, scope: !145)
!164 = !DILocation(line: 67, column: 19, scope: !145)
!165 = !DILocation(line: 67, column: 27, scope: !145)
!166 = !DILocation(line: 67, column: 2, scope: !145)
!167 = !DILocation(line: 68, column: 6, scope: !168)
!168 = distinct !DILexicalBlock(scope: !145, file: !2, line: 68, column: 6)
!169 = !DILocation(line: 68, column: 6, scope: !145)
!170 = !DILocation(line: 69, column: 11, scope: !168)
!171 = !DILocation(line: 69, column: 38, scope: !168)
!172 = !DILocation(line: 69, column: 29, scope: !168)
!173 = !DILocation(line: 69, column: 3, scope: !168)
!174 = !DILocation(line: 71, column: 11, scope: !168)
!175 = !DILocation(line: 71, column: 3, scope: !168)
!176 = !DILocation(line: 73, column: 10, scope: !145)
!177 = !DILocation(line: 73, column: 2, scope: !145)
!178 = !DILocation(line: 73, column: 8, scope: !145)
!179 = !DILocation(line: 74, column: 1, scope: !145)
!180 = distinct !DISubprogram(name: "msg_errno", scope: !2, file: !2, line: 89, type: !121, scopeLine: 90, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !36, retainedNodes: !123)
!181 = !DILocalVariable(name: "format", arg: 1, scope: !180, file: !2, line: 89, type: !112)
!182 = !DILocation(line: 89, column: 23, scope: !180)
!183 = !DILocalVariable(name: "va", scope: !180, file: !2, line: 91, type: !127)
!184 = !DILocation(line: 91, column: 10, scope: !180)
!185 = !DILocation(line: 93, column: 2, scope: !180)
!186 = !DILocation(line: 94, column: 9, scope: !180)
!187 = !DILocation(line: 94, column: 23, scope: !180)
!188 = !DILocation(line: 94, column: 2, scope: !180)
!189 = !DILocation(line: 95, column: 2, scope: !180)
!190 = !DILocation(line: 96, column: 1, scope: !180)
!191 = distinct !DISubprogram(name: "xmalloc", scope: !2, file: !2, line: 100, type: !192, scopeLine: 101, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !36, retainedNodes: !123)
!192 = !DISubroutineType(types: !193)
!193 = !{!39, !194}
!194 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !195, line: 18, baseType: !46)
!195 = !DIFile(filename: "/usr/lib/llvm-18/lib/clang/18/include/__stddef_size_t.h", directory: "", checksumkind: CSK_MD5, checksum: "2c44e821a2b1951cde2eb0fb2e656867")
!196 = !DILocalVariable(name: "size", arg: 1, scope: !191, file: !2, line: 100, type: !194)
!197 = !DILocation(line: 100, column: 16, scope: !191)
!198 = !DILocalVariable(name: "p", scope: !191, file: !2, line: 102, type: !39)
!199 = !DILocation(line: 102, column: 8, scope: !191)
!200 = !DILocation(line: 102, column: 19, scope: !191)
!201 = !DILocation(line: 102, column: 12, scope: !191)
!202 = !DILocation(line: 103, column: 6, scope: !203)
!203 = distinct !DILexicalBlock(scope: !191, file: !2, line: 103, column: 6)
!204 = !DILocation(line: 103, column: 8, scope: !203)
!205 = !DILocation(line: 103, column: 16, scope: !203)
!206 = !DILocation(line: 103, column: 19, scope: !203)
!207 = !DILocation(line: 103, column: 24, scope: !203)
!208 = !DILocation(line: 103, column: 6, scope: !191)
!209 = !DILocation(line: 104, column: 7, scope: !203)
!210 = !DILocation(line: 104, column: 5, scope: !203)
!211 = !DILocation(line: 104, column: 3, scope: !203)
!212 = !DILocation(line: 105, column: 6, scope: !213)
!213 = distinct !DILexicalBlock(scope: !191, file: !2, line: 105, column: 6)
!214 = !DILocation(line: 105, column: 8, scope: !213)
!215 = !DILocation(line: 105, column: 6, scope: !191)
!216 = !DILocation(line: 106, column: 3, scope: !213)
!217 = !DILocation(line: 107, column: 9, scope: !191)
!218 = !DILocation(line: 107, column: 2, scope: !191)
!219 = distinct !DISubprogram(name: "timer_ticks", scope: !2, file: !2, line: 115, type: !220, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !36, retainedNodes: !123)
!220 = !DISubroutineType(types: !221)
!221 = !{!40}
!222 = !DILocalVariable(name: "tv", scope: !219, file: !2, line: 126, type: !223)
!223 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "timeval", file: !224, line: 8, size: 128, elements: !225)
!224 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/types/struct_timeval.h", directory: "", checksumkind: CSK_MD5, checksum: "9b45d950050c215f216850b27bd1e8f3")
!225 = !{!226, !229}
!226 = !DIDerivedType(tag: DW_TAG_member, name: "tv_sec", scope: !223, file: !224, line: 14, baseType: !227, size: 64)
!227 = !DIDerivedType(tag: DW_TAG_typedef, name: "__time_t", file: !45, line: 160, baseType: !228)
!228 = !DIBasicType(name: "long", size: 64, encoding: DW_ATE_signed)
!229 = !DIDerivedType(tag: DW_TAG_member, name: "tv_usec", scope: !223, file: !224, line: 15, baseType: !230, size: 64, offset: 64)
!230 = !DIDerivedType(tag: DW_TAG_typedef, name: "__suseconds_t", file: !45, line: 162, baseType: !228)
!231 = !DILocation(line: 126, column: 17, scope: !219)
!232 = !DILocation(line: 127, column: 2, scope: !219)
!233 = !DILocation(line: 128, column: 28, scope: !219)
!234 = !DILocation(line: 128, column: 18, scope: !219)
!235 = !DILocation(line: 128, column: 41, scope: !219)
!236 = !DILocation(line: 128, column: 36, scope: !219)
!237 = !DILocation(line: 128, column: 2, scope: !219)
!238 = distinct !DISubprogram(name: "timer_ticks_to_ms", scope: !2, file: !2, line: 152, type: !239, scopeLine: 153, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !36, retainedNodes: !123)
!239 = !DISubroutineType(types: !240)
!240 = !{!40, !40}
!241 = !DILocalVariable(name: "ticks", arg: 1, scope: !238, file: !2, line: 152, type: !40)
!242 = !DILocation(line: 152, column: 27, scope: !238)
!243 = !DILocation(line: 154, column: 9, scope: !238)
!244 = !DILocation(line: 154, column: 15, scope: !238)
!245 = !DILocation(line: 154, column: 24, scope: !238)
!246 = !DILocation(line: 154, column: 22, scope: !238)
!247 = !DILocation(line: 154, column: 2, scope: !238)
!248 = distinct !DISubprogram(name: "timer_frequency", scope: !2, file: !2, line: 136, type: !220, scopeLine: 137, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !36)
!249 = !DILocation(line: 145, column: 2, scope: !248)
!250 = distinct !DISubprogram(name: "timer_MB_per_s", scope: !2, file: !2, line: 160, type: !251, scopeLine: 161, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !36, retainedNodes: !123)
!251 = !DISubroutineType(types: !252)
!252 = !{!40, !40, !40}
!253 = !DILocalVariable(name: "bytes", arg: 1, scope: !250, file: !2, line: 160, type: !40)
!254 = !DILocation(line: 160, column: 24, scope: !250)
!255 = !DILocalVariable(name: "ticks", arg: 2, scope: !250, file: !2, line: 160, type: !40)
!256 = !DILocation(line: 160, column: 35, scope: !250)
!257 = !DILocation(line: 162, column: 9, scope: !250)
!258 = !DILocation(line: 162, column: 17, scope: !250)
!259 = !DILocation(line: 162, column: 15, scope: !250)
!260 = !DILocation(line: 162, column: 37, scope: !250)
!261 = !DILocation(line: 162, column: 35, scope: !250)
!262 = !DILocation(line: 162, column: 43, scope: !250)
!263 = !DILocation(line: 162, column: 2, scope: !250)
!264 = distinct !DISubprogram(name: "get_filename", scope: !2, file: !2, line: 173, type: !265, scopeLine: 174, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !36, retainedNodes: !123)
!265 = !DISubroutineType(types: !266)
!266 = !{!112, !112}
!267 = !DILocalVariable(name: "path", arg: 1, scope: !264, file: !2, line: 173, type: !112)
!268 = !DILocation(line: 173, column: 27, scope: !264)
!269 = !DILocalVariable(name: "slash", scope: !264, file: !2, line: 175, type: !112)
!270 = !DILocation(line: 175, column: 15, scope: !264)
!271 = !DILocation(line: 175, column: 32, scope: !264)
!272 = !DILocation(line: 175, column: 23, scope: !264)
!273 = !DILocation(line: 181, column: 6, scope: !274)
!274 = distinct !DILexicalBlock(scope: !264, file: !2, line: 181, column: 6)
!275 = !DILocation(line: 181, column: 12, scope: !274)
!276 = !DILocation(line: 181, column: 6, scope: !264)
!277 = !DILocation(line: 182, column: 10, scope: !274)
!278 = !DILocation(line: 182, column: 16, scope: !274)
!279 = !DILocation(line: 182, column: 3, scope: !274)
!280 = !DILocation(line: 183, column: 9, scope: !264)
!281 = !DILocation(line: 183, column: 2, scope: !264)
!282 = !DILocation(line: 184, column: 1, scope: !264)
!283 = distinct !DISubprogram(name: "xopen_for_read", scope: !2, file: !2, line: 205, type: !284, scopeLine: 206, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !36, retainedNodes: !123)
!284 = !DISubroutineType(types: !285)
!285 = !{!157, !112, !148, !286}
!286 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !287, size: 64)
!287 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "file_stream", file: !288, line: 130, size: 384, elements: !289)
!288 = !DIFile(filename: "programs/prog_util.h", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-_sqju4vp/src", checksumkind: CSK_MD5, checksum: "6cf6e164bb979d17a4e9e050067e3467")
!289 = !{!290, !291, !293, !294, !295, !296}
!290 = !DIDerivedType(tag: DW_TAG_member, name: "fd", scope: !287, file: !288, line: 131, baseType: !157, size: 32)
!291 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !287, file: !288, line: 132, baseType: !292, size: 64, offset: 64)
!292 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!293 = !DIDerivedType(tag: DW_TAG_member, name: "is_standard_stream", scope: !287, file: !288, line: 133, baseType: !148, size: 8, offset: 128)
!294 = !DIDerivedType(tag: DW_TAG_member, name: "mmap_token", scope: !287, file: !288, line: 134, baseType: !39, size: 64, offset: 192)
!295 = !DIDerivedType(tag: DW_TAG_member, name: "mmap_mem", scope: !287, file: !288, line: 135, baseType: !39, size: 64, offset: 256)
!296 = !DIDerivedType(tag: DW_TAG_member, name: "mmap_size", scope: !287, file: !288, line: 136, baseType: !194, size: 64, offset: 320)
!297 = !DILocalVariable(name: "path", arg: 1, scope: !283, file: !2, line: 205, type: !112)
!298 = !DILocation(line: 205, column: 29, scope: !283)
!299 = !DILocalVariable(name: "symlink_ok", arg: 2, scope: !283, file: !2, line: 205, type: !148)
!300 = !DILocation(line: 205, column: 40, scope: !283)
!301 = !DILocalVariable(name: "strm", arg: 3, scope: !283, file: !2, line: 205, type: !286)
!302 = !DILocation(line: 205, column: 72, scope: !283)
!303 = !DILocation(line: 207, column: 2, scope: !283)
!304 = !DILocation(line: 207, column: 8, scope: !283)
!305 = !DILocation(line: 207, column: 17, scope: !283)
!306 = !DILocation(line: 209, column: 6, scope: !307)
!307 = distinct !DILexicalBlock(scope: !283, file: !2, line: 209, column: 6)
!308 = !DILocation(line: 209, column: 11, scope: !307)
!309 = !DILocation(line: 209, column: 6, scope: !283)
!310 = !DILocation(line: 210, column: 3, scope: !311)
!311 = distinct !DILexicalBlock(scope: !307, file: !2, line: 209, column: 20)
!312 = !DILocation(line: 210, column: 9, scope: !311)
!313 = !DILocation(line: 210, column: 28, scope: !311)
!314 = !DILocation(line: 211, column: 3, scope: !311)
!315 = !DILocation(line: 211, column: 9, scope: !311)
!316 = !DILocation(line: 211, column: 14, scope: !311)
!317 = !DILocation(line: 212, column: 3, scope: !311)
!318 = !DILocation(line: 212, column: 9, scope: !311)
!319 = !DILocation(line: 212, column: 12, scope: !311)
!320 = !DILocation(line: 216, column: 3, scope: !311)
!321 = !DILocation(line: 219, column: 2, scope: !283)
!322 = !DILocation(line: 219, column: 8, scope: !283)
!323 = !DILocation(line: 219, column: 27, scope: !283)
!324 = !DILocation(line: 221, column: 26, scope: !283)
!325 = !DILocation(line: 221, column: 15, scope: !283)
!326 = !DILocation(line: 221, column: 2, scope: !283)
!327 = !DILocation(line: 221, column: 8, scope: !283)
!328 = !DILocation(line: 221, column: 13, scope: !283)
!329 = !DILocation(line: 222, column: 6, scope: !330)
!330 = distinct !DILexicalBlock(scope: !283, file: !2, line: 222, column: 6)
!331 = !DILocation(line: 222, column: 12, scope: !330)
!332 = !DILocation(line: 222, column: 17, scope: !330)
!333 = !DILocation(line: 222, column: 6, scope: !283)
!334 = !DILocation(line: 223, column: 3, scope: !330)
!335 = !DILocation(line: 225, column: 19, scope: !283)
!336 = !DILocation(line: 226, column: 6, scope: !283)
!337 = !DILocation(line: 225, column: 69, scope: !283)
!338 = !DILocation(line: 226, column: 35, scope: !283)
!339 = !DILocation(line: 225, column: 13, scope: !283)
!340 = !DILocation(line: 225, column: 2, scope: !283)
!341 = !DILocation(line: 225, column: 8, scope: !283)
!342 = !DILocation(line: 225, column: 11, scope: !283)
!343 = !DILocation(line: 227, column: 6, scope: !344)
!344 = distinct !DILexicalBlock(scope: !283, file: !2, line: 227, column: 6)
!345 = !DILocation(line: 227, column: 12, scope: !344)
!346 = !DILocation(line: 227, column: 15, scope: !344)
!347 = !DILocation(line: 227, column: 6, scope: !283)
!348 = !DILocation(line: 228, column: 45, scope: !349)
!349 = distinct !DILexicalBlock(scope: !344, file: !2, line: 227, column: 20)
!350 = !DILocation(line: 228, column: 51, scope: !349)
!351 = !DILocation(line: 228, column: 3, scope: !349)
!352 = !DILocation(line: 229, column: 8, scope: !349)
!353 = !DILocation(line: 229, column: 14, scope: !349)
!354 = !DILocation(line: 229, column: 3, scope: !349)
!355 = !DILocation(line: 230, column: 3, scope: !349)
!356 = !DILocation(line: 237, column: 2, scope: !283)
!357 = !DILocation(line: 238, column: 1, scope: !283)
!358 = distinct !DISubprogram(name: "quote_path", scope: !2, file: !2, line: 188, type: !359, scopeLine: 189, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !36, retainedNodes: !123)
!359 = !DISubroutineType(types: !360)
!360 = !{!292, !112}
!361 = !DILocalVariable(name: "path", arg: 1, scope: !358, file: !2, line: 188, type: !112)
!362 = !DILocation(line: 188, column: 25, scope: !358)
!363 = !DILocalVariable(name: "len", scope: !358, file: !2, line: 190, type: !194)
!364 = !DILocation(line: 190, column: 9, scope: !358)
!365 = !DILocation(line: 190, column: 23, scope: !358)
!366 = !DILocation(line: 190, column: 15, scope: !358)
!367 = !DILocalVariable(name: "result", scope: !358, file: !2, line: 191, type: !292)
!368 = !DILocation(line: 191, column: 9, scope: !358)
!369 = !DILocation(line: 193, column: 24, scope: !358)
!370 = !DILocation(line: 193, column: 22, scope: !358)
!371 = !DILocation(line: 193, column: 28, scope: !358)
!372 = !DILocation(line: 193, column: 32, scope: !358)
!373 = !DILocation(line: 193, column: 37, scope: !358)
!374 = !DILocation(line: 193, column: 11, scope: !358)
!375 = !DILocation(line: 193, column: 9, scope: !358)
!376 = !DILocation(line: 194, column: 6, scope: !377)
!377 = distinct !DILexicalBlock(scope: !358, file: !2, line: 194, column: 6)
!378 = !DILocation(line: 194, column: 13, scope: !377)
!379 = !DILocation(line: 194, column: 6, scope: !358)
!380 = !DILocation(line: 195, column: 3, scope: !377)
!381 = !DILocation(line: 196, column: 2, scope: !358)
!382 = !DILocation(line: 196, column: 12, scope: !358)
!383 = !DILocation(line: 197, column: 11, scope: !358)
!384 = !DILocation(line: 197, column: 22, scope: !358)
!385 = !DILocation(line: 197, column: 28, scope: !358)
!386 = !DILocation(line: 197, column: 2, scope: !358)
!387 = !DILocation(line: 198, column: 2, scope: !358)
!388 = !DILocation(line: 198, column: 13, scope: !358)
!389 = !DILocation(line: 198, column: 11, scope: !358)
!390 = !DILocation(line: 198, column: 18, scope: !358)
!391 = !DILocation(line: 199, column: 2, scope: !358)
!392 = !DILocation(line: 199, column: 13, scope: !358)
!393 = !DILocation(line: 199, column: 11, scope: !358)
!394 = !DILocation(line: 199, column: 17, scope: !358)
!395 = !DILocation(line: 199, column: 22, scope: !358)
!396 = !DILocation(line: 200, column: 9, scope: !358)
!397 = !DILocation(line: 200, column: 2, scope: !358)
!398 = !DILocation(line: 201, column: 1, scope: !358)
!399 = distinct !DISubprogram(name: "xopen_for_write", scope: !2, file: !2, line: 242, type: !284, scopeLine: 243, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !36, retainedNodes: !123)
!400 = !DILocalVariable(name: "path", arg: 1, scope: !399, file: !2, line: 242, type: !112)
!401 = !DILocation(line: 242, column: 30, scope: !399)
!402 = !DILocalVariable(name: "overwrite", arg: 2, scope: !399, file: !2, line: 242, type: !148)
!403 = !DILocation(line: 242, column: 41, scope: !399)
!404 = !DILocalVariable(name: "strm", arg: 3, scope: !399, file: !2, line: 242, type: !286)
!405 = !DILocation(line: 242, column: 72, scope: !399)
!406 = !DILocalVariable(name: "ret", scope: !399, file: !2, line: 244, type: !157)
!407 = !DILocation(line: 244, column: 6, scope: !399)
!408 = !DILocation(line: 246, column: 2, scope: !399)
!409 = !DILocation(line: 246, column: 8, scope: !399)
!410 = !DILocation(line: 246, column: 17, scope: !399)
!411 = !DILocation(line: 248, column: 6, scope: !412)
!412 = distinct !DILexicalBlock(scope: !399, file: !2, line: 248, column: 6)
!413 = !DILocation(line: 248, column: 11, scope: !412)
!414 = !DILocation(line: 248, column: 6, scope: !399)
!415 = !DILocation(line: 249, column: 3, scope: !416)
!416 = distinct !DILexicalBlock(scope: !412, file: !2, line: 248, column: 20)
!417 = !DILocation(line: 249, column: 9, scope: !416)
!418 = !DILocation(line: 249, column: 28, scope: !416)
!419 = !DILocation(line: 250, column: 3, scope: !416)
!420 = !DILocation(line: 250, column: 9, scope: !416)
!421 = !DILocation(line: 250, column: 14, scope: !416)
!422 = !DILocation(line: 251, column: 3, scope: !416)
!423 = !DILocation(line: 251, column: 9, scope: !416)
!424 = !DILocation(line: 251, column: 12, scope: !416)
!425 = !DILocation(line: 255, column: 3, scope: !416)
!426 = !DILocation(line: 258, column: 2, scope: !399)
!427 = !DILocation(line: 258, column: 8, scope: !399)
!428 = !DILocation(line: 258, column: 27, scope: !399)
!429 = !DILocation(line: 260, column: 26, scope: !399)
!430 = !DILocation(line: 260, column: 15, scope: !399)
!431 = !DILocation(line: 260, column: 2, scope: !399)
!432 = !DILocation(line: 260, column: 8, scope: !399)
!433 = !DILocation(line: 260, column: 13, scope: !399)
!434 = !DILocation(line: 261, column: 6, scope: !435)
!435 = distinct !DILexicalBlock(scope: !399, file: !2, line: 261, column: 6)
!436 = !DILocation(line: 261, column: 12, scope: !435)
!437 = !DILocation(line: 261, column: 17, scope: !435)
!438 = !DILocation(line: 261, column: 6, scope: !399)
!439 = !DILocation(line: 262, column: 3, scope: !435)
!440 = !DILocation(line: 261, column: 20, scope: !435)
!441 = !DILabel(scope: !399, name: "retry", file: !2, line: 263)
!442 = !DILocation(line: 263, column: 1, scope: !399)
!443 = !DILocation(line: 264, column: 19, scope: !399)
!444 = !DILocation(line: 264, column: 13, scope: !399)
!445 = !DILocation(line: 264, column: 2, scope: !399)
!446 = !DILocation(line: 264, column: 8, scope: !399)
!447 = !DILocation(line: 264, column: 11, scope: !399)
!448 = !DILocation(line: 266, column: 6, scope: !449)
!449 = distinct !DILexicalBlock(scope: !399, file: !2, line: 266, column: 6)
!450 = !DILocation(line: 266, column: 12, scope: !449)
!451 = !DILocation(line: 266, column: 15, scope: !449)
!452 = !DILocation(line: 266, column: 6, scope: !399)
!453 = !DILocation(line: 267, column: 7, scope: !454)
!454 = distinct !DILexicalBlock(scope: !455, file: !2, line: 267, column: 7)
!455 = distinct !DILexicalBlock(scope: !449, file: !2, line: 266, column: 20)
!456 = !DILocation(line: 267, column: 13, scope: !454)
!457 = !DILocation(line: 267, column: 7, scope: !455)
!458 = !DILocation(line: 268, column: 46, scope: !459)
!459 = distinct !DILexicalBlock(scope: !454, file: !2, line: 267, column: 24)
!460 = !DILocation(line: 268, column: 52, scope: !459)
!461 = !DILocation(line: 268, column: 4, scope: !459)
!462 = !DILocation(line: 269, column: 4, scope: !459)
!463 = !DILocation(line: 271, column: 8, scope: !464)
!464 = distinct !DILexicalBlock(scope: !455, file: !2, line: 271, column: 7)
!465 = !DILocation(line: 271, column: 7, scope: !455)
!466 = !DILocation(line: 272, column: 9, scope: !467)
!467 = distinct !DILexicalBlock(scope: !468, file: !2, line: 272, column: 8)
!468 = distinct !DILexicalBlock(scope: !464, file: !2, line: 271, column: 19)
!469 = !DILocation(line: 272, column: 31, scope: !467)
!470 = !DILocation(line: 272, column: 35, scope: !467)
!471 = !DILocation(line: 272, column: 8, scope: !468)
!472 = !DILocation(line: 274, column: 9, scope: !473)
!473 = distinct !DILexicalBlock(scope: !467, file: !2, line: 272, column: 57)
!474 = !DILocation(line: 274, column: 15, scope: !473)
!475 = !DILocation(line: 273, column: 5, scope: !473)
!476 = !DILocation(line: 275, column: 9, scope: !473)
!477 = !DILocation(line: 276, column: 5, scope: !473)
!478 = !DILocation(line: 278, column: 12, scope: !468)
!479 = !DILocation(line: 280, column: 5, scope: !468)
!480 = !DILocation(line: 280, column: 30, scope: !468)
!481 = !DILocation(line: 280, column: 36, scope: !468)
!482 = !DILocation(line: 278, column: 4, scope: !468)
!483 = !DILocation(line: 281, column: 8, scope: !484)
!484 = distinct !DILexicalBlock(scope: !468, file: !2, line: 281, column: 8)
!485 = !DILocation(line: 281, column: 18, scope: !484)
!486 = !DILocation(line: 281, column: 8, scope: !468)
!487 = !DILocation(line: 282, column: 5, scope: !488)
!488 = distinct !DILexicalBlock(scope: !484, file: !2, line: 281, column: 26)
!489 = !DILocation(line: 283, column: 5, scope: !488)
!490 = !DILocation(line: 285, column: 3, scope: !468)
!491 = !DILocation(line: 286, column: 15, scope: !492)
!492 = distinct !DILexicalBlock(scope: !455, file: !2, line: 286, column: 7)
!493 = !DILocation(line: 286, column: 7, scope: !492)
!494 = !DILocation(line: 286, column: 21, scope: !492)
!495 = !DILocation(line: 286, column: 7, scope: !455)
!496 = !DILocation(line: 287, column: 38, scope: !497)
!497 = distinct !DILexicalBlock(scope: !492, file: !2, line: 286, column: 27)
!498 = !DILocation(line: 287, column: 44, scope: !497)
!499 = !DILocation(line: 287, column: 4, scope: !497)
!500 = !DILocation(line: 288, column: 4, scope: !497)
!501 = !DILocation(line: 290, column: 3, scope: !455)
!502 = !DILocation(line: 293, column: 2, scope: !399)
!503 = !DILabel(scope: !399, name: "err", file: !2, line: 295)
!504 = !DILocation(line: 295, column: 1, scope: !399)
!505 = !DILocation(line: 296, column: 7, scope: !399)
!506 = !DILocation(line: 296, column: 13, scope: !399)
!507 = !DILocation(line: 296, column: 2, scope: !399)
!508 = !DILocation(line: 297, column: 9, scope: !399)
!509 = !DILocation(line: 297, column: 2, scope: !399)
!510 = !DILocation(line: 298, column: 1, scope: !399)
!511 = distinct !DISubprogram(name: "map_file_contents", scope: !2, file: !2, line: 302, type: !512, scopeLine: 303, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !36, retainedNodes: !123)
!512 = !DISubroutineType(types: !513)
!513 = !{!157, !286, !40}
!514 = !DILocalVariable(name: "strm", arg: 1, scope: !511, file: !2, line: 302, type: !286)
!515 = !DILocation(line: 302, column: 39, scope: !511)
!516 = !DILocalVariable(name: "size", arg: 2, scope: !511, file: !2, line: 302, type: !40)
!517 = !DILocation(line: 302, column: 49, scope: !511)
!518 = !DILocation(line: 304, column: 6, scope: !519)
!519 = distinct !DILexicalBlock(scope: !511, file: !2, line: 304, column: 6)
!520 = !DILocation(line: 304, column: 11, scope: !519)
!521 = !DILocation(line: 304, column: 6, scope: !511)
!522 = !DILocation(line: 305, column: 3, scope: !523)
!523 = distinct !DILexicalBlock(scope: !519, file: !2, line: 304, column: 17)
!524 = !DILocation(line: 305, column: 9, scope: !523)
!525 = !DILocation(line: 305, column: 19, scope: !523)
!526 = !DILocation(line: 306, column: 3, scope: !523)
!527 = !DILocation(line: 309, column: 6, scope: !528)
!528 = distinct !DILexicalBlock(scope: !511, file: !2, line: 309, column: 6)
!529 = !DILocation(line: 309, column: 11, scope: !528)
!530 = !DILocation(line: 309, column: 6, scope: !511)
!531 = !DILocation(line: 311, column: 7, scope: !532)
!532 = distinct !DILexicalBlock(scope: !528, file: !2, line: 309, column: 23)
!533 = !DILocation(line: 311, column: 13, scope: !532)
!534 = !DILocation(line: 310, column: 3, scope: !532)
!535 = !DILocation(line: 312, column: 3, scope: !532)
!536 = !DILocation(line: 333, column: 30, scope: !511)
!537 = !DILocation(line: 333, column: 59, scope: !511)
!538 = !DILocation(line: 333, column: 65, scope: !511)
!539 = !DILocation(line: 333, column: 19, scope: !511)
!540 = !DILocation(line: 333, column: 2, scope: !511)
!541 = !DILocation(line: 333, column: 8, scope: !511)
!542 = !DILocation(line: 333, column: 17, scope: !511)
!543 = !DILocation(line: 334, column: 6, scope: !544)
!544 = distinct !DILexicalBlock(scope: !511, file: !2, line: 334, column: 6)
!545 = !DILocation(line: 334, column: 12, scope: !544)
!546 = !DILocation(line: 334, column: 21, scope: !544)
!547 = !DILocation(line: 334, column: 6, scope: !511)
!548 = !DILocation(line: 335, column: 3, scope: !549)
!549 = distinct !DILexicalBlock(scope: !544, file: !2, line: 334, column: 36)
!550 = !DILocation(line: 335, column: 9, scope: !549)
!551 = !DILocation(line: 335, column: 18, scope: !549)
!552 = !DILocation(line: 336, column: 7, scope: !553)
!553 = distinct !DILexicalBlock(scope: !549, file: !2, line: 336, column: 7)
!554 = !DILocation(line: 336, column: 13, scope: !553)
!555 = !DILocation(line: 336, column: 7, scope: !549)
!556 = !DILocation(line: 338, column: 19, scope: !557)
!557 = distinct !DILexicalBlock(scope: !553, file: !2, line: 336, column: 24)
!558 = !DILocation(line: 338, column: 25, scope: !557)
!559 = !DILocation(line: 337, column: 4, scope: !557)
!560 = !DILocation(line: 339, column: 3, scope: !557)
!561 = !DILocation(line: 341, column: 7, scope: !562)
!562 = distinct !DILexicalBlock(scope: !553, file: !2, line: 339, column: 10)
!563 = !DILocation(line: 341, column: 13, scope: !562)
!564 = !DILocation(line: 340, column: 4, scope: !562)
!565 = !DILocation(line: 343, column: 3, scope: !549)
!566 = !DILocation(line: 351, column: 20, scope: !511)
!567 = !DILocation(line: 351, column: 2, scope: !511)
!568 = !DILocation(line: 351, column: 8, scope: !511)
!569 = !DILocation(line: 351, column: 18, scope: !511)
!570 = !DILocation(line: 352, column: 2, scope: !511)
!571 = !DILocation(line: 353, column: 1, scope: !511)
!572 = distinct !DISubprogram(name: "xread", scope: !2, file: !2, line: 360, type: !573, scopeLine: 361, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !36, retainedNodes: !123)
!573 = !DISubroutineType(types: !574)
!574 = !{!575, !286, !39, !194}
!575 = !DIDerivedType(tag: DW_TAG_typedef, name: "ssize_t", file: !576, line: 78, baseType: !577)
!576 = !DIFile(filename: "/usr/include/stdio.h", directory: "", checksumkind: CSK_MD5, checksum: "1e435c46987a169d9f9186f63a512303")
!577 = !DIDerivedType(tag: DW_TAG_typedef, name: "__ssize_t", file: !45, line: 194, baseType: !228)
!578 = !DILocalVariable(name: "strm", arg: 1, scope: !572, file: !2, line: 360, type: !286)
!579 = !DILocation(line: 360, column: 27, scope: !572)
!580 = !DILocalVariable(name: "buf", arg: 2, scope: !572, file: !2, line: 360, type: !39)
!581 = !DILocation(line: 360, column: 39, scope: !572)
!582 = !DILocalVariable(name: "count", arg: 3, scope: !572, file: !2, line: 360, type: !194)
!583 = !DILocation(line: 360, column: 51, scope: !572)
!584 = !DILocalVariable(name: "p", scope: !572, file: !2, line: 362, type: !292)
!585 = !DILocation(line: 362, column: 8, scope: !572)
!586 = !DILocation(line: 362, column: 12, scope: !572)
!587 = !DILocalVariable(name: "orig_count", scope: !572, file: !2, line: 363, type: !194)
!588 = !DILocation(line: 363, column: 9, scope: !572)
!589 = !DILocation(line: 363, column: 22, scope: !572)
!590 = !DILocation(line: 365, column: 2, scope: !572)
!591 = !DILocation(line: 365, column: 9, scope: !572)
!592 = !DILocation(line: 365, column: 15, scope: !572)
!593 = !DILocalVariable(name: "res", scope: !594, file: !2, line: 366, type: !575)
!594 = distinct !DILexicalBlock(scope: !572, file: !2, line: 365, column: 21)
!595 = !DILocation(line: 366, column: 11, scope: !594)
!596 = !DILocation(line: 366, column: 22, scope: !594)
!597 = !DILocation(line: 366, column: 28, scope: !594)
!598 = !DILocation(line: 366, column: 32, scope: !594)
!599 = !DILocation(line: 366, column: 35, scope: !594)
!600 = !DILocation(line: 366, column: 17, scope: !594)
!601 = !DILocation(line: 367, column: 7, scope: !602)
!602 = distinct !DILexicalBlock(scope: !594, file: !2, line: 367, column: 7)
!603 = !DILocation(line: 367, column: 11, scope: !602)
!604 = !DILocation(line: 367, column: 7, scope: !594)
!605 = !DILocation(line: 368, column: 4, scope: !602)
!606 = !DILocation(line: 369, column: 7, scope: !607)
!607 = distinct !DILexicalBlock(scope: !594, file: !2, line: 369, column: 7)
!608 = !DILocation(line: 369, column: 11, scope: !607)
!609 = !DILocation(line: 369, column: 7, scope: !594)
!610 = !DILocation(line: 370, column: 8, scope: !611)
!611 = distinct !DILexicalBlock(scope: !612, file: !2, line: 370, column: 8)
!612 = distinct !DILexicalBlock(scope: !607, file: !2, line: 369, column: 16)
!613 = !DILocation(line: 370, column: 14, scope: !611)
!614 = !DILocation(line: 370, column: 24, scope: !611)
!615 = !DILocation(line: 370, column: 27, scope: !611)
!616 = !DILocation(line: 370, column: 33, scope: !611)
!617 = !DILocation(line: 370, column: 8, scope: !612)
!618 = !DILocation(line: 371, column: 5, scope: !611)
!619 = distinct !{!619, !590, !620}
!620 = !DILocation(line: 377, column: 2, scope: !572)
!621 = !DILocation(line: 372, column: 40, scope: !612)
!622 = !DILocation(line: 372, column: 46, scope: !612)
!623 = !DILocation(line: 372, column: 4, scope: !612)
!624 = !DILocation(line: 373, column: 4, scope: !612)
!625 = !DILocation(line: 375, column: 8, scope: !594)
!626 = !DILocation(line: 375, column: 5, scope: !594)
!627 = !DILocation(line: 376, column: 12, scope: !594)
!628 = !DILocation(line: 376, column: 9, scope: !594)
!629 = !DILocation(line: 378, column: 9, scope: !572)
!630 = !DILocation(line: 378, column: 22, scope: !572)
!631 = !DILocation(line: 378, column: 20, scope: !572)
!632 = !DILocation(line: 378, column: 2, scope: !572)
!633 = !DILocation(line: 379, column: 1, scope: !572)
!634 = distinct !DISubprogram(name: "full_write", scope: !2, file: !2, line: 383, type: !635, scopeLine: 384, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !36, retainedNodes: !123)
!635 = !DISubroutineType(types: !636)
!636 = !{!157, !286, !637, !194}
!637 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !638, size: 64)
!638 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!639 = !DILocalVariable(name: "strm", arg: 1, scope: !634, file: !2, line: 383, type: !286)
!640 = !DILocation(line: 383, column: 32, scope: !634)
!641 = !DILocalVariable(name: "buf", arg: 2, scope: !634, file: !2, line: 383, type: !637)
!642 = !DILocation(line: 383, column: 50, scope: !634)
!643 = !DILocalVariable(name: "count", arg: 3, scope: !634, file: !2, line: 383, type: !194)
!644 = !DILocation(line: 383, column: 62, scope: !634)
!645 = !DILocalVariable(name: "p", scope: !634, file: !2, line: 385, type: !112)
!646 = !DILocation(line: 385, column: 14, scope: !634)
!647 = !DILocation(line: 385, column: 18, scope: !634)
!648 = !DILocation(line: 387, column: 2, scope: !634)
!649 = !DILocation(line: 387, column: 9, scope: !634)
!650 = !DILocation(line: 387, column: 15, scope: !634)
!651 = !DILocalVariable(name: "res", scope: !652, file: !2, line: 388, type: !575)
!652 = distinct !DILexicalBlock(scope: !634, file: !2, line: 387, column: 21)
!653 = !DILocation(line: 388, column: 11, scope: !652)
!654 = !DILocation(line: 388, column: 23, scope: !652)
!655 = !DILocation(line: 388, column: 29, scope: !652)
!656 = !DILocation(line: 388, column: 33, scope: !652)
!657 = !DILocation(line: 388, column: 36, scope: !652)
!658 = !DILocation(line: 388, column: 17, scope: !652)
!659 = !DILocation(line: 389, column: 7, scope: !660)
!660 = distinct !DILexicalBlock(scope: !652, file: !2, line: 389, column: 7)
!661 = !DILocation(line: 389, column: 11, scope: !660)
!662 = !DILocation(line: 389, column: 7, scope: !652)
!663 = !DILocation(line: 390, column: 38, scope: !664)
!664 = distinct !DILexicalBlock(scope: !660, file: !2, line: 389, column: 17)
!665 = !DILocation(line: 390, column: 44, scope: !664)
!666 = !DILocation(line: 390, column: 4, scope: !664)
!667 = !DILocation(line: 391, column: 4, scope: !664)
!668 = !DILocation(line: 393, column: 8, scope: !652)
!669 = !DILocation(line: 393, column: 5, scope: !652)
!670 = !DILocation(line: 394, column: 12, scope: !652)
!671 = !DILocation(line: 394, column: 9, scope: !652)
!672 = distinct !{!672, !648, !673}
!673 = !DILocation(line: 395, column: 2, scope: !634)
!674 = !DILocation(line: 396, column: 2, scope: !634)
!675 = !DILocation(line: 397, column: 1, scope: !634)
!676 = distinct !DISubprogram(name: "xclose", scope: !2, file: !2, line: 401, type: !677, scopeLine: 402, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !36, retainedNodes: !123)
!677 = !DISubroutineType(types: !678)
!678 = !{!157, !286}
!679 = !DILocalVariable(name: "strm", arg: 1, scope: !676, file: !2, line: 401, type: !286)
!680 = !DILocation(line: 401, column: 28, scope: !676)
!681 = !DILocalVariable(name: "ret", scope: !676, file: !2, line: 403, type: !157)
!682 = !DILocation(line: 403, column: 6, scope: !676)
!683 = !DILocation(line: 404, column: 6, scope: !684)
!684 = distinct !DILexicalBlock(scope: !676, file: !2, line: 404, column: 6)
!685 = !DILocation(line: 404, column: 12, scope: !684)
!686 = !DILocation(line: 404, column: 15, scope: !684)
!687 = !DILocation(line: 404, column: 20, scope: !684)
!688 = !DILocation(line: 404, column: 24, scope: !684)
!689 = !DILocation(line: 404, column: 30, scope: !684)
!690 = !DILocation(line: 404, column: 6, scope: !676)
!691 = !DILocation(line: 405, column: 13, scope: !692)
!692 = distinct !DILexicalBlock(scope: !693, file: !2, line: 405, column: 7)
!693 = distinct !DILexicalBlock(scope: !684, file: !2, line: 404, column: 50)
!694 = !DILocation(line: 405, column: 19, scope: !692)
!695 = !DILocation(line: 405, column: 7, scope: !692)
!696 = !DILocation(line: 405, column: 23, scope: !692)
!697 = !DILocation(line: 405, column: 7, scope: !693)
!698 = !DILocation(line: 406, column: 35, scope: !699)
!699 = distinct !DILexicalBlock(scope: !692, file: !2, line: 405, column: 29)
!700 = !DILocation(line: 406, column: 41, scope: !699)
!701 = !DILocation(line: 406, column: 4, scope: !699)
!702 = !DILocation(line: 407, column: 8, scope: !699)
!703 = !DILocation(line: 408, column: 3, scope: !699)
!704 = !DILocation(line: 409, column: 8, scope: !693)
!705 = !DILocation(line: 409, column: 14, scope: !693)
!706 = !DILocation(line: 409, column: 3, scope: !693)
!707 = !DILocation(line: 411, column: 7, scope: !708)
!708 = distinct !DILexicalBlock(scope: !693, file: !2, line: 411, column: 7)
!709 = !DILocation(line: 411, column: 13, scope: !708)
!710 = !DILocation(line: 411, column: 22, scope: !708)
!711 = !DILocation(line: 411, column: 7, scope: !693)
!712 = !DILocation(line: 416, column: 11, scope: !713)
!713 = distinct !DILexicalBlock(scope: !708, file: !2, line: 411, column: 31)
!714 = !DILocation(line: 416, column: 17, scope: !713)
!715 = !DILocation(line: 416, column: 27, scope: !713)
!716 = !DILocation(line: 416, column: 33, scope: !713)
!717 = !DILocation(line: 416, column: 4, scope: !713)
!718 = !DILocation(line: 418, column: 4, scope: !713)
!719 = !DILocation(line: 418, column: 10, scope: !713)
!720 = !DILocation(line: 418, column: 19, scope: !713)
!721 = !DILocation(line: 419, column: 3, scope: !713)
!722 = !DILocation(line: 420, column: 2, scope: !693)
!723 = !DILocation(line: 421, column: 2, scope: !676)
!724 = !DILocation(line: 421, column: 8, scope: !676)
!725 = !DILocation(line: 421, column: 11, scope: !676)
!726 = !DILocation(line: 422, column: 2, scope: !676)
!727 = !DILocation(line: 422, column: 8, scope: !676)
!728 = !DILocation(line: 422, column: 13, scope: !676)
!729 = !DILocation(line: 423, column: 9, scope: !676)
!730 = !DILocation(line: 423, column: 2, scope: !676)
!731 = distinct !DISubprogram(name: "parse_compression_level", scope: !2, file: !2, line: 431, type: !732, scopeLine: 432, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !36, retainedNodes: !123)
!732 = !DISubroutineType(types: !733)
!733 = !{!157, !4, !112}
!734 = !DILocalVariable(name: "opt_char", arg: 1, scope: !731, file: !2, line: 431, type: !4)
!735 = !DILocation(line: 431, column: 31, scope: !731)
!736 = !DILocalVariable(name: "arg", arg: 2, scope: !731, file: !2, line: 431, type: !112)
!737 = !DILocation(line: 431, column: 54, scope: !731)
!738 = !DILocalVariable(name: "level", scope: !731, file: !2, line: 433, type: !46)
!739 = !DILocation(line: 433, column: 16, scope: !731)
!740 = !DILocation(line: 433, column: 24, scope: !731)
!741 = !DILocation(line: 433, column: 33, scope: !731)
!742 = !DILocalVariable(name: "p", scope: !731, file: !2, line: 434, type: !112)
!743 = !DILocation(line: 434, column: 15, scope: !731)
!744 = !DILocation(line: 436, column: 6, scope: !745)
!745 = distinct !DILexicalBlock(scope: !731, file: !2, line: 436, column: 6)
!746 = !DILocation(line: 436, column: 10, scope: !745)
!747 = !DILocation(line: 436, column: 6, scope: !731)
!748 = !DILocation(line: 437, column: 7, scope: !745)
!749 = !DILocation(line: 437, column: 3, scope: !745)
!750 = !DILocation(line: 439, column: 11, scope: !751)
!751 = distinct !DILexicalBlock(scope: !731, file: !2, line: 439, column: 2)
!752 = !DILocation(line: 439, column: 9, scope: !751)
!753 = !DILocation(line: 439, column: 7, scope: !751)
!754 = !DILocation(line: 439, column: 17, scope: !755)
!755 = distinct !DILexicalBlock(scope: !751, file: !2, line: 439, column: 2)
!756 = !DILocation(line: 439, column: 16, scope: !755)
!757 = !DILocation(line: 439, column: 19, scope: !755)
!758 = !DILocation(line: 439, column: 26, scope: !755)
!759 = !DILocation(line: 439, column: 30, scope: !755)
!760 = !DILocation(line: 439, column: 29, scope: !755)
!761 = !DILocation(line: 439, column: 32, scope: !755)
!762 = !DILocation(line: 0, scope: !755)
!763 = !DILocation(line: 439, column: 2, scope: !751)
!764 = !DILocation(line: 440, column: 12, scope: !755)
!765 = !DILocation(line: 440, column: 18, scope: !755)
!766 = !DILocation(line: 440, column: 28, scope: !755)
!767 = !DILocation(line: 440, column: 27, scope: !755)
!768 = !DILocation(line: 440, column: 30, scope: !755)
!769 = !DILocation(line: 440, column: 26, scope: !755)
!770 = !DILocation(line: 440, column: 24, scope: !755)
!771 = !DILocation(line: 440, column: 9, scope: !755)
!772 = !DILocation(line: 440, column: 3, scope: !755)
!773 = !DILocation(line: 439, column: 41, scope: !755)
!774 = !DILocation(line: 439, column: 2, scope: !755)
!775 = distinct !{!775, !763, !776}
!776 = !DILocation(line: 440, column: 35, scope: !751)
!777 = !DILocation(line: 442, column: 6, scope: !778)
!778 = distinct !DILexicalBlock(scope: !731, file: !2, line: 442, column: 6)
!779 = !DILocation(line: 442, column: 12, scope: !778)
!780 = !DILocation(line: 442, column: 16, scope: !778)
!781 = !DILocation(line: 442, column: 19, scope: !778)
!782 = !DILocation(line: 442, column: 25, scope: !778)
!783 = !DILocation(line: 442, column: 30, scope: !778)
!784 = !DILocation(line: 442, column: 34, scope: !778)
!785 = !DILocation(line: 442, column: 33, scope: !778)
!786 = !DILocation(line: 442, column: 36, scope: !778)
!787 = !DILocation(line: 442, column: 6, scope: !731)
!788 = !DILocation(line: 444, column: 51, scope: !789)
!789 = distinct !DILexicalBlock(scope: !778, file: !2, line: 442, column: 45)
!790 = !DILocation(line: 444, column: 61, scope: !789)
!791 = !DILocation(line: 443, column: 3, scope: !789)
!792 = !DILocation(line: 445, column: 3, scope: !789)
!793 = !DILocation(line: 448, column: 9, scope: !731)
!794 = !DILocation(line: 448, column: 2, scope: !731)
!795 = !DILocation(line: 449, column: 1, scope: !731)
!796 = distinct !DISubprogram(name: "alloc_compressor", scope: !2, file: !2, line: 453, type: !797, scopeLine: 454, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !36, retainedNodes: !123)
!797 = !DISubroutineType(types: !798)
!798 = !{!799, !157}
!799 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !800, size: 64)
!800 = !DICompositeType(tag: DW_TAG_structure_type, name: "libdeflate_compressor", file: !801, line: 38, flags: DIFlagFwdDecl)
!801 = !DIFile(filename: "./libdeflate.h", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-_sqju4vp/src", checksumkind: CSK_MD5, checksum: "a38c1975a166b4592476e0a59888dd91")
!802 = !DILocalVariable(name: "level", arg: 1, scope: !796, file: !2, line: 453, type: !157)
!803 = !DILocation(line: 453, column: 22, scope: !796)
!804 = !DILocalVariable(name: "c", scope: !796, file: !2, line: 455, type: !799)
!805 = !DILocation(line: 455, column: 32, scope: !796)
!806 = !DILocation(line: 457, column: 34, scope: !796)
!807 = !DILocation(line: 457, column: 6, scope: !796)
!808 = !DILocation(line: 457, column: 4, scope: !796)
!809 = !DILocation(line: 458, column: 6, scope: !810)
!810 = distinct !DILexicalBlock(scope: !796, file: !2, line: 458, column: 6)
!811 = !DILocation(line: 458, column: 8, scope: !810)
!812 = !DILocation(line: 458, column: 6, scope: !796)
!813 = !DILocation(line: 460, column: 30, scope: !814)
!814 = distinct !DILexicalBlock(scope: !810, file: !2, line: 458, column: 17)
!815 = !DILocation(line: 459, column: 3, scope: !814)
!816 = !DILocation(line: 461, column: 2, scope: !814)
!817 = !DILocation(line: 462, column: 9, scope: !796)
!818 = !DILocation(line: 462, column: 2, scope: !796)
!819 = distinct !DISubprogram(name: "alloc_decompressor", scope: !2, file: !2, line: 467, type: !820, scopeLine: 468, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !36, retainedNodes: !123)
!820 = !DISubroutineType(types: !821)
!821 = !{!822}
!822 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !823, size: 64)
!823 = !DICompositeType(tag: DW_TAG_structure_type, name: "libdeflate_decompressor", file: !801, line: 146, flags: DIFlagFwdDecl)
!824 = !DILocalVariable(name: "d", scope: !819, file: !2, line: 469, type: !822)
!825 = !DILocation(line: 469, column: 34, scope: !819)
!826 = !DILocation(line: 471, column: 6, scope: !819)
!827 = !DILocation(line: 471, column: 4, scope: !819)
!828 = !DILocation(line: 472, column: 6, scope: !829)
!829 = distinct !DILexicalBlock(scope: !819, file: !2, line: 472, column: 6)
!830 = !DILocation(line: 472, column: 8, scope: !829)
!831 = !DILocation(line: 472, column: 6, scope: !819)
!832 = !DILocation(line: 473, column: 3, scope: !829)
!833 = !DILocation(line: 475, column: 9, scope: !819)
!834 = !DILocation(line: 475, column: 2, scope: !819)
