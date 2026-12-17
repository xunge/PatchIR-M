; ModuleID = '/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-a95k3b19/src/programs/prog_util.c'
source_filename = "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-a95k3b19/src/programs/prog_util.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%struct.__va_list_tag = type { i32, i32, ptr, ptr }
%struct.file_stream = type { i32, ptr, i8, ptr, ptr, i64 }

@suppress_warnings = global i8 0, align 1, !dbg !0
@.str = private unnamed_addr constant [14 x i8] c"Out of memory\00", align 1, !dbg !7
@prog_invocation_name = global ptr null, align 8, !dbg !90
@.str.1 = private unnamed_addr constant [15 x i8] c"standard input\00", align 1, !dbg !14
@.str.2 = private unnamed_addr constant [26 x i8] c"Can't open %s for reading\00", align 1, !dbg !19
@.str.3 = private unnamed_addr constant [16 x i8] c"standard output\00", align 1, !dbg !24
@.str.4 = private unnamed_addr constant [26 x i8] c"Can't open %s for writing\00", align 1, !dbg !29
@.str.5 = private unnamed_addr constant [39 x i8] c"%s already exists; use -f to overwrite\00", align 1, !dbg !31
@stderr = external global ptr, align 8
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
@.str.20 = private unnamed_addr constant [2 x i8] c"\0A\00", align 1, !dbg !104
@.str.21 = private unnamed_addr constant [90 x i8] c"Out of memory!  %s is too large to be processed by this program as currently implemented.\00", align 1, !dbg !109

; Function Attrs: noinline nounwind optnone uwtable
define void @msg(ptr noundef %0, ...) #0 !dbg !121 {
  %2 = alloca ptr, align 8
  %3 = alloca [1 x %struct.__va_list_tag], align 16
  store ptr %0, ptr %2, align 8
  call void @llvm.dbg.declare(metadata ptr %2, metadata !125, metadata !DIExpression()), !dbg !126
  call void @llvm.dbg.declare(metadata ptr %3, metadata !127, metadata !DIExpression()), !dbg !139
  %4 = getelementptr inbounds [1 x %struct.__va_list_tag], ptr %3, i64 0, i64 0, !dbg !140
  call void @llvm.va_start(ptr %4), !dbg !140
  %5 = load ptr, ptr %2, align 8, !dbg !141
  %6 = getelementptr inbounds [1 x %struct.__va_list_tag], ptr %3, i64 0, i64 0, !dbg !142
  call void @do_msg(ptr noundef %5, i1 noundef zeroext false, ptr noundef %6), !dbg !143
  %7 = getelementptr inbounds [1 x %struct.__va_list_tag], ptr %3, i64 0, i64 0, !dbg !144
  call void @llvm.va_end(ptr %7), !dbg !144
  ret void, !dbg !145
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start(ptr) #2

; Function Attrs: noinline nounwind optnone uwtable
define internal void @do_msg(ptr noundef %0, i1 noundef zeroext %1, ptr noundef %2) #0 !dbg !146 {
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
  %9 = call ptr @__errno_location() #10, !dbg !159
  %10 = load i32, ptr %9, align 4, !dbg !159
  store i32 %10, ptr %7, align 4, !dbg !158
  %11 = load ptr, ptr @stderr, align 8, !dbg !160
  %12 = load ptr, ptr @prog_invocation_name, align 8, !dbg !161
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
  %23 = call ptr @strerror(i32 noundef %22) #11, !dbg !172
  %24 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %21, ptr noundef @.str.19, ptr noundef %23), !dbg !173
  br label %28, !dbg !173

25:                                               ; preds = %3
  %26 = load ptr, ptr @stderr, align 8, !dbg !174
  %27 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %26, ptr noundef @.str.20), !dbg !175
  br label %28

28:                                               ; preds = %25, %20
  %29 = load i32, ptr %7, align 4, !dbg !176
  %30 = call ptr @__errno_location() #10, !dbg !177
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
define void @warn(ptr noundef %0, ...) #0 !dbg !191 {
  %2 = alloca ptr, align 8
  %3 = alloca [1 x %struct.__va_list_tag], align 16
  store ptr %0, ptr %2, align 8
  call void @llvm.dbg.declare(metadata ptr %2, metadata !192, metadata !DIExpression()), !dbg !193
  %4 = load i8, ptr @suppress_warnings, align 1, !dbg !194
  %5 = trunc i8 %4 to i1, !dbg !194
  br i1 %5, label %11, label %6, !dbg !196

6:                                                ; preds = %1
  call void @llvm.dbg.declare(metadata ptr %3, metadata !197, metadata !DIExpression()), !dbg !199
  %7 = getelementptr inbounds [1 x %struct.__va_list_tag], ptr %3, i64 0, i64 0, !dbg !200
  call void @llvm.va_start(ptr %7), !dbg !200
  %8 = load ptr, ptr %2, align 8, !dbg !201
  %9 = getelementptr inbounds [1 x %struct.__va_list_tag], ptr %3, i64 0, i64 0, !dbg !202
  call void @do_msg(ptr noundef %8, i1 noundef zeroext false, ptr noundef %9), !dbg !203
  %10 = getelementptr inbounds [1 x %struct.__va_list_tag], ptr %3, i64 0, i64 0, !dbg !204
  call void @llvm.va_end(ptr %10), !dbg !204
  br label %11, !dbg !205

11:                                               ; preds = %6, %1
  ret void, !dbg !206
}

; Function Attrs: noinline nounwind optnone uwtable
define ptr @xmalloc(i64 noundef %0) #0 !dbg !207 {
  %2 = alloca i64, align 8
  %3 = alloca ptr, align 8
  store i64 %0, ptr %2, align 8
  call void @llvm.dbg.declare(metadata ptr %2, metadata !213, metadata !DIExpression()), !dbg !214
  call void @llvm.dbg.declare(metadata ptr %3, metadata !215, metadata !DIExpression()), !dbg !216
  %4 = load i64, ptr %2, align 8, !dbg !217
  %5 = call noalias ptr @malloc(i64 noundef %4) #12, !dbg !218
  store ptr %5, ptr %3, align 8, !dbg !216
  %6 = load ptr, ptr %3, align 8, !dbg !219
  %7 = icmp eq ptr %6, null, !dbg !221
  br i1 %7, label %8, label %13, !dbg !222

8:                                                ; preds = %1
  %9 = load i64, ptr %2, align 8, !dbg !223
  %10 = icmp eq i64 %9, 0, !dbg !224
  br i1 %10, label %11, label %13, !dbg !225

11:                                               ; preds = %8
  %12 = call noalias ptr @malloc(i64 noundef 1) #12, !dbg !226
  store ptr %12, ptr %3, align 8, !dbg !227
  br label %13, !dbg !228

13:                                               ; preds = %11, %8, %1
  %14 = load ptr, ptr %3, align 8, !dbg !229
  %15 = icmp eq ptr %14, null, !dbg !231
  br i1 %15, label %16, label %17, !dbg !232

16:                                               ; preds = %13
  call void (ptr, ...) @msg(ptr noundef @.str), !dbg !233
  br label %17, !dbg !233

17:                                               ; preds = %16, %13
  %18 = load ptr, ptr %3, align 8, !dbg !234
  ret ptr %18, !dbg !235
}

; Function Attrs: nounwind allocsize(0)
declare noalias ptr @malloc(i64 noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define void @begin_program(ptr noundef %0) #0 !dbg !236 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  call void @llvm.dbg.declare(metadata ptr %2, metadata !241, metadata !DIExpression()), !dbg !242
  %3 = load ptr, ptr %2, align 8, !dbg !243
  %4 = getelementptr inbounds ptr, ptr %3, i64 0, !dbg !243
  %5 = load ptr, ptr %4, align 8, !dbg !243
  %6 = call ptr @get_filename(ptr noundef %5), !dbg !244
  store ptr %6, ptr @prog_invocation_name, align 8, !dbg !245
  ret void, !dbg !246
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @get_filename(ptr noundef %0) #0 !dbg !247 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  call void @llvm.dbg.declare(metadata ptr %3, metadata !250, metadata !DIExpression()), !dbg !251
  call void @llvm.dbg.declare(metadata ptr %4, metadata !252, metadata !DIExpression()), !dbg !253
  %5 = load ptr, ptr %3, align 8, !dbg !254
  %6 = call ptr @strrchr(ptr noundef %5, i32 noundef 47) #13, !dbg !255
  store ptr %6, ptr %4, align 8, !dbg !253
  %7 = load ptr, ptr %4, align 8, !dbg !256
  %8 = icmp ne ptr %7, null, !dbg !258
  br i1 %8, label %9, label %12, !dbg !259

9:                                                ; preds = %1
  %10 = load ptr, ptr %4, align 8, !dbg !260
  %11 = getelementptr inbounds i8, ptr %10, i64 1, !dbg !261
  store ptr %11, ptr %2, align 8, !dbg !262
  br label %14, !dbg !262

12:                                               ; preds = %1
  %13 = load ptr, ptr %3, align 8, !dbg !263
  store ptr %13, ptr %2, align 8, !dbg !264
  br label %14, !dbg !264

14:                                               ; preds = %12, %9
  %15 = load ptr, ptr %2, align 8, !dbg !265
  ret ptr %15, !dbg !265
}

; Function Attrs: noinline nounwind optnone uwtable
define i32 @xopen_for_read(ptr noundef %0, i1 noundef zeroext %1, ptr noundef %2) #0 !dbg !266 {
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca i8, align 1
  %7 = alloca ptr, align 8
  store ptr %0, ptr %5, align 8
  call void @llvm.dbg.declare(metadata ptr %5, metadata !279, metadata !DIExpression()), !dbg !280
  %8 = zext i1 %1 to i8
  store i8 %8, ptr %6, align 1
  call void @llvm.dbg.declare(metadata ptr %6, metadata !281, metadata !DIExpression()), !dbg !282
  store ptr %2, ptr %7, align 8
  call void @llvm.dbg.declare(metadata ptr %7, metadata !283, metadata !DIExpression()), !dbg !284
  %9 = load ptr, ptr %7, align 8, !dbg !285
  %10 = getelementptr inbounds %struct.file_stream, ptr %9, i32 0, i32 3, !dbg !286
  store ptr null, ptr %10, align 8, !dbg !287
  %11 = load ptr, ptr %7, align 8, !dbg !288
  %12 = getelementptr inbounds %struct.file_stream, ptr %11, i32 0, i32 4, !dbg !289
  store ptr null, ptr %12, align 8, !dbg !290
  %13 = load ptr, ptr %5, align 8, !dbg !291
  %14 = icmp eq ptr %13, null, !dbg !293
  br i1 %14, label %15, label %22, !dbg !294

15:                                               ; preds = %3
  %16 = load ptr, ptr %7, align 8, !dbg !295
  %17 = getelementptr inbounds %struct.file_stream, ptr %16, i32 0, i32 2, !dbg !297
  store i8 1, ptr %17, align 8, !dbg !298
  %18 = load ptr, ptr %7, align 8, !dbg !299
  %19 = getelementptr inbounds %struct.file_stream, ptr %18, i32 0, i32 1, !dbg !300
  store ptr @.str.1, ptr %19, align 8, !dbg !301
  %20 = load ptr, ptr %7, align 8, !dbg !302
  %21 = getelementptr inbounds %struct.file_stream, ptr %20, i32 0, i32 0, !dbg !303
  store i32 0, ptr %21, align 8, !dbg !304
  store i32 0, ptr %4, align 4, !dbg !305
  br label %57, !dbg !305

22:                                               ; preds = %3
  %23 = load ptr, ptr %7, align 8, !dbg !306
  %24 = getelementptr inbounds %struct.file_stream, ptr %23, i32 0, i32 2, !dbg !307
  store i8 0, ptr %24, align 8, !dbg !308
  %25 = load ptr, ptr %5, align 8, !dbg !309
  %26 = call ptr @quote_path(ptr noundef %25), !dbg !310
  %27 = load ptr, ptr %7, align 8, !dbg !311
  %28 = getelementptr inbounds %struct.file_stream, ptr %27, i32 0, i32 1, !dbg !312
  store ptr %26, ptr %28, align 8, !dbg !313
  %29 = load ptr, ptr %7, align 8, !dbg !314
  %30 = getelementptr inbounds %struct.file_stream, ptr %29, i32 0, i32 1, !dbg !316
  %31 = load ptr, ptr %30, align 8, !dbg !316
  %32 = icmp eq ptr %31, null, !dbg !317
  br i1 %32, label %33, label %34, !dbg !318

33:                                               ; preds = %22
  store i32 -1, ptr %4, align 4, !dbg !319
  br label %57, !dbg !319

34:                                               ; preds = %22
  %35 = load ptr, ptr %5, align 8, !dbg !320
  %36 = load i8, ptr %6, align 1, !dbg !321
  %37 = trunc i8 %36 to i1, !dbg !321
  %38 = zext i1 %37 to i64, !dbg !321
  %39 = select i1 %37, i32 0, i32 131072, !dbg !321
  %40 = or i32 2304, %39, !dbg !322
  %41 = or i32 %40, 0, !dbg !323
  %42 = call i32 (ptr, i32, ...) @open64(ptr noundef %35, i32 noundef %41), !dbg !324
  %43 = load ptr, ptr %7, align 8, !dbg !325
  %44 = getelementptr inbounds %struct.file_stream, ptr %43, i32 0, i32 0, !dbg !326
  store i32 %42, ptr %44, align 8, !dbg !327
  %45 = load ptr, ptr %7, align 8, !dbg !328
  %46 = getelementptr inbounds %struct.file_stream, ptr %45, i32 0, i32 0, !dbg !330
  %47 = load i32, ptr %46, align 8, !dbg !330
  %48 = icmp slt i32 %47, 0, !dbg !331
  br i1 %48, label %49, label %56, !dbg !332

49:                                               ; preds = %34
  %50 = load ptr, ptr %7, align 8, !dbg !333
  %51 = getelementptr inbounds %struct.file_stream, ptr %50, i32 0, i32 1, !dbg !335
  %52 = load ptr, ptr %51, align 8, !dbg !335
  call void (ptr, ...) @msg_errno(ptr noundef @.str.2, ptr noundef %52), !dbg !336
  %53 = load ptr, ptr %7, align 8, !dbg !337
  %54 = getelementptr inbounds %struct.file_stream, ptr %53, i32 0, i32 1, !dbg !338
  %55 = load ptr, ptr %54, align 8, !dbg !338
  call void @free(ptr noundef %55) #11, !dbg !339
  store i32 -1, ptr %4, align 4, !dbg !340
  br label %57, !dbg !340

56:                                               ; preds = %34
  store i32 0, ptr %4, align 4, !dbg !341
  br label %57, !dbg !341

57:                                               ; preds = %56, %49, %33, %15
  %58 = load i32, ptr %4, align 4, !dbg !342
  ret i32 %58, !dbg !342
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @quote_path(ptr noundef %0) #0 !dbg !343 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca i64, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  call void @llvm.dbg.declare(metadata ptr %3, metadata !346, metadata !DIExpression()), !dbg !347
  call void @llvm.dbg.declare(metadata ptr %4, metadata !348, metadata !DIExpression()), !dbg !349
  %6 = load ptr, ptr %3, align 8, !dbg !350
  %7 = call i64 @strlen(ptr noundef %6) #13, !dbg !351
  store i64 %7, ptr %4, align 8, !dbg !349
  call void @llvm.dbg.declare(metadata ptr %5, metadata !352, metadata !DIExpression()), !dbg !353
  %8 = load i64, ptr %4, align 8, !dbg !354
  %9 = add i64 1, %8, !dbg !355
  %10 = add i64 %9, 1, !dbg !356
  %11 = add i64 %10, 1, !dbg !357
  %12 = mul i64 %11, 1, !dbg !358
  %13 = call ptr @xmalloc(i64 noundef %12), !dbg !359
  store ptr %13, ptr %5, align 8, !dbg !360
  %14 = load ptr, ptr %5, align 8, !dbg !361
  %15 = icmp eq ptr %14, null, !dbg !363
  br i1 %15, label %16, label %17, !dbg !364

16:                                               ; preds = %1
  store ptr null, ptr %2, align 8, !dbg !365
  br label %34, !dbg !365

17:                                               ; preds = %1
  %18 = load ptr, ptr %5, align 8, !dbg !366
  %19 = getelementptr inbounds i8, ptr %18, i64 0, !dbg !366
  store i8 34, ptr %19, align 1, !dbg !367
  %20 = load ptr, ptr %5, align 8, !dbg !368
  %21 = getelementptr inbounds i8, ptr %20, i64 1, !dbg !368
  %22 = load ptr, ptr %3, align 8, !dbg !369
  %23 = load i64, ptr %4, align 8, !dbg !370
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %21, ptr align 1 %22, i64 %23, i1 false), !dbg !371
  %24 = load ptr, ptr %5, align 8, !dbg !372
  %25 = load i64, ptr %4, align 8, !dbg !373
  %26 = add i64 1, %25, !dbg !374
  %27 = getelementptr inbounds i8, ptr %24, i64 %26, !dbg !372
  store i8 34, ptr %27, align 1, !dbg !375
  %28 = load ptr, ptr %5, align 8, !dbg !376
  %29 = load i64, ptr %4, align 8, !dbg !377
  %30 = add i64 1, %29, !dbg !378
  %31 = add i64 %30, 1, !dbg !379
  %32 = getelementptr inbounds i8, ptr %28, i64 %31, !dbg !376
  store i8 0, ptr %32, align 1, !dbg !380
  %33 = load ptr, ptr %5, align 8, !dbg !381
  store ptr %33, ptr %2, align 8, !dbg !382
  br label %34, !dbg !382

34:                                               ; preds = %17, %16
  %35 = load ptr, ptr %2, align 8, !dbg !383
  ret ptr %35, !dbg !383
}

declare i32 @open64(ptr noundef, i32 noundef, ...) #4

; Function Attrs: nounwind
declare void @free(ptr noundef) #5

; Function Attrs: noinline nounwind optnone uwtable
define i32 @xopen_for_write(ptr noundef %0, i1 noundef zeroext %1, ptr noundef %2) #0 !dbg !384 {
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca i8, align 1
  %7 = alloca ptr, align 8
  %8 = alloca i32, align 4
  store ptr %0, ptr %5, align 8
  call void @llvm.dbg.declare(metadata ptr %5, metadata !385, metadata !DIExpression()), !dbg !386
  %9 = zext i1 %1 to i8
  store i8 %9, ptr %6, align 1
  call void @llvm.dbg.declare(metadata ptr %6, metadata !387, metadata !DIExpression()), !dbg !388
  store ptr %2, ptr %7, align 8
  call void @llvm.dbg.declare(metadata ptr %7, metadata !389, metadata !DIExpression()), !dbg !390
  call void @llvm.dbg.declare(metadata ptr %8, metadata !391, metadata !DIExpression()), !dbg !392
  store i32 -1, ptr %8, align 4, !dbg !392
  %10 = load ptr, ptr %7, align 8, !dbg !393
  %11 = getelementptr inbounds %struct.file_stream, ptr %10, i32 0, i32 3, !dbg !394
  store ptr null, ptr %11, align 8, !dbg !395
  %12 = load ptr, ptr %7, align 8, !dbg !396
  %13 = getelementptr inbounds %struct.file_stream, ptr %12, i32 0, i32 4, !dbg !397
  store ptr null, ptr %13, align 8, !dbg !398
  %14 = load ptr, ptr %5, align 8, !dbg !399
  %15 = icmp eq ptr %14, null, !dbg !401
  br i1 %15, label %16, label %23, !dbg !402

16:                                               ; preds = %3
  %17 = load ptr, ptr %7, align 8, !dbg !403
  %18 = getelementptr inbounds %struct.file_stream, ptr %17, i32 0, i32 2, !dbg !405
  store i8 1, ptr %18, align 8, !dbg !406
  %19 = load ptr, ptr %7, align 8, !dbg !407
  %20 = getelementptr inbounds %struct.file_stream, ptr %19, i32 0, i32 1, !dbg !408
  store ptr @.str.3, ptr %20, align 8, !dbg !409
  %21 = load ptr, ptr %7, align 8, !dbg !410
  %22 = getelementptr inbounds %struct.file_stream, ptr %21, i32 0, i32 0, !dbg !411
  store i32 1, ptr %22, align 8, !dbg !412
  store i32 0, ptr %4, align 4, !dbg !413
  br label %92, !dbg !413

23:                                               ; preds = %3
  %24 = load ptr, ptr %7, align 8, !dbg !414
  %25 = getelementptr inbounds %struct.file_stream, ptr %24, i32 0, i32 2, !dbg !415
  store i8 0, ptr %25, align 8, !dbg !416
  %26 = load ptr, ptr %5, align 8, !dbg !417
  %27 = call ptr @quote_path(ptr noundef %26), !dbg !418
  %28 = load ptr, ptr %7, align 8, !dbg !419
  %29 = getelementptr inbounds %struct.file_stream, ptr %28, i32 0, i32 1, !dbg !420
  store ptr %27, ptr %29, align 8, !dbg !421
  %30 = load ptr, ptr %7, align 8, !dbg !422
  %31 = getelementptr inbounds %struct.file_stream, ptr %30, i32 0, i32 1, !dbg !424
  %32 = load ptr, ptr %31, align 8, !dbg !424
  %33 = icmp eq ptr %32, null, !dbg !425
  br i1 %33, label %34, label %35, !dbg !426

34:                                               ; preds = %23
  br label %87, !dbg !427

35:                                               ; preds = %23
  br label %36, !dbg !428

36:                                               ; preds = %85, %35
  call void @llvm.dbg.label(metadata !429), !dbg !430
  %37 = load ptr, ptr %5, align 8, !dbg !431
  %38 = call i32 (ptr, i32, ...) @open64(ptr noundef %37, i32 noundef 131265, i32 noundef 420), !dbg !432
  %39 = load ptr, ptr %7, align 8, !dbg !433
  %40 = getelementptr inbounds %struct.file_stream, ptr %39, i32 0, i32 0, !dbg !434
  store i32 %38, ptr %40, align 8, !dbg !435
  %41 = load ptr, ptr %7, align 8, !dbg !436
  %42 = getelementptr inbounds %struct.file_stream, ptr %41, i32 0, i32 0, !dbg !438
  %43 = load i32, ptr %42, align 8, !dbg !438
  %44 = icmp slt i32 %43, 0, !dbg !439
  br i1 %44, label %45, label %86, !dbg !440

45:                                               ; preds = %36
  %46 = call ptr @__errno_location() #10, !dbg !441
  %47 = load i32, ptr %46, align 4, !dbg !441
  %48 = icmp ne i32 %47, 17, !dbg !444
  br i1 %48, label %49, label %53, !dbg !445

49:                                               ; preds = %45
  %50 = load ptr, ptr %7, align 8, !dbg !446
  %51 = getelementptr inbounds %struct.file_stream, ptr %50, i32 0, i32 1, !dbg !448
  %52 = load ptr, ptr %51, align 8, !dbg !448
  call void (ptr, ...) @msg_errno(ptr noundef @.str.4, ptr noundef %52), !dbg !449
  br label %87, !dbg !450

53:                                               ; preds = %45
  %54 = load i8, ptr %6, align 1, !dbg !451
  %55 = trunc i8 %54 to i1, !dbg !451
  br i1 %55, label %77, label %56, !dbg !453

56:                                               ; preds = %53
  %57 = call i32 @isatty(i32 noundef 2) #11, !dbg !454
  %58 = icmp ne i32 %57, 0, !dbg !454
  br i1 %58, label %59, label %62, !dbg !457

59:                                               ; preds = %56
  %60 = call i32 @isatty(i32 noundef 0) #11, !dbg !458
  %61 = icmp ne i32 %60, 0, !dbg !458
  br i1 %61, label %66, label %62, !dbg !459

62:                                               ; preds = %59, %56
  %63 = load ptr, ptr %7, align 8, !dbg !460
  %64 = getelementptr inbounds %struct.file_stream, ptr %63, i32 0, i32 1, !dbg !462
  %65 = load ptr, ptr %64, align 8, !dbg !462
  call void (ptr, ...) @warn(ptr noundef @.str.5, ptr noundef %65), !dbg !463
  store i32 -2, ptr %8, align 4, !dbg !464
  br label %87, !dbg !465

66:                                               ; preds = %59
  %67 = load ptr, ptr @stderr, align 8, !dbg !466
  %68 = load ptr, ptr @prog_invocation_name, align 8, !dbg !467
  %69 = load ptr, ptr %7, align 8, !dbg !468
  %70 = getelementptr inbounds %struct.file_stream, ptr %69, i32 0, i32 1, !dbg !469
  %71 = load ptr, ptr %70, align 8, !dbg !469
  %72 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %67, ptr noundef @.str.6, ptr noundef %68, ptr noundef %71), !dbg !470
  %73 = call i32 @getchar(), !dbg !471
  %74 = icmp ne i32 %73, 121, !dbg !473
  br i1 %74, label %75, label %76, !dbg !474

75:                                               ; preds = %66
  call void (ptr, ...) @msg(ptr noundef @.str.7), !dbg !475
  br label %87, !dbg !477

76:                                               ; preds = %66
  br label %77, !dbg !478

77:                                               ; preds = %76, %53
  %78 = load ptr, ptr %5, align 8, !dbg !479
  %79 = call i32 @unlink(ptr noundef %78) #11, !dbg !481
  %80 = icmp ne i32 %79, 0, !dbg !482
  br i1 %80, label %81, label %85, !dbg !483

81:                                               ; preds = %77
  %82 = load ptr, ptr %7, align 8, !dbg !484
  %83 = getelementptr inbounds %struct.file_stream, ptr %82, i32 0, i32 1, !dbg !486
  %84 = load ptr, ptr %83, align 8, !dbg !486
  call void (ptr, ...) @msg_errno(ptr noundef @.str.8, ptr noundef %84), !dbg !487
  br label %87, !dbg !488

85:                                               ; preds = %77
  br label %36, !dbg !489

86:                                               ; preds = %36
  store i32 0, ptr %4, align 4, !dbg !490
  br label %92, !dbg !490

87:                                               ; preds = %81, %75, %62, %49, %34
  call void @llvm.dbg.label(metadata !491), !dbg !492
  %88 = load ptr, ptr %7, align 8, !dbg !493
  %89 = getelementptr inbounds %struct.file_stream, ptr %88, i32 0, i32 1, !dbg !494
  %90 = load ptr, ptr %89, align 8, !dbg !494
  call void @free(ptr noundef %90) #11, !dbg !495
  %91 = load i32, ptr %8, align 4, !dbg !496
  store i32 %91, ptr %4, align 4, !dbg !497
  br label %92, !dbg !497

92:                                               ; preds = %87, %86, %16
  %93 = load i32, ptr %4, align 4, !dbg !498
  ret i32 %93, !dbg !498
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.label(metadata) #1

; Function Attrs: nounwind willreturn memory(none)
declare ptr @__errno_location() #6

; Function Attrs: nounwind
declare i32 @isatty(i32 noundef) #5

declare i32 @fprintf(ptr noundef, ptr noundef, ...) #4

declare i32 @getchar() #4

; Function Attrs: nounwind
declare i32 @unlink(ptr noundef) #5

; Function Attrs: noinline nounwind optnone uwtable
define i32 @map_file_contents(ptr noundef %0, i64 noundef %1) #0 !dbg !499 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca i64, align 8
  store ptr %0, ptr %4, align 8
  call void @llvm.dbg.declare(metadata ptr %4, metadata !508, metadata !DIExpression()), !dbg !509
  store i64 %1, ptr %5, align 8
  call void @llvm.dbg.declare(metadata ptr %5, metadata !510, metadata !DIExpression()), !dbg !511
  %6 = load i64, ptr %5, align 8, !dbg !512
  %7 = icmp eq i64 %6, 0, !dbg !514
  br i1 %7, label %8, label %11, !dbg !515

8:                                                ; preds = %2
  %9 = load ptr, ptr %4, align 8, !dbg !516
  %10 = call i32 @read_full_contents(ptr noundef %9), !dbg !517
  store i32 %10, ptr %3, align 4, !dbg !518
  br label %59, !dbg !518

11:                                               ; preds = %2
  %12 = load i64, ptr %5, align 8, !dbg !519
  %13 = icmp ugt i64 %12, -1, !dbg !521
  br i1 %13, label %14, label %18, !dbg !522

14:                                               ; preds = %11
  %15 = load ptr, ptr %4, align 8, !dbg !523
  %16 = getelementptr inbounds %struct.file_stream, ptr %15, i32 0, i32 1, !dbg !525
  %17 = load ptr, ptr %16, align 8, !dbg !525
  call void (ptr, ...) @msg(ptr noundef @.str.9, ptr noundef %17), !dbg !526
  store i32 -1, ptr %3, align 4, !dbg !527
  br label %59, !dbg !527

18:                                               ; preds = %11
  %19 = load i64, ptr %5, align 8, !dbg !528
  %20 = load ptr, ptr %4, align 8, !dbg !529
  %21 = getelementptr inbounds %struct.file_stream, ptr %20, i32 0, i32 0, !dbg !530
  %22 = load i32, ptr %21, align 8, !dbg !530
  %23 = call ptr @mmap64(ptr noundef null, i64 noundef %19, i32 noundef 1, i32 noundef 1, i32 noundef %22, i64 noundef 0) #11, !dbg !531
  %24 = load ptr, ptr %4, align 8, !dbg !532
  %25 = getelementptr inbounds %struct.file_stream, ptr %24, i32 0, i32 4, !dbg !533
  store ptr %23, ptr %25, align 8, !dbg !534
  %26 = load ptr, ptr %4, align 8, !dbg !535
  %27 = getelementptr inbounds %struct.file_stream, ptr %26, i32 0, i32 4, !dbg !537
  %28 = load ptr, ptr %27, align 8, !dbg !537
  %29 = icmp eq ptr %28, inttoptr (i64 -1 to ptr), !dbg !538
  br i1 %29, label %30, label %52, !dbg !539

30:                                               ; preds = %18
  %31 = load ptr, ptr %4, align 8, !dbg !540
  %32 = getelementptr inbounds %struct.file_stream, ptr %31, i32 0, i32 4, !dbg !542
  store ptr null, ptr %32, align 8, !dbg !543
  %33 = call ptr @__errno_location() #10, !dbg !544
  %34 = load i32, ptr %33, align 4, !dbg !544
  %35 = icmp eq i32 %34, 19, !dbg !546
  br i1 %35, label %36, label %39, !dbg !547

36:                                               ; preds = %30
  %37 = load ptr, ptr %4, align 8, !dbg !548
  %38 = call i32 @read_full_contents(ptr noundef %37), !dbg !549
  store i32 %38, ptr %3, align 4, !dbg !550
  br label %59, !dbg !550

39:                                               ; preds = %30
  %40 = call ptr @__errno_location() #10, !dbg !551
  %41 = load i32, ptr %40, align 4, !dbg !551
  %42 = icmp eq i32 %41, 12, !dbg !553
  br i1 %42, label %43, label %47, !dbg !554

43:                                               ; preds = %39
  %44 = load ptr, ptr %4, align 8, !dbg !555
  %45 = getelementptr inbounds %struct.file_stream, ptr %44, i32 0, i32 1, !dbg !557
  %46 = load ptr, ptr %45, align 8, !dbg !557
  call void (ptr, ...) @msg(ptr noundef @.str.9, ptr noundef %46), !dbg !558
  br label %51, !dbg !559

47:                                               ; preds = %39
  %48 = load ptr, ptr %4, align 8, !dbg !560
  %49 = getelementptr inbounds %struct.file_stream, ptr %48, i32 0, i32 1, !dbg !562
  %50 = load ptr, ptr %49, align 8, !dbg !562
  call void (ptr, ...) @msg_errno(ptr noundef @.str.10, ptr noundef %50), !dbg !563
  br label %51

51:                                               ; preds = %47, %43
  store i32 -1, ptr %3, align 4, !dbg !564
  br label %59, !dbg !564

52:                                               ; preds = %18
  %53 = load ptr, ptr %4, align 8, !dbg !565
  %54 = load ptr, ptr %4, align 8, !dbg !566
  %55 = getelementptr inbounds %struct.file_stream, ptr %54, i32 0, i32 3, !dbg !567
  store ptr %53, ptr %55, align 8, !dbg !568
  %56 = load i64, ptr %5, align 8, !dbg !569
  %57 = load ptr, ptr %4, align 8, !dbg !570
  %58 = getelementptr inbounds %struct.file_stream, ptr %57, i32 0, i32 5, !dbg !571
  store i64 %56, ptr %58, align 8, !dbg !572
  store i32 0, ptr %3, align 4, !dbg !573
  br label %59, !dbg !573

59:                                               ; preds = %52, %51, %36, %14, %8
  %60 = load i32, ptr %3, align 4, !dbg !574
  ret i32 %60, !dbg !574
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @read_full_contents(ptr noundef %0) #0 !dbg !575 {
  %2 = alloca i32, align 4
  %3 = alloca ptr, align 8
  %4 = alloca i64, align 8
  %5 = alloca i64, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i32, align 4
  %8 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  call void @llvm.dbg.declare(metadata ptr %3, metadata !578, metadata !DIExpression()), !dbg !579
  call void @llvm.dbg.declare(metadata ptr %4, metadata !580, metadata !DIExpression()), !dbg !581
  store i64 0, ptr %4, align 8, !dbg !581
  call void @llvm.dbg.declare(metadata ptr %5, metadata !582, metadata !DIExpression()), !dbg !583
  store i64 4096, ptr %5, align 8, !dbg !583
  call void @llvm.dbg.declare(metadata ptr %6, metadata !584, metadata !DIExpression()), !dbg !585
  call void @llvm.dbg.declare(metadata ptr %7, metadata !586, metadata !DIExpression()), !dbg !587
  %9 = load i64, ptr %5, align 8, !dbg !588
  %10 = call ptr @xmalloc(i64 noundef %9), !dbg !589
  store ptr %10, ptr %6, align 8, !dbg !590
  %11 = load ptr, ptr %6, align 8, !dbg !591
  %12 = icmp eq ptr %11, null, !dbg !593
  br i1 %12, label %13, label %14, !dbg !594

13:                                               ; preds = %1
  store i32 -1, ptr %2, align 4, !dbg !595
  br label %80, !dbg !595

14:                                               ; preds = %1
  br label %15, !dbg !596

15:                                               ; preds = %63, %14
  %16 = load i64, ptr %4, align 8, !dbg !597
  %17 = load i64, ptr %5, align 8, !dbg !600
  %18 = icmp eq i64 %16, %17, !dbg !601
  br i1 %18, label %19, label %45, !dbg !602

19:                                               ; preds = %15
  call void @llvm.dbg.declare(metadata ptr %8, metadata !603, metadata !DIExpression()), !dbg !605
  %20 = load i64, ptr %5, align 8, !dbg !606
  %21 = icmp eq i64 %20, -1, !dbg !608
  br i1 %21, label %22, label %23, !dbg !609

22:                                               ; preds = %19
  br label %76, !dbg !610

23:                                               ; preds = %19
  %24 = load i64, ptr %5, align 8, !dbg !611
  %25 = sub i64 -1, %24, !dbg !611
  %26 = load i64, ptr %5, align 8, !dbg !611
  %27 = icmp ule i64 %25, %26, !dbg !611
  br i1 %27, label %28, label %31, !dbg !611

28:                                               ; preds = %23
  %29 = load i64, ptr %5, align 8, !dbg !611
  %30 = sub i64 -1, %29, !dbg !611
  br label %33, !dbg !611

31:                                               ; preds = %23
  %32 = load i64, ptr %5, align 8, !dbg !611
  br label %33, !dbg !611

33:                                               ; preds = %31, %28
  %34 = phi i64 [ %30, %28 ], [ %32, %31 ], !dbg !611
  %35 = load i64, ptr %5, align 8, !dbg !612
  %36 = add i64 %35, %34, !dbg !612
  store i64 %36, ptr %5, align 8, !dbg !612
  %37 = load ptr, ptr %6, align 8, !dbg !613
  %38 = load i64, ptr %5, align 8, !dbg !614
  %39 = call ptr @realloc(ptr noundef %37, i64 noundef %38) #14, !dbg !615
  store ptr %39, ptr %8, align 8, !dbg !616
  %40 = load ptr, ptr %8, align 8, !dbg !617
  %41 = icmp eq ptr %40, null, !dbg !619
  br i1 %41, label %42, label %43, !dbg !620

42:                                               ; preds = %33
  br label %76, !dbg !621

43:                                               ; preds = %33
  %44 = load ptr, ptr %8, align 8, !dbg !622
  store ptr %44, ptr %6, align 8, !dbg !623
  br label %45, !dbg !624

45:                                               ; preds = %43, %15
  %46 = load ptr, ptr %3, align 8, !dbg !625
  %47 = load ptr, ptr %6, align 8, !dbg !626
  %48 = load i64, ptr %4, align 8, !dbg !627
  %49 = getelementptr inbounds i8, ptr %47, i64 %48, !dbg !626
  %50 = load i64, ptr %5, align 8, !dbg !628
  %51 = load i64, ptr %4, align 8, !dbg !629
  %52 = sub i64 %50, %51, !dbg !630
  %53 = call i64 @xread(ptr noundef %46, ptr noundef %49, i64 noundef %52), !dbg !631
  %54 = trunc i64 %53 to i32, !dbg !631
  store i32 %54, ptr %7, align 4, !dbg !632
  %55 = load i32, ptr %7, align 4, !dbg !633
  %56 = icmp slt i32 %55, 0, !dbg !635
  br i1 %56, label %57, label %58, !dbg !636

57:                                               ; preds = %45
  br label %73, !dbg !637

58:                                               ; preds = %45
  %59 = load i32, ptr %7, align 4, !dbg !638
  %60 = sext i32 %59 to i64, !dbg !638
  %61 = load i64, ptr %4, align 8, !dbg !639
  %62 = add i64 %61, %60, !dbg !639
  store i64 %62, ptr %4, align 8, !dbg !639
  br label %63, !dbg !640

63:                                               ; preds = %58
  %64 = load i32, ptr %7, align 4, !dbg !641
  %65 = icmp ne i32 %64, 0, !dbg !642
  br i1 %65, label %15, label %66, !dbg !640, !llvm.loop !643

66:                                               ; preds = %63
  %67 = load ptr, ptr %6, align 8, !dbg !645
  %68 = load ptr, ptr %3, align 8, !dbg !646
  %69 = getelementptr inbounds %struct.file_stream, ptr %68, i32 0, i32 4, !dbg !647
  store ptr %67, ptr %69, align 8, !dbg !648
  %70 = load i64, ptr %4, align 8, !dbg !649
  %71 = load ptr, ptr %3, align 8, !dbg !650
  %72 = getelementptr inbounds %struct.file_stream, ptr %71, i32 0, i32 5, !dbg !651
  store i64 %70, ptr %72, align 8, !dbg !652
  store i32 0, ptr %2, align 4, !dbg !653
  br label %80, !dbg !653

73:                                               ; preds = %76, %57
  call void @llvm.dbg.label(metadata !654), !dbg !655
  %74 = load ptr, ptr %6, align 8, !dbg !656
  call void @free(ptr noundef %74) #11, !dbg !657
  %75 = load i32, ptr %7, align 4, !dbg !658
  store i32 %75, ptr %2, align 4, !dbg !659
  br label %80, !dbg !659

76:                                               ; preds = %42, %22
  call void @llvm.dbg.label(metadata !660), !dbg !661
  %77 = load ptr, ptr %3, align 8, !dbg !662
  %78 = getelementptr inbounds %struct.file_stream, ptr %77, i32 0, i32 1, !dbg !663
  %79 = load ptr, ptr %78, align 8, !dbg !663
  call void (ptr, ...) @msg(ptr noundef @.str.21, ptr noundef %79), !dbg !664
  store i32 -1, ptr %7, align 4, !dbg !665
  br label %73, !dbg !666

80:                                               ; preds = %73, %66, %13
  %81 = load i32, ptr %2, align 4, !dbg !667
  ret i32 %81, !dbg !667
}

; Function Attrs: nounwind
declare ptr @mmap64(ptr noundef, i64 noundef, i32 noundef, i32 noundef, i32 noundef, i64 noundef) #5

; Function Attrs: noinline nounwind optnone uwtable
define i64 @xread(ptr noundef %0, ptr noundef %1, i64 noundef %2) #0 !dbg !668 {
  %4 = alloca i64, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i64, align 8
  %8 = alloca ptr, align 8
  %9 = alloca i64, align 8
  %10 = alloca i64, align 8
  store ptr %0, ptr %5, align 8
  call void @llvm.dbg.declare(metadata ptr %5, metadata !675, metadata !DIExpression()), !dbg !676
  store ptr %1, ptr %6, align 8
  call void @llvm.dbg.declare(metadata ptr %6, metadata !677, metadata !DIExpression()), !dbg !678
  store i64 %2, ptr %7, align 8
  call void @llvm.dbg.declare(metadata ptr %7, metadata !679, metadata !DIExpression()), !dbg !680
  call void @llvm.dbg.declare(metadata ptr %8, metadata !681, metadata !DIExpression()), !dbg !682
  %11 = load ptr, ptr %6, align 8, !dbg !683
  store ptr %11, ptr %8, align 8, !dbg !682
  call void @llvm.dbg.declare(metadata ptr %9, metadata !684, metadata !DIExpression()), !dbg !685
  %12 = load i64, ptr %7, align 8, !dbg !686
  store i64 %12, ptr %9, align 8, !dbg !685
  br label %13, !dbg !687

13:                                               ; preds = %48, %43, %3
  %14 = load i64, ptr %7, align 8, !dbg !688
  %15 = icmp ne i64 %14, 0, !dbg !689
  br i1 %15, label %16, label %55, !dbg !687

16:                                               ; preds = %13
  call void @llvm.dbg.declare(metadata ptr %10, metadata !690, metadata !DIExpression()), !dbg !692
  %17 = load ptr, ptr %5, align 8, !dbg !693
  %18 = getelementptr inbounds %struct.file_stream, ptr %17, i32 0, i32 0, !dbg !694
  %19 = load i32, ptr %18, align 8, !dbg !694
  %20 = load ptr, ptr %8, align 8, !dbg !695
  %21 = load i64, ptr %7, align 8, !dbg !696
  %22 = icmp ule i64 %21, 2147483647, !dbg !696
  br i1 %22, label %23, label %25, !dbg !696

23:                                               ; preds = %16
  %24 = load i64, ptr %7, align 8, !dbg !696
  br label %26, !dbg !696

25:                                               ; preds = %16
  br label %26, !dbg !696

26:                                               ; preds = %25, %23
  %27 = phi i64 [ %24, %23 ], [ 2147483647, %25 ], !dbg !696
  %28 = call i64 @read(i32 noundef %19, ptr noundef %20, i64 noundef %27), !dbg !697
  store i64 %28, ptr %10, align 8, !dbg !692
  %29 = load i64, ptr %10, align 8, !dbg !698
  %30 = icmp eq i64 %29, 0, !dbg !700
  br i1 %30, label %31, label %32, !dbg !701

31:                                               ; preds = %26
  br label %55, !dbg !702

32:                                               ; preds = %26
  %33 = load i64, ptr %10, align 8, !dbg !703
  %34 = icmp slt i64 %33, 0, !dbg !705
  br i1 %34, label %35, label %48, !dbg !706

35:                                               ; preds = %32
  %36 = call ptr @__errno_location() #10, !dbg !707
  %37 = load i32, ptr %36, align 4, !dbg !707
  %38 = icmp eq i32 %37, 11, !dbg !710
  br i1 %38, label %43, label %39, !dbg !711

39:                                               ; preds = %35
  %40 = call ptr @__errno_location() #10, !dbg !712
  %41 = load i32, ptr %40, align 4, !dbg !712
  %42 = icmp eq i32 %41, 4, !dbg !713
  br i1 %42, label %43, label %44, !dbg !714

43:                                               ; preds = %39, %35
  br label %13, !dbg !715, !llvm.loop !716

44:                                               ; preds = %39
  %45 = load ptr, ptr %5, align 8, !dbg !718
  %46 = getelementptr inbounds %struct.file_stream, ptr %45, i32 0, i32 1, !dbg !719
  %47 = load ptr, ptr %46, align 8, !dbg !719
  call void (ptr, ...) @msg_errno(ptr noundef @.str.11, ptr noundef %47), !dbg !720
  store i64 -1, ptr %4, align 8, !dbg !721
  br label %59, !dbg !721

48:                                               ; preds = %32
  %49 = load i64, ptr %10, align 8, !dbg !722
  %50 = load ptr, ptr %8, align 8, !dbg !723
  %51 = getelementptr inbounds i8, ptr %50, i64 %49, !dbg !723
  store ptr %51, ptr %8, align 8, !dbg !723
  %52 = load i64, ptr %10, align 8, !dbg !724
  %53 = load i64, ptr %7, align 8, !dbg !725
  %54 = sub i64 %53, %52, !dbg !725
  store i64 %54, ptr %7, align 8, !dbg !725
  br label %13, !dbg !687, !llvm.loop !716

55:                                               ; preds = %31, %13
  %56 = load i64, ptr %9, align 8, !dbg !726
  %57 = load i64, ptr %7, align 8, !dbg !727
  %58 = sub i64 %56, %57, !dbg !728
  store i64 %58, ptr %4, align 8, !dbg !729
  br label %59, !dbg !729

59:                                               ; preds = %55, %44
  %60 = load i64, ptr %4, align 8, !dbg !730
  ret i64 %60, !dbg !730
}

declare i64 @read(i32 noundef, ptr noundef, i64 noundef) #4

; Function Attrs: noinline nounwind optnone uwtable
define i32 @full_write(ptr noundef %0, ptr noundef %1, i64 noundef %2) #0 !dbg !731 {
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i64, align 8
  %8 = alloca ptr, align 8
  %9 = alloca i64, align 8
  store ptr %0, ptr %5, align 8
  call void @llvm.dbg.declare(metadata ptr %5, metadata !736, metadata !DIExpression()), !dbg !737
  store ptr %1, ptr %6, align 8
  call void @llvm.dbg.declare(metadata ptr %6, metadata !738, metadata !DIExpression()), !dbg !739
  store i64 %2, ptr %7, align 8
  call void @llvm.dbg.declare(metadata ptr %7, metadata !740, metadata !DIExpression()), !dbg !741
  call void @llvm.dbg.declare(metadata ptr %8, metadata !742, metadata !DIExpression()), !dbg !743
  %10 = load ptr, ptr %6, align 8, !dbg !744
  store ptr %10, ptr %8, align 8, !dbg !743
  br label %11, !dbg !745

11:                                               ; preds = %33, %3
  %12 = load i64, ptr %7, align 8, !dbg !746
  %13 = icmp ne i64 %12, 0, !dbg !747
  br i1 %13, label %14, label %40, !dbg !745

14:                                               ; preds = %11
  call void @llvm.dbg.declare(metadata ptr %9, metadata !748, metadata !DIExpression()), !dbg !750
  %15 = load ptr, ptr %5, align 8, !dbg !751
  %16 = getelementptr inbounds %struct.file_stream, ptr %15, i32 0, i32 0, !dbg !752
  %17 = load i32, ptr %16, align 8, !dbg !752
  %18 = load ptr, ptr %8, align 8, !dbg !753
  %19 = load i64, ptr %7, align 8, !dbg !754
  %20 = icmp ule i64 %19, 2147483647, !dbg !754
  br i1 %20, label %21, label %23, !dbg !754

21:                                               ; preds = %14
  %22 = load i64, ptr %7, align 8, !dbg !754
  br label %24, !dbg !754

23:                                               ; preds = %14
  br label %24, !dbg !754

24:                                               ; preds = %23, %21
  %25 = phi i64 [ %22, %21 ], [ 2147483647, %23 ], !dbg !754
  %26 = call i64 @write(i32 noundef %17, ptr noundef %18, i64 noundef %25), !dbg !755
  store i64 %26, ptr %9, align 8, !dbg !750
  %27 = load i64, ptr %9, align 8, !dbg !756
  %28 = icmp sle i64 %27, 0, !dbg !758
  br i1 %28, label %29, label %33, !dbg !759

29:                                               ; preds = %24
  %30 = load ptr, ptr %5, align 8, !dbg !760
  %31 = getelementptr inbounds %struct.file_stream, ptr %30, i32 0, i32 1, !dbg !762
  %32 = load ptr, ptr %31, align 8, !dbg !762
  call void (ptr, ...) @msg_errno(ptr noundef @.str.12, ptr noundef %32), !dbg !763
  store i32 -1, ptr %4, align 4, !dbg !764
  br label %41, !dbg !764

33:                                               ; preds = %24
  %34 = load i64, ptr %9, align 8, !dbg !765
  %35 = load ptr, ptr %8, align 8, !dbg !766
  %36 = getelementptr inbounds i8, ptr %35, i64 %34, !dbg !766
  store ptr %36, ptr %8, align 8, !dbg !766
  %37 = load i64, ptr %9, align 8, !dbg !767
  %38 = load i64, ptr %7, align 8, !dbg !768
  %39 = sub i64 %38, %37, !dbg !768
  store i64 %39, ptr %7, align 8, !dbg !768
  br label %11, !dbg !745, !llvm.loop !769

40:                                               ; preds = %11
  store i32 0, ptr %4, align 4, !dbg !771
  br label %41, !dbg !771

41:                                               ; preds = %40, %29
  %42 = load i32, ptr %4, align 4, !dbg !772
  ret i32 %42, !dbg !772
}

declare i64 @write(i32 noundef, ptr noundef, i64 noundef) #4

; Function Attrs: noinline nounwind optnone uwtable
define i32 @xclose(ptr noundef %0) #0 !dbg !773 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
  call void @llvm.dbg.declare(metadata ptr %2, metadata !774, metadata !DIExpression()), !dbg !775
  call void @llvm.dbg.declare(metadata ptr %3, metadata !776, metadata !DIExpression()), !dbg !777
  store i32 0, ptr %3, align 4, !dbg !777
  %4 = load ptr, ptr %2, align 8, !dbg !778
  %5 = getelementptr inbounds %struct.file_stream, ptr %4, i32 0, i32 2, !dbg !780
  %6 = load i8, ptr %5, align 8, !dbg !780
  %7 = trunc i8 %6 to i1, !dbg !780
  br i1 %7, label %22, label %8, !dbg !781

8:                                                ; preds = %1
  %9 = load ptr, ptr %2, align 8, !dbg !782
  %10 = getelementptr inbounds %struct.file_stream, ptr %9, i32 0, i32 0, !dbg !785
  %11 = load i32, ptr %10, align 8, !dbg !785
  %12 = call i32 @close(i32 noundef %11), !dbg !786
  %13 = icmp ne i32 %12, 0, !dbg !787
  br i1 %13, label %14, label %18, !dbg !788

14:                                               ; preds = %8
  %15 = load ptr, ptr %2, align 8, !dbg !789
  %16 = getelementptr inbounds %struct.file_stream, ptr %15, i32 0, i32 1, !dbg !791
  %17 = load ptr, ptr %16, align 8, !dbg !791
  call void (ptr, ...) @msg_errno(ptr noundef @.str.13, ptr noundef %17), !dbg !792
  store i32 -1, ptr %3, align 4, !dbg !793
  br label %18, !dbg !794

18:                                               ; preds = %14, %8
  %19 = load ptr, ptr %2, align 8, !dbg !795
  %20 = getelementptr inbounds %struct.file_stream, ptr %19, i32 0, i32 1, !dbg !796
  %21 = load ptr, ptr %20, align 8, !dbg !796
  call void @free(ptr noundef %21) #11, !dbg !797
  br label %22, !dbg !798

22:                                               ; preds = %18, %1
  %23 = load ptr, ptr %2, align 8, !dbg !799
  %24 = getelementptr inbounds %struct.file_stream, ptr %23, i32 0, i32 3, !dbg !801
  %25 = load ptr, ptr %24, align 8, !dbg !801
  %26 = icmp ne ptr %25, null, !dbg !802
  br i1 %26, label %27, label %37, !dbg !803

27:                                               ; preds = %22
  %28 = load ptr, ptr %2, align 8, !dbg !804
  %29 = getelementptr inbounds %struct.file_stream, ptr %28, i32 0, i32 4, !dbg !806
  %30 = load ptr, ptr %29, align 8, !dbg !806
  %31 = load ptr, ptr %2, align 8, !dbg !807
  %32 = getelementptr inbounds %struct.file_stream, ptr %31, i32 0, i32 5, !dbg !808
  %33 = load i64, ptr %32, align 8, !dbg !808
  %34 = call i32 @munmap(ptr noundef %30, i64 noundef %33) #11, !dbg !809
  %35 = load ptr, ptr %2, align 8, !dbg !810
  %36 = getelementptr inbounds %struct.file_stream, ptr %35, i32 0, i32 3, !dbg !811
  store ptr null, ptr %36, align 8, !dbg !812
  br label %41, !dbg !813

37:                                               ; preds = %22
  %38 = load ptr, ptr %2, align 8, !dbg !814
  %39 = getelementptr inbounds %struct.file_stream, ptr %38, i32 0, i32 4, !dbg !816
  %40 = load ptr, ptr %39, align 8, !dbg !816
  call void @free(ptr noundef %40) #11, !dbg !817
  br label %41

41:                                               ; preds = %37, %27
  %42 = load ptr, ptr %2, align 8, !dbg !818
  %43 = getelementptr inbounds %struct.file_stream, ptr %42, i32 0, i32 4, !dbg !819
  store ptr null, ptr %43, align 8, !dbg !820
  %44 = load ptr, ptr %2, align 8, !dbg !821
  %45 = getelementptr inbounds %struct.file_stream, ptr %44, i32 0, i32 0, !dbg !822
  store i32 -1, ptr %45, align 8, !dbg !823
  %46 = load ptr, ptr %2, align 8, !dbg !824
  %47 = getelementptr inbounds %struct.file_stream, ptr %46, i32 0, i32 1, !dbg !825
  store ptr null, ptr %47, align 8, !dbg !826
  %48 = load i32, ptr %3, align 4, !dbg !827
  ret i32 %48, !dbg !828
}

declare i32 @close(i32 noundef) #4

; Function Attrs: nounwind
declare i32 @munmap(ptr noundef, i64 noundef) #5

; Function Attrs: noinline nounwind optnone uwtable
define i32 @parse_compression_level(i8 noundef signext %0, ptr noundef %1) #0 !dbg !829 {
  %3 = alloca i32, align 4
  %4 = alloca i8, align 1
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  store i8 %0, ptr %4, align 1
  call void @llvm.dbg.declare(metadata ptr %4, metadata !832, metadata !DIExpression()), !dbg !833
  store ptr %1, ptr %5, align 8
  call void @llvm.dbg.declare(metadata ptr %5, metadata !834, metadata !DIExpression()), !dbg !835
  call void @llvm.dbg.declare(metadata ptr %6, metadata !836, metadata !DIExpression()), !dbg !837
  %7 = load ptr, ptr %5, align 8, !dbg !838
  %8 = icmp eq ptr %7, null, !dbg !840
  br i1 %8, label %9, label %10, !dbg !841

9:                                                ; preds = %2
  store ptr @.str.14, ptr %5, align 8, !dbg !842
  br label %10, !dbg !843

10:                                               ; preds = %9, %2
  %11 = load i8, ptr %4, align 1, !dbg !844
  %12 = sext i8 %11 to i32, !dbg !844
  %13 = icmp slt i32 %12, 48, !dbg !846
  br i1 %13, label %18, label %14, !dbg !847

14:                                               ; preds = %10
  %15 = load i8, ptr %4, align 1, !dbg !848
  %16 = sext i8 %15 to i32, !dbg !848
  %17 = icmp sgt i32 %16, 57, !dbg !849
  br i1 %17, label %18, label %19, !dbg !850

18:                                               ; preds = %14, %10
  br label %70, !dbg !851

19:                                               ; preds = %14
  %20 = load i8, ptr %4, align 1, !dbg !852
  %21 = sext i8 %20 to i32, !dbg !852
  %22 = sub nsw i32 %21, 48, !dbg !853
  store i32 %22, ptr %6, align 4, !dbg !854
  %23 = load ptr, ptr %5, align 8, !dbg !855
  %24 = getelementptr inbounds i8, ptr %23, i64 0, !dbg !855
  %25 = load i8, ptr %24, align 1, !dbg !855
  %26 = sext i8 %25 to i32, !dbg !855
  %27 = icmp ne i32 %26, 0, !dbg !857
  br i1 %27, label %28, label %61, !dbg !858

28:                                               ; preds = %19
  %29 = load ptr, ptr %5, align 8, !dbg !859
  %30 = getelementptr inbounds i8, ptr %29, i64 0, !dbg !859
  %31 = load i8, ptr %30, align 1, !dbg !859
  %32 = sext i8 %31 to i32, !dbg !859
  %33 = icmp slt i32 %32, 48, !dbg !862
  br i1 %33, label %40, label %34, !dbg !863

34:                                               ; preds = %28
  %35 = load ptr, ptr %5, align 8, !dbg !864
  %36 = getelementptr inbounds i8, ptr %35, i64 0, !dbg !864
  %37 = load i8, ptr %36, align 1, !dbg !864
  %38 = sext i8 %37 to i32, !dbg !864
  %39 = icmp sgt i32 %38, 57, !dbg !865
  br i1 %39, label %40, label %41, !dbg !866

40:                                               ; preds = %34, %28
  br label %70, !dbg !867

41:                                               ; preds = %34
  %42 = load ptr, ptr %5, align 8, !dbg !868
  %43 = getelementptr inbounds i8, ptr %42, i64 1, !dbg !868
  %44 = load i8, ptr %43, align 1, !dbg !868
  %45 = sext i8 %44 to i32, !dbg !868
  %46 = icmp ne i32 %45, 0, !dbg !870
  br i1 %46, label %47, label %48, !dbg !871

47:                                               ; preds = %41
  br label %70, !dbg !872

48:                                               ; preds = %41
  %49 = load i32, ptr %6, align 4, !dbg !873
  %50 = icmp eq i32 %49, 0, !dbg !875
  br i1 %50, label %51, label %52, !dbg !876

51:                                               ; preds = %48
  br label %70, !dbg !877

52:                                               ; preds = %48
  %53 = load i32, ptr %6, align 4, !dbg !878
  %54 = mul nsw i32 %53, 10, !dbg !879
  %55 = load ptr, ptr %5, align 8, !dbg !880
  %56 = getelementptr inbounds i8, ptr %55, i64 0, !dbg !880
  %57 = load i8, ptr %56, align 1, !dbg !880
  %58 = sext i8 %57 to i32, !dbg !880
  %59 = sub nsw i32 %58, 48, !dbg !881
  %60 = add nsw i32 %54, %59, !dbg !882
  store i32 %60, ptr %6, align 4, !dbg !883
  br label %61, !dbg !884

61:                                               ; preds = %52, %19
  %62 = load i32, ptr %6, align 4, !dbg !885
  %63 = icmp slt i32 %62, 0, !dbg !887
  br i1 %63, label %67, label %64, !dbg !888

64:                                               ; preds = %61
  %65 = load i32, ptr %6, align 4, !dbg !889
  %66 = icmp sgt i32 %65, 12, !dbg !890
  br i1 %66, label %67, label %68, !dbg !891

67:                                               ; preds = %64, %61
  br label %70, !dbg !892

68:                                               ; preds = %64
  %69 = load i32, ptr %6, align 4, !dbg !893
  store i32 %69, ptr %3, align 4, !dbg !894
  br label %74, !dbg !894

70:                                               ; preds = %67, %51, %47, %40, %18
  call void @llvm.dbg.label(metadata !895), !dbg !896
  %71 = load i8, ptr %4, align 1, !dbg !897
  %72 = sext i8 %71 to i32, !dbg !897
  %73 = load ptr, ptr %5, align 8, !dbg !898
  call void (ptr, ...) @msg(ptr noundef @.str.15, i32 noundef %72, ptr noundef %73), !dbg !899
  store i32 -1, ptr %3, align 4, !dbg !900
  br label %74, !dbg !900

74:                                               ; preds = %70, %68
  %75 = load i32, ptr %3, align 4, !dbg !901
  ret i32 %75, !dbg !901
}

; Function Attrs: noinline nounwind optnone uwtable
define ptr @alloc_compressor(i32 noundef %0) #0 !dbg !902 {
  %2 = alloca i32, align 4
  %3 = alloca ptr, align 8
  store i32 %0, ptr %2, align 4
  call void @llvm.dbg.declare(metadata ptr %2, metadata !908, metadata !DIExpression()), !dbg !909
  call void @llvm.dbg.declare(metadata ptr %3, metadata !910, metadata !DIExpression()), !dbg !911
  %4 = load i32, ptr %2, align 4, !dbg !912
  %5 = call ptr @libdeflate_alloc_compressor(i32 noundef %4), !dbg !913
  store ptr %5, ptr %3, align 8, !dbg !914
  %6 = load ptr, ptr %3, align 8, !dbg !915
  %7 = icmp eq ptr %6, null, !dbg !917
  br i1 %7, label %8, label %10, !dbg !918

8:                                                ; preds = %1
  %9 = load i32, ptr %2, align 4, !dbg !919
  call void (ptr, ...) @msg_errno(ptr noundef @.str.16, i32 noundef %9), !dbg !921
  br label %10, !dbg !922

10:                                               ; preds = %8, %1
  %11 = load ptr, ptr %3, align 8, !dbg !923
  ret ptr %11, !dbg !924
}

declare ptr @libdeflate_alloc_compressor(i32 noundef) #4

; Function Attrs: noinline nounwind optnone uwtable
define ptr @alloc_decompressor() #0 !dbg !925 {
  %1 = alloca ptr, align 8
  call void @llvm.dbg.declare(metadata ptr %1, metadata !930, metadata !DIExpression()), !dbg !931
  %2 = call ptr @libdeflate_alloc_decompressor(), !dbg !932
  store ptr %2, ptr %1, align 8, !dbg !933
  %3 = load ptr, ptr %1, align 8, !dbg !934
  %4 = icmp eq ptr %3, null, !dbg !936
  br i1 %4, label %5, label %6, !dbg !937

5:                                                ; preds = %0
  call void (ptr, ...) @msg_errno(ptr noundef @.str.17), !dbg !938
  br label %6, !dbg !938

6:                                                ; preds = %5, %0
  %7 = load ptr, ptr %1, align 8, !dbg !939
  ret ptr %7, !dbg !940
}

declare ptr @libdeflate_alloc_decompressor() #4

declare i32 @vfprintf(ptr noundef, ptr noundef, ptr noundef) #4

; Function Attrs: nounwind
declare ptr @strerror(i32 noundef) #5

; Function Attrs: nounwind willreturn memory(read)
declare ptr @strrchr(ptr noundef, i32 noundef) #7

; Function Attrs: nounwind willreturn memory(read)
declare i64 @strlen(ptr noundef) #7

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #8

; Function Attrs: nounwind allocsize(1)
declare ptr @realloc(ptr noundef, i64 noundef) #9

attributes #0 = { noinline nounwind optnone uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { nocallback nofree nosync nounwind willreturn }
attributes #3 = { nounwind allocsize(0) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { nounwind willreturn memory(none) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { nounwind willreturn memory(read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #8 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #9 = { nounwind allocsize(1) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #10 = { nounwind willreturn memory(none) }
attributes #11 = { nounwind }
attributes #12 = { nounwind allocsize(0) }
attributes #13 = { nounwind willreturn memory(read) }
attributes #14 = { nounwind allocsize(1) }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!115, !116, !117, !118, !119}
!llvm.ident = !{!120}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "suppress_warnings", scope: !2, file: !9, line: 60, type: !114, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !6, splitDebugInlining: false, nameTableKind: None)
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
!120 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!121 = distinct !DISubprogram(name: "msg", scope: !9, file: !9, line: 79, type: !122, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !124)
!122 = !DISubroutineType(types: !123)
!123 = !{null, !92, null}
!124 = !{}
!125 = !DILocalVariable(name: "format", arg: 1, scope: !121, file: !9, line: 79, type: !92)
!126 = !DILocation(line: 79, column: 17, scope: !121)
!127 = !DILocalVariable(name: "va", scope: !121, file: !9, line: 81, type: !128)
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
!139 = !DILocation(line: 81, column: 10, scope: !121)
!140 = !DILocation(line: 83, column: 2, scope: !121)
!141 = !DILocation(line: 84, column: 9, scope: !121)
!142 = !DILocation(line: 84, column: 24, scope: !121)
!143 = !DILocation(line: 84, column: 2, scope: !121)
!144 = !DILocation(line: 85, column: 2, scope: !121)
!145 = !DILocation(line: 86, column: 1, scope: !121)
!146 = distinct !DISubprogram(name: "do_msg", scope: !9, file: !9, line: 63, type: !147, scopeLine: 64, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !124)
!147 = !DISubroutineType(types: !148)
!148 = !{null, !92, !114, !149}
!149 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !132, size: 64)
!150 = !DILocalVariable(name: "format", arg: 1, scope: !146, file: !9, line: 63, type: !92)
!151 = !DILocation(line: 63, column: 20, scope: !146)
!152 = !DILocalVariable(name: "with_errno", arg: 2, scope: !146, file: !9, line: 63, type: !114)
!153 = !DILocation(line: 63, column: 33, scope: !146)
!154 = !DILocalVariable(name: "va", arg: 3, scope: !146, file: !9, line: 63, type: !149)
!155 = !DILocation(line: 63, column: 53, scope: !146)
!156 = !DILocalVariable(name: "saved_errno", scope: !146, file: !9, line: 65, type: !157)
!157 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!158 = !DILocation(line: 65, column: 6, scope: !146)
!159 = !DILocation(line: 65, column: 20, scope: !146)
!160 = !DILocation(line: 67, column: 10, scope: !146)
!161 = !DILocation(line: 67, column: 29, scope: !146)
!162 = !DILocation(line: 67, column: 2, scope: !146)
!163 = !DILocation(line: 68, column: 11, scope: !146)
!164 = !DILocation(line: 68, column: 19, scope: !146)
!165 = !DILocation(line: 68, column: 27, scope: !146)
!166 = !DILocation(line: 68, column: 2, scope: !146)
!167 = !DILocation(line: 69, column: 6, scope: !168)
!168 = distinct !DILexicalBlock(scope: !146, file: !9, line: 69, column: 6)
!169 = !DILocation(line: 69, column: 6, scope: !146)
!170 = !DILocation(line: 70, column: 11, scope: !168)
!171 = !DILocation(line: 70, column: 38, scope: !168)
!172 = !DILocation(line: 70, column: 29, scope: !168)
!173 = !DILocation(line: 70, column: 3, scope: !168)
!174 = !DILocation(line: 72, column: 11, scope: !168)
!175 = !DILocation(line: 72, column: 3, scope: !168)
!176 = !DILocation(line: 74, column: 10, scope: !146)
!177 = !DILocation(line: 74, column: 2, scope: !146)
!178 = !DILocation(line: 74, column: 8, scope: !146)
!179 = !DILocation(line: 75, column: 1, scope: !146)
!180 = distinct !DISubprogram(name: "msg_errno", scope: !9, file: !9, line: 90, type: !122, scopeLine: 91, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !124)
!181 = !DILocalVariable(name: "format", arg: 1, scope: !180, file: !9, line: 90, type: !92)
!182 = !DILocation(line: 90, column: 23, scope: !180)
!183 = !DILocalVariable(name: "va", scope: !180, file: !9, line: 92, type: !128)
!184 = !DILocation(line: 92, column: 10, scope: !180)
!185 = !DILocation(line: 94, column: 2, scope: !180)
!186 = !DILocation(line: 95, column: 9, scope: !180)
!187 = !DILocation(line: 95, column: 23, scope: !180)
!188 = !DILocation(line: 95, column: 2, scope: !180)
!189 = !DILocation(line: 96, column: 2, scope: !180)
!190 = !DILocation(line: 97, column: 1, scope: !180)
!191 = distinct !DISubprogram(name: "warn", scope: !9, file: !9, line: 102, type: !122, scopeLine: 103, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !124)
!192 = !DILocalVariable(name: "format", arg: 1, scope: !191, file: !9, line: 102, type: !92)
!193 = !DILocation(line: 102, column: 18, scope: !191)
!194 = !DILocation(line: 104, column: 7, scope: !195)
!195 = distinct !DILexicalBlock(scope: !191, file: !9, line: 104, column: 6)
!196 = !DILocation(line: 104, column: 6, scope: !191)
!197 = !DILocalVariable(name: "va", scope: !198, file: !9, line: 105, type: !128)
!198 = distinct !DILexicalBlock(scope: !195, file: !9, line: 104, column: 26)
!199 = !DILocation(line: 105, column: 11, scope: !198)
!200 = !DILocation(line: 107, column: 3, scope: !198)
!201 = !DILocation(line: 108, column: 10, scope: !198)
!202 = !DILocation(line: 108, column: 25, scope: !198)
!203 = !DILocation(line: 108, column: 3, scope: !198)
!204 = !DILocation(line: 109, column: 3, scope: !198)
!205 = !DILocation(line: 110, column: 2, scope: !198)
!206 = !DILocation(line: 111, column: 1, scope: !191)
!207 = distinct !DISubprogram(name: "xmalloc", scope: !9, file: !9, line: 115, type: !208, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !124)
!208 = !DISubroutineType(types: !209)
!209 = !{!5, !210}
!210 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !211, line: 18, baseType: !212)
!211 = !DIFile(filename: "/usr/lib/llvm-18/lib/clang/18/include/__stddef_size_t.h", directory: "", checksumkind: CSK_MD5, checksum: "2c44e821a2b1951cde2eb0fb2e656867")
!212 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!213 = !DILocalVariable(name: "size", arg: 1, scope: !207, file: !9, line: 115, type: !210)
!214 = !DILocation(line: 115, column: 16, scope: !207)
!215 = !DILocalVariable(name: "p", scope: !207, file: !9, line: 117, type: !5)
!216 = !DILocation(line: 117, column: 8, scope: !207)
!217 = !DILocation(line: 117, column: 19, scope: !207)
!218 = !DILocation(line: 117, column: 12, scope: !207)
!219 = !DILocation(line: 118, column: 6, scope: !220)
!220 = distinct !DILexicalBlock(scope: !207, file: !9, line: 118, column: 6)
!221 = !DILocation(line: 118, column: 8, scope: !220)
!222 = !DILocation(line: 118, column: 16, scope: !220)
!223 = !DILocation(line: 118, column: 19, scope: !220)
!224 = !DILocation(line: 118, column: 24, scope: !220)
!225 = !DILocation(line: 118, column: 6, scope: !207)
!226 = !DILocation(line: 119, column: 7, scope: !220)
!227 = !DILocation(line: 119, column: 5, scope: !220)
!228 = !DILocation(line: 119, column: 3, scope: !220)
!229 = !DILocation(line: 120, column: 6, scope: !230)
!230 = distinct !DILexicalBlock(scope: !207, file: !9, line: 120, column: 6)
!231 = !DILocation(line: 120, column: 8, scope: !230)
!232 = !DILocation(line: 120, column: 6, scope: !207)
!233 = !DILocation(line: 121, column: 3, scope: !230)
!234 = !DILocation(line: 122, column: 9, scope: !207)
!235 = !DILocation(line: 122, column: 2, scope: !207)
!236 = distinct !DISubprogram(name: "begin_program", scope: !9, file: !9, line: 147, type: !237, scopeLine: 148, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !124)
!237 = !DISubroutineType(types: !238)
!238 = !{null, !239}
!239 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !240, size: 64)
!240 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 64)
!241 = !DILocalVariable(name: "argv", arg: 1, scope: !236, file: !9, line: 147, type: !239)
!242 = !DILocation(line: 147, column: 22, scope: !236)
!243 = !DILocation(line: 149, column: 38, scope: !236)
!244 = !DILocation(line: 149, column: 25, scope: !236)
!245 = !DILocation(line: 149, column: 23, scope: !236)
!246 = !DILocation(line: 155, column: 1, scope: !236)
!247 = distinct !DISubprogram(name: "get_filename", scope: !9, file: !9, line: 133, type: !248, scopeLine: 134, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !124)
!248 = !DISubroutineType(types: !249)
!249 = !{!92, !92}
!250 = !DILocalVariable(name: "path", arg: 1, scope: !247, file: !9, line: 133, type: !92)
!251 = !DILocation(line: 133, column: 27, scope: !247)
!252 = !DILocalVariable(name: "slash", scope: !247, file: !9, line: 135, type: !92)
!253 = !DILocation(line: 135, column: 15, scope: !247)
!254 = !DILocation(line: 135, column: 32, scope: !247)
!255 = !DILocation(line: 135, column: 23, scope: !247)
!256 = !DILocation(line: 141, column: 6, scope: !257)
!257 = distinct !DILexicalBlock(scope: !247, file: !9, line: 141, column: 6)
!258 = !DILocation(line: 141, column: 12, scope: !257)
!259 = !DILocation(line: 141, column: 6, scope: !247)
!260 = !DILocation(line: 142, column: 10, scope: !257)
!261 = !DILocation(line: 142, column: 16, scope: !257)
!262 = !DILocation(line: 142, column: 3, scope: !257)
!263 = !DILocation(line: 143, column: 9, scope: !247)
!264 = !DILocation(line: 143, column: 2, scope: !247)
!265 = !DILocation(line: 144, column: 1, scope: !247)
!266 = distinct !DISubprogram(name: "xopen_for_read", scope: !9, file: !9, line: 176, type: !267, scopeLine: 177, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !124)
!267 = !DISubroutineType(types: !268)
!268 = !{!157, !92, !114, !269}
!269 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !270, size: 64)
!270 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "file_stream", file: !271, line: 150, size: 384, elements: !272)
!271 = !DIFile(filename: "programs/prog_util.h", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-a95k3b19/src", checksumkind: CSK_MD5, checksum: "616532eb03431915e156680bc988cb8e")
!272 = !{!273, !274, !275, !276, !277, !278}
!273 = !DIDerivedType(tag: DW_TAG_member, name: "fd", scope: !270, file: !271, line: 151, baseType: !157, size: 32)
!274 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !270, file: !271, line: 152, baseType: !240, size: 64, offset: 64)
!275 = !DIDerivedType(tag: DW_TAG_member, name: "is_standard_stream", scope: !270, file: !271, line: 153, baseType: !114, size: 8, offset: 128)
!276 = !DIDerivedType(tag: DW_TAG_member, name: "mmap_token", scope: !270, file: !271, line: 154, baseType: !5, size: 64, offset: 192)
!277 = !DIDerivedType(tag: DW_TAG_member, name: "mmap_mem", scope: !270, file: !271, line: 155, baseType: !5, size: 64, offset: 256)
!278 = !DIDerivedType(tag: DW_TAG_member, name: "mmap_size", scope: !270, file: !271, line: 156, baseType: !210, size: 64, offset: 320)
!279 = !DILocalVariable(name: "path", arg: 1, scope: !266, file: !9, line: 176, type: !92)
!280 = !DILocation(line: 176, column: 29, scope: !266)
!281 = !DILocalVariable(name: "symlink_ok", arg: 2, scope: !266, file: !9, line: 176, type: !114)
!282 = !DILocation(line: 176, column: 40, scope: !266)
!283 = !DILocalVariable(name: "strm", arg: 3, scope: !266, file: !9, line: 176, type: !269)
!284 = !DILocation(line: 176, column: 72, scope: !266)
!285 = !DILocation(line: 178, column: 2, scope: !266)
!286 = !DILocation(line: 178, column: 8, scope: !266)
!287 = !DILocation(line: 178, column: 19, scope: !266)
!288 = !DILocation(line: 179, column: 2, scope: !266)
!289 = !DILocation(line: 179, column: 8, scope: !266)
!290 = !DILocation(line: 179, column: 17, scope: !266)
!291 = !DILocation(line: 181, column: 6, scope: !292)
!292 = distinct !DILexicalBlock(scope: !266, file: !9, line: 181, column: 6)
!293 = !DILocation(line: 181, column: 11, scope: !292)
!294 = !DILocation(line: 181, column: 6, scope: !266)
!295 = !DILocation(line: 182, column: 3, scope: !296)
!296 = distinct !DILexicalBlock(scope: !292, file: !9, line: 181, column: 20)
!297 = !DILocation(line: 182, column: 9, scope: !296)
!298 = !DILocation(line: 182, column: 28, scope: !296)
!299 = !DILocation(line: 183, column: 3, scope: !296)
!300 = !DILocation(line: 183, column: 9, scope: !296)
!301 = !DILocation(line: 183, column: 14, scope: !296)
!302 = !DILocation(line: 184, column: 3, scope: !296)
!303 = !DILocation(line: 184, column: 9, scope: !296)
!304 = !DILocation(line: 184, column: 12, scope: !296)
!305 = !DILocation(line: 188, column: 3, scope: !296)
!306 = !DILocation(line: 191, column: 2, scope: !266)
!307 = !DILocation(line: 191, column: 8, scope: !266)
!308 = !DILocation(line: 191, column: 27, scope: !266)
!309 = !DILocation(line: 193, column: 26, scope: !266)
!310 = !DILocation(line: 193, column: 15, scope: !266)
!311 = !DILocation(line: 193, column: 2, scope: !266)
!312 = !DILocation(line: 193, column: 8, scope: !266)
!313 = !DILocation(line: 193, column: 13, scope: !266)
!314 = !DILocation(line: 194, column: 6, scope: !315)
!315 = distinct !DILexicalBlock(scope: !266, file: !9, line: 194, column: 6)
!316 = !DILocation(line: 194, column: 12, scope: !315)
!317 = !DILocation(line: 194, column: 17, scope: !315)
!318 = !DILocation(line: 194, column: 6, scope: !266)
!319 = !DILocation(line: 195, column: 3, scope: !315)
!320 = !DILocation(line: 197, column: 19, scope: !266)
!321 = !DILocation(line: 198, column: 6, scope: !266)
!322 = !DILocation(line: 197, column: 69, scope: !266)
!323 = !DILocation(line: 198, column: 35, scope: !266)
!324 = !DILocation(line: 197, column: 13, scope: !266)
!325 = !DILocation(line: 197, column: 2, scope: !266)
!326 = !DILocation(line: 197, column: 8, scope: !266)
!327 = !DILocation(line: 197, column: 11, scope: !266)
!328 = !DILocation(line: 199, column: 6, scope: !329)
!329 = distinct !DILexicalBlock(scope: !266, file: !9, line: 199, column: 6)
!330 = !DILocation(line: 199, column: 12, scope: !329)
!331 = !DILocation(line: 199, column: 15, scope: !329)
!332 = !DILocation(line: 199, column: 6, scope: !266)
!333 = !DILocation(line: 200, column: 45, scope: !334)
!334 = distinct !DILexicalBlock(scope: !329, file: !9, line: 199, column: 20)
!335 = !DILocation(line: 200, column: 51, scope: !334)
!336 = !DILocation(line: 200, column: 3, scope: !334)
!337 = !DILocation(line: 201, column: 8, scope: !334)
!338 = !DILocation(line: 201, column: 14, scope: !334)
!339 = !DILocation(line: 201, column: 3, scope: !334)
!340 = !DILocation(line: 202, column: 3, scope: !334)
!341 = !DILocation(line: 209, column: 2, scope: !266)
!342 = !DILocation(line: 210, column: 1, scope: !266)
!343 = distinct !DISubprogram(name: "quote_path", scope: !9, file: !9, line: 159, type: !344, scopeLine: 160, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !124)
!344 = !DISubroutineType(types: !345)
!345 = !{!240, !92}
!346 = !DILocalVariable(name: "path", arg: 1, scope: !343, file: !9, line: 159, type: !92)
!347 = !DILocation(line: 159, column: 25, scope: !343)
!348 = !DILocalVariable(name: "len", scope: !343, file: !9, line: 161, type: !210)
!349 = !DILocation(line: 161, column: 9, scope: !343)
!350 = !DILocation(line: 161, column: 23, scope: !343)
!351 = !DILocation(line: 161, column: 15, scope: !343)
!352 = !DILocalVariable(name: "result", scope: !343, file: !9, line: 162, type: !240)
!353 = !DILocation(line: 162, column: 9, scope: !343)
!354 = !DILocation(line: 164, column: 24, scope: !343)
!355 = !DILocation(line: 164, column: 22, scope: !343)
!356 = !DILocation(line: 164, column: 28, scope: !343)
!357 = !DILocation(line: 164, column: 32, scope: !343)
!358 = !DILocation(line: 164, column: 37, scope: !343)
!359 = !DILocation(line: 164, column: 11, scope: !343)
!360 = !DILocation(line: 164, column: 9, scope: !343)
!361 = !DILocation(line: 165, column: 6, scope: !362)
!362 = distinct !DILexicalBlock(scope: !343, file: !9, line: 165, column: 6)
!363 = !DILocation(line: 165, column: 13, scope: !362)
!364 = !DILocation(line: 165, column: 6, scope: !343)
!365 = !DILocation(line: 166, column: 3, scope: !362)
!366 = !DILocation(line: 167, column: 2, scope: !343)
!367 = !DILocation(line: 167, column: 12, scope: !343)
!368 = !DILocation(line: 168, column: 11, scope: !343)
!369 = !DILocation(line: 168, column: 22, scope: !343)
!370 = !DILocation(line: 168, column: 28, scope: !343)
!371 = !DILocation(line: 168, column: 2, scope: !343)
!372 = !DILocation(line: 169, column: 2, scope: !343)
!373 = !DILocation(line: 169, column: 13, scope: !343)
!374 = !DILocation(line: 169, column: 11, scope: !343)
!375 = !DILocation(line: 169, column: 18, scope: !343)
!376 = !DILocation(line: 170, column: 2, scope: !343)
!377 = !DILocation(line: 170, column: 13, scope: !343)
!378 = !DILocation(line: 170, column: 11, scope: !343)
!379 = !DILocation(line: 170, column: 17, scope: !343)
!380 = !DILocation(line: 170, column: 22, scope: !343)
!381 = !DILocation(line: 171, column: 9, scope: !343)
!382 = !DILocation(line: 171, column: 2, scope: !343)
!383 = !DILocation(line: 172, column: 1, scope: !343)
!384 = distinct !DISubprogram(name: "xopen_for_write", scope: !9, file: !9, line: 214, type: !267, scopeLine: 215, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !124)
!385 = !DILocalVariable(name: "path", arg: 1, scope: !384, file: !9, line: 214, type: !92)
!386 = !DILocation(line: 214, column: 30, scope: !384)
!387 = !DILocalVariable(name: "overwrite", arg: 2, scope: !384, file: !9, line: 214, type: !114)
!388 = !DILocation(line: 214, column: 41, scope: !384)
!389 = !DILocalVariable(name: "strm", arg: 3, scope: !384, file: !9, line: 214, type: !269)
!390 = !DILocation(line: 214, column: 72, scope: !384)
!391 = !DILocalVariable(name: "ret", scope: !384, file: !9, line: 216, type: !157)
!392 = !DILocation(line: 216, column: 6, scope: !384)
!393 = !DILocation(line: 218, column: 2, scope: !384)
!394 = !DILocation(line: 218, column: 8, scope: !384)
!395 = !DILocation(line: 218, column: 19, scope: !384)
!396 = !DILocation(line: 219, column: 2, scope: !384)
!397 = !DILocation(line: 219, column: 8, scope: !384)
!398 = !DILocation(line: 219, column: 17, scope: !384)
!399 = !DILocation(line: 221, column: 6, scope: !400)
!400 = distinct !DILexicalBlock(scope: !384, file: !9, line: 221, column: 6)
!401 = !DILocation(line: 221, column: 11, scope: !400)
!402 = !DILocation(line: 221, column: 6, scope: !384)
!403 = !DILocation(line: 222, column: 3, scope: !404)
!404 = distinct !DILexicalBlock(scope: !400, file: !9, line: 221, column: 20)
!405 = !DILocation(line: 222, column: 9, scope: !404)
!406 = !DILocation(line: 222, column: 28, scope: !404)
!407 = !DILocation(line: 223, column: 3, scope: !404)
!408 = !DILocation(line: 223, column: 9, scope: !404)
!409 = !DILocation(line: 223, column: 14, scope: !404)
!410 = !DILocation(line: 224, column: 3, scope: !404)
!411 = !DILocation(line: 224, column: 9, scope: !404)
!412 = !DILocation(line: 224, column: 12, scope: !404)
!413 = !DILocation(line: 228, column: 3, scope: !404)
!414 = !DILocation(line: 231, column: 2, scope: !384)
!415 = !DILocation(line: 231, column: 8, scope: !384)
!416 = !DILocation(line: 231, column: 27, scope: !384)
!417 = !DILocation(line: 233, column: 26, scope: !384)
!418 = !DILocation(line: 233, column: 15, scope: !384)
!419 = !DILocation(line: 233, column: 2, scope: !384)
!420 = !DILocation(line: 233, column: 8, scope: !384)
!421 = !DILocation(line: 233, column: 13, scope: !384)
!422 = !DILocation(line: 234, column: 6, scope: !423)
!423 = distinct !DILexicalBlock(scope: !384, file: !9, line: 234, column: 6)
!424 = !DILocation(line: 234, column: 12, scope: !423)
!425 = !DILocation(line: 234, column: 17, scope: !423)
!426 = !DILocation(line: 234, column: 6, scope: !384)
!427 = !DILocation(line: 235, column: 3, scope: !423)
!428 = !DILocation(line: 234, column: 20, scope: !423)
!429 = !DILabel(scope: !384, name: "retry", file: !9, line: 236)
!430 = !DILocation(line: 236, column: 1, scope: !384)
!431 = !DILocation(line: 237, column: 19, scope: !384)
!432 = !DILocation(line: 237, column: 13, scope: !384)
!433 = !DILocation(line: 237, column: 2, scope: !384)
!434 = !DILocation(line: 237, column: 8, scope: !384)
!435 = !DILocation(line: 237, column: 11, scope: !384)
!436 = !DILocation(line: 239, column: 6, scope: !437)
!437 = distinct !DILexicalBlock(scope: !384, file: !9, line: 239, column: 6)
!438 = !DILocation(line: 239, column: 12, scope: !437)
!439 = !DILocation(line: 239, column: 15, scope: !437)
!440 = !DILocation(line: 239, column: 6, scope: !384)
!441 = !DILocation(line: 240, column: 7, scope: !442)
!442 = distinct !DILexicalBlock(scope: !443, file: !9, line: 240, column: 7)
!443 = distinct !DILexicalBlock(scope: !437, file: !9, line: 239, column: 20)
!444 = !DILocation(line: 240, column: 13, scope: !442)
!445 = !DILocation(line: 240, column: 7, scope: !443)
!446 = !DILocation(line: 241, column: 46, scope: !447)
!447 = distinct !DILexicalBlock(scope: !442, file: !9, line: 240, column: 24)
!448 = !DILocation(line: 241, column: 52, scope: !447)
!449 = !DILocation(line: 241, column: 4, scope: !447)
!450 = !DILocation(line: 242, column: 4, scope: !447)
!451 = !DILocation(line: 244, column: 8, scope: !452)
!452 = distinct !DILexicalBlock(scope: !443, file: !9, line: 244, column: 7)
!453 = !DILocation(line: 244, column: 7, scope: !443)
!454 = !DILocation(line: 245, column: 9, scope: !455)
!455 = distinct !DILexicalBlock(scope: !456, file: !9, line: 245, column: 8)
!456 = distinct !DILexicalBlock(scope: !452, file: !9, line: 244, column: 19)
!457 = !DILocation(line: 245, column: 31, scope: !455)
!458 = !DILocation(line: 245, column: 35, scope: !455)
!459 = !DILocation(line: 245, column: 8, scope: !456)
!460 = !DILocation(line: 247, column: 10, scope: !461)
!461 = distinct !DILexicalBlock(scope: !455, file: !9, line: 245, column: 57)
!462 = !DILocation(line: 247, column: 16, scope: !461)
!463 = !DILocation(line: 246, column: 5, scope: !461)
!464 = !DILocation(line: 248, column: 9, scope: !461)
!465 = !DILocation(line: 249, column: 5, scope: !461)
!466 = !DILocation(line: 251, column: 12, scope: !456)
!467 = !DILocation(line: 253, column: 5, scope: !456)
!468 = !DILocation(line: 253, column: 27, scope: !456)
!469 = !DILocation(line: 253, column: 33, scope: !456)
!470 = !DILocation(line: 251, column: 4, scope: !456)
!471 = !DILocation(line: 254, column: 8, scope: !472)
!472 = distinct !DILexicalBlock(scope: !456, file: !9, line: 254, column: 8)
!473 = !DILocation(line: 254, column: 18, scope: !472)
!474 = !DILocation(line: 254, column: 8, scope: !456)
!475 = !DILocation(line: 255, column: 5, scope: !476)
!476 = distinct !DILexicalBlock(scope: !472, file: !9, line: 254, column: 26)
!477 = !DILocation(line: 256, column: 5, scope: !476)
!478 = !DILocation(line: 258, column: 3, scope: !456)
!479 = !DILocation(line: 259, column: 15, scope: !480)
!480 = distinct !DILexicalBlock(scope: !443, file: !9, line: 259, column: 7)
!481 = !DILocation(line: 259, column: 7, scope: !480)
!482 = !DILocation(line: 259, column: 21, scope: !480)
!483 = !DILocation(line: 259, column: 7, scope: !443)
!484 = !DILocation(line: 260, column: 38, scope: !485)
!485 = distinct !DILexicalBlock(scope: !480, file: !9, line: 259, column: 27)
!486 = !DILocation(line: 260, column: 44, scope: !485)
!487 = !DILocation(line: 260, column: 4, scope: !485)
!488 = !DILocation(line: 261, column: 4, scope: !485)
!489 = !DILocation(line: 263, column: 3, scope: !443)
!490 = !DILocation(line: 266, column: 2, scope: !384)
!491 = !DILabel(scope: !384, name: "err", file: !9, line: 268)
!492 = !DILocation(line: 268, column: 1, scope: !384)
!493 = !DILocation(line: 269, column: 7, scope: !384)
!494 = !DILocation(line: 269, column: 13, scope: !384)
!495 = !DILocation(line: 269, column: 2, scope: !384)
!496 = !DILocation(line: 270, column: 9, scope: !384)
!497 = !DILocation(line: 270, column: 2, scope: !384)
!498 = !DILocation(line: 271, column: 1, scope: !384)
!499 = distinct !DISubprogram(name: "map_file_contents", scope: !9, file: !9, line: 319, type: !500, scopeLine: 320, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !124)
!500 = !DISubroutineType(types: !501)
!501 = !{!157, !269, !502}
!502 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !503, line: 54, baseType: !504)
!503 = !DIFile(filename: "programs/../common/common_defs.h", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-a95k3b19/src", checksumkind: CSK_MD5, checksum: "8fb9924cfb41ec198685f08ad8d0a8eb")
!504 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint64_t", file: !505, line: 27, baseType: !506)
!505 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "256fcabbefa27ca8cf5e6d37525e6e16")
!506 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint64_t", file: !507, line: 45, baseType: !212)
!507 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "e1865d9fe29fe1b5ced550b7ba458f9e")
!508 = !DILocalVariable(name: "strm", arg: 1, scope: !499, file: !9, line: 319, type: !269)
!509 = !DILocation(line: 319, column: 39, scope: !499)
!510 = !DILocalVariable(name: "size", arg: 2, scope: !499, file: !9, line: 319, type: !502)
!511 = !DILocation(line: 319, column: 49, scope: !499)
!512 = !DILocation(line: 321, column: 6, scope: !513)
!513 = distinct !DILexicalBlock(scope: !499, file: !9, line: 321, column: 6)
!514 = !DILocation(line: 321, column: 11, scope: !513)
!515 = !DILocation(line: 321, column: 6, scope: !499)
!516 = !DILocation(line: 322, column: 29, scope: !513)
!517 = !DILocation(line: 322, column: 10, scope: !513)
!518 = !DILocation(line: 322, column: 3, scope: !513)
!519 = !DILocation(line: 324, column: 6, scope: !520)
!520 = distinct !DILexicalBlock(scope: !499, file: !9, line: 324, column: 6)
!521 = !DILocation(line: 324, column: 11, scope: !520)
!522 = !DILocation(line: 324, column: 6, scope: !499)
!523 = !DILocation(line: 326, column: 7, scope: !524)
!524 = distinct !DILexicalBlock(scope: !520, file: !9, line: 324, column: 23)
!525 = !DILocation(line: 326, column: 13, scope: !524)
!526 = !DILocation(line: 325, column: 3, scope: !524)
!527 = !DILocation(line: 327, column: 3, scope: !524)
!528 = !DILocation(line: 351, column: 30, scope: !499)
!529 = !DILocation(line: 351, column: 59, scope: !499)
!530 = !DILocation(line: 351, column: 65, scope: !499)
!531 = !DILocation(line: 351, column: 19, scope: !499)
!532 = !DILocation(line: 351, column: 2, scope: !499)
!533 = !DILocation(line: 351, column: 8, scope: !499)
!534 = !DILocation(line: 351, column: 17, scope: !499)
!535 = !DILocation(line: 352, column: 6, scope: !536)
!536 = distinct !DILexicalBlock(scope: !499, file: !9, line: 352, column: 6)
!537 = !DILocation(line: 352, column: 12, scope: !536)
!538 = !DILocation(line: 352, column: 21, scope: !536)
!539 = !DILocation(line: 352, column: 6, scope: !499)
!540 = !DILocation(line: 353, column: 3, scope: !541)
!541 = distinct !DILexicalBlock(scope: !536, file: !9, line: 352, column: 36)
!542 = !DILocation(line: 353, column: 9, scope: !541)
!543 = !DILocation(line: 353, column: 18, scope: !541)
!544 = !DILocation(line: 354, column: 7, scope: !545)
!545 = distinct !DILexicalBlock(scope: !541, file: !9, line: 354, column: 7)
!546 = !DILocation(line: 354, column: 13, scope: !545)
!547 = !DILocation(line: 354, column: 7, scope: !541)
!548 = !DILocation(line: 355, column: 30, scope: !545)
!549 = !DILocation(line: 355, column: 11, scope: !545)
!550 = !DILocation(line: 355, column: 4, scope: !545)
!551 = !DILocation(line: 356, column: 7, scope: !552)
!552 = distinct !DILexicalBlock(scope: !541, file: !9, line: 356, column: 7)
!553 = !DILocation(line: 356, column: 13, scope: !552)
!554 = !DILocation(line: 356, column: 7, scope: !541)
!555 = !DILocation(line: 358, column: 19, scope: !556)
!556 = distinct !DILexicalBlock(scope: !552, file: !9, line: 356, column: 24)
!557 = !DILocation(line: 358, column: 25, scope: !556)
!558 = !DILocation(line: 357, column: 4, scope: !556)
!559 = !DILocation(line: 359, column: 3, scope: !556)
!560 = !DILocation(line: 361, column: 7, scope: !561)
!561 = distinct !DILexicalBlock(scope: !552, file: !9, line: 359, column: 10)
!562 = !DILocation(line: 361, column: 13, scope: !561)
!563 = !DILocation(line: 360, column: 4, scope: !561)
!564 = !DILocation(line: 363, column: 3, scope: !541)
!565 = !DILocation(line: 369, column: 21, scope: !499)
!566 = !DILocation(line: 369, column: 2, scope: !499)
!567 = !DILocation(line: 369, column: 8, scope: !499)
!568 = !DILocation(line: 369, column: 19, scope: !499)
!569 = !DILocation(line: 372, column: 20, scope: !499)
!570 = !DILocation(line: 372, column: 2, scope: !499)
!571 = !DILocation(line: 372, column: 8, scope: !499)
!572 = !DILocation(line: 372, column: 18, scope: !499)
!573 = !DILocation(line: 373, column: 2, scope: !499)
!574 = !DILocation(line: 374, column: 1, scope: !499)
!575 = distinct !DISubprogram(name: "read_full_contents", scope: !9, file: !9, line: 275, type: !576, scopeLine: 276, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !124)
!576 = !DISubroutineType(types: !577)
!577 = !{!157, !269}
!578 = !DILocalVariable(name: "strm", arg: 1, scope: !575, file: !9, line: 275, type: !269)
!579 = !DILocation(line: 275, column: 40, scope: !575)
!580 = !DILocalVariable(name: "filled", scope: !575, file: !9, line: 277, type: !210)
!581 = !DILocation(line: 277, column: 9, scope: !575)
!582 = !DILocalVariable(name: "capacity", scope: !575, file: !9, line: 278, type: !210)
!583 = !DILocation(line: 278, column: 9, scope: !575)
!584 = !DILocalVariable(name: "buf", scope: !575, file: !9, line: 279, type: !240)
!585 = !DILocation(line: 279, column: 8, scope: !575)
!586 = !DILocalVariable(name: "ret", scope: !575, file: !9, line: 280, type: !157)
!587 = !DILocation(line: 280, column: 6, scope: !575)
!588 = !DILocation(line: 282, column: 16, scope: !575)
!589 = !DILocation(line: 282, column: 8, scope: !575)
!590 = !DILocation(line: 282, column: 6, scope: !575)
!591 = !DILocation(line: 283, column: 6, scope: !592)
!592 = distinct !DILexicalBlock(scope: !575, file: !9, line: 283, column: 6)
!593 = !DILocation(line: 283, column: 10, scope: !592)
!594 = !DILocation(line: 283, column: 6, scope: !575)
!595 = !DILocation(line: 284, column: 3, scope: !592)
!596 = !DILocation(line: 285, column: 2, scope: !575)
!597 = !DILocation(line: 286, column: 7, scope: !598)
!598 = distinct !DILexicalBlock(scope: !599, file: !9, line: 286, column: 7)
!599 = distinct !DILexicalBlock(scope: !575, file: !9, line: 285, column: 5)
!600 = !DILocation(line: 286, column: 17, scope: !598)
!601 = !DILocation(line: 286, column: 14, scope: !598)
!602 = !DILocation(line: 286, column: 7, scope: !599)
!603 = !DILocalVariable(name: "newbuf", scope: !604, file: !9, line: 287, type: !240)
!604 = distinct !DILexicalBlock(scope: !598, file: !9, line: 286, column: 27)
!605 = !DILocation(line: 287, column: 10, scope: !604)
!606 = !DILocation(line: 289, column: 8, scope: !607)
!607 = distinct !DILexicalBlock(scope: !604, file: !9, line: 289, column: 8)
!608 = !DILocation(line: 289, column: 17, scope: !607)
!609 = !DILocation(line: 289, column: 8, scope: !604)
!610 = !DILocation(line: 290, column: 5, scope: !607)
!611 = !DILocation(line: 291, column: 16, scope: !604)
!612 = !DILocation(line: 291, column: 13, scope: !604)
!613 = !DILocation(line: 292, column: 21, scope: !604)
!614 = !DILocation(line: 292, column: 26, scope: !604)
!615 = !DILocation(line: 292, column: 13, scope: !604)
!616 = !DILocation(line: 292, column: 11, scope: !604)
!617 = !DILocation(line: 293, column: 8, scope: !618)
!618 = distinct !DILexicalBlock(scope: !604, file: !9, line: 293, column: 8)
!619 = !DILocation(line: 293, column: 15, scope: !618)
!620 = !DILocation(line: 293, column: 8, scope: !604)
!621 = !DILocation(line: 294, column: 5, scope: !618)
!622 = !DILocation(line: 295, column: 10, scope: !604)
!623 = !DILocation(line: 295, column: 8, scope: !604)
!624 = !DILocation(line: 296, column: 3, scope: !604)
!625 = !DILocation(line: 297, column: 15, scope: !599)
!626 = !DILocation(line: 297, column: 22, scope: !599)
!627 = !DILocation(line: 297, column: 26, scope: !599)
!628 = !DILocation(line: 297, column: 35, scope: !599)
!629 = !DILocation(line: 297, column: 46, scope: !599)
!630 = !DILocation(line: 297, column: 44, scope: !599)
!631 = !DILocation(line: 297, column: 9, scope: !599)
!632 = !DILocation(line: 297, column: 7, scope: !599)
!633 = !DILocation(line: 298, column: 7, scope: !634)
!634 = distinct !DILexicalBlock(scope: !599, file: !9, line: 298, column: 7)
!635 = !DILocation(line: 298, column: 11, scope: !634)
!636 = !DILocation(line: 298, column: 7, scope: !599)
!637 = !DILocation(line: 299, column: 4, scope: !634)
!638 = !DILocation(line: 300, column: 13, scope: !599)
!639 = !DILocation(line: 300, column: 10, scope: !599)
!640 = !DILocation(line: 301, column: 2, scope: !599)
!641 = !DILocation(line: 301, column: 11, scope: !575)
!642 = !DILocation(line: 301, column: 15, scope: !575)
!643 = distinct !{!643, !596, !644}
!644 = !DILocation(line: 301, column: 19, scope: !575)
!645 = !DILocation(line: 303, column: 19, scope: !575)
!646 = !DILocation(line: 303, column: 2, scope: !575)
!647 = !DILocation(line: 303, column: 8, scope: !575)
!648 = !DILocation(line: 303, column: 17, scope: !575)
!649 = !DILocation(line: 304, column: 20, scope: !575)
!650 = !DILocation(line: 304, column: 2, scope: !575)
!651 = !DILocation(line: 304, column: 8, scope: !575)
!652 = !DILocation(line: 304, column: 18, scope: !575)
!653 = !DILocation(line: 305, column: 2, scope: !575)
!654 = !DILabel(scope: !575, name: "err", file: !9, line: 307)
!655 = !DILocation(line: 307, column: 1, scope: !575)
!656 = !DILocation(line: 308, column: 7, scope: !575)
!657 = !DILocation(line: 308, column: 2, scope: !575)
!658 = !DILocation(line: 309, column: 9, scope: !575)
!659 = !DILocation(line: 309, column: 2, scope: !575)
!660 = !DILabel(scope: !575, name: "oom", file: !9, line: 310)
!661 = !DILocation(line: 310, column: 1, scope: !575)
!662 = !DILocation(line: 312, column: 48, scope: !575)
!663 = !DILocation(line: 312, column: 54, scope: !575)
!664 = !DILocation(line: 311, column: 2, scope: !575)
!665 = !DILocation(line: 313, column: 6, scope: !575)
!666 = !DILocation(line: 314, column: 2, scope: !575)
!667 = !DILocation(line: 315, column: 1, scope: !575)
!668 = distinct !DISubprogram(name: "xread", scope: !9, file: !9, line: 381, type: !669, scopeLine: 382, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !124)
!669 = !DISubroutineType(types: !670)
!670 = !{!671, !269, !5, !210}
!671 = !DIDerivedType(tag: DW_TAG_typedef, name: "ssize_t", file: !672, line: 78, baseType: !673)
!672 = !DIFile(filename: "/usr/include/stdio.h", directory: "", checksumkind: CSK_MD5, checksum: "1e435c46987a169d9f9186f63a512303")
!673 = !DIDerivedType(tag: DW_TAG_typedef, name: "__ssize_t", file: !507, line: 194, baseType: !674)
!674 = !DIBasicType(name: "long", size: 64, encoding: DW_ATE_signed)
!675 = !DILocalVariable(name: "strm", arg: 1, scope: !668, file: !9, line: 381, type: !269)
!676 = !DILocation(line: 381, column: 27, scope: !668)
!677 = !DILocalVariable(name: "buf", arg: 2, scope: !668, file: !9, line: 381, type: !5)
!678 = !DILocation(line: 381, column: 39, scope: !668)
!679 = !DILocalVariable(name: "count", arg: 3, scope: !668, file: !9, line: 381, type: !210)
!680 = !DILocation(line: 381, column: 51, scope: !668)
!681 = !DILocalVariable(name: "p", scope: !668, file: !9, line: 383, type: !240)
!682 = !DILocation(line: 383, column: 8, scope: !668)
!683 = !DILocation(line: 383, column: 12, scope: !668)
!684 = !DILocalVariable(name: "orig_count", scope: !668, file: !9, line: 384, type: !210)
!685 = !DILocation(line: 384, column: 9, scope: !668)
!686 = !DILocation(line: 384, column: 22, scope: !668)
!687 = !DILocation(line: 386, column: 2, scope: !668)
!688 = !DILocation(line: 386, column: 9, scope: !668)
!689 = !DILocation(line: 386, column: 15, scope: !668)
!690 = !DILocalVariable(name: "res", scope: !691, file: !9, line: 387, type: !671)
!691 = distinct !DILexicalBlock(scope: !668, file: !9, line: 386, column: 21)
!692 = !DILocation(line: 387, column: 11, scope: !691)
!693 = !DILocation(line: 387, column: 22, scope: !691)
!694 = !DILocation(line: 387, column: 28, scope: !691)
!695 = !DILocation(line: 387, column: 32, scope: !691)
!696 = !DILocation(line: 387, column: 35, scope: !691)
!697 = !DILocation(line: 387, column: 17, scope: !691)
!698 = !DILocation(line: 388, column: 7, scope: !699)
!699 = distinct !DILexicalBlock(scope: !691, file: !9, line: 388, column: 7)
!700 = !DILocation(line: 388, column: 11, scope: !699)
!701 = !DILocation(line: 388, column: 7, scope: !691)
!702 = !DILocation(line: 389, column: 4, scope: !699)
!703 = !DILocation(line: 390, column: 7, scope: !704)
!704 = distinct !DILexicalBlock(scope: !691, file: !9, line: 390, column: 7)
!705 = !DILocation(line: 390, column: 11, scope: !704)
!706 = !DILocation(line: 390, column: 7, scope: !691)
!707 = !DILocation(line: 391, column: 8, scope: !708)
!708 = distinct !DILexicalBlock(scope: !709, file: !9, line: 391, column: 8)
!709 = distinct !DILexicalBlock(scope: !704, file: !9, line: 390, column: 16)
!710 = !DILocation(line: 391, column: 14, scope: !708)
!711 = !DILocation(line: 391, column: 24, scope: !708)
!712 = !DILocation(line: 391, column: 27, scope: !708)
!713 = !DILocation(line: 391, column: 33, scope: !708)
!714 = !DILocation(line: 391, column: 8, scope: !709)
!715 = !DILocation(line: 392, column: 5, scope: !708)
!716 = distinct !{!716, !687, !717}
!717 = !DILocation(line: 398, column: 2, scope: !668)
!718 = !DILocation(line: 393, column: 40, scope: !709)
!719 = !DILocation(line: 393, column: 46, scope: !709)
!720 = !DILocation(line: 393, column: 4, scope: !709)
!721 = !DILocation(line: 394, column: 4, scope: !709)
!722 = !DILocation(line: 396, column: 8, scope: !691)
!723 = !DILocation(line: 396, column: 5, scope: !691)
!724 = !DILocation(line: 397, column: 12, scope: !691)
!725 = !DILocation(line: 397, column: 9, scope: !691)
!726 = !DILocation(line: 399, column: 9, scope: !668)
!727 = !DILocation(line: 399, column: 22, scope: !668)
!728 = !DILocation(line: 399, column: 20, scope: !668)
!729 = !DILocation(line: 399, column: 2, scope: !668)
!730 = !DILocation(line: 400, column: 1, scope: !668)
!731 = distinct !DISubprogram(name: "full_write", scope: !9, file: !9, line: 404, type: !732, scopeLine: 405, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !124)
!732 = !DISubroutineType(types: !733)
!733 = !{!157, !269, !734, !210}
!734 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !735, size: 64)
!735 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!736 = !DILocalVariable(name: "strm", arg: 1, scope: !731, file: !9, line: 404, type: !269)
!737 = !DILocation(line: 404, column: 32, scope: !731)
!738 = !DILocalVariable(name: "buf", arg: 2, scope: !731, file: !9, line: 404, type: !734)
!739 = !DILocation(line: 404, column: 50, scope: !731)
!740 = !DILocalVariable(name: "count", arg: 3, scope: !731, file: !9, line: 404, type: !210)
!741 = !DILocation(line: 404, column: 62, scope: !731)
!742 = !DILocalVariable(name: "p", scope: !731, file: !9, line: 406, type: !92)
!743 = !DILocation(line: 406, column: 14, scope: !731)
!744 = !DILocation(line: 406, column: 18, scope: !731)
!745 = !DILocation(line: 408, column: 2, scope: !731)
!746 = !DILocation(line: 408, column: 9, scope: !731)
!747 = !DILocation(line: 408, column: 15, scope: !731)
!748 = !DILocalVariable(name: "res", scope: !749, file: !9, line: 409, type: !671)
!749 = distinct !DILexicalBlock(scope: !731, file: !9, line: 408, column: 21)
!750 = !DILocation(line: 409, column: 11, scope: !749)
!751 = !DILocation(line: 409, column: 23, scope: !749)
!752 = !DILocation(line: 409, column: 29, scope: !749)
!753 = !DILocation(line: 409, column: 33, scope: !749)
!754 = !DILocation(line: 409, column: 36, scope: !749)
!755 = !DILocation(line: 409, column: 17, scope: !749)
!756 = !DILocation(line: 410, column: 7, scope: !757)
!757 = distinct !DILexicalBlock(scope: !749, file: !9, line: 410, column: 7)
!758 = !DILocation(line: 410, column: 11, scope: !757)
!759 = !DILocation(line: 410, column: 7, scope: !749)
!760 = !DILocation(line: 411, column: 38, scope: !761)
!761 = distinct !DILexicalBlock(scope: !757, file: !9, line: 410, column: 17)
!762 = !DILocation(line: 411, column: 44, scope: !761)
!763 = !DILocation(line: 411, column: 4, scope: !761)
!764 = !DILocation(line: 412, column: 4, scope: !761)
!765 = !DILocation(line: 414, column: 8, scope: !749)
!766 = !DILocation(line: 414, column: 5, scope: !749)
!767 = !DILocation(line: 415, column: 12, scope: !749)
!768 = !DILocation(line: 415, column: 9, scope: !749)
!769 = distinct !{!769, !745, !770}
!770 = !DILocation(line: 416, column: 2, scope: !731)
!771 = !DILocation(line: 417, column: 2, scope: !731)
!772 = !DILocation(line: 418, column: 1, scope: !731)
!773 = distinct !DISubprogram(name: "xclose", scope: !9, file: !9, line: 422, type: !576, scopeLine: 423, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !124)
!774 = !DILocalVariable(name: "strm", arg: 1, scope: !773, file: !9, line: 422, type: !269)
!775 = !DILocation(line: 422, column: 28, scope: !773)
!776 = !DILocalVariable(name: "ret", scope: !773, file: !9, line: 424, type: !157)
!777 = !DILocation(line: 424, column: 6, scope: !773)
!778 = !DILocation(line: 426, column: 7, scope: !779)
!779 = distinct !DILexicalBlock(scope: !773, file: !9, line: 426, column: 6)
!780 = !DILocation(line: 426, column: 13, scope: !779)
!781 = !DILocation(line: 426, column: 6, scope: !773)
!782 = !DILocation(line: 427, column: 13, scope: !783)
!783 = distinct !DILexicalBlock(scope: !784, file: !9, line: 427, column: 7)
!784 = distinct !DILexicalBlock(scope: !779, file: !9, line: 426, column: 33)
!785 = !DILocation(line: 427, column: 19, scope: !783)
!786 = !DILocation(line: 427, column: 7, scope: !783)
!787 = !DILocation(line: 427, column: 23, scope: !783)
!788 = !DILocation(line: 427, column: 7, scope: !784)
!789 = !DILocation(line: 428, column: 35, scope: !790)
!790 = distinct !DILexicalBlock(scope: !783, file: !9, line: 427, column: 29)
!791 = !DILocation(line: 428, column: 41, scope: !790)
!792 = !DILocation(line: 428, column: 4, scope: !790)
!793 = !DILocation(line: 429, column: 8, scope: !790)
!794 = !DILocation(line: 430, column: 3, scope: !790)
!795 = !DILocation(line: 431, column: 8, scope: !784)
!796 = !DILocation(line: 431, column: 14, scope: !784)
!797 = !DILocation(line: 431, column: 3, scope: !784)
!798 = !DILocation(line: 432, column: 2, scope: !784)
!799 = !DILocation(line: 434, column: 6, scope: !800)
!800 = distinct !DILexicalBlock(scope: !773, file: !9, line: 434, column: 6)
!801 = !DILocation(line: 434, column: 12, scope: !800)
!802 = !DILocation(line: 434, column: 23, scope: !800)
!803 = !DILocation(line: 434, column: 6, scope: !773)
!804 = !DILocation(line: 439, column: 10, scope: !805)
!805 = distinct !DILexicalBlock(scope: !800, file: !9, line: 434, column: 32)
!806 = !DILocation(line: 439, column: 16, scope: !805)
!807 = !DILocation(line: 439, column: 26, scope: !805)
!808 = !DILocation(line: 439, column: 32, scope: !805)
!809 = !DILocation(line: 439, column: 3, scope: !805)
!810 = !DILocation(line: 441, column: 3, scope: !805)
!811 = !DILocation(line: 441, column: 9, scope: !805)
!812 = !DILocation(line: 441, column: 20, scope: !805)
!813 = !DILocation(line: 442, column: 2, scope: !805)
!814 = !DILocation(line: 443, column: 8, scope: !815)
!815 = distinct !DILexicalBlock(scope: !800, file: !9, line: 442, column: 9)
!816 = !DILocation(line: 443, column: 14, scope: !815)
!817 = !DILocation(line: 443, column: 3, scope: !815)
!818 = !DILocation(line: 445, column: 2, scope: !773)
!819 = !DILocation(line: 445, column: 8, scope: !773)
!820 = !DILocation(line: 445, column: 17, scope: !773)
!821 = !DILocation(line: 446, column: 2, scope: !773)
!822 = !DILocation(line: 446, column: 8, scope: !773)
!823 = !DILocation(line: 446, column: 11, scope: !773)
!824 = !DILocation(line: 447, column: 2, scope: !773)
!825 = !DILocation(line: 447, column: 8, scope: !773)
!826 = !DILocation(line: 447, column: 13, scope: !773)
!827 = !DILocation(line: 448, column: 9, scope: !773)
!828 = !DILocation(line: 448, column: 2, scope: !773)
!829 = distinct !DISubprogram(name: "parse_compression_level", scope: !9, file: !9, line: 456, type: !830, scopeLine: 457, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !124)
!830 = !DISubroutineType(types: !831)
!831 = !{!157, !11, !92}
!832 = !DILocalVariable(name: "opt_char", arg: 1, scope: !829, file: !9, line: 456, type: !11)
!833 = !DILocation(line: 456, column: 31, scope: !829)
!834 = !DILocalVariable(name: "arg", arg: 2, scope: !829, file: !9, line: 456, type: !92)
!835 = !DILocation(line: 456, column: 54, scope: !829)
!836 = !DILocalVariable(name: "level", scope: !829, file: !9, line: 458, type: !157)
!837 = !DILocation(line: 458, column: 6, scope: !829)
!838 = !DILocation(line: 460, column: 6, scope: !839)
!839 = distinct !DILexicalBlock(scope: !829, file: !9, line: 460, column: 6)
!840 = !DILocation(line: 460, column: 10, scope: !839)
!841 = !DILocation(line: 460, column: 6, scope: !829)
!842 = !DILocation(line: 461, column: 7, scope: !839)
!843 = !DILocation(line: 461, column: 3, scope: !839)
!844 = !DILocation(line: 463, column: 6, scope: !845)
!845 = distinct !DILexicalBlock(scope: !829, file: !9, line: 463, column: 6)
!846 = !DILocation(line: 463, column: 15, scope: !845)
!847 = !DILocation(line: 463, column: 21, scope: !845)
!848 = !DILocation(line: 463, column: 24, scope: !845)
!849 = !DILocation(line: 463, column: 33, scope: !845)
!850 = !DILocation(line: 463, column: 6, scope: !829)
!851 = !DILocation(line: 464, column: 3, scope: !845)
!852 = !DILocation(line: 465, column: 10, scope: !829)
!853 = !DILocation(line: 465, column: 19, scope: !829)
!854 = !DILocation(line: 465, column: 8, scope: !829)
!855 = !DILocation(line: 467, column: 6, scope: !856)
!856 = distinct !DILexicalBlock(scope: !829, file: !9, line: 467, column: 6)
!857 = !DILocation(line: 467, column: 13, scope: !856)
!858 = !DILocation(line: 467, column: 6, scope: !829)
!859 = !DILocation(line: 468, column: 7, scope: !860)
!860 = distinct !DILexicalBlock(scope: !861, file: !9, line: 468, column: 7)
!861 = distinct !DILexicalBlock(scope: !856, file: !9, line: 467, column: 22)
!862 = !DILocation(line: 468, column: 14, scope: !860)
!863 = !DILocation(line: 468, column: 20, scope: !860)
!864 = !DILocation(line: 468, column: 23, scope: !860)
!865 = !DILocation(line: 468, column: 30, scope: !860)
!866 = !DILocation(line: 468, column: 7, scope: !861)
!867 = !DILocation(line: 469, column: 4, scope: !860)
!868 = !DILocation(line: 470, column: 7, scope: !869)
!869 = distinct !DILexicalBlock(scope: !861, file: !9, line: 470, column: 7)
!870 = !DILocation(line: 470, column: 14, scope: !869)
!871 = !DILocation(line: 470, column: 7, scope: !861)
!872 = !DILocation(line: 471, column: 4, scope: !869)
!873 = !DILocation(line: 472, column: 7, scope: !874)
!874 = distinct !DILexicalBlock(scope: !861, file: !9, line: 472, column: 7)
!875 = !DILocation(line: 472, column: 13, scope: !874)
!876 = !DILocation(line: 472, column: 7, scope: !861)
!877 = !DILocation(line: 473, column: 4, scope: !874)
!878 = !DILocation(line: 474, column: 12, scope: !861)
!879 = !DILocation(line: 474, column: 18, scope: !861)
!880 = !DILocation(line: 474, column: 27, scope: !861)
!881 = !DILocation(line: 474, column: 34, scope: !861)
!882 = !DILocation(line: 474, column: 24, scope: !861)
!883 = !DILocation(line: 474, column: 9, scope: !861)
!884 = !DILocation(line: 475, column: 2, scope: !861)
!885 = !DILocation(line: 477, column: 6, scope: !886)
!886 = distinct !DILexicalBlock(scope: !829, file: !9, line: 477, column: 6)
!887 = !DILocation(line: 477, column: 12, scope: !886)
!888 = !DILocation(line: 477, column: 16, scope: !886)
!889 = !DILocation(line: 477, column: 19, scope: !886)
!890 = !DILocation(line: 477, column: 25, scope: !886)
!891 = !DILocation(line: 477, column: 6, scope: !829)
!892 = !DILocation(line: 478, column: 3, scope: !886)
!893 = !DILocation(line: 480, column: 9, scope: !829)
!894 = !DILocation(line: 480, column: 2, scope: !829)
!895 = !DILabel(scope: !829, name: "invalid", file: !9, line: 482)
!896 = !DILocation(line: 482, column: 1, scope: !829)
!897 = !DILocation(line: 484, column: 50, scope: !829)
!898 = !DILocation(line: 484, column: 60, scope: !829)
!899 = !DILocation(line: 483, column: 2, scope: !829)
!900 = !DILocation(line: 485, column: 2, scope: !829)
!901 = !DILocation(line: 486, column: 1, scope: !829)
!902 = distinct !DISubprogram(name: "alloc_compressor", scope: !9, file: !9, line: 490, type: !903, scopeLine: 491, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !124)
!903 = !DISubroutineType(types: !904)
!904 = !{!905, !157}
!905 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !906, size: 64)
!906 = !DICompositeType(tag: DW_TAG_structure_type, name: "libdeflate_compressor", file: !907, line: 58, flags: DIFlagFwdDecl)
!907 = !DIFile(filename: "./libdeflate.h", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-a95k3b19/src", checksumkind: CSK_MD5, checksum: "917b4481da63d094bd99c1935dce8f91")
!908 = !DILocalVariable(name: "level", arg: 1, scope: !902, file: !9, line: 490, type: !157)
!909 = !DILocation(line: 490, column: 22, scope: !902)
!910 = !DILocalVariable(name: "c", scope: !902, file: !9, line: 492, type: !905)
!911 = !DILocation(line: 492, column: 32, scope: !902)
!912 = !DILocation(line: 494, column: 34, scope: !902)
!913 = !DILocation(line: 494, column: 6, scope: !902)
!914 = !DILocation(line: 494, column: 4, scope: !902)
!915 = !DILocation(line: 495, column: 6, scope: !916)
!916 = distinct !DILexicalBlock(scope: !902, file: !9, line: 495, column: 6)
!917 = !DILocation(line: 495, column: 8, scope: !916)
!918 = !DILocation(line: 495, column: 6, scope: !902)
!919 = !DILocation(line: 497, column: 30, scope: !920)
!920 = distinct !DILexicalBlock(scope: !916, file: !9, line: 495, column: 17)
!921 = !DILocation(line: 496, column: 3, scope: !920)
!922 = !DILocation(line: 498, column: 2, scope: !920)
!923 = !DILocation(line: 499, column: 9, scope: !902)
!924 = !DILocation(line: 499, column: 2, scope: !902)
!925 = distinct !DISubprogram(name: "alloc_decompressor", scope: !9, file: !9, line: 504, type: !926, scopeLine: 505, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !124)
!926 = !DISubroutineType(types: !927)
!927 = !{!928}
!928 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !929, size: 64)
!929 = !DICompositeType(tag: DW_TAG_structure_type, name: "libdeflate_decompressor", file: !907, line: 170, flags: DIFlagFwdDecl)
!930 = !DILocalVariable(name: "d", scope: !925, file: !9, line: 506, type: !928)
!931 = !DILocation(line: 506, column: 34, scope: !925)
!932 = !DILocation(line: 508, column: 6, scope: !925)
!933 = !DILocation(line: 508, column: 4, scope: !925)
!934 = !DILocation(line: 509, column: 6, scope: !935)
!935 = distinct !DILexicalBlock(scope: !925, file: !9, line: 509, column: 6)
!936 = !DILocation(line: 509, column: 8, scope: !935)
!937 = !DILocation(line: 509, column: 6, scope: !925)
!938 = !DILocation(line: 510, column: 3, scope: !935)
!939 = !DILocation(line: 512, column: 9, scope: !925)
!940 = !DILocation(line: 512, column: 2, scope: !925)
