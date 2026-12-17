; ModuleID = '/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-3kew365d/src/programs/prog_util.c'
source_filename = "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-3kew365d/src/programs/prog_util.c"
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
define i32 @xopen_for_read(ptr noundef %0, ptr noundef %1) #0 !dbg !283 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  call void @llvm.dbg.declare(metadata ptr %4, metadata !297, metadata !DIExpression()), !dbg !298
  store ptr %1, ptr %5, align 8
  call void @llvm.dbg.declare(metadata ptr %5, metadata !299, metadata !DIExpression()), !dbg !300
  %6 = load ptr, ptr %5, align 8, !dbg !301
  %7 = getelementptr inbounds %struct.file_stream, ptr %6, i32 0, i32 4, !dbg !302
  store ptr null, ptr %7, align 8, !dbg !303
  %8 = load ptr, ptr %4, align 8, !dbg !304
  %9 = icmp eq ptr %8, null, !dbg !306
  br i1 %9, label %10, label %17, !dbg !307

10:                                               ; preds = %2
  %11 = load ptr, ptr %5, align 8, !dbg !308
  %12 = getelementptr inbounds %struct.file_stream, ptr %11, i32 0, i32 2, !dbg !310
  store i8 1, ptr %12, align 8, !dbg !311
  %13 = load ptr, ptr %5, align 8, !dbg !312
  %14 = getelementptr inbounds %struct.file_stream, ptr %13, i32 0, i32 1, !dbg !313
  store ptr @.str.1, ptr %14, align 8, !dbg !314
  %15 = load ptr, ptr %5, align 8, !dbg !315
  %16 = getelementptr inbounds %struct.file_stream, ptr %15, i32 0, i32 0, !dbg !316
  store i32 0, ptr %16, align 8, !dbg !317
  store i32 0, ptr %3, align 4, !dbg !318
  br label %46, !dbg !318

17:                                               ; preds = %2
  %18 = load ptr, ptr %5, align 8, !dbg !319
  %19 = getelementptr inbounds %struct.file_stream, ptr %18, i32 0, i32 2, !dbg !320
  store i8 0, ptr %19, align 8, !dbg !321
  %20 = load ptr, ptr %4, align 8, !dbg !322
  %21 = call ptr @quote_path(ptr noundef %20), !dbg !323
  %22 = load ptr, ptr %5, align 8, !dbg !324
  %23 = getelementptr inbounds %struct.file_stream, ptr %22, i32 0, i32 1, !dbg !325
  store ptr %21, ptr %23, align 8, !dbg !326
  %24 = load ptr, ptr %5, align 8, !dbg !327
  %25 = getelementptr inbounds %struct.file_stream, ptr %24, i32 0, i32 1, !dbg !329
  %26 = load ptr, ptr %25, align 8, !dbg !329
  %27 = icmp eq ptr %26, null, !dbg !330
  br i1 %27, label %28, label %29, !dbg !331

28:                                               ; preds = %17
  store i32 -1, ptr %3, align 4, !dbg !332
  br label %46, !dbg !332

29:                                               ; preds = %17
  %30 = load ptr, ptr %4, align 8, !dbg !333
  %31 = call i32 (ptr, i32, ...) @open64(ptr noundef %30, i32 noundef 131072), !dbg !334
  %32 = load ptr, ptr %5, align 8, !dbg !335
  %33 = getelementptr inbounds %struct.file_stream, ptr %32, i32 0, i32 0, !dbg !336
  store i32 %31, ptr %33, align 8, !dbg !337
  %34 = load ptr, ptr %5, align 8, !dbg !338
  %35 = getelementptr inbounds %struct.file_stream, ptr %34, i32 0, i32 0, !dbg !340
  %36 = load i32, ptr %35, align 8, !dbg !340
  %37 = icmp slt i32 %36, 0, !dbg !341
  br i1 %37, label %38, label %45, !dbg !342

38:                                               ; preds = %29
  %39 = load ptr, ptr %5, align 8, !dbg !343
  %40 = getelementptr inbounds %struct.file_stream, ptr %39, i32 0, i32 1, !dbg !345
  %41 = load ptr, ptr %40, align 8, !dbg !345
  call void (ptr, ...) @msg_errno(ptr noundef @.str.2, ptr noundef %41), !dbg !346
  %42 = load ptr, ptr %5, align 8, !dbg !347
  %43 = getelementptr inbounds %struct.file_stream, ptr %42, i32 0, i32 1, !dbg !348
  %44 = load ptr, ptr %43, align 8, !dbg !348
  call void @free(ptr noundef %44) #10, !dbg !349
  store i32 -1, ptr %3, align 4, !dbg !350
  br label %46, !dbg !350

45:                                               ; preds = %29
  store i32 0, ptr %3, align 4, !dbg !351
  br label %46, !dbg !351

46:                                               ; preds = %45, %38, %28, %10
  %47 = load i32, ptr %3, align 4, !dbg !352
  ret i32 %47, !dbg !352
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @quote_path(ptr noundef %0) #0 !dbg !353 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca i64, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  call void @llvm.dbg.declare(metadata ptr %3, metadata !356, metadata !DIExpression()), !dbg !357
  call void @llvm.dbg.declare(metadata ptr %4, metadata !358, metadata !DIExpression()), !dbg !359
  %6 = load ptr, ptr %3, align 8, !dbg !360
  %7 = call i64 @strlen(ptr noundef %6) #12, !dbg !361
  store i64 %7, ptr %4, align 8, !dbg !359
  call void @llvm.dbg.declare(metadata ptr %5, metadata !362, metadata !DIExpression()), !dbg !363
  %8 = load i64, ptr %4, align 8, !dbg !364
  %9 = add i64 1, %8, !dbg !365
  %10 = add i64 %9, 1, !dbg !366
  %11 = add i64 %10, 1, !dbg !367
  %12 = mul i64 %11, 1, !dbg !368
  %13 = call ptr @xmalloc(i64 noundef %12), !dbg !369
  store ptr %13, ptr %5, align 8, !dbg !370
  %14 = load ptr, ptr %5, align 8, !dbg !371
  %15 = icmp eq ptr %14, null, !dbg !373
  br i1 %15, label %16, label %17, !dbg !374

16:                                               ; preds = %1
  store ptr null, ptr %2, align 8, !dbg !375
  br label %34, !dbg !375

17:                                               ; preds = %1
  %18 = load ptr, ptr %5, align 8, !dbg !376
  %19 = getelementptr inbounds i8, ptr %18, i64 0, !dbg !376
  store i8 34, ptr %19, align 1, !dbg !377
  %20 = load ptr, ptr %5, align 8, !dbg !378
  %21 = getelementptr inbounds i8, ptr %20, i64 1, !dbg !378
  %22 = load ptr, ptr %3, align 8, !dbg !379
  %23 = load i64, ptr %4, align 8, !dbg !380
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %21, ptr align 1 %22, i64 %23, i1 false), !dbg !381
  %24 = load ptr, ptr %5, align 8, !dbg !382
  %25 = load i64, ptr %4, align 8, !dbg !383
  %26 = add i64 1, %25, !dbg !384
  %27 = getelementptr inbounds i8, ptr %24, i64 %26, !dbg !382
  store i8 34, ptr %27, align 1, !dbg !385
  %28 = load ptr, ptr %5, align 8, !dbg !386
  %29 = load i64, ptr %4, align 8, !dbg !387
  %30 = add i64 1, %29, !dbg !388
  %31 = add i64 %30, 1, !dbg !389
  %32 = getelementptr inbounds i8, ptr %28, i64 %31, !dbg !386
  store i8 0, ptr %32, align 1, !dbg !390
  %33 = load ptr, ptr %5, align 8, !dbg !391
  store ptr %33, ptr %2, align 8, !dbg !392
  br label %34, !dbg !392

34:                                               ; preds = %17, %16
  %35 = load ptr, ptr %2, align 8, !dbg !393
  ret ptr %35, !dbg !393
}

declare i32 @open64(ptr noundef, i32 noundef, ...) #6

; Function Attrs: nounwind
declare void @free(ptr noundef) #4

; Function Attrs: noinline nounwind optnone uwtable
define i32 @xopen_for_write(ptr noundef %0, i1 noundef zeroext %1, ptr noundef %2) #0 !dbg !394 {
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca i8, align 1
  %7 = alloca ptr, align 8
  %8 = alloca i32, align 4
  store ptr %0, ptr %5, align 8
  call void @llvm.dbg.declare(metadata ptr %5, metadata !397, metadata !DIExpression()), !dbg !398
  %9 = zext i1 %1 to i8
  store i8 %9, ptr %6, align 1
  call void @llvm.dbg.declare(metadata ptr %6, metadata !399, metadata !DIExpression()), !dbg !400
  store ptr %2, ptr %7, align 8
  call void @llvm.dbg.declare(metadata ptr %7, metadata !401, metadata !DIExpression()), !dbg !402
  call void @llvm.dbg.declare(metadata ptr %8, metadata !403, metadata !DIExpression()), !dbg !404
  store i32 -1, ptr %8, align 4, !dbg !404
  %10 = load ptr, ptr %7, align 8, !dbg !405
  %11 = getelementptr inbounds %struct.file_stream, ptr %10, i32 0, i32 4, !dbg !406
  store ptr null, ptr %11, align 8, !dbg !407
  %12 = load ptr, ptr %5, align 8, !dbg !408
  %13 = icmp eq ptr %12, null, !dbg !410
  br i1 %13, label %14, label %21, !dbg !411

14:                                               ; preds = %3
  %15 = load ptr, ptr %7, align 8, !dbg !412
  %16 = getelementptr inbounds %struct.file_stream, ptr %15, i32 0, i32 2, !dbg !414
  store i8 1, ptr %16, align 8, !dbg !415
  %17 = load ptr, ptr %7, align 8, !dbg !416
  %18 = getelementptr inbounds %struct.file_stream, ptr %17, i32 0, i32 1, !dbg !417
  store ptr @.str.3, ptr %18, align 8, !dbg !418
  %19 = load ptr, ptr %7, align 8, !dbg !419
  %20 = getelementptr inbounds %struct.file_stream, ptr %19, i32 0, i32 0, !dbg !420
  store i32 1, ptr %20, align 8, !dbg !421
  store i32 0, ptr %4, align 4, !dbg !422
  br label %90, !dbg !422

21:                                               ; preds = %3
  %22 = load ptr, ptr %7, align 8, !dbg !423
  %23 = getelementptr inbounds %struct.file_stream, ptr %22, i32 0, i32 2, !dbg !424
  store i8 0, ptr %23, align 8, !dbg !425
  %24 = load ptr, ptr %5, align 8, !dbg !426
  %25 = call ptr @quote_path(ptr noundef %24), !dbg !427
  %26 = load ptr, ptr %7, align 8, !dbg !428
  %27 = getelementptr inbounds %struct.file_stream, ptr %26, i32 0, i32 1, !dbg !429
  store ptr %25, ptr %27, align 8, !dbg !430
  %28 = load ptr, ptr %7, align 8, !dbg !431
  %29 = getelementptr inbounds %struct.file_stream, ptr %28, i32 0, i32 1, !dbg !433
  %30 = load ptr, ptr %29, align 8, !dbg !433
  %31 = icmp eq ptr %30, null, !dbg !434
  br i1 %31, label %32, label %33, !dbg !435

32:                                               ; preds = %21
  br label %85, !dbg !436

33:                                               ; preds = %21
  br label %34, !dbg !437

34:                                               ; preds = %83, %33
  call void @llvm.dbg.label(metadata !438), !dbg !439
  %35 = load ptr, ptr %5, align 8, !dbg !440
  %36 = call i32 (ptr, i32, ...) @open64(ptr noundef %35, i32 noundef 131265, i32 noundef 420), !dbg !441
  %37 = load ptr, ptr %7, align 8, !dbg !442
  %38 = getelementptr inbounds %struct.file_stream, ptr %37, i32 0, i32 0, !dbg !443
  store i32 %36, ptr %38, align 8, !dbg !444
  %39 = load ptr, ptr %7, align 8, !dbg !445
  %40 = getelementptr inbounds %struct.file_stream, ptr %39, i32 0, i32 0, !dbg !447
  %41 = load i32, ptr %40, align 8, !dbg !447
  %42 = icmp slt i32 %41, 0, !dbg !448
  br i1 %42, label %43, label %84, !dbg !449

43:                                               ; preds = %34
  %44 = call ptr @__errno_location() #9, !dbg !450
  %45 = load i32, ptr %44, align 4, !dbg !450
  %46 = icmp ne i32 %45, 17, !dbg !453
  br i1 %46, label %47, label %51, !dbg !454

47:                                               ; preds = %43
  %48 = load ptr, ptr %7, align 8, !dbg !455
  %49 = getelementptr inbounds %struct.file_stream, ptr %48, i32 0, i32 1, !dbg !457
  %50 = load ptr, ptr %49, align 8, !dbg !457
  call void (ptr, ...) @msg_errno(ptr noundef @.str.4, ptr noundef %50), !dbg !458
  br label %85, !dbg !459

51:                                               ; preds = %43
  %52 = load i8, ptr %6, align 1, !dbg !460
  %53 = trunc i8 %52 to i1, !dbg !460
  br i1 %53, label %75, label %54, !dbg !462

54:                                               ; preds = %51
  %55 = call i32 @isatty(i32 noundef 2) #10, !dbg !463
  %56 = icmp ne i32 %55, 0, !dbg !463
  br i1 %56, label %57, label %60, !dbg !466

57:                                               ; preds = %54
  %58 = call i32 @isatty(i32 noundef 0) #10, !dbg !467
  %59 = icmp ne i32 %58, 0, !dbg !467
  br i1 %59, label %64, label %60, !dbg !468

60:                                               ; preds = %57, %54
  %61 = load ptr, ptr %7, align 8, !dbg !469
  %62 = getelementptr inbounds %struct.file_stream, ptr %61, i32 0, i32 1, !dbg !471
  %63 = load ptr, ptr %62, align 8, !dbg !471
  call void (ptr, ...) @msg(ptr noundef @.str.5, ptr noundef %63), !dbg !472
  store i32 -2, ptr %8, align 4, !dbg !473
  br label %85, !dbg !474

64:                                               ; preds = %57
  %65 = load ptr, ptr @stderr, align 8, !dbg !475
  %66 = load ptr, ptr @program_invocation_name, align 8, !dbg !476
  %67 = load ptr, ptr %7, align 8, !dbg !477
  %68 = getelementptr inbounds %struct.file_stream, ptr %67, i32 0, i32 1, !dbg !478
  %69 = load ptr, ptr %68, align 8, !dbg !478
  %70 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %65, ptr noundef @.str.6, ptr noundef %66, ptr noundef %69), !dbg !479
  %71 = call i32 @getchar(), !dbg !480
  %72 = icmp ne i32 %71, 121, !dbg !482
  br i1 %72, label %73, label %74, !dbg !483

73:                                               ; preds = %64
  call void (ptr, ...) @msg(ptr noundef @.str.7), !dbg !484
  br label %85, !dbg !486

74:                                               ; preds = %64
  br label %75, !dbg !487

75:                                               ; preds = %74, %51
  %76 = load ptr, ptr %5, align 8, !dbg !488
  %77 = call i32 @unlink(ptr noundef %76) #10, !dbg !490
  %78 = icmp ne i32 %77, 0, !dbg !491
  br i1 %78, label %79, label %83, !dbg !492

79:                                               ; preds = %75
  %80 = load ptr, ptr %7, align 8, !dbg !493
  %81 = getelementptr inbounds %struct.file_stream, ptr %80, i32 0, i32 1, !dbg !495
  %82 = load ptr, ptr %81, align 8, !dbg !495
  call void (ptr, ...) @msg_errno(ptr noundef @.str.8, ptr noundef %82), !dbg !496
  br label %85, !dbg !497

83:                                               ; preds = %75
  br label %34, !dbg !498

84:                                               ; preds = %34
  store i32 0, ptr %4, align 4, !dbg !499
  br label %90, !dbg !499

85:                                               ; preds = %79, %73, %60, %47, %32
  call void @llvm.dbg.label(metadata !500), !dbg !501
  %86 = load ptr, ptr %7, align 8, !dbg !502
  %87 = getelementptr inbounds %struct.file_stream, ptr %86, i32 0, i32 1, !dbg !503
  %88 = load ptr, ptr %87, align 8, !dbg !503
  call void @free(ptr noundef %88) #10, !dbg !504
  %89 = load i32, ptr %8, align 4, !dbg !505
  store i32 %89, ptr %4, align 4, !dbg !506
  br label %90, !dbg !506

90:                                               ; preds = %85, %84, %14
  %91 = load i32, ptr %4, align 4, !dbg !507
  ret i32 %91, !dbg !507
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
define i32 @map_file_contents(ptr noundef %0, i64 noundef %1) #0 !dbg !508 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca i64, align 8
  store ptr %0, ptr %4, align 8
  call void @llvm.dbg.declare(metadata ptr %4, metadata !511, metadata !DIExpression()), !dbg !512
  store i64 %1, ptr %5, align 8
  call void @llvm.dbg.declare(metadata ptr %5, metadata !513, metadata !DIExpression()), !dbg !514
  %6 = load i64, ptr %5, align 8, !dbg !515
  %7 = icmp eq i64 %6, 0, !dbg !517
  br i1 %7, label %8, label %11, !dbg !518

8:                                                ; preds = %2
  %9 = load ptr, ptr %4, align 8, !dbg !519
  %10 = getelementptr inbounds %struct.file_stream, ptr %9, i32 0, i32 5, !dbg !521
  store i64 0, ptr %10, align 8, !dbg !522
  store i32 0, ptr %3, align 4, !dbg !523
  br label %49, !dbg !523

11:                                               ; preds = %2
  %12 = load i64, ptr %5, align 8, !dbg !524
  %13 = icmp ugt i64 %12, -1, !dbg !526
  br i1 %13, label %14, label %18, !dbg !527

14:                                               ; preds = %11
  %15 = load ptr, ptr %4, align 8, !dbg !528
  %16 = getelementptr inbounds %struct.file_stream, ptr %15, i32 0, i32 1, !dbg !530
  %17 = load ptr, ptr %16, align 8, !dbg !530
  call void (ptr, ...) @msg(ptr noundef @.str.9, ptr noundef %17), !dbg !531
  store i32 -1, ptr %3, align 4, !dbg !532
  br label %49, !dbg !532

18:                                               ; preds = %11
  %19 = load i64, ptr %5, align 8, !dbg !533
  %20 = load ptr, ptr %4, align 8, !dbg !534
  %21 = getelementptr inbounds %struct.file_stream, ptr %20, i32 0, i32 0, !dbg !535
  %22 = load i32, ptr %21, align 8, !dbg !535
  %23 = call ptr @mmap64(ptr noundef null, i64 noundef %19, i32 noundef 1, i32 noundef 1, i32 noundef %22, i64 noundef 0) #10, !dbg !536
  %24 = load ptr, ptr %4, align 8, !dbg !537
  %25 = getelementptr inbounds %struct.file_stream, ptr %24, i32 0, i32 4, !dbg !538
  store ptr %23, ptr %25, align 8, !dbg !539
  %26 = load ptr, ptr %4, align 8, !dbg !540
  %27 = getelementptr inbounds %struct.file_stream, ptr %26, i32 0, i32 4, !dbg !542
  %28 = load ptr, ptr %27, align 8, !dbg !542
  %29 = icmp eq ptr %28, inttoptr (i64 -1 to ptr), !dbg !543
  br i1 %29, label %30, label %45, !dbg !544

30:                                               ; preds = %18
  %31 = load ptr, ptr %4, align 8, !dbg !545
  %32 = getelementptr inbounds %struct.file_stream, ptr %31, i32 0, i32 4, !dbg !547
  store ptr null, ptr %32, align 8, !dbg !548
  %33 = call ptr @__errno_location() #9, !dbg !549
  %34 = load i32, ptr %33, align 4, !dbg !549
  %35 = icmp eq i32 %34, 12, !dbg !551
  br i1 %35, label %36, label %40, !dbg !552

36:                                               ; preds = %30
  %37 = load ptr, ptr %4, align 8, !dbg !553
  %38 = getelementptr inbounds %struct.file_stream, ptr %37, i32 0, i32 1, !dbg !555
  %39 = load ptr, ptr %38, align 8, !dbg !555
  call void (ptr, ...) @msg(ptr noundef @.str.9, ptr noundef %39), !dbg !556
  br label %44, !dbg !557

40:                                               ; preds = %30
  %41 = load ptr, ptr %4, align 8, !dbg !558
  %42 = getelementptr inbounds %struct.file_stream, ptr %41, i32 0, i32 1, !dbg !560
  %43 = load ptr, ptr %42, align 8, !dbg !560
  call void (ptr, ...) @msg_errno(ptr noundef @.str.10, ptr noundef %43), !dbg !561
  br label %44

44:                                               ; preds = %40, %36
  store i32 -1, ptr %3, align 4, !dbg !562
  br label %49, !dbg !562

45:                                               ; preds = %18
  %46 = load i64, ptr %5, align 8, !dbg !563
  %47 = load ptr, ptr %4, align 8, !dbg !564
  %48 = getelementptr inbounds %struct.file_stream, ptr %47, i32 0, i32 5, !dbg !565
  store i64 %46, ptr %48, align 8, !dbg !566
  store i32 0, ptr %3, align 4, !dbg !567
  br label %49, !dbg !567

49:                                               ; preds = %45, %44, %14, %8
  %50 = load i32, ptr %3, align 4, !dbg !568
  ret i32 %50, !dbg !568
}

; Function Attrs: nounwind
declare ptr @mmap64(ptr noundef, i64 noundef, i32 noundef, i32 noundef, i32 noundef, i64 noundef) #4

; Function Attrs: noinline nounwind optnone uwtable
define i64 @xread(ptr noundef %0, ptr noundef %1, i64 noundef %2) #0 !dbg !569 {
  %4 = alloca i64, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i64, align 8
  %8 = alloca ptr, align 8
  %9 = alloca i64, align 8
  %10 = alloca i64, align 8
  store ptr %0, ptr %5, align 8
  call void @llvm.dbg.declare(metadata ptr %5, metadata !575, metadata !DIExpression()), !dbg !576
  store ptr %1, ptr %6, align 8
  call void @llvm.dbg.declare(metadata ptr %6, metadata !577, metadata !DIExpression()), !dbg !578
  store i64 %2, ptr %7, align 8
  call void @llvm.dbg.declare(metadata ptr %7, metadata !579, metadata !DIExpression()), !dbg !580
  call void @llvm.dbg.declare(metadata ptr %8, metadata !581, metadata !DIExpression()), !dbg !582
  %11 = load ptr, ptr %6, align 8, !dbg !583
  store ptr %11, ptr %8, align 8, !dbg !582
  call void @llvm.dbg.declare(metadata ptr %9, metadata !584, metadata !DIExpression()), !dbg !585
  %12 = load i64, ptr %7, align 8, !dbg !586
  store i64 %12, ptr %9, align 8, !dbg !585
  br label %13, !dbg !587

13:                                               ; preds = %39, %3
  %14 = load i64, ptr %7, align 8, !dbg !588
  %15 = icmp ne i64 %14, 0, !dbg !589
  br i1 %15, label %16, label %46, !dbg !587

16:                                               ; preds = %13
  call void @llvm.dbg.declare(metadata ptr %10, metadata !590, metadata !DIExpression()), !dbg !592
  %17 = load ptr, ptr %5, align 8, !dbg !593
  %18 = getelementptr inbounds %struct.file_stream, ptr %17, i32 0, i32 0, !dbg !594
  %19 = load i32, ptr %18, align 8, !dbg !594
  %20 = load ptr, ptr %8, align 8, !dbg !595
  %21 = load i64, ptr %7, align 8, !dbg !596
  %22 = icmp ule i64 %21, 2147483647, !dbg !596
  br i1 %22, label %23, label %25, !dbg !596

23:                                               ; preds = %16
  %24 = load i64, ptr %7, align 8, !dbg !596
  br label %26, !dbg !596

25:                                               ; preds = %16
  br label %26, !dbg !596

26:                                               ; preds = %25, %23
  %27 = phi i64 [ %24, %23 ], [ 2147483647, %25 ], !dbg !596
  %28 = call i64 @read(i32 noundef %19, ptr noundef %20, i64 noundef %27), !dbg !597
  store i64 %28, ptr %10, align 8, !dbg !592
  %29 = load i64, ptr %10, align 8, !dbg !598
  %30 = icmp eq i64 %29, 0, !dbg !600
  br i1 %30, label %31, label %32, !dbg !601

31:                                               ; preds = %26
  br label %46, !dbg !602

32:                                               ; preds = %26
  %33 = load i64, ptr %10, align 8, !dbg !603
  %34 = icmp slt i64 %33, 0, !dbg !605
  br i1 %34, label %35, label %39, !dbg !606

35:                                               ; preds = %32
  %36 = load ptr, ptr %5, align 8, !dbg !607
  %37 = getelementptr inbounds %struct.file_stream, ptr %36, i32 0, i32 1, !dbg !609
  %38 = load ptr, ptr %37, align 8, !dbg !609
  call void (ptr, ...) @msg_errno(ptr noundef @.str.11, ptr noundef %38), !dbg !610
  store i64 -1, ptr %4, align 8, !dbg !611
  br label %50, !dbg !611

39:                                               ; preds = %32
  %40 = load i64, ptr %10, align 8, !dbg !612
  %41 = load ptr, ptr %8, align 8, !dbg !613
  %42 = getelementptr inbounds i8, ptr %41, i64 %40, !dbg !613
  store ptr %42, ptr %8, align 8, !dbg !613
  %43 = load i64, ptr %10, align 8, !dbg !614
  %44 = load i64, ptr %7, align 8, !dbg !615
  %45 = sub i64 %44, %43, !dbg !615
  store i64 %45, ptr %7, align 8, !dbg !615
  br label %13, !dbg !587, !llvm.loop !616

46:                                               ; preds = %31, %13
  %47 = load i64, ptr %9, align 8, !dbg !618
  %48 = load i64, ptr %7, align 8, !dbg !619
  %49 = sub i64 %47, %48, !dbg !620
  store i64 %49, ptr %4, align 8, !dbg !621
  br label %50, !dbg !621

50:                                               ; preds = %46, %35
  %51 = load i64, ptr %4, align 8, !dbg !622
  ret i64 %51, !dbg !622
}

declare i64 @read(i32 noundef, ptr noundef, i64 noundef) #6

; Function Attrs: noinline nounwind optnone uwtable
define i32 @full_write(ptr noundef %0, ptr noundef %1, i64 noundef %2) #0 !dbg !623 {
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i64, align 8
  %8 = alloca ptr, align 8
  %9 = alloca i64, align 8
  store ptr %0, ptr %5, align 8
  call void @llvm.dbg.declare(metadata ptr %5, metadata !628, metadata !DIExpression()), !dbg !629
  store ptr %1, ptr %6, align 8
  call void @llvm.dbg.declare(metadata ptr %6, metadata !630, metadata !DIExpression()), !dbg !631
  store i64 %2, ptr %7, align 8
  call void @llvm.dbg.declare(metadata ptr %7, metadata !632, metadata !DIExpression()), !dbg !633
  call void @llvm.dbg.declare(metadata ptr %8, metadata !634, metadata !DIExpression()), !dbg !635
  %10 = load ptr, ptr %6, align 8, !dbg !636
  store ptr %10, ptr %8, align 8, !dbg !635
  br label %11, !dbg !637

11:                                               ; preds = %33, %3
  %12 = load i64, ptr %7, align 8, !dbg !638
  %13 = icmp ne i64 %12, 0, !dbg !639
  br i1 %13, label %14, label %40, !dbg !637

14:                                               ; preds = %11
  call void @llvm.dbg.declare(metadata ptr %9, metadata !640, metadata !DIExpression()), !dbg !642
  %15 = load ptr, ptr %5, align 8, !dbg !643
  %16 = getelementptr inbounds %struct.file_stream, ptr %15, i32 0, i32 0, !dbg !644
  %17 = load i32, ptr %16, align 8, !dbg !644
  %18 = load ptr, ptr %8, align 8, !dbg !645
  %19 = load i64, ptr %7, align 8, !dbg !646
  %20 = icmp ule i64 %19, 2147483647, !dbg !646
  br i1 %20, label %21, label %23, !dbg !646

21:                                               ; preds = %14
  %22 = load i64, ptr %7, align 8, !dbg !646
  br label %24, !dbg !646

23:                                               ; preds = %14
  br label %24, !dbg !646

24:                                               ; preds = %23, %21
  %25 = phi i64 [ %22, %21 ], [ 2147483647, %23 ], !dbg !646
  %26 = call i64 @write(i32 noundef %17, ptr noundef %18, i64 noundef %25), !dbg !647
  store i64 %26, ptr %9, align 8, !dbg !642
  %27 = load i64, ptr %9, align 8, !dbg !648
  %28 = icmp sle i64 %27, 0, !dbg !650
  br i1 %28, label %29, label %33, !dbg !651

29:                                               ; preds = %24
  %30 = load ptr, ptr %5, align 8, !dbg !652
  %31 = getelementptr inbounds %struct.file_stream, ptr %30, i32 0, i32 1, !dbg !654
  %32 = load ptr, ptr %31, align 8, !dbg !654
  call void (ptr, ...) @msg_errno(ptr noundef @.str.12, ptr noundef %32), !dbg !655
  store i32 -1, ptr %4, align 4, !dbg !656
  br label %41, !dbg !656

33:                                               ; preds = %24
  %34 = load i64, ptr %9, align 8, !dbg !657
  %35 = load ptr, ptr %8, align 8, !dbg !658
  %36 = getelementptr inbounds i8, ptr %35, i64 %34, !dbg !658
  store ptr %36, ptr %8, align 8, !dbg !658
  %37 = load i64, ptr %9, align 8, !dbg !659
  %38 = load i64, ptr %7, align 8, !dbg !660
  %39 = sub i64 %38, %37, !dbg !660
  store i64 %39, ptr %7, align 8, !dbg !660
  br label %11, !dbg !637, !llvm.loop !661

40:                                               ; preds = %11
  store i32 0, ptr %4, align 4, !dbg !663
  br label %41, !dbg !663

41:                                               ; preds = %40, %29
  %42 = load i32, ptr %4, align 4, !dbg !664
  ret i32 %42, !dbg !664
}

declare i64 @write(i32 noundef, ptr noundef, i64 noundef) #6

; Function Attrs: noinline nounwind optnone uwtable
define i32 @xclose(ptr noundef %0) #0 !dbg !665 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
  call void @llvm.dbg.declare(metadata ptr %2, metadata !668, metadata !DIExpression()), !dbg !669
  call void @llvm.dbg.declare(metadata ptr %3, metadata !670, metadata !DIExpression()), !dbg !671
  store i32 0, ptr %3, align 4, !dbg !671
  %4 = load ptr, ptr %2, align 8, !dbg !672
  %5 = getelementptr inbounds %struct.file_stream, ptr %4, i32 0, i32 0, !dbg !674
  %6 = load i32, ptr %5, align 8, !dbg !674
  %7 = icmp sge i32 %6, 0, !dbg !675
  br i1 %7, label %8, label %42, !dbg !676

8:                                                ; preds = %1
  %9 = load ptr, ptr %2, align 8, !dbg !677
  %10 = getelementptr inbounds %struct.file_stream, ptr %9, i32 0, i32 2, !dbg !678
  %11 = load i8, ptr %10, align 8, !dbg !678
  %12 = trunc i8 %11 to i1, !dbg !678
  br i1 %12, label %42, label %13, !dbg !679

13:                                               ; preds = %8
  %14 = load ptr, ptr %2, align 8, !dbg !680
  %15 = getelementptr inbounds %struct.file_stream, ptr %14, i32 0, i32 0, !dbg !683
  %16 = load i32, ptr %15, align 8, !dbg !683
  %17 = call i32 @close(i32 noundef %16), !dbg !684
  %18 = icmp ne i32 %17, 0, !dbg !685
  br i1 %18, label %19, label %23, !dbg !686

19:                                               ; preds = %13
  %20 = load ptr, ptr %2, align 8, !dbg !687
  %21 = getelementptr inbounds %struct.file_stream, ptr %20, i32 0, i32 1, !dbg !689
  %22 = load ptr, ptr %21, align 8, !dbg !689
  call void (ptr, ...) @msg_errno(ptr noundef @.str.13, ptr noundef %22), !dbg !690
  store i32 -1, ptr %3, align 4, !dbg !691
  br label %23, !dbg !692

23:                                               ; preds = %19, %13
  %24 = load ptr, ptr %2, align 8, !dbg !693
  %25 = getelementptr inbounds %struct.file_stream, ptr %24, i32 0, i32 1, !dbg !694
  %26 = load ptr, ptr %25, align 8, !dbg !694
  call void @free(ptr noundef %26) #10, !dbg !695
  %27 = load ptr, ptr %2, align 8, !dbg !696
  %28 = getelementptr inbounds %struct.file_stream, ptr %27, i32 0, i32 4, !dbg !698
  %29 = load ptr, ptr %28, align 8, !dbg !698
  %30 = icmp ne ptr %29, null, !dbg !699
  br i1 %30, label %31, label %41, !dbg !700

31:                                               ; preds = %23
  %32 = load ptr, ptr %2, align 8, !dbg !701
  %33 = getelementptr inbounds %struct.file_stream, ptr %32, i32 0, i32 4, !dbg !703
  %34 = load ptr, ptr %33, align 8, !dbg !703
  %35 = load ptr, ptr %2, align 8, !dbg !704
  %36 = getelementptr inbounds %struct.file_stream, ptr %35, i32 0, i32 5, !dbg !705
  %37 = load i64, ptr %36, align 8, !dbg !705
  %38 = call i32 @munmap(ptr noundef %34, i64 noundef %37) #10, !dbg !706
  %39 = load ptr, ptr %2, align 8, !dbg !707
  %40 = getelementptr inbounds %struct.file_stream, ptr %39, i32 0, i32 4, !dbg !708
  store ptr null, ptr %40, align 8, !dbg !709
  br label %41, !dbg !710

41:                                               ; preds = %31, %23
  br label %42, !dbg !711

42:                                               ; preds = %41, %8, %1
  %43 = load ptr, ptr %2, align 8, !dbg !712
  %44 = getelementptr inbounds %struct.file_stream, ptr %43, i32 0, i32 0, !dbg !713
  store i32 -1, ptr %44, align 8, !dbg !714
  %45 = load ptr, ptr %2, align 8, !dbg !715
  %46 = getelementptr inbounds %struct.file_stream, ptr %45, i32 0, i32 1, !dbg !716
  store ptr null, ptr %46, align 8, !dbg !717
  %47 = load i32, ptr %3, align 4, !dbg !718
  ret i32 %47, !dbg !719
}

declare i32 @close(i32 noundef) #6

; Function Attrs: nounwind
declare i32 @munmap(ptr noundef, i64 noundef) #4

; Function Attrs: noinline nounwind optnone uwtable
define i32 @parse_compression_level(i8 noundef signext %0, ptr noundef %1) #0 !dbg !720 {
  %3 = alloca i32, align 4
  %4 = alloca i8, align 1
  %5 = alloca ptr, align 8
  %6 = alloca i64, align 8
  %7 = alloca ptr, align 8
  store i8 %0, ptr %4, align 1
  call void @llvm.dbg.declare(metadata ptr %4, metadata !723, metadata !DIExpression()), !dbg !724
  store ptr %1, ptr %5, align 8
  call void @llvm.dbg.declare(metadata ptr %5, metadata !725, metadata !DIExpression()), !dbg !726
  call void @llvm.dbg.declare(metadata ptr %6, metadata !727, metadata !DIExpression()), !dbg !728
  %8 = load i8, ptr %4, align 1, !dbg !729
  %9 = sext i8 %8 to i32, !dbg !729
  %10 = sub nsw i32 %9, 48, !dbg !730
  %11 = sext i32 %10 to i64, !dbg !729
  store i64 %11, ptr %6, align 8, !dbg !728
  call void @llvm.dbg.declare(metadata ptr %7, metadata !731, metadata !DIExpression()), !dbg !732
  %12 = load ptr, ptr %5, align 8, !dbg !733
  %13 = icmp eq ptr %12, null, !dbg !735
  br i1 %13, label %14, label %15, !dbg !736

14:                                               ; preds = %2
  store ptr @.str.14, ptr %5, align 8, !dbg !737
  br label %15, !dbg !738

15:                                               ; preds = %14, %2
  %16 = load ptr, ptr %5, align 8, !dbg !739
  store ptr %16, ptr %7, align 8, !dbg !741
  br label %17, !dbg !742

17:                                               ; preds = %38, %15
  %18 = load ptr, ptr %7, align 8, !dbg !743
  %19 = load i8, ptr %18, align 1, !dbg !745
  %20 = sext i8 %19 to i32, !dbg !745
  %21 = icmp sge i32 %20, 48, !dbg !746
  br i1 %21, label %22, label %27, !dbg !747

22:                                               ; preds = %17
  %23 = load ptr, ptr %7, align 8, !dbg !748
  %24 = load i8, ptr %23, align 1, !dbg !749
  %25 = sext i8 %24 to i32, !dbg !749
  %26 = icmp sle i32 %25, 57, !dbg !750
  br label %27

27:                                               ; preds = %22, %17
  %28 = phi i1 [ false, %17 ], [ %26, %22 ], !dbg !751
  br i1 %28, label %29, label %41, !dbg !752

29:                                               ; preds = %27
  %30 = load i64, ptr %6, align 8, !dbg !753
  %31 = mul i64 %30, 10, !dbg !754
  %32 = load ptr, ptr %7, align 8, !dbg !755
  %33 = load i8, ptr %32, align 1, !dbg !756
  %34 = sext i8 %33 to i32, !dbg !756
  %35 = sub nsw i32 %34, 48, !dbg !757
  %36 = sext i32 %35 to i64, !dbg !758
  %37 = add i64 %31, %36, !dbg !759
  store i64 %37, ptr %6, align 8, !dbg !760
  br label %38, !dbg !761

38:                                               ; preds = %29
  %39 = load ptr, ptr %7, align 8, !dbg !762
  %40 = getelementptr inbounds i8, ptr %39, i32 1, !dbg !762
  store ptr %40, ptr %7, align 8, !dbg !762
  br label %17, !dbg !763, !llvm.loop !764

41:                                               ; preds = %27
  %42 = load i64, ptr %6, align 8, !dbg !766
  %43 = icmp ult i64 %42, 1, !dbg !768
  br i1 %43, label %52, label %44, !dbg !769

44:                                               ; preds = %41
  %45 = load i64, ptr %6, align 8, !dbg !770
  %46 = icmp ugt i64 %45, 12, !dbg !771
  br i1 %46, label %52, label %47, !dbg !772

47:                                               ; preds = %44
  %48 = load ptr, ptr %7, align 8, !dbg !773
  %49 = load i8, ptr %48, align 1, !dbg !774
  %50 = sext i8 %49 to i32, !dbg !774
  %51 = icmp ne i32 %50, 0, !dbg !775
  br i1 %51, label %52, label %56, !dbg !776

52:                                               ; preds = %47, %44, %41
  %53 = load i8, ptr %4, align 1, !dbg !777
  %54 = sext i8 %53 to i32, !dbg !777
  %55 = load ptr, ptr %5, align 8, !dbg !779
  call void (ptr, ...) @msg(ptr noundef @.str.15, i32 noundef %54, ptr noundef %55), !dbg !780
  store i32 0, ptr %3, align 4, !dbg !781
  br label %59, !dbg !781

56:                                               ; preds = %47
  %57 = load i64, ptr %6, align 8, !dbg !782
  %58 = trunc i64 %57 to i32, !dbg !782
  store i32 %58, ptr %3, align 4, !dbg !783
  br label %59, !dbg !783

59:                                               ; preds = %56, %52
  %60 = load i32, ptr %3, align 4, !dbg !784
  ret i32 %60, !dbg !784
}

; Function Attrs: noinline nounwind optnone uwtable
define ptr @alloc_compressor(i32 noundef %0) #0 !dbg !785 {
  %2 = alloca i32, align 4
  %3 = alloca ptr, align 8
  store i32 %0, ptr %2, align 4
  call void @llvm.dbg.declare(metadata ptr %2, metadata !791, metadata !DIExpression()), !dbg !792
  call void @llvm.dbg.declare(metadata ptr %3, metadata !793, metadata !DIExpression()), !dbg !794
  %4 = load i32, ptr %2, align 4, !dbg !795
  %5 = call ptr @libdeflate_alloc_compressor(i32 noundef %4), !dbg !796
  store ptr %5, ptr %3, align 8, !dbg !797
  %6 = load ptr, ptr %3, align 8, !dbg !798
  %7 = icmp eq ptr %6, null, !dbg !800
  br i1 %7, label %8, label %10, !dbg !801

8:                                                ; preds = %1
  %9 = load i32, ptr %2, align 4, !dbg !802
  call void (ptr, ...) @msg_errno(ptr noundef @.str.16, i32 noundef %9), !dbg !804
  br label %10, !dbg !805

10:                                               ; preds = %8, %1
  %11 = load ptr, ptr %3, align 8, !dbg !806
  ret ptr %11, !dbg !807
}

declare ptr @libdeflate_alloc_compressor(i32 noundef) #6

; Function Attrs: noinline nounwind optnone uwtable
define ptr @alloc_decompressor() #0 !dbg !808 {
  %1 = alloca ptr, align 8
  call void @llvm.dbg.declare(metadata ptr %1, metadata !813, metadata !DIExpression()), !dbg !814
  %2 = call ptr @libdeflate_alloc_decompressor(), !dbg !815
  store ptr %2, ptr %1, align 8, !dbg !816
  %3 = load ptr, ptr %1, align 8, !dbg !817
  %4 = icmp eq ptr %3, null, !dbg !819
  br i1 %4, label %5, label %6, !dbg !820

5:                                                ; preds = %0
  call void (ptr, ...) @msg_errno(ptr noundef @.str.17), !dbg !821
  br label %6, !dbg !821

6:                                                ; preds = %5, %0
  %7 = load ptr, ptr %1, align 8, !dbg !822
  ret ptr %7, !dbg !823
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
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 100, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "programs/prog_util.c", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-3kew365d/src", checksumkind: CSK_MD5, checksum: "99dcb6a4547ba8d8e80b7c8699aa93af")
!3 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 112, elements: !5)
!4 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!5 = !{!6}
!6 = !DISubrange(count: 14)
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!8 = distinct !DIGlobalVariable(scope: null, file: !2, line: 205, type: !9, isLocal: true, isDefinition: true)
!9 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 120, elements: !10)
!10 = !{!11}
!11 = !DISubrange(count: 15)
!12 = !DIGlobalVariableExpression(var: !13, expr: !DIExpression())
!13 = distinct !DIGlobalVariable(scope: null, file: !2, line: 221, type: !14, isLocal: true, isDefinition: true)
!14 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 208, elements: !15)
!15 = !{!16}
!16 = !DISubrange(count: 26)
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression())
!18 = distinct !DIGlobalVariable(scope: null, file: !2, line: 243, type: !19, isLocal: true, isDefinition: true)
!19 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 128, elements: !20)
!20 = !{!21}
!21 = !DISubrange(count: 16)
!22 = !DIGlobalVariableExpression(var: !23, expr: !DIExpression())
!23 = distinct !DIGlobalVariable(scope: null, file: !2, line: 261, type: !14, isLocal: true, isDefinition: true)
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(scope: null, file: !2, line: 266, type: !26, isLocal: true, isDefinition: true)
!26 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 312, elements: !27)
!27 = !{!28}
!28 = !DISubrange(count: 39)
!29 = !DIGlobalVariableExpression(var: !30, expr: !DIExpression())
!30 = distinct !DIGlobalVariable(scope: null, file: !2, line: 271, type: !31, isLocal: true, isDefinition: true)
!31 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 328, elements: !32)
!32 = !{!33}
!33 = !DISubrange(count: 41)
!34 = !DIGlobalVariableExpression(var: !35, expr: !DIExpression())
!35 = distinct !DIGlobalVariable(name: "program_invocation_name", scope: !36, file: !2, line: 53, type: !112, isLocal: false, isDefinition: true)
!36 = distinct !DICompileUnit(language: DW_LANG_C99, file: !37, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !38, globals: !47, splitDebugInlining: false, nameTableKind: None)
!37 = !DIFile(filename: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-3kew365d/src/programs/prog_util.c", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-3kew365d/src", checksumkind: CSK_MD5, checksum: "99dcb6a4547ba8d8e80b7c8699aa93af")
!38 = !{!39, !40}
!39 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!40 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !41, line: 56, baseType: !42)
!41 = !DIFile(filename: "common/common_defs.h", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-3kew365d/src", checksumkind: CSK_MD5, checksum: "7a79c137f8789642c6311807412a484f")
!42 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint64_t", file: !43, line: 27, baseType: !44)
!43 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "256fcabbefa27ca8cf5e6d37525e6e16")
!44 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint64_t", file: !45, line: 45, baseType: !46)
!45 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "e1865d9fe29fe1b5ced550b7ba458f9e")
!46 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!47 = !{!0, !7, !12, !17, !22, !24, !29, !48, !53, !58, !63, !68, !73, !75, !77, !82, !87, !92, !34, !97, !102, !107}
!48 = !DIGlobalVariableExpression(var: !49, expr: !DIExpression())
!49 = distinct !DIGlobalVariable(scope: null, file: !2, line: 275, type: !50, isLocal: true, isDefinition: true)
!50 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 136, elements: !51)
!51 = !{!52}
!52 = !DISubrange(count: 17)
!53 = !DIGlobalVariableExpression(var: !54, expr: !DIExpression())
!54 = distinct !DIGlobalVariable(scope: null, file: !2, line: 280, type: !55, isLocal: true, isDefinition: true)
!55 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 160, elements: !56)
!56 = !{!57}
!57 = !DISubrange(count: 20)
!58 = !DIGlobalVariableExpression(var: !59, expr: !DIExpression())
!59 = distinct !DIGlobalVariable(scope: null, file: !2, line: 303, type: !60, isLocal: true, isDefinition: true)
!60 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 384, elements: !61)
!61 = !{!62}
!62 = !DISubrange(count: 48)
!63 = !DIGlobalVariableExpression(var: !64, expr: !DIExpression())
!64 = distinct !DIGlobalVariable(scope: null, file: !2, line: 333, type: !65, isLocal: true, isDefinition: true)
!65 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 232, elements: !66)
!66 = !{!67}
!67 = !DISubrange(count: 29)
!68 = !DIGlobalVariableExpression(var: !69, expr: !DIExpression())
!69 = distinct !DIGlobalVariable(scope: null, file: !2, line: 363, type: !70, isLocal: true, isDefinition: true)
!70 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 176, elements: !71)
!71 = !{!72}
!72 = !DISubrange(count: 22)
!73 = !DIGlobalVariableExpression(var: !74, expr: !DIExpression())
!74 = distinct !DIGlobalVariable(scope: null, file: !2, line: 381, type: !55, isLocal: true, isDefinition: true)
!75 = !DIGlobalVariableExpression(var: !76, expr: !DIExpression())
!76 = distinct !DIGlobalVariable(scope: null, file: !2, line: 397, type: !50, isLocal: true, isDefinition: true)
!77 = !DIGlobalVariableExpression(var: !78, expr: !DIExpression())
!78 = distinct !DIGlobalVariable(scope: null, file: !2, line: 428, type: !79, isLocal: true, isDefinition: true)
!79 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 8, elements: !80)
!80 = !{!81}
!81 = !DISubrange(count: 1)
!82 = !DIGlobalVariableExpression(var: !83, expr: !DIExpression())
!83 = distinct !DIGlobalVariable(scope: null, file: !2, line: 434, type: !84, isLocal: true, isDefinition: true)
!84 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 616, elements: !85)
!85 = !{!86}
!86 = !DISubrange(count: 77)
!87 = !DIGlobalVariableExpression(var: !88, expr: !DIExpression())
!88 = distinct !DIGlobalVariable(scope: null, file: !2, line: 450, type: !89, isLocal: true, isDefinition: true)
!89 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 448, elements: !90)
!90 = !{!91}
!91 = !DISubrange(count: 56)
!92 = !DIGlobalVariableExpression(var: !93, expr: !DIExpression())
!93 = distinct !DIGlobalVariable(scope: null, file: !2, line: 464, type: !94, isLocal: true, isDefinition: true)
!94 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 256, elements: !95)
!95 = !{!96}
!96 = !DISubrange(count: 32)
!97 = !DIGlobalVariableExpression(var: !98, expr: !DIExpression())
!98 = distinct !DIGlobalVariable(scope: null, file: !2, line: 60, type: !99, isLocal: true, isDefinition: true)
!99 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 40, elements: !100)
!100 = !{!101}
!101 = !DISubrange(count: 5)
!102 = !DIGlobalVariableExpression(var: !103, expr: !DIExpression())
!103 = distinct !DIGlobalVariable(scope: null, file: !2, line: 63, type: !104, isLocal: true, isDefinition: true)
!104 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 48, elements: !105)
!105 = !{!106}
!106 = !DISubrange(count: 6)
!107 = !DIGlobalVariableExpression(var: !108, expr: !DIExpression())
!108 = distinct !DIGlobalVariable(scope: null, file: !2, line: 65, type: !109, isLocal: true, isDefinition: true)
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
!120 = distinct !DISubprogram(name: "msg", scope: !2, file: !2, line: 72, type: !121, scopeLine: 73, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !36, retainedNodes: !123)
!121 = !DISubroutineType(types: !122)
!122 = !{null, !112, null}
!123 = !{}
!124 = !DILocalVariable(name: "format", arg: 1, scope: !120, file: !2, line: 72, type: !112)
!125 = !DILocation(line: 72, column: 17, scope: !120)
!126 = !DILocalVariable(name: "va", scope: !120, file: !2, line: 74, type: !127)
!127 = !DIDerivedType(tag: DW_TAG_typedef, name: "va_list", file: !128, line: 12, baseType: !129)
!128 = !DIFile(filename: "/usr/lib/llvm-18/lib/clang/18/include/__stdarg_va_list.h", directory: "", checksumkind: CSK_MD5, checksum: "7bd78a282b99fcfe41a9e3c566d14f7d")
!129 = !DIDerivedType(tag: DW_TAG_typedef, name: "__builtin_va_list", file: !2, baseType: !130)
!130 = !DICompositeType(tag: DW_TAG_array_type, baseType: !131, size: 192, elements: !80)
!131 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "__va_list_tag", size: 192, elements: !132)
!132 = !{!133, !135, !136, !137}
!133 = !DIDerivedType(tag: DW_TAG_member, name: "gp_offset", scope: !131, file: !2, line: 74, baseType: !134, size: 32)
!134 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!135 = !DIDerivedType(tag: DW_TAG_member, name: "fp_offset", scope: !131, file: !2, line: 74, baseType: !134, size: 32, offset: 32)
!136 = !DIDerivedType(tag: DW_TAG_member, name: "overflow_arg_area", scope: !131, file: !2, line: 74, baseType: !39, size: 64, offset: 64)
!137 = !DIDerivedType(tag: DW_TAG_member, name: "reg_save_area", scope: !131, file: !2, line: 74, baseType: !39, size: 64, offset: 128)
!138 = !DILocation(line: 74, column: 10, scope: !120)
!139 = !DILocation(line: 76, column: 2, scope: !120)
!140 = !DILocation(line: 77, column: 9, scope: !120)
!141 = !DILocation(line: 77, column: 24, scope: !120)
!142 = !DILocation(line: 77, column: 2, scope: !120)
!143 = !DILocation(line: 78, column: 2, scope: !120)
!144 = !DILocation(line: 79, column: 1, scope: !120)
!145 = distinct !DISubprogram(name: "do_msg", scope: !2, file: !2, line: 56, type: !146, scopeLine: 57, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !36, retainedNodes: !123)
!146 = !DISubroutineType(types: !147)
!147 = !{null, !112, !148, !149}
!148 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!149 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !131, size: 64)
!150 = !DILocalVariable(name: "format", arg: 1, scope: !145, file: !2, line: 56, type: !112)
!151 = !DILocation(line: 56, column: 20, scope: !145)
!152 = !DILocalVariable(name: "with_errno", arg: 2, scope: !145, file: !2, line: 56, type: !148)
!153 = !DILocation(line: 56, column: 33, scope: !145)
!154 = !DILocalVariable(name: "va", arg: 3, scope: !145, file: !2, line: 56, type: !149)
!155 = !DILocation(line: 56, column: 53, scope: !145)
!156 = !DILocalVariable(name: "saved_errno", scope: !145, file: !2, line: 58, type: !157)
!157 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!158 = !DILocation(line: 58, column: 6, scope: !145)
!159 = !DILocation(line: 58, column: 20, scope: !145)
!160 = !DILocation(line: 60, column: 10, scope: !145)
!161 = !DILocation(line: 60, column: 29, scope: !145)
!162 = !DILocation(line: 60, column: 2, scope: !145)
!163 = !DILocation(line: 61, column: 11, scope: !145)
!164 = !DILocation(line: 61, column: 19, scope: !145)
!165 = !DILocation(line: 61, column: 27, scope: !145)
!166 = !DILocation(line: 61, column: 2, scope: !145)
!167 = !DILocation(line: 62, column: 6, scope: !168)
!168 = distinct !DILexicalBlock(scope: !145, file: !2, line: 62, column: 6)
!169 = !DILocation(line: 62, column: 6, scope: !145)
!170 = !DILocation(line: 63, column: 11, scope: !168)
!171 = !DILocation(line: 63, column: 38, scope: !168)
!172 = !DILocation(line: 63, column: 29, scope: !168)
!173 = !DILocation(line: 63, column: 3, scope: !168)
!174 = !DILocation(line: 65, column: 11, scope: !168)
!175 = !DILocation(line: 65, column: 3, scope: !168)
!176 = !DILocation(line: 67, column: 10, scope: !145)
!177 = !DILocation(line: 67, column: 2, scope: !145)
!178 = !DILocation(line: 67, column: 8, scope: !145)
!179 = !DILocation(line: 68, column: 1, scope: !145)
!180 = distinct !DISubprogram(name: "msg_errno", scope: !2, file: !2, line: 83, type: !121, scopeLine: 84, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !36, retainedNodes: !123)
!181 = !DILocalVariable(name: "format", arg: 1, scope: !180, file: !2, line: 83, type: !112)
!182 = !DILocation(line: 83, column: 23, scope: !180)
!183 = !DILocalVariable(name: "va", scope: !180, file: !2, line: 85, type: !127)
!184 = !DILocation(line: 85, column: 10, scope: !180)
!185 = !DILocation(line: 87, column: 2, scope: !180)
!186 = !DILocation(line: 88, column: 9, scope: !180)
!187 = !DILocation(line: 88, column: 23, scope: !180)
!188 = !DILocation(line: 88, column: 2, scope: !180)
!189 = !DILocation(line: 89, column: 2, scope: !180)
!190 = !DILocation(line: 90, column: 1, scope: !180)
!191 = distinct !DISubprogram(name: "xmalloc", scope: !2, file: !2, line: 94, type: !192, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !36, retainedNodes: !123)
!192 = !DISubroutineType(types: !193)
!193 = !{!39, !194}
!194 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !195, line: 18, baseType: !46)
!195 = !DIFile(filename: "/usr/lib/llvm-18/lib/clang/18/include/__stddef_size_t.h", directory: "", checksumkind: CSK_MD5, checksum: "2c44e821a2b1951cde2eb0fb2e656867")
!196 = !DILocalVariable(name: "size", arg: 1, scope: !191, file: !2, line: 94, type: !194)
!197 = !DILocation(line: 94, column: 16, scope: !191)
!198 = !DILocalVariable(name: "p", scope: !191, file: !2, line: 96, type: !39)
!199 = !DILocation(line: 96, column: 8, scope: !191)
!200 = !DILocation(line: 96, column: 19, scope: !191)
!201 = !DILocation(line: 96, column: 12, scope: !191)
!202 = !DILocation(line: 97, column: 6, scope: !203)
!203 = distinct !DILexicalBlock(scope: !191, file: !2, line: 97, column: 6)
!204 = !DILocation(line: 97, column: 8, scope: !203)
!205 = !DILocation(line: 97, column: 16, scope: !203)
!206 = !DILocation(line: 97, column: 19, scope: !203)
!207 = !DILocation(line: 97, column: 24, scope: !203)
!208 = !DILocation(line: 97, column: 6, scope: !191)
!209 = !DILocation(line: 98, column: 7, scope: !203)
!210 = !DILocation(line: 98, column: 5, scope: !203)
!211 = !DILocation(line: 98, column: 3, scope: !203)
!212 = !DILocation(line: 99, column: 6, scope: !213)
!213 = distinct !DILexicalBlock(scope: !191, file: !2, line: 99, column: 6)
!214 = !DILocation(line: 99, column: 8, scope: !213)
!215 = !DILocation(line: 99, column: 6, scope: !191)
!216 = !DILocation(line: 100, column: 3, scope: !213)
!217 = !DILocation(line: 101, column: 9, scope: !191)
!218 = !DILocation(line: 101, column: 2, scope: !191)
!219 = distinct !DISubprogram(name: "timer_ticks", scope: !2, file: !2, line: 109, type: !220, scopeLine: 110, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !36, retainedNodes: !123)
!220 = !DISubroutineType(types: !221)
!221 = !{!40}
!222 = !DILocalVariable(name: "tv", scope: !219, file: !2, line: 120, type: !223)
!223 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "timeval", file: !224, line: 8, size: 128, elements: !225)
!224 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/types/struct_timeval.h", directory: "", checksumkind: CSK_MD5, checksum: "9b45d950050c215f216850b27bd1e8f3")
!225 = !{!226, !229}
!226 = !DIDerivedType(tag: DW_TAG_member, name: "tv_sec", scope: !223, file: !224, line: 14, baseType: !227, size: 64)
!227 = !DIDerivedType(tag: DW_TAG_typedef, name: "__time_t", file: !45, line: 160, baseType: !228)
!228 = !DIBasicType(name: "long", size: 64, encoding: DW_ATE_signed)
!229 = !DIDerivedType(tag: DW_TAG_member, name: "tv_usec", scope: !223, file: !224, line: 15, baseType: !230, size: 64, offset: 64)
!230 = !DIDerivedType(tag: DW_TAG_typedef, name: "__suseconds_t", file: !45, line: 162, baseType: !228)
!231 = !DILocation(line: 120, column: 17, scope: !219)
!232 = !DILocation(line: 121, column: 2, scope: !219)
!233 = !DILocation(line: 122, column: 28, scope: !219)
!234 = !DILocation(line: 122, column: 18, scope: !219)
!235 = !DILocation(line: 122, column: 41, scope: !219)
!236 = !DILocation(line: 122, column: 36, scope: !219)
!237 = !DILocation(line: 122, column: 2, scope: !219)
!238 = distinct !DISubprogram(name: "timer_ticks_to_ms", scope: !2, file: !2, line: 146, type: !239, scopeLine: 147, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !36, retainedNodes: !123)
!239 = !DISubroutineType(types: !240)
!240 = !{!40, !40}
!241 = !DILocalVariable(name: "ticks", arg: 1, scope: !238, file: !2, line: 146, type: !40)
!242 = !DILocation(line: 146, column: 27, scope: !238)
!243 = !DILocation(line: 148, column: 9, scope: !238)
!244 = !DILocation(line: 148, column: 15, scope: !238)
!245 = !DILocation(line: 148, column: 24, scope: !238)
!246 = !DILocation(line: 148, column: 22, scope: !238)
!247 = !DILocation(line: 148, column: 2, scope: !238)
!248 = distinct !DISubprogram(name: "timer_frequency", scope: !2, file: !2, line: 130, type: !220, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !36)
!249 = !DILocation(line: 139, column: 2, scope: !248)
!250 = distinct !DISubprogram(name: "timer_MB_per_s", scope: !2, file: !2, line: 154, type: !251, scopeLine: 155, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !36, retainedNodes: !123)
!251 = !DISubroutineType(types: !252)
!252 = !{!40, !40, !40}
!253 = !DILocalVariable(name: "bytes", arg: 1, scope: !250, file: !2, line: 154, type: !40)
!254 = !DILocation(line: 154, column: 24, scope: !250)
!255 = !DILocalVariable(name: "ticks", arg: 2, scope: !250, file: !2, line: 154, type: !40)
!256 = !DILocation(line: 154, column: 35, scope: !250)
!257 = !DILocation(line: 156, column: 9, scope: !250)
!258 = !DILocation(line: 156, column: 17, scope: !250)
!259 = !DILocation(line: 156, column: 15, scope: !250)
!260 = !DILocation(line: 156, column: 37, scope: !250)
!261 = !DILocation(line: 156, column: 35, scope: !250)
!262 = !DILocation(line: 156, column: 43, scope: !250)
!263 = !DILocation(line: 156, column: 2, scope: !250)
!264 = distinct !DISubprogram(name: "get_filename", scope: !2, file: !2, line: 167, type: !265, scopeLine: 168, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !36, retainedNodes: !123)
!265 = !DISubroutineType(types: !266)
!266 = !{!112, !112}
!267 = !DILocalVariable(name: "path", arg: 1, scope: !264, file: !2, line: 167, type: !112)
!268 = !DILocation(line: 167, column: 27, scope: !264)
!269 = !DILocalVariable(name: "slash", scope: !264, file: !2, line: 169, type: !112)
!270 = !DILocation(line: 169, column: 15, scope: !264)
!271 = !DILocation(line: 169, column: 32, scope: !264)
!272 = !DILocation(line: 169, column: 23, scope: !264)
!273 = !DILocation(line: 175, column: 6, scope: !274)
!274 = distinct !DILexicalBlock(scope: !264, file: !2, line: 175, column: 6)
!275 = !DILocation(line: 175, column: 12, scope: !274)
!276 = !DILocation(line: 175, column: 6, scope: !264)
!277 = !DILocation(line: 176, column: 10, scope: !274)
!278 = !DILocation(line: 176, column: 16, scope: !274)
!279 = !DILocation(line: 176, column: 3, scope: !274)
!280 = !DILocation(line: 177, column: 9, scope: !264)
!281 = !DILocation(line: 177, column: 2, scope: !264)
!282 = !DILocation(line: 178, column: 1, scope: !264)
!283 = distinct !DISubprogram(name: "xopen_for_read", scope: !2, file: !2, line: 199, type: !284, scopeLine: 200, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !36, retainedNodes: !123)
!284 = !DISubroutineType(types: !285)
!285 = !{!157, !112, !286}
!286 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !287, size: 64)
!287 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "file_stream", file: !288, line: 130, size: 384, elements: !289)
!288 = !DIFile(filename: "programs/prog_util.h", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-3kew365d/src", checksumkind: CSK_MD5, checksum: "a59fb30fbada164c0985ec0f4295d858")
!289 = !{!290, !291, !293, !294, !295, !296}
!290 = !DIDerivedType(tag: DW_TAG_member, name: "fd", scope: !287, file: !288, line: 131, baseType: !157, size: 32)
!291 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !287, file: !288, line: 132, baseType: !292, size: 64, offset: 64)
!292 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!293 = !DIDerivedType(tag: DW_TAG_member, name: "is_standard_stream", scope: !287, file: !288, line: 133, baseType: !148, size: 8, offset: 128)
!294 = !DIDerivedType(tag: DW_TAG_member, name: "mmap_token", scope: !287, file: !288, line: 134, baseType: !39, size: 64, offset: 192)
!295 = !DIDerivedType(tag: DW_TAG_member, name: "mmap_mem", scope: !287, file: !288, line: 135, baseType: !39, size: 64, offset: 256)
!296 = !DIDerivedType(tag: DW_TAG_member, name: "mmap_size", scope: !287, file: !288, line: 136, baseType: !194, size: 64, offset: 320)
!297 = !DILocalVariable(name: "path", arg: 1, scope: !283, file: !2, line: 199, type: !112)
!298 = !DILocation(line: 199, column: 29, scope: !283)
!299 = !DILocalVariable(name: "strm", arg: 2, scope: !283, file: !2, line: 199, type: !286)
!300 = !DILocation(line: 199, column: 55, scope: !283)
!301 = !DILocation(line: 201, column: 2, scope: !283)
!302 = !DILocation(line: 201, column: 8, scope: !283)
!303 = !DILocation(line: 201, column: 17, scope: !283)
!304 = !DILocation(line: 203, column: 6, scope: !305)
!305 = distinct !DILexicalBlock(scope: !283, file: !2, line: 203, column: 6)
!306 = !DILocation(line: 203, column: 11, scope: !305)
!307 = !DILocation(line: 203, column: 6, scope: !283)
!308 = !DILocation(line: 204, column: 3, scope: !309)
!309 = distinct !DILexicalBlock(scope: !305, file: !2, line: 203, column: 20)
!310 = !DILocation(line: 204, column: 9, scope: !309)
!311 = !DILocation(line: 204, column: 28, scope: !309)
!312 = !DILocation(line: 205, column: 3, scope: !309)
!313 = !DILocation(line: 205, column: 9, scope: !309)
!314 = !DILocation(line: 205, column: 14, scope: !309)
!315 = !DILocation(line: 206, column: 3, scope: !309)
!316 = !DILocation(line: 206, column: 9, scope: !309)
!317 = !DILocation(line: 206, column: 12, scope: !309)
!318 = !DILocation(line: 210, column: 3, scope: !309)
!319 = !DILocation(line: 213, column: 2, scope: !283)
!320 = !DILocation(line: 213, column: 8, scope: !283)
!321 = !DILocation(line: 213, column: 27, scope: !283)
!322 = !DILocation(line: 215, column: 26, scope: !283)
!323 = !DILocation(line: 215, column: 15, scope: !283)
!324 = !DILocation(line: 215, column: 2, scope: !283)
!325 = !DILocation(line: 215, column: 8, scope: !283)
!326 = !DILocation(line: 215, column: 13, scope: !283)
!327 = !DILocation(line: 216, column: 6, scope: !328)
!328 = distinct !DILexicalBlock(scope: !283, file: !2, line: 216, column: 6)
!329 = !DILocation(line: 216, column: 12, scope: !328)
!330 = !DILocation(line: 216, column: 17, scope: !328)
!331 = !DILocation(line: 216, column: 6, scope: !283)
!332 = !DILocation(line: 217, column: 3, scope: !328)
!333 = !DILocation(line: 219, column: 19, scope: !283)
!334 = !DILocation(line: 219, column: 13, scope: !283)
!335 = !DILocation(line: 219, column: 2, scope: !283)
!336 = !DILocation(line: 219, column: 8, scope: !283)
!337 = !DILocation(line: 219, column: 11, scope: !283)
!338 = !DILocation(line: 220, column: 6, scope: !339)
!339 = distinct !DILexicalBlock(scope: !283, file: !2, line: 220, column: 6)
!340 = !DILocation(line: 220, column: 12, scope: !339)
!341 = !DILocation(line: 220, column: 15, scope: !339)
!342 = !DILocation(line: 220, column: 6, scope: !283)
!343 = !DILocation(line: 221, column: 45, scope: !344)
!344 = distinct !DILexicalBlock(scope: !339, file: !2, line: 220, column: 20)
!345 = !DILocation(line: 221, column: 51, scope: !344)
!346 = !DILocation(line: 221, column: 3, scope: !344)
!347 = !DILocation(line: 222, column: 8, scope: !344)
!348 = !DILocation(line: 222, column: 14, scope: !344)
!349 = !DILocation(line: 222, column: 3, scope: !344)
!350 = !DILocation(line: 223, column: 3, scope: !344)
!351 = !DILocation(line: 230, column: 2, scope: !283)
!352 = !DILocation(line: 231, column: 1, scope: !283)
!353 = distinct !DISubprogram(name: "quote_path", scope: !2, file: !2, line: 182, type: !354, scopeLine: 183, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !36, retainedNodes: !123)
!354 = !DISubroutineType(types: !355)
!355 = !{!292, !112}
!356 = !DILocalVariable(name: "path", arg: 1, scope: !353, file: !2, line: 182, type: !112)
!357 = !DILocation(line: 182, column: 25, scope: !353)
!358 = !DILocalVariable(name: "len", scope: !353, file: !2, line: 184, type: !194)
!359 = !DILocation(line: 184, column: 9, scope: !353)
!360 = !DILocation(line: 184, column: 23, scope: !353)
!361 = !DILocation(line: 184, column: 15, scope: !353)
!362 = !DILocalVariable(name: "result", scope: !353, file: !2, line: 185, type: !292)
!363 = !DILocation(line: 185, column: 9, scope: !353)
!364 = !DILocation(line: 187, column: 24, scope: !353)
!365 = !DILocation(line: 187, column: 22, scope: !353)
!366 = !DILocation(line: 187, column: 28, scope: !353)
!367 = !DILocation(line: 187, column: 32, scope: !353)
!368 = !DILocation(line: 187, column: 37, scope: !353)
!369 = !DILocation(line: 187, column: 11, scope: !353)
!370 = !DILocation(line: 187, column: 9, scope: !353)
!371 = !DILocation(line: 188, column: 6, scope: !372)
!372 = distinct !DILexicalBlock(scope: !353, file: !2, line: 188, column: 6)
!373 = !DILocation(line: 188, column: 13, scope: !372)
!374 = !DILocation(line: 188, column: 6, scope: !353)
!375 = !DILocation(line: 189, column: 3, scope: !372)
!376 = !DILocation(line: 190, column: 2, scope: !353)
!377 = !DILocation(line: 190, column: 12, scope: !353)
!378 = !DILocation(line: 191, column: 11, scope: !353)
!379 = !DILocation(line: 191, column: 22, scope: !353)
!380 = !DILocation(line: 191, column: 28, scope: !353)
!381 = !DILocation(line: 191, column: 2, scope: !353)
!382 = !DILocation(line: 192, column: 2, scope: !353)
!383 = !DILocation(line: 192, column: 13, scope: !353)
!384 = !DILocation(line: 192, column: 11, scope: !353)
!385 = !DILocation(line: 192, column: 18, scope: !353)
!386 = !DILocation(line: 193, column: 2, scope: !353)
!387 = !DILocation(line: 193, column: 13, scope: !353)
!388 = !DILocation(line: 193, column: 11, scope: !353)
!389 = !DILocation(line: 193, column: 17, scope: !353)
!390 = !DILocation(line: 193, column: 22, scope: !353)
!391 = !DILocation(line: 194, column: 9, scope: !353)
!392 = !DILocation(line: 194, column: 2, scope: !353)
!393 = !DILocation(line: 195, column: 1, scope: !353)
!394 = distinct !DISubprogram(name: "xopen_for_write", scope: !2, file: !2, line: 235, type: !395, scopeLine: 236, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !36, retainedNodes: !123)
!395 = !DISubroutineType(types: !396)
!396 = !{!157, !112, !148, !286}
!397 = !DILocalVariable(name: "path", arg: 1, scope: !394, file: !2, line: 235, type: !112)
!398 = !DILocation(line: 235, column: 30, scope: !394)
!399 = !DILocalVariable(name: "overwrite", arg: 2, scope: !394, file: !2, line: 235, type: !148)
!400 = !DILocation(line: 235, column: 41, scope: !394)
!401 = !DILocalVariable(name: "strm", arg: 3, scope: !394, file: !2, line: 235, type: !286)
!402 = !DILocation(line: 235, column: 72, scope: !394)
!403 = !DILocalVariable(name: "ret", scope: !394, file: !2, line: 237, type: !157)
!404 = !DILocation(line: 237, column: 6, scope: !394)
!405 = !DILocation(line: 239, column: 2, scope: !394)
!406 = !DILocation(line: 239, column: 8, scope: !394)
!407 = !DILocation(line: 239, column: 17, scope: !394)
!408 = !DILocation(line: 241, column: 6, scope: !409)
!409 = distinct !DILexicalBlock(scope: !394, file: !2, line: 241, column: 6)
!410 = !DILocation(line: 241, column: 11, scope: !409)
!411 = !DILocation(line: 241, column: 6, scope: !394)
!412 = !DILocation(line: 242, column: 3, scope: !413)
!413 = distinct !DILexicalBlock(scope: !409, file: !2, line: 241, column: 20)
!414 = !DILocation(line: 242, column: 9, scope: !413)
!415 = !DILocation(line: 242, column: 28, scope: !413)
!416 = !DILocation(line: 243, column: 3, scope: !413)
!417 = !DILocation(line: 243, column: 9, scope: !413)
!418 = !DILocation(line: 243, column: 14, scope: !413)
!419 = !DILocation(line: 244, column: 3, scope: !413)
!420 = !DILocation(line: 244, column: 9, scope: !413)
!421 = !DILocation(line: 244, column: 12, scope: !413)
!422 = !DILocation(line: 248, column: 3, scope: !413)
!423 = !DILocation(line: 251, column: 2, scope: !394)
!424 = !DILocation(line: 251, column: 8, scope: !394)
!425 = !DILocation(line: 251, column: 27, scope: !394)
!426 = !DILocation(line: 253, column: 26, scope: !394)
!427 = !DILocation(line: 253, column: 15, scope: !394)
!428 = !DILocation(line: 253, column: 2, scope: !394)
!429 = !DILocation(line: 253, column: 8, scope: !394)
!430 = !DILocation(line: 253, column: 13, scope: !394)
!431 = !DILocation(line: 254, column: 6, scope: !432)
!432 = distinct !DILexicalBlock(scope: !394, file: !2, line: 254, column: 6)
!433 = !DILocation(line: 254, column: 12, scope: !432)
!434 = !DILocation(line: 254, column: 17, scope: !432)
!435 = !DILocation(line: 254, column: 6, scope: !394)
!436 = !DILocation(line: 255, column: 3, scope: !432)
!437 = !DILocation(line: 254, column: 20, scope: !432)
!438 = !DILabel(scope: !394, name: "retry", file: !2, line: 256)
!439 = !DILocation(line: 256, column: 1, scope: !394)
!440 = !DILocation(line: 257, column: 19, scope: !394)
!441 = !DILocation(line: 257, column: 13, scope: !394)
!442 = !DILocation(line: 257, column: 2, scope: !394)
!443 = !DILocation(line: 257, column: 8, scope: !394)
!444 = !DILocation(line: 257, column: 11, scope: !394)
!445 = !DILocation(line: 259, column: 6, scope: !446)
!446 = distinct !DILexicalBlock(scope: !394, file: !2, line: 259, column: 6)
!447 = !DILocation(line: 259, column: 12, scope: !446)
!448 = !DILocation(line: 259, column: 15, scope: !446)
!449 = !DILocation(line: 259, column: 6, scope: !394)
!450 = !DILocation(line: 260, column: 7, scope: !451)
!451 = distinct !DILexicalBlock(scope: !452, file: !2, line: 260, column: 7)
!452 = distinct !DILexicalBlock(scope: !446, file: !2, line: 259, column: 20)
!453 = !DILocation(line: 260, column: 13, scope: !451)
!454 = !DILocation(line: 260, column: 7, scope: !452)
!455 = !DILocation(line: 261, column: 46, scope: !456)
!456 = distinct !DILexicalBlock(scope: !451, file: !2, line: 260, column: 24)
!457 = !DILocation(line: 261, column: 52, scope: !456)
!458 = !DILocation(line: 261, column: 4, scope: !456)
!459 = !DILocation(line: 262, column: 4, scope: !456)
!460 = !DILocation(line: 264, column: 8, scope: !461)
!461 = distinct !DILexicalBlock(scope: !452, file: !2, line: 264, column: 7)
!462 = !DILocation(line: 264, column: 7, scope: !452)
!463 = !DILocation(line: 265, column: 9, scope: !464)
!464 = distinct !DILexicalBlock(scope: !465, file: !2, line: 265, column: 8)
!465 = distinct !DILexicalBlock(scope: !461, file: !2, line: 264, column: 19)
!466 = !DILocation(line: 265, column: 31, scope: !464)
!467 = !DILocation(line: 265, column: 35, scope: !464)
!468 = !DILocation(line: 265, column: 8, scope: !465)
!469 = !DILocation(line: 267, column: 9, scope: !470)
!470 = distinct !DILexicalBlock(scope: !464, file: !2, line: 265, column: 57)
!471 = !DILocation(line: 267, column: 15, scope: !470)
!472 = !DILocation(line: 266, column: 5, scope: !470)
!473 = !DILocation(line: 268, column: 9, scope: !470)
!474 = !DILocation(line: 269, column: 5, scope: !470)
!475 = !DILocation(line: 271, column: 12, scope: !465)
!476 = !DILocation(line: 273, column: 5, scope: !465)
!477 = !DILocation(line: 273, column: 30, scope: !465)
!478 = !DILocation(line: 273, column: 36, scope: !465)
!479 = !DILocation(line: 271, column: 4, scope: !465)
!480 = !DILocation(line: 274, column: 8, scope: !481)
!481 = distinct !DILexicalBlock(scope: !465, file: !2, line: 274, column: 8)
!482 = !DILocation(line: 274, column: 18, scope: !481)
!483 = !DILocation(line: 274, column: 8, scope: !465)
!484 = !DILocation(line: 275, column: 5, scope: !485)
!485 = distinct !DILexicalBlock(scope: !481, file: !2, line: 274, column: 26)
!486 = !DILocation(line: 276, column: 5, scope: !485)
!487 = !DILocation(line: 278, column: 3, scope: !465)
!488 = !DILocation(line: 279, column: 15, scope: !489)
!489 = distinct !DILexicalBlock(scope: !452, file: !2, line: 279, column: 7)
!490 = !DILocation(line: 279, column: 7, scope: !489)
!491 = !DILocation(line: 279, column: 21, scope: !489)
!492 = !DILocation(line: 279, column: 7, scope: !452)
!493 = !DILocation(line: 280, column: 38, scope: !494)
!494 = distinct !DILexicalBlock(scope: !489, file: !2, line: 279, column: 27)
!495 = !DILocation(line: 280, column: 44, scope: !494)
!496 = !DILocation(line: 280, column: 4, scope: !494)
!497 = !DILocation(line: 281, column: 4, scope: !494)
!498 = !DILocation(line: 283, column: 3, scope: !452)
!499 = !DILocation(line: 286, column: 2, scope: !394)
!500 = !DILabel(scope: !394, name: "err", file: !2, line: 288)
!501 = !DILocation(line: 288, column: 1, scope: !394)
!502 = !DILocation(line: 289, column: 7, scope: !394)
!503 = !DILocation(line: 289, column: 13, scope: !394)
!504 = !DILocation(line: 289, column: 2, scope: !394)
!505 = !DILocation(line: 290, column: 9, scope: !394)
!506 = !DILocation(line: 290, column: 2, scope: !394)
!507 = !DILocation(line: 291, column: 1, scope: !394)
!508 = distinct !DISubprogram(name: "map_file_contents", scope: !2, file: !2, line: 295, type: !509, scopeLine: 296, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !36, retainedNodes: !123)
!509 = !DISubroutineType(types: !510)
!510 = !{!157, !286, !40}
!511 = !DILocalVariable(name: "strm", arg: 1, scope: !508, file: !2, line: 295, type: !286)
!512 = !DILocation(line: 295, column: 39, scope: !508)
!513 = !DILocalVariable(name: "size", arg: 2, scope: !508, file: !2, line: 295, type: !40)
!514 = !DILocation(line: 295, column: 49, scope: !508)
!515 = !DILocation(line: 297, column: 6, scope: !516)
!516 = distinct !DILexicalBlock(scope: !508, file: !2, line: 297, column: 6)
!517 = !DILocation(line: 297, column: 11, scope: !516)
!518 = !DILocation(line: 297, column: 6, scope: !508)
!519 = !DILocation(line: 298, column: 3, scope: !520)
!520 = distinct !DILexicalBlock(scope: !516, file: !2, line: 297, column: 17)
!521 = !DILocation(line: 298, column: 9, scope: !520)
!522 = !DILocation(line: 298, column: 19, scope: !520)
!523 = !DILocation(line: 299, column: 3, scope: !520)
!524 = !DILocation(line: 302, column: 6, scope: !525)
!525 = distinct !DILexicalBlock(scope: !508, file: !2, line: 302, column: 6)
!526 = !DILocation(line: 302, column: 11, scope: !525)
!527 = !DILocation(line: 302, column: 6, scope: !508)
!528 = !DILocation(line: 304, column: 7, scope: !529)
!529 = distinct !DILexicalBlock(scope: !525, file: !2, line: 302, column: 23)
!530 = !DILocation(line: 304, column: 13, scope: !529)
!531 = !DILocation(line: 303, column: 3, scope: !529)
!532 = !DILocation(line: 305, column: 3, scope: !529)
!533 = !DILocation(line: 326, column: 30, scope: !508)
!534 = !DILocation(line: 326, column: 59, scope: !508)
!535 = !DILocation(line: 326, column: 65, scope: !508)
!536 = !DILocation(line: 326, column: 19, scope: !508)
!537 = !DILocation(line: 326, column: 2, scope: !508)
!538 = !DILocation(line: 326, column: 8, scope: !508)
!539 = !DILocation(line: 326, column: 17, scope: !508)
!540 = !DILocation(line: 327, column: 6, scope: !541)
!541 = distinct !DILexicalBlock(scope: !508, file: !2, line: 327, column: 6)
!542 = !DILocation(line: 327, column: 12, scope: !541)
!543 = !DILocation(line: 327, column: 21, scope: !541)
!544 = !DILocation(line: 327, column: 6, scope: !508)
!545 = !DILocation(line: 328, column: 3, scope: !546)
!546 = distinct !DILexicalBlock(scope: !541, file: !2, line: 327, column: 36)
!547 = !DILocation(line: 328, column: 9, scope: !546)
!548 = !DILocation(line: 328, column: 18, scope: !546)
!549 = !DILocation(line: 329, column: 7, scope: !550)
!550 = distinct !DILexicalBlock(scope: !546, file: !2, line: 329, column: 7)
!551 = !DILocation(line: 329, column: 13, scope: !550)
!552 = !DILocation(line: 329, column: 7, scope: !546)
!553 = !DILocation(line: 331, column: 19, scope: !554)
!554 = distinct !DILexicalBlock(scope: !550, file: !2, line: 329, column: 24)
!555 = !DILocation(line: 331, column: 25, scope: !554)
!556 = !DILocation(line: 330, column: 4, scope: !554)
!557 = !DILocation(line: 332, column: 3, scope: !554)
!558 = !DILocation(line: 334, column: 7, scope: !559)
!559 = distinct !DILexicalBlock(scope: !550, file: !2, line: 332, column: 10)
!560 = !DILocation(line: 334, column: 13, scope: !559)
!561 = !DILocation(line: 333, column: 4, scope: !559)
!562 = !DILocation(line: 336, column: 3, scope: !546)
!563 = !DILocation(line: 344, column: 20, scope: !508)
!564 = !DILocation(line: 344, column: 2, scope: !508)
!565 = !DILocation(line: 344, column: 8, scope: !508)
!566 = !DILocation(line: 344, column: 18, scope: !508)
!567 = !DILocation(line: 345, column: 2, scope: !508)
!568 = !DILocation(line: 346, column: 1, scope: !508)
!569 = distinct !DISubprogram(name: "xread", scope: !2, file: !2, line: 353, type: !570, scopeLine: 354, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !36, retainedNodes: !123)
!570 = !DISubroutineType(types: !571)
!571 = !{!572, !286, !39, !194}
!572 = !DIDerivedType(tag: DW_TAG_typedef, name: "ssize_t", file: !573, line: 78, baseType: !574)
!573 = !DIFile(filename: "/usr/include/stdio.h", directory: "", checksumkind: CSK_MD5, checksum: "1e435c46987a169d9f9186f63a512303")
!574 = !DIDerivedType(tag: DW_TAG_typedef, name: "__ssize_t", file: !45, line: 194, baseType: !228)
!575 = !DILocalVariable(name: "strm", arg: 1, scope: !569, file: !2, line: 353, type: !286)
!576 = !DILocation(line: 353, column: 27, scope: !569)
!577 = !DILocalVariable(name: "buf", arg: 2, scope: !569, file: !2, line: 353, type: !39)
!578 = !DILocation(line: 353, column: 39, scope: !569)
!579 = !DILocalVariable(name: "count", arg: 3, scope: !569, file: !2, line: 353, type: !194)
!580 = !DILocation(line: 353, column: 51, scope: !569)
!581 = !DILocalVariable(name: "p", scope: !569, file: !2, line: 355, type: !292)
!582 = !DILocation(line: 355, column: 8, scope: !569)
!583 = !DILocation(line: 355, column: 12, scope: !569)
!584 = !DILocalVariable(name: "orig_count", scope: !569, file: !2, line: 356, type: !194)
!585 = !DILocation(line: 356, column: 9, scope: !569)
!586 = !DILocation(line: 356, column: 22, scope: !569)
!587 = !DILocation(line: 358, column: 2, scope: !569)
!588 = !DILocation(line: 358, column: 9, scope: !569)
!589 = !DILocation(line: 358, column: 15, scope: !569)
!590 = !DILocalVariable(name: "res", scope: !591, file: !2, line: 359, type: !572)
!591 = distinct !DILexicalBlock(scope: !569, file: !2, line: 358, column: 21)
!592 = !DILocation(line: 359, column: 11, scope: !591)
!593 = !DILocation(line: 359, column: 22, scope: !591)
!594 = !DILocation(line: 359, column: 28, scope: !591)
!595 = !DILocation(line: 359, column: 32, scope: !591)
!596 = !DILocation(line: 359, column: 35, scope: !591)
!597 = !DILocation(line: 359, column: 17, scope: !591)
!598 = !DILocation(line: 360, column: 7, scope: !599)
!599 = distinct !DILexicalBlock(scope: !591, file: !2, line: 360, column: 7)
!600 = !DILocation(line: 360, column: 11, scope: !599)
!601 = !DILocation(line: 360, column: 7, scope: !591)
!602 = !DILocation(line: 361, column: 4, scope: !599)
!603 = !DILocation(line: 362, column: 7, scope: !604)
!604 = distinct !DILexicalBlock(scope: !591, file: !2, line: 362, column: 7)
!605 = !DILocation(line: 362, column: 11, scope: !604)
!606 = !DILocation(line: 362, column: 7, scope: !591)
!607 = !DILocation(line: 363, column: 40, scope: !608)
!608 = distinct !DILexicalBlock(scope: !604, file: !2, line: 362, column: 16)
!609 = !DILocation(line: 363, column: 46, scope: !608)
!610 = !DILocation(line: 363, column: 4, scope: !608)
!611 = !DILocation(line: 364, column: 4, scope: !608)
!612 = !DILocation(line: 366, column: 8, scope: !591)
!613 = !DILocation(line: 366, column: 5, scope: !591)
!614 = !DILocation(line: 367, column: 12, scope: !591)
!615 = !DILocation(line: 367, column: 9, scope: !591)
!616 = distinct !{!616, !587, !617}
!617 = !DILocation(line: 368, column: 2, scope: !569)
!618 = !DILocation(line: 369, column: 9, scope: !569)
!619 = !DILocation(line: 369, column: 22, scope: !569)
!620 = !DILocation(line: 369, column: 20, scope: !569)
!621 = !DILocation(line: 369, column: 2, scope: !569)
!622 = !DILocation(line: 370, column: 1, scope: !569)
!623 = distinct !DISubprogram(name: "full_write", scope: !2, file: !2, line: 374, type: !624, scopeLine: 375, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !36, retainedNodes: !123)
!624 = !DISubroutineType(types: !625)
!625 = !{!157, !286, !626, !194}
!626 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !627, size: 64)
!627 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!628 = !DILocalVariable(name: "strm", arg: 1, scope: !623, file: !2, line: 374, type: !286)
!629 = !DILocation(line: 374, column: 32, scope: !623)
!630 = !DILocalVariable(name: "buf", arg: 2, scope: !623, file: !2, line: 374, type: !626)
!631 = !DILocation(line: 374, column: 50, scope: !623)
!632 = !DILocalVariable(name: "count", arg: 3, scope: !623, file: !2, line: 374, type: !194)
!633 = !DILocation(line: 374, column: 62, scope: !623)
!634 = !DILocalVariable(name: "p", scope: !623, file: !2, line: 376, type: !112)
!635 = !DILocation(line: 376, column: 14, scope: !623)
!636 = !DILocation(line: 376, column: 18, scope: !623)
!637 = !DILocation(line: 378, column: 2, scope: !623)
!638 = !DILocation(line: 378, column: 9, scope: !623)
!639 = !DILocation(line: 378, column: 15, scope: !623)
!640 = !DILocalVariable(name: "res", scope: !641, file: !2, line: 379, type: !572)
!641 = distinct !DILexicalBlock(scope: !623, file: !2, line: 378, column: 21)
!642 = !DILocation(line: 379, column: 11, scope: !641)
!643 = !DILocation(line: 379, column: 23, scope: !641)
!644 = !DILocation(line: 379, column: 29, scope: !641)
!645 = !DILocation(line: 379, column: 33, scope: !641)
!646 = !DILocation(line: 379, column: 36, scope: !641)
!647 = !DILocation(line: 379, column: 17, scope: !641)
!648 = !DILocation(line: 380, column: 7, scope: !649)
!649 = distinct !DILexicalBlock(scope: !641, file: !2, line: 380, column: 7)
!650 = !DILocation(line: 380, column: 11, scope: !649)
!651 = !DILocation(line: 380, column: 7, scope: !641)
!652 = !DILocation(line: 381, column: 38, scope: !653)
!653 = distinct !DILexicalBlock(scope: !649, file: !2, line: 380, column: 17)
!654 = !DILocation(line: 381, column: 44, scope: !653)
!655 = !DILocation(line: 381, column: 4, scope: !653)
!656 = !DILocation(line: 382, column: 4, scope: !653)
!657 = !DILocation(line: 384, column: 8, scope: !641)
!658 = !DILocation(line: 384, column: 5, scope: !641)
!659 = !DILocation(line: 385, column: 12, scope: !641)
!660 = !DILocation(line: 385, column: 9, scope: !641)
!661 = distinct !{!661, !637, !662}
!662 = !DILocation(line: 386, column: 2, scope: !623)
!663 = !DILocation(line: 387, column: 2, scope: !623)
!664 = !DILocation(line: 388, column: 1, scope: !623)
!665 = distinct !DISubprogram(name: "xclose", scope: !2, file: !2, line: 392, type: !666, scopeLine: 393, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !36, retainedNodes: !123)
!666 = !DISubroutineType(types: !667)
!667 = !{!157, !286}
!668 = !DILocalVariable(name: "strm", arg: 1, scope: !665, file: !2, line: 392, type: !286)
!669 = !DILocation(line: 392, column: 28, scope: !665)
!670 = !DILocalVariable(name: "ret", scope: !665, file: !2, line: 394, type: !157)
!671 = !DILocation(line: 394, column: 6, scope: !665)
!672 = !DILocation(line: 395, column: 6, scope: !673)
!673 = distinct !DILexicalBlock(scope: !665, file: !2, line: 395, column: 6)
!674 = !DILocation(line: 395, column: 12, scope: !673)
!675 = !DILocation(line: 395, column: 15, scope: !673)
!676 = !DILocation(line: 395, column: 20, scope: !673)
!677 = !DILocation(line: 395, column: 24, scope: !673)
!678 = !DILocation(line: 395, column: 30, scope: !673)
!679 = !DILocation(line: 395, column: 6, scope: !665)
!680 = !DILocation(line: 396, column: 13, scope: !681)
!681 = distinct !DILexicalBlock(scope: !682, file: !2, line: 396, column: 7)
!682 = distinct !DILexicalBlock(scope: !673, file: !2, line: 395, column: 50)
!683 = !DILocation(line: 396, column: 19, scope: !681)
!684 = !DILocation(line: 396, column: 7, scope: !681)
!685 = !DILocation(line: 396, column: 23, scope: !681)
!686 = !DILocation(line: 396, column: 7, scope: !682)
!687 = !DILocation(line: 397, column: 35, scope: !688)
!688 = distinct !DILexicalBlock(scope: !681, file: !2, line: 396, column: 29)
!689 = !DILocation(line: 397, column: 41, scope: !688)
!690 = !DILocation(line: 397, column: 4, scope: !688)
!691 = !DILocation(line: 398, column: 8, scope: !688)
!692 = !DILocation(line: 399, column: 3, scope: !688)
!693 = !DILocation(line: 400, column: 8, scope: !682)
!694 = !DILocation(line: 400, column: 14, scope: !682)
!695 = !DILocation(line: 400, column: 3, scope: !682)
!696 = !DILocation(line: 402, column: 7, scope: !697)
!697 = distinct !DILexicalBlock(scope: !682, file: !2, line: 402, column: 7)
!698 = !DILocation(line: 402, column: 13, scope: !697)
!699 = !DILocation(line: 402, column: 22, scope: !697)
!700 = !DILocation(line: 402, column: 7, scope: !682)
!701 = !DILocation(line: 407, column: 11, scope: !702)
!702 = distinct !DILexicalBlock(scope: !697, file: !2, line: 402, column: 31)
!703 = !DILocation(line: 407, column: 17, scope: !702)
!704 = !DILocation(line: 407, column: 27, scope: !702)
!705 = !DILocation(line: 407, column: 33, scope: !702)
!706 = !DILocation(line: 407, column: 4, scope: !702)
!707 = !DILocation(line: 409, column: 4, scope: !702)
!708 = !DILocation(line: 409, column: 10, scope: !702)
!709 = !DILocation(line: 409, column: 19, scope: !702)
!710 = !DILocation(line: 410, column: 3, scope: !702)
!711 = !DILocation(line: 411, column: 2, scope: !682)
!712 = !DILocation(line: 412, column: 2, scope: !665)
!713 = !DILocation(line: 412, column: 8, scope: !665)
!714 = !DILocation(line: 412, column: 11, scope: !665)
!715 = !DILocation(line: 413, column: 2, scope: !665)
!716 = !DILocation(line: 413, column: 8, scope: !665)
!717 = !DILocation(line: 413, column: 13, scope: !665)
!718 = !DILocation(line: 414, column: 9, scope: !665)
!719 = !DILocation(line: 414, column: 2, scope: !665)
!720 = distinct !DISubprogram(name: "parse_compression_level", scope: !2, file: !2, line: 422, type: !721, scopeLine: 423, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !36, retainedNodes: !123)
!721 = !DISubroutineType(types: !722)
!722 = !{!157, !4, !112}
!723 = !DILocalVariable(name: "opt_char", arg: 1, scope: !720, file: !2, line: 422, type: !4)
!724 = !DILocation(line: 422, column: 31, scope: !720)
!725 = !DILocalVariable(name: "arg", arg: 2, scope: !720, file: !2, line: 422, type: !112)
!726 = !DILocation(line: 422, column: 54, scope: !720)
!727 = !DILocalVariable(name: "level", scope: !720, file: !2, line: 424, type: !46)
!728 = !DILocation(line: 424, column: 16, scope: !720)
!729 = !DILocation(line: 424, column: 24, scope: !720)
!730 = !DILocation(line: 424, column: 33, scope: !720)
!731 = !DILocalVariable(name: "p", scope: !720, file: !2, line: 425, type: !112)
!732 = !DILocation(line: 425, column: 15, scope: !720)
!733 = !DILocation(line: 427, column: 6, scope: !734)
!734 = distinct !DILexicalBlock(scope: !720, file: !2, line: 427, column: 6)
!735 = !DILocation(line: 427, column: 10, scope: !734)
!736 = !DILocation(line: 427, column: 6, scope: !720)
!737 = !DILocation(line: 428, column: 7, scope: !734)
!738 = !DILocation(line: 428, column: 3, scope: !734)
!739 = !DILocation(line: 430, column: 11, scope: !740)
!740 = distinct !DILexicalBlock(scope: !720, file: !2, line: 430, column: 2)
!741 = !DILocation(line: 430, column: 9, scope: !740)
!742 = !DILocation(line: 430, column: 7, scope: !740)
!743 = !DILocation(line: 430, column: 17, scope: !744)
!744 = distinct !DILexicalBlock(scope: !740, file: !2, line: 430, column: 2)
!745 = !DILocation(line: 430, column: 16, scope: !744)
!746 = !DILocation(line: 430, column: 19, scope: !744)
!747 = !DILocation(line: 430, column: 26, scope: !744)
!748 = !DILocation(line: 430, column: 30, scope: !744)
!749 = !DILocation(line: 430, column: 29, scope: !744)
!750 = !DILocation(line: 430, column: 32, scope: !744)
!751 = !DILocation(line: 0, scope: !744)
!752 = !DILocation(line: 430, column: 2, scope: !740)
!753 = !DILocation(line: 431, column: 12, scope: !744)
!754 = !DILocation(line: 431, column: 18, scope: !744)
!755 = !DILocation(line: 431, column: 28, scope: !744)
!756 = !DILocation(line: 431, column: 27, scope: !744)
!757 = !DILocation(line: 431, column: 30, scope: !744)
!758 = !DILocation(line: 431, column: 26, scope: !744)
!759 = !DILocation(line: 431, column: 24, scope: !744)
!760 = !DILocation(line: 431, column: 9, scope: !744)
!761 = !DILocation(line: 431, column: 3, scope: !744)
!762 = !DILocation(line: 430, column: 41, scope: !744)
!763 = !DILocation(line: 430, column: 2, scope: !744)
!764 = distinct !{!764, !752, !765}
!765 = !DILocation(line: 431, column: 35, scope: !740)
!766 = !DILocation(line: 433, column: 6, scope: !767)
!767 = distinct !DILexicalBlock(scope: !720, file: !2, line: 433, column: 6)
!768 = !DILocation(line: 433, column: 12, scope: !767)
!769 = !DILocation(line: 433, column: 16, scope: !767)
!770 = !DILocation(line: 433, column: 19, scope: !767)
!771 = !DILocation(line: 433, column: 25, scope: !767)
!772 = !DILocation(line: 433, column: 30, scope: !767)
!773 = !DILocation(line: 433, column: 34, scope: !767)
!774 = !DILocation(line: 433, column: 33, scope: !767)
!775 = !DILocation(line: 433, column: 36, scope: !767)
!776 = !DILocation(line: 433, column: 6, scope: !720)
!777 = !DILocation(line: 435, column: 51, scope: !778)
!778 = distinct !DILexicalBlock(scope: !767, file: !2, line: 433, column: 45)
!779 = !DILocation(line: 435, column: 61, scope: !778)
!780 = !DILocation(line: 434, column: 3, scope: !778)
!781 = !DILocation(line: 436, column: 3, scope: !778)
!782 = !DILocation(line: 439, column: 9, scope: !720)
!783 = !DILocation(line: 439, column: 2, scope: !720)
!784 = !DILocation(line: 440, column: 1, scope: !720)
!785 = distinct !DISubprogram(name: "alloc_compressor", scope: !2, file: !2, line: 444, type: !786, scopeLine: 445, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !36, retainedNodes: !123)
!786 = !DISubroutineType(types: !787)
!787 = !{!788, !157}
!788 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !789, size: 64)
!789 = !DICompositeType(tag: DW_TAG_structure_type, name: "libdeflate_compressor", file: !790, line: 38, flags: DIFlagFwdDecl)
!790 = !DIFile(filename: "./libdeflate.h", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-3kew365d/src", checksumkind: CSK_MD5, checksum: "a38c1975a166b4592476e0a59888dd91")
!791 = !DILocalVariable(name: "level", arg: 1, scope: !785, file: !2, line: 444, type: !157)
!792 = !DILocation(line: 444, column: 22, scope: !785)
!793 = !DILocalVariable(name: "c", scope: !785, file: !2, line: 446, type: !788)
!794 = !DILocation(line: 446, column: 32, scope: !785)
!795 = !DILocation(line: 448, column: 34, scope: !785)
!796 = !DILocation(line: 448, column: 6, scope: !785)
!797 = !DILocation(line: 448, column: 4, scope: !785)
!798 = !DILocation(line: 449, column: 6, scope: !799)
!799 = distinct !DILexicalBlock(scope: !785, file: !2, line: 449, column: 6)
!800 = !DILocation(line: 449, column: 8, scope: !799)
!801 = !DILocation(line: 449, column: 6, scope: !785)
!802 = !DILocation(line: 451, column: 30, scope: !803)
!803 = distinct !DILexicalBlock(scope: !799, file: !2, line: 449, column: 17)
!804 = !DILocation(line: 450, column: 3, scope: !803)
!805 = !DILocation(line: 452, column: 2, scope: !803)
!806 = !DILocation(line: 453, column: 9, scope: !785)
!807 = !DILocation(line: 453, column: 2, scope: !785)
!808 = distinct !DISubprogram(name: "alloc_decompressor", scope: !2, file: !2, line: 458, type: !809, scopeLine: 459, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !36, retainedNodes: !123)
!809 = !DISubroutineType(types: !810)
!810 = !{!811}
!811 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !812, size: 64)
!812 = !DICompositeType(tag: DW_TAG_structure_type, name: "libdeflate_decompressor", file: !790, line: 146, flags: DIFlagFwdDecl)
!813 = !DILocalVariable(name: "d", scope: !808, file: !2, line: 460, type: !811)
!814 = !DILocation(line: 460, column: 34, scope: !808)
!815 = !DILocation(line: 462, column: 6, scope: !808)
!816 = !DILocation(line: 462, column: 4, scope: !808)
!817 = !DILocation(line: 463, column: 6, scope: !818)
!818 = distinct !DILexicalBlock(scope: !808, file: !2, line: 463, column: 6)
!819 = !DILocation(line: 463, column: 8, scope: !818)
!820 = !DILocation(line: 463, column: 6, scope: !808)
!821 = !DILocation(line: 464, column: 3, scope: !818)
!822 = !DILocation(line: 466, column: 9, scope: !808)
!823 = !DILocation(line: 466, column: 2, scope: !808)
