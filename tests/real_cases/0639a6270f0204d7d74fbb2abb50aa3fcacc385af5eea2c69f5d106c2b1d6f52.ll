; ModuleID = '/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-re47mvcc/src/programs/prog_util.c'
source_filename = "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-re47mvcc/src/programs/prog_util.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%struct.__va_list_tag = type { i32, i32, ptr, ptr }
%struct.file_stream = type { i32, ptr, i8, ptr, ptr, i64 }

@.str = private unnamed_addr constant [14 x i8] c"Out of memory\00", align 1, !dbg !0
@prog_invocation_name = global ptr null, align 8, !dbg !7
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
@.str.18 = private unnamed_addr constant [5 x i8] c"%s: \00", align 1, !dbg !90
@.str.19 = private unnamed_addr constant [6 x i8] c": %s\0A\00", align 1, !dbg !95
@.str.20 = private unnamed_addr constant [2 x i8] c"\0A\00", align 1, !dbg !100
@.str.21 = private unnamed_addr constant [90 x i8] c"Out of memory!  %s is too large to be processed by this program as currently implemented.\00", align 1, !dbg !105

; Function Attrs: noinline nounwind optnone uwtable
define void @msg(ptr noundef %0, ...) #0 !dbg !118 {
  %2 = alloca ptr, align 8
  %3 = alloca [1 x %struct.__va_list_tag], align 16
  store ptr %0, ptr %2, align 8
  call void @llvm.dbg.declare(metadata ptr %2, metadata !122, metadata !DIExpression()), !dbg !123
  call void @llvm.dbg.declare(metadata ptr %3, metadata !124, metadata !DIExpression()), !dbg !136
  %4 = getelementptr inbounds [1 x %struct.__va_list_tag], ptr %3, i64 0, i64 0, !dbg !137
  call void @llvm.va_start(ptr %4), !dbg !137
  %5 = load ptr, ptr %2, align 8, !dbg !138
  %6 = getelementptr inbounds [1 x %struct.__va_list_tag], ptr %3, i64 0, i64 0, !dbg !139
  call void @do_msg(ptr noundef %5, i1 noundef zeroext false, ptr noundef %6), !dbg !140
  %7 = getelementptr inbounds [1 x %struct.__va_list_tag], ptr %3, i64 0, i64 0, !dbg !141
  call void @llvm.va_end(ptr %7), !dbg !141
  ret void, !dbg !142
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start(ptr) #2

; Function Attrs: noinline nounwind optnone uwtable
define internal void @do_msg(ptr noundef %0, i1 noundef zeroext %1, ptr noundef %2) #0 !dbg !143 {
  %4 = alloca ptr, align 8
  %5 = alloca i8, align 1
  %6 = alloca ptr, align 8
  %7 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  call void @llvm.dbg.declare(metadata ptr %4, metadata !148, metadata !DIExpression()), !dbg !149
  %8 = zext i1 %1 to i8
  store i8 %8, ptr %5, align 1
  call void @llvm.dbg.declare(metadata ptr %5, metadata !150, metadata !DIExpression()), !dbg !151
  store ptr %2, ptr %6, align 8
  call void @llvm.dbg.declare(metadata ptr %6, metadata !152, metadata !DIExpression()), !dbg !153
  call void @llvm.dbg.declare(metadata ptr %7, metadata !154, metadata !DIExpression()), !dbg !156
  %9 = call ptr @__errno_location() #10, !dbg !157
  %10 = load i32, ptr %9, align 4, !dbg !157
  store i32 %10, ptr %7, align 4, !dbg !156
  %11 = load ptr, ptr @stderr, align 8, !dbg !158
  %12 = load ptr, ptr @prog_invocation_name, align 8, !dbg !159
  %13 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %11, ptr noundef @.str.18, ptr noundef %12), !dbg !160
  %14 = load ptr, ptr @stderr, align 8, !dbg !161
  %15 = load ptr, ptr %4, align 8, !dbg !162
  %16 = load ptr, ptr %6, align 8, !dbg !163
  %17 = call i32 @vfprintf(ptr noundef %14, ptr noundef %15, ptr noundef %16), !dbg !164
  %18 = load i8, ptr %5, align 1, !dbg !165
  %19 = trunc i8 %18 to i1, !dbg !165
  br i1 %19, label %20, label %25, !dbg !167

20:                                               ; preds = %3
  %21 = load ptr, ptr @stderr, align 8, !dbg !168
  %22 = load i32, ptr %7, align 4, !dbg !169
  %23 = call ptr @strerror(i32 noundef %22) #11, !dbg !170
  %24 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %21, ptr noundef @.str.19, ptr noundef %23), !dbg !171
  br label %28, !dbg !171

25:                                               ; preds = %3
  %26 = load ptr, ptr @stderr, align 8, !dbg !172
  %27 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %26, ptr noundef @.str.20), !dbg !173
  br label %28

28:                                               ; preds = %25, %20
  %29 = load i32, ptr %7, align 4, !dbg !174
  %30 = call ptr @__errno_location() #10, !dbg !175
  store i32 %29, ptr %30, align 4, !dbg !176
  ret void, !dbg !177
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end(ptr) #2

; Function Attrs: noinline nounwind optnone uwtable
define void @msg_errno(ptr noundef %0, ...) #0 !dbg !178 {
  %2 = alloca ptr, align 8
  %3 = alloca [1 x %struct.__va_list_tag], align 16
  store ptr %0, ptr %2, align 8
  call void @llvm.dbg.declare(metadata ptr %2, metadata !179, metadata !DIExpression()), !dbg !180
  call void @llvm.dbg.declare(metadata ptr %3, metadata !181, metadata !DIExpression()), !dbg !182
  %4 = getelementptr inbounds [1 x %struct.__va_list_tag], ptr %3, i64 0, i64 0, !dbg !183
  call void @llvm.va_start(ptr %4), !dbg !183
  %5 = load ptr, ptr %2, align 8, !dbg !184
  %6 = getelementptr inbounds [1 x %struct.__va_list_tag], ptr %3, i64 0, i64 0, !dbg !185
  call void @do_msg(ptr noundef %5, i1 noundef zeroext true, ptr noundef %6), !dbg !186
  %7 = getelementptr inbounds [1 x %struct.__va_list_tag], ptr %3, i64 0, i64 0, !dbg !187
  call void @llvm.va_end(ptr %7), !dbg !187
  ret void, !dbg !188
}

; Function Attrs: noinline nounwind optnone uwtable
define ptr @xmalloc(i64 noundef %0) #0 !dbg !189 {
  %2 = alloca i64, align 8
  %3 = alloca ptr, align 8
  store i64 %0, ptr %2, align 8
  call void @llvm.dbg.declare(metadata ptr %2, metadata !195, metadata !DIExpression()), !dbg !196
  call void @llvm.dbg.declare(metadata ptr %3, metadata !197, metadata !DIExpression()), !dbg !198
  %4 = load i64, ptr %2, align 8, !dbg !199
  %5 = call noalias ptr @malloc(i64 noundef %4) #12, !dbg !200
  store ptr %5, ptr %3, align 8, !dbg !198
  %6 = load ptr, ptr %3, align 8, !dbg !201
  %7 = icmp eq ptr %6, null, !dbg !203
  br i1 %7, label %8, label %13, !dbg !204

8:                                                ; preds = %1
  %9 = load i64, ptr %2, align 8, !dbg !205
  %10 = icmp eq i64 %9, 0, !dbg !206
  br i1 %10, label %11, label %13, !dbg !207

11:                                               ; preds = %8
  %12 = call noalias ptr @malloc(i64 noundef 1) #12, !dbg !208
  store ptr %12, ptr %3, align 8, !dbg !209
  br label %13, !dbg !210

13:                                               ; preds = %11, %8, %1
  %14 = load ptr, ptr %3, align 8, !dbg !211
  %15 = icmp eq ptr %14, null, !dbg !213
  br i1 %15, label %16, label %17, !dbg !214

16:                                               ; preds = %13
  call void (ptr, ...) @msg(ptr noundef @.str), !dbg !215
  br label %17, !dbg !215

17:                                               ; preds = %16, %13
  %18 = load ptr, ptr %3, align 8, !dbg !216
  ret ptr %18, !dbg !217
}

; Function Attrs: nounwind allocsize(0)
declare noalias ptr @malloc(i64 noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define void @begin_program(ptr noundef %0) #0 !dbg !218 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  call void @llvm.dbg.declare(metadata ptr %2, metadata !223, metadata !DIExpression()), !dbg !224
  %3 = load ptr, ptr %2, align 8, !dbg !225
  %4 = getelementptr inbounds ptr, ptr %3, i64 0, !dbg !225
  %5 = load ptr, ptr %4, align 8, !dbg !225
  %6 = call ptr @get_filename(ptr noundef %5), !dbg !226
  store ptr %6, ptr @prog_invocation_name, align 8, !dbg !227
  ret void, !dbg !228
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @get_filename(ptr noundef %0) #0 !dbg !229 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  call void @llvm.dbg.declare(metadata ptr %3, metadata !232, metadata !DIExpression()), !dbg !233
  call void @llvm.dbg.declare(metadata ptr %4, metadata !234, metadata !DIExpression()), !dbg !235
  %5 = load ptr, ptr %3, align 8, !dbg !236
  %6 = call ptr @strrchr(ptr noundef %5, i32 noundef 47) #13, !dbg !237
  store ptr %6, ptr %4, align 8, !dbg !235
  %7 = load ptr, ptr %4, align 8, !dbg !238
  %8 = icmp ne ptr %7, null, !dbg !240
  br i1 %8, label %9, label %12, !dbg !241

9:                                                ; preds = %1
  %10 = load ptr, ptr %4, align 8, !dbg !242
  %11 = getelementptr inbounds i8, ptr %10, i64 1, !dbg !243
  store ptr %11, ptr %2, align 8, !dbg !244
  br label %14, !dbg !244

12:                                               ; preds = %1
  %13 = load ptr, ptr %3, align 8, !dbg !245
  store ptr %13, ptr %2, align 8, !dbg !246
  br label %14, !dbg !246

14:                                               ; preds = %12, %9
  %15 = load ptr, ptr %2, align 8, !dbg !247
  ret ptr %15, !dbg !247
}

; Function Attrs: noinline nounwind optnone uwtable
define i32 @xopen_for_read(ptr noundef %0, i1 noundef zeroext %1, ptr noundef %2) #0 !dbg !248 {
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca i8, align 1
  %7 = alloca ptr, align 8
  store ptr %0, ptr %5, align 8
  call void @llvm.dbg.declare(metadata ptr %5, metadata !261, metadata !DIExpression()), !dbg !262
  %8 = zext i1 %1 to i8
  store i8 %8, ptr %6, align 1
  call void @llvm.dbg.declare(metadata ptr %6, metadata !263, metadata !DIExpression()), !dbg !264
  store ptr %2, ptr %7, align 8
  call void @llvm.dbg.declare(metadata ptr %7, metadata !265, metadata !DIExpression()), !dbg !266
  %9 = load ptr, ptr %7, align 8, !dbg !267
  %10 = getelementptr inbounds %struct.file_stream, ptr %9, i32 0, i32 3, !dbg !268
  store ptr null, ptr %10, align 8, !dbg !269
  %11 = load ptr, ptr %7, align 8, !dbg !270
  %12 = getelementptr inbounds %struct.file_stream, ptr %11, i32 0, i32 4, !dbg !271
  store ptr null, ptr %12, align 8, !dbg !272
  %13 = load ptr, ptr %5, align 8, !dbg !273
  %14 = icmp eq ptr %13, null, !dbg !275
  br i1 %14, label %15, label %22, !dbg !276

15:                                               ; preds = %3
  %16 = load ptr, ptr %7, align 8, !dbg !277
  %17 = getelementptr inbounds %struct.file_stream, ptr %16, i32 0, i32 2, !dbg !279
  store i8 1, ptr %17, align 8, !dbg !280
  %18 = load ptr, ptr %7, align 8, !dbg !281
  %19 = getelementptr inbounds %struct.file_stream, ptr %18, i32 0, i32 1, !dbg !282
  store ptr @.str.1, ptr %19, align 8, !dbg !283
  %20 = load ptr, ptr %7, align 8, !dbg !284
  %21 = getelementptr inbounds %struct.file_stream, ptr %20, i32 0, i32 0, !dbg !285
  store i32 0, ptr %21, align 8, !dbg !286
  store i32 0, ptr %4, align 4, !dbg !287
  br label %57, !dbg !287

22:                                               ; preds = %3
  %23 = load ptr, ptr %7, align 8, !dbg !288
  %24 = getelementptr inbounds %struct.file_stream, ptr %23, i32 0, i32 2, !dbg !289
  store i8 0, ptr %24, align 8, !dbg !290
  %25 = load ptr, ptr %5, align 8, !dbg !291
  %26 = call ptr @quote_path(ptr noundef %25), !dbg !292
  %27 = load ptr, ptr %7, align 8, !dbg !293
  %28 = getelementptr inbounds %struct.file_stream, ptr %27, i32 0, i32 1, !dbg !294
  store ptr %26, ptr %28, align 8, !dbg !295
  %29 = load ptr, ptr %7, align 8, !dbg !296
  %30 = getelementptr inbounds %struct.file_stream, ptr %29, i32 0, i32 1, !dbg !298
  %31 = load ptr, ptr %30, align 8, !dbg !298
  %32 = icmp eq ptr %31, null, !dbg !299
  br i1 %32, label %33, label %34, !dbg !300

33:                                               ; preds = %22
  store i32 -1, ptr %4, align 4, !dbg !301
  br label %57, !dbg !301

34:                                               ; preds = %22
  %35 = load ptr, ptr %5, align 8, !dbg !302
  %36 = load i8, ptr %6, align 1, !dbg !303
  %37 = trunc i8 %36 to i1, !dbg !303
  %38 = zext i1 %37 to i64, !dbg !303
  %39 = select i1 %37, i32 0, i32 131072, !dbg !303
  %40 = or i32 2304, %39, !dbg !304
  %41 = or i32 %40, 0, !dbg !305
  %42 = call i32 (ptr, i32, ...) @open64(ptr noundef %35, i32 noundef %41), !dbg !306
  %43 = load ptr, ptr %7, align 8, !dbg !307
  %44 = getelementptr inbounds %struct.file_stream, ptr %43, i32 0, i32 0, !dbg !308
  store i32 %42, ptr %44, align 8, !dbg !309
  %45 = load ptr, ptr %7, align 8, !dbg !310
  %46 = getelementptr inbounds %struct.file_stream, ptr %45, i32 0, i32 0, !dbg !312
  %47 = load i32, ptr %46, align 8, !dbg !312
  %48 = icmp slt i32 %47, 0, !dbg !313
  br i1 %48, label %49, label %56, !dbg !314

49:                                               ; preds = %34
  %50 = load ptr, ptr %7, align 8, !dbg !315
  %51 = getelementptr inbounds %struct.file_stream, ptr %50, i32 0, i32 1, !dbg !317
  %52 = load ptr, ptr %51, align 8, !dbg !317
  call void (ptr, ...) @msg_errno(ptr noundef @.str.2, ptr noundef %52), !dbg !318
  %53 = load ptr, ptr %7, align 8, !dbg !319
  %54 = getelementptr inbounds %struct.file_stream, ptr %53, i32 0, i32 1, !dbg !320
  %55 = load ptr, ptr %54, align 8, !dbg !320
  call void @free(ptr noundef %55) #11, !dbg !321
  store i32 -1, ptr %4, align 4, !dbg !322
  br label %57, !dbg !322

56:                                               ; preds = %34
  store i32 0, ptr %4, align 4, !dbg !323
  br label %57, !dbg !323

57:                                               ; preds = %56, %49, %33, %15
  %58 = load i32, ptr %4, align 4, !dbg !324
  ret i32 %58, !dbg !324
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @quote_path(ptr noundef %0) #0 !dbg !325 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca i64, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  call void @llvm.dbg.declare(metadata ptr %3, metadata !328, metadata !DIExpression()), !dbg !329
  call void @llvm.dbg.declare(metadata ptr %4, metadata !330, metadata !DIExpression()), !dbg !331
  %6 = load ptr, ptr %3, align 8, !dbg !332
  %7 = call i64 @strlen(ptr noundef %6) #13, !dbg !333
  store i64 %7, ptr %4, align 8, !dbg !331
  call void @llvm.dbg.declare(metadata ptr %5, metadata !334, metadata !DIExpression()), !dbg !335
  %8 = load i64, ptr %4, align 8, !dbg !336
  %9 = add i64 1, %8, !dbg !337
  %10 = add i64 %9, 1, !dbg !338
  %11 = add i64 %10, 1, !dbg !339
  %12 = mul i64 %11, 1, !dbg !340
  %13 = call ptr @xmalloc(i64 noundef %12), !dbg !341
  store ptr %13, ptr %5, align 8, !dbg !342
  %14 = load ptr, ptr %5, align 8, !dbg !343
  %15 = icmp eq ptr %14, null, !dbg !345
  br i1 %15, label %16, label %17, !dbg !346

16:                                               ; preds = %1
  store ptr null, ptr %2, align 8, !dbg !347
  br label %34, !dbg !347

17:                                               ; preds = %1
  %18 = load ptr, ptr %5, align 8, !dbg !348
  %19 = getelementptr inbounds i8, ptr %18, i64 0, !dbg !348
  store i8 34, ptr %19, align 1, !dbg !349
  %20 = load ptr, ptr %5, align 8, !dbg !350
  %21 = getelementptr inbounds i8, ptr %20, i64 1, !dbg !350
  %22 = load ptr, ptr %3, align 8, !dbg !351
  %23 = load i64, ptr %4, align 8, !dbg !352
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %21, ptr align 1 %22, i64 %23, i1 false), !dbg !353
  %24 = load ptr, ptr %5, align 8, !dbg !354
  %25 = load i64, ptr %4, align 8, !dbg !355
  %26 = add i64 1, %25, !dbg !356
  %27 = getelementptr inbounds i8, ptr %24, i64 %26, !dbg !354
  store i8 34, ptr %27, align 1, !dbg !357
  %28 = load ptr, ptr %5, align 8, !dbg !358
  %29 = load i64, ptr %4, align 8, !dbg !359
  %30 = add i64 1, %29, !dbg !360
  %31 = add i64 %30, 1, !dbg !361
  %32 = getelementptr inbounds i8, ptr %28, i64 %31, !dbg !358
  store i8 0, ptr %32, align 1, !dbg !362
  %33 = load ptr, ptr %5, align 8, !dbg !363
  store ptr %33, ptr %2, align 8, !dbg !364
  br label %34, !dbg !364

34:                                               ; preds = %17, %16
  %35 = load ptr, ptr %2, align 8, !dbg !365
  ret ptr %35, !dbg !365
}

declare i32 @open64(ptr noundef, i32 noundef, ...) #4

; Function Attrs: nounwind
declare void @free(ptr noundef) #5

; Function Attrs: noinline nounwind optnone uwtable
define i32 @xopen_for_write(ptr noundef %0, i1 noundef zeroext %1, ptr noundef %2) #0 !dbg !366 {
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca i8, align 1
  %7 = alloca ptr, align 8
  %8 = alloca i32, align 4
  store ptr %0, ptr %5, align 8
  call void @llvm.dbg.declare(metadata ptr %5, metadata !367, metadata !DIExpression()), !dbg !368
  %9 = zext i1 %1 to i8
  store i8 %9, ptr %6, align 1
  call void @llvm.dbg.declare(metadata ptr %6, metadata !369, metadata !DIExpression()), !dbg !370
  store ptr %2, ptr %7, align 8
  call void @llvm.dbg.declare(metadata ptr %7, metadata !371, metadata !DIExpression()), !dbg !372
  call void @llvm.dbg.declare(metadata ptr %8, metadata !373, metadata !DIExpression()), !dbg !374
  store i32 -1, ptr %8, align 4, !dbg !374
  %10 = load ptr, ptr %7, align 8, !dbg !375
  %11 = getelementptr inbounds %struct.file_stream, ptr %10, i32 0, i32 3, !dbg !376
  store ptr null, ptr %11, align 8, !dbg !377
  %12 = load ptr, ptr %7, align 8, !dbg !378
  %13 = getelementptr inbounds %struct.file_stream, ptr %12, i32 0, i32 4, !dbg !379
  store ptr null, ptr %13, align 8, !dbg !380
  %14 = load ptr, ptr %5, align 8, !dbg !381
  %15 = icmp eq ptr %14, null, !dbg !383
  br i1 %15, label %16, label %23, !dbg !384

16:                                               ; preds = %3
  %17 = load ptr, ptr %7, align 8, !dbg !385
  %18 = getelementptr inbounds %struct.file_stream, ptr %17, i32 0, i32 2, !dbg !387
  store i8 1, ptr %18, align 8, !dbg !388
  %19 = load ptr, ptr %7, align 8, !dbg !389
  %20 = getelementptr inbounds %struct.file_stream, ptr %19, i32 0, i32 1, !dbg !390
  store ptr @.str.3, ptr %20, align 8, !dbg !391
  %21 = load ptr, ptr %7, align 8, !dbg !392
  %22 = getelementptr inbounds %struct.file_stream, ptr %21, i32 0, i32 0, !dbg !393
  store i32 1, ptr %22, align 8, !dbg !394
  store i32 0, ptr %4, align 4, !dbg !395
  br label %92, !dbg !395

23:                                               ; preds = %3
  %24 = load ptr, ptr %7, align 8, !dbg !396
  %25 = getelementptr inbounds %struct.file_stream, ptr %24, i32 0, i32 2, !dbg !397
  store i8 0, ptr %25, align 8, !dbg !398
  %26 = load ptr, ptr %5, align 8, !dbg !399
  %27 = call ptr @quote_path(ptr noundef %26), !dbg !400
  %28 = load ptr, ptr %7, align 8, !dbg !401
  %29 = getelementptr inbounds %struct.file_stream, ptr %28, i32 0, i32 1, !dbg !402
  store ptr %27, ptr %29, align 8, !dbg !403
  %30 = load ptr, ptr %7, align 8, !dbg !404
  %31 = getelementptr inbounds %struct.file_stream, ptr %30, i32 0, i32 1, !dbg !406
  %32 = load ptr, ptr %31, align 8, !dbg !406
  %33 = icmp eq ptr %32, null, !dbg !407
  br i1 %33, label %34, label %35, !dbg !408

34:                                               ; preds = %23
  br label %87, !dbg !409

35:                                               ; preds = %23
  br label %36, !dbg !410

36:                                               ; preds = %85, %35
  call void @llvm.dbg.label(metadata !411), !dbg !412
  %37 = load ptr, ptr %5, align 8, !dbg !413
  %38 = call i32 (ptr, i32, ...) @open64(ptr noundef %37, i32 noundef 131265, i32 noundef 420), !dbg !414
  %39 = load ptr, ptr %7, align 8, !dbg !415
  %40 = getelementptr inbounds %struct.file_stream, ptr %39, i32 0, i32 0, !dbg !416
  store i32 %38, ptr %40, align 8, !dbg !417
  %41 = load ptr, ptr %7, align 8, !dbg !418
  %42 = getelementptr inbounds %struct.file_stream, ptr %41, i32 0, i32 0, !dbg !420
  %43 = load i32, ptr %42, align 8, !dbg !420
  %44 = icmp slt i32 %43, 0, !dbg !421
  br i1 %44, label %45, label %86, !dbg !422

45:                                               ; preds = %36
  %46 = call ptr @__errno_location() #10, !dbg !423
  %47 = load i32, ptr %46, align 4, !dbg !423
  %48 = icmp ne i32 %47, 17, !dbg !426
  br i1 %48, label %49, label %53, !dbg !427

49:                                               ; preds = %45
  %50 = load ptr, ptr %7, align 8, !dbg !428
  %51 = getelementptr inbounds %struct.file_stream, ptr %50, i32 0, i32 1, !dbg !430
  %52 = load ptr, ptr %51, align 8, !dbg !430
  call void (ptr, ...) @msg_errno(ptr noundef @.str.4, ptr noundef %52), !dbg !431
  br label %87, !dbg !432

53:                                               ; preds = %45
  %54 = load i8, ptr %6, align 1, !dbg !433
  %55 = trunc i8 %54 to i1, !dbg !433
  br i1 %55, label %77, label %56, !dbg !435

56:                                               ; preds = %53
  %57 = call i32 @isatty(i32 noundef 2) #11, !dbg !436
  %58 = icmp ne i32 %57, 0, !dbg !436
  br i1 %58, label %59, label %62, !dbg !439

59:                                               ; preds = %56
  %60 = call i32 @isatty(i32 noundef 0) #11, !dbg !440
  %61 = icmp ne i32 %60, 0, !dbg !440
  br i1 %61, label %66, label %62, !dbg !441

62:                                               ; preds = %59, %56
  %63 = load ptr, ptr %7, align 8, !dbg !442
  %64 = getelementptr inbounds %struct.file_stream, ptr %63, i32 0, i32 1, !dbg !444
  %65 = load ptr, ptr %64, align 8, !dbg !444
  call void (ptr, ...) @msg(ptr noundef @.str.5, ptr noundef %65), !dbg !445
  store i32 -2, ptr %8, align 4, !dbg !446
  br label %87, !dbg !447

66:                                               ; preds = %59
  %67 = load ptr, ptr @stderr, align 8, !dbg !448
  %68 = load ptr, ptr @prog_invocation_name, align 8, !dbg !449
  %69 = load ptr, ptr %7, align 8, !dbg !450
  %70 = getelementptr inbounds %struct.file_stream, ptr %69, i32 0, i32 1, !dbg !451
  %71 = load ptr, ptr %70, align 8, !dbg !451
  %72 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %67, ptr noundef @.str.6, ptr noundef %68, ptr noundef %71), !dbg !452
  %73 = call i32 @getchar(), !dbg !453
  %74 = icmp ne i32 %73, 121, !dbg !455
  br i1 %74, label %75, label %76, !dbg !456

75:                                               ; preds = %66
  call void (ptr, ...) @msg(ptr noundef @.str.7), !dbg !457
  br label %87, !dbg !459

76:                                               ; preds = %66
  br label %77, !dbg !460

77:                                               ; preds = %76, %53
  %78 = load ptr, ptr %5, align 8, !dbg !461
  %79 = call i32 @unlink(ptr noundef %78) #11, !dbg !463
  %80 = icmp ne i32 %79, 0, !dbg !464
  br i1 %80, label %81, label %85, !dbg !465

81:                                               ; preds = %77
  %82 = load ptr, ptr %7, align 8, !dbg !466
  %83 = getelementptr inbounds %struct.file_stream, ptr %82, i32 0, i32 1, !dbg !468
  %84 = load ptr, ptr %83, align 8, !dbg !468
  call void (ptr, ...) @msg_errno(ptr noundef @.str.8, ptr noundef %84), !dbg !469
  br label %87, !dbg !470

85:                                               ; preds = %77
  br label %36, !dbg !471

86:                                               ; preds = %36
  store i32 0, ptr %4, align 4, !dbg !472
  br label %92, !dbg !472

87:                                               ; preds = %81, %75, %62, %49, %34
  call void @llvm.dbg.label(metadata !473), !dbg !474
  %88 = load ptr, ptr %7, align 8, !dbg !475
  %89 = getelementptr inbounds %struct.file_stream, ptr %88, i32 0, i32 1, !dbg !476
  %90 = load ptr, ptr %89, align 8, !dbg !476
  call void @free(ptr noundef %90) #11, !dbg !477
  %91 = load i32, ptr %8, align 4, !dbg !478
  store i32 %91, ptr %4, align 4, !dbg !479
  br label %92, !dbg !479

92:                                               ; preds = %87, %86, %16
  %93 = load i32, ptr %4, align 4, !dbg !480
  ret i32 %93, !dbg !480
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
define i32 @map_file_contents(ptr noundef %0, i64 noundef %1) #0 !dbg !481 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca i64, align 8
  store ptr %0, ptr %4, align 8
  call void @llvm.dbg.declare(metadata ptr %4, metadata !490, metadata !DIExpression()), !dbg !491
  store i64 %1, ptr %5, align 8
  call void @llvm.dbg.declare(metadata ptr %5, metadata !492, metadata !DIExpression()), !dbg !493
  %6 = load i64, ptr %5, align 8, !dbg !494
  %7 = icmp eq i64 %6, 0, !dbg !496
  br i1 %7, label %8, label %11, !dbg !497

8:                                                ; preds = %2
  %9 = load ptr, ptr %4, align 8, !dbg !498
  %10 = call i32 @read_full_contents(ptr noundef %9), !dbg !499
  store i32 %10, ptr %3, align 4, !dbg !500
  br label %59, !dbg !500

11:                                               ; preds = %2
  %12 = load i64, ptr %5, align 8, !dbg !501
  %13 = icmp ugt i64 %12, -1, !dbg !503
  br i1 %13, label %14, label %18, !dbg !504

14:                                               ; preds = %11
  %15 = load ptr, ptr %4, align 8, !dbg !505
  %16 = getelementptr inbounds %struct.file_stream, ptr %15, i32 0, i32 1, !dbg !507
  %17 = load ptr, ptr %16, align 8, !dbg !507
  call void (ptr, ...) @msg(ptr noundef @.str.9, ptr noundef %17), !dbg !508
  store i32 -1, ptr %3, align 4, !dbg !509
  br label %59, !dbg !509

18:                                               ; preds = %11
  %19 = load i64, ptr %5, align 8, !dbg !510
  %20 = load ptr, ptr %4, align 8, !dbg !511
  %21 = getelementptr inbounds %struct.file_stream, ptr %20, i32 0, i32 0, !dbg !512
  %22 = load i32, ptr %21, align 8, !dbg !512
  %23 = call ptr @mmap64(ptr noundef null, i64 noundef %19, i32 noundef 1, i32 noundef 1, i32 noundef %22, i64 noundef 0) #11, !dbg !513
  %24 = load ptr, ptr %4, align 8, !dbg !514
  %25 = getelementptr inbounds %struct.file_stream, ptr %24, i32 0, i32 4, !dbg !515
  store ptr %23, ptr %25, align 8, !dbg !516
  %26 = load ptr, ptr %4, align 8, !dbg !517
  %27 = getelementptr inbounds %struct.file_stream, ptr %26, i32 0, i32 4, !dbg !519
  %28 = load ptr, ptr %27, align 8, !dbg !519
  %29 = icmp eq ptr %28, inttoptr (i64 -1 to ptr), !dbg !520
  br i1 %29, label %30, label %52, !dbg !521

30:                                               ; preds = %18
  %31 = load ptr, ptr %4, align 8, !dbg !522
  %32 = getelementptr inbounds %struct.file_stream, ptr %31, i32 0, i32 4, !dbg !524
  store ptr null, ptr %32, align 8, !dbg !525
  %33 = call ptr @__errno_location() #10, !dbg !526
  %34 = load i32, ptr %33, align 4, !dbg !526
  %35 = icmp eq i32 %34, 19, !dbg !528
  br i1 %35, label %36, label %39, !dbg !529

36:                                               ; preds = %30
  %37 = load ptr, ptr %4, align 8, !dbg !530
  %38 = call i32 @read_full_contents(ptr noundef %37), !dbg !531
  store i32 %38, ptr %3, align 4, !dbg !532
  br label %59, !dbg !532

39:                                               ; preds = %30
  %40 = call ptr @__errno_location() #10, !dbg !533
  %41 = load i32, ptr %40, align 4, !dbg !533
  %42 = icmp eq i32 %41, 12, !dbg !535
  br i1 %42, label %43, label %47, !dbg !536

43:                                               ; preds = %39
  %44 = load ptr, ptr %4, align 8, !dbg !537
  %45 = getelementptr inbounds %struct.file_stream, ptr %44, i32 0, i32 1, !dbg !539
  %46 = load ptr, ptr %45, align 8, !dbg !539
  call void (ptr, ...) @msg(ptr noundef @.str.9, ptr noundef %46), !dbg !540
  br label %51, !dbg !541

47:                                               ; preds = %39
  %48 = load ptr, ptr %4, align 8, !dbg !542
  %49 = getelementptr inbounds %struct.file_stream, ptr %48, i32 0, i32 1, !dbg !544
  %50 = load ptr, ptr %49, align 8, !dbg !544
  call void (ptr, ...) @msg_errno(ptr noundef @.str.10, ptr noundef %50), !dbg !545
  br label %51

51:                                               ; preds = %47, %43
  store i32 -1, ptr %3, align 4, !dbg !546
  br label %59, !dbg !546

52:                                               ; preds = %18
  %53 = load ptr, ptr %4, align 8, !dbg !547
  %54 = load ptr, ptr %4, align 8, !dbg !548
  %55 = getelementptr inbounds %struct.file_stream, ptr %54, i32 0, i32 3, !dbg !549
  store ptr %53, ptr %55, align 8, !dbg !550
  %56 = load i64, ptr %5, align 8, !dbg !551
  %57 = load ptr, ptr %4, align 8, !dbg !552
  %58 = getelementptr inbounds %struct.file_stream, ptr %57, i32 0, i32 5, !dbg !553
  store i64 %56, ptr %58, align 8, !dbg !554
  store i32 0, ptr %3, align 4, !dbg !555
  br label %59, !dbg !555

59:                                               ; preds = %52, %51, %36, %14, %8
  %60 = load i32, ptr %3, align 4, !dbg !556
  ret i32 %60, !dbg !556
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @read_full_contents(ptr noundef %0) #0 !dbg !557 {
  %2 = alloca i32, align 4
  %3 = alloca ptr, align 8
  %4 = alloca i64, align 8
  %5 = alloca i64, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i32, align 4
  %8 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  call void @llvm.dbg.declare(metadata ptr %3, metadata !560, metadata !DIExpression()), !dbg !561
  call void @llvm.dbg.declare(metadata ptr %4, metadata !562, metadata !DIExpression()), !dbg !563
  store i64 0, ptr %4, align 8, !dbg !563
  call void @llvm.dbg.declare(metadata ptr %5, metadata !564, metadata !DIExpression()), !dbg !565
  store i64 4096, ptr %5, align 8, !dbg !565
  call void @llvm.dbg.declare(metadata ptr %6, metadata !566, metadata !DIExpression()), !dbg !567
  call void @llvm.dbg.declare(metadata ptr %7, metadata !568, metadata !DIExpression()), !dbg !569
  %9 = load i64, ptr %5, align 8, !dbg !570
  %10 = call ptr @xmalloc(i64 noundef %9), !dbg !571
  store ptr %10, ptr %6, align 8, !dbg !572
  %11 = load ptr, ptr %6, align 8, !dbg !573
  %12 = icmp eq ptr %11, null, !dbg !575
  br i1 %12, label %13, label %14, !dbg !576

13:                                               ; preds = %1
  store i32 -1, ptr %2, align 4, !dbg !577
  br label %80, !dbg !577

14:                                               ; preds = %1
  br label %15, !dbg !578

15:                                               ; preds = %63, %14
  %16 = load i64, ptr %4, align 8, !dbg !579
  %17 = load i64, ptr %5, align 8, !dbg !582
  %18 = icmp eq i64 %16, %17, !dbg !583
  br i1 %18, label %19, label %45, !dbg !584

19:                                               ; preds = %15
  call void @llvm.dbg.declare(metadata ptr %8, metadata !585, metadata !DIExpression()), !dbg !587
  %20 = load i64, ptr %5, align 8, !dbg !588
  %21 = icmp eq i64 %20, -1, !dbg !590
  br i1 %21, label %22, label %23, !dbg !591

22:                                               ; preds = %19
  br label %76, !dbg !592

23:                                               ; preds = %19
  %24 = load i64, ptr %5, align 8, !dbg !593
  %25 = sub i64 -1, %24, !dbg !593
  %26 = load i64, ptr %5, align 8, !dbg !593
  %27 = icmp ule i64 %25, %26, !dbg !593
  br i1 %27, label %28, label %31, !dbg !593

28:                                               ; preds = %23
  %29 = load i64, ptr %5, align 8, !dbg !593
  %30 = sub i64 -1, %29, !dbg !593
  br label %33, !dbg !593

31:                                               ; preds = %23
  %32 = load i64, ptr %5, align 8, !dbg !593
  br label %33, !dbg !593

33:                                               ; preds = %31, %28
  %34 = phi i64 [ %30, %28 ], [ %32, %31 ], !dbg !593
  %35 = load i64, ptr %5, align 8, !dbg !594
  %36 = add i64 %35, %34, !dbg !594
  store i64 %36, ptr %5, align 8, !dbg !594
  %37 = load ptr, ptr %6, align 8, !dbg !595
  %38 = load i64, ptr %5, align 8, !dbg !596
  %39 = call ptr @realloc(ptr noundef %37, i64 noundef %38) #14, !dbg !597
  store ptr %39, ptr %8, align 8, !dbg !598
  %40 = load ptr, ptr %8, align 8, !dbg !599
  %41 = icmp eq ptr %40, null, !dbg !601
  br i1 %41, label %42, label %43, !dbg !602

42:                                               ; preds = %33
  br label %76, !dbg !603

43:                                               ; preds = %33
  %44 = load ptr, ptr %8, align 8, !dbg !604
  store ptr %44, ptr %6, align 8, !dbg !605
  br label %45, !dbg !606

45:                                               ; preds = %43, %15
  %46 = load ptr, ptr %3, align 8, !dbg !607
  %47 = load ptr, ptr %6, align 8, !dbg !608
  %48 = load i64, ptr %4, align 8, !dbg !609
  %49 = getelementptr inbounds i8, ptr %47, i64 %48, !dbg !608
  %50 = load i64, ptr %5, align 8, !dbg !610
  %51 = load i64, ptr %4, align 8, !dbg !611
  %52 = sub i64 %50, %51, !dbg !612
  %53 = call i64 @xread(ptr noundef %46, ptr noundef %49, i64 noundef %52), !dbg !613
  %54 = trunc i64 %53 to i32, !dbg !613
  store i32 %54, ptr %7, align 4, !dbg !614
  %55 = load i32, ptr %7, align 4, !dbg !615
  %56 = icmp slt i32 %55, 0, !dbg !617
  br i1 %56, label %57, label %58, !dbg !618

57:                                               ; preds = %45
  br label %73, !dbg !619

58:                                               ; preds = %45
  %59 = load i32, ptr %7, align 4, !dbg !620
  %60 = sext i32 %59 to i64, !dbg !620
  %61 = load i64, ptr %4, align 8, !dbg !621
  %62 = add i64 %61, %60, !dbg !621
  store i64 %62, ptr %4, align 8, !dbg !621
  br label %63, !dbg !622

63:                                               ; preds = %58
  %64 = load i32, ptr %7, align 4, !dbg !623
  %65 = icmp ne i32 %64, 0, !dbg !624
  br i1 %65, label %15, label %66, !dbg !622, !llvm.loop !625

66:                                               ; preds = %63
  %67 = load ptr, ptr %6, align 8, !dbg !627
  %68 = load ptr, ptr %3, align 8, !dbg !628
  %69 = getelementptr inbounds %struct.file_stream, ptr %68, i32 0, i32 4, !dbg !629
  store ptr %67, ptr %69, align 8, !dbg !630
  %70 = load i64, ptr %4, align 8, !dbg !631
  %71 = load ptr, ptr %3, align 8, !dbg !632
  %72 = getelementptr inbounds %struct.file_stream, ptr %71, i32 0, i32 5, !dbg !633
  store i64 %70, ptr %72, align 8, !dbg !634
  store i32 0, ptr %2, align 4, !dbg !635
  br label %80, !dbg !635

73:                                               ; preds = %76, %57
  call void @llvm.dbg.label(metadata !636), !dbg !637
  %74 = load ptr, ptr %6, align 8, !dbg !638
  call void @free(ptr noundef %74) #11, !dbg !639
  %75 = load i32, ptr %7, align 4, !dbg !640
  store i32 %75, ptr %2, align 4, !dbg !641
  br label %80, !dbg !641

76:                                               ; preds = %42, %22
  call void @llvm.dbg.label(metadata !642), !dbg !643
  %77 = load ptr, ptr %3, align 8, !dbg !644
  %78 = getelementptr inbounds %struct.file_stream, ptr %77, i32 0, i32 1, !dbg !645
  %79 = load ptr, ptr %78, align 8, !dbg !645
  call void (ptr, ...) @msg(ptr noundef @.str.21, ptr noundef %79), !dbg !646
  store i32 -1, ptr %7, align 4, !dbg !647
  br label %73, !dbg !648

80:                                               ; preds = %73, %66, %13
  %81 = load i32, ptr %2, align 4, !dbg !649
  ret i32 %81, !dbg !649
}

; Function Attrs: nounwind
declare ptr @mmap64(ptr noundef, i64 noundef, i32 noundef, i32 noundef, i32 noundef, i64 noundef) #5

; Function Attrs: noinline nounwind optnone uwtable
define i64 @xread(ptr noundef %0, ptr noundef %1, i64 noundef %2) #0 !dbg !650 {
  %4 = alloca i64, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i64, align 8
  %8 = alloca ptr, align 8
  %9 = alloca i64, align 8
  %10 = alloca i64, align 8
  store ptr %0, ptr %5, align 8
  call void @llvm.dbg.declare(metadata ptr %5, metadata !657, metadata !DIExpression()), !dbg !658
  store ptr %1, ptr %6, align 8
  call void @llvm.dbg.declare(metadata ptr %6, metadata !659, metadata !DIExpression()), !dbg !660
  store i64 %2, ptr %7, align 8
  call void @llvm.dbg.declare(metadata ptr %7, metadata !661, metadata !DIExpression()), !dbg !662
  call void @llvm.dbg.declare(metadata ptr %8, metadata !663, metadata !DIExpression()), !dbg !664
  %11 = load ptr, ptr %6, align 8, !dbg !665
  store ptr %11, ptr %8, align 8, !dbg !664
  call void @llvm.dbg.declare(metadata ptr %9, metadata !666, metadata !DIExpression()), !dbg !667
  %12 = load i64, ptr %7, align 8, !dbg !668
  store i64 %12, ptr %9, align 8, !dbg !667
  br label %13, !dbg !669

13:                                               ; preds = %48, %43, %3
  %14 = load i64, ptr %7, align 8, !dbg !670
  %15 = icmp ne i64 %14, 0, !dbg !671
  br i1 %15, label %16, label %55, !dbg !669

16:                                               ; preds = %13
  call void @llvm.dbg.declare(metadata ptr %10, metadata !672, metadata !DIExpression()), !dbg !674
  %17 = load ptr, ptr %5, align 8, !dbg !675
  %18 = getelementptr inbounds %struct.file_stream, ptr %17, i32 0, i32 0, !dbg !676
  %19 = load i32, ptr %18, align 8, !dbg !676
  %20 = load ptr, ptr %8, align 8, !dbg !677
  %21 = load i64, ptr %7, align 8, !dbg !678
  %22 = icmp ule i64 %21, 2147483647, !dbg !678
  br i1 %22, label %23, label %25, !dbg !678

23:                                               ; preds = %16
  %24 = load i64, ptr %7, align 8, !dbg !678
  br label %26, !dbg !678

25:                                               ; preds = %16
  br label %26, !dbg !678

26:                                               ; preds = %25, %23
  %27 = phi i64 [ %24, %23 ], [ 2147483647, %25 ], !dbg !678
  %28 = call i64 @read(i32 noundef %19, ptr noundef %20, i64 noundef %27), !dbg !679
  store i64 %28, ptr %10, align 8, !dbg !674
  %29 = load i64, ptr %10, align 8, !dbg !680
  %30 = icmp eq i64 %29, 0, !dbg !682
  br i1 %30, label %31, label %32, !dbg !683

31:                                               ; preds = %26
  br label %55, !dbg !684

32:                                               ; preds = %26
  %33 = load i64, ptr %10, align 8, !dbg !685
  %34 = icmp slt i64 %33, 0, !dbg !687
  br i1 %34, label %35, label %48, !dbg !688

35:                                               ; preds = %32
  %36 = call ptr @__errno_location() #10, !dbg !689
  %37 = load i32, ptr %36, align 4, !dbg !689
  %38 = icmp eq i32 %37, 11, !dbg !692
  br i1 %38, label %43, label %39, !dbg !693

39:                                               ; preds = %35
  %40 = call ptr @__errno_location() #10, !dbg !694
  %41 = load i32, ptr %40, align 4, !dbg !694
  %42 = icmp eq i32 %41, 4, !dbg !695
  br i1 %42, label %43, label %44, !dbg !696

43:                                               ; preds = %39, %35
  br label %13, !dbg !697, !llvm.loop !698

44:                                               ; preds = %39
  %45 = load ptr, ptr %5, align 8, !dbg !700
  %46 = getelementptr inbounds %struct.file_stream, ptr %45, i32 0, i32 1, !dbg !701
  %47 = load ptr, ptr %46, align 8, !dbg !701
  call void (ptr, ...) @msg_errno(ptr noundef @.str.11, ptr noundef %47), !dbg !702
  store i64 -1, ptr %4, align 8, !dbg !703
  br label %59, !dbg !703

48:                                               ; preds = %32
  %49 = load i64, ptr %10, align 8, !dbg !704
  %50 = load ptr, ptr %8, align 8, !dbg !705
  %51 = getelementptr inbounds i8, ptr %50, i64 %49, !dbg !705
  store ptr %51, ptr %8, align 8, !dbg !705
  %52 = load i64, ptr %10, align 8, !dbg !706
  %53 = load i64, ptr %7, align 8, !dbg !707
  %54 = sub i64 %53, %52, !dbg !707
  store i64 %54, ptr %7, align 8, !dbg !707
  br label %13, !dbg !669, !llvm.loop !698

55:                                               ; preds = %31, %13
  %56 = load i64, ptr %9, align 8, !dbg !708
  %57 = load i64, ptr %7, align 8, !dbg !709
  %58 = sub i64 %56, %57, !dbg !710
  store i64 %58, ptr %4, align 8, !dbg !711
  br label %59, !dbg !711

59:                                               ; preds = %55, %44
  %60 = load i64, ptr %4, align 8, !dbg !712
  ret i64 %60, !dbg !712
}

declare i64 @read(i32 noundef, ptr noundef, i64 noundef) #4

; Function Attrs: noinline nounwind optnone uwtable
define i32 @full_write(ptr noundef %0, ptr noundef %1, i64 noundef %2) #0 !dbg !713 {
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i64, align 8
  %8 = alloca ptr, align 8
  %9 = alloca i64, align 8
  store ptr %0, ptr %5, align 8
  call void @llvm.dbg.declare(metadata ptr %5, metadata !718, metadata !DIExpression()), !dbg !719
  store ptr %1, ptr %6, align 8
  call void @llvm.dbg.declare(metadata ptr %6, metadata !720, metadata !DIExpression()), !dbg !721
  store i64 %2, ptr %7, align 8
  call void @llvm.dbg.declare(metadata ptr %7, metadata !722, metadata !DIExpression()), !dbg !723
  call void @llvm.dbg.declare(metadata ptr %8, metadata !724, metadata !DIExpression()), !dbg !725
  %10 = load ptr, ptr %6, align 8, !dbg !726
  store ptr %10, ptr %8, align 8, !dbg !725
  br label %11, !dbg !727

11:                                               ; preds = %33, %3
  %12 = load i64, ptr %7, align 8, !dbg !728
  %13 = icmp ne i64 %12, 0, !dbg !729
  br i1 %13, label %14, label %40, !dbg !727

14:                                               ; preds = %11
  call void @llvm.dbg.declare(metadata ptr %9, metadata !730, metadata !DIExpression()), !dbg !732
  %15 = load ptr, ptr %5, align 8, !dbg !733
  %16 = getelementptr inbounds %struct.file_stream, ptr %15, i32 0, i32 0, !dbg !734
  %17 = load i32, ptr %16, align 8, !dbg !734
  %18 = load ptr, ptr %8, align 8, !dbg !735
  %19 = load i64, ptr %7, align 8, !dbg !736
  %20 = icmp ule i64 %19, 2147483647, !dbg !736
  br i1 %20, label %21, label %23, !dbg !736

21:                                               ; preds = %14
  %22 = load i64, ptr %7, align 8, !dbg !736
  br label %24, !dbg !736

23:                                               ; preds = %14
  br label %24, !dbg !736

24:                                               ; preds = %23, %21
  %25 = phi i64 [ %22, %21 ], [ 2147483647, %23 ], !dbg !736
  %26 = call i64 @write(i32 noundef %17, ptr noundef %18, i64 noundef %25), !dbg !737
  store i64 %26, ptr %9, align 8, !dbg !732
  %27 = load i64, ptr %9, align 8, !dbg !738
  %28 = icmp sle i64 %27, 0, !dbg !740
  br i1 %28, label %29, label %33, !dbg !741

29:                                               ; preds = %24
  %30 = load ptr, ptr %5, align 8, !dbg !742
  %31 = getelementptr inbounds %struct.file_stream, ptr %30, i32 0, i32 1, !dbg !744
  %32 = load ptr, ptr %31, align 8, !dbg !744
  call void (ptr, ...) @msg_errno(ptr noundef @.str.12, ptr noundef %32), !dbg !745
  store i32 -1, ptr %4, align 4, !dbg !746
  br label %41, !dbg !746

33:                                               ; preds = %24
  %34 = load i64, ptr %9, align 8, !dbg !747
  %35 = load ptr, ptr %8, align 8, !dbg !748
  %36 = getelementptr inbounds i8, ptr %35, i64 %34, !dbg !748
  store ptr %36, ptr %8, align 8, !dbg !748
  %37 = load i64, ptr %9, align 8, !dbg !749
  %38 = load i64, ptr %7, align 8, !dbg !750
  %39 = sub i64 %38, %37, !dbg !750
  store i64 %39, ptr %7, align 8, !dbg !750
  br label %11, !dbg !727, !llvm.loop !751

40:                                               ; preds = %11
  store i32 0, ptr %4, align 4, !dbg !753
  br label %41, !dbg !753

41:                                               ; preds = %40, %29
  %42 = load i32, ptr %4, align 4, !dbg !754
  ret i32 %42, !dbg !754
}

declare i64 @write(i32 noundef, ptr noundef, i64 noundef) #4

; Function Attrs: noinline nounwind optnone uwtable
define i32 @xclose(ptr noundef %0) #0 !dbg !755 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
  call void @llvm.dbg.declare(metadata ptr %2, metadata !756, metadata !DIExpression()), !dbg !757
  call void @llvm.dbg.declare(metadata ptr %3, metadata !758, metadata !DIExpression()), !dbg !759
  store i32 0, ptr %3, align 4, !dbg !759
  %4 = load ptr, ptr %2, align 8, !dbg !760
  %5 = getelementptr inbounds %struct.file_stream, ptr %4, i32 0, i32 2, !dbg !762
  %6 = load i8, ptr %5, align 8, !dbg !762
  %7 = trunc i8 %6 to i1, !dbg !762
  br i1 %7, label %22, label %8, !dbg !763

8:                                                ; preds = %1
  %9 = load ptr, ptr %2, align 8, !dbg !764
  %10 = getelementptr inbounds %struct.file_stream, ptr %9, i32 0, i32 0, !dbg !767
  %11 = load i32, ptr %10, align 8, !dbg !767
  %12 = call i32 @close(i32 noundef %11), !dbg !768
  %13 = icmp ne i32 %12, 0, !dbg !769
  br i1 %13, label %14, label %18, !dbg !770

14:                                               ; preds = %8
  %15 = load ptr, ptr %2, align 8, !dbg !771
  %16 = getelementptr inbounds %struct.file_stream, ptr %15, i32 0, i32 1, !dbg !773
  %17 = load ptr, ptr %16, align 8, !dbg !773
  call void (ptr, ...) @msg_errno(ptr noundef @.str.13, ptr noundef %17), !dbg !774
  store i32 -1, ptr %3, align 4, !dbg !775
  br label %18, !dbg !776

18:                                               ; preds = %14, %8
  %19 = load ptr, ptr %2, align 8, !dbg !777
  %20 = getelementptr inbounds %struct.file_stream, ptr %19, i32 0, i32 1, !dbg !778
  %21 = load ptr, ptr %20, align 8, !dbg !778
  call void @free(ptr noundef %21) #11, !dbg !779
  br label %22, !dbg !780

22:                                               ; preds = %18, %1
  %23 = load ptr, ptr %2, align 8, !dbg !781
  %24 = getelementptr inbounds %struct.file_stream, ptr %23, i32 0, i32 3, !dbg !783
  %25 = load ptr, ptr %24, align 8, !dbg !783
  %26 = icmp ne ptr %25, null, !dbg !784
  br i1 %26, label %27, label %37, !dbg !785

27:                                               ; preds = %22
  %28 = load ptr, ptr %2, align 8, !dbg !786
  %29 = getelementptr inbounds %struct.file_stream, ptr %28, i32 0, i32 4, !dbg !788
  %30 = load ptr, ptr %29, align 8, !dbg !788
  %31 = load ptr, ptr %2, align 8, !dbg !789
  %32 = getelementptr inbounds %struct.file_stream, ptr %31, i32 0, i32 5, !dbg !790
  %33 = load i64, ptr %32, align 8, !dbg !790
  %34 = call i32 @munmap(ptr noundef %30, i64 noundef %33) #11, !dbg !791
  %35 = load ptr, ptr %2, align 8, !dbg !792
  %36 = getelementptr inbounds %struct.file_stream, ptr %35, i32 0, i32 3, !dbg !793
  store ptr null, ptr %36, align 8, !dbg !794
  br label %41, !dbg !795

37:                                               ; preds = %22
  %38 = load ptr, ptr %2, align 8, !dbg !796
  %39 = getelementptr inbounds %struct.file_stream, ptr %38, i32 0, i32 4, !dbg !798
  %40 = load ptr, ptr %39, align 8, !dbg !798
  call void @free(ptr noundef %40) #11, !dbg !799
  br label %41

41:                                               ; preds = %37, %27
  %42 = load ptr, ptr %2, align 8, !dbg !800
  %43 = getelementptr inbounds %struct.file_stream, ptr %42, i32 0, i32 4, !dbg !801
  store ptr null, ptr %43, align 8, !dbg !802
  %44 = load ptr, ptr %2, align 8, !dbg !803
  %45 = getelementptr inbounds %struct.file_stream, ptr %44, i32 0, i32 0, !dbg !804
  store i32 -1, ptr %45, align 8, !dbg !805
  %46 = load ptr, ptr %2, align 8, !dbg !806
  %47 = getelementptr inbounds %struct.file_stream, ptr %46, i32 0, i32 1, !dbg !807
  store ptr null, ptr %47, align 8, !dbg !808
  %48 = load i32, ptr %3, align 4, !dbg !809
  ret i32 %48, !dbg !810
}

declare i32 @close(i32 noundef) #4

; Function Attrs: nounwind
declare i32 @munmap(ptr noundef, i64 noundef) #5

; Function Attrs: noinline nounwind optnone uwtable
define i32 @parse_compression_level(i8 noundef signext %0, ptr noundef %1) #0 !dbg !811 {
  %3 = alloca i32, align 4
  %4 = alloca i8, align 1
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  store i8 %0, ptr %4, align 1
  call void @llvm.dbg.declare(metadata ptr %4, metadata !814, metadata !DIExpression()), !dbg !815
  store ptr %1, ptr %5, align 8
  call void @llvm.dbg.declare(metadata ptr %5, metadata !816, metadata !DIExpression()), !dbg !817
  call void @llvm.dbg.declare(metadata ptr %6, metadata !818, metadata !DIExpression()), !dbg !819
  %7 = load ptr, ptr %5, align 8, !dbg !820
  %8 = icmp eq ptr %7, null, !dbg !822
  br i1 %8, label %9, label %10, !dbg !823

9:                                                ; preds = %2
  store ptr @.str.14, ptr %5, align 8, !dbg !824
  br label %10, !dbg !825

10:                                               ; preds = %9, %2
  %11 = load i8, ptr %4, align 1, !dbg !826
  %12 = sext i8 %11 to i32, !dbg !826
  %13 = icmp slt i32 %12, 48, !dbg !828
  br i1 %13, label %18, label %14, !dbg !829

14:                                               ; preds = %10
  %15 = load i8, ptr %4, align 1, !dbg !830
  %16 = sext i8 %15 to i32, !dbg !830
  %17 = icmp sgt i32 %16, 57, !dbg !831
  br i1 %17, label %18, label %19, !dbg !832

18:                                               ; preds = %14, %10
  br label %70, !dbg !833

19:                                               ; preds = %14
  %20 = load i8, ptr %4, align 1, !dbg !834
  %21 = sext i8 %20 to i32, !dbg !834
  %22 = sub nsw i32 %21, 48, !dbg !835
  store i32 %22, ptr %6, align 4, !dbg !836
  %23 = load ptr, ptr %5, align 8, !dbg !837
  %24 = getelementptr inbounds i8, ptr %23, i64 0, !dbg !837
  %25 = load i8, ptr %24, align 1, !dbg !837
  %26 = sext i8 %25 to i32, !dbg !837
  %27 = icmp ne i32 %26, 0, !dbg !839
  br i1 %27, label %28, label %61, !dbg !840

28:                                               ; preds = %19
  %29 = load ptr, ptr %5, align 8, !dbg !841
  %30 = getelementptr inbounds i8, ptr %29, i64 0, !dbg !841
  %31 = load i8, ptr %30, align 1, !dbg !841
  %32 = sext i8 %31 to i32, !dbg !841
  %33 = icmp slt i32 %32, 48, !dbg !844
  br i1 %33, label %40, label %34, !dbg !845

34:                                               ; preds = %28
  %35 = load ptr, ptr %5, align 8, !dbg !846
  %36 = getelementptr inbounds i8, ptr %35, i64 0, !dbg !846
  %37 = load i8, ptr %36, align 1, !dbg !846
  %38 = sext i8 %37 to i32, !dbg !846
  %39 = icmp sgt i32 %38, 57, !dbg !847
  br i1 %39, label %40, label %41, !dbg !848

40:                                               ; preds = %34, %28
  br label %70, !dbg !849

41:                                               ; preds = %34
  %42 = load ptr, ptr %5, align 8, !dbg !850
  %43 = getelementptr inbounds i8, ptr %42, i64 1, !dbg !850
  %44 = load i8, ptr %43, align 1, !dbg !850
  %45 = sext i8 %44 to i32, !dbg !850
  %46 = icmp ne i32 %45, 0, !dbg !852
  br i1 %46, label %47, label %48, !dbg !853

47:                                               ; preds = %41
  br label %70, !dbg !854

48:                                               ; preds = %41
  %49 = load i32, ptr %6, align 4, !dbg !855
  %50 = icmp eq i32 %49, 0, !dbg !857
  br i1 %50, label %51, label %52, !dbg !858

51:                                               ; preds = %48
  br label %70, !dbg !859

52:                                               ; preds = %48
  %53 = load i32, ptr %6, align 4, !dbg !860
  %54 = mul nsw i32 %53, 10, !dbg !861
  %55 = load ptr, ptr %5, align 8, !dbg !862
  %56 = getelementptr inbounds i8, ptr %55, i64 0, !dbg !862
  %57 = load i8, ptr %56, align 1, !dbg !862
  %58 = sext i8 %57 to i32, !dbg !862
  %59 = sub nsw i32 %58, 48, !dbg !863
  %60 = add nsw i32 %54, %59, !dbg !864
  store i32 %60, ptr %6, align 4, !dbg !865
  br label %61, !dbg !866

61:                                               ; preds = %52, %19
  %62 = load i32, ptr %6, align 4, !dbg !867
  %63 = icmp slt i32 %62, 0, !dbg !869
  br i1 %63, label %67, label %64, !dbg !870

64:                                               ; preds = %61
  %65 = load i32, ptr %6, align 4, !dbg !871
  %66 = icmp sgt i32 %65, 12, !dbg !872
  br i1 %66, label %67, label %68, !dbg !873

67:                                               ; preds = %64, %61
  br label %70, !dbg !874

68:                                               ; preds = %64
  %69 = load i32, ptr %6, align 4, !dbg !875
  store i32 %69, ptr %3, align 4, !dbg !876
  br label %74, !dbg !876

70:                                               ; preds = %67, %51, %47, %40, %18
  call void @llvm.dbg.label(metadata !877), !dbg !878
  %71 = load i8, ptr %4, align 1, !dbg !879
  %72 = sext i8 %71 to i32, !dbg !879
  %73 = load ptr, ptr %5, align 8, !dbg !880
  call void (ptr, ...) @msg(ptr noundef @.str.15, i32 noundef %72, ptr noundef %73), !dbg !881
  store i32 -1, ptr %3, align 4, !dbg !882
  br label %74, !dbg !882

74:                                               ; preds = %70, %68
  %75 = load i32, ptr %3, align 4, !dbg !883
  ret i32 %75, !dbg !883
}

; Function Attrs: noinline nounwind optnone uwtable
define ptr @alloc_compressor(i32 noundef %0) #0 !dbg !884 {
  %2 = alloca i32, align 4
  %3 = alloca ptr, align 8
  store i32 %0, ptr %2, align 4
  call void @llvm.dbg.declare(metadata ptr %2, metadata !890, metadata !DIExpression()), !dbg !891
  call void @llvm.dbg.declare(metadata ptr %3, metadata !892, metadata !DIExpression()), !dbg !893
  %4 = load i32, ptr %2, align 4, !dbg !894
  %5 = call ptr @libdeflate_alloc_compressor(i32 noundef %4), !dbg !895
  store ptr %5, ptr %3, align 8, !dbg !896
  %6 = load ptr, ptr %3, align 8, !dbg !897
  %7 = icmp eq ptr %6, null, !dbg !899
  br i1 %7, label %8, label %10, !dbg !900

8:                                                ; preds = %1
  %9 = load i32, ptr %2, align 4, !dbg !901
  call void (ptr, ...) @msg_errno(ptr noundef @.str.16, i32 noundef %9), !dbg !903
  br label %10, !dbg !904

10:                                               ; preds = %8, %1
  %11 = load ptr, ptr %3, align 8, !dbg !905
  ret ptr %11, !dbg !906
}

declare ptr @libdeflate_alloc_compressor(i32 noundef) #4

; Function Attrs: noinline nounwind optnone uwtable
define ptr @alloc_decompressor() #0 !dbg !907 {
  %1 = alloca ptr, align 8
  call void @llvm.dbg.declare(metadata ptr %1, metadata !912, metadata !DIExpression()), !dbg !913
  %2 = call ptr @libdeflate_alloc_decompressor(), !dbg !914
  store ptr %2, ptr %1, align 8, !dbg !915
  %3 = load ptr, ptr %1, align 8, !dbg !916
  %4 = icmp eq ptr %3, null, !dbg !918
  br i1 %4, label %5, label %6, !dbg !919

5:                                                ; preds = %0
  call void (ptr, ...) @msg_errno(ptr noundef @.str.17), !dbg !920
  br label %6, !dbg !920

6:                                                ; preds = %5, %0
  %7 = load ptr, ptr %1, align 8, !dbg !921
  ret ptr %7, !dbg !922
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

!llvm.dbg.cu = !{!9}
!llvm.module.flags = !{!112, !113, !114, !115, !116}
!llvm.ident = !{!117}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 104, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "programs/prog_util.c", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-re47mvcc/src", checksumkind: CSK_MD5, checksum: "f5828394855ff2cf64cee106b0be2151")
!3 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 112, elements: !5)
!4 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!5 = !{!6}
!6 = !DISubrange(count: 14)
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!8 = distinct !DIGlobalVariable(name: "prog_invocation_name", scope: !9, file: !2, line: 57, type: !110, isLocal: false, isDefinition: true)
!9 = distinct !DICompileUnit(language: DW_LANG_C99, file: !10, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !11, globals: !13, splitDebugInlining: false, nameTableKind: None)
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
!117 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!118 = distinct !DISubprogram(name: "msg", scope: !2, file: !2, line: 76, type: !119, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !9, retainedNodes: !121)
!119 = !DISubroutineType(types: !120)
!120 = !{null, !110, null}
!121 = !{}
!122 = !DILocalVariable(name: "format", arg: 1, scope: !118, file: !2, line: 76, type: !110)
!123 = !DILocation(line: 76, column: 17, scope: !118)
!124 = !DILocalVariable(name: "va", scope: !118, file: !2, line: 78, type: !125)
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
!136 = !DILocation(line: 78, column: 10, scope: !118)
!137 = !DILocation(line: 80, column: 2, scope: !118)
!138 = !DILocation(line: 81, column: 9, scope: !118)
!139 = !DILocation(line: 81, column: 24, scope: !118)
!140 = !DILocation(line: 81, column: 2, scope: !118)
!141 = !DILocation(line: 82, column: 2, scope: !118)
!142 = !DILocation(line: 83, column: 1, scope: !118)
!143 = distinct !DISubprogram(name: "do_msg", scope: !2, file: !2, line: 60, type: !144, scopeLine: 61, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !9, retainedNodes: !121)
!144 = !DISubroutineType(types: !145)
!145 = !{null, !110, !146, !147}
!146 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!147 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !129, size: 64)
!148 = !DILocalVariable(name: "format", arg: 1, scope: !143, file: !2, line: 60, type: !110)
!149 = !DILocation(line: 60, column: 20, scope: !143)
!150 = !DILocalVariable(name: "with_errno", arg: 2, scope: !143, file: !2, line: 60, type: !146)
!151 = !DILocation(line: 60, column: 33, scope: !143)
!152 = !DILocalVariable(name: "va", arg: 3, scope: !143, file: !2, line: 60, type: !147)
!153 = !DILocation(line: 60, column: 53, scope: !143)
!154 = !DILocalVariable(name: "saved_errno", scope: !143, file: !2, line: 62, type: !155)
!155 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!156 = !DILocation(line: 62, column: 6, scope: !143)
!157 = !DILocation(line: 62, column: 20, scope: !143)
!158 = !DILocation(line: 64, column: 10, scope: !143)
!159 = !DILocation(line: 64, column: 29, scope: !143)
!160 = !DILocation(line: 64, column: 2, scope: !143)
!161 = !DILocation(line: 65, column: 11, scope: !143)
!162 = !DILocation(line: 65, column: 19, scope: !143)
!163 = !DILocation(line: 65, column: 27, scope: !143)
!164 = !DILocation(line: 65, column: 2, scope: !143)
!165 = !DILocation(line: 66, column: 6, scope: !166)
!166 = distinct !DILexicalBlock(scope: !143, file: !2, line: 66, column: 6)
!167 = !DILocation(line: 66, column: 6, scope: !143)
!168 = !DILocation(line: 67, column: 11, scope: !166)
!169 = !DILocation(line: 67, column: 38, scope: !166)
!170 = !DILocation(line: 67, column: 29, scope: !166)
!171 = !DILocation(line: 67, column: 3, scope: !166)
!172 = !DILocation(line: 69, column: 11, scope: !166)
!173 = !DILocation(line: 69, column: 3, scope: !166)
!174 = !DILocation(line: 71, column: 10, scope: !143)
!175 = !DILocation(line: 71, column: 2, scope: !143)
!176 = !DILocation(line: 71, column: 8, scope: !143)
!177 = !DILocation(line: 72, column: 1, scope: !143)
!178 = distinct !DISubprogram(name: "msg_errno", scope: !2, file: !2, line: 87, type: !119, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !9, retainedNodes: !121)
!179 = !DILocalVariable(name: "format", arg: 1, scope: !178, file: !2, line: 87, type: !110)
!180 = !DILocation(line: 87, column: 23, scope: !178)
!181 = !DILocalVariable(name: "va", scope: !178, file: !2, line: 89, type: !125)
!182 = !DILocation(line: 89, column: 10, scope: !178)
!183 = !DILocation(line: 91, column: 2, scope: !178)
!184 = !DILocation(line: 92, column: 9, scope: !178)
!185 = !DILocation(line: 92, column: 23, scope: !178)
!186 = !DILocation(line: 92, column: 2, scope: !178)
!187 = !DILocation(line: 93, column: 2, scope: !178)
!188 = !DILocation(line: 94, column: 1, scope: !178)
!189 = distinct !DISubprogram(name: "xmalloc", scope: !2, file: !2, line: 98, type: !190, scopeLine: 99, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !9, retainedNodes: !121)
!190 = !DISubroutineType(types: !191)
!191 = !{!12, !192}
!192 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !193, line: 18, baseType: !194)
!193 = !DIFile(filename: "/usr/lib/llvm-18/lib/clang/18/include/__stddef_size_t.h", directory: "", checksumkind: CSK_MD5, checksum: "2c44e821a2b1951cde2eb0fb2e656867")
!194 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!195 = !DILocalVariable(name: "size", arg: 1, scope: !189, file: !2, line: 98, type: !192)
!196 = !DILocation(line: 98, column: 16, scope: !189)
!197 = !DILocalVariable(name: "p", scope: !189, file: !2, line: 100, type: !12)
!198 = !DILocation(line: 100, column: 8, scope: !189)
!199 = !DILocation(line: 100, column: 19, scope: !189)
!200 = !DILocation(line: 100, column: 12, scope: !189)
!201 = !DILocation(line: 101, column: 6, scope: !202)
!202 = distinct !DILexicalBlock(scope: !189, file: !2, line: 101, column: 6)
!203 = !DILocation(line: 101, column: 8, scope: !202)
!204 = !DILocation(line: 101, column: 16, scope: !202)
!205 = !DILocation(line: 101, column: 19, scope: !202)
!206 = !DILocation(line: 101, column: 24, scope: !202)
!207 = !DILocation(line: 101, column: 6, scope: !189)
!208 = !DILocation(line: 102, column: 7, scope: !202)
!209 = !DILocation(line: 102, column: 5, scope: !202)
!210 = !DILocation(line: 102, column: 3, scope: !202)
!211 = !DILocation(line: 103, column: 6, scope: !212)
!212 = distinct !DILexicalBlock(scope: !189, file: !2, line: 103, column: 6)
!213 = !DILocation(line: 103, column: 8, scope: !212)
!214 = !DILocation(line: 103, column: 6, scope: !189)
!215 = !DILocation(line: 104, column: 3, scope: !212)
!216 = !DILocation(line: 105, column: 9, scope: !189)
!217 = !DILocation(line: 105, column: 2, scope: !189)
!218 = distinct !DISubprogram(name: "begin_program", scope: !2, file: !2, line: 130, type: !219, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !9, retainedNodes: !121)
!219 = !DISubroutineType(types: !220)
!220 = !{null, !221}
!221 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !222, size: 64)
!222 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!223 = !DILocalVariable(name: "argv", arg: 1, scope: !218, file: !2, line: 130, type: !221)
!224 = !DILocation(line: 130, column: 22, scope: !218)
!225 = !DILocation(line: 132, column: 38, scope: !218)
!226 = !DILocation(line: 132, column: 25, scope: !218)
!227 = !DILocation(line: 132, column: 23, scope: !218)
!228 = !DILocation(line: 138, column: 1, scope: !218)
!229 = distinct !DISubprogram(name: "get_filename", scope: !2, file: !2, line: 116, type: !230, scopeLine: 117, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !9, retainedNodes: !121)
!230 = !DISubroutineType(types: !231)
!231 = !{!110, !110}
!232 = !DILocalVariable(name: "path", arg: 1, scope: !229, file: !2, line: 116, type: !110)
!233 = !DILocation(line: 116, column: 27, scope: !229)
!234 = !DILocalVariable(name: "slash", scope: !229, file: !2, line: 118, type: !110)
!235 = !DILocation(line: 118, column: 15, scope: !229)
!236 = !DILocation(line: 118, column: 32, scope: !229)
!237 = !DILocation(line: 118, column: 23, scope: !229)
!238 = !DILocation(line: 124, column: 6, scope: !239)
!239 = distinct !DILexicalBlock(scope: !229, file: !2, line: 124, column: 6)
!240 = !DILocation(line: 124, column: 12, scope: !239)
!241 = !DILocation(line: 124, column: 6, scope: !229)
!242 = !DILocation(line: 125, column: 10, scope: !239)
!243 = !DILocation(line: 125, column: 16, scope: !239)
!244 = !DILocation(line: 125, column: 3, scope: !239)
!245 = !DILocation(line: 126, column: 9, scope: !229)
!246 = !DILocation(line: 126, column: 2, scope: !229)
!247 = !DILocation(line: 127, column: 1, scope: !229)
!248 = distinct !DISubprogram(name: "xopen_for_read", scope: !2, file: !2, line: 159, type: !249, scopeLine: 160, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !9, retainedNodes: !121)
!249 = !DISubroutineType(types: !250)
!250 = !{!155, !110, !146, !251}
!251 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !252, size: 64)
!252 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "file_stream", file: !253, line: 148, size: 384, elements: !254)
!253 = !DIFile(filename: "programs/prog_util.h", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-re47mvcc/src", checksumkind: CSK_MD5, checksum: "afb71528ea46500d7b8b7cb58b15a1b2")
!254 = !{!255, !256, !257, !258, !259, !260}
!255 = !DIDerivedType(tag: DW_TAG_member, name: "fd", scope: !252, file: !253, line: 149, baseType: !155, size: 32)
!256 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !252, file: !253, line: 150, baseType: !222, size: 64, offset: 64)
!257 = !DIDerivedType(tag: DW_TAG_member, name: "is_standard_stream", scope: !252, file: !253, line: 151, baseType: !146, size: 8, offset: 128)
!258 = !DIDerivedType(tag: DW_TAG_member, name: "mmap_token", scope: !252, file: !253, line: 152, baseType: !12, size: 64, offset: 192)
!259 = !DIDerivedType(tag: DW_TAG_member, name: "mmap_mem", scope: !252, file: !253, line: 153, baseType: !12, size: 64, offset: 256)
!260 = !DIDerivedType(tag: DW_TAG_member, name: "mmap_size", scope: !252, file: !253, line: 154, baseType: !192, size: 64, offset: 320)
!261 = !DILocalVariable(name: "path", arg: 1, scope: !248, file: !2, line: 159, type: !110)
!262 = !DILocation(line: 159, column: 29, scope: !248)
!263 = !DILocalVariable(name: "symlink_ok", arg: 2, scope: !248, file: !2, line: 159, type: !146)
!264 = !DILocation(line: 159, column: 40, scope: !248)
!265 = !DILocalVariable(name: "strm", arg: 3, scope: !248, file: !2, line: 159, type: !251)
!266 = !DILocation(line: 159, column: 72, scope: !248)
!267 = !DILocation(line: 161, column: 2, scope: !248)
!268 = !DILocation(line: 161, column: 8, scope: !248)
!269 = !DILocation(line: 161, column: 19, scope: !248)
!270 = !DILocation(line: 162, column: 2, scope: !248)
!271 = !DILocation(line: 162, column: 8, scope: !248)
!272 = !DILocation(line: 162, column: 17, scope: !248)
!273 = !DILocation(line: 164, column: 6, scope: !274)
!274 = distinct !DILexicalBlock(scope: !248, file: !2, line: 164, column: 6)
!275 = !DILocation(line: 164, column: 11, scope: !274)
!276 = !DILocation(line: 164, column: 6, scope: !248)
!277 = !DILocation(line: 165, column: 3, scope: !278)
!278 = distinct !DILexicalBlock(scope: !274, file: !2, line: 164, column: 20)
!279 = !DILocation(line: 165, column: 9, scope: !278)
!280 = !DILocation(line: 165, column: 28, scope: !278)
!281 = !DILocation(line: 166, column: 3, scope: !278)
!282 = !DILocation(line: 166, column: 9, scope: !278)
!283 = !DILocation(line: 166, column: 14, scope: !278)
!284 = !DILocation(line: 167, column: 3, scope: !278)
!285 = !DILocation(line: 167, column: 9, scope: !278)
!286 = !DILocation(line: 167, column: 12, scope: !278)
!287 = !DILocation(line: 171, column: 3, scope: !278)
!288 = !DILocation(line: 174, column: 2, scope: !248)
!289 = !DILocation(line: 174, column: 8, scope: !248)
!290 = !DILocation(line: 174, column: 27, scope: !248)
!291 = !DILocation(line: 176, column: 26, scope: !248)
!292 = !DILocation(line: 176, column: 15, scope: !248)
!293 = !DILocation(line: 176, column: 2, scope: !248)
!294 = !DILocation(line: 176, column: 8, scope: !248)
!295 = !DILocation(line: 176, column: 13, scope: !248)
!296 = !DILocation(line: 177, column: 6, scope: !297)
!297 = distinct !DILexicalBlock(scope: !248, file: !2, line: 177, column: 6)
!298 = !DILocation(line: 177, column: 12, scope: !297)
!299 = !DILocation(line: 177, column: 17, scope: !297)
!300 = !DILocation(line: 177, column: 6, scope: !248)
!301 = !DILocation(line: 178, column: 3, scope: !297)
!302 = !DILocation(line: 180, column: 19, scope: !248)
!303 = !DILocation(line: 181, column: 6, scope: !248)
!304 = !DILocation(line: 180, column: 69, scope: !248)
!305 = !DILocation(line: 181, column: 35, scope: !248)
!306 = !DILocation(line: 180, column: 13, scope: !248)
!307 = !DILocation(line: 180, column: 2, scope: !248)
!308 = !DILocation(line: 180, column: 8, scope: !248)
!309 = !DILocation(line: 180, column: 11, scope: !248)
!310 = !DILocation(line: 182, column: 6, scope: !311)
!311 = distinct !DILexicalBlock(scope: !248, file: !2, line: 182, column: 6)
!312 = !DILocation(line: 182, column: 12, scope: !311)
!313 = !DILocation(line: 182, column: 15, scope: !311)
!314 = !DILocation(line: 182, column: 6, scope: !248)
!315 = !DILocation(line: 183, column: 45, scope: !316)
!316 = distinct !DILexicalBlock(scope: !311, file: !2, line: 182, column: 20)
!317 = !DILocation(line: 183, column: 51, scope: !316)
!318 = !DILocation(line: 183, column: 3, scope: !316)
!319 = !DILocation(line: 184, column: 8, scope: !316)
!320 = !DILocation(line: 184, column: 14, scope: !316)
!321 = !DILocation(line: 184, column: 3, scope: !316)
!322 = !DILocation(line: 185, column: 3, scope: !316)
!323 = !DILocation(line: 192, column: 2, scope: !248)
!324 = !DILocation(line: 193, column: 1, scope: !248)
!325 = distinct !DISubprogram(name: "quote_path", scope: !2, file: !2, line: 142, type: !326, scopeLine: 143, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !9, retainedNodes: !121)
!326 = !DISubroutineType(types: !327)
!327 = !{!222, !110}
!328 = !DILocalVariable(name: "path", arg: 1, scope: !325, file: !2, line: 142, type: !110)
!329 = !DILocation(line: 142, column: 25, scope: !325)
!330 = !DILocalVariable(name: "len", scope: !325, file: !2, line: 144, type: !192)
!331 = !DILocation(line: 144, column: 9, scope: !325)
!332 = !DILocation(line: 144, column: 23, scope: !325)
!333 = !DILocation(line: 144, column: 15, scope: !325)
!334 = !DILocalVariable(name: "result", scope: !325, file: !2, line: 145, type: !222)
!335 = !DILocation(line: 145, column: 9, scope: !325)
!336 = !DILocation(line: 147, column: 24, scope: !325)
!337 = !DILocation(line: 147, column: 22, scope: !325)
!338 = !DILocation(line: 147, column: 28, scope: !325)
!339 = !DILocation(line: 147, column: 32, scope: !325)
!340 = !DILocation(line: 147, column: 37, scope: !325)
!341 = !DILocation(line: 147, column: 11, scope: !325)
!342 = !DILocation(line: 147, column: 9, scope: !325)
!343 = !DILocation(line: 148, column: 6, scope: !344)
!344 = distinct !DILexicalBlock(scope: !325, file: !2, line: 148, column: 6)
!345 = !DILocation(line: 148, column: 13, scope: !344)
!346 = !DILocation(line: 148, column: 6, scope: !325)
!347 = !DILocation(line: 149, column: 3, scope: !344)
!348 = !DILocation(line: 150, column: 2, scope: !325)
!349 = !DILocation(line: 150, column: 12, scope: !325)
!350 = !DILocation(line: 151, column: 11, scope: !325)
!351 = !DILocation(line: 151, column: 22, scope: !325)
!352 = !DILocation(line: 151, column: 28, scope: !325)
!353 = !DILocation(line: 151, column: 2, scope: !325)
!354 = !DILocation(line: 152, column: 2, scope: !325)
!355 = !DILocation(line: 152, column: 13, scope: !325)
!356 = !DILocation(line: 152, column: 11, scope: !325)
!357 = !DILocation(line: 152, column: 18, scope: !325)
!358 = !DILocation(line: 153, column: 2, scope: !325)
!359 = !DILocation(line: 153, column: 13, scope: !325)
!360 = !DILocation(line: 153, column: 11, scope: !325)
!361 = !DILocation(line: 153, column: 17, scope: !325)
!362 = !DILocation(line: 153, column: 22, scope: !325)
!363 = !DILocation(line: 154, column: 9, scope: !325)
!364 = !DILocation(line: 154, column: 2, scope: !325)
!365 = !DILocation(line: 155, column: 1, scope: !325)
!366 = distinct !DISubprogram(name: "xopen_for_write", scope: !2, file: !2, line: 197, type: !249, scopeLine: 198, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !9, retainedNodes: !121)
!367 = !DILocalVariable(name: "path", arg: 1, scope: !366, file: !2, line: 197, type: !110)
!368 = !DILocation(line: 197, column: 30, scope: !366)
!369 = !DILocalVariable(name: "overwrite", arg: 2, scope: !366, file: !2, line: 197, type: !146)
!370 = !DILocation(line: 197, column: 41, scope: !366)
!371 = !DILocalVariable(name: "strm", arg: 3, scope: !366, file: !2, line: 197, type: !251)
!372 = !DILocation(line: 197, column: 72, scope: !366)
!373 = !DILocalVariable(name: "ret", scope: !366, file: !2, line: 199, type: !155)
!374 = !DILocation(line: 199, column: 6, scope: !366)
!375 = !DILocation(line: 201, column: 2, scope: !366)
!376 = !DILocation(line: 201, column: 8, scope: !366)
!377 = !DILocation(line: 201, column: 19, scope: !366)
!378 = !DILocation(line: 202, column: 2, scope: !366)
!379 = !DILocation(line: 202, column: 8, scope: !366)
!380 = !DILocation(line: 202, column: 17, scope: !366)
!381 = !DILocation(line: 204, column: 6, scope: !382)
!382 = distinct !DILexicalBlock(scope: !366, file: !2, line: 204, column: 6)
!383 = !DILocation(line: 204, column: 11, scope: !382)
!384 = !DILocation(line: 204, column: 6, scope: !366)
!385 = !DILocation(line: 205, column: 3, scope: !386)
!386 = distinct !DILexicalBlock(scope: !382, file: !2, line: 204, column: 20)
!387 = !DILocation(line: 205, column: 9, scope: !386)
!388 = !DILocation(line: 205, column: 28, scope: !386)
!389 = !DILocation(line: 206, column: 3, scope: !386)
!390 = !DILocation(line: 206, column: 9, scope: !386)
!391 = !DILocation(line: 206, column: 14, scope: !386)
!392 = !DILocation(line: 207, column: 3, scope: !386)
!393 = !DILocation(line: 207, column: 9, scope: !386)
!394 = !DILocation(line: 207, column: 12, scope: !386)
!395 = !DILocation(line: 211, column: 3, scope: !386)
!396 = !DILocation(line: 214, column: 2, scope: !366)
!397 = !DILocation(line: 214, column: 8, scope: !366)
!398 = !DILocation(line: 214, column: 27, scope: !366)
!399 = !DILocation(line: 216, column: 26, scope: !366)
!400 = !DILocation(line: 216, column: 15, scope: !366)
!401 = !DILocation(line: 216, column: 2, scope: !366)
!402 = !DILocation(line: 216, column: 8, scope: !366)
!403 = !DILocation(line: 216, column: 13, scope: !366)
!404 = !DILocation(line: 217, column: 6, scope: !405)
!405 = distinct !DILexicalBlock(scope: !366, file: !2, line: 217, column: 6)
!406 = !DILocation(line: 217, column: 12, scope: !405)
!407 = !DILocation(line: 217, column: 17, scope: !405)
!408 = !DILocation(line: 217, column: 6, scope: !366)
!409 = !DILocation(line: 218, column: 3, scope: !405)
!410 = !DILocation(line: 217, column: 20, scope: !405)
!411 = !DILabel(scope: !366, name: "retry", file: !2, line: 219)
!412 = !DILocation(line: 219, column: 1, scope: !366)
!413 = !DILocation(line: 220, column: 19, scope: !366)
!414 = !DILocation(line: 220, column: 13, scope: !366)
!415 = !DILocation(line: 220, column: 2, scope: !366)
!416 = !DILocation(line: 220, column: 8, scope: !366)
!417 = !DILocation(line: 220, column: 11, scope: !366)
!418 = !DILocation(line: 222, column: 6, scope: !419)
!419 = distinct !DILexicalBlock(scope: !366, file: !2, line: 222, column: 6)
!420 = !DILocation(line: 222, column: 12, scope: !419)
!421 = !DILocation(line: 222, column: 15, scope: !419)
!422 = !DILocation(line: 222, column: 6, scope: !366)
!423 = !DILocation(line: 223, column: 7, scope: !424)
!424 = distinct !DILexicalBlock(scope: !425, file: !2, line: 223, column: 7)
!425 = distinct !DILexicalBlock(scope: !419, file: !2, line: 222, column: 20)
!426 = !DILocation(line: 223, column: 13, scope: !424)
!427 = !DILocation(line: 223, column: 7, scope: !425)
!428 = !DILocation(line: 224, column: 46, scope: !429)
!429 = distinct !DILexicalBlock(scope: !424, file: !2, line: 223, column: 24)
!430 = !DILocation(line: 224, column: 52, scope: !429)
!431 = !DILocation(line: 224, column: 4, scope: !429)
!432 = !DILocation(line: 225, column: 4, scope: !429)
!433 = !DILocation(line: 227, column: 8, scope: !434)
!434 = distinct !DILexicalBlock(scope: !425, file: !2, line: 227, column: 7)
!435 = !DILocation(line: 227, column: 7, scope: !425)
!436 = !DILocation(line: 228, column: 9, scope: !437)
!437 = distinct !DILexicalBlock(scope: !438, file: !2, line: 228, column: 8)
!438 = distinct !DILexicalBlock(scope: !434, file: !2, line: 227, column: 19)
!439 = !DILocation(line: 228, column: 31, scope: !437)
!440 = !DILocation(line: 228, column: 35, scope: !437)
!441 = !DILocation(line: 228, column: 8, scope: !438)
!442 = !DILocation(line: 230, column: 9, scope: !443)
!443 = distinct !DILexicalBlock(scope: !437, file: !2, line: 228, column: 57)
!444 = !DILocation(line: 230, column: 15, scope: !443)
!445 = !DILocation(line: 229, column: 5, scope: !443)
!446 = !DILocation(line: 231, column: 9, scope: !443)
!447 = !DILocation(line: 232, column: 5, scope: !443)
!448 = !DILocation(line: 234, column: 12, scope: !438)
!449 = !DILocation(line: 236, column: 5, scope: !438)
!450 = !DILocation(line: 236, column: 27, scope: !438)
!451 = !DILocation(line: 236, column: 33, scope: !438)
!452 = !DILocation(line: 234, column: 4, scope: !438)
!453 = !DILocation(line: 237, column: 8, scope: !454)
!454 = distinct !DILexicalBlock(scope: !438, file: !2, line: 237, column: 8)
!455 = !DILocation(line: 237, column: 18, scope: !454)
!456 = !DILocation(line: 237, column: 8, scope: !438)
!457 = !DILocation(line: 238, column: 5, scope: !458)
!458 = distinct !DILexicalBlock(scope: !454, file: !2, line: 237, column: 26)
!459 = !DILocation(line: 239, column: 5, scope: !458)
!460 = !DILocation(line: 241, column: 3, scope: !438)
!461 = !DILocation(line: 242, column: 15, scope: !462)
!462 = distinct !DILexicalBlock(scope: !425, file: !2, line: 242, column: 7)
!463 = !DILocation(line: 242, column: 7, scope: !462)
!464 = !DILocation(line: 242, column: 21, scope: !462)
!465 = !DILocation(line: 242, column: 7, scope: !425)
!466 = !DILocation(line: 243, column: 38, scope: !467)
!467 = distinct !DILexicalBlock(scope: !462, file: !2, line: 242, column: 27)
!468 = !DILocation(line: 243, column: 44, scope: !467)
!469 = !DILocation(line: 243, column: 4, scope: !467)
!470 = !DILocation(line: 244, column: 4, scope: !467)
!471 = !DILocation(line: 246, column: 3, scope: !425)
!472 = !DILocation(line: 249, column: 2, scope: !366)
!473 = !DILabel(scope: !366, name: "err", file: !2, line: 251)
!474 = !DILocation(line: 251, column: 1, scope: !366)
!475 = !DILocation(line: 252, column: 7, scope: !366)
!476 = !DILocation(line: 252, column: 13, scope: !366)
!477 = !DILocation(line: 252, column: 2, scope: !366)
!478 = !DILocation(line: 253, column: 9, scope: !366)
!479 = !DILocation(line: 253, column: 2, scope: !366)
!480 = !DILocation(line: 254, column: 1, scope: !366)
!481 = distinct !DISubprogram(name: "map_file_contents", scope: !2, file: !2, line: 302, type: !482, scopeLine: 303, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !9, retainedNodes: !121)
!482 = !DISubroutineType(types: !483)
!483 = !{!155, !251, !484}
!484 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !485, line: 54, baseType: !486)
!485 = !DIFile(filename: "programs/../common/common_defs.h", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-re47mvcc/src", checksumkind: CSK_MD5, checksum: "8fb9924cfb41ec198685f08ad8d0a8eb")
!486 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint64_t", file: !487, line: 27, baseType: !488)
!487 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "256fcabbefa27ca8cf5e6d37525e6e16")
!488 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint64_t", file: !489, line: 45, baseType: !194)
!489 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "e1865d9fe29fe1b5ced550b7ba458f9e")
!490 = !DILocalVariable(name: "strm", arg: 1, scope: !481, file: !2, line: 302, type: !251)
!491 = !DILocation(line: 302, column: 39, scope: !481)
!492 = !DILocalVariable(name: "size", arg: 2, scope: !481, file: !2, line: 302, type: !484)
!493 = !DILocation(line: 302, column: 49, scope: !481)
!494 = !DILocation(line: 304, column: 6, scope: !495)
!495 = distinct !DILexicalBlock(scope: !481, file: !2, line: 304, column: 6)
!496 = !DILocation(line: 304, column: 11, scope: !495)
!497 = !DILocation(line: 304, column: 6, scope: !481)
!498 = !DILocation(line: 305, column: 29, scope: !495)
!499 = !DILocation(line: 305, column: 10, scope: !495)
!500 = !DILocation(line: 305, column: 3, scope: !495)
!501 = !DILocation(line: 307, column: 6, scope: !502)
!502 = distinct !DILexicalBlock(scope: !481, file: !2, line: 307, column: 6)
!503 = !DILocation(line: 307, column: 11, scope: !502)
!504 = !DILocation(line: 307, column: 6, scope: !481)
!505 = !DILocation(line: 309, column: 7, scope: !506)
!506 = distinct !DILexicalBlock(scope: !502, file: !2, line: 307, column: 23)
!507 = !DILocation(line: 309, column: 13, scope: !506)
!508 = !DILocation(line: 308, column: 3, scope: !506)
!509 = !DILocation(line: 310, column: 3, scope: !506)
!510 = !DILocation(line: 334, column: 30, scope: !481)
!511 = !DILocation(line: 334, column: 59, scope: !481)
!512 = !DILocation(line: 334, column: 65, scope: !481)
!513 = !DILocation(line: 334, column: 19, scope: !481)
!514 = !DILocation(line: 334, column: 2, scope: !481)
!515 = !DILocation(line: 334, column: 8, scope: !481)
!516 = !DILocation(line: 334, column: 17, scope: !481)
!517 = !DILocation(line: 335, column: 6, scope: !518)
!518 = distinct !DILexicalBlock(scope: !481, file: !2, line: 335, column: 6)
!519 = !DILocation(line: 335, column: 12, scope: !518)
!520 = !DILocation(line: 335, column: 21, scope: !518)
!521 = !DILocation(line: 335, column: 6, scope: !481)
!522 = !DILocation(line: 336, column: 3, scope: !523)
!523 = distinct !DILexicalBlock(scope: !518, file: !2, line: 335, column: 36)
!524 = !DILocation(line: 336, column: 9, scope: !523)
!525 = !DILocation(line: 336, column: 18, scope: !523)
!526 = !DILocation(line: 337, column: 7, scope: !527)
!527 = distinct !DILexicalBlock(scope: !523, file: !2, line: 337, column: 7)
!528 = !DILocation(line: 337, column: 13, scope: !527)
!529 = !DILocation(line: 337, column: 7, scope: !523)
!530 = !DILocation(line: 338, column: 30, scope: !527)
!531 = !DILocation(line: 338, column: 11, scope: !527)
!532 = !DILocation(line: 338, column: 4, scope: !527)
!533 = !DILocation(line: 339, column: 7, scope: !534)
!534 = distinct !DILexicalBlock(scope: !523, file: !2, line: 339, column: 7)
!535 = !DILocation(line: 339, column: 13, scope: !534)
!536 = !DILocation(line: 339, column: 7, scope: !523)
!537 = !DILocation(line: 341, column: 19, scope: !538)
!538 = distinct !DILexicalBlock(scope: !534, file: !2, line: 339, column: 24)
!539 = !DILocation(line: 341, column: 25, scope: !538)
!540 = !DILocation(line: 340, column: 4, scope: !538)
!541 = !DILocation(line: 342, column: 3, scope: !538)
!542 = !DILocation(line: 344, column: 7, scope: !543)
!543 = distinct !DILexicalBlock(scope: !534, file: !2, line: 342, column: 10)
!544 = !DILocation(line: 344, column: 13, scope: !543)
!545 = !DILocation(line: 343, column: 4, scope: !543)
!546 = !DILocation(line: 346, column: 3, scope: !523)
!547 = !DILocation(line: 352, column: 21, scope: !481)
!548 = !DILocation(line: 352, column: 2, scope: !481)
!549 = !DILocation(line: 352, column: 8, scope: !481)
!550 = !DILocation(line: 352, column: 19, scope: !481)
!551 = !DILocation(line: 355, column: 20, scope: !481)
!552 = !DILocation(line: 355, column: 2, scope: !481)
!553 = !DILocation(line: 355, column: 8, scope: !481)
!554 = !DILocation(line: 355, column: 18, scope: !481)
!555 = !DILocation(line: 356, column: 2, scope: !481)
!556 = !DILocation(line: 357, column: 1, scope: !481)
!557 = distinct !DISubprogram(name: "read_full_contents", scope: !2, file: !2, line: 258, type: !558, scopeLine: 259, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !9, retainedNodes: !121)
!558 = !DISubroutineType(types: !559)
!559 = !{!155, !251}
!560 = !DILocalVariable(name: "strm", arg: 1, scope: !557, file: !2, line: 258, type: !251)
!561 = !DILocation(line: 258, column: 40, scope: !557)
!562 = !DILocalVariable(name: "filled", scope: !557, file: !2, line: 260, type: !192)
!563 = !DILocation(line: 260, column: 9, scope: !557)
!564 = !DILocalVariable(name: "capacity", scope: !557, file: !2, line: 261, type: !192)
!565 = !DILocation(line: 261, column: 9, scope: !557)
!566 = !DILocalVariable(name: "buf", scope: !557, file: !2, line: 262, type: !222)
!567 = !DILocation(line: 262, column: 8, scope: !557)
!568 = !DILocalVariable(name: "ret", scope: !557, file: !2, line: 263, type: !155)
!569 = !DILocation(line: 263, column: 6, scope: !557)
!570 = !DILocation(line: 265, column: 16, scope: !557)
!571 = !DILocation(line: 265, column: 8, scope: !557)
!572 = !DILocation(line: 265, column: 6, scope: !557)
!573 = !DILocation(line: 266, column: 6, scope: !574)
!574 = distinct !DILexicalBlock(scope: !557, file: !2, line: 266, column: 6)
!575 = !DILocation(line: 266, column: 10, scope: !574)
!576 = !DILocation(line: 266, column: 6, scope: !557)
!577 = !DILocation(line: 267, column: 3, scope: !574)
!578 = !DILocation(line: 268, column: 2, scope: !557)
!579 = !DILocation(line: 269, column: 7, scope: !580)
!580 = distinct !DILexicalBlock(scope: !581, file: !2, line: 269, column: 7)
!581 = distinct !DILexicalBlock(scope: !557, file: !2, line: 268, column: 5)
!582 = !DILocation(line: 269, column: 17, scope: !580)
!583 = !DILocation(line: 269, column: 14, scope: !580)
!584 = !DILocation(line: 269, column: 7, scope: !581)
!585 = !DILocalVariable(name: "newbuf", scope: !586, file: !2, line: 270, type: !222)
!586 = distinct !DILexicalBlock(scope: !580, file: !2, line: 269, column: 27)
!587 = !DILocation(line: 270, column: 10, scope: !586)
!588 = !DILocation(line: 272, column: 8, scope: !589)
!589 = distinct !DILexicalBlock(scope: !586, file: !2, line: 272, column: 8)
!590 = !DILocation(line: 272, column: 17, scope: !589)
!591 = !DILocation(line: 272, column: 8, scope: !586)
!592 = !DILocation(line: 273, column: 5, scope: !589)
!593 = !DILocation(line: 274, column: 16, scope: !586)
!594 = !DILocation(line: 274, column: 13, scope: !586)
!595 = !DILocation(line: 275, column: 21, scope: !586)
!596 = !DILocation(line: 275, column: 26, scope: !586)
!597 = !DILocation(line: 275, column: 13, scope: !586)
!598 = !DILocation(line: 275, column: 11, scope: !586)
!599 = !DILocation(line: 276, column: 8, scope: !600)
!600 = distinct !DILexicalBlock(scope: !586, file: !2, line: 276, column: 8)
!601 = !DILocation(line: 276, column: 15, scope: !600)
!602 = !DILocation(line: 276, column: 8, scope: !586)
!603 = !DILocation(line: 277, column: 5, scope: !600)
!604 = !DILocation(line: 278, column: 10, scope: !586)
!605 = !DILocation(line: 278, column: 8, scope: !586)
!606 = !DILocation(line: 279, column: 3, scope: !586)
!607 = !DILocation(line: 280, column: 15, scope: !581)
!608 = !DILocation(line: 280, column: 22, scope: !581)
!609 = !DILocation(line: 280, column: 26, scope: !581)
!610 = !DILocation(line: 280, column: 35, scope: !581)
!611 = !DILocation(line: 280, column: 46, scope: !581)
!612 = !DILocation(line: 280, column: 44, scope: !581)
!613 = !DILocation(line: 280, column: 9, scope: !581)
!614 = !DILocation(line: 280, column: 7, scope: !581)
!615 = !DILocation(line: 281, column: 7, scope: !616)
!616 = distinct !DILexicalBlock(scope: !581, file: !2, line: 281, column: 7)
!617 = !DILocation(line: 281, column: 11, scope: !616)
!618 = !DILocation(line: 281, column: 7, scope: !581)
!619 = !DILocation(line: 282, column: 4, scope: !616)
!620 = !DILocation(line: 283, column: 13, scope: !581)
!621 = !DILocation(line: 283, column: 10, scope: !581)
!622 = !DILocation(line: 284, column: 2, scope: !581)
!623 = !DILocation(line: 284, column: 11, scope: !557)
!624 = !DILocation(line: 284, column: 15, scope: !557)
!625 = distinct !{!625, !578, !626}
!626 = !DILocation(line: 284, column: 19, scope: !557)
!627 = !DILocation(line: 286, column: 19, scope: !557)
!628 = !DILocation(line: 286, column: 2, scope: !557)
!629 = !DILocation(line: 286, column: 8, scope: !557)
!630 = !DILocation(line: 286, column: 17, scope: !557)
!631 = !DILocation(line: 287, column: 20, scope: !557)
!632 = !DILocation(line: 287, column: 2, scope: !557)
!633 = !DILocation(line: 287, column: 8, scope: !557)
!634 = !DILocation(line: 287, column: 18, scope: !557)
!635 = !DILocation(line: 288, column: 2, scope: !557)
!636 = !DILabel(scope: !557, name: "err", file: !2, line: 290)
!637 = !DILocation(line: 290, column: 1, scope: !557)
!638 = !DILocation(line: 291, column: 7, scope: !557)
!639 = !DILocation(line: 291, column: 2, scope: !557)
!640 = !DILocation(line: 292, column: 9, scope: !557)
!641 = !DILocation(line: 292, column: 2, scope: !557)
!642 = !DILabel(scope: !557, name: "oom", file: !2, line: 293)
!643 = !DILocation(line: 293, column: 1, scope: !557)
!644 = !DILocation(line: 295, column: 48, scope: !557)
!645 = !DILocation(line: 295, column: 54, scope: !557)
!646 = !DILocation(line: 294, column: 2, scope: !557)
!647 = !DILocation(line: 296, column: 6, scope: !557)
!648 = !DILocation(line: 297, column: 2, scope: !557)
!649 = !DILocation(line: 298, column: 1, scope: !557)
!650 = distinct !DISubprogram(name: "xread", scope: !2, file: !2, line: 364, type: !651, scopeLine: 365, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !9, retainedNodes: !121)
!651 = !DISubroutineType(types: !652)
!652 = !{!653, !251, !12, !192}
!653 = !DIDerivedType(tag: DW_TAG_typedef, name: "ssize_t", file: !654, line: 78, baseType: !655)
!654 = !DIFile(filename: "/usr/include/stdio.h", directory: "", checksumkind: CSK_MD5, checksum: "1e435c46987a169d9f9186f63a512303")
!655 = !DIDerivedType(tag: DW_TAG_typedef, name: "__ssize_t", file: !489, line: 194, baseType: !656)
!656 = !DIBasicType(name: "long", size: 64, encoding: DW_ATE_signed)
!657 = !DILocalVariable(name: "strm", arg: 1, scope: !650, file: !2, line: 364, type: !251)
!658 = !DILocation(line: 364, column: 27, scope: !650)
!659 = !DILocalVariable(name: "buf", arg: 2, scope: !650, file: !2, line: 364, type: !12)
!660 = !DILocation(line: 364, column: 39, scope: !650)
!661 = !DILocalVariable(name: "count", arg: 3, scope: !650, file: !2, line: 364, type: !192)
!662 = !DILocation(line: 364, column: 51, scope: !650)
!663 = !DILocalVariable(name: "p", scope: !650, file: !2, line: 366, type: !222)
!664 = !DILocation(line: 366, column: 8, scope: !650)
!665 = !DILocation(line: 366, column: 12, scope: !650)
!666 = !DILocalVariable(name: "orig_count", scope: !650, file: !2, line: 367, type: !192)
!667 = !DILocation(line: 367, column: 9, scope: !650)
!668 = !DILocation(line: 367, column: 22, scope: !650)
!669 = !DILocation(line: 369, column: 2, scope: !650)
!670 = !DILocation(line: 369, column: 9, scope: !650)
!671 = !DILocation(line: 369, column: 15, scope: !650)
!672 = !DILocalVariable(name: "res", scope: !673, file: !2, line: 370, type: !653)
!673 = distinct !DILexicalBlock(scope: !650, file: !2, line: 369, column: 21)
!674 = !DILocation(line: 370, column: 11, scope: !673)
!675 = !DILocation(line: 370, column: 22, scope: !673)
!676 = !DILocation(line: 370, column: 28, scope: !673)
!677 = !DILocation(line: 370, column: 32, scope: !673)
!678 = !DILocation(line: 370, column: 35, scope: !673)
!679 = !DILocation(line: 370, column: 17, scope: !673)
!680 = !DILocation(line: 371, column: 7, scope: !681)
!681 = distinct !DILexicalBlock(scope: !673, file: !2, line: 371, column: 7)
!682 = !DILocation(line: 371, column: 11, scope: !681)
!683 = !DILocation(line: 371, column: 7, scope: !673)
!684 = !DILocation(line: 372, column: 4, scope: !681)
!685 = !DILocation(line: 373, column: 7, scope: !686)
!686 = distinct !DILexicalBlock(scope: !673, file: !2, line: 373, column: 7)
!687 = !DILocation(line: 373, column: 11, scope: !686)
!688 = !DILocation(line: 373, column: 7, scope: !673)
!689 = !DILocation(line: 374, column: 8, scope: !690)
!690 = distinct !DILexicalBlock(scope: !691, file: !2, line: 374, column: 8)
!691 = distinct !DILexicalBlock(scope: !686, file: !2, line: 373, column: 16)
!692 = !DILocation(line: 374, column: 14, scope: !690)
!693 = !DILocation(line: 374, column: 24, scope: !690)
!694 = !DILocation(line: 374, column: 27, scope: !690)
!695 = !DILocation(line: 374, column: 33, scope: !690)
!696 = !DILocation(line: 374, column: 8, scope: !691)
!697 = !DILocation(line: 375, column: 5, scope: !690)
!698 = distinct !{!698, !669, !699}
!699 = !DILocation(line: 381, column: 2, scope: !650)
!700 = !DILocation(line: 376, column: 40, scope: !691)
!701 = !DILocation(line: 376, column: 46, scope: !691)
!702 = !DILocation(line: 376, column: 4, scope: !691)
!703 = !DILocation(line: 377, column: 4, scope: !691)
!704 = !DILocation(line: 379, column: 8, scope: !673)
!705 = !DILocation(line: 379, column: 5, scope: !673)
!706 = !DILocation(line: 380, column: 12, scope: !673)
!707 = !DILocation(line: 380, column: 9, scope: !673)
!708 = !DILocation(line: 382, column: 9, scope: !650)
!709 = !DILocation(line: 382, column: 22, scope: !650)
!710 = !DILocation(line: 382, column: 20, scope: !650)
!711 = !DILocation(line: 382, column: 2, scope: !650)
!712 = !DILocation(line: 383, column: 1, scope: !650)
!713 = distinct !DISubprogram(name: "full_write", scope: !2, file: !2, line: 387, type: !714, scopeLine: 388, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !9, retainedNodes: !121)
!714 = !DISubroutineType(types: !715)
!715 = !{!155, !251, !716, !192}
!716 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !717, size: 64)
!717 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!718 = !DILocalVariable(name: "strm", arg: 1, scope: !713, file: !2, line: 387, type: !251)
!719 = !DILocation(line: 387, column: 32, scope: !713)
!720 = !DILocalVariable(name: "buf", arg: 2, scope: !713, file: !2, line: 387, type: !716)
!721 = !DILocation(line: 387, column: 50, scope: !713)
!722 = !DILocalVariable(name: "count", arg: 3, scope: !713, file: !2, line: 387, type: !192)
!723 = !DILocation(line: 387, column: 62, scope: !713)
!724 = !DILocalVariable(name: "p", scope: !713, file: !2, line: 389, type: !110)
!725 = !DILocation(line: 389, column: 14, scope: !713)
!726 = !DILocation(line: 389, column: 18, scope: !713)
!727 = !DILocation(line: 391, column: 2, scope: !713)
!728 = !DILocation(line: 391, column: 9, scope: !713)
!729 = !DILocation(line: 391, column: 15, scope: !713)
!730 = !DILocalVariable(name: "res", scope: !731, file: !2, line: 392, type: !653)
!731 = distinct !DILexicalBlock(scope: !713, file: !2, line: 391, column: 21)
!732 = !DILocation(line: 392, column: 11, scope: !731)
!733 = !DILocation(line: 392, column: 23, scope: !731)
!734 = !DILocation(line: 392, column: 29, scope: !731)
!735 = !DILocation(line: 392, column: 33, scope: !731)
!736 = !DILocation(line: 392, column: 36, scope: !731)
!737 = !DILocation(line: 392, column: 17, scope: !731)
!738 = !DILocation(line: 393, column: 7, scope: !739)
!739 = distinct !DILexicalBlock(scope: !731, file: !2, line: 393, column: 7)
!740 = !DILocation(line: 393, column: 11, scope: !739)
!741 = !DILocation(line: 393, column: 7, scope: !731)
!742 = !DILocation(line: 394, column: 38, scope: !743)
!743 = distinct !DILexicalBlock(scope: !739, file: !2, line: 393, column: 17)
!744 = !DILocation(line: 394, column: 44, scope: !743)
!745 = !DILocation(line: 394, column: 4, scope: !743)
!746 = !DILocation(line: 395, column: 4, scope: !743)
!747 = !DILocation(line: 397, column: 8, scope: !731)
!748 = !DILocation(line: 397, column: 5, scope: !731)
!749 = !DILocation(line: 398, column: 12, scope: !731)
!750 = !DILocation(line: 398, column: 9, scope: !731)
!751 = distinct !{!751, !727, !752}
!752 = !DILocation(line: 399, column: 2, scope: !713)
!753 = !DILocation(line: 400, column: 2, scope: !713)
!754 = !DILocation(line: 401, column: 1, scope: !713)
!755 = distinct !DISubprogram(name: "xclose", scope: !2, file: !2, line: 405, type: !558, scopeLine: 406, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !9, retainedNodes: !121)
!756 = !DILocalVariable(name: "strm", arg: 1, scope: !755, file: !2, line: 405, type: !251)
!757 = !DILocation(line: 405, column: 28, scope: !755)
!758 = !DILocalVariable(name: "ret", scope: !755, file: !2, line: 407, type: !155)
!759 = !DILocation(line: 407, column: 6, scope: !755)
!760 = !DILocation(line: 409, column: 7, scope: !761)
!761 = distinct !DILexicalBlock(scope: !755, file: !2, line: 409, column: 6)
!762 = !DILocation(line: 409, column: 13, scope: !761)
!763 = !DILocation(line: 409, column: 6, scope: !755)
!764 = !DILocation(line: 410, column: 13, scope: !765)
!765 = distinct !DILexicalBlock(scope: !766, file: !2, line: 410, column: 7)
!766 = distinct !DILexicalBlock(scope: !761, file: !2, line: 409, column: 33)
!767 = !DILocation(line: 410, column: 19, scope: !765)
!768 = !DILocation(line: 410, column: 7, scope: !765)
!769 = !DILocation(line: 410, column: 23, scope: !765)
!770 = !DILocation(line: 410, column: 7, scope: !766)
!771 = !DILocation(line: 411, column: 35, scope: !772)
!772 = distinct !DILexicalBlock(scope: !765, file: !2, line: 410, column: 29)
!773 = !DILocation(line: 411, column: 41, scope: !772)
!774 = !DILocation(line: 411, column: 4, scope: !772)
!775 = !DILocation(line: 412, column: 8, scope: !772)
!776 = !DILocation(line: 413, column: 3, scope: !772)
!777 = !DILocation(line: 414, column: 8, scope: !766)
!778 = !DILocation(line: 414, column: 14, scope: !766)
!779 = !DILocation(line: 414, column: 3, scope: !766)
!780 = !DILocation(line: 415, column: 2, scope: !766)
!781 = !DILocation(line: 417, column: 6, scope: !782)
!782 = distinct !DILexicalBlock(scope: !755, file: !2, line: 417, column: 6)
!783 = !DILocation(line: 417, column: 12, scope: !782)
!784 = !DILocation(line: 417, column: 23, scope: !782)
!785 = !DILocation(line: 417, column: 6, scope: !755)
!786 = !DILocation(line: 422, column: 10, scope: !787)
!787 = distinct !DILexicalBlock(scope: !782, file: !2, line: 417, column: 32)
!788 = !DILocation(line: 422, column: 16, scope: !787)
!789 = !DILocation(line: 422, column: 26, scope: !787)
!790 = !DILocation(line: 422, column: 32, scope: !787)
!791 = !DILocation(line: 422, column: 3, scope: !787)
!792 = !DILocation(line: 424, column: 3, scope: !787)
!793 = !DILocation(line: 424, column: 9, scope: !787)
!794 = !DILocation(line: 424, column: 20, scope: !787)
!795 = !DILocation(line: 425, column: 2, scope: !787)
!796 = !DILocation(line: 426, column: 8, scope: !797)
!797 = distinct !DILexicalBlock(scope: !782, file: !2, line: 425, column: 9)
!798 = !DILocation(line: 426, column: 14, scope: !797)
!799 = !DILocation(line: 426, column: 3, scope: !797)
!800 = !DILocation(line: 428, column: 2, scope: !755)
!801 = !DILocation(line: 428, column: 8, scope: !755)
!802 = !DILocation(line: 428, column: 17, scope: !755)
!803 = !DILocation(line: 429, column: 2, scope: !755)
!804 = !DILocation(line: 429, column: 8, scope: !755)
!805 = !DILocation(line: 429, column: 11, scope: !755)
!806 = !DILocation(line: 430, column: 2, scope: !755)
!807 = !DILocation(line: 430, column: 8, scope: !755)
!808 = !DILocation(line: 430, column: 13, scope: !755)
!809 = !DILocation(line: 431, column: 9, scope: !755)
!810 = !DILocation(line: 431, column: 2, scope: !755)
!811 = distinct !DISubprogram(name: "parse_compression_level", scope: !2, file: !2, line: 439, type: !812, scopeLine: 440, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !9, retainedNodes: !121)
!812 = !DISubroutineType(types: !813)
!813 = !{!155, !4, !110}
!814 = !DILocalVariable(name: "opt_char", arg: 1, scope: !811, file: !2, line: 439, type: !4)
!815 = !DILocation(line: 439, column: 31, scope: !811)
!816 = !DILocalVariable(name: "arg", arg: 2, scope: !811, file: !2, line: 439, type: !110)
!817 = !DILocation(line: 439, column: 54, scope: !811)
!818 = !DILocalVariable(name: "level", scope: !811, file: !2, line: 441, type: !155)
!819 = !DILocation(line: 441, column: 6, scope: !811)
!820 = !DILocation(line: 443, column: 6, scope: !821)
!821 = distinct !DILexicalBlock(scope: !811, file: !2, line: 443, column: 6)
!822 = !DILocation(line: 443, column: 10, scope: !821)
!823 = !DILocation(line: 443, column: 6, scope: !811)
!824 = !DILocation(line: 444, column: 7, scope: !821)
!825 = !DILocation(line: 444, column: 3, scope: !821)
!826 = !DILocation(line: 446, column: 6, scope: !827)
!827 = distinct !DILexicalBlock(scope: !811, file: !2, line: 446, column: 6)
!828 = !DILocation(line: 446, column: 15, scope: !827)
!829 = !DILocation(line: 446, column: 21, scope: !827)
!830 = !DILocation(line: 446, column: 24, scope: !827)
!831 = !DILocation(line: 446, column: 33, scope: !827)
!832 = !DILocation(line: 446, column: 6, scope: !811)
!833 = !DILocation(line: 447, column: 3, scope: !827)
!834 = !DILocation(line: 448, column: 10, scope: !811)
!835 = !DILocation(line: 448, column: 19, scope: !811)
!836 = !DILocation(line: 448, column: 8, scope: !811)
!837 = !DILocation(line: 450, column: 6, scope: !838)
!838 = distinct !DILexicalBlock(scope: !811, file: !2, line: 450, column: 6)
!839 = !DILocation(line: 450, column: 13, scope: !838)
!840 = !DILocation(line: 450, column: 6, scope: !811)
!841 = !DILocation(line: 451, column: 7, scope: !842)
!842 = distinct !DILexicalBlock(scope: !843, file: !2, line: 451, column: 7)
!843 = distinct !DILexicalBlock(scope: !838, file: !2, line: 450, column: 22)
!844 = !DILocation(line: 451, column: 14, scope: !842)
!845 = !DILocation(line: 451, column: 20, scope: !842)
!846 = !DILocation(line: 451, column: 23, scope: !842)
!847 = !DILocation(line: 451, column: 30, scope: !842)
!848 = !DILocation(line: 451, column: 7, scope: !843)
!849 = !DILocation(line: 452, column: 4, scope: !842)
!850 = !DILocation(line: 453, column: 7, scope: !851)
!851 = distinct !DILexicalBlock(scope: !843, file: !2, line: 453, column: 7)
!852 = !DILocation(line: 453, column: 14, scope: !851)
!853 = !DILocation(line: 453, column: 7, scope: !843)
!854 = !DILocation(line: 454, column: 4, scope: !851)
!855 = !DILocation(line: 455, column: 7, scope: !856)
!856 = distinct !DILexicalBlock(scope: !843, file: !2, line: 455, column: 7)
!857 = !DILocation(line: 455, column: 13, scope: !856)
!858 = !DILocation(line: 455, column: 7, scope: !843)
!859 = !DILocation(line: 456, column: 4, scope: !856)
!860 = !DILocation(line: 457, column: 12, scope: !843)
!861 = !DILocation(line: 457, column: 18, scope: !843)
!862 = !DILocation(line: 457, column: 27, scope: !843)
!863 = !DILocation(line: 457, column: 34, scope: !843)
!864 = !DILocation(line: 457, column: 24, scope: !843)
!865 = !DILocation(line: 457, column: 9, scope: !843)
!866 = !DILocation(line: 458, column: 2, scope: !843)
!867 = !DILocation(line: 460, column: 6, scope: !868)
!868 = distinct !DILexicalBlock(scope: !811, file: !2, line: 460, column: 6)
!869 = !DILocation(line: 460, column: 12, scope: !868)
!870 = !DILocation(line: 460, column: 16, scope: !868)
!871 = !DILocation(line: 460, column: 19, scope: !868)
!872 = !DILocation(line: 460, column: 25, scope: !868)
!873 = !DILocation(line: 460, column: 6, scope: !811)
!874 = !DILocation(line: 461, column: 3, scope: !868)
!875 = !DILocation(line: 463, column: 9, scope: !811)
!876 = !DILocation(line: 463, column: 2, scope: !811)
!877 = !DILabel(scope: !811, name: "invalid", file: !2, line: 465)
!878 = !DILocation(line: 465, column: 1, scope: !811)
!879 = !DILocation(line: 467, column: 50, scope: !811)
!880 = !DILocation(line: 467, column: 60, scope: !811)
!881 = !DILocation(line: 466, column: 2, scope: !811)
!882 = !DILocation(line: 468, column: 2, scope: !811)
!883 = !DILocation(line: 469, column: 1, scope: !811)
!884 = distinct !DISubprogram(name: "alloc_compressor", scope: !2, file: !2, line: 473, type: !885, scopeLine: 474, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !9, retainedNodes: !121)
!885 = !DISubroutineType(types: !886)
!886 = !{!887, !155}
!887 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !888, size: 64)
!888 = !DICompositeType(tag: DW_TAG_structure_type, name: "libdeflate_compressor", file: !889, line: 58, flags: DIFlagFwdDecl)
!889 = !DIFile(filename: "./libdeflate.h", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-re47mvcc/src", checksumkind: CSK_MD5, checksum: "917b4481da63d094bd99c1935dce8f91")
!890 = !DILocalVariable(name: "level", arg: 1, scope: !884, file: !2, line: 473, type: !155)
!891 = !DILocation(line: 473, column: 22, scope: !884)
!892 = !DILocalVariable(name: "c", scope: !884, file: !2, line: 475, type: !887)
!893 = !DILocation(line: 475, column: 32, scope: !884)
!894 = !DILocation(line: 477, column: 34, scope: !884)
!895 = !DILocation(line: 477, column: 6, scope: !884)
!896 = !DILocation(line: 477, column: 4, scope: !884)
!897 = !DILocation(line: 478, column: 6, scope: !898)
!898 = distinct !DILexicalBlock(scope: !884, file: !2, line: 478, column: 6)
!899 = !DILocation(line: 478, column: 8, scope: !898)
!900 = !DILocation(line: 478, column: 6, scope: !884)
!901 = !DILocation(line: 480, column: 30, scope: !902)
!902 = distinct !DILexicalBlock(scope: !898, file: !2, line: 478, column: 17)
!903 = !DILocation(line: 479, column: 3, scope: !902)
!904 = !DILocation(line: 481, column: 2, scope: !902)
!905 = !DILocation(line: 482, column: 9, scope: !884)
!906 = !DILocation(line: 482, column: 2, scope: !884)
!907 = distinct !DISubprogram(name: "alloc_decompressor", scope: !2, file: !2, line: 487, type: !908, scopeLine: 488, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !9, retainedNodes: !121)
!908 = !DISubroutineType(types: !909)
!909 = !{!910}
!910 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !911, size: 64)
!911 = !DICompositeType(tag: DW_TAG_structure_type, name: "libdeflate_decompressor", file: !889, line: 170, flags: DIFlagFwdDecl)
!912 = !DILocalVariable(name: "d", scope: !907, file: !2, line: 489, type: !910)
!913 = !DILocation(line: 489, column: 34, scope: !907)
!914 = !DILocation(line: 491, column: 6, scope: !907)
!915 = !DILocation(line: 491, column: 4, scope: !907)
!916 = !DILocation(line: 492, column: 6, scope: !917)
!917 = distinct !DILexicalBlock(scope: !907, file: !2, line: 492, column: 6)
!918 = !DILocation(line: 492, column: 8, scope: !917)
!919 = !DILocation(line: 492, column: 6, scope: !907)
!920 = !DILocation(line: 493, column: 3, scope: !917)
!921 = !DILocation(line: 495, column: 9, scope: !907)
!922 = !DILocation(line: 495, column: 2, scope: !907)
