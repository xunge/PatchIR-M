; ModuleID = '/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-7c9oevsa/src/programs/gzip.c'
source_filename = "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-7c9oevsa/src/programs/gzip.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%struct.options = type { i8, i8, i8, i8, i32, ptr }
%struct.file_stream = type { i32, ptr, i8, ptr, ptr, i64 }
%struct.stat = type { i64, i64, i64, i32, i32, i32, i32, i64, i64, i64, i64, %struct.timespec, %struct.timespec, %struct.timespec, [3 x i64] }
%struct.timespec = type { i64, i64 }
%struct.utimbuf = type { i64, i64 }

@program_invocation_name = external global ptr, align 8
@.str = private unnamed_addr constant [3 x i8] c"gz\00", align 1, !dbg !0
@.str.1 = private unnamed_addr constant [36 x i8] c"1::2::3::4::5::6::7::8::9::cdfhkS:V\00", align 1, !dbg !7
@toptarg = external global ptr, align 8
@stdout = external global ptr, align 8
@stderr = external global ptr, align 8
@toptind = external global i32, align 4
@.str.2 = private unnamed_addr constant [78 x i8] c"This implementation of gzip does not yet support reading from standard input.\00", align 1, !dbg !12
@.str.3 = private unnamed_addr constant [7 x i8] c"gunzip\00", align 1, !dbg !17
@.str.4 = private unnamed_addr constant [18 x i8] c"libdeflate-gunzip\00", align 1, !dbg !22
@.str.5 = private unnamed_addr constant [480 x i8] c"Usage: %s [-LEVEL] [-cdfhkV] [-S SUF] FILE...\0ACompress or decompress the specified FILEs.\0A\0AOptions:\0A  -1        fastest (worst) compression\0A  -6        medium compression (default)\0A  -12       slowest (best) compression\0A  -c        write to standard output\0A  -d        decompress\0A  -f        overwrite existing output files\0A  -h        print this help\0A  -k        don't delete input files\0A  -S SUF    use suffix .SUF instead of .gz\0A  -V        show version and legal information\0A\00", align 1, !dbg !27
@.str.6 = private unnamed_addr constant [259 x i8] c"gzip compression program v0.5\0ACopyright 2016 Eric Biggers\0A\0AThis program is free software which may be modified and/or redistributed\0Aunder the terms of the MIT license.  There is NO WARRANTY, to the extent\0Apermitted by law.  See the COPYING file for details.\0A\00", align 1, !dbg !32
@.str.7 = private unnamed_addr constant [50 x i8] c"\22%s\22 does not end with the .%s suffix -- skipping\00", align 1, !dbg !37
@.str.8 = private unnamed_addr constant [87 x i8] c"Refusing to read compressed data from terminal.  Use -f to override.\0AFor help, use -h.\00", align 1, !dbg !42
@.str.9 = private unnamed_addr constant [24 x i8] c"%s: unable to stat file\00", align 1, !dbg !47
@.str.10 = private unnamed_addr constant [21 x i8] c"%s is %s -- skipping\00", align 1, !dbg !52
@.str.11 = private unnamed_addr constant [12 x i8] c"a directory\00", align 1, !dbg !57
@.str.12 = private unnamed_addr constant [19 x i8] c"not a regular file\00", align 1, !dbg !62
@.str.13 = private unnamed_addr constant [66 x i8] c"%s has multiple hard links -- skipping (use -f to process anyway)\00", align 1, !dbg !67
@.str.14 = private unnamed_addr constant [23 x i8] c"%s: not in gzip format\00", align 1, !dbg !72
@.str.15 = private unnamed_addr constant [63 x i8] c"%s: file is probably too large to be processed by this program\00", align 1, !dbg !77
@.str.16 = private unnamed_addr constant [62 x i8] c"%s: file corrupt or too large to be processed by this program\00", align 1, !dbg !82
@.str.17 = private unnamed_addr constant [39 x i8] c"%s: file corrupt or not in gzip format\00", align 1, !dbg !87
@.str.18 = private unnamed_addr constant [28 x i8] c"%s: unable to preserve mode\00", align 1, !dbg !92
@.str.19 = private unnamed_addr constant [39 x i8] c"%s: unable to preserve owner and group\00", align 1, !dbg !97
@.str.20 = private unnamed_addr constant [34 x i8] c"%s: unable to preserve timestamps\00", align 1, !dbg !99
@.str.21 = private unnamed_addr constant [39 x i8] c"%s: already has .%s suffix -- skipping\00", align 1, !dbg !104
@.str.22 = private unnamed_addr constant [85 x i8] c"Refusing to write compressed data to terminal. Use -f to override.\0AFor help, use -h.\00", align 1, !dbg !106
@.str.23 = private unnamed_addr constant [41 x i8] c"Bug in libdeflate_gzip_compress_bound()!\00", align 1, !dbg !111

; Function Attrs: noinline nounwind optnone uwtable
define i32 @main(i32 noundef %0, ptr noundef %1) #0 !dbg !147 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca %struct.options, align 8
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca ptr, align 8
  %11 = alloca ptr, align 8
  store i32 0, ptr %3, align 4
  store i32 %0, ptr %4, align 4
  call void @llvm.dbg.declare(metadata ptr %4, metadata !154, metadata !DIExpression()), !dbg !155
  store ptr %1, ptr %5, align 8
  call void @llvm.dbg.declare(metadata ptr %5, metadata !156, metadata !DIExpression()), !dbg !157
  call void @llvm.dbg.declare(metadata ptr %6, metadata !158, metadata !DIExpression()), !dbg !168
  call void @llvm.dbg.declare(metadata ptr %7, metadata !169, metadata !DIExpression()), !dbg !170
  call void @llvm.dbg.declare(metadata ptr %8, metadata !171, metadata !DIExpression()), !dbg !172
  call void @llvm.dbg.declare(metadata ptr %9, metadata !173, metadata !DIExpression()), !dbg !174
  %12 = load ptr, ptr %5, align 8, !dbg !175
  %13 = getelementptr inbounds ptr, ptr %12, i64 0, !dbg !175
  %14 = load ptr, ptr %13, align 8, !dbg !175
  %15 = call ptr @get_filename(ptr noundef %14), !dbg !176
  store ptr %15, ptr @program_invocation_name, align 8, !dbg !177
  %16 = getelementptr inbounds %struct.options, ptr %6, i32 0, i32 0, !dbg !178
  store i8 0, ptr %16, align 8, !dbg !179
  %17 = call zeroext i1 @is_gunzip(), !dbg !180
  %18 = getelementptr inbounds %struct.options, ptr %6, i32 0, i32 1, !dbg !181
  %19 = zext i1 %17 to i8, !dbg !182
  store i8 %19, ptr %18, align 1, !dbg !182
  %20 = getelementptr inbounds %struct.options, ptr %6, i32 0, i32 2, !dbg !183
  store i8 0, ptr %20, align 2, !dbg !184
  %21 = getelementptr inbounds %struct.options, ptr %6, i32 0, i32 3, !dbg !185
  store i8 0, ptr %21, align 1, !dbg !186
  %22 = getelementptr inbounds %struct.options, ptr %6, i32 0, i32 4, !dbg !187
  store i32 6, ptr %22, align 4, !dbg !188
  %23 = getelementptr inbounds %struct.options, ptr %6, i32 0, i32 5, !dbg !189
  store ptr @.str, ptr %23, align 8, !dbg !190
  br label %24, !dbg !191

24:                                               ; preds = %58, %2
  %25 = load i32, ptr %4, align 4, !dbg !192
  %26 = load ptr, ptr %5, align 8, !dbg !193
  %27 = call i32 @tgetopt(i32 noundef %25, ptr noundef %26, ptr noundef @.str.1), !dbg !194
  store i32 %27, ptr %7, align 4, !dbg !195
  %28 = icmp ne i32 %27, -1, !dbg !196
  br i1 %28, label %29, label %59, !dbg !191

29:                                               ; preds = %24
  %30 = load i32, ptr %7, align 4, !dbg !197
  switch i32 %30, label %56 [
    i32 49, label %31
    i32 50, label %31
    i32 51, label %31
    i32 52, label %31
    i32 53, label %31
    i32 54, label %31
    i32 55, label %31
    i32 56, label %31
    i32 57, label %31
    i32 99, label %42
    i32 100, label %44
    i32 102, label %46
    i32 104, label %48
    i32 107, label %50
    i32 83, label %52
    i32 86, label %55
  ], !dbg !199

31:                                               ; preds = %29, %29, %29, %29, %29, %29, %29, %29, %29
  %32 = load i32, ptr %7, align 4, !dbg !200
  %33 = trunc i32 %32 to i8, !dbg !200
  %34 = load ptr, ptr @toptarg, align 8, !dbg !202
  %35 = call i32 @parse_compression_level(i8 noundef signext %33, ptr noundef %34), !dbg !203
  %36 = getelementptr inbounds %struct.options, ptr %6, i32 0, i32 4, !dbg !204
  store i32 %35, ptr %36, align 4, !dbg !205
  %37 = getelementptr inbounds %struct.options, ptr %6, i32 0, i32 4, !dbg !206
  %38 = load i32, ptr %37, align 4, !dbg !206
  %39 = icmp eq i32 %38, 0, !dbg !208
  br i1 %39, label %40, label %41, !dbg !209

40:                                               ; preds = %31
  store i32 1, ptr %3, align 4, !dbg !210
  br label %168, !dbg !210

41:                                               ; preds = %31
  br label %58, !dbg !211

42:                                               ; preds = %29
  %43 = getelementptr inbounds %struct.options, ptr %6, i32 0, i32 0, !dbg !212
  store i8 1, ptr %43, align 8, !dbg !213
  br label %58, !dbg !214

44:                                               ; preds = %29
  %45 = getelementptr inbounds %struct.options, ptr %6, i32 0, i32 1, !dbg !215
  store i8 1, ptr %45, align 1, !dbg !216
  br label %58, !dbg !217

46:                                               ; preds = %29
  %47 = getelementptr inbounds %struct.options, ptr %6, i32 0, i32 2, !dbg !218
  store i8 1, ptr %47, align 2, !dbg !219
  br label %58, !dbg !220

48:                                               ; preds = %29
  %49 = load ptr, ptr @stdout, align 8, !dbg !221
  call void @show_usage(ptr noundef %49), !dbg !222
  store i32 0, ptr %3, align 4, !dbg !223
  br label %168, !dbg !223

50:                                               ; preds = %29
  %51 = getelementptr inbounds %struct.options, ptr %6, i32 0, i32 3, !dbg !224
  store i8 1, ptr %51, align 1, !dbg !225
  br label %58, !dbg !226

52:                                               ; preds = %29
  %53 = load ptr, ptr @toptarg, align 8, !dbg !227
  %54 = getelementptr inbounds %struct.options, ptr %6, i32 0, i32 5, !dbg !228
  store ptr %53, ptr %54, align 8, !dbg !229
  br label %58, !dbg !230

55:                                               ; preds = %29
  call void @show_version(), !dbg !231
  store i32 0, ptr %3, align 4, !dbg !232
  br label %168, !dbg !232

56:                                               ; preds = %29
  %57 = load ptr, ptr @stderr, align 8, !dbg !233
  call void @show_usage(ptr noundef %57), !dbg !234
  store i32 1, ptr %3, align 4, !dbg !235
  br label %168, !dbg !235

58:                                               ; preds = %52, %50, %46, %44, %42, %41
  br label %24, !dbg !191, !llvm.loop !236

59:                                               ; preds = %24
  %60 = load i32, ptr @toptind, align 4, !dbg !238
  %61 = load ptr, ptr %5, align 8, !dbg !239
  %62 = sext i32 %60 to i64, !dbg !239
  %63 = getelementptr inbounds ptr, ptr %61, i64 %62, !dbg !239
  store ptr %63, ptr %5, align 8, !dbg !239
  %64 = load i32, ptr @toptind, align 4, !dbg !240
  %65 = load i32, ptr %4, align 4, !dbg !241
  %66 = sub nsw i32 %65, %64, !dbg !241
  store i32 %66, ptr %4, align 4, !dbg !241
  %67 = load i32, ptr %4, align 4, !dbg !242
  %68 = icmp eq i32 %67, 0, !dbg !244
  br i1 %68, label %69, label %71, !dbg !245

69:                                               ; preds = %59
  %70 = load ptr, ptr @stderr, align 8, !dbg !246
  call void @show_usage(ptr noundef %70), !dbg !248
  store i32 1, ptr %3, align 4, !dbg !249
  br label %168, !dbg !249

71:                                               ; preds = %59
  store i32 0, ptr %8, align 4, !dbg !250
  br label %72, !dbg !252

72:                                               ; preds = %98, %71
  %73 = load i32, ptr %8, align 4, !dbg !253
  %74 = load i32, ptr %4, align 4, !dbg !255
  %75 = icmp slt i32 %73, %74, !dbg !256
  br i1 %75, label %76, label %101, !dbg !257

76:                                               ; preds = %72
  %77 = load ptr, ptr %5, align 8, !dbg !258
  %78 = load i32, ptr %8, align 4, !dbg !261
  %79 = sext i32 %78 to i64, !dbg !258
  %80 = getelementptr inbounds ptr, ptr %77, i64 %79, !dbg !258
  %81 = load ptr, ptr %80, align 8, !dbg !258
  %82 = getelementptr inbounds i8, ptr %81, i64 0, !dbg !258
  %83 = load i8, ptr %82, align 1, !dbg !258
  %84 = sext i8 %83 to i32, !dbg !258
  %85 = icmp eq i32 %84, 45, !dbg !262
  br i1 %85, label %86, label %97, !dbg !263

86:                                               ; preds = %76
  %87 = load ptr, ptr %5, align 8, !dbg !264
  %88 = load i32, ptr %8, align 4, !dbg !265
  %89 = sext i32 %88 to i64, !dbg !264
  %90 = getelementptr inbounds ptr, ptr %87, i64 %89, !dbg !264
  %91 = load ptr, ptr %90, align 8, !dbg !264
  %92 = getelementptr inbounds i8, ptr %91, i64 1, !dbg !264
  %93 = load i8, ptr %92, align 1, !dbg !264
  %94 = sext i8 %93 to i32, !dbg !264
  %95 = icmp eq i32 %94, 0, !dbg !266
  br i1 %95, label %96, label %97, !dbg !267

96:                                               ; preds = %86
  call void (ptr, ...) @msg(ptr noundef @.str.2), !dbg !268
  store i32 1, ptr %3, align 4, !dbg !270
  br label %168, !dbg !270

97:                                               ; preds = %86, %76
  br label %98, !dbg !271

98:                                               ; preds = %97
  %99 = load i32, ptr %8, align 4, !dbg !272
  %100 = add nsw i32 %99, 1, !dbg !272
  store i32 %100, ptr %8, align 4, !dbg !272
  br label %72, !dbg !273, !llvm.loop !274

101:                                              ; preds = %72
  store i32 0, ptr %9, align 4, !dbg !276
  %102 = getelementptr inbounds %struct.options, ptr %6, i32 0, i32 1, !dbg !277
  %103 = load i8, ptr %102, align 1, !dbg !277
  %104 = trunc i8 %103 to i1, !dbg !277
  br i1 %104, label %105, label %131, !dbg !279

105:                                              ; preds = %101
  call void @llvm.dbg.declare(metadata ptr %10, metadata !280, metadata !DIExpression()), !dbg !284
  %106 = call ptr @alloc_decompressor(), !dbg !285
  store ptr %106, ptr %10, align 8, !dbg !286
  %107 = load ptr, ptr %10, align 8, !dbg !287
  %108 = icmp eq ptr %107, null, !dbg !289
  br i1 %108, label %109, label %110, !dbg !290

109:                                              ; preds = %105
  store i32 1, ptr %3, align 4, !dbg !291
  br label %168, !dbg !291

110:                                              ; preds = %105
  store i32 0, ptr %8, align 4, !dbg !292
  br label %111, !dbg !294

111:                                              ; preds = %126, %110
  %112 = load i32, ptr %8, align 4, !dbg !295
  %113 = load i32, ptr %4, align 4, !dbg !297
  %114 = icmp slt i32 %112, %113, !dbg !298
  br i1 %114, label %115, label %129, !dbg !299

115:                                              ; preds = %111
  %116 = load ptr, ptr %10, align 8, !dbg !300
  %117 = load ptr, ptr %5, align 8, !dbg !301
  %118 = load i32, ptr %8, align 4, !dbg !302
  %119 = sext i32 %118 to i64, !dbg !301
  %120 = getelementptr inbounds ptr, ptr %117, i64 %119, !dbg !301
  %121 = load ptr, ptr %120, align 8, !dbg !301
  %122 = call i32 @decompress_file(ptr noundef %116, ptr noundef %121, ptr noundef %6), !dbg !303
  %123 = sub nsw i32 0, %122, !dbg !304
  %124 = load i32, ptr %9, align 4, !dbg !305
  %125 = or i32 %124, %123, !dbg !305
  store i32 %125, ptr %9, align 4, !dbg !305
  br label %126, !dbg !306

126:                                              ; preds = %115
  %127 = load i32, ptr %8, align 4, !dbg !307
  %128 = add nsw i32 %127, 1, !dbg !307
  store i32 %128, ptr %8, align 4, !dbg !307
  br label %111, !dbg !308, !llvm.loop !309

129:                                              ; preds = %111
  %130 = load ptr, ptr %10, align 8, !dbg !311
  call void @libdeflate_free_decompressor(ptr noundef %130), !dbg !312
  br label %159, !dbg !313

131:                                              ; preds = %101
  call void @llvm.dbg.declare(metadata ptr %11, metadata !314, metadata !DIExpression()), !dbg !318
  %132 = getelementptr inbounds %struct.options, ptr %6, i32 0, i32 4, !dbg !319
  %133 = load i32, ptr %132, align 4, !dbg !319
  %134 = call ptr @alloc_compressor(i32 noundef %133), !dbg !320
  store ptr %134, ptr %11, align 8, !dbg !321
  %135 = load ptr, ptr %11, align 8, !dbg !322
  %136 = icmp eq ptr %135, null, !dbg !324
  br i1 %136, label %137, label %138, !dbg !325

137:                                              ; preds = %131
  store i32 1, ptr %3, align 4, !dbg !326
  br label %168, !dbg !326

138:                                              ; preds = %131
  store i32 0, ptr %8, align 4, !dbg !327
  br label %139, !dbg !329

139:                                              ; preds = %154, %138
  %140 = load i32, ptr %8, align 4, !dbg !330
  %141 = load i32, ptr %4, align 4, !dbg !332
  %142 = icmp slt i32 %140, %141, !dbg !333
  br i1 %142, label %143, label %157, !dbg !334

143:                                              ; preds = %139
  %144 = load ptr, ptr %11, align 8, !dbg !335
  %145 = load ptr, ptr %5, align 8, !dbg !336
  %146 = load i32, ptr %8, align 4, !dbg !337
  %147 = sext i32 %146 to i64, !dbg !336
  %148 = getelementptr inbounds ptr, ptr %145, i64 %147, !dbg !336
  %149 = load ptr, ptr %148, align 8, !dbg !336
  %150 = call i32 @compress_file(ptr noundef %144, ptr noundef %149, ptr noundef %6), !dbg !338
  %151 = sub nsw i32 0, %150, !dbg !339
  %152 = load i32, ptr %9, align 4, !dbg !340
  %153 = or i32 %152, %151, !dbg !340
  store i32 %153, ptr %9, align 4, !dbg !340
  br label %154, !dbg !341

154:                                              ; preds = %143
  %155 = load i32, ptr %8, align 4, !dbg !342
  %156 = add nsw i32 %155, 1, !dbg !342
  store i32 %156, ptr %8, align 4, !dbg !342
  br label %139, !dbg !343, !llvm.loop !344

157:                                              ; preds = %139
  %158 = load ptr, ptr %11, align 8, !dbg !346
  call void @libdeflate_free_compressor(ptr noundef %158), !dbg !347
  br label %159

159:                                              ; preds = %157, %129
  %160 = load i32, ptr %9, align 4, !dbg !348
  %161 = icmp ne i32 %160, 0, !dbg !350
  br i1 %161, label %162, label %166, !dbg !351

162:                                              ; preds = %159
  %163 = load i32, ptr %9, align 4, !dbg !352
  %164 = icmp ne i32 %163, 2, !dbg !353
  br i1 %164, label %165, label %166, !dbg !354

165:                                              ; preds = %162
  store i32 1, ptr %9, align 4, !dbg !355
  br label %166, !dbg !356

166:                                              ; preds = %165, %162, %159
  %167 = load i32, ptr %9, align 4, !dbg !357
  store i32 %167, ptr %3, align 4, !dbg !358
  br label %168, !dbg !358

168:                                              ; preds = %166, %137, %109, %96, %69, %56, %55, %48, %40
  %169 = load i32, ptr %3, align 4, !dbg !359
  ret i32 %169, !dbg !359
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

declare ptr @get_filename(ptr noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define internal zeroext i1 @is_gunzip() #0 !dbg !360 {
  %1 = alloca i1, align 1
  %2 = load ptr, ptr @program_invocation_name, align 8, !dbg !363
  %3 = call i32 @strcmp(ptr noundef %2, ptr noundef @.str.3) #6, !dbg !365
  %4 = icmp eq i32 %3, 0, !dbg !366
  br i1 %4, label %5, label %6, !dbg !367

5:                                                ; preds = %0
  store i1 true, ptr %1, align 1, !dbg !368
  br label %12, !dbg !368

6:                                                ; preds = %0
  %7 = load ptr, ptr @program_invocation_name, align 8, !dbg !369
  %8 = call i32 @strcmp(ptr noundef %7, ptr noundef @.str.4) #6, !dbg !371
  %9 = icmp eq i32 %8, 0, !dbg !372
  br i1 %9, label %10, label %11, !dbg !373

10:                                               ; preds = %6
  store i1 true, ptr %1, align 1, !dbg !374
  br label %12, !dbg !374

11:                                               ; preds = %6
  store i1 false, ptr %1, align 1, !dbg !375
  br label %12, !dbg !375

12:                                               ; preds = %11, %10, %5
  %13 = load i1, ptr %1, align 1, !dbg !376
  ret i1 %13, !dbg !376
}

declare i32 @tgetopt(i32 noundef, ptr noundef, ptr noundef) #2

declare i32 @parse_compression_level(i8 noundef signext, ptr noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define internal void @show_usage(ptr noundef %0) #0 !dbg !377 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  call void @llvm.dbg.declare(metadata ptr %2, metadata !438, metadata !DIExpression()), !dbg !439
  %3 = load ptr, ptr %2, align 8, !dbg !440
  %4 = load ptr, ptr @program_invocation_name, align 8, !dbg !441
  %5 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %3, ptr noundef @.str.5, ptr noundef %4), !dbg !442
  ret void, !dbg !443
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @show_version() #0 !dbg !444 {
  %1 = call i32 (ptr, ...) @printf(ptr noundef @.str.6), !dbg !447
  ret void, !dbg !448
}

declare void @msg(ptr noundef, ...) #2

declare ptr @alloc_decompressor() #2

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @decompress_file(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 !dbg !449 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca %struct.file_stream, align 8
  %9 = alloca %struct.file_stream, align 8
  %10 = alloca %struct.stat, align 8
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  call void @llvm.dbg.declare(metadata ptr %4, metadata !454, metadata !DIExpression()), !dbg !455
  store ptr %1, ptr %5, align 8
  call void @llvm.dbg.declare(metadata ptr %5, metadata !456, metadata !DIExpression()), !dbg !457
  store ptr %2, ptr %6, align 8
  call void @llvm.dbg.declare(metadata ptr %6, metadata !458, metadata !DIExpression()), !dbg !459
  call void @llvm.dbg.declare(metadata ptr %7, metadata !460, metadata !DIExpression()), !dbg !461
  store ptr null, ptr %7, align 8, !dbg !461
  call void @llvm.dbg.declare(metadata ptr %8, metadata !462, metadata !DIExpression()), !dbg !472
  call void @llvm.dbg.declare(metadata ptr %9, metadata !473, metadata !DIExpression()), !dbg !474
  call void @llvm.dbg.declare(metadata ptr %10, metadata !475, metadata !DIExpression()), !dbg !510
  call void @llvm.dbg.declare(metadata ptr %11, metadata !511, metadata !DIExpression()), !dbg !512
  call void @llvm.dbg.declare(metadata ptr %12, metadata !513, metadata !DIExpression()), !dbg !514
  %14 = load ptr, ptr %5, align 8, !dbg !515
  %15 = icmp ne ptr %14, null, !dbg !517
  br i1 %15, label %16, label %57, !dbg !518

16:                                               ; preds = %3
  %17 = load ptr, ptr %6, align 8, !dbg !519
  %18 = getelementptr inbounds %struct.options, ptr %17, i32 0, i32 0, !dbg !520
  %19 = load i8, ptr %18, align 8, !dbg !520
  %20 = trunc i8 %19 to i1, !dbg !520
  br i1 %20, label %57, label %21, !dbg !521

21:                                               ; preds = %16
  call void @llvm.dbg.declare(metadata ptr %13, metadata !522, metadata !DIExpression()), !dbg !524
  %22 = load ptr, ptr %5, align 8, !dbg !525
  %23 = load ptr, ptr %6, align 8, !dbg !526
  %24 = getelementptr inbounds %struct.options, ptr %23, i32 0, i32 5, !dbg !527
  %25 = load ptr, ptr %24, align 8, !dbg !527
  %26 = call ptr @get_suffix(ptr noundef %22, ptr noundef %25), !dbg !528
  store ptr %26, ptr %13, align 8, !dbg !524
  %27 = load ptr, ptr %13, align 8, !dbg !529
  %28 = icmp eq ptr %27, null, !dbg !531
  br i1 %28, label %29, label %34, !dbg !532

29:                                               ; preds = %21
  %30 = load ptr, ptr %5, align 8, !dbg !533
  %31 = load ptr, ptr %6, align 8, !dbg !535
  %32 = getelementptr inbounds %struct.options, ptr %31, i32 0, i32 5, !dbg !536
  %33 = load ptr, ptr %32, align 8, !dbg !536
  call void (ptr, ...) @msg(ptr noundef @.str.7, ptr noundef %30, ptr noundef %33), !dbg !537
  store i32 -2, ptr %11, align 4, !dbg !538
  br label %165, !dbg !539

34:                                               ; preds = %21
  %35 = load ptr, ptr %13, align 8, !dbg !540
  %36 = load ptr, ptr %5, align 8, !dbg !541
  %37 = ptrtoint ptr %35 to i64, !dbg !542
  %38 = ptrtoint ptr %36 to i64, !dbg !542
  %39 = sub i64 %37, %38, !dbg !542
  %40 = add nsw i64 %39, 1, !dbg !543
  %41 = mul i64 %40, 1, !dbg !544
  %42 = call ptr @xmalloc(i64 noundef %41), !dbg !545
  store ptr %42, ptr %7, align 8, !dbg !546
  %43 = load ptr, ptr %7, align 8, !dbg !547
  %44 = load ptr, ptr %5, align 8, !dbg !548
  %45 = load ptr, ptr %13, align 8, !dbg !549
  %46 = load ptr, ptr %5, align 8, !dbg !550
  %47 = ptrtoint ptr %45 to i64, !dbg !551
  %48 = ptrtoint ptr %46 to i64, !dbg !551
  %49 = sub i64 %47, %48, !dbg !551
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %43, ptr align 1 %44, i64 %49, i1 false), !dbg !552
  %50 = load ptr, ptr %7, align 8, !dbg !553
  %51 = load ptr, ptr %13, align 8, !dbg !554
  %52 = load ptr, ptr %5, align 8, !dbg !555
  %53 = ptrtoint ptr %51 to i64, !dbg !556
  %54 = ptrtoint ptr %52 to i64, !dbg !556
  %55 = sub i64 %53, %54, !dbg !556
  %56 = getelementptr inbounds i8, ptr %50, i64 %55, !dbg !553
  store i8 0, ptr %56, align 1, !dbg !557
  br label %57, !dbg !558

57:                                               ; preds = %34, %16, %3
  %58 = load ptr, ptr %5, align 8, !dbg !559
  %59 = call i32 @xopen_for_read(ptr noundef %58, ptr noundef %8), !dbg !560
  store i32 %59, ptr %11, align 4, !dbg !561
  %60 = load i32, ptr %11, align 4, !dbg !562
  %61 = icmp ne i32 %60, 0, !dbg !564
  br i1 %61, label %62, label %63, !dbg !565

62:                                               ; preds = %57
  br label %163, !dbg !566

63:                                               ; preds = %57
  %64 = load ptr, ptr %6, align 8, !dbg !567
  %65 = getelementptr inbounds %struct.options, ptr %64, i32 0, i32 2, !dbg !569
  %66 = load i8, ptr %65, align 2, !dbg !569
  %67 = trunc i8 %66 to i1, !dbg !569
  br i1 %67, label %74, label %68, !dbg !570

68:                                               ; preds = %63
  %69 = getelementptr inbounds %struct.file_stream, ptr %8, i32 0, i32 0, !dbg !571
  %70 = load i32, ptr %69, align 8, !dbg !571
  %71 = call i32 @isatty(i32 noundef %70) #7, !dbg !572
  %72 = icmp ne i32 %71, 0, !dbg !572
  br i1 %72, label %73, label %74, !dbg !573

73:                                               ; preds = %68
  call void (ptr, ...) @msg(ptr noundef @.str.8), !dbg !574
  store i32 -1, ptr %11, align 4, !dbg !576
  br label %144, !dbg !577

74:                                               ; preds = %68, %63
  %75 = load ptr, ptr %6, align 8, !dbg !578
  %76 = getelementptr inbounds %struct.options, ptr %75, i32 0, i32 2, !dbg !579
  %77 = load i8, ptr %76, align 2, !dbg !579
  %78 = trunc i8 %77 to i1, !dbg !579
  br i1 %78, label %90, label %79, !dbg !580

79:                                               ; preds = %74
  %80 = load ptr, ptr %6, align 8, !dbg !581
  %81 = getelementptr inbounds %struct.options, ptr %80, i32 0, i32 3, !dbg !582
  %82 = load i8, ptr %81, align 1, !dbg !582
  %83 = trunc i8 %82 to i1, !dbg !582
  br i1 %83, label %90, label %84, !dbg !583

84:                                               ; preds = %79
  %85 = load ptr, ptr %5, align 8, !dbg !584
  %86 = icmp eq ptr %85, null, !dbg !585
  br i1 %86, label %90, label %87, !dbg !586

87:                                               ; preds = %84
  %88 = load ptr, ptr %7, align 8, !dbg !587
  %89 = icmp eq ptr %88, null, !dbg !588
  br label %90, !dbg !586

90:                                               ; preds = %87, %84, %79, %74
  %91 = phi i1 [ true, %84 ], [ true, %79 ], [ true, %74 ], [ %89, %87 ]
  %92 = call i32 @stat_file(ptr noundef %8, ptr noundef %10, i1 noundef zeroext %91), !dbg !589
  store i32 %92, ptr %11, align 4, !dbg !590
  %93 = load i32, ptr %11, align 4, !dbg !591
  %94 = icmp ne i32 %93, 0, !dbg !593
  br i1 %94, label %95, label %96, !dbg !594

95:                                               ; preds = %90
  br label %144, !dbg !595

96:                                               ; preds = %90
  %97 = load ptr, ptr %7, align 8, !dbg !596
  %98 = load ptr, ptr %6, align 8, !dbg !597
  %99 = getelementptr inbounds %struct.options, ptr %98, i32 0, i32 2, !dbg !598
  %100 = load i8, ptr %99, align 2, !dbg !598
  %101 = trunc i8 %100 to i1, !dbg !598
  %102 = call i32 @xopen_for_write(ptr noundef %97, i1 noundef zeroext %101, ptr noundef %9), !dbg !599
  store i32 %102, ptr %11, align 4, !dbg !600
  %103 = load i32, ptr %11, align 4, !dbg !601
  %104 = icmp ne i32 %103, 0, !dbg !603
  br i1 %104, label %105, label %106, !dbg !604

105:                                              ; preds = %96
  br label %144, !dbg !605

106:                                              ; preds = %96
  %107 = getelementptr inbounds %struct.stat, ptr %10, i32 0, i32 8, !dbg !606
  %108 = load i64, ptr %107, align 8, !dbg !606
  %109 = call i32 @map_file_contents(ptr noundef %8, i64 noundef %108), !dbg !607
  store i32 %109, ptr %11, align 4, !dbg !608
  %110 = load i32, ptr %11, align 4, !dbg !609
  %111 = icmp ne i32 %110, 0, !dbg !611
  br i1 %111, label %112, label %113, !dbg !612

112:                                              ; preds = %106
  br label %128, !dbg !613

113:                                              ; preds = %106
  %114 = load ptr, ptr %4, align 8, !dbg !614
  %115 = call i32 @do_decompress(ptr noundef %114, ptr noundef %8, ptr noundef %9), !dbg !615
  store i32 %115, ptr %11, align 4, !dbg !616
  %116 = load i32, ptr %11, align 4, !dbg !617
  %117 = icmp ne i32 %116, 0, !dbg !619
  br i1 %117, label %118, label %119, !dbg !620

118:                                              ; preds = %113
  br label %128, !dbg !621

119:                                              ; preds = %113
  %120 = load ptr, ptr %5, align 8, !dbg !622
  %121 = icmp ne ptr %120, null, !dbg !624
  br i1 %121, label %122, label %127, !dbg !625

122:                                              ; preds = %119
  %123 = load ptr, ptr %7, align 8, !dbg !626
  %124 = icmp ne ptr %123, null, !dbg !627
  br i1 %124, label %125, label %127, !dbg !628

125:                                              ; preds = %122
  %126 = load ptr, ptr %7, align 8, !dbg !629
  call void @restore_metadata(ptr noundef %9, ptr noundef %126, ptr noundef %10), !dbg !630
  br label %127, !dbg !630

127:                                              ; preds = %125, %122, %119
  store i32 0, ptr %11, align 4, !dbg !631
  br label %128, !dbg !632

128:                                              ; preds = %127, %118, %112
  call void @llvm.dbg.label(metadata !633), !dbg !634
  %129 = call i32 @xclose(ptr noundef %9), !dbg !635
  store i32 %129, ptr %12, align 4, !dbg !636
  %130 = load i32, ptr %11, align 4, !dbg !637
  %131 = icmp eq i32 %130, 0, !dbg !639
  br i1 %131, label %132, label %134, !dbg !640

132:                                              ; preds = %128
  %133 = load i32, ptr %12, align 4, !dbg !641
  store i32 %133, ptr %11, align 4, !dbg !642
  br label %134, !dbg !643

134:                                              ; preds = %132, %128
  %135 = load i32, ptr %11, align 4, !dbg !644
  %136 = icmp ne i32 %135, 0, !dbg !646
  br i1 %136, label %137, label %143, !dbg !647

137:                                              ; preds = %134
  %138 = load ptr, ptr %7, align 8, !dbg !648
  %139 = icmp ne ptr %138, null, !dbg !649
  br i1 %139, label %140, label %143, !dbg !650

140:                                              ; preds = %137
  %141 = load ptr, ptr %7, align 8, !dbg !651
  %142 = call i32 @unlink(ptr noundef %141) #7, !dbg !652
  br label %143, !dbg !652

143:                                              ; preds = %140, %137, %134
  br label %144, !dbg !653

144:                                              ; preds = %143, %105, %95, %73
  call void @llvm.dbg.label(metadata !654), !dbg !655
  %145 = call i32 @xclose(ptr noundef %8), !dbg !656
  %146 = load i32, ptr %11, align 4, !dbg !657
  %147 = icmp eq i32 %146, 0, !dbg !659
  br i1 %147, label %148, label %162, !dbg !660

148:                                              ; preds = %144
  %149 = load ptr, ptr %5, align 8, !dbg !661
  %150 = icmp ne ptr %149, null, !dbg !662
  br i1 %150, label %151, label %162, !dbg !663

151:                                              ; preds = %148
  %152 = load ptr, ptr %7, align 8, !dbg !664
  %153 = icmp ne ptr %152, null, !dbg !665
  br i1 %153, label %154, label %162, !dbg !666

154:                                              ; preds = %151
  %155 = load ptr, ptr %6, align 8, !dbg !667
  %156 = getelementptr inbounds %struct.options, ptr %155, i32 0, i32 3, !dbg !668
  %157 = load i8, ptr %156, align 1, !dbg !668
  %158 = trunc i8 %157 to i1, !dbg !668
  br i1 %158, label %162, label %159, !dbg !669

159:                                              ; preds = %154
  %160 = load ptr, ptr %5, align 8, !dbg !670
  %161 = call i32 @unlink(ptr noundef %160) #7, !dbg !671
  br label %162, !dbg !671

162:                                              ; preds = %159, %154, %151, %148, %144
  br label %163, !dbg !668

163:                                              ; preds = %162, %62
  call void @llvm.dbg.label(metadata !672), !dbg !673
  %164 = load ptr, ptr %7, align 8, !dbg !674
  call void @free(ptr noundef %164) #7, !dbg !675
  br label %165, !dbg !675

165:                                              ; preds = %163, %29
  call void @llvm.dbg.label(metadata !676), !dbg !677
  %166 = load i32, ptr %11, align 4, !dbg !678
  ret i32 %166, !dbg !679
}

declare void @libdeflate_free_decompressor(ptr noundef) #2

declare ptr @alloc_compressor(i32 noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @compress_file(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 !dbg !680 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca %struct.file_stream, align 8
  %9 = alloca %struct.file_stream, align 8
  %10 = alloca %struct.stat, align 8
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca i64, align 8
  %14 = alloca i64, align 8
  store ptr %0, ptr %4, align 8
  call void @llvm.dbg.declare(metadata ptr %4, metadata !683, metadata !DIExpression()), !dbg !684
  store ptr %1, ptr %5, align 8
  call void @llvm.dbg.declare(metadata ptr %5, metadata !685, metadata !DIExpression()), !dbg !686
  store ptr %2, ptr %6, align 8
  call void @llvm.dbg.declare(metadata ptr %6, metadata !687, metadata !DIExpression()), !dbg !688
  call void @llvm.dbg.declare(metadata ptr %7, metadata !689, metadata !DIExpression()), !dbg !690
  store ptr null, ptr %7, align 8, !dbg !690
  call void @llvm.dbg.declare(metadata ptr %8, metadata !691, metadata !DIExpression()), !dbg !692
  call void @llvm.dbg.declare(metadata ptr %9, metadata !693, metadata !DIExpression()), !dbg !694
  call void @llvm.dbg.declare(metadata ptr %10, metadata !695, metadata !DIExpression()), !dbg !696
  call void @llvm.dbg.declare(metadata ptr %11, metadata !697, metadata !DIExpression()), !dbg !698
  call void @llvm.dbg.declare(metadata ptr %12, metadata !699, metadata !DIExpression()), !dbg !700
  %15 = load ptr, ptr %5, align 8, !dbg !701
  %16 = icmp ne ptr %15, null, !dbg !703
  br i1 %16, label %17, label %67, !dbg !704

17:                                               ; preds = %3
  %18 = load ptr, ptr %6, align 8, !dbg !705
  %19 = getelementptr inbounds %struct.options, ptr %18, i32 0, i32 0, !dbg !706
  %20 = load i8, ptr %19, align 8, !dbg !706
  %21 = trunc i8 %20 to i1, !dbg !706
  br i1 %21, label %67, label %22, !dbg !707

22:                                               ; preds = %17
  call void @llvm.dbg.declare(metadata ptr %13, metadata !708, metadata !DIExpression()), !dbg !710
  call void @llvm.dbg.declare(metadata ptr %14, metadata !711, metadata !DIExpression()), !dbg !712
  %23 = load ptr, ptr %6, align 8, !dbg !713
  %24 = getelementptr inbounds %struct.options, ptr %23, i32 0, i32 2, !dbg !715
  %25 = load i8, ptr %24, align 2, !dbg !715
  %26 = trunc i8 %25 to i1, !dbg !715
  br i1 %26, label %38, label %27, !dbg !716

27:                                               ; preds = %22
  %28 = load ptr, ptr %5, align 8, !dbg !717
  %29 = load ptr, ptr %6, align 8, !dbg !718
  %30 = getelementptr inbounds %struct.options, ptr %29, i32 0, i32 5, !dbg !719
  %31 = load ptr, ptr %30, align 8, !dbg !719
  %32 = call zeroext i1 @has_suffix(ptr noundef %28, ptr noundef %31), !dbg !720
  br i1 %32, label %33, label %38, !dbg !721

33:                                               ; preds = %27
  %34 = load ptr, ptr %5, align 8, !dbg !722
  %35 = load ptr, ptr %6, align 8, !dbg !724
  %36 = getelementptr inbounds %struct.options, ptr %35, i32 0, i32 5, !dbg !725
  %37 = load ptr, ptr %36, align 8, !dbg !725
  call void (ptr, ...) @msg(ptr noundef @.str.21, ptr noundef %34, ptr noundef %37), !dbg !726
  store i32 -2, ptr %11, align 4, !dbg !727
  br label %175, !dbg !728

38:                                               ; preds = %27, %22
  %39 = load ptr, ptr %5, align 8, !dbg !729
  %40 = call i64 @strlen(ptr noundef %39) #6, !dbg !730
  store i64 %40, ptr %13, align 8, !dbg !731
  %41 = load ptr, ptr %6, align 8, !dbg !732
  %42 = getelementptr inbounds %struct.options, ptr %41, i32 0, i32 5, !dbg !733
  %43 = load ptr, ptr %42, align 8, !dbg !733
  %44 = call i64 @strlen(ptr noundef %43) #6, !dbg !734
  store i64 %44, ptr %14, align 8, !dbg !735
  %45 = load i64, ptr %13, align 8, !dbg !736
  %46 = add i64 %45, 1, !dbg !737
  %47 = load i64, ptr %14, align 8, !dbg !738
  %48 = add i64 %46, %47, !dbg !739
  %49 = add i64 %48, 1, !dbg !740
  %50 = mul i64 %49, 1, !dbg !741
  %51 = call ptr @xmalloc(i64 noundef %50), !dbg !742
  store ptr %51, ptr %7, align 8, !dbg !743
  %52 = load ptr, ptr %7, align 8, !dbg !744
  %53 = load ptr, ptr %5, align 8, !dbg !745
  %54 = load i64, ptr %13, align 8, !dbg !746
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %52, ptr align 1 %53, i64 %54, i1 false), !dbg !747
  %55 = load ptr, ptr %7, align 8, !dbg !748
  %56 = load i64, ptr %13, align 8, !dbg !749
  %57 = getelementptr inbounds i8, ptr %55, i64 %56, !dbg !748
  store i8 46, ptr %57, align 1, !dbg !750
  %58 = load ptr, ptr %7, align 8, !dbg !751
  %59 = load i64, ptr %13, align 8, !dbg !752
  %60 = add i64 %59, 1, !dbg !753
  %61 = getelementptr inbounds i8, ptr %58, i64 %60, !dbg !751
  %62 = load ptr, ptr %6, align 8, !dbg !754
  %63 = getelementptr inbounds %struct.options, ptr %62, i32 0, i32 5, !dbg !755
  %64 = load ptr, ptr %63, align 8, !dbg !755
  %65 = load i64, ptr %14, align 8, !dbg !756
  %66 = add i64 %65, 1, !dbg !757
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %61, ptr align 1 %64, i64 %66, i1 false), !dbg !758
  br label %67, !dbg !759

67:                                               ; preds = %38, %17, %3
  %68 = load ptr, ptr %5, align 8, !dbg !760
  %69 = call i32 @xopen_for_read(ptr noundef %68, ptr noundef %8), !dbg !761
  store i32 %69, ptr %11, align 4, !dbg !762
  %70 = load i32, ptr %11, align 4, !dbg !763
  %71 = icmp ne i32 %70, 0, !dbg !765
  br i1 %71, label %72, label %73, !dbg !766

72:                                               ; preds = %67
  br label %173, !dbg !767

73:                                               ; preds = %67
  %74 = load ptr, ptr %6, align 8, !dbg !768
  %75 = getelementptr inbounds %struct.options, ptr %74, i32 0, i32 2, !dbg !769
  %76 = load i8, ptr %75, align 2, !dbg !769
  %77 = trunc i8 %76 to i1, !dbg !769
  br i1 %77, label %89, label %78, !dbg !770

78:                                               ; preds = %73
  %79 = load ptr, ptr %6, align 8, !dbg !771
  %80 = getelementptr inbounds %struct.options, ptr %79, i32 0, i32 3, !dbg !772
  %81 = load i8, ptr %80, align 1, !dbg !772
  %82 = trunc i8 %81 to i1, !dbg !772
  br i1 %82, label %89, label %83, !dbg !773

83:                                               ; preds = %78
  %84 = load ptr, ptr %5, align 8, !dbg !774
  %85 = icmp eq ptr %84, null, !dbg !775
  br i1 %85, label %89, label %86, !dbg !776

86:                                               ; preds = %83
  %87 = load ptr, ptr %7, align 8, !dbg !777
  %88 = icmp eq ptr %87, null, !dbg !778
  br label %89, !dbg !776

89:                                               ; preds = %86, %83, %78, %73
  %90 = phi i1 [ true, %83 ], [ true, %78 ], [ true, %73 ], [ %88, %86 ]
  %91 = call i32 @stat_file(ptr noundef %8, ptr noundef %10, i1 noundef zeroext %90), !dbg !779
  store i32 %91, ptr %11, align 4, !dbg !780
  %92 = load i32, ptr %11, align 4, !dbg !781
  %93 = icmp ne i32 %92, 0, !dbg !783
  br i1 %93, label %94, label %95, !dbg !784

94:                                               ; preds = %89
  br label %154, !dbg !785

95:                                               ; preds = %89
  %96 = load ptr, ptr %7, align 8, !dbg !786
  %97 = load ptr, ptr %6, align 8, !dbg !787
  %98 = getelementptr inbounds %struct.options, ptr %97, i32 0, i32 2, !dbg !788
  %99 = load i8, ptr %98, align 2, !dbg !788
  %100 = trunc i8 %99 to i1, !dbg !788
  %101 = call i32 @xopen_for_write(ptr noundef %96, i1 noundef zeroext %100, ptr noundef %9), !dbg !789
  store i32 %101, ptr %11, align 4, !dbg !790
  %102 = load i32, ptr %11, align 4, !dbg !791
  %103 = icmp ne i32 %102, 0, !dbg !793
  br i1 %103, label %104, label %105, !dbg !794

104:                                              ; preds = %95
  br label %154, !dbg !795

105:                                              ; preds = %95
  %106 = load ptr, ptr %6, align 8, !dbg !796
  %107 = getelementptr inbounds %struct.options, ptr %106, i32 0, i32 2, !dbg !798
  %108 = load i8, ptr %107, align 2, !dbg !798
  %109 = trunc i8 %108 to i1, !dbg !798
  br i1 %109, label %116, label %110, !dbg !799

110:                                              ; preds = %105
  %111 = getelementptr inbounds %struct.file_stream, ptr %9, i32 0, i32 0, !dbg !800
  %112 = load i32, ptr %111, align 8, !dbg !800
  %113 = call i32 @isatty(i32 noundef %112) #7, !dbg !801
  %114 = icmp ne i32 %113, 0, !dbg !801
  br i1 %114, label %115, label %116, !dbg !802

115:                                              ; preds = %110
  call void (ptr, ...) @msg(ptr noundef @.str.22), !dbg !803
  store i32 -1, ptr %11, align 4, !dbg !805
  br label %138, !dbg !806

116:                                              ; preds = %110, %105
  %117 = getelementptr inbounds %struct.stat, ptr %10, i32 0, i32 8, !dbg !807
  %118 = load i64, ptr %117, align 8, !dbg !807
  %119 = call i32 @map_file_contents(ptr noundef %8, i64 noundef %118), !dbg !808
  store i32 %119, ptr %11, align 4, !dbg !809
  %120 = load i32, ptr %11, align 4, !dbg !810
  %121 = icmp ne i32 %120, 0, !dbg !810
  br i1 %121, label %122, label %123, !dbg !812

122:                                              ; preds = %116
  br label %138, !dbg !813

123:                                              ; preds = %116
  %124 = load ptr, ptr %4, align 8, !dbg !814
  %125 = call i32 @do_compress(ptr noundef %124, ptr noundef %8, ptr noundef %9), !dbg !815
  store i32 %125, ptr %11, align 4, !dbg !816
  %126 = load i32, ptr %11, align 4, !dbg !817
  %127 = icmp ne i32 %126, 0, !dbg !819
  br i1 %127, label %128, label %129, !dbg !820

128:                                              ; preds = %123
  br label %138, !dbg !821

129:                                              ; preds = %123
  %130 = load ptr, ptr %5, align 8, !dbg !822
  %131 = icmp ne ptr %130, null, !dbg !824
  br i1 %131, label %132, label %137, !dbg !825

132:                                              ; preds = %129
  %133 = load ptr, ptr %7, align 8, !dbg !826
  %134 = icmp ne ptr %133, null, !dbg !827
  br i1 %134, label %135, label %137, !dbg !828

135:                                              ; preds = %132
  %136 = load ptr, ptr %7, align 8, !dbg !829
  call void @restore_metadata(ptr noundef %9, ptr noundef %136, ptr noundef %10), !dbg !830
  br label %137, !dbg !830

137:                                              ; preds = %135, %132, %129
  store i32 0, ptr %11, align 4, !dbg !831
  br label %138, !dbg !832

138:                                              ; preds = %137, %128, %122, %115
  call void @llvm.dbg.label(metadata !833), !dbg !834
  %139 = call i32 @xclose(ptr noundef %9), !dbg !835
  store i32 %139, ptr %12, align 4, !dbg !836
  %140 = load i32, ptr %11, align 4, !dbg !837
  %141 = icmp eq i32 %140, 0, !dbg !839
  br i1 %141, label %142, label %144, !dbg !840

142:                                              ; preds = %138
  %143 = load i32, ptr %12, align 4, !dbg !841
  store i32 %143, ptr %11, align 4, !dbg !842
  br label %144, !dbg !843

144:                                              ; preds = %142, %138
  %145 = load i32, ptr %11, align 4, !dbg !844
  %146 = icmp ne i32 %145, 0, !dbg !846
  br i1 %146, label %147, label %153, !dbg !847

147:                                              ; preds = %144
  %148 = load ptr, ptr %7, align 8, !dbg !848
  %149 = icmp ne ptr %148, null, !dbg !849
  br i1 %149, label %150, label %153, !dbg !850

150:                                              ; preds = %147
  %151 = load ptr, ptr %7, align 8, !dbg !851
  %152 = call i32 @unlink(ptr noundef %151) #7, !dbg !852
  br label %153, !dbg !852

153:                                              ; preds = %150, %147, %144
  br label %154, !dbg !853

154:                                              ; preds = %153, %104, %94
  call void @llvm.dbg.label(metadata !854), !dbg !855
  %155 = call i32 @xclose(ptr noundef %8), !dbg !856
  %156 = load i32, ptr %11, align 4, !dbg !857
  %157 = icmp eq i32 %156, 0, !dbg !859
  br i1 %157, label %158, label %172, !dbg !860

158:                                              ; preds = %154
  %159 = load ptr, ptr %5, align 8, !dbg !861
  %160 = icmp ne ptr %159, null, !dbg !862
  br i1 %160, label %161, label %172, !dbg !863

161:                                              ; preds = %158
  %162 = load ptr, ptr %7, align 8, !dbg !864
  %163 = icmp ne ptr %162, null, !dbg !865
  br i1 %163, label %164, label %172, !dbg !866

164:                                              ; preds = %161
  %165 = load ptr, ptr %6, align 8, !dbg !867
  %166 = getelementptr inbounds %struct.options, ptr %165, i32 0, i32 3, !dbg !868
  %167 = load i8, ptr %166, align 1, !dbg !868
  %168 = trunc i8 %167 to i1, !dbg !868
  br i1 %168, label %172, label %169, !dbg !869

169:                                              ; preds = %164
  %170 = load ptr, ptr %5, align 8, !dbg !870
  %171 = call i32 @unlink(ptr noundef %170) #7, !dbg !871
  br label %172, !dbg !871

172:                                              ; preds = %169, %164, %161, %158, %154
  br label %173, !dbg !868

173:                                              ; preds = %172, %72
  call void @llvm.dbg.label(metadata !872), !dbg !873
  %174 = load ptr, ptr %7, align 8, !dbg !874
  call void @free(ptr noundef %174) #7, !dbg !875
  br label %175, !dbg !875

175:                                              ; preds = %173, %33
  call void @llvm.dbg.label(metadata !876), !dbg !877
  %176 = load i32, ptr %11, align 4, !dbg !878
  ret i32 %176, !dbg !879
}

declare void @libdeflate_free_compressor(ptr noundef) #2

; Function Attrs: nounwind willreturn memory(read)
declare i32 @strcmp(ptr noundef, ptr noundef) #3

declare i32 @fprintf(ptr noundef, ptr noundef, ...) #2

declare i32 @printf(ptr noundef, ...) #2

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @get_suffix(ptr noundef %0, ptr noundef %1) #0 !dbg !880 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  call void @llvm.dbg.declare(metadata ptr %4, metadata !883, metadata !DIExpression()), !dbg !884
  store ptr %1, ptr %5, align 8
  call void @llvm.dbg.declare(metadata ptr %5, metadata !885, metadata !DIExpression()), !dbg !886
  call void @llvm.dbg.declare(metadata ptr %6, metadata !887, metadata !DIExpression()), !dbg !888
  %7 = load ptr, ptr %4, align 8, !dbg !889
  %8 = call ptr @get_filename(ptr noundef %7), !dbg !890
  %9 = call ptr @strrchr(ptr noundef %8, i32 noundef 46) #6, !dbg !891
  store ptr %9, ptr %6, align 8, !dbg !888
  %10 = load ptr, ptr %6, align 8, !dbg !892
  %11 = icmp ne ptr %10, null, !dbg !894
  br i1 %11, label %12, label %20, !dbg !895

12:                                               ; preds = %2
  %13 = load ptr, ptr %6, align 8, !dbg !896
  %14 = getelementptr inbounds i8, ptr %13, i64 1, !dbg !897
  %15 = load ptr, ptr %5, align 8, !dbg !898
  %16 = call i32 @strcmp(ptr noundef %14, ptr noundef %15) #6, !dbg !899
  %17 = icmp eq i32 %16, 0, !dbg !900
  br i1 %17, label %18, label %20, !dbg !901

18:                                               ; preds = %12
  %19 = load ptr, ptr %6, align 8, !dbg !902
  store ptr %19, ptr %3, align 8, !dbg !903
  br label %21, !dbg !903

20:                                               ; preds = %12, %2
  store ptr null, ptr %3, align 8, !dbg !904
  br label %21, !dbg !904

21:                                               ; preds = %20, %18
  %22 = load ptr, ptr %3, align 8, !dbg !905
  ret ptr %22, !dbg !905
}

declare ptr @xmalloc(i64 noundef) #2

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #4

declare i32 @xopen_for_read(ptr noundef, ptr noundef) #2

; Function Attrs: nounwind
declare i32 @isatty(i32 noundef) #5

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @stat_file(ptr noundef %0, ptr noundef %1, i1 noundef zeroext %2) #0 !dbg !906 {
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i8, align 1
  store ptr %0, ptr %5, align 8
  call void @llvm.dbg.declare(metadata ptr %5, metadata !911, metadata !DIExpression()), !dbg !912
  store ptr %1, ptr %6, align 8
  call void @llvm.dbg.declare(metadata ptr %6, metadata !913, metadata !DIExpression()), !dbg !914
  %8 = zext i1 %2 to i8
  store i8 %8, ptr %7, align 1
  call void @llvm.dbg.declare(metadata ptr %7, metadata !915, metadata !DIExpression()), !dbg !916
  %9 = load ptr, ptr %5, align 8, !dbg !917
  %10 = getelementptr inbounds %struct.file_stream, ptr %9, i32 0, i32 0, !dbg !919
  %11 = load i32, ptr %10, align 8, !dbg !919
  %12 = load ptr, ptr %6, align 8, !dbg !920
  %13 = call i32 @fstat64(i32 noundef %11, ptr noundef %12) #7, !dbg !921
  %14 = icmp ne i32 %13, 0, !dbg !922
  br i1 %14, label %15, label %19, !dbg !923

15:                                               ; preds = %3
  %16 = load ptr, ptr %5, align 8, !dbg !924
  %17 = getelementptr inbounds %struct.file_stream, ptr %16, i32 0, i32 1, !dbg !926
  %18 = load ptr, ptr %17, align 8, !dbg !926
  call void (ptr, ...) @msg(ptr noundef @.str.9, ptr noundef %18), !dbg !927
  store i32 -1, ptr %4, align 4, !dbg !928
  br label %54, !dbg !928

19:                                               ; preds = %3
  %20 = load ptr, ptr %6, align 8, !dbg !929
  %21 = getelementptr inbounds %struct.stat, ptr %20, i32 0, i32 3, !dbg !929
  %22 = load i32, ptr %21, align 8, !dbg !929
  %23 = and i32 %22, 61440, !dbg !929
  %24 = icmp eq i32 %23, 32768, !dbg !929
  br i1 %24, label %41, label %25, !dbg !931

25:                                               ; preds = %19
  %26 = load ptr, ptr %5, align 8, !dbg !932
  %27 = getelementptr inbounds %struct.file_stream, ptr %26, i32 0, i32 2, !dbg !933
  %28 = load i8, ptr %27, align 8, !dbg !933
  %29 = trunc i8 %28 to i1, !dbg !933
  br i1 %29, label %41, label %30, !dbg !934

30:                                               ; preds = %25
  %31 = load ptr, ptr %5, align 8, !dbg !935
  %32 = getelementptr inbounds %struct.file_stream, ptr %31, i32 0, i32 1, !dbg !937
  %33 = load ptr, ptr %32, align 8, !dbg !937
  %34 = load ptr, ptr %6, align 8, !dbg !938
  %35 = getelementptr inbounds %struct.stat, ptr %34, i32 0, i32 3, !dbg !938
  %36 = load i32, ptr %35, align 8, !dbg !938
  %37 = and i32 %36, 61440, !dbg !938
  %38 = icmp eq i32 %37, 16384, !dbg !938
  %39 = zext i1 %38 to i64, !dbg !938
  %40 = select i1 %38, ptr @.str.11, ptr @.str.12, !dbg !938
  call void (ptr, ...) @msg(ptr noundef @.str.10, ptr noundef %33, ptr noundef %40), !dbg !939
  store i32 -2, ptr %4, align 4, !dbg !940
  br label %54, !dbg !940

41:                                               ; preds = %25, %19
  %42 = load ptr, ptr %6, align 8, !dbg !941
  %43 = getelementptr inbounds %struct.stat, ptr %42, i32 0, i32 2, !dbg !943
  %44 = load i64, ptr %43, align 8, !dbg !943
  %45 = icmp ugt i64 %44, 1, !dbg !944
  br i1 %45, label %46, label %53, !dbg !945

46:                                               ; preds = %41
  %47 = load i8, ptr %7, align 1, !dbg !946
  %48 = trunc i8 %47 to i1, !dbg !946
  br i1 %48, label %53, label %49, !dbg !947

49:                                               ; preds = %46
  %50 = load ptr, ptr %5, align 8, !dbg !948
  %51 = getelementptr inbounds %struct.file_stream, ptr %50, i32 0, i32 1, !dbg !950
  %52 = load ptr, ptr %51, align 8, !dbg !950
  call void (ptr, ...) @msg(ptr noundef @.str.13, ptr noundef %52), !dbg !951
  store i32 -2, ptr %4, align 4, !dbg !952
  br label %54, !dbg !952

53:                                               ; preds = %46, %41
  store i32 0, ptr %4, align 4, !dbg !953
  br label %54, !dbg !953

54:                                               ; preds = %53, %49, %30, %15
  %55 = load i32, ptr %4, align 4, !dbg !954
  ret i32 %55, !dbg !954
}

declare i32 @xopen_for_write(ptr noundef, i1 noundef zeroext, ptr noundef) #2

declare i32 @map_file_contents(ptr noundef, i64 noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @do_decompress(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 !dbg !955 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca i64, align 8
  %9 = alloca ptr, align 8
  %10 = alloca i64, align 8
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  call void @llvm.dbg.declare(metadata ptr %4, metadata !958, metadata !DIExpression()), !dbg !959
  store ptr %1, ptr %5, align 8
  call void @llvm.dbg.declare(metadata ptr %5, metadata !960, metadata !DIExpression()), !dbg !961
  store ptr %2, ptr %6, align 8
  call void @llvm.dbg.declare(metadata ptr %6, metadata !962, metadata !DIExpression()), !dbg !963
  call void @llvm.dbg.declare(metadata ptr %7, metadata !964, metadata !DIExpression()), !dbg !971
  %13 = load ptr, ptr %5, align 8, !dbg !972
  %14 = getelementptr inbounds %struct.file_stream, ptr %13, i32 0, i32 4, !dbg !973
  %15 = load ptr, ptr %14, align 8, !dbg !973
  store ptr %15, ptr %7, align 8, !dbg !971
  call void @llvm.dbg.declare(metadata ptr %8, metadata !974, metadata !DIExpression()), !dbg !975
  %16 = load ptr, ptr %5, align 8, !dbg !976
  %17 = getelementptr inbounds %struct.file_stream, ptr %16, i32 0, i32 5, !dbg !977
  %18 = load i64, ptr %17, align 8, !dbg !977
  store i64 %18, ptr %8, align 8, !dbg !975
  call void @llvm.dbg.declare(metadata ptr %9, metadata !978, metadata !DIExpression()), !dbg !979
  store ptr null, ptr %9, align 8, !dbg !979
  call void @llvm.dbg.declare(metadata ptr %10, metadata !980, metadata !DIExpression()), !dbg !981
  call void @llvm.dbg.declare(metadata ptr %11, metadata !982, metadata !DIExpression()), !dbg !983
  call void @llvm.dbg.declare(metadata ptr %12, metadata !984, metadata !DIExpression()), !dbg !985
  %19 = load i64, ptr %8, align 8, !dbg !986
  %20 = icmp ult i64 %19, 4, !dbg !988
  br i1 %20, label %21, label %25, !dbg !989

21:                                               ; preds = %3
  %22 = load ptr, ptr %5, align 8, !dbg !990
  %23 = getelementptr inbounds %struct.file_stream, ptr %22, i32 0, i32 1, !dbg !992
  %24 = load ptr, ptr %23, align 8, !dbg !992
  call void (ptr, ...) @msg(ptr noundef @.str.14, ptr noundef %24), !dbg !993
  store i32 -1, ptr %12, align 4, !dbg !994
  br label %65, !dbg !995

25:                                               ; preds = %3
  %26 = load ptr, ptr %7, align 8, !dbg !996
  %27 = load i64, ptr %8, align 8, !dbg !997
  %28 = sub i64 %27, 4, !dbg !998
  %29 = getelementptr inbounds i8, ptr %26, i64 %28, !dbg !996
  %30 = call i32 @load_u32_gzip(ptr noundef %29), !dbg !999
  %31 = zext i32 %30 to i64, !dbg !999
  store i64 %31, ptr %10, align 8, !dbg !1000
  %32 = load i64, ptr %10, align 8, !dbg !1001
  %33 = call ptr @xmalloc(i64 noundef %32), !dbg !1002
  store ptr %33, ptr %9, align 8, !dbg !1003
  %34 = load ptr, ptr %9, align 8, !dbg !1004
  %35 = icmp eq ptr %34, null, !dbg !1006
  br i1 %35, label %36, label %40, !dbg !1007

36:                                               ; preds = %25
  %37 = load ptr, ptr %5, align 8, !dbg !1008
  %38 = getelementptr inbounds %struct.file_stream, ptr %37, i32 0, i32 1, !dbg !1010
  %39 = load ptr, ptr %38, align 8, !dbg !1010
  call void (ptr, ...) @msg(ptr noundef @.str.15, ptr noundef %39), !dbg !1011
  store i32 -1, ptr %12, align 4, !dbg !1012
  br label %65, !dbg !1013

40:                                               ; preds = %25
  %41 = load ptr, ptr %4, align 8, !dbg !1014
  %42 = load ptr, ptr %7, align 8, !dbg !1015
  %43 = load i64, ptr %8, align 8, !dbg !1016
  %44 = load ptr, ptr %9, align 8, !dbg !1017
  %45 = load i64, ptr %10, align 8, !dbg !1018
  %46 = call i32 @libdeflate_gzip_decompress(ptr noundef %41, ptr noundef %42, i64 noundef %43, ptr noundef %44, i64 noundef %45, ptr noundef null), !dbg !1019
  store i32 %46, ptr %11, align 4, !dbg !1020
  %47 = load i32, ptr %11, align 4, !dbg !1021
  %48 = icmp eq i32 %47, 3, !dbg !1023
  br i1 %48, label %49, label %53, !dbg !1024

49:                                               ; preds = %40
  %50 = load ptr, ptr %5, align 8, !dbg !1025
  %51 = getelementptr inbounds %struct.file_stream, ptr %50, i32 0, i32 1, !dbg !1027
  %52 = load ptr, ptr %51, align 8, !dbg !1027
  call void (ptr, ...) @msg(ptr noundef @.str.16, ptr noundef %52), !dbg !1028
  store i32 -1, ptr %12, align 4, !dbg !1029
  br label %65, !dbg !1030

53:                                               ; preds = %40
  %54 = load i32, ptr %11, align 4, !dbg !1031
  %55 = icmp ne i32 %54, 0, !dbg !1033
  br i1 %55, label %56, label %60, !dbg !1034

56:                                               ; preds = %53
  %57 = load ptr, ptr %5, align 8, !dbg !1035
  %58 = getelementptr inbounds %struct.file_stream, ptr %57, i32 0, i32 1, !dbg !1037
  %59 = load ptr, ptr %58, align 8, !dbg !1037
  call void (ptr, ...) @msg(ptr noundef @.str.17, ptr noundef %59), !dbg !1038
  store i32 -1, ptr %12, align 4, !dbg !1039
  br label %65, !dbg !1040

60:                                               ; preds = %53
  %61 = load ptr, ptr %6, align 8, !dbg !1041
  %62 = load ptr, ptr %9, align 8, !dbg !1042
  %63 = load i64, ptr %10, align 8, !dbg !1043
  %64 = call i32 @full_write(ptr noundef %61, ptr noundef %62, i64 noundef %63), !dbg !1044
  store i32 %64, ptr %12, align 4, !dbg !1045
  br label %65, !dbg !1046

65:                                               ; preds = %60, %56, %49, %36, %21
  call void @llvm.dbg.label(metadata !1047), !dbg !1048
  %66 = load ptr, ptr %9, align 8, !dbg !1049
  call void @free(ptr noundef %66) #7, !dbg !1050
  %67 = load i32, ptr %12, align 4, !dbg !1051
  ret i32 %67, !dbg !1052
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @restore_metadata(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 !dbg !1053 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  call void @llvm.dbg.declare(metadata ptr %4, metadata !1058, metadata !DIExpression()), !dbg !1059
  store ptr %1, ptr %5, align 8
  call void @llvm.dbg.declare(metadata ptr %5, metadata !1060, metadata !DIExpression()), !dbg !1061
  store ptr %2, ptr %6, align 8
  call void @llvm.dbg.declare(metadata ptr %6, metadata !1062, metadata !DIExpression()), !dbg !1063
  %7 = load ptr, ptr %4, align 8, !dbg !1064
  %8 = load ptr, ptr %6, align 8, !dbg !1065
  call void @restore_mode(ptr noundef %7, ptr noundef %8), !dbg !1066
  %9 = load ptr, ptr %4, align 8, !dbg !1067
  %10 = load ptr, ptr %6, align 8, !dbg !1068
  call void @restore_owner_and_group(ptr noundef %9, ptr noundef %10), !dbg !1069
  %11 = load ptr, ptr %4, align 8, !dbg !1070
  %12 = load ptr, ptr %5, align 8, !dbg !1071
  %13 = load ptr, ptr %6, align 8, !dbg !1072
  call void @restore_timestamps(ptr noundef %11, ptr noundef %12, ptr noundef %13), !dbg !1073
  ret void, !dbg !1074
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.label(metadata) #1

declare i32 @xclose(ptr noundef) #2

; Function Attrs: nounwind
declare i32 @unlink(ptr noundef) #5

; Function Attrs: nounwind
declare void @free(ptr noundef) #5

; Function Attrs: nounwind willreturn memory(read)
declare ptr @strrchr(ptr noundef, i32 noundef) #3

; Function Attrs: nounwind
declare i32 @fstat64(i32 noundef, ptr noundef) #5

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @load_u32_gzip(ptr noundef %0) #0 !dbg !1075 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  call void @llvm.dbg.declare(metadata ptr %2, metadata !1078, metadata !DIExpression()), !dbg !1079
  %3 = load ptr, ptr %2, align 8, !dbg !1080
  %4 = getelementptr inbounds i8, ptr %3, i64 0, !dbg !1080
  %5 = load i8, ptr %4, align 1, !dbg !1080
  %6 = zext i8 %5 to i32, !dbg !1081
  %7 = shl i32 %6, 0, !dbg !1082
  %8 = load ptr, ptr %2, align 8, !dbg !1083
  %9 = getelementptr inbounds i8, ptr %8, i64 1, !dbg !1083
  %10 = load i8, ptr %9, align 1, !dbg !1083
  %11 = zext i8 %10 to i32, !dbg !1084
  %12 = shl i32 %11, 8, !dbg !1085
  %13 = or i32 %7, %12, !dbg !1086
  %14 = load ptr, ptr %2, align 8, !dbg !1087
  %15 = getelementptr inbounds i8, ptr %14, i64 2, !dbg !1087
  %16 = load i8, ptr %15, align 1, !dbg !1087
  %17 = zext i8 %16 to i32, !dbg !1088
  %18 = shl i32 %17, 16, !dbg !1089
  %19 = or i32 %13, %18, !dbg !1090
  %20 = load ptr, ptr %2, align 8, !dbg !1091
  %21 = getelementptr inbounds i8, ptr %20, i64 3, !dbg !1091
  %22 = load i8, ptr %21, align 1, !dbg !1091
  %23 = zext i8 %22 to i32, !dbg !1092
  %24 = shl i32 %23, 24, !dbg !1093
  %25 = or i32 %19, %24, !dbg !1094
  ret i32 %25, !dbg !1095
}

declare i32 @libdeflate_gzip_decompress(ptr noundef, ptr noundef, i64 noundef, ptr noundef, i64 noundef, ptr noundef) #2

declare i32 @full_write(ptr noundef, ptr noundef, i64 noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define internal void @restore_mode(ptr noundef %0, ptr noundef %1) #0 !dbg !1096 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  call void @llvm.dbg.declare(metadata ptr %3, metadata !1099, metadata !DIExpression()), !dbg !1100
  store ptr %1, ptr %4, align 8
  call void @llvm.dbg.declare(metadata ptr %4, metadata !1101, metadata !DIExpression()), !dbg !1102
  %5 = load ptr, ptr %3, align 8, !dbg !1103
  %6 = getelementptr inbounds %struct.file_stream, ptr %5, i32 0, i32 0, !dbg !1105
  %7 = load i32, ptr %6, align 8, !dbg !1105
  %8 = load ptr, ptr %4, align 8, !dbg !1106
  %9 = getelementptr inbounds %struct.stat, ptr %8, i32 0, i32 3, !dbg !1107
  %10 = load i32, ptr %9, align 8, !dbg !1107
  %11 = call i32 @fchmod(i32 noundef %7, i32 noundef %10) #7, !dbg !1108
  %12 = icmp ne i32 %11, 0, !dbg !1109
  br i1 %12, label %13, label %17, !dbg !1110

13:                                               ; preds = %2
  %14 = load ptr, ptr %3, align 8, !dbg !1111
  %15 = getelementptr inbounds %struct.file_stream, ptr %14, i32 0, i32 1, !dbg !1112
  %16 = load ptr, ptr %15, align 8, !dbg !1112
  call void (ptr, ...) @msg_errno(ptr noundef @.str.18, ptr noundef %16), !dbg !1113
  br label %17, !dbg !1113

17:                                               ; preds = %13, %2
  ret void, !dbg !1114
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @restore_owner_and_group(ptr noundef %0, ptr noundef %1) #0 !dbg !1115 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  call void @llvm.dbg.declare(metadata ptr %3, metadata !1116, metadata !DIExpression()), !dbg !1117
  store ptr %1, ptr %4, align 8
  call void @llvm.dbg.declare(metadata ptr %4, metadata !1118, metadata !DIExpression()), !dbg !1119
  %5 = load ptr, ptr %3, align 8, !dbg !1120
  %6 = getelementptr inbounds %struct.file_stream, ptr %5, i32 0, i32 0, !dbg !1122
  %7 = load i32, ptr %6, align 8, !dbg !1122
  %8 = load ptr, ptr %4, align 8, !dbg !1123
  %9 = getelementptr inbounds %struct.stat, ptr %8, i32 0, i32 4, !dbg !1124
  %10 = load i32, ptr %9, align 4, !dbg !1124
  %11 = load ptr, ptr %4, align 8, !dbg !1125
  %12 = getelementptr inbounds %struct.stat, ptr %11, i32 0, i32 5, !dbg !1126
  %13 = load i32, ptr %12, align 8, !dbg !1126
  %14 = call i32 @fchown(i32 noundef %7, i32 noundef %10, i32 noundef %13) #7, !dbg !1127
  %15 = icmp ne i32 %14, 0, !dbg !1128
  br i1 %15, label %16, label %20, !dbg !1129

16:                                               ; preds = %2
  %17 = load ptr, ptr %3, align 8, !dbg !1130
  %18 = getelementptr inbounds %struct.file_stream, ptr %17, i32 0, i32 1, !dbg !1132
  %19 = load ptr, ptr %18, align 8, !dbg !1132
  call void (ptr, ...) @msg_errno(ptr noundef @.str.19, ptr noundef %19), !dbg !1133
  br label %20, !dbg !1134

20:                                               ; preds = %16, %2
  ret void, !dbg !1135
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @restore_timestamps(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 !dbg !1136 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i32, align 4
  %8 = alloca %struct.utimbuf, align 8
  store ptr %0, ptr %4, align 8
  call void @llvm.dbg.declare(metadata ptr %4, metadata !1137, metadata !DIExpression()), !dbg !1138
  store ptr %1, ptr %5, align 8
  call void @llvm.dbg.declare(metadata ptr %5, metadata !1139, metadata !DIExpression()), !dbg !1140
  store ptr %2, ptr %6, align 8
  call void @llvm.dbg.declare(metadata ptr %6, metadata !1141, metadata !DIExpression()), !dbg !1142
  call void @llvm.dbg.declare(metadata ptr %7, metadata !1143, metadata !DIExpression()), !dbg !1144
  call void @llvm.dbg.declare(metadata ptr %8, metadata !1145, metadata !DIExpression()), !dbg !1151
  %9 = getelementptr inbounds %struct.utimbuf, ptr %8, i32 0, i32 0, !dbg !1152
  %10 = load ptr, ptr %6, align 8, !dbg !1153
  %11 = getelementptr inbounds %struct.stat, ptr %10, i32 0, i32 11, !dbg !1154
  %12 = getelementptr inbounds %struct.timespec, ptr %11, i32 0, i32 0, !dbg !1154
  %13 = load i64, ptr %12, align 8, !dbg !1154
  store i64 %13, ptr %9, align 8, !dbg !1152
  %14 = getelementptr inbounds %struct.utimbuf, ptr %8, i32 0, i32 1, !dbg !1152
  %15 = load ptr, ptr %6, align 8, !dbg !1155
  %16 = getelementptr inbounds %struct.stat, ptr %15, i32 0, i32 12, !dbg !1156
  %17 = getelementptr inbounds %struct.timespec, ptr %16, i32 0, i32 0, !dbg !1156
  %18 = load i64, ptr %17, align 8, !dbg !1156
  store i64 %18, ptr %14, align 8, !dbg !1152
  %19 = load ptr, ptr %5, align 8, !dbg !1157
  %20 = call i32 @utime(ptr noundef %19, ptr noundef %8) #7, !dbg !1158
  store i32 %20, ptr %7, align 4, !dbg !1159
  %21 = load i32, ptr %7, align 4, !dbg !1160
  %22 = icmp ne i32 %21, 0, !dbg !1162
  br i1 %22, label %23, label %27, !dbg !1163

23:                                               ; preds = %3
  %24 = load ptr, ptr %4, align 8, !dbg !1164
  %25 = getelementptr inbounds %struct.file_stream, ptr %24, i32 0, i32 1, !dbg !1165
  %26 = load ptr, ptr %25, align 8, !dbg !1165
  call void (ptr, ...) @msg_errno(ptr noundef @.str.20, ptr noundef %26), !dbg !1166
  br label %27, !dbg !1166

27:                                               ; preds = %23, %3
  ret void, !dbg !1167
}

; Function Attrs: nounwind
declare i32 @fchmod(i32 noundef, i32 noundef) #5

declare void @msg_errno(ptr noundef, ...) #2

; Function Attrs: nounwind
declare i32 @fchown(i32 noundef, i32 noundef, i32 noundef) #5

; Function Attrs: nounwind
declare i32 @utime(ptr noundef, ptr noundef) #5

; Function Attrs: noinline nounwind optnone uwtable
define internal zeroext i1 @has_suffix(ptr noundef %0, ptr noundef %1) #0 !dbg !1168 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  call void @llvm.dbg.declare(metadata ptr %3, metadata !1171, metadata !DIExpression()), !dbg !1172
  store ptr %1, ptr %4, align 8
  call void @llvm.dbg.declare(metadata ptr %4, metadata !1173, metadata !DIExpression()), !dbg !1174
  %5 = load ptr, ptr %3, align 8, !dbg !1175
  %6 = load ptr, ptr %4, align 8, !dbg !1176
  %7 = call ptr @get_suffix(ptr noundef %5, ptr noundef %6), !dbg !1177
  %8 = icmp ne ptr %7, null, !dbg !1178
  ret i1 %8, !dbg !1179
}

; Function Attrs: nounwind willreturn memory(read)
declare i64 @strlen(ptr noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @do_compress(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 !dbg !1180 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca i64, align 8
  %9 = alloca ptr, align 8
  %10 = alloca i64, align 8
  %11 = alloca i64, align 8
  %12 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  call void @llvm.dbg.declare(metadata ptr %4, metadata !1183, metadata !DIExpression()), !dbg !1184
  store ptr %1, ptr %5, align 8
  call void @llvm.dbg.declare(metadata ptr %5, metadata !1185, metadata !DIExpression()), !dbg !1186
  store ptr %2, ptr %6, align 8
  call void @llvm.dbg.declare(metadata ptr %6, metadata !1187, metadata !DIExpression()), !dbg !1188
  call void @llvm.dbg.declare(metadata ptr %7, metadata !1189, metadata !DIExpression()), !dbg !1192
  %13 = load ptr, ptr %5, align 8, !dbg !1193
  %14 = getelementptr inbounds %struct.file_stream, ptr %13, i32 0, i32 4, !dbg !1194
  %15 = load ptr, ptr %14, align 8, !dbg !1194
  store ptr %15, ptr %7, align 8, !dbg !1192
  call void @llvm.dbg.declare(metadata ptr %8, metadata !1195, metadata !DIExpression()), !dbg !1196
  %16 = load ptr, ptr %5, align 8, !dbg !1197
  %17 = getelementptr inbounds %struct.file_stream, ptr %16, i32 0, i32 5, !dbg !1198
  %18 = load i64, ptr %17, align 8, !dbg !1198
  store i64 %18, ptr %8, align 8, !dbg !1196
  call void @llvm.dbg.declare(metadata ptr %9, metadata !1199, metadata !DIExpression()), !dbg !1200
  call void @llvm.dbg.declare(metadata ptr %10, metadata !1201, metadata !DIExpression()), !dbg !1202
  call void @llvm.dbg.declare(metadata ptr %11, metadata !1203, metadata !DIExpression()), !dbg !1204
  call void @llvm.dbg.declare(metadata ptr %12, metadata !1205, metadata !DIExpression()), !dbg !1206
  %19 = load ptr, ptr %4, align 8, !dbg !1207
  %20 = load i64, ptr %8, align 8, !dbg !1208
  %21 = call i64 @libdeflate_gzip_compress_bound(ptr noundef %19, i64 noundef %20), !dbg !1209
  store i64 %21, ptr %11, align 8, !dbg !1210
  %22 = load i64, ptr %11, align 8, !dbg !1211
  %23 = call ptr @xmalloc(i64 noundef %22), !dbg !1212
  store ptr %23, ptr %9, align 8, !dbg !1213
  %24 = load ptr, ptr %9, align 8, !dbg !1214
  %25 = icmp eq ptr %24, null, !dbg !1216
  br i1 %25, label %26, label %30, !dbg !1217

26:                                               ; preds = %3
  %27 = load ptr, ptr %5, align 8, !dbg !1218
  %28 = getelementptr inbounds %struct.file_stream, ptr %27, i32 0, i32 1, !dbg !1220
  %29 = load ptr, ptr %28, align 8, !dbg !1220
  call void (ptr, ...) @msg(ptr noundef @.str.15, ptr noundef %29), !dbg !1221
  store i32 -1, ptr %12, align 4, !dbg !1222
  br label %45, !dbg !1223

30:                                               ; preds = %3
  %31 = load ptr, ptr %4, align 8, !dbg !1224
  %32 = load ptr, ptr %7, align 8, !dbg !1225
  %33 = load i64, ptr %8, align 8, !dbg !1226
  %34 = load ptr, ptr %9, align 8, !dbg !1227
  %35 = load i64, ptr %11, align 8, !dbg !1228
  %36 = call i64 @libdeflate_gzip_compress(ptr noundef %31, ptr noundef %32, i64 noundef %33, ptr noundef %34, i64 noundef %35), !dbg !1229
  store i64 %36, ptr %10, align 8, !dbg !1230
  %37 = load i64, ptr %10, align 8, !dbg !1231
  %38 = icmp eq i64 %37, 0, !dbg !1233
  br i1 %38, label %39, label %40, !dbg !1234

39:                                               ; preds = %30
  call void (ptr, ...) @msg(ptr noundef @.str.23), !dbg !1235
  store i32 -1, ptr %12, align 4, !dbg !1237
  br label %45, !dbg !1238

40:                                               ; preds = %30
  %41 = load ptr, ptr %6, align 8, !dbg !1239
  %42 = load ptr, ptr %9, align 8, !dbg !1240
  %43 = load i64, ptr %10, align 8, !dbg !1241
  %44 = call i32 @full_write(ptr noundef %41, ptr noundef %42, i64 noundef %43), !dbg !1242
  store i32 %44, ptr %12, align 4, !dbg !1243
  br label %45, !dbg !1244

45:                                               ; preds = %40, %39, %26
  call void @llvm.dbg.label(metadata !1245), !dbg !1246
  %46 = load ptr, ptr %9, align 8, !dbg !1247
  call void @free(ptr noundef %46) #7, !dbg !1248
  %47 = load i32, ptr %12, align 4, !dbg !1249
  ret i32 %47, !dbg !1250
}

declare i64 @libdeflate_gzip_compress_bound(ptr noundef, i64 noundef) #2

declare i64 @libdeflate_gzip_compress(ptr noundef, ptr noundef, i64 noundef, ptr noundef, i64 noundef) #2

attributes #0 = { noinline nounwind optnone uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nounwind willreturn memory(read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { nounwind willreturn memory(read) }
attributes #7 = { nounwind }

!llvm.dbg.cu = !{!116}
!llvm.module.flags = !{!141, !142, !143, !144, !145}
!llvm.ident = !{!146}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 457, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "programs/gzip.c", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-7c9oevsa/src", checksumkind: CSK_MD5, checksum: "f99e01053e08b0b0608a9fcf6718d262")
!3 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 24, elements: !5)
!4 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!5 = !{!6}
!6 = !DISubrange(count: 3)
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!8 = distinct !DIGlobalVariable(scope: null, file: !2, line: 49, type: !9, isLocal: true, isDefinition: true)
!9 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 288, elements: !10)
!10 = !{!11}
!11 = !DISubrange(count: 36)
!12 = !DIGlobalVariableExpression(var: !13, expr: !DIExpression())
!13 = distinct !DIGlobalVariable(scope: null, file: !2, line: 511, type: !14, isLocal: true, isDefinition: true)
!14 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 624, elements: !15)
!15 = !{!16}
!16 = !DISubrange(count: 78)
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression())
!18 = distinct !DIGlobalVariable(scope: null, file: !2, line: 89, type: !19, isLocal: true, isDefinition: true)
!19 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 56, elements: !20)
!20 = !{!21}
!21 = !DISubrange(count: 7)
!22 = !DIGlobalVariableExpression(var: !23, expr: !DIExpression())
!23 = distinct !DIGlobalVariable(scope: null, file: !2, line: 91, type: !24, isLocal: true, isDefinition: true)
!24 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 144, elements: !25)
!25 = !{!26}
!26 = !DISubrange(count: 18)
!27 = !DIGlobalVariableExpression(var: !28, expr: !DIExpression())
!28 = distinct !DIGlobalVariable(scope: null, file: !2, line: 55, type: !29, isLocal: true, isDefinition: true)
!29 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 3840, elements: !30)
!30 = !{!31}
!31 = !DISubrange(count: 480)
!32 = !DIGlobalVariableExpression(var: !33, expr: !DIExpression())
!33 = distinct !DIGlobalVariable(scope: null, file: !2, line: 76, type: !34, isLocal: true, isDefinition: true)
!34 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 2072, elements: !35)
!35 = !{!36}
!36 = !DISubrange(count: 259)
!37 = !DIGlobalVariableExpression(var: !38, expr: !DIExpression())
!38 = distinct !DIGlobalVariable(scope: null, file: !2, line: 308, type: !39, isLocal: true, isDefinition: true)
!39 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 400, elements: !40)
!40 = !{!41}
!41 = !DISubrange(count: 50)
!42 = !DIGlobalVariableExpression(var: !43, expr: !DIExpression())
!43 = distinct !DIGlobalVariable(scope: null, file: !2, line: 323, type: !44, isLocal: true, isDefinition: true)
!44 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 696, elements: !45)
!45 = !{!46}
!46 = !DISubrange(count: 87)
!47 = !DIGlobalVariableExpression(var: !48, expr: !DIExpression())
!48 = distinct !DIGlobalVariable(scope: null, file: !2, line: 219, type: !49, isLocal: true, isDefinition: true)
!49 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 192, elements: !50)
!50 = !{!51}
!51 = !DISubrange(count: 24)
!52 = !DIGlobalVariableExpression(var: !53, expr: !DIExpression())
!53 = distinct !DIGlobalVariable(scope: null, file: !2, line: 224, type: !54, isLocal: true, isDefinition: true)
!54 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 168, elements: !55)
!55 = !{!56}
!56 = !DISubrange(count: 21)
!57 = !DIGlobalVariableExpression(var: !58, expr: !DIExpression())
!58 = distinct !DIGlobalVariable(scope: null, file: !2, line: 225, type: !59, isLocal: true, isDefinition: true)
!59 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 96, elements: !60)
!60 = !{!61}
!61 = !DISubrange(count: 12)
!62 = !DIGlobalVariableExpression(var: !63, expr: !DIExpression())
!63 = distinct !DIGlobalVariable(scope: null, file: !2, line: 226, type: !64, isLocal: true, isDefinition: true)
!64 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 152, elements: !65)
!65 = !{!66}
!66 = !DISubrange(count: 19)
!67 = !DIGlobalVariableExpression(var: !68, expr: !DIExpression())
!68 = distinct !DIGlobalVariable(scope: null, file: !2, line: 231, type: !69, isLocal: true, isDefinition: true)
!69 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 528, elements: !70)
!70 = !{!71}
!71 = !DISubrange(count: 66)
!72 = !DIGlobalVariableExpression(var: !73, expr: !DIExpression())
!73 = distinct !DIGlobalVariable(scope: null, file: !2, line: 175, type: !74, isLocal: true, isDefinition: true)
!74 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 184, elements: !75)
!75 = !{!76}
!76 = !DISubrange(count: 23)
!77 = !DIGlobalVariableExpression(var: !78, expr: !DIExpression())
!78 = distinct !DIGlobalVariable(scope: null, file: !2, line: 184, type: !79, isLocal: true, isDefinition: true)
!79 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 504, elements: !80)
!80 = !{!81}
!81 = !DISubrange(count: 63)
!82 = !DIGlobalVariableExpression(var: !83, expr: !DIExpression())
!83 = distinct !DIGlobalVariable(scope: null, file: !2, line: 197, type: !84, isLocal: true, isDefinition: true)
!84 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 496, elements: !85)
!85 = !{!86}
!86 = !DISubrange(count: 62)
!87 = !DIGlobalVariableExpression(var: !88, expr: !DIExpression())
!88 = distinct !DIGlobalVariable(scope: null, file: !2, line: 204, type: !89, isLocal: true, isDefinition: true)
!89 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 312, elements: !90)
!90 = !{!91}
!91 = !DISubrange(count: 39)
!92 = !DIGlobalVariableExpression(var: !93, expr: !DIExpression())
!93 = distinct !DIGlobalVariable(scope: null, file: !2, line: 244, type: !94, isLocal: true, isDefinition: true)
!94 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 224, elements: !95)
!95 = !{!96}
!96 = !DISubrange(count: 28)
!97 = !DIGlobalVariableExpression(var: !98, expr: !DIExpression())
!98 = distinct !DIGlobalVariable(scope: null, file: !2, line: 253, type: !89, isLocal: true, isDefinition: true)
!99 = !DIGlobalVariableExpression(var: !100, expr: !DIExpression())
!100 = distinct !DIGlobalVariable(scope: null, file: !2, line: 282, type: !101, isLocal: true, isDefinition: true)
!101 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 272, elements: !102)
!102 = !{!103}
!103 = !DISubrange(count: 34)
!104 = !DIGlobalVariableExpression(var: !105, expr: !DIExpression())
!105 = distinct !DIGlobalVariable(scope: null, file: !2, line: 380, type: !89, isLocal: true, isDefinition: true)
!106 = !DIGlobalVariableExpression(var: !107, expr: !DIExpression())
!107 = distinct !DIGlobalVariable(scope: null, file: !2, line: 409, type: !108, isLocal: true, isDefinition: true)
!108 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 680, elements: !109)
!109 = !{!110}
!110 = !DISubrange(count: 85)
!111 = !DIGlobalVariableExpression(var: !112, expr: !DIExpression())
!112 = distinct !DIGlobalVariable(scope: null, file: !2, line: 145, type: !113, isLocal: true, isDefinition: true)
!113 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 328, elements: !114)
!114 = !{!115}
!115 = !DISubrange(count: 41)
!116 = distinct !DICompileUnit(language: DW_LANG_C99, file: !117, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !118, retainedTypes: !127, globals: !135, splitDebugInlining: false, nameTableKind: None)
!117 = !DIFile(filename: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-7c9oevsa/src/programs/gzip.c", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-7c9oevsa/src", checksumkind: CSK_MD5, checksum: "f99e01053e08b0b0608a9fcf6718d262")
!118 = !{!119}
!119 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "libdeflate_result", file: !120, line: 167, baseType: !121, size: 32, elements: !122)
!120 = !DIFile(filename: "./libdeflate.h", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-7c9oevsa/src", checksumkind: CSK_MD5, checksum: "a38c1975a166b4592476e0a59888dd91")
!121 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!122 = !{!123, !124, !125, !126}
!123 = !DIEnumerator(name: "LIBDEFLATE_SUCCESS", value: 0)
!124 = !DIEnumerator(name: "LIBDEFLATE_BAD_DATA", value: 1)
!125 = !DIEnumerator(name: "LIBDEFLATE_SHORT_OUTPUT", value: 2)
!126 = !DIEnumerator(name: "LIBDEFLATE_INSUFFICIENT_SPACE", value: 3)
!127 = !{!128, !129}
!128 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!129 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !130, line: 55, baseType: !131)
!130 = !DIFile(filename: "common/common_defs.h", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-7c9oevsa/src", checksumkind: CSK_MD5, checksum: "7a79c137f8789642c6311807412a484f")
!131 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !132, line: 26, baseType: !133)
!132 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "256fcabbefa27ca8cf5e6d37525e6e16")
!133 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !134, line: 42, baseType: !121)
!134 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "e1865d9fe29fe1b5ced550b7ba458f9e")
!135 = !{!0, !7, !136, !12, !17, !22, !27, !32, !37, !42, !47, !52, !57, !62, !67, !72, !77, !82, !87, !92, !97, !99, !104, !106, !111}
!136 = !DIGlobalVariableExpression(var: !137, expr: !DIExpression())
!137 = distinct !DIGlobalVariable(name: "optstring", scope: !116, file: !2, line: 49, type: !138, isLocal: true, isDefinition: true)
!138 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !139)
!139 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !140, size: 64)
!140 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4)
!141 = !{i32 7, !"Dwarf Version", i32 5}
!142 = !{i32 2, !"Debug Info Version", i32 3}
!143 = !{i32 1, !"wchar_size", i32 4}
!144 = !{i32 8, !"PIC Level", i32 2}
!145 = !{i32 7, !"uwtable", i32 2}
!146 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!147 = distinct !DISubprogram(name: "main", scope: !2, file: !2, line: 443, type: !148, scopeLine: 444, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !116, retainedNodes: !153)
!148 = !DISubroutineType(types: !149)
!149 = !{!150, !150, !151}
!150 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!151 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !152, size: 64)
!152 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!153 = !{}
!154 = !DILocalVariable(name: "argc", arg: 1, scope: !147, file: !2, line: 443, type: !150)
!155 = !DILocation(line: 443, column: 11, scope: !147)
!156 = !DILocalVariable(name: "argv", arg: 2, scope: !147, file: !2, line: 443, type: !151)
!157 = !DILocation(line: 443, column: 24, scope: !147)
!158 = !DILocalVariable(name: "options", scope: !147, file: !2, line: 445, type: !159)
!159 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "options", file: !2, line: 40, size: 128, elements: !160)
!160 = !{!161, !163, !164, !165, !166, !167}
!161 = !DIDerivedType(tag: DW_TAG_member, name: "to_stdout", scope: !159, file: !2, line: 41, baseType: !162, size: 8)
!162 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!163 = !DIDerivedType(tag: DW_TAG_member, name: "decompress", scope: !159, file: !2, line: 42, baseType: !162, size: 8, offset: 8)
!164 = !DIDerivedType(tag: DW_TAG_member, name: "force", scope: !159, file: !2, line: 43, baseType: !162, size: 8, offset: 16)
!165 = !DIDerivedType(tag: DW_TAG_member, name: "keep", scope: !159, file: !2, line: 44, baseType: !162, size: 8, offset: 24)
!166 = !DIDerivedType(tag: DW_TAG_member, name: "compression_level", scope: !159, file: !2, line: 45, baseType: !150, size: 32, offset: 32)
!167 = !DIDerivedType(tag: DW_TAG_member, name: "suffix", scope: !159, file: !2, line: 46, baseType: !139, size: 64, offset: 64)
!168 = !DILocation(line: 445, column: 17, scope: !147)
!169 = !DILocalVariable(name: "opt_char", scope: !147, file: !2, line: 446, type: !150)
!170 = !DILocation(line: 446, column: 6, scope: !147)
!171 = !DILocalVariable(name: "i", scope: !147, file: !2, line: 447, type: !150)
!172 = !DILocation(line: 447, column: 6, scope: !147)
!173 = !DILocalVariable(name: "ret", scope: !147, file: !2, line: 448, type: !150)
!174 = !DILocation(line: 448, column: 6, scope: !147)
!175 = !DILocation(line: 450, column: 41, scope: !147)
!176 = !DILocation(line: 450, column: 28, scope: !147)
!177 = !DILocation(line: 450, column: 26, scope: !147)
!178 = !DILocation(line: 452, column: 10, scope: !147)
!179 = !DILocation(line: 452, column: 20, scope: !147)
!180 = !DILocation(line: 453, column: 23, scope: !147)
!181 = !DILocation(line: 453, column: 10, scope: !147)
!182 = !DILocation(line: 453, column: 21, scope: !147)
!183 = !DILocation(line: 454, column: 10, scope: !147)
!184 = !DILocation(line: 454, column: 16, scope: !147)
!185 = !DILocation(line: 455, column: 10, scope: !147)
!186 = !DILocation(line: 455, column: 15, scope: !147)
!187 = !DILocation(line: 456, column: 10, scope: !147)
!188 = !DILocation(line: 456, column: 28, scope: !147)
!189 = !DILocation(line: 457, column: 10, scope: !147)
!190 = !DILocation(line: 457, column: 17, scope: !147)
!191 = !DILocation(line: 459, column: 2, scope: !147)
!192 = !DILocation(line: 459, column: 29, scope: !147)
!193 = !DILocation(line: 459, column: 35, scope: !147)
!194 = !DILocation(line: 459, column: 21, scope: !147)
!195 = !DILocation(line: 459, column: 19, scope: !147)
!196 = !DILocation(line: 459, column: 53, scope: !147)
!197 = !DILocation(line: 460, column: 11, scope: !198)
!198 = distinct !DILexicalBlock(scope: !147, file: !2, line: 459, column: 60)
!199 = !DILocation(line: 460, column: 3, scope: !198)
!200 = !DILocation(line: 471, column: 29, scope: !201)
!201 = distinct !DILexicalBlock(scope: !198, file: !2, line: 460, column: 21)
!202 = !DILocation(line: 471, column: 39, scope: !201)
!203 = !DILocation(line: 471, column: 5, scope: !201)
!204 = !DILocation(line: 470, column: 12, scope: !201)
!205 = !DILocation(line: 470, column: 30, scope: !201)
!206 = !DILocation(line: 472, column: 16, scope: !207)
!207 = distinct !DILexicalBlock(scope: !201, file: !2, line: 472, column: 8)
!208 = !DILocation(line: 472, column: 34, scope: !207)
!209 = !DILocation(line: 472, column: 8, scope: !201)
!210 = !DILocation(line: 473, column: 5, scope: !207)
!211 = !DILocation(line: 474, column: 4, scope: !201)
!212 = !DILocation(line: 476, column: 12, scope: !201)
!213 = !DILocation(line: 476, column: 22, scope: !201)
!214 = !DILocation(line: 477, column: 4, scope: !201)
!215 = !DILocation(line: 479, column: 12, scope: !201)
!216 = !DILocation(line: 479, column: 23, scope: !201)
!217 = !DILocation(line: 480, column: 4, scope: !201)
!218 = !DILocation(line: 482, column: 12, scope: !201)
!219 = !DILocation(line: 482, column: 18, scope: !201)
!220 = !DILocation(line: 483, column: 4, scope: !201)
!221 = !DILocation(line: 485, column: 15, scope: !201)
!222 = !DILocation(line: 485, column: 4, scope: !201)
!223 = !DILocation(line: 486, column: 4, scope: !201)
!224 = !DILocation(line: 488, column: 12, scope: !201)
!225 = !DILocation(line: 488, column: 17, scope: !201)
!226 = !DILocation(line: 489, column: 4, scope: !201)
!227 = !DILocation(line: 491, column: 21, scope: !201)
!228 = !DILocation(line: 491, column: 12, scope: !201)
!229 = !DILocation(line: 491, column: 19, scope: !201)
!230 = !DILocation(line: 492, column: 4, scope: !201)
!231 = !DILocation(line: 494, column: 4, scope: !201)
!232 = !DILocation(line: 495, column: 4, scope: !201)
!233 = !DILocation(line: 497, column: 15, scope: !201)
!234 = !DILocation(line: 497, column: 4, scope: !201)
!235 = !DILocation(line: 498, column: 4, scope: !201)
!236 = distinct !{!236, !191, !237}
!237 = !DILocation(line: 500, column: 2, scope: !147)
!238 = !DILocation(line: 502, column: 10, scope: !147)
!239 = !DILocation(line: 502, column: 7, scope: !147)
!240 = !DILocation(line: 503, column: 10, scope: !147)
!241 = !DILocation(line: 503, column: 7, scope: !147)
!242 = !DILocation(line: 505, column: 6, scope: !243)
!243 = distinct !DILexicalBlock(scope: !147, file: !2, line: 505, column: 6)
!244 = !DILocation(line: 505, column: 11, scope: !243)
!245 = !DILocation(line: 505, column: 6, scope: !147)
!246 = !DILocation(line: 506, column: 14, scope: !247)
!247 = distinct !DILexicalBlock(scope: !243, file: !2, line: 505, column: 17)
!248 = !DILocation(line: 506, column: 3, scope: !247)
!249 = !DILocation(line: 507, column: 3, scope: !247)
!250 = !DILocation(line: 509, column: 9, scope: !251)
!251 = distinct !DILexicalBlock(scope: !147, file: !2, line: 509, column: 2)
!252 = !DILocation(line: 509, column: 7, scope: !251)
!253 = !DILocation(line: 509, column: 14, scope: !254)
!254 = distinct !DILexicalBlock(scope: !251, file: !2, line: 509, column: 2)
!255 = !DILocation(line: 509, column: 18, scope: !254)
!256 = !DILocation(line: 509, column: 16, scope: !254)
!257 = !DILocation(line: 509, column: 2, scope: !251)
!258 = !DILocation(line: 510, column: 7, scope: !259)
!259 = distinct !DILexicalBlock(scope: !260, file: !2, line: 510, column: 7)
!260 = distinct !DILexicalBlock(scope: !254, file: !2, line: 509, column: 29)
!261 = !DILocation(line: 510, column: 12, scope: !259)
!262 = !DILocation(line: 510, column: 18, scope: !259)
!263 = !DILocation(line: 510, column: 25, scope: !259)
!264 = !DILocation(line: 510, column: 28, scope: !259)
!265 = !DILocation(line: 510, column: 33, scope: !259)
!266 = !DILocation(line: 510, column: 39, scope: !259)
!267 = !DILocation(line: 510, column: 7, scope: !260)
!268 = !DILocation(line: 511, column: 4, scope: !269)
!269 = distinct !DILexicalBlock(scope: !259, file: !2, line: 510, column: 48)
!270 = !DILocation(line: 513, column: 4, scope: !269)
!271 = !DILocation(line: 515, column: 2, scope: !260)
!272 = !DILocation(line: 509, column: 25, scope: !254)
!273 = !DILocation(line: 509, column: 2, scope: !254)
!274 = distinct !{!274, !257, !275}
!275 = !DILocation(line: 515, column: 2, scope: !251)
!276 = !DILocation(line: 517, column: 6, scope: !147)
!277 = !DILocation(line: 518, column: 14, scope: !278)
!278 = distinct !DILexicalBlock(scope: !147, file: !2, line: 518, column: 6)
!279 = !DILocation(line: 518, column: 6, scope: !147)
!280 = !DILocalVariable(name: "d", scope: !281, file: !2, line: 519, type: !282)
!281 = distinct !DILexicalBlock(scope: !278, file: !2, line: 518, column: 26)
!282 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !283, size: 64)
!283 = !DICompositeType(tag: DW_TAG_structure_type, name: "libdeflate_decompressor", file: !120, line: 146, flags: DIFlagFwdDecl)
!284 = !DILocation(line: 519, column: 35, scope: !281)
!285 = !DILocation(line: 521, column: 7, scope: !281)
!286 = !DILocation(line: 521, column: 5, scope: !281)
!287 = !DILocation(line: 522, column: 7, scope: !288)
!288 = distinct !DILexicalBlock(scope: !281, file: !2, line: 522, column: 7)
!289 = !DILocation(line: 522, column: 9, scope: !288)
!290 = !DILocation(line: 522, column: 7, scope: !281)
!291 = !DILocation(line: 523, column: 4, scope: !288)
!292 = !DILocation(line: 525, column: 10, scope: !293)
!293 = distinct !DILexicalBlock(scope: !281, file: !2, line: 525, column: 3)
!294 = !DILocation(line: 525, column: 8, scope: !293)
!295 = !DILocation(line: 525, column: 15, scope: !296)
!296 = distinct !DILexicalBlock(scope: !293, file: !2, line: 525, column: 3)
!297 = !DILocation(line: 525, column: 19, scope: !296)
!298 = !DILocation(line: 525, column: 17, scope: !296)
!299 = !DILocation(line: 525, column: 3, scope: !293)
!300 = !DILocation(line: 526, column: 28, scope: !296)
!301 = !DILocation(line: 526, column: 31, scope: !296)
!302 = !DILocation(line: 526, column: 36, scope: !296)
!303 = !DILocation(line: 526, column: 12, scope: !296)
!304 = !DILocation(line: 526, column: 11, scope: !296)
!305 = !DILocation(line: 526, column: 8, scope: !296)
!306 = !DILocation(line: 526, column: 4, scope: !296)
!307 = !DILocation(line: 525, column: 26, scope: !296)
!308 = !DILocation(line: 525, column: 3, scope: !296)
!309 = distinct !{!309, !299, !310}
!310 = !DILocation(line: 526, column: 48, scope: !293)
!311 = !DILocation(line: 528, column: 32, scope: !281)
!312 = !DILocation(line: 528, column: 3, scope: !281)
!313 = !DILocation(line: 529, column: 2, scope: !281)
!314 = !DILocalVariable(name: "c", scope: !315, file: !2, line: 530, type: !316)
!315 = distinct !DILexicalBlock(scope: !278, file: !2, line: 529, column: 9)
!316 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !317, size: 64)
!317 = !DICompositeType(tag: DW_TAG_structure_type, name: "libdeflate_compressor", file: !120, line: 38, flags: DIFlagFwdDecl)
!318 = !DILocation(line: 530, column: 33, scope: !315)
!319 = !DILocation(line: 532, column: 32, scope: !315)
!320 = !DILocation(line: 532, column: 7, scope: !315)
!321 = !DILocation(line: 532, column: 5, scope: !315)
!322 = !DILocation(line: 533, column: 7, scope: !323)
!323 = distinct !DILexicalBlock(scope: !315, file: !2, line: 533, column: 7)
!324 = !DILocation(line: 533, column: 9, scope: !323)
!325 = !DILocation(line: 533, column: 7, scope: !315)
!326 = !DILocation(line: 534, column: 4, scope: !323)
!327 = !DILocation(line: 536, column: 10, scope: !328)
!328 = distinct !DILexicalBlock(scope: !315, file: !2, line: 536, column: 3)
!329 = !DILocation(line: 536, column: 8, scope: !328)
!330 = !DILocation(line: 536, column: 15, scope: !331)
!331 = distinct !DILexicalBlock(scope: !328, file: !2, line: 536, column: 3)
!332 = !DILocation(line: 536, column: 19, scope: !331)
!333 = !DILocation(line: 536, column: 17, scope: !331)
!334 = !DILocation(line: 536, column: 3, scope: !328)
!335 = !DILocation(line: 537, column: 26, scope: !331)
!336 = !DILocation(line: 537, column: 29, scope: !331)
!337 = !DILocation(line: 537, column: 34, scope: !331)
!338 = !DILocation(line: 537, column: 12, scope: !331)
!339 = !DILocation(line: 537, column: 11, scope: !331)
!340 = !DILocation(line: 537, column: 8, scope: !331)
!341 = !DILocation(line: 537, column: 4, scope: !331)
!342 = !DILocation(line: 536, column: 26, scope: !331)
!343 = !DILocation(line: 536, column: 3, scope: !331)
!344 = distinct !{!344, !334, !345}
!345 = !DILocation(line: 537, column: 46, scope: !328)
!346 = !DILocation(line: 539, column: 30, scope: !315)
!347 = !DILocation(line: 539, column: 3, scope: !315)
!348 = !DILocation(line: 547, column: 6, scope: !349)
!349 = distinct !DILexicalBlock(scope: !147, file: !2, line: 547, column: 6)
!350 = !DILocation(line: 547, column: 10, scope: !349)
!351 = !DILocation(line: 547, column: 15, scope: !349)
!352 = !DILocation(line: 547, column: 18, scope: !349)
!353 = !DILocation(line: 547, column: 22, scope: !349)
!354 = !DILocation(line: 547, column: 6, scope: !147)
!355 = !DILocation(line: 548, column: 7, scope: !349)
!356 = !DILocation(line: 548, column: 3, scope: !349)
!357 = !DILocation(line: 550, column: 9, scope: !147)
!358 = !DILocation(line: 550, column: 2, scope: !147)
!359 = !DILocation(line: 551, column: 1, scope: !147)
!360 = distinct !DISubprogram(name: "is_gunzip", scope: !2, file: !2, line: 87, type: !361, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !116)
!361 = !DISubroutineType(types: !362)
!362 = !{!162}
!363 = !DILocation(line: 89, column: 15, scope: !364)
!364 = distinct !DILexicalBlock(scope: !360, file: !2, line: 89, column: 6)
!365 = !DILocation(line: 89, column: 6, scope: !364)
!366 = !DILocation(line: 89, column: 53, scope: !364)
!367 = !DILocation(line: 89, column: 6, scope: !360)
!368 = !DILocation(line: 90, column: 3, scope: !364)
!369 = !DILocation(line: 91, column: 15, scope: !370)
!370 = distinct !DILexicalBlock(scope: !360, file: !2, line: 91, column: 6)
!371 = !DILocation(line: 91, column: 6, scope: !370)
!372 = !DILocation(line: 91, column: 64, scope: !370)
!373 = !DILocation(line: 91, column: 6, scope: !360)
!374 = !DILocation(line: 92, column: 3, scope: !370)
!375 = !DILocation(line: 99, column: 2, scope: !360)
!376 = !DILocation(line: 100, column: 1, scope: !360)
!377 = distinct !DISubprogram(name: "show_usage", scope: !2, file: !2, line: 52, type: !378, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !116, retainedNodes: !153)
!378 = !DISubroutineType(types: !379)
!379 = !{null, !380}
!380 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !381, size: 64)
!381 = !DIDerivedType(tag: DW_TAG_typedef, name: "FILE", file: !382, line: 7, baseType: !383)
!382 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/types/FILE.h", directory: "", checksumkind: CSK_MD5, checksum: "571f9fb6223c42439075fdde11a0de5d")
!383 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_IO_FILE", file: !384, line: 49, size: 1728, elements: !385)
!384 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/types/struct_FILE.h", directory: "", checksumkind: CSK_MD5, checksum: "7a6d4a00a37ee6b9a40cd04bd01f5d00")
!385 = !{!386, !387, !388, !389, !390, !391, !392, !393, !394, !395, !396, !397, !398, !401, !403, !404, !405, !408, !410, !412, !416, !419, !421, !424, !427, !428, !429, !433, !434}
!386 = !DIDerivedType(tag: DW_TAG_member, name: "_flags", scope: !383, file: !384, line: 51, baseType: !150, size: 32)
!387 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_read_ptr", scope: !383, file: !384, line: 54, baseType: !152, size: 64, offset: 64)
!388 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_read_end", scope: !383, file: !384, line: 55, baseType: !152, size: 64, offset: 128)
!389 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_read_base", scope: !383, file: !384, line: 56, baseType: !152, size: 64, offset: 192)
!390 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_write_base", scope: !383, file: !384, line: 57, baseType: !152, size: 64, offset: 256)
!391 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_write_ptr", scope: !383, file: !384, line: 58, baseType: !152, size: 64, offset: 320)
!392 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_write_end", scope: !383, file: !384, line: 59, baseType: !152, size: 64, offset: 384)
!393 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_buf_base", scope: !383, file: !384, line: 60, baseType: !152, size: 64, offset: 448)
!394 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_buf_end", scope: !383, file: !384, line: 61, baseType: !152, size: 64, offset: 512)
!395 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_save_base", scope: !383, file: !384, line: 64, baseType: !152, size: 64, offset: 576)
!396 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_backup_base", scope: !383, file: !384, line: 65, baseType: !152, size: 64, offset: 640)
!397 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_save_end", scope: !383, file: !384, line: 66, baseType: !152, size: 64, offset: 704)
!398 = !DIDerivedType(tag: DW_TAG_member, name: "_markers", scope: !383, file: !384, line: 68, baseType: !399, size: 64, offset: 768)
!399 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !400, size: 64)
!400 = !DICompositeType(tag: DW_TAG_structure_type, name: "_IO_marker", file: !384, line: 36, flags: DIFlagFwdDecl)
!401 = !DIDerivedType(tag: DW_TAG_member, name: "_chain", scope: !383, file: !384, line: 70, baseType: !402, size: 64, offset: 832)
!402 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !383, size: 64)
!403 = !DIDerivedType(tag: DW_TAG_member, name: "_fileno", scope: !383, file: !384, line: 72, baseType: !150, size: 32, offset: 896)
!404 = !DIDerivedType(tag: DW_TAG_member, name: "_flags2", scope: !383, file: !384, line: 73, baseType: !150, size: 32, offset: 928)
!405 = !DIDerivedType(tag: DW_TAG_member, name: "_old_offset", scope: !383, file: !384, line: 74, baseType: !406, size: 64, offset: 960)
!406 = !DIDerivedType(tag: DW_TAG_typedef, name: "__off_t", file: !134, line: 152, baseType: !407)
!407 = !DIBasicType(name: "long", size: 64, encoding: DW_ATE_signed)
!408 = !DIDerivedType(tag: DW_TAG_member, name: "_cur_column", scope: !383, file: !384, line: 77, baseType: !409, size: 16, offset: 1024)
!409 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!410 = !DIDerivedType(tag: DW_TAG_member, name: "_vtable_offset", scope: !383, file: !384, line: 78, baseType: !411, size: 8, offset: 1040)
!411 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!412 = !DIDerivedType(tag: DW_TAG_member, name: "_shortbuf", scope: !383, file: !384, line: 79, baseType: !413, size: 8, offset: 1048)
!413 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 8, elements: !414)
!414 = !{!415}
!415 = !DISubrange(count: 1)
!416 = !DIDerivedType(tag: DW_TAG_member, name: "_lock", scope: !383, file: !384, line: 81, baseType: !417, size: 64, offset: 1088)
!417 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !418, size: 64)
!418 = !DIDerivedType(tag: DW_TAG_typedef, name: "_IO_lock_t", file: !384, line: 43, baseType: null)
!419 = !DIDerivedType(tag: DW_TAG_member, name: "_offset", scope: !383, file: !384, line: 89, baseType: !420, size: 64, offset: 1152)
!420 = !DIDerivedType(tag: DW_TAG_typedef, name: "__off64_t", file: !134, line: 153, baseType: !407)
!421 = !DIDerivedType(tag: DW_TAG_member, name: "_codecvt", scope: !383, file: !384, line: 91, baseType: !422, size: 64, offset: 1216)
!422 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !423, size: 64)
!423 = !DICompositeType(tag: DW_TAG_structure_type, name: "_IO_codecvt", file: !384, line: 37, flags: DIFlagFwdDecl)
!424 = !DIDerivedType(tag: DW_TAG_member, name: "_wide_data", scope: !383, file: !384, line: 92, baseType: !425, size: 64, offset: 1280)
!425 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !426, size: 64)
!426 = !DICompositeType(tag: DW_TAG_structure_type, name: "_IO_wide_data", file: !384, line: 38, flags: DIFlagFwdDecl)
!427 = !DIDerivedType(tag: DW_TAG_member, name: "_freeres_list", scope: !383, file: !384, line: 93, baseType: !402, size: 64, offset: 1344)
!428 = !DIDerivedType(tag: DW_TAG_member, name: "_freeres_buf", scope: !383, file: !384, line: 94, baseType: !128, size: 64, offset: 1408)
!429 = !DIDerivedType(tag: DW_TAG_member, name: "__pad5", scope: !383, file: !384, line: 95, baseType: !430, size: 64, offset: 1472)
!430 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !431, line: 18, baseType: !432)
!431 = !DIFile(filename: "/usr/lib/llvm-18/lib/clang/18/include/__stddef_size_t.h", directory: "", checksumkind: CSK_MD5, checksum: "2c44e821a2b1951cde2eb0fb2e656867")
!432 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!433 = !DIDerivedType(tag: DW_TAG_member, name: "_mode", scope: !383, file: !384, line: 96, baseType: !150, size: 32, offset: 1536)
!434 = !DIDerivedType(tag: DW_TAG_member, name: "_unused2", scope: !383, file: !384, line: 98, baseType: !435, size: 160, offset: 1568)
!435 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 160, elements: !436)
!436 = !{!437}
!437 = !DISubrange(count: 20)
!438 = !DILocalVariable(name: "fp", arg: 1, scope: !377, file: !2, line: 52, type: !380)
!439 = !DILocation(line: 52, column: 18, scope: !377)
!440 = !DILocation(line: 54, column: 10, scope: !377)
!441 = !DILocation(line: 69, column: 2, scope: !377)
!442 = !DILocation(line: 54, column: 2, scope: !377)
!443 = !DILocation(line: 70, column: 1, scope: !377)
!444 = distinct !DISubprogram(name: "show_version", scope: !2, file: !2, line: 73, type: !445, scopeLine: 74, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !116)
!445 = !DISubroutineType(types: !446)
!446 = !{null}
!447 = !DILocation(line: 75, column: 2, scope: !444)
!448 = !DILocation(line: 83, column: 1, scope: !444)
!449 = distinct !DISubprogram(name: "decompress_file", scope: !2, file: !2, line: 295, type: !450, scopeLine: 297, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !116, retainedNodes: !153)
!450 = !DISubroutineType(types: !451)
!451 = !{!150, !282, !139, !452}
!452 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !453, size: 64)
!453 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !159)
!454 = !DILocalVariable(name: "decompressor", arg: 1, scope: !449, file: !2, line: 295, type: !282)
!455 = !DILocation(line: 295, column: 49, scope: !449)
!456 = !DILocalVariable(name: "path", arg: 2, scope: !449, file: !2, line: 295, type: !139)
!457 = !DILocation(line: 295, column: 76, scope: !449)
!458 = !DILocalVariable(name: "options", arg: 3, scope: !449, file: !2, line: 296, type: !452)
!459 = !DILocation(line: 296, column: 25, scope: !449)
!460 = !DILocalVariable(name: "newpath", scope: !449, file: !2, line: 298, type: !152)
!461 = !DILocation(line: 298, column: 9, scope: !449)
!462 = !DILocalVariable(name: "in", scope: !449, file: !2, line: 299, type: !463)
!463 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "file_stream", file: !464, line: 129, size: 384, elements: !465)
!464 = !DIFile(filename: "programs/prog_util.h", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-7c9oevsa/src", checksumkind: CSK_MD5, checksum: "00fc3d0a8fe68be0a392f14ee7084eb0")
!465 = !{!466, !467, !468, !469, !470, !471}
!466 = !DIDerivedType(tag: DW_TAG_member, name: "fd", scope: !463, file: !464, line: 130, baseType: !150, size: 32)
!467 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !463, file: !464, line: 131, baseType: !152, size: 64, offset: 64)
!468 = !DIDerivedType(tag: DW_TAG_member, name: "is_standard_stream", scope: !463, file: !464, line: 132, baseType: !162, size: 8, offset: 128)
!469 = !DIDerivedType(tag: DW_TAG_member, name: "mmap_token", scope: !463, file: !464, line: 133, baseType: !128, size: 64, offset: 192)
!470 = !DIDerivedType(tag: DW_TAG_member, name: "mmap_mem", scope: !463, file: !464, line: 134, baseType: !128, size: 64, offset: 256)
!471 = !DIDerivedType(tag: DW_TAG_member, name: "mmap_size", scope: !463, file: !464, line: 135, baseType: !430, size: 64, offset: 320)
!472 = !DILocation(line: 299, column: 21, scope: !449)
!473 = !DILocalVariable(name: "out", scope: !449, file: !2, line: 300, type: !463)
!474 = !DILocation(line: 300, column: 21, scope: !449)
!475 = !DILocalVariable(name: "stbuf", scope: !449, file: !2, line: 301, type: !476)
!476 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "stat", file: !477, line: 26, size: 1152, elements: !478)
!477 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/struct_stat.h", directory: "", checksumkind: CSK_MD5, checksum: "59591d2af474d06a64835bfc23e4bb5d")
!478 = !{!479, !481, !483, !485, !487, !489, !491, !492, !493, !494, !496, !498, !506, !507, !508}
!479 = !DIDerivedType(tag: DW_TAG_member, name: "st_dev", scope: !476, file: !477, line: 31, baseType: !480, size: 64)
!480 = !DIDerivedType(tag: DW_TAG_typedef, name: "__dev_t", file: !134, line: 145, baseType: !432)
!481 = !DIDerivedType(tag: DW_TAG_member, name: "st_ino", scope: !476, file: !477, line: 36, baseType: !482, size: 64, offset: 64)
!482 = !DIDerivedType(tag: DW_TAG_typedef, name: "__ino_t", file: !134, line: 148, baseType: !432)
!483 = !DIDerivedType(tag: DW_TAG_member, name: "st_nlink", scope: !476, file: !477, line: 44, baseType: !484, size: 64, offset: 128)
!484 = !DIDerivedType(tag: DW_TAG_typedef, name: "__nlink_t", file: !134, line: 151, baseType: !432)
!485 = !DIDerivedType(tag: DW_TAG_member, name: "st_mode", scope: !476, file: !477, line: 45, baseType: !486, size: 32, offset: 192)
!486 = !DIDerivedType(tag: DW_TAG_typedef, name: "__mode_t", file: !134, line: 150, baseType: !121)
!487 = !DIDerivedType(tag: DW_TAG_member, name: "st_uid", scope: !476, file: !477, line: 47, baseType: !488, size: 32, offset: 224)
!488 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uid_t", file: !134, line: 146, baseType: !121)
!489 = !DIDerivedType(tag: DW_TAG_member, name: "st_gid", scope: !476, file: !477, line: 48, baseType: !490, size: 32, offset: 256)
!490 = !DIDerivedType(tag: DW_TAG_typedef, name: "__gid_t", file: !134, line: 147, baseType: !121)
!491 = !DIDerivedType(tag: DW_TAG_member, name: "__pad0", scope: !476, file: !477, line: 50, baseType: !150, size: 32, offset: 288)
!492 = !DIDerivedType(tag: DW_TAG_member, name: "st_rdev", scope: !476, file: !477, line: 52, baseType: !480, size: 64, offset: 320)
!493 = !DIDerivedType(tag: DW_TAG_member, name: "st_size", scope: !476, file: !477, line: 57, baseType: !406, size: 64, offset: 384)
!494 = !DIDerivedType(tag: DW_TAG_member, name: "st_blksize", scope: !476, file: !477, line: 61, baseType: !495, size: 64, offset: 448)
!495 = !DIDerivedType(tag: DW_TAG_typedef, name: "__blksize_t", file: !134, line: 175, baseType: !407)
!496 = !DIDerivedType(tag: DW_TAG_member, name: "st_blocks", scope: !476, file: !477, line: 63, baseType: !497, size: 64, offset: 512)
!497 = !DIDerivedType(tag: DW_TAG_typedef, name: "__blkcnt_t", file: !134, line: 180, baseType: !407)
!498 = !DIDerivedType(tag: DW_TAG_member, name: "st_atim", scope: !476, file: !477, line: 74, baseType: !499, size: 128, offset: 576)
!499 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "timespec", file: !500, line: 11, size: 128, elements: !501)
!500 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/types/struct_timespec.h", directory: "", checksumkind: CSK_MD5, checksum: "55dc154df3f21a5aa944dcafba9b43f6")
!501 = !{!502, !504}
!502 = !DIDerivedType(tag: DW_TAG_member, name: "tv_sec", scope: !499, file: !500, line: 16, baseType: !503, size: 64)
!503 = !DIDerivedType(tag: DW_TAG_typedef, name: "__time_t", file: !134, line: 160, baseType: !407)
!504 = !DIDerivedType(tag: DW_TAG_member, name: "tv_nsec", scope: !499, file: !500, line: 21, baseType: !505, size: 64, offset: 64)
!505 = !DIDerivedType(tag: DW_TAG_typedef, name: "__syscall_slong_t", file: !134, line: 197, baseType: !407)
!506 = !DIDerivedType(tag: DW_TAG_member, name: "st_mtim", scope: !476, file: !477, line: 75, baseType: !499, size: 128, offset: 704)
!507 = !DIDerivedType(tag: DW_TAG_member, name: "st_ctim", scope: !476, file: !477, line: 76, baseType: !499, size: 128, offset: 832)
!508 = !DIDerivedType(tag: DW_TAG_member, name: "__glibc_reserved", scope: !476, file: !477, line: 89, baseType: !509, size: 192, offset: 960)
!509 = !DICompositeType(tag: DW_TAG_array_type, baseType: !505, size: 192, elements: !5)
!510 = !DILocation(line: 301, column: 14, scope: !449)
!511 = !DILocalVariable(name: "ret", scope: !449, file: !2, line: 302, type: !150)
!512 = !DILocation(line: 302, column: 6, scope: !449)
!513 = !DILocalVariable(name: "ret2", scope: !449, file: !2, line: 303, type: !150)
!514 = !DILocation(line: 303, column: 6, scope: !449)
!515 = !DILocation(line: 305, column: 6, scope: !516)
!516 = distinct !DILexicalBlock(scope: !449, file: !2, line: 305, column: 6)
!517 = !DILocation(line: 305, column: 11, scope: !516)
!518 = !DILocation(line: 305, column: 19, scope: !516)
!519 = !DILocation(line: 305, column: 23, scope: !516)
!520 = !DILocation(line: 305, column: 32, scope: !516)
!521 = !DILocation(line: 305, column: 6, scope: !449)
!522 = !DILocalVariable(name: "suffix", scope: !523, file: !2, line: 306, type: !139)
!523 = distinct !DILexicalBlock(scope: !516, file: !2, line: 305, column: 43)
!524 = !DILocation(line: 306, column: 16, scope: !523)
!525 = !DILocation(line: 306, column: 36, scope: !523)
!526 = !DILocation(line: 306, column: 42, scope: !523)
!527 = !DILocation(line: 306, column: 51, scope: !523)
!528 = !DILocation(line: 306, column: 25, scope: !523)
!529 = !DILocation(line: 307, column: 7, scope: !530)
!530 = distinct !DILexicalBlock(scope: !523, file: !2, line: 307, column: 7)
!531 = !DILocation(line: 307, column: 14, scope: !530)
!532 = !DILocation(line: 307, column: 7, scope: !523)
!533 = !DILocation(line: 309, column: 20, scope: !534)
!534 = distinct !DILexicalBlock(scope: !530, file: !2, line: 307, column: 23)
!535 = !DILocation(line: 309, column: 26, scope: !534)
!536 = !DILocation(line: 309, column: 35, scope: !534)
!537 = !DILocation(line: 308, column: 4, scope: !534)
!538 = !DILocation(line: 310, column: 8, scope: !534)
!539 = !DILocation(line: 311, column: 4, scope: !534)
!540 = !DILocation(line: 313, column: 22, scope: !523)
!541 = !DILocation(line: 313, column: 31, scope: !523)
!542 = !DILocation(line: 313, column: 29, scope: !523)
!543 = !DILocation(line: 313, column: 36, scope: !523)
!544 = !DILocation(line: 313, column: 41, scope: !523)
!545 = !DILocation(line: 313, column: 13, scope: !523)
!546 = !DILocation(line: 313, column: 11, scope: !523)
!547 = !DILocation(line: 314, column: 11, scope: !523)
!548 = !DILocation(line: 314, column: 20, scope: !523)
!549 = !DILocation(line: 314, column: 26, scope: !523)
!550 = !DILocation(line: 314, column: 35, scope: !523)
!551 = !DILocation(line: 314, column: 33, scope: !523)
!552 = !DILocation(line: 314, column: 3, scope: !523)
!553 = !DILocation(line: 315, column: 3, scope: !523)
!554 = !DILocation(line: 315, column: 11, scope: !523)
!555 = !DILocation(line: 315, column: 20, scope: !523)
!556 = !DILocation(line: 315, column: 18, scope: !523)
!557 = !DILocation(line: 315, column: 26, scope: !523)
!558 = !DILocation(line: 316, column: 2, scope: !523)
!559 = !DILocation(line: 318, column: 23, scope: !449)
!560 = !DILocation(line: 318, column: 8, scope: !449)
!561 = !DILocation(line: 318, column: 6, scope: !449)
!562 = !DILocation(line: 319, column: 6, scope: !563)
!563 = distinct !DILexicalBlock(scope: !449, file: !2, line: 319, column: 6)
!564 = !DILocation(line: 319, column: 10, scope: !563)
!565 = !DILocation(line: 319, column: 6, scope: !449)
!566 = !DILocation(line: 320, column: 3, scope: !563)
!567 = !DILocation(line: 322, column: 7, scope: !568)
!568 = distinct !DILexicalBlock(scope: !449, file: !2, line: 322, column: 6)
!569 = !DILocation(line: 322, column: 16, scope: !568)
!570 = !DILocation(line: 322, column: 22, scope: !568)
!571 = !DILocation(line: 322, column: 35, scope: !568)
!572 = !DILocation(line: 322, column: 25, scope: !568)
!573 = !DILocation(line: 322, column: 6, scope: !449)
!574 = !DILocation(line: 323, column: 3, scope: !575)
!575 = distinct !DILexicalBlock(scope: !568, file: !2, line: 322, column: 40)
!576 = !DILocation(line: 325, column: 7, scope: !575)
!577 = !DILocation(line: 326, column: 3, scope: !575)
!578 = !DILocation(line: 329, column: 31, scope: !449)
!579 = !DILocation(line: 329, column: 40, scope: !449)
!580 = !DILocation(line: 329, column: 46, scope: !449)
!581 = !DILocation(line: 329, column: 49, scope: !449)
!582 = !DILocation(line: 329, column: 58, scope: !449)
!583 = !DILocation(line: 329, column: 63, scope: !449)
!584 = !DILocation(line: 330, column: 4, scope: !449)
!585 = !DILocation(line: 330, column: 9, scope: !449)
!586 = !DILocation(line: 330, column: 17, scope: !449)
!587 = !DILocation(line: 330, column: 20, scope: !449)
!588 = !DILocation(line: 330, column: 28, scope: !449)
!589 = !DILocation(line: 329, column: 8, scope: !449)
!590 = !DILocation(line: 329, column: 6, scope: !449)
!591 = !DILocation(line: 331, column: 6, scope: !592)
!592 = distinct !DILexicalBlock(scope: !449, file: !2, line: 331, column: 6)
!593 = !DILocation(line: 331, column: 10, scope: !592)
!594 = !DILocation(line: 331, column: 6, scope: !449)
!595 = !DILocation(line: 332, column: 3, scope: !592)
!596 = !DILocation(line: 334, column: 24, scope: !449)
!597 = !DILocation(line: 334, column: 33, scope: !449)
!598 = !DILocation(line: 334, column: 42, scope: !449)
!599 = !DILocation(line: 334, column: 8, scope: !449)
!600 = !DILocation(line: 334, column: 6, scope: !449)
!601 = !DILocation(line: 335, column: 6, scope: !602)
!602 = distinct !DILexicalBlock(scope: !449, file: !2, line: 335, column: 6)
!603 = !DILocation(line: 335, column: 10, scope: !602)
!604 = !DILocation(line: 335, column: 6, scope: !449)
!605 = !DILocation(line: 336, column: 3, scope: !602)
!606 = !DILocation(line: 338, column: 37, scope: !449)
!607 = !DILocation(line: 338, column: 8, scope: !449)
!608 = !DILocation(line: 338, column: 6, scope: !449)
!609 = !DILocation(line: 339, column: 6, scope: !610)
!610 = distinct !DILexicalBlock(scope: !449, file: !2, line: 339, column: 6)
!611 = !DILocation(line: 339, column: 10, scope: !610)
!612 = !DILocation(line: 339, column: 6, scope: !449)
!613 = !DILocation(line: 340, column: 3, scope: !610)
!614 = !DILocation(line: 342, column: 22, scope: !449)
!615 = !DILocation(line: 342, column: 8, scope: !449)
!616 = !DILocation(line: 342, column: 6, scope: !449)
!617 = !DILocation(line: 343, column: 6, scope: !618)
!618 = distinct !DILexicalBlock(scope: !449, file: !2, line: 343, column: 6)
!619 = !DILocation(line: 343, column: 10, scope: !618)
!620 = !DILocation(line: 343, column: 6, scope: !449)
!621 = !DILocation(line: 344, column: 3, scope: !618)
!622 = !DILocation(line: 346, column: 6, scope: !623)
!623 = distinct !DILexicalBlock(scope: !449, file: !2, line: 346, column: 6)
!624 = !DILocation(line: 346, column: 11, scope: !623)
!625 = !DILocation(line: 346, column: 19, scope: !623)
!626 = !DILocation(line: 346, column: 22, scope: !623)
!627 = !DILocation(line: 346, column: 30, scope: !623)
!628 = !DILocation(line: 346, column: 6, scope: !449)
!629 = !DILocation(line: 347, column: 26, scope: !623)
!630 = !DILocation(line: 347, column: 3, scope: !623)
!631 = !DILocation(line: 348, column: 6, scope: !449)
!632 = !DILocation(line: 348, column: 2, scope: !449)
!633 = !DILabel(scope: !449, name: "out_close_out", file: !2, line: 349)
!634 = !DILocation(line: 349, column: 1, scope: !449)
!635 = !DILocation(line: 350, column: 9, scope: !449)
!636 = !DILocation(line: 350, column: 7, scope: !449)
!637 = !DILocation(line: 351, column: 6, scope: !638)
!638 = distinct !DILexicalBlock(scope: !449, file: !2, line: 351, column: 6)
!639 = !DILocation(line: 351, column: 10, scope: !638)
!640 = !DILocation(line: 351, column: 6, scope: !449)
!641 = !DILocation(line: 352, column: 9, scope: !638)
!642 = !DILocation(line: 352, column: 7, scope: !638)
!643 = !DILocation(line: 352, column: 3, scope: !638)
!644 = !DILocation(line: 353, column: 6, scope: !645)
!645 = distinct !DILexicalBlock(scope: !449, file: !2, line: 353, column: 6)
!646 = !DILocation(line: 353, column: 10, scope: !645)
!647 = !DILocation(line: 353, column: 15, scope: !645)
!648 = !DILocation(line: 353, column: 18, scope: !645)
!649 = !DILocation(line: 353, column: 26, scope: !645)
!650 = !DILocation(line: 353, column: 6, scope: !449)
!651 = !DILocation(line: 354, column: 11, scope: !645)
!652 = !DILocation(line: 354, column: 3, scope: !645)
!653 = !DILocation(line: 353, column: 29, scope: !645)
!654 = !DILabel(scope: !449, name: "out_close_in", file: !2, line: 355)
!655 = !DILocation(line: 355, column: 1, scope: !449)
!656 = !DILocation(line: 356, column: 2, scope: !449)
!657 = !DILocation(line: 357, column: 6, scope: !658)
!658 = distinct !DILexicalBlock(scope: !449, file: !2, line: 357, column: 6)
!659 = !DILocation(line: 357, column: 10, scope: !658)
!660 = !DILocation(line: 357, column: 15, scope: !658)
!661 = !DILocation(line: 357, column: 18, scope: !658)
!662 = !DILocation(line: 357, column: 23, scope: !658)
!663 = !DILocation(line: 357, column: 31, scope: !658)
!664 = !DILocation(line: 357, column: 34, scope: !658)
!665 = !DILocation(line: 357, column: 42, scope: !658)
!666 = !DILocation(line: 357, column: 50, scope: !658)
!667 = !DILocation(line: 357, column: 54, scope: !658)
!668 = !DILocation(line: 357, column: 63, scope: !658)
!669 = !DILocation(line: 357, column: 6, scope: !449)
!670 = !DILocation(line: 358, column: 11, scope: !658)
!671 = !DILocation(line: 358, column: 3, scope: !658)
!672 = !DILabel(scope: !449, name: "out_free_newpath", file: !2, line: 359)
!673 = !DILocation(line: 359, column: 1, scope: !449)
!674 = !DILocation(line: 360, column: 7, scope: !449)
!675 = !DILocation(line: 360, column: 2, scope: !449)
!676 = !DILabel(scope: !449, name: "out", file: !2, line: 361)
!677 = !DILocation(line: 361, column: 1, scope: !449)
!678 = !DILocation(line: 362, column: 9, scope: !449)
!679 = !DILocation(line: 362, column: 2, scope: !449)
!680 = distinct !DISubprogram(name: "compress_file", scope: !2, file: !2, line: 366, type: !681, scopeLine: 368, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !116, retainedNodes: !153)
!681 = !DISubroutineType(types: !682)
!682 = !{!150, !316, !139, !452}
!683 = !DILocalVariable(name: "compressor", arg: 1, scope: !680, file: !2, line: 366, type: !316)
!684 = !DILocation(line: 366, column: 45, scope: !680)
!685 = !DILocalVariable(name: "path", arg: 2, scope: !680, file: !2, line: 366, type: !139)
!686 = !DILocation(line: 366, column: 70, scope: !680)
!687 = !DILocalVariable(name: "options", arg: 3, scope: !680, file: !2, line: 367, type: !452)
!688 = !DILocation(line: 367, column: 30, scope: !680)
!689 = !DILocalVariable(name: "newpath", scope: !680, file: !2, line: 369, type: !152)
!690 = !DILocation(line: 369, column: 9, scope: !680)
!691 = !DILocalVariable(name: "in", scope: !680, file: !2, line: 370, type: !463)
!692 = !DILocation(line: 370, column: 21, scope: !680)
!693 = !DILocalVariable(name: "out", scope: !680, file: !2, line: 371, type: !463)
!694 = !DILocation(line: 371, column: 21, scope: !680)
!695 = !DILocalVariable(name: "stbuf", scope: !680, file: !2, line: 372, type: !476)
!696 = !DILocation(line: 372, column: 14, scope: !680)
!697 = !DILocalVariable(name: "ret", scope: !680, file: !2, line: 373, type: !150)
!698 = !DILocation(line: 373, column: 6, scope: !680)
!699 = !DILocalVariable(name: "ret2", scope: !680, file: !2, line: 374, type: !150)
!700 = !DILocation(line: 374, column: 6, scope: !680)
!701 = !DILocation(line: 376, column: 6, scope: !702)
!702 = distinct !DILexicalBlock(scope: !680, file: !2, line: 376, column: 6)
!703 = !DILocation(line: 376, column: 11, scope: !702)
!704 = !DILocation(line: 376, column: 19, scope: !702)
!705 = !DILocation(line: 376, column: 23, scope: !702)
!706 = !DILocation(line: 376, column: 32, scope: !702)
!707 = !DILocation(line: 376, column: 6, scope: !680)
!708 = !DILocalVariable(name: "path_nchars", scope: !709, file: !2, line: 377, type: !430)
!709 = distinct !DILexicalBlock(scope: !702, file: !2, line: 376, column: 43)
!710 = !DILocation(line: 377, column: 10, scope: !709)
!711 = !DILocalVariable(name: "suffix_nchars", scope: !709, file: !2, line: 377, type: !430)
!712 = !DILocation(line: 377, column: 23, scope: !709)
!713 = !DILocation(line: 379, column: 8, scope: !714)
!714 = distinct !DILexicalBlock(scope: !709, file: !2, line: 379, column: 7)
!715 = !DILocation(line: 379, column: 17, scope: !714)
!716 = !DILocation(line: 379, column: 23, scope: !714)
!717 = !DILocation(line: 379, column: 37, scope: !714)
!718 = !DILocation(line: 379, column: 43, scope: !714)
!719 = !DILocation(line: 379, column: 52, scope: !714)
!720 = !DILocation(line: 379, column: 26, scope: !714)
!721 = !DILocation(line: 379, column: 7, scope: !709)
!722 = !DILocation(line: 381, column: 8, scope: !723)
!723 = distinct !DILexicalBlock(scope: !714, file: !2, line: 379, column: 61)
!724 = !DILocation(line: 381, column: 14, scope: !723)
!725 = !DILocation(line: 381, column: 23, scope: !723)
!726 = !DILocation(line: 380, column: 4, scope: !723)
!727 = !DILocation(line: 382, column: 8, scope: !723)
!728 = !DILocation(line: 383, column: 4, scope: !723)
!729 = !DILocation(line: 385, column: 25, scope: !709)
!730 = !DILocation(line: 385, column: 17, scope: !709)
!731 = !DILocation(line: 385, column: 15, scope: !709)
!732 = !DILocation(line: 386, column: 27, scope: !709)
!733 = !DILocation(line: 386, column: 36, scope: !709)
!734 = !DILocation(line: 386, column: 19, scope: !709)
!735 = !DILocation(line: 386, column: 17, scope: !709)
!736 = !DILocation(line: 387, column: 22, scope: !709)
!737 = !DILocation(line: 387, column: 34, scope: !709)
!738 = !DILocation(line: 387, column: 40, scope: !709)
!739 = !DILocation(line: 387, column: 38, scope: !709)
!740 = !DILocation(line: 387, column: 54, scope: !709)
!741 = !DILocation(line: 387, column: 59, scope: !709)
!742 = !DILocation(line: 387, column: 13, scope: !709)
!743 = !DILocation(line: 387, column: 11, scope: !709)
!744 = !DILocation(line: 389, column: 11, scope: !709)
!745 = !DILocation(line: 389, column: 20, scope: !709)
!746 = !DILocation(line: 389, column: 26, scope: !709)
!747 = !DILocation(line: 389, column: 3, scope: !709)
!748 = !DILocation(line: 390, column: 3, scope: !709)
!749 = !DILocation(line: 390, column: 11, scope: !709)
!750 = !DILocation(line: 390, column: 24, scope: !709)
!751 = !DILocation(line: 391, column: 12, scope: !709)
!752 = !DILocation(line: 391, column: 20, scope: !709)
!753 = !DILocation(line: 391, column: 32, scope: !709)
!754 = !DILocation(line: 391, column: 38, scope: !709)
!755 = !DILocation(line: 391, column: 47, scope: !709)
!756 = !DILocation(line: 392, column: 4, scope: !709)
!757 = !DILocation(line: 392, column: 18, scope: !709)
!758 = !DILocation(line: 391, column: 3, scope: !709)
!759 = !DILocation(line: 393, column: 2, scope: !709)
!760 = !DILocation(line: 395, column: 23, scope: !680)
!761 = !DILocation(line: 395, column: 8, scope: !680)
!762 = !DILocation(line: 395, column: 6, scope: !680)
!763 = !DILocation(line: 396, column: 6, scope: !764)
!764 = distinct !DILexicalBlock(scope: !680, file: !2, line: 396, column: 6)
!765 = !DILocation(line: 396, column: 10, scope: !764)
!766 = !DILocation(line: 396, column: 6, scope: !680)
!767 = !DILocation(line: 397, column: 3, scope: !764)
!768 = !DILocation(line: 399, column: 31, scope: !680)
!769 = !DILocation(line: 399, column: 40, scope: !680)
!770 = !DILocation(line: 399, column: 46, scope: !680)
!771 = !DILocation(line: 399, column: 49, scope: !680)
!772 = !DILocation(line: 399, column: 58, scope: !680)
!773 = !DILocation(line: 399, column: 63, scope: !680)
!774 = !DILocation(line: 400, column: 4, scope: !680)
!775 = !DILocation(line: 400, column: 9, scope: !680)
!776 = !DILocation(line: 400, column: 17, scope: !680)
!777 = !DILocation(line: 400, column: 20, scope: !680)
!778 = !DILocation(line: 400, column: 28, scope: !680)
!779 = !DILocation(line: 399, column: 8, scope: !680)
!780 = !DILocation(line: 399, column: 6, scope: !680)
!781 = !DILocation(line: 401, column: 6, scope: !782)
!782 = distinct !DILexicalBlock(scope: !680, file: !2, line: 401, column: 6)
!783 = !DILocation(line: 401, column: 10, scope: !782)
!784 = !DILocation(line: 401, column: 6, scope: !680)
!785 = !DILocation(line: 402, column: 3, scope: !782)
!786 = !DILocation(line: 404, column: 24, scope: !680)
!787 = !DILocation(line: 404, column: 33, scope: !680)
!788 = !DILocation(line: 404, column: 42, scope: !680)
!789 = !DILocation(line: 404, column: 8, scope: !680)
!790 = !DILocation(line: 404, column: 6, scope: !680)
!791 = !DILocation(line: 405, column: 6, scope: !792)
!792 = distinct !DILexicalBlock(scope: !680, file: !2, line: 405, column: 6)
!793 = !DILocation(line: 405, column: 10, scope: !792)
!794 = !DILocation(line: 405, column: 6, scope: !680)
!795 = !DILocation(line: 406, column: 3, scope: !792)
!796 = !DILocation(line: 408, column: 7, scope: !797)
!797 = distinct !DILexicalBlock(scope: !680, file: !2, line: 408, column: 6)
!798 = !DILocation(line: 408, column: 16, scope: !797)
!799 = !DILocation(line: 408, column: 22, scope: !797)
!800 = !DILocation(line: 408, column: 36, scope: !797)
!801 = !DILocation(line: 408, column: 25, scope: !797)
!802 = !DILocation(line: 408, column: 6, scope: !680)
!803 = !DILocation(line: 409, column: 3, scope: !804)
!804 = distinct !DILexicalBlock(scope: !797, file: !2, line: 408, column: 41)
!805 = !DILocation(line: 411, column: 7, scope: !804)
!806 = !DILocation(line: 412, column: 3, scope: !804)
!807 = !DILocation(line: 415, column: 37, scope: !680)
!808 = !DILocation(line: 415, column: 8, scope: !680)
!809 = !DILocation(line: 415, column: 6, scope: !680)
!810 = !DILocation(line: 416, column: 6, scope: !811)
!811 = distinct !DILexicalBlock(scope: !680, file: !2, line: 416, column: 6)
!812 = !DILocation(line: 416, column: 6, scope: !680)
!813 = !DILocation(line: 417, column: 3, scope: !811)
!814 = !DILocation(line: 419, column: 20, scope: !680)
!815 = !DILocation(line: 419, column: 8, scope: !680)
!816 = !DILocation(line: 419, column: 6, scope: !680)
!817 = !DILocation(line: 420, column: 6, scope: !818)
!818 = distinct !DILexicalBlock(scope: !680, file: !2, line: 420, column: 6)
!819 = !DILocation(line: 420, column: 10, scope: !818)
!820 = !DILocation(line: 420, column: 6, scope: !680)
!821 = !DILocation(line: 421, column: 3, scope: !818)
!822 = !DILocation(line: 423, column: 6, scope: !823)
!823 = distinct !DILexicalBlock(scope: !680, file: !2, line: 423, column: 6)
!824 = !DILocation(line: 423, column: 11, scope: !823)
!825 = !DILocation(line: 423, column: 19, scope: !823)
!826 = !DILocation(line: 423, column: 22, scope: !823)
!827 = !DILocation(line: 423, column: 30, scope: !823)
!828 = !DILocation(line: 423, column: 6, scope: !680)
!829 = !DILocation(line: 424, column: 26, scope: !823)
!830 = !DILocation(line: 424, column: 3, scope: !823)
!831 = !DILocation(line: 425, column: 6, scope: !680)
!832 = !DILocation(line: 425, column: 2, scope: !680)
!833 = !DILabel(scope: !680, name: "out_close_out", file: !2, line: 426)
!834 = !DILocation(line: 426, column: 1, scope: !680)
!835 = !DILocation(line: 427, column: 9, scope: !680)
!836 = !DILocation(line: 427, column: 7, scope: !680)
!837 = !DILocation(line: 428, column: 6, scope: !838)
!838 = distinct !DILexicalBlock(scope: !680, file: !2, line: 428, column: 6)
!839 = !DILocation(line: 428, column: 10, scope: !838)
!840 = !DILocation(line: 428, column: 6, scope: !680)
!841 = !DILocation(line: 429, column: 9, scope: !838)
!842 = !DILocation(line: 429, column: 7, scope: !838)
!843 = !DILocation(line: 429, column: 3, scope: !838)
!844 = !DILocation(line: 430, column: 6, scope: !845)
!845 = distinct !DILexicalBlock(scope: !680, file: !2, line: 430, column: 6)
!846 = !DILocation(line: 430, column: 10, scope: !845)
!847 = !DILocation(line: 430, column: 15, scope: !845)
!848 = !DILocation(line: 430, column: 18, scope: !845)
!849 = !DILocation(line: 430, column: 26, scope: !845)
!850 = !DILocation(line: 430, column: 6, scope: !680)
!851 = !DILocation(line: 431, column: 11, scope: !845)
!852 = !DILocation(line: 431, column: 3, scope: !845)
!853 = !DILocation(line: 430, column: 29, scope: !845)
!854 = !DILabel(scope: !680, name: "out_close_in", file: !2, line: 432)
!855 = !DILocation(line: 432, column: 1, scope: !680)
!856 = !DILocation(line: 433, column: 2, scope: !680)
!857 = !DILocation(line: 434, column: 6, scope: !858)
!858 = distinct !DILexicalBlock(scope: !680, file: !2, line: 434, column: 6)
!859 = !DILocation(line: 434, column: 10, scope: !858)
!860 = !DILocation(line: 434, column: 15, scope: !858)
!861 = !DILocation(line: 434, column: 18, scope: !858)
!862 = !DILocation(line: 434, column: 23, scope: !858)
!863 = !DILocation(line: 434, column: 31, scope: !858)
!864 = !DILocation(line: 434, column: 34, scope: !858)
!865 = !DILocation(line: 434, column: 42, scope: !858)
!866 = !DILocation(line: 434, column: 50, scope: !858)
!867 = !DILocation(line: 434, column: 54, scope: !858)
!868 = !DILocation(line: 434, column: 63, scope: !858)
!869 = !DILocation(line: 434, column: 6, scope: !680)
!870 = !DILocation(line: 435, column: 11, scope: !858)
!871 = !DILocation(line: 435, column: 3, scope: !858)
!872 = !DILabel(scope: !680, name: "out_free_newpath", file: !2, line: 436)
!873 = !DILocation(line: 436, column: 1, scope: !680)
!874 = !DILocation(line: 437, column: 7, scope: !680)
!875 = !DILocation(line: 437, column: 2, scope: !680)
!876 = !DILabel(scope: !680, name: "out", file: !2, line: 438)
!877 = !DILocation(line: 438, column: 1, scope: !680)
!878 = !DILocation(line: 439, column: 9, scope: !680)
!879 = !DILocation(line: 439, column: 2, scope: !680)
!880 = distinct !DISubprogram(name: "get_suffix", scope: !2, file: !2, line: 103, type: !881, scopeLine: 104, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !116, retainedNodes: !153)
!881 = !DISubroutineType(types: !882)
!882 = !{!139, !139, !139}
!883 = !DILocalVariable(name: "path", arg: 1, scope: !880, file: !2, line: 103, type: !139)
!884 = !DILocation(line: 103, column: 25, scope: !880)
!885 = !DILocalVariable(name: "suffix", arg: 2, scope: !880, file: !2, line: 103, type: !139)
!886 = !DILocation(line: 103, column: 44, scope: !880)
!887 = !DILocalVariable(name: "dot", scope: !880, file: !2, line: 105, type: !139)
!888 = !DILocation(line: 105, column: 15, scope: !880)
!889 = !DILocation(line: 105, column: 43, scope: !880)
!890 = !DILocation(line: 105, column: 30, scope: !880)
!891 = !DILocation(line: 105, column: 21, scope: !880)
!892 = !DILocation(line: 107, column: 6, scope: !893)
!893 = distinct !DILexicalBlock(scope: !880, file: !2, line: 107, column: 6)
!894 = !DILocation(line: 107, column: 10, scope: !893)
!895 = !DILocation(line: 107, column: 18, scope: !893)
!896 = !DILocation(line: 107, column: 30, scope: !893)
!897 = !DILocation(line: 107, column: 34, scope: !893)
!898 = !DILocation(line: 107, column: 39, scope: !893)
!899 = !DILocation(line: 107, column: 21, scope: !893)
!900 = !DILocation(line: 107, column: 47, scope: !893)
!901 = !DILocation(line: 107, column: 6, scope: !880)
!902 = !DILocation(line: 108, column: 10, scope: !893)
!903 = !DILocation(line: 108, column: 3, scope: !893)
!904 = !DILocation(line: 109, column: 2, scope: !880)
!905 = !DILocation(line: 110, column: 1, scope: !880)
!906 = distinct !DISubprogram(name: "stat_file", scope: !2, file: !2, line: 216, type: !907, scopeLine: 217, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !116, retainedNodes: !153)
!907 = !DISubroutineType(types: !908)
!908 = !{!150, !909, !910, !162}
!909 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !463, size: 64)
!910 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !476, size: 64)
!911 = !DILocalVariable(name: "in", arg: 1, scope: !906, file: !2, line: 216, type: !909)
!912 = !DILocation(line: 216, column: 31, scope: !906)
!913 = !DILocalVariable(name: "stbuf", arg: 2, scope: !906, file: !2, line: 216, type: !910)
!914 = !DILocation(line: 216, column: 48, scope: !906)
!915 = !DILocalVariable(name: "allow_hard_links", arg: 3, scope: !906, file: !2, line: 216, type: !162)
!916 = !DILocation(line: 216, column: 60, scope: !906)
!917 = !DILocation(line: 218, column: 12, scope: !918)
!918 = distinct !DILexicalBlock(scope: !906, file: !2, line: 218, column: 6)
!919 = !DILocation(line: 218, column: 16, scope: !918)
!920 = !DILocation(line: 218, column: 20, scope: !918)
!921 = !DILocation(line: 218, column: 6, scope: !918)
!922 = !DILocation(line: 218, column: 27, scope: !918)
!923 = !DILocation(line: 218, column: 6, scope: !906)
!924 = !DILocation(line: 219, column: 37, scope: !925)
!925 = distinct !DILexicalBlock(scope: !918, file: !2, line: 218, column: 33)
!926 = !DILocation(line: 219, column: 41, scope: !925)
!927 = !DILocation(line: 219, column: 3, scope: !925)
!928 = !DILocation(line: 220, column: 3, scope: !925)
!929 = !DILocation(line: 223, column: 7, scope: !930)
!930 = distinct !DILexicalBlock(scope: !906, file: !2, line: 223, column: 6)
!931 = !DILocation(line: 223, column: 31, scope: !930)
!932 = !DILocation(line: 223, column: 35, scope: !930)
!933 = !DILocation(line: 223, column: 39, scope: !930)
!934 = !DILocation(line: 223, column: 6, scope: !906)
!935 = !DILocation(line: 225, column: 7, scope: !936)
!936 = distinct !DILexicalBlock(scope: !930, file: !2, line: 223, column: 59)
!937 = !DILocation(line: 225, column: 11, scope: !936)
!938 = !DILocation(line: 225, column: 17, scope: !936)
!939 = !DILocation(line: 224, column: 3, scope: !936)
!940 = !DILocation(line: 227, column: 3, scope: !936)
!941 = !DILocation(line: 230, column: 6, scope: !942)
!942 = distinct !DILexicalBlock(scope: !906, file: !2, line: 230, column: 6)
!943 = !DILocation(line: 230, column: 13, scope: !942)
!944 = !DILocation(line: 230, column: 22, scope: !942)
!945 = !DILocation(line: 230, column: 26, scope: !942)
!946 = !DILocation(line: 230, column: 30, scope: !942)
!947 = !DILocation(line: 230, column: 6, scope: !906)
!948 = !DILocation(line: 232, column: 37, scope: !949)
!949 = distinct !DILexicalBlock(scope: !942, file: !2, line: 230, column: 48)
!950 = !DILocation(line: 232, column: 41, scope: !949)
!951 = !DILocation(line: 231, column: 3, scope: !949)
!952 = !DILocation(line: 233, column: 3, scope: !949)
!953 = !DILocation(line: 236, column: 2, scope: !906)
!954 = !DILocation(line: 237, column: 1, scope: !906)
!955 = distinct !DISubprogram(name: "do_decompress", scope: !2, file: !2, line: 164, type: !956, scopeLine: 166, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !116, retainedNodes: !153)
!956 = !DISubroutineType(types: !957)
!957 = !{!150, !282, !909, !909}
!958 = !DILocalVariable(name: "decompressor", arg: 1, scope: !955, file: !2, line: 164, type: !282)
!959 = !DILocation(line: 164, column: 47, scope: !955)
!960 = !DILocalVariable(name: "in", arg: 2, scope: !955, file: !2, line: 165, type: !909)
!961 = !DILocation(line: 165, column: 28, scope: !955)
!962 = !DILocalVariable(name: "out", arg: 3, scope: !955, file: !2, line: 165, type: !909)
!963 = !DILocation(line: 165, column: 52, scope: !955)
!964 = !DILocalVariable(name: "compressed_data", scope: !955, file: !2, line: 167, type: !965)
!965 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !966, size: 64)
!966 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !967)
!967 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !130, line: 53, baseType: !968)
!968 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint8_t", file: !132, line: 24, baseType: !969)
!969 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint8_t", file: !134, line: 38, baseType: !970)
!970 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!971 = !DILocation(line: 167, column: 12, scope: !955)
!972 = !DILocation(line: 167, column: 30, scope: !955)
!973 = !DILocation(line: 167, column: 34, scope: !955)
!974 = !DILocalVariable(name: "compressed_size", scope: !955, file: !2, line: 168, type: !430)
!975 = !DILocation(line: 168, column: 9, scope: !955)
!976 = !DILocation(line: 168, column: 27, scope: !955)
!977 = !DILocation(line: 168, column: 31, scope: !955)
!978 = !DILocalVariable(name: "uncompressed_data", scope: !955, file: !2, line: 169, type: !128)
!979 = !DILocation(line: 169, column: 8, scope: !955)
!980 = !DILocalVariable(name: "uncompressed_size", scope: !955, file: !2, line: 170, type: !430)
!981 = !DILocation(line: 170, column: 9, scope: !955)
!982 = !DILocalVariable(name: "result", scope: !955, file: !2, line: 171, type: !119)
!983 = !DILocation(line: 171, column: 25, scope: !955)
!984 = !DILocalVariable(name: "ret", scope: !955, file: !2, line: 172, type: !150)
!985 = !DILocation(line: 172, column: 6, scope: !955)
!986 = !DILocation(line: 174, column: 6, scope: !987)
!987 = distinct !DILexicalBlock(scope: !955, file: !2, line: 174, column: 6)
!988 = !DILocation(line: 174, column: 22, scope: !987)
!989 = !DILocation(line: 174, column: 6, scope: !955)
!990 = !DILocation(line: 175, column: 42, scope: !991)
!991 = distinct !DILexicalBlock(scope: !987, file: !2, line: 174, column: 37)
!992 = !DILocation(line: 175, column: 46, scope: !991)
!993 = !DILocation(line: 175, column: 9, scope: !991)
!994 = !DILocation(line: 176, column: 13, scope: !991)
!995 = !DILocation(line: 177, column: 9, scope: !991)
!996 = !DILocation(line: 180, column: 37, scope: !955)
!997 = !DILocation(line: 180, column: 53, scope: !955)
!998 = !DILocation(line: 180, column: 69, scope: !955)
!999 = !DILocation(line: 180, column: 22, scope: !955)
!1000 = !DILocation(line: 180, column: 20, scope: !955)
!1001 = !DILocation(line: 182, column: 30, scope: !955)
!1002 = !DILocation(line: 182, column: 22, scope: !955)
!1003 = !DILocation(line: 182, column: 20, scope: !955)
!1004 = !DILocation(line: 183, column: 6, scope: !1005)
!1005 = distinct !DILexicalBlock(scope: !955, file: !2, line: 183, column: 6)
!1006 = !DILocation(line: 183, column: 24, scope: !1005)
!1007 = !DILocation(line: 183, column: 6, scope: !955)
!1008 = !DILocation(line: 185, column: 18, scope: !1009)
!1009 = distinct !DILexicalBlock(scope: !1005, file: !2, line: 183, column: 33)
!1010 = !DILocation(line: 185, column: 22, scope: !1009)
!1011 = !DILocation(line: 184, column: 3, scope: !1009)
!1012 = !DILocation(line: 186, column: 7, scope: !1009)
!1013 = !DILocation(line: 187, column: 3, scope: !1009)
!1014 = !DILocation(line: 190, column: 38, scope: !955)
!1015 = !DILocation(line: 191, column: 10, scope: !955)
!1016 = !DILocation(line: 192, column: 10, scope: !955)
!1017 = !DILocation(line: 193, column: 10, scope: !955)
!1018 = !DILocation(line: 194, column: 10, scope: !955)
!1019 = !DILocation(line: 190, column: 11, scope: !955)
!1020 = !DILocation(line: 190, column: 9, scope: !955)
!1021 = !DILocation(line: 196, column: 6, scope: !1022)
!1022 = distinct !DILexicalBlock(scope: !955, file: !2, line: 196, column: 6)
!1023 = !DILocation(line: 196, column: 13, scope: !1022)
!1024 = !DILocation(line: 196, column: 6, scope: !955)
!1025 = !DILocation(line: 198, column: 18, scope: !1026)
!1026 = distinct !DILexicalBlock(scope: !1022, file: !2, line: 196, column: 47)
!1027 = !DILocation(line: 198, column: 22, scope: !1026)
!1028 = !DILocation(line: 197, column: 3, scope: !1026)
!1029 = !DILocation(line: 199, column: 7, scope: !1026)
!1030 = !DILocation(line: 200, column: 3, scope: !1026)
!1031 = !DILocation(line: 203, column: 6, scope: !1032)
!1032 = distinct !DILexicalBlock(scope: !955, file: !2, line: 203, column: 6)
!1033 = !DILocation(line: 203, column: 13, scope: !1032)
!1034 = !DILocation(line: 203, column: 6, scope: !955)
!1035 = !DILocation(line: 204, column: 52, scope: !1036)
!1036 = distinct !DILexicalBlock(scope: !1032, file: !2, line: 203, column: 36)
!1037 = !DILocation(line: 204, column: 56, scope: !1036)
!1038 = !DILocation(line: 204, column: 3, scope: !1036)
!1039 = !DILocation(line: 205, column: 7, scope: !1036)
!1040 = !DILocation(line: 206, column: 3, scope: !1036)
!1041 = !DILocation(line: 209, column: 19, scope: !955)
!1042 = !DILocation(line: 209, column: 24, scope: !955)
!1043 = !DILocation(line: 209, column: 43, scope: !955)
!1044 = !DILocation(line: 209, column: 8, scope: !955)
!1045 = !DILocation(line: 209, column: 6, scope: !955)
!1046 = !DILocation(line: 209, column: 2, scope: !955)
!1047 = !DILabel(scope: !955, name: "out", file: !2, line: 210)
!1048 = !DILocation(line: 210, column: 1, scope: !955)
!1049 = !DILocation(line: 211, column: 7, scope: !955)
!1050 = !DILocation(line: 211, column: 2, scope: !955)
!1051 = !DILocation(line: 212, column: 9, scope: !955)
!1052 = !DILocation(line: 212, column: 2, scope: !955)
!1053 = distinct !DISubprogram(name: "restore_metadata", scope: !2, file: !2, line: 286, type: !1054, scopeLine: 288, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !116, retainedNodes: !153)
!1054 = !DISubroutineType(types: !1055)
!1055 = !{null, !909, !139, !1056}
!1056 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1057, size: 64)
!1057 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !476)
!1058 = !DILocalVariable(name: "out", arg: 1, scope: !1053, file: !2, line: 286, type: !909)
!1059 = !DILocation(line: 286, column: 38, scope: !1053)
!1060 = !DILocalVariable(name: "newpath", arg: 2, scope: !1053, file: !2, line: 286, type: !139)
!1061 = !DILocation(line: 286, column: 56, scope: !1053)
!1062 = !DILocalVariable(name: "stbuf", arg: 3, scope: !1053, file: !2, line: 287, type: !1056)
!1063 = !DILocation(line: 287, column: 23, scope: !1053)
!1064 = !DILocation(line: 289, column: 15, scope: !1053)
!1065 = !DILocation(line: 289, column: 20, scope: !1053)
!1066 = !DILocation(line: 289, column: 2, scope: !1053)
!1067 = !DILocation(line: 290, column: 26, scope: !1053)
!1068 = !DILocation(line: 290, column: 31, scope: !1053)
!1069 = !DILocation(line: 290, column: 2, scope: !1053)
!1070 = !DILocation(line: 291, column: 21, scope: !1053)
!1071 = !DILocation(line: 291, column: 26, scope: !1053)
!1072 = !DILocation(line: 291, column: 35, scope: !1053)
!1073 = !DILocation(line: 291, column: 2, scope: !1053)
!1074 = !DILocation(line: 292, column: 1, scope: !1053)
!1075 = distinct !DISubprogram(name: "load_u32_gzip", scope: !2, file: !2, line: 157, type: !1076, scopeLine: 158, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !116, retainedNodes: !153)
!1076 = !DISubroutineType(types: !1077)
!1077 = !{!129, !965}
!1078 = !DILocalVariable(name: "p", arg: 1, scope: !1075, file: !2, line: 157, type: !965)
!1079 = !DILocation(line: 157, column: 25, scope: !1075)
!1080 = !DILocation(line: 159, column: 15, scope: !1075)
!1081 = !DILocation(line: 159, column: 10, scope: !1075)
!1082 = !DILocation(line: 159, column: 20, scope: !1075)
!1083 = !DILocation(line: 159, column: 34, scope: !1075)
!1084 = !DILocation(line: 159, column: 29, scope: !1075)
!1085 = !DILocation(line: 159, column: 39, scope: !1075)
!1086 = !DILocation(line: 159, column: 26, scope: !1075)
!1087 = !DILocation(line: 160, column: 9, scope: !1075)
!1088 = !DILocation(line: 160, column: 4, scope: !1075)
!1089 = !DILocation(line: 160, column: 14, scope: !1075)
!1090 = !DILocation(line: 159, column: 45, scope: !1075)
!1091 = !DILocation(line: 160, column: 29, scope: !1075)
!1092 = !DILocation(line: 160, column: 24, scope: !1075)
!1093 = !DILocation(line: 160, column: 34, scope: !1075)
!1094 = !DILocation(line: 160, column: 21, scope: !1075)
!1095 = !DILocation(line: 159, column: 2, scope: !1075)
!1096 = distinct !DISubprogram(name: "restore_mode", scope: !2, file: !2, line: 240, type: !1097, scopeLine: 241, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !116, retainedNodes: !153)
!1097 = !DISubroutineType(types: !1098)
!1098 = !{null, !909, !1056}
!1099 = !DILocalVariable(name: "out", arg: 1, scope: !1096, file: !2, line: 240, type: !909)
!1100 = !DILocation(line: 240, column: 34, scope: !1096)
!1101 = !DILocalVariable(name: "stbuf", arg: 2, scope: !1096, file: !2, line: 240, type: !1056)
!1102 = !DILocation(line: 240, column: 58, scope: !1096)
!1103 = !DILocation(line: 243, column: 13, scope: !1104)
!1104 = distinct !DILexicalBlock(scope: !1096, file: !2, line: 243, column: 6)
!1105 = !DILocation(line: 243, column: 18, scope: !1104)
!1106 = !DILocation(line: 243, column: 22, scope: !1104)
!1107 = !DILocation(line: 243, column: 29, scope: !1104)
!1108 = !DILocation(line: 243, column: 6, scope: !1104)
!1109 = !DILocation(line: 243, column: 38, scope: !1104)
!1110 = !DILocation(line: 243, column: 6, scope: !1096)
!1111 = !DILocation(line: 244, column: 47, scope: !1104)
!1112 = !DILocation(line: 244, column: 52, scope: !1104)
!1113 = !DILocation(line: 244, column: 3, scope: !1104)
!1114 = !DILocation(line: 246, column: 1, scope: !1096)
!1115 = distinct !DISubprogram(name: "restore_owner_and_group", scope: !2, file: !2, line: 249, type: !1097, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !116, retainedNodes: !153)
!1116 = !DILocalVariable(name: "out", arg: 1, scope: !1115, file: !2, line: 249, type: !909)
!1117 = !DILocation(line: 249, column: 45, scope: !1115)
!1118 = !DILocalVariable(name: "stbuf", arg: 2, scope: !1115, file: !2, line: 249, type: !1056)
!1119 = !DILocation(line: 249, column: 69, scope: !1115)
!1120 = !DILocation(line: 252, column: 13, scope: !1121)
!1121 = distinct !DILexicalBlock(scope: !1115, file: !2, line: 252, column: 6)
!1122 = !DILocation(line: 252, column: 18, scope: !1121)
!1123 = !DILocation(line: 252, column: 22, scope: !1121)
!1124 = !DILocation(line: 252, column: 29, scope: !1121)
!1125 = !DILocation(line: 252, column: 37, scope: !1121)
!1126 = !DILocation(line: 252, column: 44, scope: !1121)
!1127 = !DILocation(line: 252, column: 6, scope: !1121)
!1128 = !DILocation(line: 252, column: 52, scope: !1121)
!1129 = !DILocation(line: 252, column: 6, scope: !1115)
!1130 = !DILocation(line: 254, column: 6, scope: !1131)
!1131 = distinct !DILexicalBlock(scope: !1121, file: !2, line: 252, column: 58)
!1132 = !DILocation(line: 254, column: 11, scope: !1131)
!1133 = !DILocation(line: 253, column: 3, scope: !1131)
!1134 = !DILocation(line: 255, column: 2, scope: !1131)
!1135 = !DILocation(line: 257, column: 1, scope: !1115)
!1136 = distinct !DISubprogram(name: "restore_timestamps", scope: !2, file: !2, line: 260, type: !1054, scopeLine: 262, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !116, retainedNodes: !153)
!1137 = !DILocalVariable(name: "out", arg: 1, scope: !1136, file: !2, line: 260, type: !909)
!1138 = !DILocation(line: 260, column: 40, scope: !1136)
!1139 = !DILocalVariable(name: "newpath", arg: 2, scope: !1136, file: !2, line: 260, type: !139)
!1140 = !DILocation(line: 260, column: 58, scope: !1136)
!1141 = !DILocalVariable(name: "stbuf", arg: 3, scope: !1136, file: !2, line: 261, type: !1056)
!1142 = !DILocation(line: 261, column: 25, scope: !1136)
!1143 = !DILocalVariable(name: "ret", scope: !1136, file: !2, line: 263, type: !150)
!1144 = !DILocation(line: 263, column: 6, scope: !1136)
!1145 = !DILocalVariable(name: "times", scope: !1136, file: !2, line: 276, type: !1146)
!1146 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "utimbuf", file: !1147, line: 36, size: 128, elements: !1148)
!1147 = !DIFile(filename: "/usr/include/utime.h", directory: "", checksumkind: CSK_MD5, checksum: "8517d3e9959564fd0c5db78f786d6e11")
!1148 = !{!1149, !1150}
!1149 = !DIDerivedType(tag: DW_TAG_member, name: "actime", scope: !1146, file: !1147, line: 42, baseType: !503, size: 64)
!1150 = !DIDerivedType(tag: DW_TAG_member, name: "modtime", scope: !1146, file: !1147, line: 43, baseType: !503, size: 64, offset: 64)
!1151 = !DILocation(line: 276, column: 18, scope: !1136)
!1152 = !DILocation(line: 276, column: 26, scope: !1136)
!1153 = !DILocation(line: 277, column: 3, scope: !1136)
!1154 = !DILocation(line: 277, column: 10, scope: !1136)
!1155 = !DILocation(line: 277, column: 20, scope: !1136)
!1156 = !DILocation(line: 277, column: 27, scope: !1136)
!1157 = !DILocation(line: 279, column: 15, scope: !1136)
!1158 = !DILocation(line: 279, column: 8, scope: !1136)
!1159 = !DILocation(line: 279, column: 6, scope: !1136)
!1160 = !DILocation(line: 281, column: 6, scope: !1161)
!1161 = distinct !DILexicalBlock(scope: !1136, file: !2, line: 281, column: 6)
!1162 = !DILocation(line: 281, column: 10, scope: !1161)
!1163 = !DILocation(line: 281, column: 6, scope: !1136)
!1164 = !DILocation(line: 282, column: 53, scope: !1161)
!1165 = !DILocation(line: 282, column: 58, scope: !1161)
!1166 = !DILocation(line: 282, column: 3, scope: !1161)
!1167 = !DILocation(line: 283, column: 1, scope: !1136)
!1168 = distinct !DISubprogram(name: "has_suffix", scope: !2, file: !2, line: 113, type: !1169, scopeLine: 114, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !116, retainedNodes: !153)
!1169 = !DISubroutineType(types: !1170)
!1170 = !{!162, !139, !139}
!1171 = !DILocalVariable(name: "path", arg: 1, scope: !1168, file: !2, line: 113, type: !139)
!1172 = !DILocation(line: 113, column: 25, scope: !1168)
!1173 = !DILocalVariable(name: "suffix", arg: 2, scope: !1168, file: !2, line: 113, type: !139)
!1174 = !DILocation(line: 113, column: 44, scope: !1168)
!1175 = !DILocation(line: 115, column: 20, scope: !1168)
!1176 = !DILocation(line: 115, column: 26, scope: !1168)
!1177 = !DILocation(line: 115, column: 9, scope: !1168)
!1178 = !DILocation(line: 115, column: 34, scope: !1168)
!1179 = !DILocation(line: 115, column: 2, scope: !1168)
!1180 = distinct !DISubprogram(name: "do_compress", scope: !2, file: !2, line: 119, type: !1181, scopeLine: 121, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !116, retainedNodes: !153)
!1181 = !DISubroutineType(types: !1182)
!1182 = !{!150, !316, !909, !909}
!1183 = !DILocalVariable(name: "compressor", arg: 1, scope: !1180, file: !2, line: 119, type: !316)
!1184 = !DILocation(line: 119, column: 43, scope: !1180)
!1185 = !DILocalVariable(name: "in", arg: 2, scope: !1180, file: !2, line: 120, type: !909)
!1186 = !DILocation(line: 120, column: 26, scope: !1180)
!1187 = !DILocalVariable(name: "out", arg: 3, scope: !1180, file: !2, line: 120, type: !909)
!1188 = !DILocation(line: 120, column: 50, scope: !1180)
!1189 = !DILocalVariable(name: "uncompressed_data", scope: !1180, file: !2, line: 122, type: !1190)
!1190 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1191, size: 64)
!1191 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!1192 = !DILocation(line: 122, column: 14, scope: !1180)
!1193 = !DILocation(line: 122, column: 34, scope: !1180)
!1194 = !DILocation(line: 122, column: 38, scope: !1180)
!1195 = !DILocalVariable(name: "uncompressed_size", scope: !1180, file: !2, line: 123, type: !430)
!1196 = !DILocation(line: 123, column: 9, scope: !1180)
!1197 = !DILocation(line: 123, column: 29, scope: !1180)
!1198 = !DILocation(line: 123, column: 33, scope: !1180)
!1199 = !DILocalVariable(name: "compressed_data", scope: !1180, file: !2, line: 124, type: !128)
!1200 = !DILocation(line: 124, column: 8, scope: !1180)
!1201 = !DILocalVariable(name: "actual_compressed_size", scope: !1180, file: !2, line: 125, type: !430)
!1202 = !DILocation(line: 125, column: 9, scope: !1180)
!1203 = !DILocalVariable(name: "max_compressed_size", scope: !1180, file: !2, line: 126, type: !430)
!1204 = !DILocation(line: 126, column: 9, scope: !1180)
!1205 = !DILocalVariable(name: "ret", scope: !1180, file: !2, line: 127, type: !150)
!1206 = !DILocation(line: 127, column: 6, scope: !1180)
!1207 = !DILocation(line: 129, column: 55, scope: !1180)
!1208 = !DILocation(line: 130, column: 13, scope: !1180)
!1209 = !DILocation(line: 129, column: 24, scope: !1180)
!1210 = !DILocation(line: 129, column: 22, scope: !1180)
!1211 = !DILocation(line: 131, column: 28, scope: !1180)
!1212 = !DILocation(line: 131, column: 20, scope: !1180)
!1213 = !DILocation(line: 131, column: 18, scope: !1180)
!1214 = !DILocation(line: 132, column: 6, scope: !1215)
!1215 = distinct !DILexicalBlock(scope: !1180, file: !2, line: 132, column: 6)
!1216 = !DILocation(line: 132, column: 22, scope: !1215)
!1217 = !DILocation(line: 132, column: 6, scope: !1180)
!1218 = !DILocation(line: 134, column: 18, scope: !1219)
!1219 = distinct !DILexicalBlock(scope: !1215, file: !2, line: 132, column: 31)
!1220 = !DILocation(line: 134, column: 22, scope: !1219)
!1221 = !DILocation(line: 133, column: 3, scope: !1219)
!1222 = !DILocation(line: 135, column: 7, scope: !1219)
!1223 = !DILocation(line: 136, column: 3, scope: !1219)
!1224 = !DILocation(line: 139, column: 52, scope: !1180)
!1225 = !DILocation(line: 140, column: 10, scope: !1180)
!1226 = !DILocation(line: 141, column: 10, scope: !1180)
!1227 = !DILocation(line: 142, column: 10, scope: !1180)
!1228 = !DILocation(line: 143, column: 10, scope: !1180)
!1229 = !DILocation(line: 139, column: 27, scope: !1180)
!1230 = !DILocation(line: 139, column: 25, scope: !1180)
!1231 = !DILocation(line: 144, column: 6, scope: !1232)
!1232 = distinct !DILexicalBlock(scope: !1180, file: !2, line: 144, column: 6)
!1233 = !DILocation(line: 144, column: 29, scope: !1232)
!1234 = !DILocation(line: 144, column: 6, scope: !1180)
!1235 = !DILocation(line: 145, column: 3, scope: !1236)
!1236 = distinct !DILexicalBlock(scope: !1232, file: !2, line: 144, column: 35)
!1237 = !DILocation(line: 146, column: 7, scope: !1236)
!1238 = !DILocation(line: 147, column: 3, scope: !1236)
!1239 = !DILocation(line: 150, column: 19, scope: !1180)
!1240 = !DILocation(line: 150, column: 24, scope: !1180)
!1241 = !DILocation(line: 150, column: 41, scope: !1180)
!1242 = !DILocation(line: 150, column: 8, scope: !1180)
!1243 = !DILocation(line: 150, column: 6, scope: !1180)
!1244 = !DILocation(line: 150, column: 2, scope: !1180)
!1245 = !DILabel(scope: !1180, name: "out", file: !2, line: 151)
!1246 = !DILocation(line: 151, column: 1, scope: !1180)
!1247 = !DILocation(line: 152, column: 7, scope: !1180)
!1248 = !DILocation(line: 152, column: 2, scope: !1180)
!1249 = !DILocation(line: 153, column: 9, scope: !1180)
!1250 = !DILocation(line: 153, column: 2, scope: !1180)
