; ModuleID = '/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-g3jjxom2/src/programs/gzip.c'
source_filename = "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-g3jjxom2/src/programs/gzip.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%struct.options = type { i8, i8, i8, i8, i32, ptr }
%struct.file_stream = type { i32, ptr, i8, ptr, ptr, i64 }
%struct.stat = type { i64, i64, i64, i32, i32, i32, i32, i64, i64, i64, i64, %struct.timespec, %struct.timespec, %struct.timespec, [3 x i64] }
%struct.timespec = type { i64, i64 }
%struct.utimbuf = type { i64, i64 }

@program_invocation_name = external global ptr, align 8
@.str = private unnamed_addr constant [4 x i8] c".gz\00", align 1, !dbg !0
@.str.1 = private unnamed_addr constant [36 x i8] c"1::2::3::4::5::6::7::8::9::cdfhkS:V\00", align 1, !dbg !7
@toptarg = external global ptr, align 8
@stdout = external global ptr, align 8
@stderr = external global ptr, align 8
@toptind = external global i32, align 4
@.str.2 = private unnamed_addr constant [78 x i8] c"This implementation of gzip does not yet support reading from standard input.\00", align 1, !dbg !12
@.str.3 = private unnamed_addr constant [7 x i8] c"gunzip\00", align 1, !dbg !17
@.str.4 = private unnamed_addr constant [18 x i8] c"libdeflate-gunzip\00", align 1, !dbg !22
@.str.5 = private unnamed_addr constant [479 x i8] c"Usage: %s [-LEVEL] [-cdfhkV] [-S SUF] FILE...\0ACompress or decompress the specified FILEs.\0A\0AOptions:\0A  -1        fastest (worst) compression\0A  -6        medium compression (default)\0A  -12       slowest (best) compression\0A  -c        write to standard output\0A  -d        decompress\0A  -f        overwrite existing output files\0A  -h        print this help\0A  -k        don't delete input files\0A  -S SUF    use suffix SUF instead of .gz\0A  -V        show version and legal information\0A\00", align 1, !dbg !27
@.str.6 = private unnamed_addr constant [259 x i8] c"gzip compression program v0.5\0ACopyright 2016 Eric Biggers\0A\0AThis program is free software which may be modified and/or redistributed\0Aunder the terms of the MIT license.  There is NO WARRANTY, to the extent\0Apermitted by law.  See the COPYING file for details.\0A\00", align 1, !dbg !32
@.str.7 = private unnamed_addr constant [49 x i8] c"\22%s\22 does not end with the %s suffix -- skipping\00", align 1, !dbg !37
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
@.str.21 = private unnamed_addr constant [38 x i8] c"%s: already has %s suffix -- skipping\00", align 1, !dbg !104
@.str.22 = private unnamed_addr constant [85 x i8] c"Refusing to write compressed data to terminal. Use -f to override.\0AFor help, use -h.\00", align 1, !dbg !109
@.str.23 = private unnamed_addr constant [41 x i8] c"Bug in libdeflate_gzip_compress_bound()!\00", align 1, !dbg !114

; Function Attrs: noinline nounwind optnone uwtable
define i32 @main(i32 noundef %0, ptr noundef %1) #0 !dbg !150 {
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
  call void @llvm.dbg.declare(metadata ptr %4, metadata !157, metadata !DIExpression()), !dbg !158
  store ptr %1, ptr %5, align 8
  call void @llvm.dbg.declare(metadata ptr %5, metadata !159, metadata !DIExpression()), !dbg !160
  call void @llvm.dbg.declare(metadata ptr %6, metadata !161, metadata !DIExpression()), !dbg !171
  call void @llvm.dbg.declare(metadata ptr %7, metadata !172, metadata !DIExpression()), !dbg !173
  call void @llvm.dbg.declare(metadata ptr %8, metadata !174, metadata !DIExpression()), !dbg !175
  call void @llvm.dbg.declare(metadata ptr %9, metadata !176, metadata !DIExpression()), !dbg !177
  %12 = load ptr, ptr %5, align 8, !dbg !178
  %13 = getelementptr inbounds ptr, ptr %12, i64 0, !dbg !178
  %14 = load ptr, ptr %13, align 8, !dbg !178
  %15 = call ptr @get_filename(ptr noundef %14), !dbg !179
  store ptr %15, ptr @program_invocation_name, align 8, !dbg !180
  %16 = getelementptr inbounds %struct.options, ptr %6, i32 0, i32 0, !dbg !181
  store i8 0, ptr %16, align 8, !dbg !182
  %17 = call zeroext i1 @is_gunzip(), !dbg !183
  %18 = getelementptr inbounds %struct.options, ptr %6, i32 0, i32 1, !dbg !184
  %19 = zext i1 %17 to i8, !dbg !185
  store i8 %19, ptr %18, align 1, !dbg !185
  %20 = getelementptr inbounds %struct.options, ptr %6, i32 0, i32 2, !dbg !186
  store i8 0, ptr %20, align 2, !dbg !187
  %21 = getelementptr inbounds %struct.options, ptr %6, i32 0, i32 3, !dbg !188
  store i8 0, ptr %21, align 1, !dbg !189
  %22 = getelementptr inbounds %struct.options, ptr %6, i32 0, i32 4, !dbg !190
  store i32 6, ptr %22, align 4, !dbg !191
  %23 = getelementptr inbounds %struct.options, ptr %6, i32 0, i32 5, !dbg !192
  store ptr @.str, ptr %23, align 8, !dbg !193
  br label %24, !dbg !194

24:                                               ; preds = %58, %2
  %25 = load i32, ptr %4, align 4, !dbg !195
  %26 = load ptr, ptr %5, align 8, !dbg !196
  %27 = call i32 @tgetopt(i32 noundef %25, ptr noundef %26, ptr noundef @.str.1), !dbg !197
  store i32 %27, ptr %7, align 4, !dbg !198
  %28 = icmp ne i32 %27, -1, !dbg !199
  br i1 %28, label %29, label %59, !dbg !194

29:                                               ; preds = %24
  %30 = load i32, ptr %7, align 4, !dbg !200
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
  ], !dbg !202

31:                                               ; preds = %29, %29, %29, %29, %29, %29, %29, %29, %29
  %32 = load i32, ptr %7, align 4, !dbg !203
  %33 = trunc i32 %32 to i8, !dbg !203
  %34 = load ptr, ptr @toptarg, align 8, !dbg !205
  %35 = call i32 @parse_compression_level(i8 noundef signext %33, ptr noundef %34), !dbg !206
  %36 = getelementptr inbounds %struct.options, ptr %6, i32 0, i32 4, !dbg !207
  store i32 %35, ptr %36, align 4, !dbg !208
  %37 = getelementptr inbounds %struct.options, ptr %6, i32 0, i32 4, !dbg !209
  %38 = load i32, ptr %37, align 4, !dbg !209
  %39 = icmp eq i32 %38, 0, !dbg !211
  br i1 %39, label %40, label %41, !dbg !212

40:                                               ; preds = %31
  store i32 1, ptr %3, align 4, !dbg !213
  br label %168, !dbg !213

41:                                               ; preds = %31
  br label %58, !dbg !214

42:                                               ; preds = %29
  %43 = getelementptr inbounds %struct.options, ptr %6, i32 0, i32 0, !dbg !215
  store i8 1, ptr %43, align 8, !dbg !216
  br label %58, !dbg !217

44:                                               ; preds = %29
  %45 = getelementptr inbounds %struct.options, ptr %6, i32 0, i32 1, !dbg !218
  store i8 1, ptr %45, align 1, !dbg !219
  br label %58, !dbg !220

46:                                               ; preds = %29
  %47 = getelementptr inbounds %struct.options, ptr %6, i32 0, i32 2, !dbg !221
  store i8 1, ptr %47, align 2, !dbg !222
  br label %58, !dbg !223

48:                                               ; preds = %29
  %49 = load ptr, ptr @stdout, align 8, !dbg !224
  call void @show_usage(ptr noundef %49), !dbg !225
  store i32 0, ptr %3, align 4, !dbg !226
  br label %168, !dbg !226

50:                                               ; preds = %29
  %51 = getelementptr inbounds %struct.options, ptr %6, i32 0, i32 3, !dbg !227
  store i8 1, ptr %51, align 1, !dbg !228
  br label %58, !dbg !229

52:                                               ; preds = %29
  %53 = load ptr, ptr @toptarg, align 8, !dbg !230
  %54 = getelementptr inbounds %struct.options, ptr %6, i32 0, i32 5, !dbg !231
  store ptr %53, ptr %54, align 8, !dbg !232
  br label %58, !dbg !233

55:                                               ; preds = %29
  call void @show_version(), !dbg !234
  store i32 0, ptr %3, align 4, !dbg !235
  br label %168, !dbg !235

56:                                               ; preds = %29
  %57 = load ptr, ptr @stderr, align 8, !dbg !236
  call void @show_usage(ptr noundef %57), !dbg !237
  store i32 1, ptr %3, align 4, !dbg !238
  br label %168, !dbg !238

58:                                               ; preds = %52, %50, %46, %44, %42, %41
  br label %24, !dbg !194, !llvm.loop !239

59:                                               ; preds = %24
  %60 = load i32, ptr @toptind, align 4, !dbg !241
  %61 = load ptr, ptr %5, align 8, !dbg !242
  %62 = sext i32 %60 to i64, !dbg !242
  %63 = getelementptr inbounds ptr, ptr %61, i64 %62, !dbg !242
  store ptr %63, ptr %5, align 8, !dbg !242
  %64 = load i32, ptr @toptind, align 4, !dbg !243
  %65 = load i32, ptr %4, align 4, !dbg !244
  %66 = sub nsw i32 %65, %64, !dbg !244
  store i32 %66, ptr %4, align 4, !dbg !244
  %67 = load i32, ptr %4, align 4, !dbg !245
  %68 = icmp eq i32 %67, 0, !dbg !247
  br i1 %68, label %69, label %71, !dbg !248

69:                                               ; preds = %59
  %70 = load ptr, ptr @stderr, align 8, !dbg !249
  call void @show_usage(ptr noundef %70), !dbg !251
  store i32 1, ptr %3, align 4, !dbg !252
  br label %168, !dbg !252

71:                                               ; preds = %59
  store i32 0, ptr %8, align 4, !dbg !253
  br label %72, !dbg !255

72:                                               ; preds = %98, %71
  %73 = load i32, ptr %8, align 4, !dbg !256
  %74 = load i32, ptr %4, align 4, !dbg !258
  %75 = icmp slt i32 %73, %74, !dbg !259
  br i1 %75, label %76, label %101, !dbg !260

76:                                               ; preds = %72
  %77 = load ptr, ptr %5, align 8, !dbg !261
  %78 = load i32, ptr %8, align 4, !dbg !264
  %79 = sext i32 %78 to i64, !dbg !261
  %80 = getelementptr inbounds ptr, ptr %77, i64 %79, !dbg !261
  %81 = load ptr, ptr %80, align 8, !dbg !261
  %82 = getelementptr inbounds i8, ptr %81, i64 0, !dbg !261
  %83 = load i8, ptr %82, align 1, !dbg !261
  %84 = sext i8 %83 to i32, !dbg !261
  %85 = icmp eq i32 %84, 45, !dbg !265
  br i1 %85, label %86, label %97, !dbg !266

86:                                               ; preds = %76
  %87 = load ptr, ptr %5, align 8, !dbg !267
  %88 = load i32, ptr %8, align 4, !dbg !268
  %89 = sext i32 %88 to i64, !dbg !267
  %90 = getelementptr inbounds ptr, ptr %87, i64 %89, !dbg !267
  %91 = load ptr, ptr %90, align 8, !dbg !267
  %92 = getelementptr inbounds i8, ptr %91, i64 1, !dbg !267
  %93 = load i8, ptr %92, align 1, !dbg !267
  %94 = sext i8 %93 to i32, !dbg !267
  %95 = icmp eq i32 %94, 0, !dbg !269
  br i1 %95, label %96, label %97, !dbg !270

96:                                               ; preds = %86
  call void (ptr, ...) @msg(ptr noundef @.str.2), !dbg !271
  store i32 1, ptr %3, align 4, !dbg !273
  br label %168, !dbg !273

97:                                               ; preds = %86, %76
  br label %98, !dbg !274

98:                                               ; preds = %97
  %99 = load i32, ptr %8, align 4, !dbg !275
  %100 = add nsw i32 %99, 1, !dbg !275
  store i32 %100, ptr %8, align 4, !dbg !275
  br label %72, !dbg !276, !llvm.loop !277

101:                                              ; preds = %72
  store i32 0, ptr %9, align 4, !dbg !279
  %102 = getelementptr inbounds %struct.options, ptr %6, i32 0, i32 1, !dbg !280
  %103 = load i8, ptr %102, align 1, !dbg !280
  %104 = trunc i8 %103 to i1, !dbg !280
  br i1 %104, label %105, label %131, !dbg !282

105:                                              ; preds = %101
  call void @llvm.dbg.declare(metadata ptr %10, metadata !283, metadata !DIExpression()), !dbg !287
  %106 = call ptr @alloc_decompressor(), !dbg !288
  store ptr %106, ptr %10, align 8, !dbg !289
  %107 = load ptr, ptr %10, align 8, !dbg !290
  %108 = icmp eq ptr %107, null, !dbg !292
  br i1 %108, label %109, label %110, !dbg !293

109:                                              ; preds = %105
  store i32 1, ptr %3, align 4, !dbg !294
  br label %168, !dbg !294

110:                                              ; preds = %105
  store i32 0, ptr %8, align 4, !dbg !295
  br label %111, !dbg !297

111:                                              ; preds = %126, %110
  %112 = load i32, ptr %8, align 4, !dbg !298
  %113 = load i32, ptr %4, align 4, !dbg !300
  %114 = icmp slt i32 %112, %113, !dbg !301
  br i1 %114, label %115, label %129, !dbg !302

115:                                              ; preds = %111
  %116 = load ptr, ptr %10, align 8, !dbg !303
  %117 = load ptr, ptr %5, align 8, !dbg !304
  %118 = load i32, ptr %8, align 4, !dbg !305
  %119 = sext i32 %118 to i64, !dbg !304
  %120 = getelementptr inbounds ptr, ptr %117, i64 %119, !dbg !304
  %121 = load ptr, ptr %120, align 8, !dbg !304
  %122 = call i32 @decompress_file(ptr noundef %116, ptr noundef %121, ptr noundef %6), !dbg !306
  %123 = sub nsw i32 0, %122, !dbg !307
  %124 = load i32, ptr %9, align 4, !dbg !308
  %125 = or i32 %124, %123, !dbg !308
  store i32 %125, ptr %9, align 4, !dbg !308
  br label %126, !dbg !309

126:                                              ; preds = %115
  %127 = load i32, ptr %8, align 4, !dbg !310
  %128 = add nsw i32 %127, 1, !dbg !310
  store i32 %128, ptr %8, align 4, !dbg !310
  br label %111, !dbg !311, !llvm.loop !312

129:                                              ; preds = %111
  %130 = load ptr, ptr %10, align 8, !dbg !314
  call void @libdeflate_free_decompressor(ptr noundef %130), !dbg !315
  br label %159, !dbg !316

131:                                              ; preds = %101
  call void @llvm.dbg.declare(metadata ptr %11, metadata !317, metadata !DIExpression()), !dbg !321
  %132 = getelementptr inbounds %struct.options, ptr %6, i32 0, i32 4, !dbg !322
  %133 = load i32, ptr %132, align 4, !dbg !322
  %134 = call ptr @alloc_compressor(i32 noundef %133), !dbg !323
  store ptr %134, ptr %11, align 8, !dbg !324
  %135 = load ptr, ptr %11, align 8, !dbg !325
  %136 = icmp eq ptr %135, null, !dbg !327
  br i1 %136, label %137, label %138, !dbg !328

137:                                              ; preds = %131
  store i32 1, ptr %3, align 4, !dbg !329
  br label %168, !dbg !329

138:                                              ; preds = %131
  store i32 0, ptr %8, align 4, !dbg !330
  br label %139, !dbg !332

139:                                              ; preds = %154, %138
  %140 = load i32, ptr %8, align 4, !dbg !333
  %141 = load i32, ptr %4, align 4, !dbg !335
  %142 = icmp slt i32 %140, %141, !dbg !336
  br i1 %142, label %143, label %157, !dbg !337

143:                                              ; preds = %139
  %144 = load ptr, ptr %11, align 8, !dbg !338
  %145 = load ptr, ptr %5, align 8, !dbg !339
  %146 = load i32, ptr %8, align 4, !dbg !340
  %147 = sext i32 %146 to i64, !dbg !339
  %148 = getelementptr inbounds ptr, ptr %145, i64 %147, !dbg !339
  %149 = load ptr, ptr %148, align 8, !dbg !339
  %150 = call i32 @compress_file(ptr noundef %144, ptr noundef %149, ptr noundef %6), !dbg !341
  %151 = sub nsw i32 0, %150, !dbg !342
  %152 = load i32, ptr %9, align 4, !dbg !343
  %153 = or i32 %152, %151, !dbg !343
  store i32 %153, ptr %9, align 4, !dbg !343
  br label %154, !dbg !344

154:                                              ; preds = %143
  %155 = load i32, ptr %8, align 4, !dbg !345
  %156 = add nsw i32 %155, 1, !dbg !345
  store i32 %156, ptr %8, align 4, !dbg !345
  br label %139, !dbg !346, !llvm.loop !347

157:                                              ; preds = %139
  %158 = load ptr, ptr %11, align 8, !dbg !349
  call void @libdeflate_free_compressor(ptr noundef %158), !dbg !350
  br label %159

159:                                              ; preds = %157, %129
  %160 = load i32, ptr %9, align 4, !dbg !351
  %161 = icmp ne i32 %160, 0, !dbg !353
  br i1 %161, label %162, label %166, !dbg !354

162:                                              ; preds = %159
  %163 = load i32, ptr %9, align 4, !dbg !355
  %164 = icmp ne i32 %163, 2, !dbg !356
  br i1 %164, label %165, label %166, !dbg !357

165:                                              ; preds = %162
  store i32 1, ptr %9, align 4, !dbg !358
  br label %166, !dbg !359

166:                                              ; preds = %165, %162, %159
  %167 = load i32, ptr %9, align 4, !dbg !360
  store i32 %167, ptr %3, align 4, !dbg !361
  br label %168, !dbg !361

168:                                              ; preds = %166, %137, %109, %96, %69, %56, %55, %48, %40
  %169 = load i32, ptr %3, align 4, !dbg !362
  ret i32 %169, !dbg !362
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

declare ptr @get_filename(ptr noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define internal zeroext i1 @is_gunzip() #0 !dbg !363 {
  %1 = alloca i1, align 1
  %2 = load ptr, ptr @program_invocation_name, align 8, !dbg !366
  %3 = call i32 @strcmp(ptr noundef %2, ptr noundef @.str.3) #6, !dbg !368
  %4 = icmp eq i32 %3, 0, !dbg !369
  br i1 %4, label %5, label %6, !dbg !370

5:                                                ; preds = %0
  store i1 true, ptr %1, align 1, !dbg !371
  br label %12, !dbg !371

6:                                                ; preds = %0
  %7 = load ptr, ptr @program_invocation_name, align 8, !dbg !372
  %8 = call i32 @strcmp(ptr noundef %7, ptr noundef @.str.4) #6, !dbg !374
  %9 = icmp eq i32 %8, 0, !dbg !375
  br i1 %9, label %10, label %11, !dbg !376

10:                                               ; preds = %6
  store i1 true, ptr %1, align 1, !dbg !377
  br label %12, !dbg !377

11:                                               ; preds = %6
  store i1 false, ptr %1, align 1, !dbg !378
  br label %12, !dbg !378

12:                                               ; preds = %11, %10, %5
  %13 = load i1, ptr %1, align 1, !dbg !379
  ret i1 %13, !dbg !379
}

declare i32 @tgetopt(i32 noundef, ptr noundef, ptr noundef) #2

declare i32 @parse_compression_level(i8 noundef signext, ptr noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define internal void @show_usage(ptr noundef %0) #0 !dbg !380 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  call void @llvm.dbg.declare(metadata ptr %2, metadata !441, metadata !DIExpression()), !dbg !442
  %3 = load ptr, ptr %2, align 8, !dbg !443
  %4 = load ptr, ptr @program_invocation_name, align 8, !dbg !444
  %5 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %3, ptr noundef @.str.5, ptr noundef %4), !dbg !445
  ret void, !dbg !446
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @show_version() #0 !dbg !447 {
  %1 = call i32 (ptr, ...) @printf(ptr noundef @.str.6), !dbg !450
  ret void, !dbg !451
}

declare void @msg(ptr noundef, ...) #2

declare ptr @alloc_decompressor() #2

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @decompress_file(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 !dbg !452 {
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
  call void @llvm.dbg.declare(metadata ptr %4, metadata !457, metadata !DIExpression()), !dbg !458
  store ptr %1, ptr %5, align 8
  call void @llvm.dbg.declare(metadata ptr %5, metadata !459, metadata !DIExpression()), !dbg !460
  store ptr %2, ptr %6, align 8
  call void @llvm.dbg.declare(metadata ptr %6, metadata !461, metadata !DIExpression()), !dbg !462
  call void @llvm.dbg.declare(metadata ptr %7, metadata !463, metadata !DIExpression()), !dbg !464
  store ptr null, ptr %7, align 8, !dbg !464
  call void @llvm.dbg.declare(metadata ptr %8, metadata !465, metadata !DIExpression()), !dbg !475
  call void @llvm.dbg.declare(metadata ptr %9, metadata !476, metadata !DIExpression()), !dbg !477
  call void @llvm.dbg.declare(metadata ptr %10, metadata !478, metadata !DIExpression()), !dbg !515
  call void @llvm.dbg.declare(metadata ptr %11, metadata !516, metadata !DIExpression()), !dbg !517
  call void @llvm.dbg.declare(metadata ptr %12, metadata !518, metadata !DIExpression()), !dbg !519
  %14 = load ptr, ptr %5, align 8, !dbg !520
  %15 = icmp ne ptr %14, null, !dbg !522
  br i1 %15, label %16, label %57, !dbg !523

16:                                               ; preds = %3
  %17 = load ptr, ptr %6, align 8, !dbg !524
  %18 = getelementptr inbounds %struct.options, ptr %17, i32 0, i32 0, !dbg !525
  %19 = load i8, ptr %18, align 8, !dbg !525
  %20 = trunc i8 %19 to i1, !dbg !525
  br i1 %20, label %57, label %21, !dbg !526

21:                                               ; preds = %16
  call void @llvm.dbg.declare(metadata ptr %13, metadata !527, metadata !DIExpression()), !dbg !529
  %22 = load ptr, ptr %5, align 8, !dbg !530
  %23 = load ptr, ptr %6, align 8, !dbg !531
  %24 = getelementptr inbounds %struct.options, ptr %23, i32 0, i32 5, !dbg !532
  %25 = load ptr, ptr %24, align 8, !dbg !532
  %26 = call ptr @get_suffix(ptr noundef %22, ptr noundef %25), !dbg !533
  store ptr %26, ptr %13, align 8, !dbg !529
  %27 = load ptr, ptr %13, align 8, !dbg !534
  %28 = icmp eq ptr %27, null, !dbg !536
  br i1 %28, label %29, label %34, !dbg !537

29:                                               ; preds = %21
  %30 = load ptr, ptr %5, align 8, !dbg !538
  %31 = load ptr, ptr %6, align 8, !dbg !540
  %32 = getelementptr inbounds %struct.options, ptr %31, i32 0, i32 5, !dbg !541
  %33 = load ptr, ptr %32, align 8, !dbg !541
  call void (ptr, ...) @msg(ptr noundef @.str.7, ptr noundef %30, ptr noundef %33), !dbg !542
  store i32 -2, ptr %11, align 4, !dbg !543
  br label %165, !dbg !544

34:                                               ; preds = %21
  %35 = load ptr, ptr %13, align 8, !dbg !545
  %36 = load ptr, ptr %5, align 8, !dbg !546
  %37 = ptrtoint ptr %35 to i64, !dbg !547
  %38 = ptrtoint ptr %36 to i64, !dbg !547
  %39 = sub i64 %37, %38, !dbg !547
  %40 = add nsw i64 %39, 1, !dbg !548
  %41 = mul i64 %40, 1, !dbg !549
  %42 = call ptr @xmalloc(i64 noundef %41), !dbg !550
  store ptr %42, ptr %7, align 8, !dbg !551
  %43 = load ptr, ptr %7, align 8, !dbg !552
  %44 = load ptr, ptr %5, align 8, !dbg !553
  %45 = load ptr, ptr %13, align 8, !dbg !554
  %46 = load ptr, ptr %5, align 8, !dbg !555
  %47 = ptrtoint ptr %45 to i64, !dbg !556
  %48 = ptrtoint ptr %46 to i64, !dbg !556
  %49 = sub i64 %47, %48, !dbg !556
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %43, ptr align 1 %44, i64 %49, i1 false), !dbg !557
  %50 = load ptr, ptr %7, align 8, !dbg !558
  %51 = load ptr, ptr %13, align 8, !dbg !559
  %52 = load ptr, ptr %5, align 8, !dbg !560
  %53 = ptrtoint ptr %51 to i64, !dbg !561
  %54 = ptrtoint ptr %52 to i64, !dbg !561
  %55 = sub i64 %53, %54, !dbg !561
  %56 = getelementptr inbounds i8, ptr %50, i64 %55, !dbg !558
  store i8 0, ptr %56, align 1, !dbg !562
  br label %57, !dbg !563

57:                                               ; preds = %34, %16, %3
  %58 = load ptr, ptr %5, align 8, !dbg !564
  %59 = call i32 @xopen_for_read(ptr noundef %58, ptr noundef %8), !dbg !565
  store i32 %59, ptr %11, align 4, !dbg !566
  %60 = load i32, ptr %11, align 4, !dbg !567
  %61 = icmp ne i32 %60, 0, !dbg !569
  br i1 %61, label %62, label %63, !dbg !570

62:                                               ; preds = %57
  br label %163, !dbg !571

63:                                               ; preds = %57
  %64 = load ptr, ptr %6, align 8, !dbg !572
  %65 = getelementptr inbounds %struct.options, ptr %64, i32 0, i32 2, !dbg !574
  %66 = load i8, ptr %65, align 2, !dbg !574
  %67 = trunc i8 %66 to i1, !dbg !574
  br i1 %67, label %74, label %68, !dbg !575

68:                                               ; preds = %63
  %69 = getelementptr inbounds %struct.file_stream, ptr %8, i32 0, i32 0, !dbg !576
  %70 = load i32, ptr %69, align 8, !dbg !576
  %71 = call i32 @isatty(i32 noundef %70) #7, !dbg !577
  %72 = icmp ne i32 %71, 0, !dbg !577
  br i1 %72, label %73, label %74, !dbg !578

73:                                               ; preds = %68
  call void (ptr, ...) @msg(ptr noundef @.str.8), !dbg !579
  store i32 -1, ptr %11, align 4, !dbg !581
  br label %144, !dbg !582

74:                                               ; preds = %68, %63
  %75 = load ptr, ptr %6, align 8, !dbg !583
  %76 = getelementptr inbounds %struct.options, ptr %75, i32 0, i32 2, !dbg !584
  %77 = load i8, ptr %76, align 2, !dbg !584
  %78 = trunc i8 %77 to i1, !dbg !584
  br i1 %78, label %90, label %79, !dbg !585

79:                                               ; preds = %74
  %80 = load ptr, ptr %6, align 8, !dbg !586
  %81 = getelementptr inbounds %struct.options, ptr %80, i32 0, i32 3, !dbg !587
  %82 = load i8, ptr %81, align 1, !dbg !587
  %83 = trunc i8 %82 to i1, !dbg !587
  br i1 %83, label %90, label %84, !dbg !588

84:                                               ; preds = %79
  %85 = load ptr, ptr %5, align 8, !dbg !589
  %86 = icmp eq ptr %85, null, !dbg !590
  br i1 %86, label %90, label %87, !dbg !591

87:                                               ; preds = %84
  %88 = load ptr, ptr %7, align 8, !dbg !592
  %89 = icmp eq ptr %88, null, !dbg !593
  br label %90, !dbg !591

90:                                               ; preds = %87, %84, %79, %74
  %91 = phi i1 [ true, %84 ], [ true, %79 ], [ true, %74 ], [ %89, %87 ]
  %92 = call i32 @stat_file(ptr noundef %8, ptr noundef %10, i1 noundef zeroext %91), !dbg !594
  store i32 %92, ptr %11, align 4, !dbg !595
  %93 = load i32, ptr %11, align 4, !dbg !596
  %94 = icmp ne i32 %93, 0, !dbg !598
  br i1 %94, label %95, label %96, !dbg !599

95:                                               ; preds = %90
  br label %144, !dbg !600

96:                                               ; preds = %90
  %97 = load ptr, ptr %7, align 8, !dbg !601
  %98 = load ptr, ptr %6, align 8, !dbg !602
  %99 = getelementptr inbounds %struct.options, ptr %98, i32 0, i32 2, !dbg !603
  %100 = load i8, ptr %99, align 2, !dbg !603
  %101 = trunc i8 %100 to i1, !dbg !603
  %102 = call i32 @xopen_for_write(ptr noundef %97, i1 noundef zeroext %101, ptr noundef %9), !dbg !604
  store i32 %102, ptr %11, align 4, !dbg !605
  %103 = load i32, ptr %11, align 4, !dbg !606
  %104 = icmp ne i32 %103, 0, !dbg !608
  br i1 %104, label %105, label %106, !dbg !609

105:                                              ; preds = %96
  br label %144, !dbg !610

106:                                              ; preds = %96
  %107 = getelementptr inbounds %struct.stat, ptr %10, i32 0, i32 8, !dbg !611
  %108 = load i64, ptr %107, align 8, !dbg !611
  %109 = call i32 @map_file_contents(ptr noundef %8, i64 noundef %108), !dbg !612
  store i32 %109, ptr %11, align 4, !dbg !613
  %110 = load i32, ptr %11, align 4, !dbg !614
  %111 = icmp ne i32 %110, 0, !dbg !616
  br i1 %111, label %112, label %113, !dbg !617

112:                                              ; preds = %106
  br label %128, !dbg !618

113:                                              ; preds = %106
  %114 = load ptr, ptr %4, align 8, !dbg !619
  %115 = call i32 @do_decompress(ptr noundef %114, ptr noundef %8, ptr noundef %9), !dbg !620
  store i32 %115, ptr %11, align 4, !dbg !621
  %116 = load i32, ptr %11, align 4, !dbg !622
  %117 = icmp ne i32 %116, 0, !dbg !624
  br i1 %117, label %118, label %119, !dbg !625

118:                                              ; preds = %113
  br label %128, !dbg !626

119:                                              ; preds = %113
  %120 = load ptr, ptr %5, align 8, !dbg !627
  %121 = icmp ne ptr %120, null, !dbg !629
  br i1 %121, label %122, label %127, !dbg !630

122:                                              ; preds = %119
  %123 = load ptr, ptr %7, align 8, !dbg !631
  %124 = icmp ne ptr %123, null, !dbg !632
  br i1 %124, label %125, label %127, !dbg !633

125:                                              ; preds = %122
  %126 = load ptr, ptr %7, align 8, !dbg !634
  call void @restore_metadata(ptr noundef %9, ptr noundef %126, ptr noundef %10), !dbg !635
  br label %127, !dbg !635

127:                                              ; preds = %125, %122, %119
  store i32 0, ptr %11, align 4, !dbg !636
  br label %128, !dbg !637

128:                                              ; preds = %127, %118, %112
  call void @llvm.dbg.label(metadata !638), !dbg !639
  %129 = call i32 @xclose(ptr noundef %9), !dbg !640
  store i32 %129, ptr %12, align 4, !dbg !641
  %130 = load i32, ptr %11, align 4, !dbg !642
  %131 = icmp eq i32 %130, 0, !dbg !644
  br i1 %131, label %132, label %134, !dbg !645

132:                                              ; preds = %128
  %133 = load i32, ptr %12, align 4, !dbg !646
  store i32 %133, ptr %11, align 4, !dbg !647
  br label %134, !dbg !648

134:                                              ; preds = %132, %128
  %135 = load i32, ptr %11, align 4, !dbg !649
  %136 = icmp ne i32 %135, 0, !dbg !651
  br i1 %136, label %137, label %143, !dbg !652

137:                                              ; preds = %134
  %138 = load ptr, ptr %7, align 8, !dbg !653
  %139 = icmp ne ptr %138, null, !dbg !654
  br i1 %139, label %140, label %143, !dbg !655

140:                                              ; preds = %137
  %141 = load ptr, ptr %7, align 8, !dbg !656
  %142 = call i32 @unlink(ptr noundef %141) #7, !dbg !657
  br label %143, !dbg !657

143:                                              ; preds = %140, %137, %134
  br label %144, !dbg !658

144:                                              ; preds = %143, %105, %95, %73
  call void @llvm.dbg.label(metadata !659), !dbg !660
  %145 = call i32 @xclose(ptr noundef %8), !dbg !661
  %146 = load i32, ptr %11, align 4, !dbg !662
  %147 = icmp eq i32 %146, 0, !dbg !664
  br i1 %147, label %148, label %162, !dbg !665

148:                                              ; preds = %144
  %149 = load ptr, ptr %5, align 8, !dbg !666
  %150 = icmp ne ptr %149, null, !dbg !667
  br i1 %150, label %151, label %162, !dbg !668

151:                                              ; preds = %148
  %152 = load ptr, ptr %7, align 8, !dbg !669
  %153 = icmp ne ptr %152, null, !dbg !670
  br i1 %153, label %154, label %162, !dbg !671

154:                                              ; preds = %151
  %155 = load ptr, ptr %6, align 8, !dbg !672
  %156 = getelementptr inbounds %struct.options, ptr %155, i32 0, i32 3, !dbg !673
  %157 = load i8, ptr %156, align 1, !dbg !673
  %158 = trunc i8 %157 to i1, !dbg !673
  br i1 %158, label %162, label %159, !dbg !674

159:                                              ; preds = %154
  %160 = load ptr, ptr %5, align 8, !dbg !675
  %161 = call i32 @unlink(ptr noundef %160) #7, !dbg !676
  br label %162, !dbg !676

162:                                              ; preds = %159, %154, %151, %148, %144
  br label %163, !dbg !673

163:                                              ; preds = %162, %62
  call void @llvm.dbg.label(metadata !677), !dbg !678
  %164 = load ptr, ptr %7, align 8, !dbg !679
  call void @free(ptr noundef %164) #7, !dbg !680
  br label %165, !dbg !680

165:                                              ; preds = %163, %29
  call void @llvm.dbg.label(metadata !681), !dbg !682
  %166 = load i32, ptr %11, align 4, !dbg !683
  ret i32 %166, !dbg !684
}

declare void @libdeflate_free_decompressor(ptr noundef) #2

declare ptr @alloc_compressor(i32 noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @compress_file(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 !dbg !685 {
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
  call void @llvm.dbg.declare(metadata ptr %4, metadata !688, metadata !DIExpression()), !dbg !689
  store ptr %1, ptr %5, align 8
  call void @llvm.dbg.declare(metadata ptr %5, metadata !690, metadata !DIExpression()), !dbg !691
  store ptr %2, ptr %6, align 8
  call void @llvm.dbg.declare(metadata ptr %6, metadata !692, metadata !DIExpression()), !dbg !693
  call void @llvm.dbg.declare(metadata ptr %7, metadata !694, metadata !DIExpression()), !dbg !695
  store ptr null, ptr %7, align 8, !dbg !695
  call void @llvm.dbg.declare(metadata ptr %8, metadata !696, metadata !DIExpression()), !dbg !697
  call void @llvm.dbg.declare(metadata ptr %9, metadata !698, metadata !DIExpression()), !dbg !699
  call void @llvm.dbg.declare(metadata ptr %10, metadata !700, metadata !DIExpression()), !dbg !701
  call void @llvm.dbg.declare(metadata ptr %11, metadata !702, metadata !DIExpression()), !dbg !703
  call void @llvm.dbg.declare(metadata ptr %12, metadata !704, metadata !DIExpression()), !dbg !705
  %15 = load ptr, ptr %5, align 8, !dbg !706
  %16 = icmp ne ptr %15, null, !dbg !708
  br i1 %16, label %17, label %62, !dbg !709

17:                                               ; preds = %3
  %18 = load ptr, ptr %6, align 8, !dbg !710
  %19 = getelementptr inbounds %struct.options, ptr %18, i32 0, i32 0, !dbg !711
  %20 = load i8, ptr %19, align 8, !dbg !711
  %21 = trunc i8 %20 to i1, !dbg !711
  br i1 %21, label %62, label %22, !dbg !712

22:                                               ; preds = %17
  call void @llvm.dbg.declare(metadata ptr %13, metadata !713, metadata !DIExpression()), !dbg !715
  call void @llvm.dbg.declare(metadata ptr %14, metadata !716, metadata !DIExpression()), !dbg !717
  %23 = load ptr, ptr %6, align 8, !dbg !718
  %24 = getelementptr inbounds %struct.options, ptr %23, i32 0, i32 2, !dbg !720
  %25 = load i8, ptr %24, align 2, !dbg !720
  %26 = trunc i8 %25 to i1, !dbg !720
  br i1 %26, label %38, label %27, !dbg !721

27:                                               ; preds = %22
  %28 = load ptr, ptr %5, align 8, !dbg !722
  %29 = load ptr, ptr %6, align 8, !dbg !723
  %30 = getelementptr inbounds %struct.options, ptr %29, i32 0, i32 5, !dbg !724
  %31 = load ptr, ptr %30, align 8, !dbg !724
  %32 = call zeroext i1 @has_suffix(ptr noundef %28, ptr noundef %31), !dbg !725
  br i1 %32, label %33, label %38, !dbg !726

33:                                               ; preds = %27
  %34 = load ptr, ptr %5, align 8, !dbg !727
  %35 = load ptr, ptr %6, align 8, !dbg !729
  %36 = getelementptr inbounds %struct.options, ptr %35, i32 0, i32 5, !dbg !730
  %37 = load ptr, ptr %36, align 8, !dbg !730
  call void (ptr, ...) @msg(ptr noundef @.str.21, ptr noundef %34, ptr noundef %37), !dbg !731
  store i32 -2, ptr %11, align 4, !dbg !732
  br label %170, !dbg !733

38:                                               ; preds = %27, %22
  %39 = load ptr, ptr %5, align 8, !dbg !734
  %40 = call i64 @strlen(ptr noundef %39) #6, !dbg !735
  store i64 %40, ptr %13, align 8, !dbg !736
  %41 = load ptr, ptr %6, align 8, !dbg !737
  %42 = getelementptr inbounds %struct.options, ptr %41, i32 0, i32 5, !dbg !738
  %43 = load ptr, ptr %42, align 8, !dbg !738
  %44 = call i64 @strlen(ptr noundef %43) #6, !dbg !739
  store i64 %44, ptr %14, align 8, !dbg !740
  %45 = load i64, ptr %13, align 8, !dbg !741
  %46 = load i64, ptr %14, align 8, !dbg !742
  %47 = add i64 %45, %46, !dbg !743
  %48 = add i64 %47, 1, !dbg !744
  %49 = mul i64 %48, 1, !dbg !745
  %50 = call ptr @xmalloc(i64 noundef %49), !dbg !746
  store ptr %50, ptr %7, align 8, !dbg !747
  %51 = load ptr, ptr %7, align 8, !dbg !748
  %52 = load ptr, ptr %5, align 8, !dbg !749
  %53 = load i64, ptr %13, align 8, !dbg !750
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %51, ptr align 1 %52, i64 %53, i1 false), !dbg !751
  %54 = load ptr, ptr %7, align 8, !dbg !752
  %55 = load i64, ptr %13, align 8, !dbg !753
  %56 = getelementptr inbounds i8, ptr %54, i64 %55, !dbg !752
  %57 = load ptr, ptr %6, align 8, !dbg !754
  %58 = getelementptr inbounds %struct.options, ptr %57, i32 0, i32 5, !dbg !755
  %59 = load ptr, ptr %58, align 8, !dbg !755
  %60 = load i64, ptr %14, align 8, !dbg !756
  %61 = add i64 %60, 1, !dbg !757
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %56, ptr align 1 %59, i64 %61, i1 false), !dbg !758
  br label %62, !dbg !759

62:                                               ; preds = %38, %17, %3
  %63 = load ptr, ptr %5, align 8, !dbg !760
  %64 = call i32 @xopen_for_read(ptr noundef %63, ptr noundef %8), !dbg !761
  store i32 %64, ptr %11, align 4, !dbg !762
  %65 = load i32, ptr %11, align 4, !dbg !763
  %66 = icmp ne i32 %65, 0, !dbg !765
  br i1 %66, label %67, label %68, !dbg !766

67:                                               ; preds = %62
  br label %168, !dbg !767

68:                                               ; preds = %62
  %69 = load ptr, ptr %6, align 8, !dbg !768
  %70 = getelementptr inbounds %struct.options, ptr %69, i32 0, i32 2, !dbg !769
  %71 = load i8, ptr %70, align 2, !dbg !769
  %72 = trunc i8 %71 to i1, !dbg !769
  br i1 %72, label %84, label %73, !dbg !770

73:                                               ; preds = %68
  %74 = load ptr, ptr %6, align 8, !dbg !771
  %75 = getelementptr inbounds %struct.options, ptr %74, i32 0, i32 3, !dbg !772
  %76 = load i8, ptr %75, align 1, !dbg !772
  %77 = trunc i8 %76 to i1, !dbg !772
  br i1 %77, label %84, label %78, !dbg !773

78:                                               ; preds = %73
  %79 = load ptr, ptr %5, align 8, !dbg !774
  %80 = icmp eq ptr %79, null, !dbg !775
  br i1 %80, label %84, label %81, !dbg !776

81:                                               ; preds = %78
  %82 = load ptr, ptr %7, align 8, !dbg !777
  %83 = icmp eq ptr %82, null, !dbg !778
  br label %84, !dbg !776

84:                                               ; preds = %81, %78, %73, %68
  %85 = phi i1 [ true, %78 ], [ true, %73 ], [ true, %68 ], [ %83, %81 ]
  %86 = call i32 @stat_file(ptr noundef %8, ptr noundef %10, i1 noundef zeroext %85), !dbg !779
  store i32 %86, ptr %11, align 4, !dbg !780
  %87 = load i32, ptr %11, align 4, !dbg !781
  %88 = icmp ne i32 %87, 0, !dbg !783
  br i1 %88, label %89, label %90, !dbg !784

89:                                               ; preds = %84
  br label %149, !dbg !785

90:                                               ; preds = %84
  %91 = load ptr, ptr %7, align 8, !dbg !786
  %92 = load ptr, ptr %6, align 8, !dbg !787
  %93 = getelementptr inbounds %struct.options, ptr %92, i32 0, i32 2, !dbg !788
  %94 = load i8, ptr %93, align 2, !dbg !788
  %95 = trunc i8 %94 to i1, !dbg !788
  %96 = call i32 @xopen_for_write(ptr noundef %91, i1 noundef zeroext %95, ptr noundef %9), !dbg !789
  store i32 %96, ptr %11, align 4, !dbg !790
  %97 = load i32, ptr %11, align 4, !dbg !791
  %98 = icmp ne i32 %97, 0, !dbg !793
  br i1 %98, label %99, label %100, !dbg !794

99:                                               ; preds = %90
  br label %149, !dbg !795

100:                                              ; preds = %90
  %101 = load ptr, ptr %6, align 8, !dbg !796
  %102 = getelementptr inbounds %struct.options, ptr %101, i32 0, i32 2, !dbg !798
  %103 = load i8, ptr %102, align 2, !dbg !798
  %104 = trunc i8 %103 to i1, !dbg !798
  br i1 %104, label %111, label %105, !dbg !799

105:                                              ; preds = %100
  %106 = getelementptr inbounds %struct.file_stream, ptr %9, i32 0, i32 0, !dbg !800
  %107 = load i32, ptr %106, align 8, !dbg !800
  %108 = call i32 @isatty(i32 noundef %107) #7, !dbg !801
  %109 = icmp ne i32 %108, 0, !dbg !801
  br i1 %109, label %110, label %111, !dbg !802

110:                                              ; preds = %105
  call void (ptr, ...) @msg(ptr noundef @.str.22), !dbg !803
  store i32 -1, ptr %11, align 4, !dbg !805
  br label %133, !dbg !806

111:                                              ; preds = %105, %100
  %112 = getelementptr inbounds %struct.stat, ptr %10, i32 0, i32 8, !dbg !807
  %113 = load i64, ptr %112, align 8, !dbg !807
  %114 = call i32 @map_file_contents(ptr noundef %8, i64 noundef %113), !dbg !808
  store i32 %114, ptr %11, align 4, !dbg !809
  %115 = load i32, ptr %11, align 4, !dbg !810
  %116 = icmp ne i32 %115, 0, !dbg !810
  br i1 %116, label %117, label %118, !dbg !812

117:                                              ; preds = %111
  br label %133, !dbg !813

118:                                              ; preds = %111
  %119 = load ptr, ptr %4, align 8, !dbg !814
  %120 = call i32 @do_compress(ptr noundef %119, ptr noundef %8, ptr noundef %9), !dbg !815
  store i32 %120, ptr %11, align 4, !dbg !816
  %121 = load i32, ptr %11, align 4, !dbg !817
  %122 = icmp ne i32 %121, 0, !dbg !819
  br i1 %122, label %123, label %124, !dbg !820

123:                                              ; preds = %118
  br label %133, !dbg !821

124:                                              ; preds = %118
  %125 = load ptr, ptr %5, align 8, !dbg !822
  %126 = icmp ne ptr %125, null, !dbg !824
  br i1 %126, label %127, label %132, !dbg !825

127:                                              ; preds = %124
  %128 = load ptr, ptr %7, align 8, !dbg !826
  %129 = icmp ne ptr %128, null, !dbg !827
  br i1 %129, label %130, label %132, !dbg !828

130:                                              ; preds = %127
  %131 = load ptr, ptr %7, align 8, !dbg !829
  call void @restore_metadata(ptr noundef %9, ptr noundef %131, ptr noundef %10), !dbg !830
  br label %132, !dbg !830

132:                                              ; preds = %130, %127, %124
  store i32 0, ptr %11, align 4, !dbg !831
  br label %133, !dbg !832

133:                                              ; preds = %132, %123, %117, %110
  call void @llvm.dbg.label(metadata !833), !dbg !834
  %134 = call i32 @xclose(ptr noundef %9), !dbg !835
  store i32 %134, ptr %12, align 4, !dbg !836
  %135 = load i32, ptr %11, align 4, !dbg !837
  %136 = icmp eq i32 %135, 0, !dbg !839
  br i1 %136, label %137, label %139, !dbg !840

137:                                              ; preds = %133
  %138 = load i32, ptr %12, align 4, !dbg !841
  store i32 %138, ptr %11, align 4, !dbg !842
  br label %139, !dbg !843

139:                                              ; preds = %137, %133
  %140 = load i32, ptr %11, align 4, !dbg !844
  %141 = icmp ne i32 %140, 0, !dbg !846
  br i1 %141, label %142, label %148, !dbg !847

142:                                              ; preds = %139
  %143 = load ptr, ptr %7, align 8, !dbg !848
  %144 = icmp ne ptr %143, null, !dbg !849
  br i1 %144, label %145, label %148, !dbg !850

145:                                              ; preds = %142
  %146 = load ptr, ptr %7, align 8, !dbg !851
  %147 = call i32 @unlink(ptr noundef %146) #7, !dbg !852
  br label %148, !dbg !852

148:                                              ; preds = %145, %142, %139
  br label %149, !dbg !853

149:                                              ; preds = %148, %99, %89
  call void @llvm.dbg.label(metadata !854), !dbg !855
  %150 = call i32 @xclose(ptr noundef %8), !dbg !856
  %151 = load i32, ptr %11, align 4, !dbg !857
  %152 = icmp eq i32 %151, 0, !dbg !859
  br i1 %152, label %153, label %167, !dbg !860

153:                                              ; preds = %149
  %154 = load ptr, ptr %5, align 8, !dbg !861
  %155 = icmp ne ptr %154, null, !dbg !862
  br i1 %155, label %156, label %167, !dbg !863

156:                                              ; preds = %153
  %157 = load ptr, ptr %7, align 8, !dbg !864
  %158 = icmp ne ptr %157, null, !dbg !865
  br i1 %158, label %159, label %167, !dbg !866

159:                                              ; preds = %156
  %160 = load ptr, ptr %6, align 8, !dbg !867
  %161 = getelementptr inbounds %struct.options, ptr %160, i32 0, i32 3, !dbg !868
  %162 = load i8, ptr %161, align 1, !dbg !868
  %163 = trunc i8 %162 to i1, !dbg !868
  br i1 %163, label %167, label %164, !dbg !869

164:                                              ; preds = %159
  %165 = load ptr, ptr %5, align 8, !dbg !870
  %166 = call i32 @unlink(ptr noundef %165) #7, !dbg !871
  br label %167, !dbg !871

167:                                              ; preds = %164, %159, %156, %153, %149
  br label %168, !dbg !868

168:                                              ; preds = %167, %67
  call void @llvm.dbg.label(metadata !872), !dbg !873
  %169 = load ptr, ptr %7, align 8, !dbg !874
  call void @free(ptr noundef %169) #7, !dbg !875
  br label %170, !dbg !875

170:                                              ; preds = %168, %33
  call void @llvm.dbg.label(metadata !876), !dbg !877
  %171 = load i32, ptr %11, align 4, !dbg !878
  ret i32 %171, !dbg !879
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
  %6 = alloca i64, align 8
  %7 = alloca i64, align 8
  %8 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  call void @llvm.dbg.declare(metadata ptr %4, metadata !883, metadata !DIExpression()), !dbg !884
  store ptr %1, ptr %5, align 8
  call void @llvm.dbg.declare(metadata ptr %5, metadata !885, metadata !DIExpression()), !dbg !886
  call void @llvm.dbg.declare(metadata ptr %6, metadata !887, metadata !DIExpression()), !dbg !888
  %9 = load ptr, ptr %4, align 8, !dbg !889
  %10 = call i64 @strlen(ptr noundef %9) #6, !dbg !890
  store i64 %10, ptr %6, align 8, !dbg !888
  call void @llvm.dbg.declare(metadata ptr %7, metadata !891, metadata !DIExpression()), !dbg !892
  %11 = load ptr, ptr %5, align 8, !dbg !893
  %12 = call i64 @strlen(ptr noundef %11) #6, !dbg !894
  store i64 %12, ptr %7, align 8, !dbg !892
  call void @llvm.dbg.declare(metadata ptr %8, metadata !895, metadata !DIExpression()), !dbg !896
  %13 = load i64, ptr %6, align 8, !dbg !897
  %14 = load i64, ptr %7, align 8, !dbg !899
  %15 = icmp ule i64 %13, %14, !dbg !900
  br i1 %15, label %16, label %17, !dbg !901

16:                                               ; preds = %2
  store ptr null, ptr %3, align 8, !dbg !902
  br label %30, !dbg !902

17:                                               ; preds = %2
  %18 = load ptr, ptr %4, align 8, !dbg !903
  %19 = load i64, ptr %6, align 8, !dbg !904
  %20 = load i64, ptr %7, align 8, !dbg !905
  %21 = sub i64 %19, %20, !dbg !906
  %22 = getelementptr inbounds i8, ptr %18, i64 %21, !dbg !903
  store ptr %22, ptr %8, align 8, !dbg !907
  %23 = load ptr, ptr %8, align 8, !dbg !908
  %24 = load ptr, ptr %5, align 8, !dbg !910
  %25 = call i32 @strcmp(ptr noundef %23, ptr noundef %24) #6, !dbg !911
  %26 = icmp eq i32 %25, 0, !dbg !912
  br i1 %26, label %27, label %29, !dbg !913

27:                                               ; preds = %17
  %28 = load ptr, ptr %8, align 8, !dbg !914
  store ptr %28, ptr %3, align 8, !dbg !915
  br label %30, !dbg !915

29:                                               ; preds = %17
  store ptr null, ptr %3, align 8, !dbg !916
  br label %30, !dbg !916

30:                                               ; preds = %29, %27, %16
  %31 = load ptr, ptr %3, align 8, !dbg !917
  ret ptr %31, !dbg !917
}

declare ptr @xmalloc(i64 noundef) #2

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #4

declare i32 @xopen_for_read(ptr noundef, ptr noundef) #2

; Function Attrs: nounwind
declare i32 @isatty(i32 noundef) #5

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @stat_file(ptr noundef %0, ptr noundef %1, i1 noundef zeroext %2) #0 !dbg !918 {
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i8, align 1
  store ptr %0, ptr %5, align 8
  call void @llvm.dbg.declare(metadata ptr %5, metadata !923, metadata !DIExpression()), !dbg !924
  store ptr %1, ptr %6, align 8
  call void @llvm.dbg.declare(metadata ptr %6, metadata !925, metadata !DIExpression()), !dbg !926
  %8 = zext i1 %2 to i8
  store i8 %8, ptr %7, align 1
  call void @llvm.dbg.declare(metadata ptr %7, metadata !927, metadata !DIExpression()), !dbg !928
  %9 = load ptr, ptr %5, align 8, !dbg !929
  %10 = getelementptr inbounds %struct.file_stream, ptr %9, i32 0, i32 0, !dbg !931
  %11 = load i32, ptr %10, align 8, !dbg !931
  %12 = load ptr, ptr %6, align 8, !dbg !932
  %13 = call i32 @fstat64(i32 noundef %11, ptr noundef %12) #7, !dbg !933
  %14 = icmp ne i32 %13, 0, !dbg !934
  br i1 %14, label %15, label %19, !dbg !935

15:                                               ; preds = %3
  %16 = load ptr, ptr %5, align 8, !dbg !936
  %17 = getelementptr inbounds %struct.file_stream, ptr %16, i32 0, i32 1, !dbg !938
  %18 = load ptr, ptr %17, align 8, !dbg !938
  call void (ptr, ...) @msg(ptr noundef @.str.9, ptr noundef %18), !dbg !939
  store i32 -1, ptr %4, align 4, !dbg !940
  br label %54, !dbg !940

19:                                               ; preds = %3
  %20 = load ptr, ptr %6, align 8, !dbg !941
  %21 = getelementptr inbounds %struct.stat, ptr %20, i32 0, i32 3, !dbg !941
  %22 = load i32, ptr %21, align 8, !dbg !941
  %23 = and i32 %22, 61440, !dbg !941
  %24 = icmp eq i32 %23, 32768, !dbg !941
  br i1 %24, label %41, label %25, !dbg !943

25:                                               ; preds = %19
  %26 = load ptr, ptr %5, align 8, !dbg !944
  %27 = getelementptr inbounds %struct.file_stream, ptr %26, i32 0, i32 2, !dbg !945
  %28 = load i8, ptr %27, align 8, !dbg !945
  %29 = trunc i8 %28 to i1, !dbg !945
  br i1 %29, label %41, label %30, !dbg !946

30:                                               ; preds = %25
  %31 = load ptr, ptr %5, align 8, !dbg !947
  %32 = getelementptr inbounds %struct.file_stream, ptr %31, i32 0, i32 1, !dbg !949
  %33 = load ptr, ptr %32, align 8, !dbg !949
  %34 = load ptr, ptr %6, align 8, !dbg !950
  %35 = getelementptr inbounds %struct.stat, ptr %34, i32 0, i32 3, !dbg !950
  %36 = load i32, ptr %35, align 8, !dbg !950
  %37 = and i32 %36, 61440, !dbg !950
  %38 = icmp eq i32 %37, 16384, !dbg !950
  %39 = zext i1 %38 to i64, !dbg !950
  %40 = select i1 %38, ptr @.str.11, ptr @.str.12, !dbg !950
  call void (ptr, ...) @msg(ptr noundef @.str.10, ptr noundef %33, ptr noundef %40), !dbg !951
  store i32 -2, ptr %4, align 4, !dbg !952
  br label %54, !dbg !952

41:                                               ; preds = %25, %19
  %42 = load ptr, ptr %6, align 8, !dbg !953
  %43 = getelementptr inbounds %struct.stat, ptr %42, i32 0, i32 2, !dbg !955
  %44 = load i64, ptr %43, align 8, !dbg !955
  %45 = icmp ugt i64 %44, 1, !dbg !956
  br i1 %45, label %46, label %53, !dbg !957

46:                                               ; preds = %41
  %47 = load i8, ptr %7, align 1, !dbg !958
  %48 = trunc i8 %47 to i1, !dbg !958
  br i1 %48, label %53, label %49, !dbg !959

49:                                               ; preds = %46
  %50 = load ptr, ptr %5, align 8, !dbg !960
  %51 = getelementptr inbounds %struct.file_stream, ptr %50, i32 0, i32 1, !dbg !962
  %52 = load ptr, ptr %51, align 8, !dbg !962
  call void (ptr, ...) @msg(ptr noundef @.str.13, ptr noundef %52), !dbg !963
  store i32 -2, ptr %4, align 4, !dbg !964
  br label %54, !dbg !964

53:                                               ; preds = %46, %41
  store i32 0, ptr %4, align 4, !dbg !965
  br label %54, !dbg !965

54:                                               ; preds = %53, %49, %30, %15
  %55 = load i32, ptr %4, align 4, !dbg !966
  ret i32 %55, !dbg !966
}

declare i32 @xopen_for_write(ptr noundef, i1 noundef zeroext, ptr noundef) #2

declare i32 @map_file_contents(ptr noundef, i64 noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @do_decompress(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 !dbg !967 {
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
  call void @llvm.dbg.declare(metadata ptr %4, metadata !970, metadata !DIExpression()), !dbg !971
  store ptr %1, ptr %5, align 8
  call void @llvm.dbg.declare(metadata ptr %5, metadata !972, metadata !DIExpression()), !dbg !973
  store ptr %2, ptr %6, align 8
  call void @llvm.dbg.declare(metadata ptr %6, metadata !974, metadata !DIExpression()), !dbg !975
  call void @llvm.dbg.declare(metadata ptr %7, metadata !976, metadata !DIExpression()), !dbg !983
  %13 = load ptr, ptr %5, align 8, !dbg !984
  %14 = getelementptr inbounds %struct.file_stream, ptr %13, i32 0, i32 4, !dbg !985
  %15 = load ptr, ptr %14, align 8, !dbg !985
  store ptr %15, ptr %7, align 8, !dbg !983
  call void @llvm.dbg.declare(metadata ptr %8, metadata !986, metadata !DIExpression()), !dbg !987
  %16 = load ptr, ptr %5, align 8, !dbg !988
  %17 = getelementptr inbounds %struct.file_stream, ptr %16, i32 0, i32 5, !dbg !989
  %18 = load i64, ptr %17, align 8, !dbg !989
  store i64 %18, ptr %8, align 8, !dbg !987
  call void @llvm.dbg.declare(metadata ptr %9, metadata !990, metadata !DIExpression()), !dbg !991
  store ptr null, ptr %9, align 8, !dbg !991
  call void @llvm.dbg.declare(metadata ptr %10, metadata !992, metadata !DIExpression()), !dbg !993
  call void @llvm.dbg.declare(metadata ptr %11, metadata !994, metadata !DIExpression()), !dbg !995
  call void @llvm.dbg.declare(metadata ptr %12, metadata !996, metadata !DIExpression()), !dbg !997
  %19 = load i64, ptr %8, align 8, !dbg !998
  %20 = icmp ult i64 %19, 4, !dbg !1000
  br i1 %20, label %21, label %25, !dbg !1001

21:                                               ; preds = %3
  %22 = load ptr, ptr %5, align 8, !dbg !1002
  %23 = getelementptr inbounds %struct.file_stream, ptr %22, i32 0, i32 1, !dbg !1004
  %24 = load ptr, ptr %23, align 8, !dbg !1004
  call void (ptr, ...) @msg(ptr noundef @.str.14, ptr noundef %24), !dbg !1005
  store i32 -1, ptr %12, align 4, !dbg !1006
  br label %65, !dbg !1007

25:                                               ; preds = %3
  %26 = load ptr, ptr %7, align 8, !dbg !1008
  %27 = load i64, ptr %8, align 8, !dbg !1009
  %28 = sub i64 %27, 4, !dbg !1010
  %29 = getelementptr inbounds i8, ptr %26, i64 %28, !dbg !1008
  %30 = call i32 @load_u32_gzip(ptr noundef %29), !dbg !1011
  %31 = zext i32 %30 to i64, !dbg !1011
  store i64 %31, ptr %10, align 8, !dbg !1012
  %32 = load i64, ptr %10, align 8, !dbg !1013
  %33 = call ptr @xmalloc(i64 noundef %32), !dbg !1014
  store ptr %33, ptr %9, align 8, !dbg !1015
  %34 = load ptr, ptr %9, align 8, !dbg !1016
  %35 = icmp eq ptr %34, null, !dbg !1018
  br i1 %35, label %36, label %40, !dbg !1019

36:                                               ; preds = %25
  %37 = load ptr, ptr %5, align 8, !dbg !1020
  %38 = getelementptr inbounds %struct.file_stream, ptr %37, i32 0, i32 1, !dbg !1022
  %39 = load ptr, ptr %38, align 8, !dbg !1022
  call void (ptr, ...) @msg(ptr noundef @.str.15, ptr noundef %39), !dbg !1023
  store i32 -1, ptr %12, align 4, !dbg !1024
  br label %65, !dbg !1025

40:                                               ; preds = %25
  %41 = load ptr, ptr %4, align 8, !dbg !1026
  %42 = load ptr, ptr %7, align 8, !dbg !1027
  %43 = load i64, ptr %8, align 8, !dbg !1028
  %44 = load ptr, ptr %9, align 8, !dbg !1029
  %45 = load i64, ptr %10, align 8, !dbg !1030
  %46 = call i32 @libdeflate_gzip_decompress(ptr noundef %41, ptr noundef %42, i64 noundef %43, ptr noundef %44, i64 noundef %45, ptr noundef null), !dbg !1031
  store i32 %46, ptr %11, align 4, !dbg !1032
  %47 = load i32, ptr %11, align 4, !dbg !1033
  %48 = icmp eq i32 %47, 3, !dbg !1035
  br i1 %48, label %49, label %53, !dbg !1036

49:                                               ; preds = %40
  %50 = load ptr, ptr %5, align 8, !dbg !1037
  %51 = getelementptr inbounds %struct.file_stream, ptr %50, i32 0, i32 1, !dbg !1039
  %52 = load ptr, ptr %51, align 8, !dbg !1039
  call void (ptr, ...) @msg(ptr noundef @.str.16, ptr noundef %52), !dbg !1040
  store i32 -1, ptr %12, align 4, !dbg !1041
  br label %65, !dbg !1042

53:                                               ; preds = %40
  %54 = load i32, ptr %11, align 4, !dbg !1043
  %55 = icmp ne i32 %54, 0, !dbg !1045
  br i1 %55, label %56, label %60, !dbg !1046

56:                                               ; preds = %53
  %57 = load ptr, ptr %5, align 8, !dbg !1047
  %58 = getelementptr inbounds %struct.file_stream, ptr %57, i32 0, i32 1, !dbg !1049
  %59 = load ptr, ptr %58, align 8, !dbg !1049
  call void (ptr, ...) @msg(ptr noundef @.str.17, ptr noundef %59), !dbg !1050
  store i32 -1, ptr %12, align 4, !dbg !1051
  br label %65, !dbg !1052

60:                                               ; preds = %53
  %61 = load ptr, ptr %6, align 8, !dbg !1053
  %62 = load ptr, ptr %9, align 8, !dbg !1054
  %63 = load i64, ptr %10, align 8, !dbg !1055
  %64 = call i32 @full_write(ptr noundef %61, ptr noundef %62, i64 noundef %63), !dbg !1056
  store i32 %64, ptr %12, align 4, !dbg !1057
  br label %65, !dbg !1058

65:                                               ; preds = %60, %56, %49, %36, %21
  call void @llvm.dbg.label(metadata !1059), !dbg !1060
  %66 = load ptr, ptr %9, align 8, !dbg !1061
  call void @free(ptr noundef %66) #7, !dbg !1062
  %67 = load i32, ptr %12, align 4, !dbg !1063
  ret i32 %67, !dbg !1064
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @restore_metadata(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 !dbg !1065 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  call void @llvm.dbg.declare(metadata ptr %4, metadata !1070, metadata !DIExpression()), !dbg !1071
  store ptr %1, ptr %5, align 8
  call void @llvm.dbg.declare(metadata ptr %5, metadata !1072, metadata !DIExpression()), !dbg !1073
  store ptr %2, ptr %6, align 8
  call void @llvm.dbg.declare(metadata ptr %6, metadata !1074, metadata !DIExpression()), !dbg !1075
  %7 = load ptr, ptr %4, align 8, !dbg !1076
  %8 = load ptr, ptr %6, align 8, !dbg !1077
  call void @restore_mode(ptr noundef %7, ptr noundef %8), !dbg !1078
  %9 = load ptr, ptr %4, align 8, !dbg !1079
  %10 = load ptr, ptr %6, align 8, !dbg !1080
  call void @restore_owner_and_group(ptr noundef %9, ptr noundef %10), !dbg !1081
  %11 = load ptr, ptr %4, align 8, !dbg !1082
  %12 = load ptr, ptr %5, align 8, !dbg !1083
  %13 = load ptr, ptr %6, align 8, !dbg !1084
  call void @restore_timestamps(ptr noundef %11, ptr noundef %12, ptr noundef %13), !dbg !1085
  ret void, !dbg !1086
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.label(metadata) #1

declare i32 @xclose(ptr noundef) #2

; Function Attrs: nounwind
declare i32 @unlink(ptr noundef) #5

; Function Attrs: nounwind
declare void @free(ptr noundef) #5

; Function Attrs: nounwind willreturn memory(read)
declare i64 @strlen(ptr noundef) #3

; Function Attrs: nounwind
declare i32 @fstat64(i32 noundef, ptr noundef) #5

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @load_u32_gzip(ptr noundef %0) #0 !dbg !1087 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  call void @llvm.dbg.declare(metadata ptr %2, metadata !1090, metadata !DIExpression()), !dbg !1091
  %3 = load ptr, ptr %2, align 8, !dbg !1092
  %4 = getelementptr inbounds i8, ptr %3, i64 0, !dbg !1092
  %5 = load i8, ptr %4, align 1, !dbg !1092
  %6 = zext i8 %5 to i32, !dbg !1093
  %7 = shl i32 %6, 0, !dbg !1094
  %8 = load ptr, ptr %2, align 8, !dbg !1095
  %9 = getelementptr inbounds i8, ptr %8, i64 1, !dbg !1095
  %10 = load i8, ptr %9, align 1, !dbg !1095
  %11 = zext i8 %10 to i32, !dbg !1096
  %12 = shl i32 %11, 8, !dbg !1097
  %13 = or i32 %7, %12, !dbg !1098
  %14 = load ptr, ptr %2, align 8, !dbg !1099
  %15 = getelementptr inbounds i8, ptr %14, i64 2, !dbg !1099
  %16 = load i8, ptr %15, align 1, !dbg !1099
  %17 = zext i8 %16 to i32, !dbg !1100
  %18 = shl i32 %17, 16, !dbg !1101
  %19 = or i32 %13, %18, !dbg !1102
  %20 = load ptr, ptr %2, align 8, !dbg !1103
  %21 = getelementptr inbounds i8, ptr %20, i64 3, !dbg !1103
  %22 = load i8, ptr %21, align 1, !dbg !1103
  %23 = zext i8 %22 to i32, !dbg !1104
  %24 = shl i32 %23, 24, !dbg !1105
  %25 = or i32 %19, %24, !dbg !1106
  ret i32 %25, !dbg !1107
}

declare i32 @libdeflate_gzip_decompress(ptr noundef, ptr noundef, i64 noundef, ptr noundef, i64 noundef, ptr noundef) #2

declare i32 @full_write(ptr noundef, ptr noundef, i64 noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define internal void @restore_mode(ptr noundef %0, ptr noundef %1) #0 !dbg !1108 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  call void @llvm.dbg.declare(metadata ptr %3, metadata !1111, metadata !DIExpression()), !dbg !1112
  store ptr %1, ptr %4, align 8
  call void @llvm.dbg.declare(metadata ptr %4, metadata !1113, metadata !DIExpression()), !dbg !1114
  %5 = load ptr, ptr %3, align 8, !dbg !1115
  %6 = getelementptr inbounds %struct.file_stream, ptr %5, i32 0, i32 0, !dbg !1117
  %7 = load i32, ptr %6, align 8, !dbg !1117
  %8 = load ptr, ptr %4, align 8, !dbg !1118
  %9 = getelementptr inbounds %struct.stat, ptr %8, i32 0, i32 3, !dbg !1119
  %10 = load i32, ptr %9, align 8, !dbg !1119
  %11 = call i32 @fchmod(i32 noundef %7, i32 noundef %10) #7, !dbg !1120
  %12 = icmp ne i32 %11, 0, !dbg !1121
  br i1 %12, label %13, label %17, !dbg !1122

13:                                               ; preds = %2
  %14 = load ptr, ptr %3, align 8, !dbg !1123
  %15 = getelementptr inbounds %struct.file_stream, ptr %14, i32 0, i32 1, !dbg !1124
  %16 = load ptr, ptr %15, align 8, !dbg !1124
  call void (ptr, ...) @msg_errno(ptr noundef @.str.18, ptr noundef %16), !dbg !1125
  br label %17, !dbg !1125

17:                                               ; preds = %13, %2
  ret void, !dbg !1126
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @restore_owner_and_group(ptr noundef %0, ptr noundef %1) #0 !dbg !1127 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  call void @llvm.dbg.declare(metadata ptr %3, metadata !1128, metadata !DIExpression()), !dbg !1129
  store ptr %1, ptr %4, align 8
  call void @llvm.dbg.declare(metadata ptr %4, metadata !1130, metadata !DIExpression()), !dbg !1131
  %5 = load ptr, ptr %3, align 8, !dbg !1132
  %6 = getelementptr inbounds %struct.file_stream, ptr %5, i32 0, i32 0, !dbg !1134
  %7 = load i32, ptr %6, align 8, !dbg !1134
  %8 = load ptr, ptr %4, align 8, !dbg !1135
  %9 = getelementptr inbounds %struct.stat, ptr %8, i32 0, i32 4, !dbg !1136
  %10 = load i32, ptr %9, align 4, !dbg !1136
  %11 = load ptr, ptr %4, align 8, !dbg !1137
  %12 = getelementptr inbounds %struct.stat, ptr %11, i32 0, i32 5, !dbg !1138
  %13 = load i32, ptr %12, align 8, !dbg !1138
  %14 = call i32 @fchown(i32 noundef %7, i32 noundef %10, i32 noundef %13) #7, !dbg !1139
  %15 = icmp ne i32 %14, 0, !dbg !1140
  br i1 %15, label %16, label %20, !dbg !1141

16:                                               ; preds = %2
  %17 = load ptr, ptr %3, align 8, !dbg !1142
  %18 = getelementptr inbounds %struct.file_stream, ptr %17, i32 0, i32 1, !dbg !1144
  %19 = load ptr, ptr %18, align 8, !dbg !1144
  call void (ptr, ...) @msg_errno(ptr noundef @.str.19, ptr noundef %19), !dbg !1145
  br label %20, !dbg !1146

20:                                               ; preds = %16, %2
  ret void, !dbg !1147
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @restore_timestamps(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 !dbg !1148 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i32, align 4
  %8 = alloca %struct.utimbuf, align 8
  store ptr %0, ptr %4, align 8
  call void @llvm.dbg.declare(metadata ptr %4, metadata !1149, metadata !DIExpression()), !dbg !1150
  store ptr %1, ptr %5, align 8
  call void @llvm.dbg.declare(metadata ptr %5, metadata !1151, metadata !DIExpression()), !dbg !1152
  store ptr %2, ptr %6, align 8
  call void @llvm.dbg.declare(metadata ptr %6, metadata !1153, metadata !DIExpression()), !dbg !1154
  call void @llvm.dbg.declare(metadata ptr %7, metadata !1155, metadata !DIExpression()), !dbg !1156
  call void @llvm.dbg.declare(metadata ptr %8, metadata !1157, metadata !DIExpression()), !dbg !1163
  %9 = getelementptr inbounds %struct.utimbuf, ptr %8, i32 0, i32 0, !dbg !1164
  %10 = load ptr, ptr %6, align 8, !dbg !1165
  %11 = getelementptr inbounds %struct.stat, ptr %10, i32 0, i32 11, !dbg !1166
  %12 = getelementptr inbounds %struct.timespec, ptr %11, i32 0, i32 0, !dbg !1166
  %13 = load i64, ptr %12, align 8, !dbg !1166
  store i64 %13, ptr %9, align 8, !dbg !1164
  %14 = getelementptr inbounds %struct.utimbuf, ptr %8, i32 0, i32 1, !dbg !1164
  %15 = load ptr, ptr %6, align 8, !dbg !1167
  %16 = getelementptr inbounds %struct.stat, ptr %15, i32 0, i32 12, !dbg !1168
  %17 = getelementptr inbounds %struct.timespec, ptr %16, i32 0, i32 0, !dbg !1168
  %18 = load i64, ptr %17, align 8, !dbg !1168
  store i64 %18, ptr %14, align 8, !dbg !1164
  %19 = load ptr, ptr %5, align 8, !dbg !1169
  %20 = call i32 @utime(ptr noundef %19, ptr noundef %8) #7, !dbg !1170
  store i32 %20, ptr %7, align 4, !dbg !1171
  %21 = load i32, ptr %7, align 4, !dbg !1172
  %22 = icmp ne i32 %21, 0, !dbg !1174
  br i1 %22, label %23, label %27, !dbg !1175

23:                                               ; preds = %3
  %24 = load ptr, ptr %4, align 8, !dbg !1176
  %25 = getelementptr inbounds %struct.file_stream, ptr %24, i32 0, i32 1, !dbg !1177
  %26 = load ptr, ptr %25, align 8, !dbg !1177
  call void (ptr, ...) @msg_errno(ptr noundef @.str.20, ptr noundef %26), !dbg !1178
  br label %27, !dbg !1178

27:                                               ; preds = %23, %3
  ret void, !dbg !1179
}

; Function Attrs: nounwind
declare i32 @fchmod(i32 noundef, i32 noundef) #5

declare void @msg_errno(ptr noundef, ...) #2

; Function Attrs: nounwind
declare i32 @fchown(i32 noundef, i32 noundef, i32 noundef) #5

; Function Attrs: nounwind
declare i32 @utime(ptr noundef, ptr noundef) #5

; Function Attrs: noinline nounwind optnone uwtable
define internal zeroext i1 @has_suffix(ptr noundef %0, ptr noundef %1) #0 !dbg !1180 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  call void @llvm.dbg.declare(metadata ptr %3, metadata !1183, metadata !DIExpression()), !dbg !1184
  store ptr %1, ptr %4, align 8
  call void @llvm.dbg.declare(metadata ptr %4, metadata !1185, metadata !DIExpression()), !dbg !1186
  %5 = load ptr, ptr %3, align 8, !dbg !1187
  %6 = load ptr, ptr %4, align 8, !dbg !1188
  %7 = call ptr @get_suffix(ptr noundef %5, ptr noundef %6), !dbg !1189
  %8 = icmp ne ptr %7, null, !dbg !1190
  ret i1 %8, !dbg !1191
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @do_compress(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 !dbg !1192 {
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
  call void @llvm.dbg.declare(metadata ptr %4, metadata !1195, metadata !DIExpression()), !dbg !1196
  store ptr %1, ptr %5, align 8
  call void @llvm.dbg.declare(metadata ptr %5, metadata !1197, metadata !DIExpression()), !dbg !1198
  store ptr %2, ptr %6, align 8
  call void @llvm.dbg.declare(metadata ptr %6, metadata !1199, metadata !DIExpression()), !dbg !1200
  call void @llvm.dbg.declare(metadata ptr %7, metadata !1201, metadata !DIExpression()), !dbg !1204
  %13 = load ptr, ptr %5, align 8, !dbg !1205
  %14 = getelementptr inbounds %struct.file_stream, ptr %13, i32 0, i32 4, !dbg !1206
  %15 = load ptr, ptr %14, align 8, !dbg !1206
  store ptr %15, ptr %7, align 8, !dbg !1204
  call void @llvm.dbg.declare(metadata ptr %8, metadata !1207, metadata !DIExpression()), !dbg !1208
  %16 = load ptr, ptr %5, align 8, !dbg !1209
  %17 = getelementptr inbounds %struct.file_stream, ptr %16, i32 0, i32 5, !dbg !1210
  %18 = load i64, ptr %17, align 8, !dbg !1210
  store i64 %18, ptr %8, align 8, !dbg !1208
  call void @llvm.dbg.declare(metadata ptr %9, metadata !1211, metadata !DIExpression()), !dbg !1212
  call void @llvm.dbg.declare(metadata ptr %10, metadata !1213, metadata !DIExpression()), !dbg !1214
  call void @llvm.dbg.declare(metadata ptr %11, metadata !1215, metadata !DIExpression()), !dbg !1216
  call void @llvm.dbg.declare(metadata ptr %12, metadata !1217, metadata !DIExpression()), !dbg !1218
  %19 = load ptr, ptr %4, align 8, !dbg !1219
  %20 = load i64, ptr %8, align 8, !dbg !1220
  %21 = call i64 @libdeflate_gzip_compress_bound(ptr noundef %19, i64 noundef %20), !dbg !1221
  store i64 %21, ptr %11, align 8, !dbg !1222
  %22 = load i64, ptr %11, align 8, !dbg !1223
  %23 = call ptr @xmalloc(i64 noundef %22), !dbg !1224
  store ptr %23, ptr %9, align 8, !dbg !1225
  %24 = load ptr, ptr %9, align 8, !dbg !1226
  %25 = icmp eq ptr %24, null, !dbg !1228
  br i1 %25, label %26, label %30, !dbg !1229

26:                                               ; preds = %3
  %27 = load ptr, ptr %5, align 8, !dbg !1230
  %28 = getelementptr inbounds %struct.file_stream, ptr %27, i32 0, i32 1, !dbg !1232
  %29 = load ptr, ptr %28, align 8, !dbg !1232
  call void (ptr, ...) @msg(ptr noundef @.str.15, ptr noundef %29), !dbg !1233
  store i32 -1, ptr %12, align 4, !dbg !1234
  br label %45, !dbg !1235

30:                                               ; preds = %3
  %31 = load ptr, ptr %4, align 8, !dbg !1236
  %32 = load ptr, ptr %7, align 8, !dbg !1237
  %33 = load i64, ptr %8, align 8, !dbg !1238
  %34 = load ptr, ptr %9, align 8, !dbg !1239
  %35 = load i64, ptr %11, align 8, !dbg !1240
  %36 = call i64 @libdeflate_gzip_compress(ptr noundef %31, ptr noundef %32, i64 noundef %33, ptr noundef %34, i64 noundef %35), !dbg !1241
  store i64 %36, ptr %10, align 8, !dbg !1242
  %37 = load i64, ptr %10, align 8, !dbg !1243
  %38 = icmp eq i64 %37, 0, !dbg !1245
  br i1 %38, label %39, label %40, !dbg !1246

39:                                               ; preds = %30
  call void (ptr, ...) @msg(ptr noundef @.str.23), !dbg !1247
  store i32 -1, ptr %12, align 4, !dbg !1249
  br label %45, !dbg !1250

40:                                               ; preds = %30
  %41 = load ptr, ptr %6, align 8, !dbg !1251
  %42 = load ptr, ptr %9, align 8, !dbg !1252
  %43 = load i64, ptr %10, align 8, !dbg !1253
  %44 = call i32 @full_write(ptr noundef %41, ptr noundef %42, i64 noundef %43), !dbg !1254
  store i32 %44, ptr %12, align 4, !dbg !1255
  br label %45, !dbg !1256

45:                                               ; preds = %40, %39, %26
  call void @llvm.dbg.label(metadata !1257), !dbg !1258
  %46 = load ptr, ptr %9, align 8, !dbg !1259
  call void @free(ptr noundef %46) #7, !dbg !1260
  %47 = load i32, ptr %12, align 4, !dbg !1261
  ret i32 %47, !dbg !1262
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

!llvm.dbg.cu = !{!119}
!llvm.module.flags = !{!144, !145, !146, !147, !148}
!llvm.ident = !{!149}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 461, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "programs/gzip.c", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-g3jjxom2/src", checksumkind: CSK_MD5, checksum: "d0d83dea568ff365c2a0a266ae376c80")
!3 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 32, elements: !5)
!4 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!5 = !{!6}
!6 = !DISubrange(count: 4)
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!8 = distinct !DIGlobalVariable(scope: null, file: !2, line: 49, type: !9, isLocal: true, isDefinition: true)
!9 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 288, elements: !10)
!10 = !{!11}
!11 = !DISubrange(count: 36)
!12 = !DIGlobalVariableExpression(var: !13, expr: !DIExpression())
!13 = distinct !DIGlobalVariable(scope: null, file: !2, line: 515, type: !14, isLocal: true, isDefinition: true)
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
!29 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 3832, elements: !30)
!30 = !{!31}
!31 = !DISubrange(count: 479)
!32 = !DIGlobalVariableExpression(var: !33, expr: !DIExpression())
!33 = distinct !DIGlobalVariable(scope: null, file: !2, line: 76, type: !34, isLocal: true, isDefinition: true)
!34 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 2072, elements: !35)
!35 = !{!36}
!36 = !DISubrange(count: 259)
!37 = !DIGlobalVariableExpression(var: !38, expr: !DIExpression())
!38 = distinct !DIGlobalVariable(scope: null, file: !2, line: 313, type: !39, isLocal: true, isDefinition: true)
!39 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 392, elements: !40)
!40 = !{!41}
!41 = !DISubrange(count: 49)
!42 = !DIGlobalVariableExpression(var: !43, expr: !DIExpression())
!43 = distinct !DIGlobalVariable(scope: null, file: !2, line: 328, type: !44, isLocal: true, isDefinition: true)
!44 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 696, elements: !45)
!45 = !{!46}
!46 = !DISubrange(count: 87)
!47 = !DIGlobalVariableExpression(var: !48, expr: !DIExpression())
!48 = distinct !DIGlobalVariable(scope: null, file: !2, line: 224, type: !49, isLocal: true, isDefinition: true)
!49 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 192, elements: !50)
!50 = !{!51}
!51 = !DISubrange(count: 24)
!52 = !DIGlobalVariableExpression(var: !53, expr: !DIExpression())
!53 = distinct !DIGlobalVariable(scope: null, file: !2, line: 229, type: !54, isLocal: true, isDefinition: true)
!54 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 168, elements: !55)
!55 = !{!56}
!56 = !DISubrange(count: 21)
!57 = !DIGlobalVariableExpression(var: !58, expr: !DIExpression())
!58 = distinct !DIGlobalVariable(scope: null, file: !2, line: 230, type: !59, isLocal: true, isDefinition: true)
!59 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 96, elements: !60)
!60 = !{!61}
!61 = !DISubrange(count: 12)
!62 = !DIGlobalVariableExpression(var: !63, expr: !DIExpression())
!63 = distinct !DIGlobalVariable(scope: null, file: !2, line: 231, type: !64, isLocal: true, isDefinition: true)
!64 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 152, elements: !65)
!65 = !{!66}
!66 = !DISubrange(count: 19)
!67 = !DIGlobalVariableExpression(var: !68, expr: !DIExpression())
!68 = distinct !DIGlobalVariable(scope: null, file: !2, line: 236, type: !69, isLocal: true, isDefinition: true)
!69 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 528, elements: !70)
!70 = !{!71}
!71 = !DISubrange(count: 66)
!72 = !DIGlobalVariableExpression(var: !73, expr: !DIExpression())
!73 = distinct !DIGlobalVariable(scope: null, file: !2, line: 180, type: !74, isLocal: true, isDefinition: true)
!74 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 184, elements: !75)
!75 = !{!76}
!76 = !DISubrange(count: 23)
!77 = !DIGlobalVariableExpression(var: !78, expr: !DIExpression())
!78 = distinct !DIGlobalVariable(scope: null, file: !2, line: 189, type: !79, isLocal: true, isDefinition: true)
!79 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 504, elements: !80)
!80 = !{!81}
!81 = !DISubrange(count: 63)
!82 = !DIGlobalVariableExpression(var: !83, expr: !DIExpression())
!83 = distinct !DIGlobalVariable(scope: null, file: !2, line: 202, type: !84, isLocal: true, isDefinition: true)
!84 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 496, elements: !85)
!85 = !{!86}
!86 = !DISubrange(count: 62)
!87 = !DIGlobalVariableExpression(var: !88, expr: !DIExpression())
!88 = distinct !DIGlobalVariable(scope: null, file: !2, line: 209, type: !89, isLocal: true, isDefinition: true)
!89 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 312, elements: !90)
!90 = !{!91}
!91 = !DISubrange(count: 39)
!92 = !DIGlobalVariableExpression(var: !93, expr: !DIExpression())
!93 = distinct !DIGlobalVariable(scope: null, file: !2, line: 249, type: !94, isLocal: true, isDefinition: true)
!94 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 224, elements: !95)
!95 = !{!96}
!96 = !DISubrange(count: 28)
!97 = !DIGlobalVariableExpression(var: !98, expr: !DIExpression())
!98 = distinct !DIGlobalVariable(scope: null, file: !2, line: 258, type: !89, isLocal: true, isDefinition: true)
!99 = !DIGlobalVariableExpression(var: !100, expr: !DIExpression())
!100 = distinct !DIGlobalVariable(scope: null, file: !2, line: 287, type: !101, isLocal: true, isDefinition: true)
!101 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 272, elements: !102)
!102 = !{!103}
!103 = !DISubrange(count: 34)
!104 = !DIGlobalVariableExpression(var: !105, expr: !DIExpression())
!105 = distinct !DIGlobalVariable(scope: null, file: !2, line: 385, type: !106, isLocal: true, isDefinition: true)
!106 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 304, elements: !107)
!107 = !{!108}
!108 = !DISubrange(count: 38)
!109 = !DIGlobalVariableExpression(var: !110, expr: !DIExpression())
!110 = distinct !DIGlobalVariable(scope: null, file: !2, line: 413, type: !111, isLocal: true, isDefinition: true)
!111 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 680, elements: !112)
!112 = !{!113}
!113 = !DISubrange(count: 85)
!114 = !DIGlobalVariableExpression(var: !115, expr: !DIExpression())
!115 = distinct !DIGlobalVariable(scope: null, file: !2, line: 150, type: !116, isLocal: true, isDefinition: true)
!116 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 328, elements: !117)
!117 = !{!118}
!118 = !DISubrange(count: 41)
!119 = distinct !DICompileUnit(language: DW_LANG_C99, file: !120, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !121, retainedTypes: !130, globals: !138, splitDebugInlining: false, nameTableKind: None)
!120 = !DIFile(filename: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-g3jjxom2/src/programs/gzip.c", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-g3jjxom2/src", checksumkind: CSK_MD5, checksum: "d0d83dea568ff365c2a0a266ae376c80")
!121 = !{!122}
!122 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "libdeflate_result", file: !123, line: 167, baseType: !124, size: 32, elements: !125)
!123 = !DIFile(filename: "./libdeflate.h", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-g3jjxom2/src", checksumkind: CSK_MD5, checksum: "a38c1975a166b4592476e0a59888dd91")
!124 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!125 = !{!126, !127, !128, !129}
!126 = !DIEnumerator(name: "LIBDEFLATE_SUCCESS", value: 0)
!127 = !DIEnumerator(name: "LIBDEFLATE_BAD_DATA", value: 1)
!128 = !DIEnumerator(name: "LIBDEFLATE_SHORT_OUTPUT", value: 2)
!129 = !DIEnumerator(name: "LIBDEFLATE_INSUFFICIENT_SPACE", value: 3)
!130 = !{!131, !132}
!131 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!132 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !133, line: 55, baseType: !134)
!133 = !DIFile(filename: "common/common_defs.h", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-g3jjxom2/src", checksumkind: CSK_MD5, checksum: "7a79c137f8789642c6311807412a484f")
!134 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !135, line: 26, baseType: !136)
!135 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "256fcabbefa27ca8cf5e6d37525e6e16")
!136 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !137, line: 42, baseType: !124)
!137 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "e1865d9fe29fe1b5ced550b7ba458f9e")
!138 = !{!0, !7, !139, !12, !17, !22, !27, !32, !37, !42, !47, !52, !57, !62, !67, !72, !77, !82, !87, !92, !97, !99, !104, !109, !114}
!139 = !DIGlobalVariableExpression(var: !140, expr: !DIExpression())
!140 = distinct !DIGlobalVariable(name: "optstring", scope: !119, file: !2, line: 49, type: !141, isLocal: true, isDefinition: true)
!141 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !142)
!142 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !143, size: 64)
!143 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4)
!144 = !{i32 7, !"Dwarf Version", i32 5}
!145 = !{i32 2, !"Debug Info Version", i32 3}
!146 = !{i32 1, !"wchar_size", i32 4}
!147 = !{i32 8, !"PIC Level", i32 2}
!148 = !{i32 7, !"uwtable", i32 2}
!149 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!150 = distinct !DISubprogram(name: "main", scope: !2, file: !2, line: 447, type: !151, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !119, retainedNodes: !156)
!151 = !DISubroutineType(types: !152)
!152 = !{!153, !153, !154}
!153 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!154 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !155, size: 64)
!155 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!156 = !{}
!157 = !DILocalVariable(name: "argc", arg: 1, scope: !150, file: !2, line: 447, type: !153)
!158 = !DILocation(line: 447, column: 11, scope: !150)
!159 = !DILocalVariable(name: "argv", arg: 2, scope: !150, file: !2, line: 447, type: !154)
!160 = !DILocation(line: 447, column: 24, scope: !150)
!161 = !DILocalVariable(name: "options", scope: !150, file: !2, line: 449, type: !162)
!162 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "options", file: !2, line: 40, size: 128, elements: !163)
!163 = !{!164, !166, !167, !168, !169, !170}
!164 = !DIDerivedType(tag: DW_TAG_member, name: "to_stdout", scope: !162, file: !2, line: 41, baseType: !165, size: 8)
!165 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!166 = !DIDerivedType(tag: DW_TAG_member, name: "decompress", scope: !162, file: !2, line: 42, baseType: !165, size: 8, offset: 8)
!167 = !DIDerivedType(tag: DW_TAG_member, name: "force", scope: !162, file: !2, line: 43, baseType: !165, size: 8, offset: 16)
!168 = !DIDerivedType(tag: DW_TAG_member, name: "keep", scope: !162, file: !2, line: 44, baseType: !165, size: 8, offset: 24)
!169 = !DIDerivedType(tag: DW_TAG_member, name: "compression_level", scope: !162, file: !2, line: 45, baseType: !153, size: 32, offset: 32)
!170 = !DIDerivedType(tag: DW_TAG_member, name: "suffix", scope: !162, file: !2, line: 46, baseType: !142, size: 64, offset: 64)
!171 = !DILocation(line: 449, column: 17, scope: !150)
!172 = !DILocalVariable(name: "opt_char", scope: !150, file: !2, line: 450, type: !153)
!173 = !DILocation(line: 450, column: 6, scope: !150)
!174 = !DILocalVariable(name: "i", scope: !150, file: !2, line: 451, type: !153)
!175 = !DILocation(line: 451, column: 6, scope: !150)
!176 = !DILocalVariable(name: "ret", scope: !150, file: !2, line: 452, type: !153)
!177 = !DILocation(line: 452, column: 6, scope: !150)
!178 = !DILocation(line: 454, column: 41, scope: !150)
!179 = !DILocation(line: 454, column: 28, scope: !150)
!180 = !DILocation(line: 454, column: 26, scope: !150)
!181 = !DILocation(line: 456, column: 10, scope: !150)
!182 = !DILocation(line: 456, column: 20, scope: !150)
!183 = !DILocation(line: 457, column: 23, scope: !150)
!184 = !DILocation(line: 457, column: 10, scope: !150)
!185 = !DILocation(line: 457, column: 21, scope: !150)
!186 = !DILocation(line: 458, column: 10, scope: !150)
!187 = !DILocation(line: 458, column: 16, scope: !150)
!188 = !DILocation(line: 459, column: 10, scope: !150)
!189 = !DILocation(line: 459, column: 15, scope: !150)
!190 = !DILocation(line: 460, column: 10, scope: !150)
!191 = !DILocation(line: 460, column: 28, scope: !150)
!192 = !DILocation(line: 461, column: 10, scope: !150)
!193 = !DILocation(line: 461, column: 17, scope: !150)
!194 = !DILocation(line: 463, column: 2, scope: !150)
!195 = !DILocation(line: 463, column: 29, scope: !150)
!196 = !DILocation(line: 463, column: 35, scope: !150)
!197 = !DILocation(line: 463, column: 21, scope: !150)
!198 = !DILocation(line: 463, column: 19, scope: !150)
!199 = !DILocation(line: 463, column: 53, scope: !150)
!200 = !DILocation(line: 464, column: 11, scope: !201)
!201 = distinct !DILexicalBlock(scope: !150, file: !2, line: 463, column: 60)
!202 = !DILocation(line: 464, column: 3, scope: !201)
!203 = !DILocation(line: 475, column: 29, scope: !204)
!204 = distinct !DILexicalBlock(scope: !201, file: !2, line: 464, column: 21)
!205 = !DILocation(line: 475, column: 39, scope: !204)
!206 = !DILocation(line: 475, column: 5, scope: !204)
!207 = !DILocation(line: 474, column: 12, scope: !204)
!208 = !DILocation(line: 474, column: 30, scope: !204)
!209 = !DILocation(line: 476, column: 16, scope: !210)
!210 = distinct !DILexicalBlock(scope: !204, file: !2, line: 476, column: 8)
!211 = !DILocation(line: 476, column: 34, scope: !210)
!212 = !DILocation(line: 476, column: 8, scope: !204)
!213 = !DILocation(line: 477, column: 5, scope: !210)
!214 = !DILocation(line: 478, column: 4, scope: !204)
!215 = !DILocation(line: 480, column: 12, scope: !204)
!216 = !DILocation(line: 480, column: 22, scope: !204)
!217 = !DILocation(line: 481, column: 4, scope: !204)
!218 = !DILocation(line: 483, column: 12, scope: !204)
!219 = !DILocation(line: 483, column: 23, scope: !204)
!220 = !DILocation(line: 484, column: 4, scope: !204)
!221 = !DILocation(line: 486, column: 12, scope: !204)
!222 = !DILocation(line: 486, column: 18, scope: !204)
!223 = !DILocation(line: 487, column: 4, scope: !204)
!224 = !DILocation(line: 489, column: 15, scope: !204)
!225 = !DILocation(line: 489, column: 4, scope: !204)
!226 = !DILocation(line: 490, column: 4, scope: !204)
!227 = !DILocation(line: 492, column: 12, scope: !204)
!228 = !DILocation(line: 492, column: 17, scope: !204)
!229 = !DILocation(line: 493, column: 4, scope: !204)
!230 = !DILocation(line: 495, column: 21, scope: !204)
!231 = !DILocation(line: 495, column: 12, scope: !204)
!232 = !DILocation(line: 495, column: 19, scope: !204)
!233 = !DILocation(line: 496, column: 4, scope: !204)
!234 = !DILocation(line: 498, column: 4, scope: !204)
!235 = !DILocation(line: 499, column: 4, scope: !204)
!236 = !DILocation(line: 501, column: 15, scope: !204)
!237 = !DILocation(line: 501, column: 4, scope: !204)
!238 = !DILocation(line: 502, column: 4, scope: !204)
!239 = distinct !{!239, !194, !240}
!240 = !DILocation(line: 504, column: 2, scope: !150)
!241 = !DILocation(line: 506, column: 10, scope: !150)
!242 = !DILocation(line: 506, column: 7, scope: !150)
!243 = !DILocation(line: 507, column: 10, scope: !150)
!244 = !DILocation(line: 507, column: 7, scope: !150)
!245 = !DILocation(line: 509, column: 6, scope: !246)
!246 = distinct !DILexicalBlock(scope: !150, file: !2, line: 509, column: 6)
!247 = !DILocation(line: 509, column: 11, scope: !246)
!248 = !DILocation(line: 509, column: 6, scope: !150)
!249 = !DILocation(line: 510, column: 14, scope: !250)
!250 = distinct !DILexicalBlock(scope: !246, file: !2, line: 509, column: 17)
!251 = !DILocation(line: 510, column: 3, scope: !250)
!252 = !DILocation(line: 511, column: 3, scope: !250)
!253 = !DILocation(line: 513, column: 9, scope: !254)
!254 = distinct !DILexicalBlock(scope: !150, file: !2, line: 513, column: 2)
!255 = !DILocation(line: 513, column: 7, scope: !254)
!256 = !DILocation(line: 513, column: 14, scope: !257)
!257 = distinct !DILexicalBlock(scope: !254, file: !2, line: 513, column: 2)
!258 = !DILocation(line: 513, column: 18, scope: !257)
!259 = !DILocation(line: 513, column: 16, scope: !257)
!260 = !DILocation(line: 513, column: 2, scope: !254)
!261 = !DILocation(line: 514, column: 7, scope: !262)
!262 = distinct !DILexicalBlock(scope: !263, file: !2, line: 514, column: 7)
!263 = distinct !DILexicalBlock(scope: !257, file: !2, line: 513, column: 29)
!264 = !DILocation(line: 514, column: 12, scope: !262)
!265 = !DILocation(line: 514, column: 18, scope: !262)
!266 = !DILocation(line: 514, column: 25, scope: !262)
!267 = !DILocation(line: 514, column: 28, scope: !262)
!268 = !DILocation(line: 514, column: 33, scope: !262)
!269 = !DILocation(line: 514, column: 39, scope: !262)
!270 = !DILocation(line: 514, column: 7, scope: !263)
!271 = !DILocation(line: 515, column: 4, scope: !272)
!272 = distinct !DILexicalBlock(scope: !262, file: !2, line: 514, column: 48)
!273 = !DILocation(line: 517, column: 4, scope: !272)
!274 = !DILocation(line: 519, column: 2, scope: !263)
!275 = !DILocation(line: 513, column: 25, scope: !257)
!276 = !DILocation(line: 513, column: 2, scope: !257)
!277 = distinct !{!277, !260, !278}
!278 = !DILocation(line: 519, column: 2, scope: !254)
!279 = !DILocation(line: 521, column: 6, scope: !150)
!280 = !DILocation(line: 522, column: 14, scope: !281)
!281 = distinct !DILexicalBlock(scope: !150, file: !2, line: 522, column: 6)
!282 = !DILocation(line: 522, column: 6, scope: !150)
!283 = !DILocalVariable(name: "d", scope: !284, file: !2, line: 523, type: !285)
!284 = distinct !DILexicalBlock(scope: !281, file: !2, line: 522, column: 26)
!285 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !286, size: 64)
!286 = !DICompositeType(tag: DW_TAG_structure_type, name: "libdeflate_decompressor", file: !123, line: 146, flags: DIFlagFwdDecl)
!287 = !DILocation(line: 523, column: 35, scope: !284)
!288 = !DILocation(line: 525, column: 7, scope: !284)
!289 = !DILocation(line: 525, column: 5, scope: !284)
!290 = !DILocation(line: 526, column: 7, scope: !291)
!291 = distinct !DILexicalBlock(scope: !284, file: !2, line: 526, column: 7)
!292 = !DILocation(line: 526, column: 9, scope: !291)
!293 = !DILocation(line: 526, column: 7, scope: !284)
!294 = !DILocation(line: 527, column: 4, scope: !291)
!295 = !DILocation(line: 529, column: 10, scope: !296)
!296 = distinct !DILexicalBlock(scope: !284, file: !2, line: 529, column: 3)
!297 = !DILocation(line: 529, column: 8, scope: !296)
!298 = !DILocation(line: 529, column: 15, scope: !299)
!299 = distinct !DILexicalBlock(scope: !296, file: !2, line: 529, column: 3)
!300 = !DILocation(line: 529, column: 19, scope: !299)
!301 = !DILocation(line: 529, column: 17, scope: !299)
!302 = !DILocation(line: 529, column: 3, scope: !296)
!303 = !DILocation(line: 530, column: 28, scope: !299)
!304 = !DILocation(line: 530, column: 31, scope: !299)
!305 = !DILocation(line: 530, column: 36, scope: !299)
!306 = !DILocation(line: 530, column: 12, scope: !299)
!307 = !DILocation(line: 530, column: 11, scope: !299)
!308 = !DILocation(line: 530, column: 8, scope: !299)
!309 = !DILocation(line: 530, column: 4, scope: !299)
!310 = !DILocation(line: 529, column: 26, scope: !299)
!311 = !DILocation(line: 529, column: 3, scope: !299)
!312 = distinct !{!312, !302, !313}
!313 = !DILocation(line: 530, column: 48, scope: !296)
!314 = !DILocation(line: 532, column: 32, scope: !284)
!315 = !DILocation(line: 532, column: 3, scope: !284)
!316 = !DILocation(line: 533, column: 2, scope: !284)
!317 = !DILocalVariable(name: "c", scope: !318, file: !2, line: 534, type: !319)
!318 = distinct !DILexicalBlock(scope: !281, file: !2, line: 533, column: 9)
!319 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !320, size: 64)
!320 = !DICompositeType(tag: DW_TAG_structure_type, name: "libdeflate_compressor", file: !123, line: 38, flags: DIFlagFwdDecl)
!321 = !DILocation(line: 534, column: 33, scope: !318)
!322 = !DILocation(line: 536, column: 32, scope: !318)
!323 = !DILocation(line: 536, column: 7, scope: !318)
!324 = !DILocation(line: 536, column: 5, scope: !318)
!325 = !DILocation(line: 537, column: 7, scope: !326)
!326 = distinct !DILexicalBlock(scope: !318, file: !2, line: 537, column: 7)
!327 = !DILocation(line: 537, column: 9, scope: !326)
!328 = !DILocation(line: 537, column: 7, scope: !318)
!329 = !DILocation(line: 538, column: 4, scope: !326)
!330 = !DILocation(line: 540, column: 10, scope: !331)
!331 = distinct !DILexicalBlock(scope: !318, file: !2, line: 540, column: 3)
!332 = !DILocation(line: 540, column: 8, scope: !331)
!333 = !DILocation(line: 540, column: 15, scope: !334)
!334 = distinct !DILexicalBlock(scope: !331, file: !2, line: 540, column: 3)
!335 = !DILocation(line: 540, column: 19, scope: !334)
!336 = !DILocation(line: 540, column: 17, scope: !334)
!337 = !DILocation(line: 540, column: 3, scope: !331)
!338 = !DILocation(line: 541, column: 26, scope: !334)
!339 = !DILocation(line: 541, column: 29, scope: !334)
!340 = !DILocation(line: 541, column: 34, scope: !334)
!341 = !DILocation(line: 541, column: 12, scope: !334)
!342 = !DILocation(line: 541, column: 11, scope: !334)
!343 = !DILocation(line: 541, column: 8, scope: !334)
!344 = !DILocation(line: 541, column: 4, scope: !334)
!345 = !DILocation(line: 540, column: 26, scope: !334)
!346 = !DILocation(line: 540, column: 3, scope: !334)
!347 = distinct !{!347, !337, !348}
!348 = !DILocation(line: 541, column: 46, scope: !331)
!349 = !DILocation(line: 543, column: 30, scope: !318)
!350 = !DILocation(line: 543, column: 3, scope: !318)
!351 = !DILocation(line: 551, column: 6, scope: !352)
!352 = distinct !DILexicalBlock(scope: !150, file: !2, line: 551, column: 6)
!353 = !DILocation(line: 551, column: 10, scope: !352)
!354 = !DILocation(line: 551, column: 15, scope: !352)
!355 = !DILocation(line: 551, column: 18, scope: !352)
!356 = !DILocation(line: 551, column: 22, scope: !352)
!357 = !DILocation(line: 551, column: 6, scope: !150)
!358 = !DILocation(line: 552, column: 7, scope: !352)
!359 = !DILocation(line: 552, column: 3, scope: !352)
!360 = !DILocation(line: 554, column: 9, scope: !150)
!361 = !DILocation(line: 554, column: 2, scope: !150)
!362 = !DILocation(line: 555, column: 1, scope: !150)
!363 = distinct !DISubprogram(name: "is_gunzip", scope: !2, file: !2, line: 87, type: !364, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !119)
!364 = !DISubroutineType(types: !365)
!365 = !{!165}
!366 = !DILocation(line: 89, column: 15, scope: !367)
!367 = distinct !DILexicalBlock(scope: !363, file: !2, line: 89, column: 6)
!368 = !DILocation(line: 89, column: 6, scope: !367)
!369 = !DILocation(line: 89, column: 53, scope: !367)
!370 = !DILocation(line: 89, column: 6, scope: !363)
!371 = !DILocation(line: 90, column: 3, scope: !367)
!372 = !DILocation(line: 91, column: 15, scope: !373)
!373 = distinct !DILexicalBlock(scope: !363, file: !2, line: 91, column: 6)
!374 = !DILocation(line: 91, column: 6, scope: !373)
!375 = !DILocation(line: 91, column: 64, scope: !373)
!376 = !DILocation(line: 91, column: 6, scope: !363)
!377 = !DILocation(line: 92, column: 3, scope: !373)
!378 = !DILocation(line: 99, column: 2, scope: !363)
!379 = !DILocation(line: 100, column: 1, scope: !363)
!380 = distinct !DISubprogram(name: "show_usage", scope: !2, file: !2, line: 52, type: !381, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !119, retainedNodes: !156)
!381 = !DISubroutineType(types: !382)
!382 = !{null, !383}
!383 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !384, size: 64)
!384 = !DIDerivedType(tag: DW_TAG_typedef, name: "FILE", file: !385, line: 7, baseType: !386)
!385 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/types/FILE.h", directory: "", checksumkind: CSK_MD5, checksum: "571f9fb6223c42439075fdde11a0de5d")
!386 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_IO_FILE", file: !387, line: 49, size: 1728, elements: !388)
!387 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/types/struct_FILE.h", directory: "", checksumkind: CSK_MD5, checksum: "7a6d4a00a37ee6b9a40cd04bd01f5d00")
!388 = !{!389, !390, !391, !392, !393, !394, !395, !396, !397, !398, !399, !400, !401, !404, !406, !407, !408, !411, !413, !415, !419, !422, !424, !427, !430, !431, !432, !436, !437}
!389 = !DIDerivedType(tag: DW_TAG_member, name: "_flags", scope: !386, file: !387, line: 51, baseType: !153, size: 32)
!390 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_read_ptr", scope: !386, file: !387, line: 54, baseType: !155, size: 64, offset: 64)
!391 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_read_end", scope: !386, file: !387, line: 55, baseType: !155, size: 64, offset: 128)
!392 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_read_base", scope: !386, file: !387, line: 56, baseType: !155, size: 64, offset: 192)
!393 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_write_base", scope: !386, file: !387, line: 57, baseType: !155, size: 64, offset: 256)
!394 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_write_ptr", scope: !386, file: !387, line: 58, baseType: !155, size: 64, offset: 320)
!395 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_write_end", scope: !386, file: !387, line: 59, baseType: !155, size: 64, offset: 384)
!396 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_buf_base", scope: !386, file: !387, line: 60, baseType: !155, size: 64, offset: 448)
!397 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_buf_end", scope: !386, file: !387, line: 61, baseType: !155, size: 64, offset: 512)
!398 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_save_base", scope: !386, file: !387, line: 64, baseType: !155, size: 64, offset: 576)
!399 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_backup_base", scope: !386, file: !387, line: 65, baseType: !155, size: 64, offset: 640)
!400 = !DIDerivedType(tag: DW_TAG_member, name: "_IO_save_end", scope: !386, file: !387, line: 66, baseType: !155, size: 64, offset: 704)
!401 = !DIDerivedType(tag: DW_TAG_member, name: "_markers", scope: !386, file: !387, line: 68, baseType: !402, size: 64, offset: 768)
!402 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !403, size: 64)
!403 = !DICompositeType(tag: DW_TAG_structure_type, name: "_IO_marker", file: !387, line: 36, flags: DIFlagFwdDecl)
!404 = !DIDerivedType(tag: DW_TAG_member, name: "_chain", scope: !386, file: !387, line: 70, baseType: !405, size: 64, offset: 832)
!405 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !386, size: 64)
!406 = !DIDerivedType(tag: DW_TAG_member, name: "_fileno", scope: !386, file: !387, line: 72, baseType: !153, size: 32, offset: 896)
!407 = !DIDerivedType(tag: DW_TAG_member, name: "_flags2", scope: !386, file: !387, line: 73, baseType: !153, size: 32, offset: 928)
!408 = !DIDerivedType(tag: DW_TAG_member, name: "_old_offset", scope: !386, file: !387, line: 74, baseType: !409, size: 64, offset: 960)
!409 = !DIDerivedType(tag: DW_TAG_typedef, name: "__off_t", file: !137, line: 152, baseType: !410)
!410 = !DIBasicType(name: "long", size: 64, encoding: DW_ATE_signed)
!411 = !DIDerivedType(tag: DW_TAG_member, name: "_cur_column", scope: !386, file: !387, line: 77, baseType: !412, size: 16, offset: 1024)
!412 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!413 = !DIDerivedType(tag: DW_TAG_member, name: "_vtable_offset", scope: !386, file: !387, line: 78, baseType: !414, size: 8, offset: 1040)
!414 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!415 = !DIDerivedType(tag: DW_TAG_member, name: "_shortbuf", scope: !386, file: !387, line: 79, baseType: !416, size: 8, offset: 1048)
!416 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 8, elements: !417)
!417 = !{!418}
!418 = !DISubrange(count: 1)
!419 = !DIDerivedType(tag: DW_TAG_member, name: "_lock", scope: !386, file: !387, line: 81, baseType: !420, size: 64, offset: 1088)
!420 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !421, size: 64)
!421 = !DIDerivedType(tag: DW_TAG_typedef, name: "_IO_lock_t", file: !387, line: 43, baseType: null)
!422 = !DIDerivedType(tag: DW_TAG_member, name: "_offset", scope: !386, file: !387, line: 89, baseType: !423, size: 64, offset: 1152)
!423 = !DIDerivedType(tag: DW_TAG_typedef, name: "__off64_t", file: !137, line: 153, baseType: !410)
!424 = !DIDerivedType(tag: DW_TAG_member, name: "_codecvt", scope: !386, file: !387, line: 91, baseType: !425, size: 64, offset: 1216)
!425 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !426, size: 64)
!426 = !DICompositeType(tag: DW_TAG_structure_type, name: "_IO_codecvt", file: !387, line: 37, flags: DIFlagFwdDecl)
!427 = !DIDerivedType(tag: DW_TAG_member, name: "_wide_data", scope: !386, file: !387, line: 92, baseType: !428, size: 64, offset: 1280)
!428 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !429, size: 64)
!429 = !DICompositeType(tag: DW_TAG_structure_type, name: "_IO_wide_data", file: !387, line: 38, flags: DIFlagFwdDecl)
!430 = !DIDerivedType(tag: DW_TAG_member, name: "_freeres_list", scope: !386, file: !387, line: 93, baseType: !405, size: 64, offset: 1344)
!431 = !DIDerivedType(tag: DW_TAG_member, name: "_freeres_buf", scope: !386, file: !387, line: 94, baseType: !131, size: 64, offset: 1408)
!432 = !DIDerivedType(tag: DW_TAG_member, name: "__pad5", scope: !386, file: !387, line: 95, baseType: !433, size: 64, offset: 1472)
!433 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !434, line: 18, baseType: !435)
!434 = !DIFile(filename: "/usr/lib/llvm-18/lib/clang/18/include/__stddef_size_t.h", directory: "", checksumkind: CSK_MD5, checksum: "2c44e821a2b1951cde2eb0fb2e656867")
!435 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!436 = !DIDerivedType(tag: DW_TAG_member, name: "_mode", scope: !386, file: !387, line: 96, baseType: !153, size: 32, offset: 1536)
!437 = !DIDerivedType(tag: DW_TAG_member, name: "_unused2", scope: !386, file: !387, line: 98, baseType: !438, size: 160, offset: 1568)
!438 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 160, elements: !439)
!439 = !{!440}
!440 = !DISubrange(count: 20)
!441 = !DILocalVariable(name: "fp", arg: 1, scope: !380, file: !2, line: 52, type: !383)
!442 = !DILocation(line: 52, column: 18, scope: !380)
!443 = !DILocation(line: 54, column: 10, scope: !380)
!444 = !DILocation(line: 69, column: 2, scope: !380)
!445 = !DILocation(line: 54, column: 2, scope: !380)
!446 = !DILocation(line: 70, column: 1, scope: !380)
!447 = distinct !DISubprogram(name: "show_version", scope: !2, file: !2, line: 73, type: !448, scopeLine: 74, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !119)
!448 = !DISubroutineType(types: !449)
!449 = !{null}
!450 = !DILocation(line: 75, column: 2, scope: !447)
!451 = !DILocation(line: 83, column: 1, scope: !447)
!452 = distinct !DISubprogram(name: "decompress_file", scope: !2, file: !2, line: 300, type: !453, scopeLine: 302, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !119, retainedNodes: !156)
!453 = !DISubroutineType(types: !454)
!454 = !{!153, !285, !142, !455}
!455 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !456, size: 64)
!456 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !162)
!457 = !DILocalVariable(name: "decompressor", arg: 1, scope: !452, file: !2, line: 300, type: !285)
!458 = !DILocation(line: 300, column: 49, scope: !452)
!459 = !DILocalVariable(name: "path", arg: 2, scope: !452, file: !2, line: 300, type: !142)
!460 = !DILocation(line: 300, column: 76, scope: !452)
!461 = !DILocalVariable(name: "options", arg: 3, scope: !452, file: !2, line: 301, type: !455)
!462 = !DILocation(line: 301, column: 25, scope: !452)
!463 = !DILocalVariable(name: "newpath", scope: !452, file: !2, line: 303, type: !155)
!464 = !DILocation(line: 303, column: 9, scope: !452)
!465 = !DILocalVariable(name: "in", scope: !452, file: !2, line: 304, type: !466)
!466 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "file_stream", file: !467, line: 129, size: 384, elements: !468)
!467 = !DIFile(filename: "programs/prog_util.h", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-g3jjxom2/src", checksumkind: CSK_MD5, checksum: "00fc3d0a8fe68be0a392f14ee7084eb0")
!468 = !{!469, !470, !471, !472, !473, !474}
!469 = !DIDerivedType(tag: DW_TAG_member, name: "fd", scope: !466, file: !467, line: 130, baseType: !153, size: 32)
!470 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !466, file: !467, line: 131, baseType: !155, size: 64, offset: 64)
!471 = !DIDerivedType(tag: DW_TAG_member, name: "is_standard_stream", scope: !466, file: !467, line: 132, baseType: !165, size: 8, offset: 128)
!472 = !DIDerivedType(tag: DW_TAG_member, name: "mmap_token", scope: !466, file: !467, line: 133, baseType: !131, size: 64, offset: 192)
!473 = !DIDerivedType(tag: DW_TAG_member, name: "mmap_mem", scope: !466, file: !467, line: 134, baseType: !131, size: 64, offset: 256)
!474 = !DIDerivedType(tag: DW_TAG_member, name: "mmap_size", scope: !466, file: !467, line: 135, baseType: !433, size: 64, offset: 320)
!475 = !DILocation(line: 304, column: 21, scope: !452)
!476 = !DILocalVariable(name: "out", scope: !452, file: !2, line: 305, type: !466)
!477 = !DILocation(line: 305, column: 21, scope: !452)
!478 = !DILocalVariable(name: "stbuf", scope: !452, file: !2, line: 306, type: !479)
!479 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "stat", file: !480, line: 26, size: 1152, elements: !481)
!480 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/struct_stat.h", directory: "", checksumkind: CSK_MD5, checksum: "59591d2af474d06a64835bfc23e4bb5d")
!481 = !{!482, !484, !486, !488, !490, !492, !494, !495, !496, !497, !499, !501, !509, !510, !511}
!482 = !DIDerivedType(tag: DW_TAG_member, name: "st_dev", scope: !479, file: !480, line: 31, baseType: !483, size: 64)
!483 = !DIDerivedType(tag: DW_TAG_typedef, name: "__dev_t", file: !137, line: 145, baseType: !435)
!484 = !DIDerivedType(tag: DW_TAG_member, name: "st_ino", scope: !479, file: !480, line: 36, baseType: !485, size: 64, offset: 64)
!485 = !DIDerivedType(tag: DW_TAG_typedef, name: "__ino_t", file: !137, line: 148, baseType: !435)
!486 = !DIDerivedType(tag: DW_TAG_member, name: "st_nlink", scope: !479, file: !480, line: 44, baseType: !487, size: 64, offset: 128)
!487 = !DIDerivedType(tag: DW_TAG_typedef, name: "__nlink_t", file: !137, line: 151, baseType: !435)
!488 = !DIDerivedType(tag: DW_TAG_member, name: "st_mode", scope: !479, file: !480, line: 45, baseType: !489, size: 32, offset: 192)
!489 = !DIDerivedType(tag: DW_TAG_typedef, name: "__mode_t", file: !137, line: 150, baseType: !124)
!490 = !DIDerivedType(tag: DW_TAG_member, name: "st_uid", scope: !479, file: !480, line: 47, baseType: !491, size: 32, offset: 224)
!491 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uid_t", file: !137, line: 146, baseType: !124)
!492 = !DIDerivedType(tag: DW_TAG_member, name: "st_gid", scope: !479, file: !480, line: 48, baseType: !493, size: 32, offset: 256)
!493 = !DIDerivedType(tag: DW_TAG_typedef, name: "__gid_t", file: !137, line: 147, baseType: !124)
!494 = !DIDerivedType(tag: DW_TAG_member, name: "__pad0", scope: !479, file: !480, line: 50, baseType: !153, size: 32, offset: 288)
!495 = !DIDerivedType(tag: DW_TAG_member, name: "st_rdev", scope: !479, file: !480, line: 52, baseType: !483, size: 64, offset: 320)
!496 = !DIDerivedType(tag: DW_TAG_member, name: "st_size", scope: !479, file: !480, line: 57, baseType: !409, size: 64, offset: 384)
!497 = !DIDerivedType(tag: DW_TAG_member, name: "st_blksize", scope: !479, file: !480, line: 61, baseType: !498, size: 64, offset: 448)
!498 = !DIDerivedType(tag: DW_TAG_typedef, name: "__blksize_t", file: !137, line: 175, baseType: !410)
!499 = !DIDerivedType(tag: DW_TAG_member, name: "st_blocks", scope: !479, file: !480, line: 63, baseType: !500, size: 64, offset: 512)
!500 = !DIDerivedType(tag: DW_TAG_typedef, name: "__blkcnt_t", file: !137, line: 180, baseType: !410)
!501 = !DIDerivedType(tag: DW_TAG_member, name: "st_atim", scope: !479, file: !480, line: 74, baseType: !502, size: 128, offset: 576)
!502 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "timespec", file: !503, line: 11, size: 128, elements: !504)
!503 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/types/struct_timespec.h", directory: "", checksumkind: CSK_MD5, checksum: "55dc154df3f21a5aa944dcafba9b43f6")
!504 = !{!505, !507}
!505 = !DIDerivedType(tag: DW_TAG_member, name: "tv_sec", scope: !502, file: !503, line: 16, baseType: !506, size: 64)
!506 = !DIDerivedType(tag: DW_TAG_typedef, name: "__time_t", file: !137, line: 160, baseType: !410)
!507 = !DIDerivedType(tag: DW_TAG_member, name: "tv_nsec", scope: !502, file: !503, line: 21, baseType: !508, size: 64, offset: 64)
!508 = !DIDerivedType(tag: DW_TAG_typedef, name: "__syscall_slong_t", file: !137, line: 197, baseType: !410)
!509 = !DIDerivedType(tag: DW_TAG_member, name: "st_mtim", scope: !479, file: !480, line: 75, baseType: !502, size: 128, offset: 704)
!510 = !DIDerivedType(tag: DW_TAG_member, name: "st_ctim", scope: !479, file: !480, line: 76, baseType: !502, size: 128, offset: 832)
!511 = !DIDerivedType(tag: DW_TAG_member, name: "__glibc_reserved", scope: !479, file: !480, line: 89, baseType: !512, size: 192, offset: 960)
!512 = !DICompositeType(tag: DW_TAG_array_type, baseType: !508, size: 192, elements: !513)
!513 = !{!514}
!514 = !DISubrange(count: 3)
!515 = !DILocation(line: 306, column: 14, scope: !452)
!516 = !DILocalVariable(name: "ret", scope: !452, file: !2, line: 307, type: !153)
!517 = !DILocation(line: 307, column: 6, scope: !452)
!518 = !DILocalVariable(name: "ret2", scope: !452, file: !2, line: 308, type: !153)
!519 = !DILocation(line: 308, column: 6, scope: !452)
!520 = !DILocation(line: 310, column: 6, scope: !521)
!521 = distinct !DILexicalBlock(scope: !452, file: !2, line: 310, column: 6)
!522 = !DILocation(line: 310, column: 11, scope: !521)
!523 = !DILocation(line: 310, column: 19, scope: !521)
!524 = !DILocation(line: 310, column: 23, scope: !521)
!525 = !DILocation(line: 310, column: 32, scope: !521)
!526 = !DILocation(line: 310, column: 6, scope: !452)
!527 = !DILocalVariable(name: "suffix", scope: !528, file: !2, line: 311, type: !142)
!528 = distinct !DILexicalBlock(scope: !521, file: !2, line: 310, column: 43)
!529 = !DILocation(line: 311, column: 16, scope: !528)
!530 = !DILocation(line: 311, column: 36, scope: !528)
!531 = !DILocation(line: 311, column: 42, scope: !528)
!532 = !DILocation(line: 311, column: 51, scope: !528)
!533 = !DILocation(line: 311, column: 25, scope: !528)
!534 = !DILocation(line: 312, column: 7, scope: !535)
!535 = distinct !DILexicalBlock(scope: !528, file: !2, line: 312, column: 7)
!536 = !DILocation(line: 312, column: 14, scope: !535)
!537 = !DILocation(line: 312, column: 7, scope: !528)
!538 = !DILocation(line: 314, column: 20, scope: !539)
!539 = distinct !DILexicalBlock(scope: !535, file: !2, line: 312, column: 23)
!540 = !DILocation(line: 314, column: 26, scope: !539)
!541 = !DILocation(line: 314, column: 35, scope: !539)
!542 = !DILocation(line: 313, column: 4, scope: !539)
!543 = !DILocation(line: 315, column: 8, scope: !539)
!544 = !DILocation(line: 316, column: 4, scope: !539)
!545 = !DILocation(line: 318, column: 22, scope: !528)
!546 = !DILocation(line: 318, column: 31, scope: !528)
!547 = !DILocation(line: 318, column: 29, scope: !528)
!548 = !DILocation(line: 318, column: 36, scope: !528)
!549 = !DILocation(line: 318, column: 41, scope: !528)
!550 = !DILocation(line: 318, column: 13, scope: !528)
!551 = !DILocation(line: 318, column: 11, scope: !528)
!552 = !DILocation(line: 319, column: 11, scope: !528)
!553 = !DILocation(line: 319, column: 20, scope: !528)
!554 = !DILocation(line: 319, column: 26, scope: !528)
!555 = !DILocation(line: 319, column: 35, scope: !528)
!556 = !DILocation(line: 319, column: 33, scope: !528)
!557 = !DILocation(line: 319, column: 3, scope: !528)
!558 = !DILocation(line: 320, column: 3, scope: !528)
!559 = !DILocation(line: 320, column: 11, scope: !528)
!560 = !DILocation(line: 320, column: 20, scope: !528)
!561 = !DILocation(line: 320, column: 18, scope: !528)
!562 = !DILocation(line: 320, column: 26, scope: !528)
!563 = !DILocation(line: 321, column: 2, scope: !528)
!564 = !DILocation(line: 323, column: 23, scope: !452)
!565 = !DILocation(line: 323, column: 8, scope: !452)
!566 = !DILocation(line: 323, column: 6, scope: !452)
!567 = !DILocation(line: 324, column: 6, scope: !568)
!568 = distinct !DILexicalBlock(scope: !452, file: !2, line: 324, column: 6)
!569 = !DILocation(line: 324, column: 10, scope: !568)
!570 = !DILocation(line: 324, column: 6, scope: !452)
!571 = !DILocation(line: 325, column: 3, scope: !568)
!572 = !DILocation(line: 327, column: 7, scope: !573)
!573 = distinct !DILexicalBlock(scope: !452, file: !2, line: 327, column: 6)
!574 = !DILocation(line: 327, column: 16, scope: !573)
!575 = !DILocation(line: 327, column: 22, scope: !573)
!576 = !DILocation(line: 327, column: 35, scope: !573)
!577 = !DILocation(line: 327, column: 25, scope: !573)
!578 = !DILocation(line: 327, column: 6, scope: !452)
!579 = !DILocation(line: 328, column: 3, scope: !580)
!580 = distinct !DILexicalBlock(scope: !573, file: !2, line: 327, column: 40)
!581 = !DILocation(line: 330, column: 7, scope: !580)
!582 = !DILocation(line: 331, column: 3, scope: !580)
!583 = !DILocation(line: 334, column: 31, scope: !452)
!584 = !DILocation(line: 334, column: 40, scope: !452)
!585 = !DILocation(line: 334, column: 46, scope: !452)
!586 = !DILocation(line: 334, column: 49, scope: !452)
!587 = !DILocation(line: 334, column: 58, scope: !452)
!588 = !DILocation(line: 334, column: 63, scope: !452)
!589 = !DILocation(line: 335, column: 4, scope: !452)
!590 = !DILocation(line: 335, column: 9, scope: !452)
!591 = !DILocation(line: 335, column: 17, scope: !452)
!592 = !DILocation(line: 335, column: 20, scope: !452)
!593 = !DILocation(line: 335, column: 28, scope: !452)
!594 = !DILocation(line: 334, column: 8, scope: !452)
!595 = !DILocation(line: 334, column: 6, scope: !452)
!596 = !DILocation(line: 336, column: 6, scope: !597)
!597 = distinct !DILexicalBlock(scope: !452, file: !2, line: 336, column: 6)
!598 = !DILocation(line: 336, column: 10, scope: !597)
!599 = !DILocation(line: 336, column: 6, scope: !452)
!600 = !DILocation(line: 337, column: 3, scope: !597)
!601 = !DILocation(line: 339, column: 24, scope: !452)
!602 = !DILocation(line: 339, column: 33, scope: !452)
!603 = !DILocation(line: 339, column: 42, scope: !452)
!604 = !DILocation(line: 339, column: 8, scope: !452)
!605 = !DILocation(line: 339, column: 6, scope: !452)
!606 = !DILocation(line: 340, column: 6, scope: !607)
!607 = distinct !DILexicalBlock(scope: !452, file: !2, line: 340, column: 6)
!608 = !DILocation(line: 340, column: 10, scope: !607)
!609 = !DILocation(line: 340, column: 6, scope: !452)
!610 = !DILocation(line: 341, column: 3, scope: !607)
!611 = !DILocation(line: 343, column: 37, scope: !452)
!612 = !DILocation(line: 343, column: 8, scope: !452)
!613 = !DILocation(line: 343, column: 6, scope: !452)
!614 = !DILocation(line: 344, column: 6, scope: !615)
!615 = distinct !DILexicalBlock(scope: !452, file: !2, line: 344, column: 6)
!616 = !DILocation(line: 344, column: 10, scope: !615)
!617 = !DILocation(line: 344, column: 6, scope: !452)
!618 = !DILocation(line: 345, column: 3, scope: !615)
!619 = !DILocation(line: 347, column: 22, scope: !452)
!620 = !DILocation(line: 347, column: 8, scope: !452)
!621 = !DILocation(line: 347, column: 6, scope: !452)
!622 = !DILocation(line: 348, column: 6, scope: !623)
!623 = distinct !DILexicalBlock(scope: !452, file: !2, line: 348, column: 6)
!624 = !DILocation(line: 348, column: 10, scope: !623)
!625 = !DILocation(line: 348, column: 6, scope: !452)
!626 = !DILocation(line: 349, column: 3, scope: !623)
!627 = !DILocation(line: 351, column: 6, scope: !628)
!628 = distinct !DILexicalBlock(scope: !452, file: !2, line: 351, column: 6)
!629 = !DILocation(line: 351, column: 11, scope: !628)
!630 = !DILocation(line: 351, column: 19, scope: !628)
!631 = !DILocation(line: 351, column: 22, scope: !628)
!632 = !DILocation(line: 351, column: 30, scope: !628)
!633 = !DILocation(line: 351, column: 6, scope: !452)
!634 = !DILocation(line: 352, column: 26, scope: !628)
!635 = !DILocation(line: 352, column: 3, scope: !628)
!636 = !DILocation(line: 353, column: 6, scope: !452)
!637 = !DILocation(line: 353, column: 2, scope: !452)
!638 = !DILabel(scope: !452, name: "out_close_out", file: !2, line: 354)
!639 = !DILocation(line: 354, column: 1, scope: !452)
!640 = !DILocation(line: 355, column: 9, scope: !452)
!641 = !DILocation(line: 355, column: 7, scope: !452)
!642 = !DILocation(line: 356, column: 6, scope: !643)
!643 = distinct !DILexicalBlock(scope: !452, file: !2, line: 356, column: 6)
!644 = !DILocation(line: 356, column: 10, scope: !643)
!645 = !DILocation(line: 356, column: 6, scope: !452)
!646 = !DILocation(line: 357, column: 9, scope: !643)
!647 = !DILocation(line: 357, column: 7, scope: !643)
!648 = !DILocation(line: 357, column: 3, scope: !643)
!649 = !DILocation(line: 358, column: 6, scope: !650)
!650 = distinct !DILexicalBlock(scope: !452, file: !2, line: 358, column: 6)
!651 = !DILocation(line: 358, column: 10, scope: !650)
!652 = !DILocation(line: 358, column: 15, scope: !650)
!653 = !DILocation(line: 358, column: 18, scope: !650)
!654 = !DILocation(line: 358, column: 26, scope: !650)
!655 = !DILocation(line: 358, column: 6, scope: !452)
!656 = !DILocation(line: 359, column: 11, scope: !650)
!657 = !DILocation(line: 359, column: 3, scope: !650)
!658 = !DILocation(line: 358, column: 29, scope: !650)
!659 = !DILabel(scope: !452, name: "out_close_in", file: !2, line: 360)
!660 = !DILocation(line: 360, column: 1, scope: !452)
!661 = !DILocation(line: 361, column: 2, scope: !452)
!662 = !DILocation(line: 362, column: 6, scope: !663)
!663 = distinct !DILexicalBlock(scope: !452, file: !2, line: 362, column: 6)
!664 = !DILocation(line: 362, column: 10, scope: !663)
!665 = !DILocation(line: 362, column: 15, scope: !663)
!666 = !DILocation(line: 362, column: 18, scope: !663)
!667 = !DILocation(line: 362, column: 23, scope: !663)
!668 = !DILocation(line: 362, column: 31, scope: !663)
!669 = !DILocation(line: 362, column: 34, scope: !663)
!670 = !DILocation(line: 362, column: 42, scope: !663)
!671 = !DILocation(line: 362, column: 50, scope: !663)
!672 = !DILocation(line: 362, column: 54, scope: !663)
!673 = !DILocation(line: 362, column: 63, scope: !663)
!674 = !DILocation(line: 362, column: 6, scope: !452)
!675 = !DILocation(line: 363, column: 11, scope: !663)
!676 = !DILocation(line: 363, column: 3, scope: !663)
!677 = !DILabel(scope: !452, name: "out_free_newpath", file: !2, line: 364)
!678 = !DILocation(line: 364, column: 1, scope: !452)
!679 = !DILocation(line: 365, column: 7, scope: !452)
!680 = !DILocation(line: 365, column: 2, scope: !452)
!681 = !DILabel(scope: !452, name: "out", file: !2, line: 366)
!682 = !DILocation(line: 366, column: 1, scope: !452)
!683 = !DILocation(line: 367, column: 9, scope: !452)
!684 = !DILocation(line: 367, column: 2, scope: !452)
!685 = distinct !DISubprogram(name: "compress_file", scope: !2, file: !2, line: 371, type: !686, scopeLine: 373, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !119, retainedNodes: !156)
!686 = !DISubroutineType(types: !687)
!687 = !{!153, !319, !142, !455}
!688 = !DILocalVariable(name: "compressor", arg: 1, scope: !685, file: !2, line: 371, type: !319)
!689 = !DILocation(line: 371, column: 45, scope: !685)
!690 = !DILocalVariable(name: "path", arg: 2, scope: !685, file: !2, line: 371, type: !142)
!691 = !DILocation(line: 371, column: 70, scope: !685)
!692 = !DILocalVariable(name: "options", arg: 3, scope: !685, file: !2, line: 372, type: !455)
!693 = !DILocation(line: 372, column: 30, scope: !685)
!694 = !DILocalVariable(name: "newpath", scope: !685, file: !2, line: 374, type: !155)
!695 = !DILocation(line: 374, column: 9, scope: !685)
!696 = !DILocalVariable(name: "in", scope: !685, file: !2, line: 375, type: !466)
!697 = !DILocation(line: 375, column: 21, scope: !685)
!698 = !DILocalVariable(name: "out", scope: !685, file: !2, line: 376, type: !466)
!699 = !DILocation(line: 376, column: 21, scope: !685)
!700 = !DILocalVariable(name: "stbuf", scope: !685, file: !2, line: 377, type: !479)
!701 = !DILocation(line: 377, column: 14, scope: !685)
!702 = !DILocalVariable(name: "ret", scope: !685, file: !2, line: 378, type: !153)
!703 = !DILocation(line: 378, column: 6, scope: !685)
!704 = !DILocalVariable(name: "ret2", scope: !685, file: !2, line: 379, type: !153)
!705 = !DILocation(line: 379, column: 6, scope: !685)
!706 = !DILocation(line: 381, column: 6, scope: !707)
!707 = distinct !DILexicalBlock(scope: !685, file: !2, line: 381, column: 6)
!708 = !DILocation(line: 381, column: 11, scope: !707)
!709 = !DILocation(line: 381, column: 19, scope: !707)
!710 = !DILocation(line: 381, column: 23, scope: !707)
!711 = !DILocation(line: 381, column: 32, scope: !707)
!712 = !DILocation(line: 381, column: 6, scope: !685)
!713 = !DILocalVariable(name: "path_nchars", scope: !714, file: !2, line: 382, type: !433)
!714 = distinct !DILexicalBlock(scope: !707, file: !2, line: 381, column: 43)
!715 = !DILocation(line: 382, column: 10, scope: !714)
!716 = !DILocalVariable(name: "suffix_nchars", scope: !714, file: !2, line: 382, type: !433)
!717 = !DILocation(line: 382, column: 23, scope: !714)
!718 = !DILocation(line: 384, column: 8, scope: !719)
!719 = distinct !DILexicalBlock(scope: !714, file: !2, line: 384, column: 7)
!720 = !DILocation(line: 384, column: 17, scope: !719)
!721 = !DILocation(line: 384, column: 23, scope: !719)
!722 = !DILocation(line: 384, column: 37, scope: !719)
!723 = !DILocation(line: 384, column: 43, scope: !719)
!724 = !DILocation(line: 384, column: 52, scope: !719)
!725 = !DILocation(line: 384, column: 26, scope: !719)
!726 = !DILocation(line: 384, column: 7, scope: !714)
!727 = !DILocation(line: 386, column: 8, scope: !728)
!728 = distinct !DILexicalBlock(scope: !719, file: !2, line: 384, column: 61)
!729 = !DILocation(line: 386, column: 14, scope: !728)
!730 = !DILocation(line: 386, column: 23, scope: !728)
!731 = !DILocation(line: 385, column: 4, scope: !728)
!732 = !DILocation(line: 387, column: 8, scope: !728)
!733 = !DILocation(line: 388, column: 4, scope: !728)
!734 = !DILocation(line: 390, column: 25, scope: !714)
!735 = !DILocation(line: 390, column: 17, scope: !714)
!736 = !DILocation(line: 390, column: 15, scope: !714)
!737 = !DILocation(line: 391, column: 27, scope: !714)
!738 = !DILocation(line: 391, column: 36, scope: !714)
!739 = !DILocation(line: 391, column: 19, scope: !714)
!740 = !DILocation(line: 391, column: 17, scope: !714)
!741 = !DILocation(line: 392, column: 22, scope: !714)
!742 = !DILocation(line: 392, column: 36, scope: !714)
!743 = !DILocation(line: 392, column: 34, scope: !714)
!744 = !DILocation(line: 392, column: 50, scope: !714)
!745 = !DILocation(line: 392, column: 55, scope: !714)
!746 = !DILocation(line: 392, column: 13, scope: !714)
!747 = !DILocation(line: 392, column: 11, scope: !714)
!748 = !DILocation(line: 394, column: 11, scope: !714)
!749 = !DILocation(line: 394, column: 20, scope: !714)
!750 = !DILocation(line: 394, column: 26, scope: !714)
!751 = !DILocation(line: 394, column: 3, scope: !714)
!752 = !DILocation(line: 395, column: 12, scope: !714)
!753 = !DILocation(line: 395, column: 20, scope: !714)
!754 = !DILocation(line: 395, column: 34, scope: !714)
!755 = !DILocation(line: 395, column: 43, scope: !714)
!756 = !DILocation(line: 396, column: 4, scope: !714)
!757 = !DILocation(line: 396, column: 18, scope: !714)
!758 = !DILocation(line: 395, column: 3, scope: !714)
!759 = !DILocation(line: 397, column: 2, scope: !714)
!760 = !DILocation(line: 399, column: 23, scope: !685)
!761 = !DILocation(line: 399, column: 8, scope: !685)
!762 = !DILocation(line: 399, column: 6, scope: !685)
!763 = !DILocation(line: 400, column: 6, scope: !764)
!764 = distinct !DILexicalBlock(scope: !685, file: !2, line: 400, column: 6)
!765 = !DILocation(line: 400, column: 10, scope: !764)
!766 = !DILocation(line: 400, column: 6, scope: !685)
!767 = !DILocation(line: 401, column: 3, scope: !764)
!768 = !DILocation(line: 403, column: 31, scope: !685)
!769 = !DILocation(line: 403, column: 40, scope: !685)
!770 = !DILocation(line: 403, column: 46, scope: !685)
!771 = !DILocation(line: 403, column: 49, scope: !685)
!772 = !DILocation(line: 403, column: 58, scope: !685)
!773 = !DILocation(line: 403, column: 63, scope: !685)
!774 = !DILocation(line: 404, column: 4, scope: !685)
!775 = !DILocation(line: 404, column: 9, scope: !685)
!776 = !DILocation(line: 404, column: 17, scope: !685)
!777 = !DILocation(line: 404, column: 20, scope: !685)
!778 = !DILocation(line: 404, column: 28, scope: !685)
!779 = !DILocation(line: 403, column: 8, scope: !685)
!780 = !DILocation(line: 403, column: 6, scope: !685)
!781 = !DILocation(line: 405, column: 6, scope: !782)
!782 = distinct !DILexicalBlock(scope: !685, file: !2, line: 405, column: 6)
!783 = !DILocation(line: 405, column: 10, scope: !782)
!784 = !DILocation(line: 405, column: 6, scope: !685)
!785 = !DILocation(line: 406, column: 3, scope: !782)
!786 = !DILocation(line: 408, column: 24, scope: !685)
!787 = !DILocation(line: 408, column: 33, scope: !685)
!788 = !DILocation(line: 408, column: 42, scope: !685)
!789 = !DILocation(line: 408, column: 8, scope: !685)
!790 = !DILocation(line: 408, column: 6, scope: !685)
!791 = !DILocation(line: 409, column: 6, scope: !792)
!792 = distinct !DILexicalBlock(scope: !685, file: !2, line: 409, column: 6)
!793 = !DILocation(line: 409, column: 10, scope: !792)
!794 = !DILocation(line: 409, column: 6, scope: !685)
!795 = !DILocation(line: 410, column: 3, scope: !792)
!796 = !DILocation(line: 412, column: 7, scope: !797)
!797 = distinct !DILexicalBlock(scope: !685, file: !2, line: 412, column: 6)
!798 = !DILocation(line: 412, column: 16, scope: !797)
!799 = !DILocation(line: 412, column: 22, scope: !797)
!800 = !DILocation(line: 412, column: 36, scope: !797)
!801 = !DILocation(line: 412, column: 25, scope: !797)
!802 = !DILocation(line: 412, column: 6, scope: !685)
!803 = !DILocation(line: 413, column: 3, scope: !804)
!804 = distinct !DILexicalBlock(scope: !797, file: !2, line: 412, column: 41)
!805 = !DILocation(line: 415, column: 7, scope: !804)
!806 = !DILocation(line: 416, column: 3, scope: !804)
!807 = !DILocation(line: 419, column: 37, scope: !685)
!808 = !DILocation(line: 419, column: 8, scope: !685)
!809 = !DILocation(line: 419, column: 6, scope: !685)
!810 = !DILocation(line: 420, column: 6, scope: !811)
!811 = distinct !DILexicalBlock(scope: !685, file: !2, line: 420, column: 6)
!812 = !DILocation(line: 420, column: 6, scope: !685)
!813 = !DILocation(line: 421, column: 3, scope: !811)
!814 = !DILocation(line: 423, column: 20, scope: !685)
!815 = !DILocation(line: 423, column: 8, scope: !685)
!816 = !DILocation(line: 423, column: 6, scope: !685)
!817 = !DILocation(line: 424, column: 6, scope: !818)
!818 = distinct !DILexicalBlock(scope: !685, file: !2, line: 424, column: 6)
!819 = !DILocation(line: 424, column: 10, scope: !818)
!820 = !DILocation(line: 424, column: 6, scope: !685)
!821 = !DILocation(line: 425, column: 3, scope: !818)
!822 = !DILocation(line: 427, column: 6, scope: !823)
!823 = distinct !DILexicalBlock(scope: !685, file: !2, line: 427, column: 6)
!824 = !DILocation(line: 427, column: 11, scope: !823)
!825 = !DILocation(line: 427, column: 19, scope: !823)
!826 = !DILocation(line: 427, column: 22, scope: !823)
!827 = !DILocation(line: 427, column: 30, scope: !823)
!828 = !DILocation(line: 427, column: 6, scope: !685)
!829 = !DILocation(line: 428, column: 26, scope: !823)
!830 = !DILocation(line: 428, column: 3, scope: !823)
!831 = !DILocation(line: 429, column: 6, scope: !685)
!832 = !DILocation(line: 429, column: 2, scope: !685)
!833 = !DILabel(scope: !685, name: "out_close_out", file: !2, line: 430)
!834 = !DILocation(line: 430, column: 1, scope: !685)
!835 = !DILocation(line: 431, column: 9, scope: !685)
!836 = !DILocation(line: 431, column: 7, scope: !685)
!837 = !DILocation(line: 432, column: 6, scope: !838)
!838 = distinct !DILexicalBlock(scope: !685, file: !2, line: 432, column: 6)
!839 = !DILocation(line: 432, column: 10, scope: !838)
!840 = !DILocation(line: 432, column: 6, scope: !685)
!841 = !DILocation(line: 433, column: 9, scope: !838)
!842 = !DILocation(line: 433, column: 7, scope: !838)
!843 = !DILocation(line: 433, column: 3, scope: !838)
!844 = !DILocation(line: 434, column: 6, scope: !845)
!845 = distinct !DILexicalBlock(scope: !685, file: !2, line: 434, column: 6)
!846 = !DILocation(line: 434, column: 10, scope: !845)
!847 = !DILocation(line: 434, column: 15, scope: !845)
!848 = !DILocation(line: 434, column: 18, scope: !845)
!849 = !DILocation(line: 434, column: 26, scope: !845)
!850 = !DILocation(line: 434, column: 6, scope: !685)
!851 = !DILocation(line: 435, column: 11, scope: !845)
!852 = !DILocation(line: 435, column: 3, scope: !845)
!853 = !DILocation(line: 434, column: 29, scope: !845)
!854 = !DILabel(scope: !685, name: "out_close_in", file: !2, line: 436)
!855 = !DILocation(line: 436, column: 1, scope: !685)
!856 = !DILocation(line: 437, column: 2, scope: !685)
!857 = !DILocation(line: 438, column: 6, scope: !858)
!858 = distinct !DILexicalBlock(scope: !685, file: !2, line: 438, column: 6)
!859 = !DILocation(line: 438, column: 10, scope: !858)
!860 = !DILocation(line: 438, column: 15, scope: !858)
!861 = !DILocation(line: 438, column: 18, scope: !858)
!862 = !DILocation(line: 438, column: 23, scope: !858)
!863 = !DILocation(line: 438, column: 31, scope: !858)
!864 = !DILocation(line: 438, column: 34, scope: !858)
!865 = !DILocation(line: 438, column: 42, scope: !858)
!866 = !DILocation(line: 438, column: 50, scope: !858)
!867 = !DILocation(line: 438, column: 54, scope: !858)
!868 = !DILocation(line: 438, column: 63, scope: !858)
!869 = !DILocation(line: 438, column: 6, scope: !685)
!870 = !DILocation(line: 439, column: 11, scope: !858)
!871 = !DILocation(line: 439, column: 3, scope: !858)
!872 = !DILabel(scope: !685, name: "out_free_newpath", file: !2, line: 440)
!873 = !DILocation(line: 440, column: 1, scope: !685)
!874 = !DILocation(line: 441, column: 7, scope: !685)
!875 = !DILocation(line: 441, column: 2, scope: !685)
!876 = !DILabel(scope: !685, name: "out", file: !2, line: 442)
!877 = !DILocation(line: 442, column: 1, scope: !685)
!878 = !DILocation(line: 443, column: 9, scope: !685)
!879 = !DILocation(line: 443, column: 2, scope: !685)
!880 = distinct !DISubprogram(name: "get_suffix", scope: !2, file: !2, line: 103, type: !881, scopeLine: 104, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !119, retainedNodes: !156)
!881 = !DISubroutineType(types: !882)
!882 = !{!142, !142, !142}
!883 = !DILocalVariable(name: "path", arg: 1, scope: !880, file: !2, line: 103, type: !142)
!884 = !DILocation(line: 103, column: 25, scope: !880)
!885 = !DILocalVariable(name: "suffix", arg: 2, scope: !880, file: !2, line: 103, type: !142)
!886 = !DILocation(line: 103, column: 44, scope: !880)
!887 = !DILocalVariable(name: "path_len", scope: !880, file: !2, line: 105, type: !433)
!888 = !DILocation(line: 105, column: 9, scope: !880)
!889 = !DILocation(line: 105, column: 28, scope: !880)
!890 = !DILocation(line: 105, column: 20, scope: !880)
!891 = !DILocalVariable(name: "suffix_len", scope: !880, file: !2, line: 106, type: !433)
!892 = !DILocation(line: 106, column: 9, scope: !880)
!893 = !DILocation(line: 106, column: 30, scope: !880)
!894 = !DILocation(line: 106, column: 22, scope: !880)
!895 = !DILocalVariable(name: "p", scope: !880, file: !2, line: 107, type: !142)
!896 = !DILocation(line: 107, column: 15, scope: !880)
!897 = !DILocation(line: 109, column: 6, scope: !898)
!898 = distinct !DILexicalBlock(scope: !880, file: !2, line: 109, column: 6)
!899 = !DILocation(line: 109, column: 18, scope: !898)
!900 = !DILocation(line: 109, column: 15, scope: !898)
!901 = !DILocation(line: 109, column: 6, scope: !880)
!902 = !DILocation(line: 110, column: 3, scope: !898)
!903 = !DILocation(line: 111, column: 7, scope: !880)
!904 = !DILocation(line: 111, column: 12, scope: !880)
!905 = !DILocation(line: 111, column: 23, scope: !880)
!906 = !DILocation(line: 111, column: 21, scope: !880)
!907 = !DILocation(line: 111, column: 4, scope: !880)
!908 = !DILocation(line: 112, column: 15, scope: !909)
!909 = distinct !DILexicalBlock(scope: !880, file: !2, line: 112, column: 6)
!910 = !DILocation(line: 112, column: 18, scope: !909)
!911 = !DILocation(line: 112, column: 6, scope: !909)
!912 = !DILocation(line: 112, column: 26, scope: !909)
!913 = !DILocation(line: 112, column: 6, scope: !880)
!914 = !DILocation(line: 113, column: 10, scope: !909)
!915 = !DILocation(line: 113, column: 3, scope: !909)
!916 = !DILocation(line: 114, column: 2, scope: !880)
!917 = !DILocation(line: 115, column: 1, scope: !880)
!918 = distinct !DISubprogram(name: "stat_file", scope: !2, file: !2, line: 221, type: !919, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !119, retainedNodes: !156)
!919 = !DISubroutineType(types: !920)
!920 = !{!153, !921, !922, !165}
!921 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !466, size: 64)
!922 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !479, size: 64)
!923 = !DILocalVariable(name: "in", arg: 1, scope: !918, file: !2, line: 221, type: !921)
!924 = !DILocation(line: 221, column: 31, scope: !918)
!925 = !DILocalVariable(name: "stbuf", arg: 2, scope: !918, file: !2, line: 221, type: !922)
!926 = !DILocation(line: 221, column: 48, scope: !918)
!927 = !DILocalVariable(name: "allow_hard_links", arg: 3, scope: !918, file: !2, line: 221, type: !165)
!928 = !DILocation(line: 221, column: 60, scope: !918)
!929 = !DILocation(line: 223, column: 12, scope: !930)
!930 = distinct !DILexicalBlock(scope: !918, file: !2, line: 223, column: 6)
!931 = !DILocation(line: 223, column: 16, scope: !930)
!932 = !DILocation(line: 223, column: 20, scope: !930)
!933 = !DILocation(line: 223, column: 6, scope: !930)
!934 = !DILocation(line: 223, column: 27, scope: !930)
!935 = !DILocation(line: 223, column: 6, scope: !918)
!936 = !DILocation(line: 224, column: 37, scope: !937)
!937 = distinct !DILexicalBlock(scope: !930, file: !2, line: 223, column: 33)
!938 = !DILocation(line: 224, column: 41, scope: !937)
!939 = !DILocation(line: 224, column: 3, scope: !937)
!940 = !DILocation(line: 225, column: 3, scope: !937)
!941 = !DILocation(line: 228, column: 7, scope: !942)
!942 = distinct !DILexicalBlock(scope: !918, file: !2, line: 228, column: 6)
!943 = !DILocation(line: 228, column: 31, scope: !942)
!944 = !DILocation(line: 228, column: 35, scope: !942)
!945 = !DILocation(line: 228, column: 39, scope: !942)
!946 = !DILocation(line: 228, column: 6, scope: !918)
!947 = !DILocation(line: 230, column: 7, scope: !948)
!948 = distinct !DILexicalBlock(scope: !942, file: !2, line: 228, column: 59)
!949 = !DILocation(line: 230, column: 11, scope: !948)
!950 = !DILocation(line: 230, column: 17, scope: !948)
!951 = !DILocation(line: 229, column: 3, scope: !948)
!952 = !DILocation(line: 232, column: 3, scope: !948)
!953 = !DILocation(line: 235, column: 6, scope: !954)
!954 = distinct !DILexicalBlock(scope: !918, file: !2, line: 235, column: 6)
!955 = !DILocation(line: 235, column: 13, scope: !954)
!956 = !DILocation(line: 235, column: 22, scope: !954)
!957 = !DILocation(line: 235, column: 26, scope: !954)
!958 = !DILocation(line: 235, column: 30, scope: !954)
!959 = !DILocation(line: 235, column: 6, scope: !918)
!960 = !DILocation(line: 237, column: 37, scope: !961)
!961 = distinct !DILexicalBlock(scope: !954, file: !2, line: 235, column: 48)
!962 = !DILocation(line: 237, column: 41, scope: !961)
!963 = !DILocation(line: 236, column: 3, scope: !961)
!964 = !DILocation(line: 238, column: 3, scope: !961)
!965 = !DILocation(line: 241, column: 2, scope: !918)
!966 = !DILocation(line: 242, column: 1, scope: !918)
!967 = distinct !DISubprogram(name: "do_decompress", scope: !2, file: !2, line: 169, type: !968, scopeLine: 171, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !119, retainedNodes: !156)
!968 = !DISubroutineType(types: !969)
!969 = !{!153, !285, !921, !921}
!970 = !DILocalVariable(name: "decompressor", arg: 1, scope: !967, file: !2, line: 169, type: !285)
!971 = !DILocation(line: 169, column: 47, scope: !967)
!972 = !DILocalVariable(name: "in", arg: 2, scope: !967, file: !2, line: 170, type: !921)
!973 = !DILocation(line: 170, column: 28, scope: !967)
!974 = !DILocalVariable(name: "out", arg: 3, scope: !967, file: !2, line: 170, type: !921)
!975 = !DILocation(line: 170, column: 52, scope: !967)
!976 = !DILocalVariable(name: "compressed_data", scope: !967, file: !2, line: 172, type: !977)
!977 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !978, size: 64)
!978 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !979)
!979 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !133, line: 53, baseType: !980)
!980 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint8_t", file: !135, line: 24, baseType: !981)
!981 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint8_t", file: !137, line: 38, baseType: !982)
!982 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!983 = !DILocation(line: 172, column: 12, scope: !967)
!984 = !DILocation(line: 172, column: 30, scope: !967)
!985 = !DILocation(line: 172, column: 34, scope: !967)
!986 = !DILocalVariable(name: "compressed_size", scope: !967, file: !2, line: 173, type: !433)
!987 = !DILocation(line: 173, column: 9, scope: !967)
!988 = !DILocation(line: 173, column: 27, scope: !967)
!989 = !DILocation(line: 173, column: 31, scope: !967)
!990 = !DILocalVariable(name: "uncompressed_data", scope: !967, file: !2, line: 174, type: !131)
!991 = !DILocation(line: 174, column: 8, scope: !967)
!992 = !DILocalVariable(name: "uncompressed_size", scope: !967, file: !2, line: 175, type: !433)
!993 = !DILocation(line: 175, column: 9, scope: !967)
!994 = !DILocalVariable(name: "result", scope: !967, file: !2, line: 176, type: !122)
!995 = !DILocation(line: 176, column: 25, scope: !967)
!996 = !DILocalVariable(name: "ret", scope: !967, file: !2, line: 177, type: !153)
!997 = !DILocation(line: 177, column: 6, scope: !967)
!998 = !DILocation(line: 179, column: 6, scope: !999)
!999 = distinct !DILexicalBlock(scope: !967, file: !2, line: 179, column: 6)
!1000 = !DILocation(line: 179, column: 22, scope: !999)
!1001 = !DILocation(line: 179, column: 6, scope: !967)
!1002 = !DILocation(line: 180, column: 42, scope: !1003)
!1003 = distinct !DILexicalBlock(scope: !999, file: !2, line: 179, column: 37)
!1004 = !DILocation(line: 180, column: 46, scope: !1003)
!1005 = !DILocation(line: 180, column: 9, scope: !1003)
!1006 = !DILocation(line: 181, column: 13, scope: !1003)
!1007 = !DILocation(line: 182, column: 9, scope: !1003)
!1008 = !DILocation(line: 185, column: 37, scope: !967)
!1009 = !DILocation(line: 185, column: 53, scope: !967)
!1010 = !DILocation(line: 185, column: 69, scope: !967)
!1011 = !DILocation(line: 185, column: 22, scope: !967)
!1012 = !DILocation(line: 185, column: 20, scope: !967)
!1013 = !DILocation(line: 187, column: 30, scope: !967)
!1014 = !DILocation(line: 187, column: 22, scope: !967)
!1015 = !DILocation(line: 187, column: 20, scope: !967)
!1016 = !DILocation(line: 188, column: 6, scope: !1017)
!1017 = distinct !DILexicalBlock(scope: !967, file: !2, line: 188, column: 6)
!1018 = !DILocation(line: 188, column: 24, scope: !1017)
!1019 = !DILocation(line: 188, column: 6, scope: !967)
!1020 = !DILocation(line: 190, column: 18, scope: !1021)
!1021 = distinct !DILexicalBlock(scope: !1017, file: !2, line: 188, column: 33)
!1022 = !DILocation(line: 190, column: 22, scope: !1021)
!1023 = !DILocation(line: 189, column: 3, scope: !1021)
!1024 = !DILocation(line: 191, column: 7, scope: !1021)
!1025 = !DILocation(line: 192, column: 3, scope: !1021)
!1026 = !DILocation(line: 195, column: 38, scope: !967)
!1027 = !DILocation(line: 196, column: 10, scope: !967)
!1028 = !DILocation(line: 197, column: 10, scope: !967)
!1029 = !DILocation(line: 198, column: 10, scope: !967)
!1030 = !DILocation(line: 199, column: 10, scope: !967)
!1031 = !DILocation(line: 195, column: 11, scope: !967)
!1032 = !DILocation(line: 195, column: 9, scope: !967)
!1033 = !DILocation(line: 201, column: 6, scope: !1034)
!1034 = distinct !DILexicalBlock(scope: !967, file: !2, line: 201, column: 6)
!1035 = !DILocation(line: 201, column: 13, scope: !1034)
!1036 = !DILocation(line: 201, column: 6, scope: !967)
!1037 = !DILocation(line: 203, column: 18, scope: !1038)
!1038 = distinct !DILexicalBlock(scope: !1034, file: !2, line: 201, column: 47)
!1039 = !DILocation(line: 203, column: 22, scope: !1038)
!1040 = !DILocation(line: 202, column: 3, scope: !1038)
!1041 = !DILocation(line: 204, column: 7, scope: !1038)
!1042 = !DILocation(line: 205, column: 3, scope: !1038)
!1043 = !DILocation(line: 208, column: 6, scope: !1044)
!1044 = distinct !DILexicalBlock(scope: !967, file: !2, line: 208, column: 6)
!1045 = !DILocation(line: 208, column: 13, scope: !1044)
!1046 = !DILocation(line: 208, column: 6, scope: !967)
!1047 = !DILocation(line: 209, column: 52, scope: !1048)
!1048 = distinct !DILexicalBlock(scope: !1044, file: !2, line: 208, column: 36)
!1049 = !DILocation(line: 209, column: 56, scope: !1048)
!1050 = !DILocation(line: 209, column: 3, scope: !1048)
!1051 = !DILocation(line: 210, column: 7, scope: !1048)
!1052 = !DILocation(line: 211, column: 3, scope: !1048)
!1053 = !DILocation(line: 214, column: 19, scope: !967)
!1054 = !DILocation(line: 214, column: 24, scope: !967)
!1055 = !DILocation(line: 214, column: 43, scope: !967)
!1056 = !DILocation(line: 214, column: 8, scope: !967)
!1057 = !DILocation(line: 214, column: 6, scope: !967)
!1058 = !DILocation(line: 214, column: 2, scope: !967)
!1059 = !DILabel(scope: !967, name: "out", file: !2, line: 215)
!1060 = !DILocation(line: 215, column: 1, scope: !967)
!1061 = !DILocation(line: 216, column: 7, scope: !967)
!1062 = !DILocation(line: 216, column: 2, scope: !967)
!1063 = !DILocation(line: 217, column: 9, scope: !967)
!1064 = !DILocation(line: 217, column: 2, scope: !967)
!1065 = distinct !DISubprogram(name: "restore_metadata", scope: !2, file: !2, line: 291, type: !1066, scopeLine: 293, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !119, retainedNodes: !156)
!1066 = !DISubroutineType(types: !1067)
!1067 = !{null, !921, !142, !1068}
!1068 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1069, size: 64)
!1069 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !479)
!1070 = !DILocalVariable(name: "out", arg: 1, scope: !1065, file: !2, line: 291, type: !921)
!1071 = !DILocation(line: 291, column: 38, scope: !1065)
!1072 = !DILocalVariable(name: "newpath", arg: 2, scope: !1065, file: !2, line: 291, type: !142)
!1073 = !DILocation(line: 291, column: 56, scope: !1065)
!1074 = !DILocalVariable(name: "stbuf", arg: 3, scope: !1065, file: !2, line: 292, type: !1068)
!1075 = !DILocation(line: 292, column: 23, scope: !1065)
!1076 = !DILocation(line: 294, column: 15, scope: !1065)
!1077 = !DILocation(line: 294, column: 20, scope: !1065)
!1078 = !DILocation(line: 294, column: 2, scope: !1065)
!1079 = !DILocation(line: 295, column: 26, scope: !1065)
!1080 = !DILocation(line: 295, column: 31, scope: !1065)
!1081 = !DILocation(line: 295, column: 2, scope: !1065)
!1082 = !DILocation(line: 296, column: 21, scope: !1065)
!1083 = !DILocation(line: 296, column: 26, scope: !1065)
!1084 = !DILocation(line: 296, column: 35, scope: !1065)
!1085 = !DILocation(line: 296, column: 2, scope: !1065)
!1086 = !DILocation(line: 297, column: 1, scope: !1065)
!1087 = distinct !DISubprogram(name: "load_u32_gzip", scope: !2, file: !2, line: 162, type: !1088, scopeLine: 163, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !119, retainedNodes: !156)
!1088 = !DISubroutineType(types: !1089)
!1089 = !{!132, !977}
!1090 = !DILocalVariable(name: "p", arg: 1, scope: !1087, file: !2, line: 162, type: !977)
!1091 = !DILocation(line: 162, column: 25, scope: !1087)
!1092 = !DILocation(line: 164, column: 15, scope: !1087)
!1093 = !DILocation(line: 164, column: 10, scope: !1087)
!1094 = !DILocation(line: 164, column: 20, scope: !1087)
!1095 = !DILocation(line: 164, column: 34, scope: !1087)
!1096 = !DILocation(line: 164, column: 29, scope: !1087)
!1097 = !DILocation(line: 164, column: 39, scope: !1087)
!1098 = !DILocation(line: 164, column: 26, scope: !1087)
!1099 = !DILocation(line: 165, column: 9, scope: !1087)
!1100 = !DILocation(line: 165, column: 4, scope: !1087)
!1101 = !DILocation(line: 165, column: 14, scope: !1087)
!1102 = !DILocation(line: 164, column: 45, scope: !1087)
!1103 = !DILocation(line: 165, column: 29, scope: !1087)
!1104 = !DILocation(line: 165, column: 24, scope: !1087)
!1105 = !DILocation(line: 165, column: 34, scope: !1087)
!1106 = !DILocation(line: 165, column: 21, scope: !1087)
!1107 = !DILocation(line: 164, column: 2, scope: !1087)
!1108 = distinct !DISubprogram(name: "restore_mode", scope: !2, file: !2, line: 245, type: !1109, scopeLine: 246, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !119, retainedNodes: !156)
!1109 = !DISubroutineType(types: !1110)
!1110 = !{null, !921, !1068}
!1111 = !DILocalVariable(name: "out", arg: 1, scope: !1108, file: !2, line: 245, type: !921)
!1112 = !DILocation(line: 245, column: 34, scope: !1108)
!1113 = !DILocalVariable(name: "stbuf", arg: 2, scope: !1108, file: !2, line: 245, type: !1068)
!1114 = !DILocation(line: 245, column: 58, scope: !1108)
!1115 = !DILocation(line: 248, column: 13, scope: !1116)
!1116 = distinct !DILexicalBlock(scope: !1108, file: !2, line: 248, column: 6)
!1117 = !DILocation(line: 248, column: 18, scope: !1116)
!1118 = !DILocation(line: 248, column: 22, scope: !1116)
!1119 = !DILocation(line: 248, column: 29, scope: !1116)
!1120 = !DILocation(line: 248, column: 6, scope: !1116)
!1121 = !DILocation(line: 248, column: 38, scope: !1116)
!1122 = !DILocation(line: 248, column: 6, scope: !1108)
!1123 = !DILocation(line: 249, column: 47, scope: !1116)
!1124 = !DILocation(line: 249, column: 52, scope: !1116)
!1125 = !DILocation(line: 249, column: 3, scope: !1116)
!1126 = !DILocation(line: 251, column: 1, scope: !1108)
!1127 = distinct !DISubprogram(name: "restore_owner_and_group", scope: !2, file: !2, line: 254, type: !1109, scopeLine: 255, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !119, retainedNodes: !156)
!1128 = !DILocalVariable(name: "out", arg: 1, scope: !1127, file: !2, line: 254, type: !921)
!1129 = !DILocation(line: 254, column: 45, scope: !1127)
!1130 = !DILocalVariable(name: "stbuf", arg: 2, scope: !1127, file: !2, line: 254, type: !1068)
!1131 = !DILocation(line: 254, column: 69, scope: !1127)
!1132 = !DILocation(line: 257, column: 13, scope: !1133)
!1133 = distinct !DILexicalBlock(scope: !1127, file: !2, line: 257, column: 6)
!1134 = !DILocation(line: 257, column: 18, scope: !1133)
!1135 = !DILocation(line: 257, column: 22, scope: !1133)
!1136 = !DILocation(line: 257, column: 29, scope: !1133)
!1137 = !DILocation(line: 257, column: 37, scope: !1133)
!1138 = !DILocation(line: 257, column: 44, scope: !1133)
!1139 = !DILocation(line: 257, column: 6, scope: !1133)
!1140 = !DILocation(line: 257, column: 52, scope: !1133)
!1141 = !DILocation(line: 257, column: 6, scope: !1127)
!1142 = !DILocation(line: 259, column: 6, scope: !1143)
!1143 = distinct !DILexicalBlock(scope: !1133, file: !2, line: 257, column: 58)
!1144 = !DILocation(line: 259, column: 11, scope: !1143)
!1145 = !DILocation(line: 258, column: 3, scope: !1143)
!1146 = !DILocation(line: 260, column: 2, scope: !1143)
!1147 = !DILocation(line: 262, column: 1, scope: !1127)
!1148 = distinct !DISubprogram(name: "restore_timestamps", scope: !2, file: !2, line: 265, type: !1066, scopeLine: 267, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !119, retainedNodes: !156)
!1149 = !DILocalVariable(name: "out", arg: 1, scope: !1148, file: !2, line: 265, type: !921)
!1150 = !DILocation(line: 265, column: 40, scope: !1148)
!1151 = !DILocalVariable(name: "newpath", arg: 2, scope: !1148, file: !2, line: 265, type: !142)
!1152 = !DILocation(line: 265, column: 58, scope: !1148)
!1153 = !DILocalVariable(name: "stbuf", arg: 3, scope: !1148, file: !2, line: 266, type: !1068)
!1154 = !DILocation(line: 266, column: 25, scope: !1148)
!1155 = !DILocalVariable(name: "ret", scope: !1148, file: !2, line: 268, type: !153)
!1156 = !DILocation(line: 268, column: 6, scope: !1148)
!1157 = !DILocalVariable(name: "times", scope: !1148, file: !2, line: 281, type: !1158)
!1158 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "utimbuf", file: !1159, line: 36, size: 128, elements: !1160)
!1159 = !DIFile(filename: "/usr/include/utime.h", directory: "", checksumkind: CSK_MD5, checksum: "8517d3e9959564fd0c5db78f786d6e11")
!1160 = !{!1161, !1162}
!1161 = !DIDerivedType(tag: DW_TAG_member, name: "actime", scope: !1158, file: !1159, line: 42, baseType: !506, size: 64)
!1162 = !DIDerivedType(tag: DW_TAG_member, name: "modtime", scope: !1158, file: !1159, line: 43, baseType: !506, size: 64, offset: 64)
!1163 = !DILocation(line: 281, column: 18, scope: !1148)
!1164 = !DILocation(line: 281, column: 26, scope: !1148)
!1165 = !DILocation(line: 282, column: 3, scope: !1148)
!1166 = !DILocation(line: 282, column: 10, scope: !1148)
!1167 = !DILocation(line: 282, column: 20, scope: !1148)
!1168 = !DILocation(line: 282, column: 27, scope: !1148)
!1169 = !DILocation(line: 284, column: 15, scope: !1148)
!1170 = !DILocation(line: 284, column: 8, scope: !1148)
!1171 = !DILocation(line: 284, column: 6, scope: !1148)
!1172 = !DILocation(line: 286, column: 6, scope: !1173)
!1173 = distinct !DILexicalBlock(scope: !1148, file: !2, line: 286, column: 6)
!1174 = !DILocation(line: 286, column: 10, scope: !1173)
!1175 = !DILocation(line: 286, column: 6, scope: !1148)
!1176 = !DILocation(line: 287, column: 53, scope: !1173)
!1177 = !DILocation(line: 287, column: 58, scope: !1173)
!1178 = !DILocation(line: 287, column: 3, scope: !1173)
!1179 = !DILocation(line: 288, column: 1, scope: !1148)
!1180 = distinct !DISubprogram(name: "has_suffix", scope: !2, file: !2, line: 118, type: !1181, scopeLine: 119, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !119, retainedNodes: !156)
!1181 = !DISubroutineType(types: !1182)
!1182 = !{!165, !142, !142}
!1183 = !DILocalVariable(name: "path", arg: 1, scope: !1180, file: !2, line: 118, type: !142)
!1184 = !DILocation(line: 118, column: 25, scope: !1180)
!1185 = !DILocalVariable(name: "suffix", arg: 2, scope: !1180, file: !2, line: 118, type: !142)
!1186 = !DILocation(line: 118, column: 44, scope: !1180)
!1187 = !DILocation(line: 120, column: 20, scope: !1180)
!1188 = !DILocation(line: 120, column: 26, scope: !1180)
!1189 = !DILocation(line: 120, column: 9, scope: !1180)
!1190 = !DILocation(line: 120, column: 34, scope: !1180)
!1191 = !DILocation(line: 120, column: 2, scope: !1180)
!1192 = distinct !DISubprogram(name: "do_compress", scope: !2, file: !2, line: 124, type: !1193, scopeLine: 126, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !119, retainedNodes: !156)
!1193 = !DISubroutineType(types: !1194)
!1194 = !{!153, !319, !921, !921}
!1195 = !DILocalVariable(name: "compressor", arg: 1, scope: !1192, file: !2, line: 124, type: !319)
!1196 = !DILocation(line: 124, column: 43, scope: !1192)
!1197 = !DILocalVariable(name: "in", arg: 2, scope: !1192, file: !2, line: 125, type: !921)
!1198 = !DILocation(line: 125, column: 26, scope: !1192)
!1199 = !DILocalVariable(name: "out", arg: 3, scope: !1192, file: !2, line: 125, type: !921)
!1200 = !DILocation(line: 125, column: 50, scope: !1192)
!1201 = !DILocalVariable(name: "uncompressed_data", scope: !1192, file: !2, line: 127, type: !1202)
!1202 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1203, size: 64)
!1203 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!1204 = !DILocation(line: 127, column: 14, scope: !1192)
!1205 = !DILocation(line: 127, column: 34, scope: !1192)
!1206 = !DILocation(line: 127, column: 38, scope: !1192)
!1207 = !DILocalVariable(name: "uncompressed_size", scope: !1192, file: !2, line: 128, type: !433)
!1208 = !DILocation(line: 128, column: 9, scope: !1192)
!1209 = !DILocation(line: 128, column: 29, scope: !1192)
!1210 = !DILocation(line: 128, column: 33, scope: !1192)
!1211 = !DILocalVariable(name: "compressed_data", scope: !1192, file: !2, line: 129, type: !131)
!1212 = !DILocation(line: 129, column: 8, scope: !1192)
!1213 = !DILocalVariable(name: "actual_compressed_size", scope: !1192, file: !2, line: 130, type: !433)
!1214 = !DILocation(line: 130, column: 9, scope: !1192)
!1215 = !DILocalVariable(name: "max_compressed_size", scope: !1192, file: !2, line: 131, type: !433)
!1216 = !DILocation(line: 131, column: 9, scope: !1192)
!1217 = !DILocalVariable(name: "ret", scope: !1192, file: !2, line: 132, type: !153)
!1218 = !DILocation(line: 132, column: 6, scope: !1192)
!1219 = !DILocation(line: 134, column: 55, scope: !1192)
!1220 = !DILocation(line: 135, column: 13, scope: !1192)
!1221 = !DILocation(line: 134, column: 24, scope: !1192)
!1222 = !DILocation(line: 134, column: 22, scope: !1192)
!1223 = !DILocation(line: 136, column: 28, scope: !1192)
!1224 = !DILocation(line: 136, column: 20, scope: !1192)
!1225 = !DILocation(line: 136, column: 18, scope: !1192)
!1226 = !DILocation(line: 137, column: 6, scope: !1227)
!1227 = distinct !DILexicalBlock(scope: !1192, file: !2, line: 137, column: 6)
!1228 = !DILocation(line: 137, column: 22, scope: !1227)
!1229 = !DILocation(line: 137, column: 6, scope: !1192)
!1230 = !DILocation(line: 139, column: 18, scope: !1231)
!1231 = distinct !DILexicalBlock(scope: !1227, file: !2, line: 137, column: 31)
!1232 = !DILocation(line: 139, column: 22, scope: !1231)
!1233 = !DILocation(line: 138, column: 3, scope: !1231)
!1234 = !DILocation(line: 140, column: 7, scope: !1231)
!1235 = !DILocation(line: 141, column: 3, scope: !1231)
!1236 = !DILocation(line: 144, column: 52, scope: !1192)
!1237 = !DILocation(line: 145, column: 10, scope: !1192)
!1238 = !DILocation(line: 146, column: 10, scope: !1192)
!1239 = !DILocation(line: 147, column: 10, scope: !1192)
!1240 = !DILocation(line: 148, column: 10, scope: !1192)
!1241 = !DILocation(line: 144, column: 27, scope: !1192)
!1242 = !DILocation(line: 144, column: 25, scope: !1192)
!1243 = !DILocation(line: 149, column: 6, scope: !1244)
!1244 = distinct !DILexicalBlock(scope: !1192, file: !2, line: 149, column: 6)
!1245 = !DILocation(line: 149, column: 29, scope: !1244)
!1246 = !DILocation(line: 149, column: 6, scope: !1192)
!1247 = !DILocation(line: 150, column: 3, scope: !1248)
!1248 = distinct !DILexicalBlock(scope: !1244, file: !2, line: 149, column: 35)
!1249 = !DILocation(line: 151, column: 7, scope: !1248)
!1250 = !DILocation(line: 152, column: 3, scope: !1248)
!1251 = !DILocation(line: 155, column: 19, scope: !1192)
!1252 = !DILocation(line: 155, column: 24, scope: !1192)
!1253 = !DILocation(line: 155, column: 41, scope: !1192)
!1254 = !DILocation(line: 155, column: 8, scope: !1192)
!1255 = !DILocation(line: 155, column: 6, scope: !1192)
!1256 = !DILocation(line: 155, column: 2, scope: !1192)
!1257 = !DILabel(scope: !1192, name: "out", file: !2, line: 156)
!1258 = !DILocation(line: 156, column: 1, scope: !1192)
!1259 = !DILocation(line: 157, column: 7, scope: !1192)
!1260 = !DILocation(line: 157, column: 2, scope: !1192)
!1261 = !DILocation(line: 158, column: 9, scope: !1192)
!1262 = !DILocation(line: 158, column: 2, scope: !1192)
