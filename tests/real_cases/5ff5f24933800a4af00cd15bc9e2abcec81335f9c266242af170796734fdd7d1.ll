; ModuleID = '/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-m17_lcx0/src/src/deflate_decompress.c'
source_filename = "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-m17_lcx0/src/src/deflate_decompress.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%struct.anon = type { [457 x i8], [128 x i32] }
%struct.deflate_decompressor = type { %union.anon, [402 x i32], [320 x i16] }
%union.anon = type { [1334 x i32] }

@decompress_impl = internal unnamed_addr global ptr @dispatch, align 8, !dbg !0
@precode_decode_results = internal constant [19 x i32] [i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15, i32 16, i32 17, i32 18], align 16, !dbg !165
@offset_decode_results = internal constant [32 x i32] [i32 1, i32 2, i32 3, i32 4, i32 65541, i32 65543, i32 131081, i32 131085, i32 196625, i32 196633, i32 262177, i32 262193, i32 327745, i32 327777, i32 393345, i32 393409, i32 459009, i32 459137, i32 524801, i32 525057, i32 590849, i32 591361, i32 657409, i32 658433, i32 724993, i32 727041, i32 794625, i32 798721, i32 868353, i32 876545, i32 950273, i32 966657], align 16, !dbg !169
@litlen_decode_results = internal constant [288 x i32] [i32 4194304, i32 4194305, i32 4194306, i32 4194307, i32 4194308, i32 4194309, i32 4194310, i32 4194311, i32 4194312, i32 4194313, i32 4194314, i32 4194315, i32 4194316, i32 4194317, i32 4194318, i32 4194319, i32 4194320, i32 4194321, i32 4194322, i32 4194323, i32 4194324, i32 4194325, i32 4194326, i32 4194327, i32 4194328, i32 4194329, i32 4194330, i32 4194331, i32 4194332, i32 4194333, i32 4194334, i32 4194335, i32 4194336, i32 4194337, i32 4194338, i32 4194339, i32 4194340, i32 4194341, i32 4194342, i32 4194343, i32 4194344, i32 4194345, i32 4194346, i32 4194347, i32 4194348, i32 4194349, i32 4194350, i32 4194351, i32 4194352, i32 4194353, i32 4194354, i32 4194355, i32 4194356, i32 4194357, i32 4194358, i32 4194359, i32 4194360, i32 4194361, i32 4194362, i32 4194363, i32 4194364, i32 4194365, i32 4194366, i32 4194367, i32 4194368, i32 4194369, i32 4194370, i32 4194371, i32 4194372, i32 4194373, i32 4194374, i32 4194375, i32 4194376, i32 4194377, i32 4194378, i32 4194379, i32 4194380, i32 4194381, i32 4194382, i32 4194383, i32 4194384, i32 4194385, i32 4194386, i32 4194387, i32 4194388, i32 4194389, i32 4194390, i32 4194391, i32 4194392, i32 4194393, i32 4194394, i32 4194395, i32 4194396, i32 4194397, i32 4194398, i32 4194399, i32 4194400, i32 4194401, i32 4194402, i32 4194403, i32 4194404, i32 4194405, i32 4194406, i32 4194407, i32 4194408, i32 4194409, i32 4194410, i32 4194411, i32 4194412, i32 4194413, i32 4194414, i32 4194415, i32 4194416, i32 4194417, i32 4194418, i32 4194419, i32 4194420, i32 4194421, i32 4194422, i32 4194423, i32 4194424, i32 4194425, i32 4194426, i32 4194427, i32 4194428, i32 4194429, i32 4194430, i32 4194431, i32 4194432, i32 4194433, i32 4194434, i32 4194435, i32 4194436, i32 4194437, i32 4194438, i32 4194439, i32 4194440, i32 4194441, i32 4194442, i32 4194443, i32 4194444, i32 4194445, i32 4194446, i32 4194447, i32 4194448, i32 4194449, i32 4194450, i32 4194451, i32 4194452, i32 4194453, i32 4194454, i32 4194455, i32 4194456, i32 4194457, i32 4194458, i32 4194459, i32 4194460, i32 4194461, i32 4194462, i32 4194463, i32 4194464, i32 4194465, i32 4194466, i32 4194467, i32 4194468, i32 4194469, i32 4194470, i32 4194471, i32 4194472, i32 4194473, i32 4194474, i32 4194475, i32 4194476, i32 4194477, i32 4194478, i32 4194479, i32 4194480, i32 4194481, i32 4194482, i32 4194483, i32 4194484, i32 4194485, i32 4194486, i32 4194487, i32 4194488, i32 4194489, i32 4194490, i32 4194491, i32 4194492, i32 4194493, i32 4194494, i32 4194495, i32 4194496, i32 4194497, i32 4194498, i32 4194499, i32 4194500, i32 4194501, i32 4194502, i32 4194503, i32 4194504, i32 4194505, i32 4194506, i32 4194507, i32 4194508, i32 4194509, i32 4194510, i32 4194511, i32 4194512, i32 4194513, i32 4194514, i32 4194515, i32 4194516, i32 4194517, i32 4194518, i32 4194519, i32 4194520, i32 4194521, i32 4194522, i32 4194523, i32 4194524, i32 4194525, i32 4194526, i32 4194527, i32 4194528, i32 4194529, i32 4194530, i32 4194531, i32 4194532, i32 4194533, i32 4194534, i32 4194535, i32 4194536, i32 4194537, i32 4194538, i32 4194539, i32 4194540, i32 4194541, i32 4194542, i32 4194543, i32 4194544, i32 4194545, i32 4194546, i32 4194547, i32 4194548, i32 4194549, i32 4194550, i32 4194551, i32 4194552, i32 4194553, i32 4194554, i32 4194555, i32 4194556, i32 4194557, i32 4194558, i32 4194559, i32 0, i32 768, i32 1024, i32 1280, i32 1536, i32 1792, i32 2048, i32 2304, i32 2560, i32 2817, i32 3329, i32 3841, i32 4353, i32 4866, i32 5890, i32 6914, i32 7938, i32 8963, i32 11011, i32 13059, i32 15107, i32 17156, i32 21252, i32 25348, i32 29444, i32 33541, i32 41733, i32 49925, i32 58117, i32 66048, i32 66048, i32 66048], align 16, !dbg !174
@_x86_cpu_features = external local_unnamed_addr global i32, align 4
@deflate_decompress_bmi2.deflate_precode_lens_permutation = internal unnamed_addr constant [19 x i8] c"\10\11\12\00\08\07\09\06\0A\05\0B\04\0C\03\0D\02\0E\01\0F", align 16, !dbg !179, !dbg !63

; Function Attrs: nounwind uwtable
define i32 @deflate_decompress(ptr noalias noundef %0, ptr noalias noundef %1, i64 noundef %2, ptr noalias noundef %3, i64 noundef %4, ptr noundef %5) local_unnamed_addr #0 !dbg !243 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !245, metadata !DIExpression()), !dbg !251
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !246, metadata !DIExpression()), !dbg !251
  tail call void @llvm.dbg.value(metadata i64 %2, metadata !247, metadata !DIExpression()), !dbg !251
  tail call void @llvm.dbg.value(metadata ptr %3, metadata !248, metadata !DIExpression()), !dbg !251
  tail call void @llvm.dbg.value(metadata i64 %4, metadata !249, metadata !DIExpression()), !dbg !251
  tail call void @llvm.dbg.value(metadata ptr %5, metadata !250, metadata !DIExpression()), !dbg !251
  %7 = load ptr, ptr @decompress_impl, align 8, !dbg !252, !tbaa !253
  %8 = tail call i32 %7(ptr noundef %0, ptr noundef %1, i64 noundef %2, ptr noundef %3, i64 noundef %4, ptr noundef %5) #13, !dbg !257, !callees !258
  ret i32 %8, !dbg !259
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(inaccessiblemem: readwrite) uwtable
define noalias noundef ptr @deflate_alloc_decompressor() local_unnamed_addr #1 !dbg !260 {
  %1 = tail call noalias dereferenceable_or_null(7584) ptr @malloc(i64 noundef 7584) #14, !dbg !263
  ret ptr %1, !dbg !264
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare !dbg !265 noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nounwind willreturn memory(argmem: readwrite, inaccessiblemem: readwrite) uwtable
define void @deflate_free_decompressor(ptr nocapture noundef %0) local_unnamed_addr #3 !dbg !269 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !273, metadata !DIExpression()), !dbg !274
  tail call void @free(ptr noundef %0) #13, !dbg !275
  ret void, !dbg !276
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare !dbg !277 void @free(ptr allocptr nocapture noundef) local_unnamed_addr #4

; Function Attrs: nounwind uwtable
define internal i32 @dispatch(ptr noalias noundef %0, ptr noalias noundef %1, i64 noundef %2, ptr noalias noundef %3, i64 noundef %4, ptr noundef %5) #0 !dbg !280 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !282, metadata !DIExpression()), !dbg !289
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !283, metadata !DIExpression()), !dbg !289
  tail call void @llvm.dbg.value(metadata i64 %2, metadata !284, metadata !DIExpression()), !dbg !289
  tail call void @llvm.dbg.value(metadata ptr %3, metadata !285, metadata !DIExpression()), !dbg !289
  tail call void @llvm.dbg.value(metadata i64 %4, metadata !286, metadata !DIExpression()), !dbg !289
  tail call void @llvm.dbg.value(metadata ptr %5, metadata !287, metadata !DIExpression()), !dbg !289
  tail call void @llvm.dbg.value(metadata ptr @deflate_decompress_default, metadata !288, metadata !DIExpression()), !dbg !289
  call void @llvm.dbg.value(metadata i32 512, metadata !290, metadata !DIExpression()), !dbg !297
  %7 = load i32, ptr @_x86_cpu_features, align 4, !dbg !300, !tbaa !302
  %8 = icmp eq i32 %7, 0, !dbg !304
  br i1 %8, label %9, label %11, !dbg !305

9:                                                ; preds = %6
  tail call void @x86_setup_cpu_features() #13, !dbg !306
  %10 = load i32, ptr @_x86_cpu_features, align 4, !dbg !307, !tbaa !302
  br label %11, !dbg !306

11:                                               ; preds = %6, %9
  %12 = phi i32 [ %10, %9 ], [ %7, %6 ], !dbg !307
  %13 = and i32 %12, 512, !dbg !308
  %14 = icmp eq i32 %13, 0, !dbg !307
  %15 = select i1 %14, ptr @deflate_decompress_default, ptr @deflate_decompress_bmi2, !dbg !309
  tail call void @llvm.dbg.value(metadata ptr %15, metadata !288, metadata !DIExpression()), !dbg !289
  store ptr %15, ptr @decompress_impl, align 8, !dbg !310, !tbaa !253
  %16 = tail call i32 %15(ptr noundef %0, ptr noundef %1, i64 noundef %2, ptr noundef %3, i64 noundef %4, ptr noundef %5) #13, !dbg !311, !callees !312
  ret i32 %16, !dbg !313
}

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define internal noundef i32 @deflate_decompress_default(ptr noalias nocapture noundef %0, ptr noalias noundef %1, i64 noundef %2, ptr noalias noundef %3, i64 noundef %4, ptr noundef writeonly %5) #5 !dbg !65 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !111, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !112, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %2, metadata !113, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %3, metadata !114, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %4, metadata !115, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %5, metadata !116, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %3, metadata !117, metadata !DIExpression()), !dbg !314
  %7 = getelementptr inbounds i8, ptr %3, i64 %4, !dbg !315
  tail call void @llvm.dbg.value(metadata ptr %7, metadata !118, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !120, metadata !DIExpression()), !dbg !314
  %8 = getelementptr inbounds i8, ptr %1, i64 %2, !dbg !316
  tail call void @llvm.dbg.value(metadata ptr %8, metadata !121, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 0, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 0, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 0, metadata !125, metadata !DIExpression()), !dbg !314
  %9 = ptrtoint ptr %8 to i64
  %10 = ptrtoint ptr %7 to i64
  %11 = getelementptr inbounds %struct.anon, ptr %0, i64 0, i32 1
  %12 = getelementptr inbounds %struct.deflate_decompressor, ptr %0, i64 0, i32 2
  %13 = getelementptr inbounds %struct.deflate_decompressor, ptr %0, i64 0, i32 1
  %14 = ptrtoint ptr %3 to i64
  %15 = getelementptr i8, ptr %0, i64 144, !dbg !317
  %16 = getelementptr i8, ptr %0, i64 256, !dbg !317
  %17 = getelementptr i8, ptr %0, i64 280, !dbg !317
  %18 = getelementptr i8, ptr %0, i64 288, !dbg !317
  br label %19, !dbg !317

19:                                               ; preds = %1264, %6
  %20 = phi i64 [ 0, %6 ], [ %1265, %1264 ], !dbg !318
  %21 = phi i32 [ 0, %6 ], [ %1266, %1264 ], !dbg !314
  %22 = phi i64 [ 0, %6 ], [ %1267, %1264 ], !dbg !314
  %23 = phi ptr [ %1, %6 ], [ %1268, %1264 ], !dbg !319
  %24 = phi ptr [ %3, %6 ], [ %1269, %1264 ], !dbg !320
  tail call void @llvm.dbg.value(metadata ptr %24, metadata !117, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %23, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %22, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 %21, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %20, metadata !125, metadata !DIExpression()), !dbg !314
  call void @llvm.dbg.label(metadata !135), !dbg !321
  %25 = icmp ugt i32 %21, 16, !dbg !322
  br i1 %25, label %162, label %26, !dbg !324

26:                                               ; preds = %19
  %27 = ptrtoint ptr %23 to i64, !dbg !325
  %28 = sub i64 %9, %27, !dbg !325
  %29 = icmp ugt i64 %28, 7, !dbg !325
  br i1 %29, label %33, label %30, !dbg !328, !prof !329

30:                                               ; preds = %26
  %31 = zext nneg i32 %21 to i64, !dbg !325
  tail call void @llvm.dbg.value(metadata ptr %23, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %22, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 %21, metadata !124, metadata !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %20, metadata !125, metadata !DIExpression()), !dbg !314
  %32 = icmp eq ptr %23, %8, !dbg !330
  br i1 %32, label %50, label %44, !dbg !333, !prof !334

33:                                               ; preds = %26
  call void @llvm.dbg.value(metadata ptr %23, metadata !335, metadata !DIExpression()), !dbg !340
  call void @llvm.dbg.value(metadata ptr %23, metadata !343, metadata !DIExpression()), !dbg !348
  tail call void @llvm.dbg.value(metadata ptr %23, metadata !351, metadata !DIExpression()), !dbg !356
  %34 = load i64, ptr %23, align 1, !dbg !359, !tbaa !360
  %35 = zext nneg i32 %21 to i64, !dbg !363
  %36 = shl i64 %34, %35, !dbg !363
  %37 = or i64 %36, %22, !dbg !363
  tail call void @llvm.dbg.value(metadata i64 %37, metadata !123, metadata !DIExpression()), !dbg !314
  %38 = sub nuw nsw i64 64, %35, !dbg !363
  %39 = lshr i64 %38, 3, !dbg !363
  %40 = getelementptr inbounds i8, ptr %23, i64 %39, !dbg !363
  tail call void @llvm.dbg.value(metadata ptr %40, metadata !120, metadata !DIExpression()), !dbg !314
  %41 = trunc i64 %38 to i32, !dbg !363
  %42 = and i32 %41, 120, !dbg !363
  %43 = add nuw nsw i32 %42, %21, !dbg !363
  tail call void @llvm.dbg.value(metadata i32 %43, metadata !124, metadata !DIExpression()), !dbg !314
  br label %162, !dbg !363

44:                                               ; preds = %30
  %45 = getelementptr inbounds i8, ptr %23, i64 1, !dbg !330
  tail call void @llvm.dbg.value(metadata ptr %45, metadata !120, metadata !DIExpression()), !dbg !314
  %46 = load i8, ptr %23, align 1, !dbg !330, !tbaa !364
  %47 = zext i8 %46 to i64, !dbg !330
  %48 = shl nuw nsw i64 %47, %31, !dbg !330
  %49 = or i64 %48, %22, !dbg !330
  tail call void @llvm.dbg.value(metadata i64 %49, metadata !123, metadata !DIExpression()), !dbg !314
  br label %52, !dbg !330

50:                                               ; preds = %30
  %51 = add i64 %20, 1, !dbg !330
  tail call void @llvm.dbg.value(metadata i64 %51, metadata !125, metadata !DIExpression()), !dbg !314
  br label %52

52:                                               ; preds = %50, %44
  %53 = phi i64 [ %20, %44 ], [ %51, %50 ], !dbg !314
  %54 = phi i64 [ %49, %44 ], [ %22, %50 ], !dbg !314
  %55 = phi ptr [ %45, %44 ], [ %8, %50 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %55, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %54, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %53, metadata !125, metadata !DIExpression()), !dbg !314
  %56 = add nuw nsw i64 %31, 8, !dbg !333
  tail call void @llvm.dbg.value(metadata i64 %56, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %55, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %54, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %56, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %53, metadata !125, metadata !DIExpression()), !dbg !314
  %57 = icmp eq ptr %55, %8, !dbg !330
  br i1 %57, label %64, label %58, !dbg !333, !prof !334

58:                                               ; preds = %52
  %59 = getelementptr inbounds i8, ptr %55, i64 1, !dbg !330
  tail call void @llvm.dbg.value(metadata ptr %59, metadata !120, metadata !DIExpression()), !dbg !314
  %60 = load i8, ptr %55, align 1, !dbg !330, !tbaa !364
  %61 = zext i8 %60 to i64, !dbg !330
  %62 = shl nuw i64 %61, %56, !dbg !330
  %63 = or i64 %62, %54, !dbg !330
  tail call void @llvm.dbg.value(metadata i64 %63, metadata !123, metadata !DIExpression()), !dbg !314
  br label %66, !dbg !330

64:                                               ; preds = %52
  %65 = add i64 %53, 1, !dbg !330
  tail call void @llvm.dbg.value(metadata i64 %65, metadata !125, metadata !DIExpression()), !dbg !314
  br label %66

66:                                               ; preds = %64, %58
  %67 = phi i64 [ %53, %58 ], [ %65, %64 ], !dbg !314
  %68 = phi i64 [ %63, %58 ], [ %54, %64 ], !dbg !314
  %69 = phi ptr [ %59, %58 ], [ %8, %64 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %69, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %68, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %67, metadata !125, metadata !DIExpression()), !dbg !314
  %70 = add nuw nsw i64 %31, 16, !dbg !333
  tail call void @llvm.dbg.value(metadata i64 %70, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %69, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %68, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %70, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %67, metadata !125, metadata !DIExpression()), !dbg !314
  %71 = icmp eq ptr %69, %8, !dbg !330
  br i1 %71, label %78, label %72, !dbg !333, !prof !334

72:                                               ; preds = %66
  %73 = getelementptr inbounds i8, ptr %69, i64 1, !dbg !330
  tail call void @llvm.dbg.value(metadata ptr %73, metadata !120, metadata !DIExpression()), !dbg !314
  %74 = load i8, ptr %69, align 1, !dbg !330, !tbaa !364
  %75 = zext i8 %74 to i64, !dbg !330
  %76 = shl nuw i64 %75, %70, !dbg !330
  %77 = or i64 %76, %68, !dbg !330
  tail call void @llvm.dbg.value(metadata i64 %77, metadata !123, metadata !DIExpression()), !dbg !314
  br label %80, !dbg !330

78:                                               ; preds = %66
  %79 = add i64 %67, 1, !dbg !330
  tail call void @llvm.dbg.value(metadata i64 %79, metadata !125, metadata !DIExpression()), !dbg !314
  br label %80

80:                                               ; preds = %78, %72
  %81 = phi i64 [ %67, %72 ], [ %79, %78 ], !dbg !314
  %82 = phi i64 [ %77, %72 ], [ %68, %78 ], !dbg !314
  %83 = phi ptr [ %73, %72 ], [ %8, %78 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %83, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %82, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %81, metadata !125, metadata !DIExpression()), !dbg !314
  %84 = add nuw nsw i64 %31, 24, !dbg !333
  tail call void @llvm.dbg.value(metadata i64 %84, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %83, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %82, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %84, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %81, metadata !125, metadata !DIExpression()), !dbg !314
  %85 = icmp eq ptr %83, %8, !dbg !330
  br i1 %85, label %92, label %86, !dbg !333, !prof !334

86:                                               ; preds = %80
  %87 = getelementptr inbounds i8, ptr %83, i64 1, !dbg !330
  tail call void @llvm.dbg.value(metadata ptr %87, metadata !120, metadata !DIExpression()), !dbg !314
  %88 = load i8, ptr %83, align 1, !dbg !330, !tbaa !364
  %89 = zext i8 %88 to i64, !dbg !330
  %90 = shl nuw i64 %89, %84, !dbg !330
  %91 = or i64 %90, %82, !dbg !330
  tail call void @llvm.dbg.value(metadata i64 %91, metadata !123, metadata !DIExpression()), !dbg !314
  br label %94, !dbg !330

92:                                               ; preds = %80
  %93 = add i64 %81, 1, !dbg !330
  tail call void @llvm.dbg.value(metadata i64 %93, metadata !125, metadata !DIExpression()), !dbg !314
  br label %94

94:                                               ; preds = %92, %86
  %95 = phi i64 [ %81, %86 ], [ %93, %92 ], !dbg !314
  %96 = phi i64 [ %91, %86 ], [ %82, %92 ], !dbg !314
  %97 = phi ptr [ %87, %86 ], [ %8, %92 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %97, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %96, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %95, metadata !125, metadata !DIExpression()), !dbg !314
  %98 = or disjoint i64 %31, 32, !dbg !333
  tail call void @llvm.dbg.value(metadata i64 %98, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %97, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %96, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %98, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %95, metadata !125, metadata !DIExpression()), !dbg !314
  %99 = icmp eq ptr %97, %8, !dbg !330
  br i1 %99, label %106, label %100, !dbg !333, !prof !334

100:                                              ; preds = %94
  %101 = getelementptr inbounds i8, ptr %97, i64 1, !dbg !330
  tail call void @llvm.dbg.value(metadata ptr %101, metadata !120, metadata !DIExpression()), !dbg !314
  %102 = load i8, ptr %97, align 1, !dbg !330, !tbaa !364
  %103 = zext i8 %102 to i64, !dbg !330
  %104 = shl nuw i64 %103, %98, !dbg !330
  %105 = or i64 %104, %96, !dbg !330
  tail call void @llvm.dbg.value(metadata i64 %105, metadata !123, metadata !DIExpression()), !dbg !314
  br label %108, !dbg !330

106:                                              ; preds = %94
  %107 = add i64 %95, 1, !dbg !330
  tail call void @llvm.dbg.value(metadata i64 %107, metadata !125, metadata !DIExpression()), !dbg !314
  br label %108

108:                                              ; preds = %106, %100
  %109 = phi i64 [ %95, %100 ], [ %107, %106 ], !dbg !314
  %110 = phi i64 [ %105, %100 ], [ %96, %106 ], !dbg !314
  %111 = phi ptr [ %101, %100 ], [ %8, %106 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %111, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %110, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %109, metadata !125, metadata !DIExpression()), !dbg !314
  %112 = add nuw nsw i64 %31, 40, !dbg !333
  tail call void @llvm.dbg.value(metadata i64 %112, metadata !124, metadata !DIExpression()), !dbg !314
  %113 = icmp ult i64 %98, 49, !dbg !325
  br i1 %113, label %114, label %156, !dbg !333, !llvm.loop !365

114:                                              ; preds = %108
  tail call void @llvm.dbg.value(metadata ptr %111, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %110, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %112, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %109, metadata !125, metadata !DIExpression()), !dbg !314
  %115 = icmp eq ptr %111, %8, !dbg !330
  br i1 %115, label %122, label %116, !dbg !333, !prof !334

116:                                              ; preds = %114
  %117 = getelementptr inbounds i8, ptr %111, i64 1, !dbg !330
  tail call void @llvm.dbg.value(metadata ptr %117, metadata !120, metadata !DIExpression()), !dbg !314
  %118 = load i8, ptr %111, align 1, !dbg !330, !tbaa !364
  %119 = zext i8 %118 to i64, !dbg !330
  %120 = shl nuw i64 %119, %112, !dbg !330
  %121 = or i64 %120, %110, !dbg !330
  tail call void @llvm.dbg.value(metadata i64 %121, metadata !123, metadata !DIExpression()), !dbg !314
  br label %124, !dbg !330

122:                                              ; preds = %114
  %123 = add i64 %109, 1, !dbg !330
  tail call void @llvm.dbg.value(metadata i64 %123, metadata !125, metadata !DIExpression()), !dbg !314
  br label %124

124:                                              ; preds = %122, %116
  %125 = phi i64 [ %109, %116 ], [ %123, %122 ], !dbg !314
  %126 = phi i64 [ %121, %116 ], [ %110, %122 ], !dbg !314
  %127 = phi ptr [ %117, %116 ], [ %8, %122 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %127, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %126, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %125, metadata !125, metadata !DIExpression()), !dbg !314
  %128 = add nuw nsw i64 %31, 48, !dbg !333
  tail call void @llvm.dbg.value(metadata i64 %128, metadata !124, metadata !DIExpression()), !dbg !314
  %129 = icmp ult i32 %21, 9, !dbg !325
  br i1 %129, label %130, label %156, !dbg !333, !llvm.loop !365

130:                                              ; preds = %124
  tail call void @llvm.dbg.value(metadata ptr %127, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %126, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %128, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %125, metadata !125, metadata !DIExpression()), !dbg !314
  %131 = icmp eq ptr %127, %8, !dbg !330
  br i1 %131, label %138, label %132, !dbg !333, !prof !334

132:                                              ; preds = %130
  %133 = getelementptr inbounds i8, ptr %127, i64 1, !dbg !330
  tail call void @llvm.dbg.value(metadata ptr %133, metadata !120, metadata !DIExpression()), !dbg !314
  %134 = load i8, ptr %127, align 1, !dbg !330, !tbaa !364
  %135 = zext i8 %134 to i64, !dbg !330
  %136 = shl nuw i64 %135, %128, !dbg !330
  %137 = or i64 %136, %126, !dbg !330
  tail call void @llvm.dbg.value(metadata i64 %137, metadata !123, metadata !DIExpression()), !dbg !314
  br label %140, !dbg !330

138:                                              ; preds = %130
  %139 = add i64 %125, 1, !dbg !330
  tail call void @llvm.dbg.value(metadata i64 %139, metadata !125, metadata !DIExpression()), !dbg !314
  br label %140

140:                                              ; preds = %138, %132
  %141 = phi i64 [ %125, %132 ], [ %139, %138 ], !dbg !314
  %142 = phi i64 [ %137, %132 ], [ %126, %138 ], !dbg !314
  %143 = phi ptr [ %133, %132 ], [ %8, %138 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %143, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %142, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %141, metadata !125, metadata !DIExpression()), !dbg !314
  %144 = add nuw nsw i64 %31, 56, !dbg !333
  tail call void @llvm.dbg.value(metadata i64 %144, metadata !124, metadata !DIExpression()), !dbg !314
  %145 = icmp eq i32 %21, 0, !dbg !325
  br i1 %145, label %146, label %156, !dbg !333, !llvm.loop !365

146:                                              ; preds = %140
  tail call void @llvm.dbg.value(metadata ptr %143, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %142, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %144, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %141, metadata !125, metadata !DIExpression()), !dbg !314
  %147 = icmp eq ptr %143, %8, !dbg !330
  br i1 %147, label %154, label %148, !dbg !333, !prof !334

148:                                              ; preds = %146
  %149 = getelementptr inbounds i8, ptr %143, i64 1, !dbg !330
  tail call void @llvm.dbg.value(metadata ptr %149, metadata !120, metadata !DIExpression()), !dbg !314
  %150 = load i8, ptr %143, align 1, !dbg !330, !tbaa !364
  %151 = zext i8 %150 to i64, !dbg !330
  %152 = shl nuw i64 %151, %144, !dbg !330
  %153 = or i64 %152, %142, !dbg !330
  tail call void @llvm.dbg.value(metadata i64 %153, metadata !123, metadata !DIExpression()), !dbg !314
  br label %156, !dbg !330

154:                                              ; preds = %146
  %155 = add i64 %141, 1, !dbg !330
  tail call void @llvm.dbg.value(metadata i64 %155, metadata !125, metadata !DIExpression()), !dbg !314
  br label %156

156:                                              ; preds = %148, %154, %140, %124, %108
  %157 = phi i64 [ %109, %108 ], [ %125, %124 ], [ %141, %140 ], [ %141, %148 ], [ %155, %154 ], !dbg !314
  %158 = phi i64 [ %110, %108 ], [ %126, %124 ], [ %142, %140 ], [ %153, %148 ], [ %142, %154 ], !dbg !314
  %159 = phi ptr [ %111, %108 ], [ %127, %124 ], [ %143, %140 ], [ %149, %148 ], [ %8, %154 ], !dbg !314
  %160 = phi i64 [ %112, %108 ], [ %128, %124 ], [ %144, %140 ], [ 64, %154 ], [ 64, %148 ], !dbg !333
  %161 = trunc i64 %160 to i32, !dbg !366
  br label %162, !dbg !366

162:                                              ; preds = %156, %33, %19
  %163 = phi i64 [ %20, %19 ], [ %20, %33 ], [ %157, %156 ], !dbg !318
  %164 = phi i32 [ %21, %19 ], [ %43, %33 ], [ %161, %156 ], !dbg !314
  %165 = phi i64 [ %22, %19 ], [ %37, %33 ], [ %158, %156 ], !dbg !314
  %166 = phi ptr [ %23, %19 ], [ %40, %33 ], [ %159, %156 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %166, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %163, metadata !125, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %165, metadata !134, metadata !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value)), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %165, metadata !123, metadata !DIExpression(DW_OP_constu, 1, DW_OP_shr, DW_OP_stack_value)), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 %164, metadata !124, metadata !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value)), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %165, metadata !127, metadata !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value)), !dbg !314
  %167 = trunc i64 %165 to i32, !dbg !366
  %168 = lshr i32 %167, 1, !dbg !366
  %169 = and i32 %168, 3, !dbg !366
  tail call void @llvm.dbg.value(metadata i32 %168, metadata !134, metadata !DIExpression(DW_OP_constu, 3, DW_OP_and, DW_OP_stack_value)), !dbg !314
  %170 = lshr i64 %165, 3, !dbg !366
  tail call void @llvm.dbg.value(metadata i64 %170, metadata !123, metadata !DIExpression()), !dbg !314
  %171 = add i32 %164, -3, !dbg !366
  tail call void @llvm.dbg.value(metadata i32 %171, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 %168, metadata !128, metadata !DIExpression(DW_OP_constu, 3, DW_OP_and, DW_OP_stack_value)), !dbg !314
  switch i32 %169, label %1280 [
    i32 2, label %172
    i32 0, label %641
    i32 1, label %669
  ], !dbg !367, !prof !368

172:                                              ; preds = %162
  %173 = trunc i64 %170 to i32, !dbg !369
  %174 = and i32 %173, 31, !dbg !369
  tail call void @llvm.dbg.value(metadata i32 %174, metadata !134, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %165, metadata !123, metadata !DIExpression(DW_OP_constu, 8, DW_OP_shr, DW_OP_stack_value)), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 %164, metadata !124, metadata !DIExpression(DW_OP_constu, 8, DW_OP_minus, DW_OP_stack_value)), !dbg !314
  %175 = add nuw nsw i32 %174, 257, !dbg !370
  tail call void @llvm.dbg.value(metadata i32 %175, metadata !131, metadata !DIExpression()), !dbg !314
  %176 = lshr i32 %167, 8, !dbg !371
  %177 = and i32 %176, 31, !dbg !371
  tail call void @llvm.dbg.value(metadata i32 %177, metadata !134, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %165, metadata !123, metadata !DIExpression(DW_OP_constu, 13, DW_OP_shr, DW_OP_stack_value)), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 %164, metadata !124, metadata !DIExpression(DW_OP_constu, 13, DW_OP_minus, DW_OP_stack_value)), !dbg !314
  %178 = add nuw nsw i32 %177, 1, !dbg !372
  tail call void @llvm.dbg.value(metadata i32 %178, metadata !132, metadata !DIExpression()), !dbg !314
  %179 = lshr i32 %167, 13, !dbg !373
  %180 = and i32 %179, 15, !dbg !373
  tail call void @llvm.dbg.value(metadata i32 %179, metadata !134, metadata !DIExpression(DW_OP_constu, 15, DW_OP_and, DW_OP_stack_value)), !dbg !314
  %181 = lshr i64 %165, 17, !dbg !373
  tail call void @llvm.dbg.value(metadata i64 %181, metadata !123, metadata !DIExpression()), !dbg !314
  %182 = add i32 %164, -17, !dbg !373
  tail call void @llvm.dbg.value(metadata i32 %182, metadata !124, metadata !DIExpression()), !dbg !314
  %183 = add nuw nsw i32 %180, 4, !dbg !374
  tail call void @llvm.dbg.value(metadata i32 %180, metadata !136, metadata !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value)), !dbg !375
  %184 = icmp ugt i32 %182, 56, !dbg !376
  br i1 %184, label %329, label %185, !dbg !380

185:                                              ; preds = %172
  %186 = ptrtoint ptr %166 to i64, !dbg !381
  %187 = sub i64 %9, %186, !dbg !381
  %188 = icmp ugt i64 %187, 7, !dbg !381
  br i1 %188, label %192, label %189, !dbg !384, !prof !329

189:                                              ; preds = %185
  %190 = zext nneg i32 %182 to i64, !dbg !381
  tail call void @llvm.dbg.value(metadata ptr %166, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %181, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 %182, metadata !124, metadata !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %163, metadata !125, metadata !DIExpression()), !dbg !314
  %191 = icmp eq ptr %166, %8, !dbg !385
  br i1 %191, label %209, label %203, !dbg !388, !prof !334

192:                                              ; preds = %185
  call void @llvm.dbg.value(metadata ptr %166, metadata !335, metadata !DIExpression()), !dbg !389
  call void @llvm.dbg.value(metadata ptr %166, metadata !343, metadata !DIExpression()), !dbg !392
  tail call void @llvm.dbg.value(metadata ptr %166, metadata !351, metadata !DIExpression()), !dbg !394
  %193 = load i64, ptr %166, align 1, !dbg !396, !tbaa !360
  %194 = zext nneg i32 %182 to i64, !dbg !397
  %195 = shl i64 %193, %194, !dbg !397
  %196 = or i64 %195, %181, !dbg !397
  tail call void @llvm.dbg.value(metadata i64 %196, metadata !123, metadata !DIExpression()), !dbg !314
  %197 = sub nuw nsw i64 64, %194, !dbg !397
  %198 = lshr i64 %197, 3, !dbg !397
  %199 = getelementptr inbounds i8, ptr %166, i64 %198, !dbg !397
  tail call void @llvm.dbg.value(metadata ptr %199, metadata !120, metadata !DIExpression()), !dbg !314
  %200 = trunc i64 %197 to i32, !dbg !397
  %201 = and i32 %200, 120, !dbg !397
  %202 = add nuw nsw i32 %201, %182, !dbg !397
  tail call void @llvm.dbg.value(metadata i32 %202, metadata !124, metadata !DIExpression()), !dbg !314
  br label %329, !dbg !397

203:                                              ; preds = %189
  %204 = getelementptr inbounds i8, ptr %166, i64 1, !dbg !385
  tail call void @llvm.dbg.value(metadata ptr %204, metadata !120, metadata !DIExpression()), !dbg !314
  %205 = load i8, ptr %166, align 1, !dbg !385, !tbaa !364
  %206 = zext i8 %205 to i64, !dbg !385
  %207 = shl nuw i64 %206, %190, !dbg !385
  %208 = or i64 %207, %181, !dbg !385
  tail call void @llvm.dbg.value(metadata i64 %208, metadata !123, metadata !DIExpression()), !dbg !314
  br label %211, !dbg !385

209:                                              ; preds = %189
  %210 = add i64 %163, 1, !dbg !385
  tail call void @llvm.dbg.value(metadata i64 %210, metadata !125, metadata !DIExpression()), !dbg !314
  br label %211

211:                                              ; preds = %209, %203
  %212 = phi i64 [ %163, %203 ], [ %210, %209 ], !dbg !314
  %213 = phi i64 [ %208, %203 ], [ %181, %209 ], !dbg !375
  %214 = phi ptr [ %204, %203 ], [ %8, %209 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %214, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %213, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %212, metadata !125, metadata !DIExpression()), !dbg !314
  %215 = add nuw nsw i64 %190, 8, !dbg !388
  tail call void @llvm.dbg.value(metadata i64 %215, metadata !124, metadata !DIExpression()), !dbg !314
  %216 = icmp ult i32 %182, 49, !dbg !381
  br i1 %216, label %217, label %323, !dbg !388, !llvm.loop !398

217:                                              ; preds = %211
  tail call void @llvm.dbg.value(metadata ptr %214, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %213, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %215, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %212, metadata !125, metadata !DIExpression()), !dbg !314
  %218 = icmp eq ptr %214, %8, !dbg !385
  br i1 %218, label %225, label %219, !dbg !388, !prof !334

219:                                              ; preds = %217
  %220 = getelementptr inbounds i8, ptr %214, i64 1, !dbg !385
  tail call void @llvm.dbg.value(metadata ptr %220, metadata !120, metadata !DIExpression()), !dbg !314
  %221 = load i8, ptr %214, align 1, !dbg !385, !tbaa !364
  %222 = zext i8 %221 to i64, !dbg !385
  %223 = shl nuw i64 %222, %215, !dbg !385
  %224 = or i64 %223, %213, !dbg !385
  tail call void @llvm.dbg.value(metadata i64 %224, metadata !123, metadata !DIExpression()), !dbg !314
  br label %227, !dbg !385

225:                                              ; preds = %217
  %226 = add i64 %212, 1, !dbg !385
  tail call void @llvm.dbg.value(metadata i64 %226, metadata !125, metadata !DIExpression()), !dbg !314
  br label %227

227:                                              ; preds = %225, %219
  %228 = phi i64 [ %212, %219 ], [ %226, %225 ], !dbg !314
  %229 = phi i64 [ %224, %219 ], [ %213, %225 ], !dbg !375
  %230 = phi ptr [ %220, %219 ], [ %8, %225 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %230, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %229, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %228, metadata !125, metadata !DIExpression()), !dbg !314
  %231 = add nuw nsw i64 %190, 16, !dbg !388
  tail call void @llvm.dbg.value(metadata i64 %231, metadata !124, metadata !DIExpression()), !dbg !314
  %232 = icmp ult i32 %182, 41, !dbg !381
  br i1 %232, label %233, label %323, !dbg !388, !llvm.loop !398

233:                                              ; preds = %227
  tail call void @llvm.dbg.value(metadata ptr %230, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %229, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %231, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %228, metadata !125, metadata !DIExpression()), !dbg !314
  %234 = icmp eq ptr %230, %8, !dbg !385
  br i1 %234, label %241, label %235, !dbg !388, !prof !334

235:                                              ; preds = %233
  %236 = getelementptr inbounds i8, ptr %230, i64 1, !dbg !385
  tail call void @llvm.dbg.value(metadata ptr %236, metadata !120, metadata !DIExpression()), !dbg !314
  %237 = load i8, ptr %230, align 1, !dbg !385, !tbaa !364
  %238 = zext i8 %237 to i64, !dbg !385
  %239 = shl nuw i64 %238, %231, !dbg !385
  %240 = or i64 %239, %229, !dbg !385
  tail call void @llvm.dbg.value(metadata i64 %240, metadata !123, metadata !DIExpression()), !dbg !314
  br label %243, !dbg !385

241:                                              ; preds = %233
  %242 = add i64 %228, 1, !dbg !385
  tail call void @llvm.dbg.value(metadata i64 %242, metadata !125, metadata !DIExpression()), !dbg !314
  br label %243

243:                                              ; preds = %241, %235
  %244 = phi i64 [ %228, %235 ], [ %242, %241 ], !dbg !314
  %245 = phi i64 [ %240, %235 ], [ %229, %241 ], !dbg !375
  %246 = phi ptr [ %236, %235 ], [ %8, %241 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %246, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %245, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %244, metadata !125, metadata !DIExpression()), !dbg !314
  %247 = add nuw nsw i64 %190, 24, !dbg !388
  tail call void @llvm.dbg.value(metadata i64 %247, metadata !124, metadata !DIExpression()), !dbg !314
  %248 = icmp ult i32 %182, 33, !dbg !381
  br i1 %248, label %249, label %323, !dbg !388, !llvm.loop !398

249:                                              ; preds = %243
  tail call void @llvm.dbg.value(metadata ptr %246, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %245, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %247, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %244, metadata !125, metadata !DIExpression()), !dbg !314
  %250 = icmp eq ptr %246, %8, !dbg !385
  br i1 %250, label %257, label %251, !dbg !388, !prof !334

251:                                              ; preds = %249
  %252 = getelementptr inbounds i8, ptr %246, i64 1, !dbg !385
  tail call void @llvm.dbg.value(metadata ptr %252, metadata !120, metadata !DIExpression()), !dbg !314
  %253 = load i8, ptr %246, align 1, !dbg !385, !tbaa !364
  %254 = zext i8 %253 to i64, !dbg !385
  %255 = shl nuw i64 %254, %247, !dbg !385
  %256 = or i64 %255, %245, !dbg !385
  tail call void @llvm.dbg.value(metadata i64 %256, metadata !123, metadata !DIExpression()), !dbg !314
  br label %259, !dbg !385

257:                                              ; preds = %249
  %258 = add i64 %244, 1, !dbg !385
  tail call void @llvm.dbg.value(metadata i64 %258, metadata !125, metadata !DIExpression()), !dbg !314
  br label %259

259:                                              ; preds = %257, %251
  %260 = phi i64 [ %244, %251 ], [ %258, %257 ], !dbg !314
  %261 = phi i64 [ %256, %251 ], [ %245, %257 ], !dbg !375
  %262 = phi ptr [ %252, %251 ], [ %8, %257 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %262, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %261, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %260, metadata !125, metadata !DIExpression()), !dbg !314
  %263 = add nuw nsw i64 %190, 32, !dbg !388
  tail call void @llvm.dbg.value(metadata i64 %263, metadata !124, metadata !DIExpression()), !dbg !314
  %264 = icmp ult i32 %182, 25, !dbg !381
  br i1 %264, label %265, label %323, !dbg !388, !llvm.loop !398

265:                                              ; preds = %259
  tail call void @llvm.dbg.value(metadata ptr %262, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %261, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %263, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %260, metadata !125, metadata !DIExpression()), !dbg !314
  %266 = icmp eq ptr %262, %8, !dbg !385
  br i1 %266, label %273, label %267, !dbg !388, !prof !334

267:                                              ; preds = %265
  %268 = getelementptr inbounds i8, ptr %262, i64 1, !dbg !385
  tail call void @llvm.dbg.value(metadata ptr %268, metadata !120, metadata !DIExpression()), !dbg !314
  %269 = load i8, ptr %262, align 1, !dbg !385, !tbaa !364
  %270 = zext i8 %269 to i64, !dbg !385
  %271 = shl nuw i64 %270, %263, !dbg !385
  %272 = or i64 %271, %261, !dbg !385
  tail call void @llvm.dbg.value(metadata i64 %272, metadata !123, metadata !DIExpression()), !dbg !314
  br label %275, !dbg !385

273:                                              ; preds = %265
  %274 = add i64 %260, 1, !dbg !385
  tail call void @llvm.dbg.value(metadata i64 %274, metadata !125, metadata !DIExpression()), !dbg !314
  br label %275

275:                                              ; preds = %273, %267
  %276 = phi i64 [ %260, %267 ], [ %274, %273 ], !dbg !314
  %277 = phi i64 [ %272, %267 ], [ %261, %273 ], !dbg !375
  %278 = phi ptr [ %268, %267 ], [ %8, %273 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %278, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %277, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %276, metadata !125, metadata !DIExpression()), !dbg !314
  %279 = add nuw nsw i64 %190, 40, !dbg !388
  tail call void @llvm.dbg.value(metadata i64 %279, metadata !124, metadata !DIExpression()), !dbg !314
  %280 = icmp ult i32 %182, 17, !dbg !381
  br i1 %280, label %281, label %323, !dbg !388, !llvm.loop !398

281:                                              ; preds = %275
  tail call void @llvm.dbg.value(metadata ptr %278, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %277, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %279, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %276, metadata !125, metadata !DIExpression()), !dbg !314
  %282 = icmp eq ptr %278, %8, !dbg !385
  br i1 %282, label %289, label %283, !dbg !388, !prof !334

283:                                              ; preds = %281
  %284 = getelementptr inbounds i8, ptr %278, i64 1, !dbg !385
  tail call void @llvm.dbg.value(metadata ptr %284, metadata !120, metadata !DIExpression()), !dbg !314
  %285 = load i8, ptr %278, align 1, !dbg !385, !tbaa !364
  %286 = zext i8 %285 to i64, !dbg !385
  %287 = shl nuw i64 %286, %279, !dbg !385
  %288 = or i64 %287, %277, !dbg !385
  tail call void @llvm.dbg.value(metadata i64 %288, metadata !123, metadata !DIExpression()), !dbg !314
  br label %291, !dbg !385

289:                                              ; preds = %281
  %290 = add i64 %276, 1, !dbg !385
  tail call void @llvm.dbg.value(metadata i64 %290, metadata !125, metadata !DIExpression()), !dbg !314
  br label %291

291:                                              ; preds = %289, %283
  %292 = phi i64 [ %276, %283 ], [ %290, %289 ], !dbg !314
  %293 = phi i64 [ %288, %283 ], [ %277, %289 ], !dbg !375
  %294 = phi ptr [ %284, %283 ], [ %8, %289 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %294, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %293, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %292, metadata !125, metadata !DIExpression()), !dbg !314
  %295 = add nuw nsw i64 %190, 48, !dbg !388
  tail call void @llvm.dbg.value(metadata i64 %295, metadata !124, metadata !DIExpression()), !dbg !314
  %296 = icmp ult i32 %182, 9, !dbg !381
  br i1 %296, label %297, label %323, !dbg !388, !llvm.loop !398

297:                                              ; preds = %291
  tail call void @llvm.dbg.value(metadata ptr %294, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %293, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %295, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %292, metadata !125, metadata !DIExpression()), !dbg !314
  %298 = icmp eq ptr %294, %8, !dbg !385
  br i1 %298, label %305, label %299, !dbg !388, !prof !334

299:                                              ; preds = %297
  %300 = getelementptr inbounds i8, ptr %294, i64 1, !dbg !385
  tail call void @llvm.dbg.value(metadata ptr %300, metadata !120, metadata !DIExpression()), !dbg !314
  %301 = load i8, ptr %294, align 1, !dbg !385, !tbaa !364
  %302 = zext i8 %301 to i64, !dbg !385
  %303 = shl nuw i64 %302, %295, !dbg !385
  %304 = or i64 %303, %293, !dbg !385
  tail call void @llvm.dbg.value(metadata i64 %304, metadata !123, metadata !DIExpression()), !dbg !314
  br label %307, !dbg !385

305:                                              ; preds = %297
  %306 = add i64 %292, 1, !dbg !385
  tail call void @llvm.dbg.value(metadata i64 %306, metadata !125, metadata !DIExpression()), !dbg !314
  br label %307

307:                                              ; preds = %305, %299
  %308 = phi i64 [ %292, %299 ], [ %306, %305 ], !dbg !314
  %309 = phi i64 [ %304, %299 ], [ %293, %305 ], !dbg !375
  %310 = phi ptr [ %300, %299 ], [ %8, %305 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %310, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %309, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %308, metadata !125, metadata !DIExpression()), !dbg !314
  %311 = add nuw nsw i64 %190, 56, !dbg !388
  tail call void @llvm.dbg.value(metadata i64 %311, metadata !124, metadata !DIExpression()), !dbg !314
  %312 = icmp eq i32 %182, 0, !dbg !381
  br i1 %312, label %313, label %323, !dbg !388, !llvm.loop !398

313:                                              ; preds = %307
  tail call void @llvm.dbg.value(metadata ptr %310, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %309, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %311, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %308, metadata !125, metadata !DIExpression()), !dbg !314
  %314 = icmp eq ptr %310, %8, !dbg !385
  br i1 %314, label %321, label %315, !dbg !388, !prof !334

315:                                              ; preds = %313
  %316 = getelementptr inbounds i8, ptr %310, i64 1, !dbg !385
  tail call void @llvm.dbg.value(metadata ptr %316, metadata !120, metadata !DIExpression()), !dbg !314
  %317 = load i8, ptr %310, align 1, !dbg !385, !tbaa !364
  %318 = zext i8 %317 to i64, !dbg !385
  %319 = shl nuw i64 %318, %311, !dbg !385
  %320 = or i64 %319, %309, !dbg !385
  tail call void @llvm.dbg.value(metadata i64 %320, metadata !123, metadata !DIExpression()), !dbg !314
  br label %323, !dbg !385

321:                                              ; preds = %313
  %322 = add i64 %308, 1, !dbg !385
  tail call void @llvm.dbg.value(metadata i64 %322, metadata !125, metadata !DIExpression()), !dbg !314
  br label %323

323:                                              ; preds = %315, %321, %307, %291, %275, %259, %243, %227, %211
  %324 = phi i64 [ %212, %211 ], [ %228, %227 ], [ %244, %243 ], [ %260, %259 ], [ %276, %275 ], [ %292, %291 ], [ %308, %307 ], [ %308, %315 ], [ %322, %321 ], !dbg !314
  %325 = phi i64 [ %213, %211 ], [ %229, %227 ], [ %245, %243 ], [ %261, %259 ], [ %277, %275 ], [ %293, %291 ], [ %309, %307 ], [ %320, %315 ], [ %309, %321 ], !dbg !375
  %326 = phi ptr [ %214, %211 ], [ %230, %227 ], [ %246, %243 ], [ %262, %259 ], [ %278, %275 ], [ %294, %291 ], [ %310, %307 ], [ %316, %315 ], [ %8, %321 ], !dbg !314
  %327 = phi i64 [ %215, %211 ], [ %231, %227 ], [ %247, %243 ], [ %263, %259 ], [ %279, %275 ], [ %295, %291 ], [ %311, %307 ], [ 64, %321 ], [ 64, %315 ], !dbg !388
  %328 = trunc i64 %327 to i32, !dbg !399
  br label %329, !dbg !399

329:                                              ; preds = %323, %192, %172
  %330 = phi i64 [ %163, %172 ], [ %163, %192 ], [ %324, %323 ], !dbg !318
  %331 = phi i32 [ %182, %172 ], [ %202, %192 ], [ %328, %323 ], !dbg !375
  %332 = phi i64 [ %181, %172 ], [ %196, %192 ], [ %325, %323 ], !dbg !375
  %333 = phi ptr [ %166, %172 ], [ %199, %192 ], [ %326, %323 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %333, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %332, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 %331, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %330, metadata !125, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 0, metadata !126, metadata !DIExpression()), !dbg !314
  %334 = zext nneg i32 %183 to i64, !dbg !399
  %335 = mul nsw i32 %180, -3, !dbg !399
  %336 = and i64 %334, 1, !dbg !399
  %337 = and i64 %334, 30, !dbg !399
  br label %357, !dbg !399

338:                                              ; preds = %357
  %339 = add nuw nsw i64 %358, 1, !dbg !399
  %340 = icmp eq i64 %336, 0, !dbg !399
  br i1 %340, label %349, label %341, !dbg !399

341:                                              ; preds = %338
  tail call void @llvm.dbg.value(metadata i64 %372, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 poison, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %377, metadata !126, metadata !DIExpression()), !dbg !314
  %342 = trunc i64 %372 to i8, !dbg !401
  %343 = and i8 %342, 7, !dbg !401
  tail call void @llvm.dbg.value(metadata i64 %372, metadata !134, metadata !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_constu, 7, DW_OP_and, DW_OP_stack_value)), !dbg !314
  %344 = lshr i64 %372, 3, !dbg !401
  tail call void @llvm.dbg.value(metadata i64 %344, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 poison, metadata !124, metadata !DIExpression(DW_OP_constu, 3, DW_OP_minus, DW_OP_stack_value)), !dbg !314
  %345 = getelementptr inbounds [19 x i8], ptr @deflate_decompress_bmi2.deflate_precode_lens_permutation, i64 0, i64 %377, !dbg !403
  %346 = load i8, ptr %345, align 1, !dbg !403, !tbaa !364
  %347 = zext i8 %346 to i64, !dbg !404
  %348 = getelementptr inbounds [19 x i8], ptr %0, i64 0, i64 %347, !dbg !404
  store i8 %343, ptr %348, align 1, !dbg !405, !tbaa !364
  tail call void @llvm.dbg.value(metadata i64 %377, metadata !126, metadata !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value)), !dbg !314
  br label %349, !dbg !399

349:                                              ; preds = %338, %341
  %350 = phi i64 [ %339, %338 ], [ %378, %341 ]
  %351 = phi i64 [ %369, %338 ], [ %377, %341 ]
  %352 = phi i64 [ %372, %338 ], [ %344, %341 ], !dbg !401
  %353 = add i32 %331, -12, !dbg !399
  %354 = add i32 %335, %353, !dbg !399
  %355 = trunc i64 %351 to i32, !dbg !406
  tail call void @llvm.dbg.value(metadata i64 poison, metadata !126, metadata !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !314
  %356 = icmp ult i32 %355, 18, !dbg !406
  br i1 %356, label %381, label %389, !dbg !409

357:                                              ; preds = %357, %329
  %358 = phi i64 [ 1, %329 ], [ %378, %357 ]
  %359 = phi i64 [ 0, %329 ], [ %377, %357 ]
  %360 = phi i64 [ %332, %329 ], [ %372, %357 ]
  %361 = phi i64 [ 0, %329 ], [ %379, %357 ]
  tail call void @llvm.dbg.value(metadata i64 %360, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 poison, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %359, metadata !126, metadata !DIExpression()), !dbg !314
  %362 = trunc i64 %360 to i8, !dbg !401
  %363 = and i8 %362, 7, !dbg !401
  tail call void @llvm.dbg.value(metadata i64 %360, metadata !134, metadata !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_constu, 7, DW_OP_and, DW_OP_stack_value)), !dbg !314
  %364 = lshr i64 %360, 3, !dbg !401
  tail call void @llvm.dbg.value(metadata i64 %364, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 poison, metadata !124, metadata !DIExpression(DW_OP_constu, 3, DW_OP_minus, DW_OP_stack_value)), !dbg !314
  %365 = getelementptr inbounds [19 x i8], ptr @deflate_decompress_bmi2.deflate_precode_lens_permutation, i64 0, i64 %359, !dbg !403
  %366 = load i8, ptr %365, align 2, !dbg !403, !tbaa !364
  %367 = zext i8 %366 to i64, !dbg !404
  %368 = getelementptr inbounds [19 x i8], ptr %0, i64 0, i64 %367, !dbg !404
  store i8 %363, ptr %368, align 1, !dbg !405, !tbaa !364
  %369 = or disjoint i64 %359, 1, !dbg !410
  tail call void @llvm.dbg.value(metadata i64 %369, metadata !126, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %364, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 poison, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %369, metadata !126, metadata !DIExpression()), !dbg !314
  %370 = trunc i64 %364 to i8, !dbg !401
  %371 = and i8 %370, 7, !dbg !401
  tail call void @llvm.dbg.value(metadata i64 %364, metadata !134, metadata !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_constu, 7, DW_OP_and, DW_OP_stack_value)), !dbg !314
  %372 = lshr i64 %360, 6, !dbg !401
  tail call void @llvm.dbg.value(metadata i64 %372, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 poison, metadata !124, metadata !DIExpression(DW_OP_constu, 3, DW_OP_minus, DW_OP_stack_value)), !dbg !314
  %373 = getelementptr inbounds [19 x i8], ptr @deflate_decompress_bmi2.deflate_precode_lens_permutation, i64 0, i64 %369, !dbg !403
  %374 = load i8, ptr %373, align 1, !dbg !403, !tbaa !364
  %375 = zext i8 %374 to i64, !dbg !404
  %376 = getelementptr inbounds [19 x i8], ptr %0, i64 0, i64 %375, !dbg !404
  store i8 %371, ptr %376, align 1, !dbg !405, !tbaa !364
  %377 = add nuw nsw i64 %359, 2, !dbg !410
  tail call void @llvm.dbg.value(metadata i64 %377, metadata !126, metadata !DIExpression()), !dbg !314
  %378 = add nuw nsw i64 %358, 2, !dbg !399
  %379 = add i64 %361, 2, !dbg !399
  %380 = icmp eq i64 %379, %337, !dbg !399
  br i1 %380, label %338, label %357, !dbg !399, !llvm.loop !411

381:                                              ; preds = %349, %381
  %382 = phi i64 [ %387, %381 ], [ %350, %349 ]
  tail call void @llvm.dbg.value(metadata i64 %382, metadata !126, metadata !DIExpression()), !dbg !314
  %383 = getelementptr inbounds [19 x i8], ptr @deflate_decompress_bmi2.deflate_precode_lens_permutation, i64 0, i64 %382, !dbg !413
  %384 = load i8, ptr %383, align 1, !dbg !413, !tbaa !364
  %385 = zext i8 %384 to i64, !dbg !414
  %386 = getelementptr inbounds [19 x i8], ptr %0, i64 0, i64 %385, !dbg !414
  store i8 0, ptr %386, align 1, !dbg !415, !tbaa !364
  %387 = add nuw nsw i64 %382, 1, !dbg !416
  tail call void @llvm.dbg.value(metadata i64 %387, metadata !126, metadata !DIExpression()), !dbg !314
  %388 = icmp ult i64 %382, 18, !dbg !406
  br i1 %388, label %381, label %389, !dbg !409, !llvm.loop !417

389:                                              ; preds = %381, %349
  call void @llvm.dbg.value(metadata ptr %0, metadata !419, metadata !DIExpression()), !dbg !424
  %390 = tail call fastcc noundef zeroext i1 @build_decode_table(ptr noundef nonnull %11, ptr noundef nonnull %0, i32 noundef 19, ptr noundef nonnull @precode_decode_results, i32 noundef 7, i32 noundef 7, ptr noundef nonnull %12), !dbg !427
  br i1 %390, label %391, label %1280, !dbg !428, !prof !329

391:                                              ; preds = %389
  %392 = add nuw nsw i32 %175, %178
  tail call void @llvm.dbg.value(metadata ptr %333, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %352, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 %354, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %330, metadata !125, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 0, metadata !126, metadata !DIExpression()), !dbg !314
  br label %393, !dbg !429

393:                                              ; preds = %391, %636
  %394 = phi ptr [ %333, %391 ], [ %542, %636 ]
  %395 = phi i64 [ %352, %391 ], [ %639, %636 ]
  %396 = phi i32 [ %354, %391 ], [ %638, %636 ]
  %397 = phi i64 [ %330, %391 ], [ %539, %636 ]
  %398 = phi i32 [ 0, %391 ], [ %637, %636 ]
  tail call void @llvm.dbg.value(metadata ptr %394, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %395, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 %396, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %397, metadata !125, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 %398, metadata !126, metadata !DIExpression()), !dbg !314
  %399 = icmp ugt i32 %396, 13, !dbg !430
  br i1 %399, label %538, label %400, !dbg !432

400:                                              ; preds = %393
  %401 = ptrtoint ptr %394 to i64, !dbg !433
  %402 = sub i64 %9, %401, !dbg !433
  %403 = icmp ugt i64 %402, 7, !dbg !433
  br i1 %403, label %407, label %404, !dbg !436, !prof !329

404:                                              ; preds = %400
  %405 = zext nneg i32 %396 to i64, !dbg !433
  tail call void @llvm.dbg.value(metadata ptr %394, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %395, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 %396, metadata !124, metadata !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %397, metadata !125, metadata !DIExpression()), !dbg !314
  %406 = icmp eq ptr %394, %8, !dbg !437
  br i1 %406, label %424, label %418, !dbg !440, !prof !334

407:                                              ; preds = %400
  call void @llvm.dbg.value(metadata ptr %394, metadata !335, metadata !DIExpression()), !dbg !441
  call void @llvm.dbg.value(metadata ptr %394, metadata !343, metadata !DIExpression()), !dbg !444
  tail call void @llvm.dbg.value(metadata ptr %394, metadata !351, metadata !DIExpression()), !dbg !446
  %408 = load i64, ptr %394, align 1, !dbg !448, !tbaa !360
  %409 = zext nneg i32 %396 to i64, !dbg !449
  %410 = shl i64 %408, %409, !dbg !449
  %411 = or i64 %410, %395, !dbg !449
  tail call void @llvm.dbg.value(metadata i64 %411, metadata !123, metadata !DIExpression()), !dbg !314
  %412 = sub nuw nsw i64 64, %409, !dbg !449
  %413 = lshr i64 %412, 3, !dbg !449
  %414 = getelementptr inbounds i8, ptr %394, i64 %413, !dbg !449
  tail call void @llvm.dbg.value(metadata ptr %414, metadata !120, metadata !DIExpression()), !dbg !314
  %415 = trunc i64 %412 to i32, !dbg !449
  %416 = and i32 %415, 120, !dbg !449
  %417 = add nuw nsw i32 %416, %396, !dbg !449
  tail call void @llvm.dbg.value(metadata i32 %417, metadata !124, metadata !DIExpression()), !dbg !314
  br label %538, !dbg !449

418:                                              ; preds = %404
  %419 = getelementptr inbounds i8, ptr %394, i64 1, !dbg !437
  tail call void @llvm.dbg.value(metadata ptr %419, metadata !120, metadata !DIExpression()), !dbg !314
  %420 = load i8, ptr %394, align 1, !dbg !437, !tbaa !364
  %421 = zext i8 %420 to i64, !dbg !437
  %422 = shl nuw nsw i64 %421, %405, !dbg !437
  %423 = or i64 %422, %395, !dbg !437
  tail call void @llvm.dbg.value(metadata i64 %423, metadata !123, metadata !DIExpression()), !dbg !314
  br label %426, !dbg !437

424:                                              ; preds = %404
  %425 = add i64 %397, 1, !dbg !437
  tail call void @llvm.dbg.value(metadata i64 %425, metadata !125, metadata !DIExpression()), !dbg !314
  br label %426

426:                                              ; preds = %424, %418
  %427 = phi i64 [ %397, %418 ], [ %425, %424 ], !dbg !314
  %428 = phi i64 [ %423, %418 ], [ %395, %424 ], !dbg !375
  %429 = phi ptr [ %419, %418 ], [ %8, %424 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %429, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %428, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %427, metadata !125, metadata !DIExpression()), !dbg !314
  %430 = add nuw nsw i64 %405, 8, !dbg !440
  tail call void @llvm.dbg.value(metadata i64 %430, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %429, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %428, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %430, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %427, metadata !125, metadata !DIExpression()), !dbg !314
  %431 = icmp eq ptr %429, %8, !dbg !437
  br i1 %431, label %438, label %432, !dbg !440, !prof !334

432:                                              ; preds = %426
  %433 = getelementptr inbounds i8, ptr %429, i64 1, !dbg !437
  tail call void @llvm.dbg.value(metadata ptr %433, metadata !120, metadata !DIExpression()), !dbg !314
  %434 = load i8, ptr %429, align 1, !dbg !437, !tbaa !364
  %435 = zext i8 %434 to i64, !dbg !437
  %436 = shl nuw nsw i64 %435, %430, !dbg !437
  %437 = or i64 %436, %428, !dbg !437
  tail call void @llvm.dbg.value(metadata i64 %437, metadata !123, metadata !DIExpression()), !dbg !314
  br label %440, !dbg !437

438:                                              ; preds = %426
  %439 = add i64 %427, 1, !dbg !437
  tail call void @llvm.dbg.value(metadata i64 %439, metadata !125, metadata !DIExpression()), !dbg !314
  br label %440

440:                                              ; preds = %438, %432
  %441 = phi i64 [ %427, %432 ], [ %439, %438 ], !dbg !314
  %442 = phi i64 [ %437, %432 ], [ %428, %438 ], !dbg !375
  %443 = phi ptr [ %433, %432 ], [ %8, %438 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %443, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %442, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %441, metadata !125, metadata !DIExpression()), !dbg !314
  %444 = or disjoint i64 %405, 16, !dbg !440
  tail call void @llvm.dbg.value(metadata i64 %444, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %443, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %442, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %444, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %441, metadata !125, metadata !DIExpression()), !dbg !314
  %445 = icmp eq ptr %443, %8, !dbg !437
  br i1 %445, label %452, label %446, !dbg !440, !prof !334

446:                                              ; preds = %440
  %447 = getelementptr inbounds i8, ptr %443, i64 1, !dbg !437
  tail call void @llvm.dbg.value(metadata ptr %447, metadata !120, metadata !DIExpression()), !dbg !314
  %448 = load i8, ptr %443, align 1, !dbg !437, !tbaa !364
  %449 = zext i8 %448 to i64, !dbg !437
  %450 = shl nuw nsw i64 %449, %444, !dbg !437
  %451 = or i64 %450, %442, !dbg !437
  tail call void @llvm.dbg.value(metadata i64 %451, metadata !123, metadata !DIExpression()), !dbg !314
  br label %454, !dbg !437

452:                                              ; preds = %440
  %453 = add i64 %441, 1, !dbg !437
  tail call void @llvm.dbg.value(metadata i64 %453, metadata !125, metadata !DIExpression()), !dbg !314
  br label %454

454:                                              ; preds = %452, %446
  %455 = phi i64 [ %441, %446 ], [ %453, %452 ], !dbg !314
  %456 = phi i64 [ %451, %446 ], [ %442, %452 ], !dbg !375
  %457 = phi ptr [ %447, %446 ], [ %8, %452 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %457, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %456, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %455, metadata !125, metadata !DIExpression()), !dbg !314
  %458 = add nuw nsw i64 %405, 24, !dbg !440
  tail call void @llvm.dbg.value(metadata i64 %458, metadata !124, metadata !DIExpression()), !dbg !314
  %459 = icmp ult i64 %444, 49, !dbg !433
  br i1 %459, label %460, label %532, !dbg !440, !llvm.loop !450

460:                                              ; preds = %454
  tail call void @llvm.dbg.value(metadata ptr %457, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %456, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %458, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %455, metadata !125, metadata !DIExpression()), !dbg !314
  %461 = icmp eq ptr %457, %8, !dbg !437
  br i1 %461, label %468, label %462, !dbg !440, !prof !334

462:                                              ; preds = %460
  %463 = getelementptr inbounds i8, ptr %457, i64 1, !dbg !437
  tail call void @llvm.dbg.value(metadata ptr %463, metadata !120, metadata !DIExpression()), !dbg !314
  %464 = load i8, ptr %457, align 1, !dbg !437, !tbaa !364
  %465 = zext i8 %464 to i64, !dbg !437
  %466 = shl nuw i64 %465, %458, !dbg !437
  %467 = or i64 %466, %456, !dbg !437
  tail call void @llvm.dbg.value(metadata i64 %467, metadata !123, metadata !DIExpression()), !dbg !314
  br label %470, !dbg !437

468:                                              ; preds = %460
  %469 = add i64 %455, 1, !dbg !437
  tail call void @llvm.dbg.value(metadata i64 %469, metadata !125, metadata !DIExpression()), !dbg !314
  br label %470

470:                                              ; preds = %468, %462
  %471 = phi i64 [ %455, %462 ], [ %469, %468 ], !dbg !314
  %472 = phi i64 [ %467, %462 ], [ %456, %468 ], !dbg !375
  %473 = phi ptr [ %463, %462 ], [ %8, %468 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %473, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %472, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %471, metadata !125, metadata !DIExpression()), !dbg !314
  %474 = or disjoint i64 %405, 32, !dbg !440
  tail call void @llvm.dbg.value(metadata i64 %474, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %473, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %472, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %474, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %471, metadata !125, metadata !DIExpression()), !dbg !314
  %475 = icmp eq ptr %473, %8, !dbg !437
  br i1 %475, label %482, label %476, !dbg !440, !prof !334

476:                                              ; preds = %470
  %477 = getelementptr inbounds i8, ptr %473, i64 1, !dbg !437
  tail call void @llvm.dbg.value(metadata ptr %477, metadata !120, metadata !DIExpression()), !dbg !314
  %478 = load i8, ptr %473, align 1, !dbg !437, !tbaa !364
  %479 = zext i8 %478 to i64, !dbg !437
  %480 = shl nuw nsw i64 %479, %474, !dbg !437
  %481 = or i64 %480, %472, !dbg !437
  tail call void @llvm.dbg.value(metadata i64 %481, metadata !123, metadata !DIExpression()), !dbg !314
  br label %484, !dbg !437

482:                                              ; preds = %470
  %483 = add i64 %471, 1, !dbg !437
  tail call void @llvm.dbg.value(metadata i64 %483, metadata !125, metadata !DIExpression()), !dbg !314
  br label %484

484:                                              ; preds = %482, %476
  %485 = phi i64 [ %471, %476 ], [ %483, %482 ], !dbg !314
  %486 = phi i64 [ %481, %476 ], [ %472, %482 ], !dbg !375
  %487 = phi ptr [ %477, %476 ], [ %8, %482 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %487, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %486, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %485, metadata !125, metadata !DIExpression()), !dbg !314
  %488 = add nuw nsw i64 %405, 40, !dbg !440
  tail call void @llvm.dbg.value(metadata i64 %488, metadata !124, metadata !DIExpression()), !dbg !314
  %489 = icmp ult i64 %474, 49, !dbg !433
  br i1 %489, label %490, label %532, !dbg !440, !llvm.loop !450

490:                                              ; preds = %484
  tail call void @llvm.dbg.value(metadata ptr %487, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %486, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %488, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %485, metadata !125, metadata !DIExpression()), !dbg !314
  %491 = icmp eq ptr %487, %8, !dbg !437
  br i1 %491, label %498, label %492, !dbg !440, !prof !334

492:                                              ; preds = %490
  %493 = getelementptr inbounds i8, ptr %487, i64 1, !dbg !437
  tail call void @llvm.dbg.value(metadata ptr %493, metadata !120, metadata !DIExpression()), !dbg !314
  %494 = load i8, ptr %487, align 1, !dbg !437, !tbaa !364
  %495 = zext i8 %494 to i64, !dbg !437
  %496 = shl nuw i64 %495, %488, !dbg !437
  %497 = or i64 %496, %486, !dbg !437
  tail call void @llvm.dbg.value(metadata i64 %497, metadata !123, metadata !DIExpression()), !dbg !314
  br label %500, !dbg !437

498:                                              ; preds = %490
  %499 = add i64 %485, 1, !dbg !437
  tail call void @llvm.dbg.value(metadata i64 %499, metadata !125, metadata !DIExpression()), !dbg !314
  br label %500

500:                                              ; preds = %498, %492
  %501 = phi i64 [ %485, %492 ], [ %499, %498 ], !dbg !314
  %502 = phi i64 [ %497, %492 ], [ %486, %498 ], !dbg !375
  %503 = phi ptr [ %493, %492 ], [ %8, %498 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %503, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %502, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %501, metadata !125, metadata !DIExpression()), !dbg !314
  %504 = or disjoint i64 %405, 48, !dbg !440
  tail call void @llvm.dbg.value(metadata i64 %504, metadata !124, metadata !DIExpression()), !dbg !314
  %505 = icmp ult i32 %396, 9, !dbg !433
  br i1 %505, label %506, label %532, !dbg !440, !llvm.loop !450

506:                                              ; preds = %500
  tail call void @llvm.dbg.value(metadata ptr %503, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %502, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %504, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %501, metadata !125, metadata !DIExpression()), !dbg !314
  %507 = icmp eq ptr %503, %8, !dbg !437
  br i1 %507, label %514, label %508, !dbg !440, !prof !334

508:                                              ; preds = %506
  %509 = getelementptr inbounds i8, ptr %503, i64 1, !dbg !437
  tail call void @llvm.dbg.value(metadata ptr %509, metadata !120, metadata !DIExpression()), !dbg !314
  %510 = load i8, ptr %503, align 1, !dbg !437, !tbaa !364
  %511 = zext i8 %510 to i64, !dbg !437
  %512 = shl nuw i64 %511, %504, !dbg !437
  %513 = or i64 %512, %502, !dbg !437
  tail call void @llvm.dbg.value(metadata i64 %513, metadata !123, metadata !DIExpression()), !dbg !314
  br label %516, !dbg !437

514:                                              ; preds = %506
  %515 = add i64 %501, 1, !dbg !437
  tail call void @llvm.dbg.value(metadata i64 %515, metadata !125, metadata !DIExpression()), !dbg !314
  br label %516

516:                                              ; preds = %514, %508
  %517 = phi i64 [ %501, %508 ], [ %515, %514 ], !dbg !314
  %518 = phi i64 [ %513, %508 ], [ %502, %514 ], !dbg !375
  %519 = phi ptr [ %509, %508 ], [ %8, %514 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %519, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %518, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %517, metadata !125, metadata !DIExpression()), !dbg !314
  %520 = add nuw nsw i64 %405, 56, !dbg !440
  tail call void @llvm.dbg.value(metadata i64 %520, metadata !124, metadata !DIExpression()), !dbg !314
  %521 = icmp eq i32 %396, 0, !dbg !433
  br i1 %521, label %522, label %532, !dbg !440, !llvm.loop !450

522:                                              ; preds = %516
  tail call void @llvm.dbg.value(metadata ptr %519, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %518, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %520, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %517, metadata !125, metadata !DIExpression()), !dbg !314
  %523 = icmp eq ptr %519, %8, !dbg !437
  br i1 %523, label %530, label %524, !dbg !440, !prof !334

524:                                              ; preds = %522
  %525 = getelementptr inbounds i8, ptr %519, i64 1, !dbg !437
  tail call void @llvm.dbg.value(metadata ptr %525, metadata !120, metadata !DIExpression()), !dbg !314
  %526 = load i8, ptr %519, align 1, !dbg !437, !tbaa !364
  %527 = zext i8 %526 to i64, !dbg !437
  %528 = shl nuw i64 %527, %520, !dbg !437
  %529 = or i64 %528, %518, !dbg !437
  tail call void @llvm.dbg.value(metadata i64 %529, metadata !123, metadata !DIExpression()), !dbg !314
  br label %532, !dbg !437

530:                                              ; preds = %522
  %531 = add i64 %517, 1, !dbg !437
  tail call void @llvm.dbg.value(metadata i64 %531, metadata !125, metadata !DIExpression()), !dbg !314
  br label %532

532:                                              ; preds = %524, %530, %516, %500, %484, %454
  %533 = phi i64 [ %455, %454 ], [ %485, %484 ], [ %501, %500 ], [ %517, %516 ], [ %517, %524 ], [ %531, %530 ], !dbg !314
  %534 = phi i64 [ %456, %454 ], [ %486, %484 ], [ %502, %500 ], [ %518, %516 ], [ %529, %524 ], [ %518, %530 ], !dbg !375
  %535 = phi ptr [ %457, %454 ], [ %487, %484 ], [ %503, %500 ], [ %519, %516 ], [ %525, %524 ], [ %8, %530 ], !dbg !314
  %536 = phi i64 [ %458, %454 ], [ %488, %484 ], [ %504, %500 ], [ %520, %516 ], [ 64, %530 ], [ 64, %524 ], !dbg !440
  %537 = trunc i64 %536 to i32, !dbg !451
  br label %538, !dbg !451

538:                                              ; preds = %532, %407, %393
  %539 = phi i64 [ %397, %393 ], [ %397, %407 ], [ %533, %532 ], !dbg !318
  %540 = phi i32 [ %396, %393 ], [ %417, %407 ], [ %537, %532 ], !dbg !375
  %541 = phi i64 [ %395, %393 ], [ %411, %407 ], [ %534, %532 ], !dbg !375
  %542 = phi ptr [ %394, %393 ], [ %414, %407 ], [ %535, %532 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %542, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %541, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 %540, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %539, metadata !125, metadata !DIExpression()), !dbg !314
  %543 = and i64 %541, 127, !dbg !451
  %544 = getelementptr inbounds %struct.anon, ptr %0, i64 0, i32 1, i64 %543, !dbg !452
  %545 = load i32, ptr %544, align 4, !dbg !452, !tbaa !364
  tail call void @llvm.dbg.value(metadata i32 %545, metadata !139, metadata !DIExpression()), !dbg !453
  %546 = and i32 %545, 255, !dbg !454
  %547 = zext nneg i32 %546 to i64, !dbg !454
  %548 = lshr i64 %541, %547, !dbg !454
  tail call void @llvm.dbg.value(metadata i64 %548, metadata !123, metadata !DIExpression()), !dbg !314
  %549 = sub i32 %540, %546, !dbg !454
  tail call void @llvm.dbg.value(metadata i32 %549, metadata !124, metadata !DIExpression()), !dbg !314
  %550 = lshr i32 %545, 8, !dbg !455
  tail call void @llvm.dbg.value(metadata i32 %550, metadata !143, metadata !DIExpression()), !dbg !453
  %551 = icmp ult i32 %545, 4096, !dbg !456
  br i1 %551, label %552, label %557, !dbg !458

552:                                              ; preds = %538
  %553 = trunc i32 %550 to i8, !dbg !459
  %554 = add nuw nsw i32 %398, 1, !dbg !461
  tail call void @llvm.dbg.value(metadata i32 %554, metadata !126, metadata !DIExpression()), !dbg !314
  %555 = zext nneg i32 %398 to i64, !dbg !462
  %556 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %555, !dbg !462
  store i8 %553, ptr %556, align 1, !dbg !463, !tbaa !364
  br label %636, !dbg !464, !llvm.loop !465

557:                                              ; preds = %538
  switch i32 %550, label %622 [
    i32 16, label %558
    i32 17, label %587
  ], !dbg !467

558:                                              ; preds = %557
  %559 = icmp eq i32 %398, 0, !dbg !468
  br i1 %559, label %1280, label %560, !dbg !472, !prof !334

560:                                              ; preds = %558
  %561 = add nsw i32 %398, -1, !dbg !473
  %562 = zext i32 %561 to i64, !dbg !474
  %563 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %562, !dbg !474
  %564 = load i8, ptr %563, align 1, !dbg !474, !tbaa !364
  tail call void @llvm.dbg.value(metadata i8 %564, metadata !144, metadata !DIExpression()), !dbg !453
  %565 = trunc i64 %548 to i32, !dbg !475
  %566 = and i32 %565, 3, !dbg !475
  tail call void @llvm.dbg.value(metadata i32 %566, metadata !134, metadata !DIExpression()), !dbg !314
  %567 = lshr i64 %548, 2, !dbg !475
  tail call void @llvm.dbg.value(metadata i64 %567, metadata !123, metadata !DIExpression()), !dbg !314
  %568 = add i32 %549, -2, !dbg !475
  tail call void @llvm.dbg.value(metadata i32 %568, metadata !124, metadata !DIExpression()), !dbg !314
  %569 = add nuw nsw i32 %566, 3, !dbg !476
  tail call void @llvm.dbg.value(metadata i32 %569, metadata !145, metadata !DIExpression()), !dbg !453
  %570 = zext nneg i32 %398 to i64, !dbg !477
  %571 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %570, !dbg !477
  store i8 %564, ptr %571, align 1, !dbg !478, !tbaa !364
  %572 = add nuw nsw i32 %398, 1, !dbg !479
  %573 = zext nneg i32 %572 to i64, !dbg !480
  %574 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %573, !dbg !480
  store i8 %564, ptr %574, align 1, !dbg !481, !tbaa !364
  %575 = add nuw nsw i32 %398, 2, !dbg !482
  %576 = zext nneg i32 %575 to i64, !dbg !483
  %577 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %576, !dbg !483
  store i8 %564, ptr %577, align 1, !dbg !484, !tbaa !364
  %578 = add nuw nsw i32 %398, 3, !dbg !485
  %579 = zext nneg i32 %578 to i64, !dbg !486
  %580 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %579, !dbg !486
  store i8 %564, ptr %580, align 1, !dbg !487, !tbaa !364
  %581 = add nuw nsw i32 %398, 4, !dbg !488
  %582 = zext nneg i32 %581 to i64, !dbg !489
  %583 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %582, !dbg !489
  store i8 %564, ptr %583, align 1, !dbg !490, !tbaa !364
  %584 = add nuw nsw i32 %398, 5, !dbg !491
  %585 = zext nneg i32 %584 to i64, !dbg !492
  %586 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %585, !dbg !492
  store i8 %564, ptr %586, align 1, !dbg !493, !tbaa !364
  tail call void @llvm.dbg.value(metadata !DIArgList(i32 %398, i32 %569), metadata !126, metadata !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value)), !dbg !314
  br label %631, !dbg !494

587:                                              ; preds = %557
  %588 = trunc i64 %548 to i32, !dbg !495
  %589 = and i32 %588, 7, !dbg !495
  tail call void @llvm.dbg.value(metadata i32 %589, metadata !134, metadata !DIExpression()), !dbg !314
  %590 = lshr i64 %548, 3, !dbg !495
  tail call void @llvm.dbg.value(metadata i64 %590, metadata !123, metadata !DIExpression()), !dbg !314
  %591 = add i32 %549, -3, !dbg !495
  tail call void @llvm.dbg.value(metadata i32 %591, metadata !124, metadata !DIExpression()), !dbg !314
  %592 = add nuw nsw i32 %589, 3, !dbg !498
  tail call void @llvm.dbg.value(metadata i32 %592, metadata !145, metadata !DIExpression()), !dbg !453
  %593 = zext nneg i32 %398 to i64, !dbg !499
  %594 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %593, !dbg !499
  store i8 0, ptr %594, align 1, !dbg !500, !tbaa !364
  %595 = add nuw nsw i32 %398, 1, !dbg !501
  %596 = zext nneg i32 %595 to i64, !dbg !502
  %597 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %596, !dbg !502
  store i8 0, ptr %597, align 1, !dbg !503, !tbaa !364
  %598 = add nuw nsw i32 %398, 2, !dbg !504
  %599 = zext nneg i32 %598 to i64, !dbg !505
  %600 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %599, !dbg !505
  store i8 0, ptr %600, align 1, !dbg !506, !tbaa !364
  %601 = add nuw nsw i32 %398, 3, !dbg !507
  %602 = zext nneg i32 %601 to i64, !dbg !508
  %603 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %602, !dbg !508
  store i8 0, ptr %603, align 1, !dbg !509, !tbaa !364
  %604 = add nuw nsw i32 %398, 4, !dbg !510
  %605 = zext nneg i32 %604 to i64, !dbg !511
  %606 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %605, !dbg !511
  store i8 0, ptr %606, align 1, !dbg !512, !tbaa !364
  %607 = add nuw nsw i32 %398, 5, !dbg !513
  %608 = zext nneg i32 %607 to i64, !dbg !514
  %609 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %608, !dbg !514
  store i8 0, ptr %609, align 1, !dbg !515, !tbaa !364
  %610 = add nuw nsw i32 %398, 6, !dbg !516
  %611 = zext nneg i32 %610 to i64, !dbg !517
  %612 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %611, !dbg !517
  store i8 0, ptr %612, align 1, !dbg !518, !tbaa !364
  %613 = add nuw nsw i32 %398, 7, !dbg !519
  %614 = zext nneg i32 %613 to i64, !dbg !520
  %615 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %614, !dbg !520
  store i8 0, ptr %615, align 1, !dbg !521, !tbaa !364
  %616 = add nuw nsw i32 %398, 8, !dbg !522
  %617 = zext nneg i32 %616 to i64, !dbg !523
  %618 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %617, !dbg !523
  store i8 0, ptr %618, align 1, !dbg !524, !tbaa !364
  %619 = add nuw nsw i32 %398, 9, !dbg !525
  %620 = zext nneg i32 %619 to i64, !dbg !526
  %621 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %620, !dbg !526
  store i8 0, ptr %621, align 1, !dbg !527, !tbaa !364
  tail call void @llvm.dbg.value(metadata !DIArgList(i32 %398, i32 %592), metadata !126, metadata !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value)), !dbg !314
  br label %631, !dbg !528

622:                                              ; preds = %557
  %623 = trunc i64 %548 to i32, !dbg !529
  %624 = and i32 %623, 127, !dbg !529
  tail call void @llvm.dbg.value(metadata i32 %624, metadata !134, metadata !DIExpression()), !dbg !314
  %625 = lshr i64 %548, 7, !dbg !529
  tail call void @llvm.dbg.value(metadata i64 %625, metadata !123, metadata !DIExpression()), !dbg !314
  %626 = add i32 %549, -7, !dbg !529
  tail call void @llvm.dbg.value(metadata i32 %626, metadata !124, metadata !DIExpression()), !dbg !314
  %627 = add nuw nsw i32 %624, 11, !dbg !531
  tail call void @llvm.dbg.value(metadata i32 %627, metadata !145, metadata !DIExpression()), !dbg !453
  %628 = zext nneg i32 %398 to i64, !dbg !532
  %629 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %628, !dbg !532
  %630 = zext nneg i32 %627 to i64, !dbg !533
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %629, i8 0, i64 %630, i1 false), !dbg !534
  tail call void @llvm.dbg.value(metadata !DIArgList(i32 %398, i32 %627), metadata !126, metadata !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value)), !dbg !314
  br label %631

631:                                              ; preds = %587, %622, %560
  %632 = phi i32 [ %569, %560 ], [ %592, %587 ], [ %627, %622 ]
  %633 = phi i32 [ %568, %560 ], [ %591, %587 ], [ %626, %622 ], !dbg !535
  %634 = phi i64 [ %567, %560 ], [ %590, %587 ], [ %625, %622 ], !dbg !535
  %635 = add nuw nsw i32 %632, %398, !dbg !535
  tail call void @llvm.dbg.value(metadata i64 %634, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 %633, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 %635, metadata !126, metadata !DIExpression()), !dbg !314
  br label %636, !dbg !536

636:                                              ; preds = %631, %552
  %637 = phi i32 [ %554, %552 ], [ %635, %631 ], !dbg !537
  %638 = phi i32 [ %549, %552 ], [ %633, %631 ], !dbg !453
  %639 = phi i64 [ %548, %552 ], [ %634, %631 ], !dbg !453
  tail call void @llvm.dbg.value(metadata ptr %542, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %639, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 %638, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %539, metadata !125, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 %637, metadata !126, metadata !DIExpression()), !dbg !314
  %640 = icmp ult i32 %637, %392, !dbg !538
  br i1 %640, label %393, label %670, !dbg !429

641:                                              ; preds = %162
  %642 = lshr i32 %171, 3, !dbg !539
  %643 = zext nneg i32 %642 to i64, !dbg !539
  %644 = tail call i64 @llvm.usub.sat.i64(i64 %643, i64 %163), !dbg !539
  %645 = sub nsw i64 0, %644, !dbg !539
  %646 = getelementptr inbounds i8, ptr %166, i64 %645, !dbg !539
  tail call void @llvm.dbg.value(metadata ptr %646, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 0, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 0, metadata !124, metadata !DIExpression()), !dbg !314
  %647 = ptrtoint ptr %646 to i64, !dbg !543
  %648 = sub i64 %9, %647, !dbg !543
  %649 = icmp slt i64 %648, 4, !dbg !543
  br i1 %649, label %1280, label %650, !dbg !545, !prof !334

650:                                              ; preds = %641
  call void @llvm.dbg.value(metadata ptr %646, metadata !546, metadata !DIExpression()), !dbg !551
  tail call void @llvm.dbg.value(metadata ptr %646, metadata !553, metadata !DIExpression()), !dbg !558
  %651 = load i16, ptr %646, align 1, !dbg !561, !tbaa !562
  tail call void @llvm.dbg.value(metadata i16 %651, metadata !133, metadata !DIExpression()), !dbg !314
  %652 = getelementptr inbounds i8, ptr %646, i64 2, !dbg !565
  tail call void @llvm.dbg.value(metadata ptr %652, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i16 %651, metadata !129, metadata !DIExpression()), !dbg !314
  call void @llvm.dbg.value(metadata ptr %652, metadata !546, metadata !DIExpression()), !dbg !566
  tail call void @llvm.dbg.value(metadata ptr %652, metadata !553, metadata !DIExpression()), !dbg !568
  %653 = load i16, ptr %652, align 1, !dbg !570, !tbaa !562
  tail call void @llvm.dbg.value(metadata i16 %653, metadata !133, metadata !DIExpression()), !dbg !314
  %654 = getelementptr inbounds i8, ptr %646, i64 4, !dbg !571
  tail call void @llvm.dbg.value(metadata ptr %654, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i16 %653, metadata !130, metadata !DIExpression()), !dbg !314
  %655 = xor i16 %653, %651, !dbg !572
  %656 = icmp eq i16 %655, -1, !dbg !572
  br i1 %656, label %657, label %1280, !dbg !574, !prof !329

657:                                              ; preds = %650
  %658 = zext i16 %651 to i64, !dbg !575
  %659 = ptrtoint ptr %24 to i64, !dbg !575
  %660 = sub i64 %10, %659, !dbg !575
  %661 = icmp slt i64 %660, %658, !dbg !575
  br i1 %661, label %1280, label %662, !dbg !577, !prof !334

662:                                              ; preds = %657
  %663 = ptrtoint ptr %654 to i64, !dbg !578
  %664 = sub i64 %9, %663, !dbg !578
  %665 = icmp slt i64 %664, %658, !dbg !578
  br i1 %665, label %1280, label %666, !dbg !580, !prof !334

666:                                              ; preds = %662
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %24, ptr nonnull align 1 %654, i64 %658, i1 false), !dbg !581
  %667 = getelementptr inbounds i8, ptr %654, i64 %658, !dbg !582
  tail call void @llvm.dbg.value(metadata ptr %667, metadata !120, metadata !DIExpression()), !dbg !314
  %668 = getelementptr inbounds i8, ptr %24, i64 %658, !dbg !583
  tail call void @llvm.dbg.value(metadata ptr %668, metadata !117, metadata !DIExpression()), !dbg !314
  br label %1264, !dbg !584

669:                                              ; preds = %162
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(144) %0, i8 8, i64 144, i1 false), !dbg !585, !tbaa !364
  tail call void @llvm.dbg.value(metadata i32 144, metadata !126, metadata !DIExpression()), !dbg !314
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(112) %15, i8 9, i64 112, i1 false), !dbg !589, !tbaa !364
  tail call void @llvm.dbg.value(metadata i32 256, metadata !126, metadata !DIExpression()), !dbg !314
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %16, i8 7, i64 24, i1 false), !dbg !592, !tbaa !364
  tail call void @llvm.dbg.value(metadata i32 280, metadata !126, metadata !DIExpression()), !dbg !314
  store i64 578721382704613384, ptr %17, align 1, !dbg !595
  tail call void @llvm.dbg.value(metadata i32 288, metadata !126, metadata !DIExpression()), !dbg !314
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(32) %18, i8 5, i64 32, i1 false), !dbg !598, !tbaa !364
  tail call void @llvm.dbg.value(metadata i64 poison, metadata !126, metadata !DIExpression()), !dbg !314
  br label %670, !dbg !601

670:                                              ; preds = %636, %669
  %671 = phi i32 [ 32, %669 ], [ %178, %636 ], !dbg !611
  %672 = phi i32 [ 288, %669 ], [ %175, %636 ], !dbg !611
  %673 = phi i64 [ %163, %669 ], [ %539, %636 ], !dbg !318
  %674 = phi i32 [ %171, %669 ], [ %638, %636 ], !dbg !314
  %675 = phi i64 [ %170, %669 ], [ %639, %636 ], !dbg !314
  %676 = phi ptr [ %166, %669 ], [ %542, %636 ], !dbg !319
  tail call void @llvm.dbg.value(metadata ptr %676, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %675, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 %674, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %673, metadata !125, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 %672, metadata !131, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 %671, metadata !132, metadata !DIExpression()), !dbg !314
  call void @llvm.dbg.value(metadata ptr %0, metadata !606, metadata !DIExpression()), !dbg !612
  call void @llvm.dbg.value(metadata i32 %672, metadata !607, metadata !DIExpression()), !dbg !612
  call void @llvm.dbg.value(metadata i32 %671, metadata !608, metadata !DIExpression()), !dbg !612
  %677 = zext nneg i32 %672 to i64, !dbg !601
  %678 = getelementptr inbounds i8, ptr %0, i64 %677, !dbg !601
  %679 = tail call fastcc noundef zeroext i1 @build_decode_table(ptr noundef nonnull %13, ptr noundef nonnull %678, i32 noundef %671, ptr noundef nonnull @offset_decode_results, i32 noundef 8, i32 noundef 15, ptr noundef nonnull %12), !dbg !613
  br i1 %679, label %680, label %1280, !dbg !614, !prof !329

680:                                              ; preds = %670
  call void @llvm.dbg.value(metadata ptr %0, metadata !615, metadata !DIExpression()), !dbg !620
  call void @llvm.dbg.value(metadata i32 %672, metadata !618, metadata !DIExpression()), !dbg !620
  call void @llvm.dbg.value(metadata i32 %671, metadata !619, metadata !DIExpression()), !dbg !620
  %681 = tail call fastcc noundef zeroext i1 @build_decode_table(ptr noundef nonnull %0, ptr noundef nonnull %0, i32 noundef %672, ptr noundef nonnull @litlen_decode_results, i32 noundef 10, i32 noundef 15, ptr noundef nonnull %12), !dbg !623
  br i1 %681, label %682, label %1280, !dbg !624, !prof !329

682:                                              ; preds = %680, %1258
  %683 = phi i64 [ %1259, %1258 ], [ %673, %680 ], !dbg !318
  %684 = phi i32 [ %1260, %1258 ], [ %674, %680 ], !dbg !314
  %685 = phi i64 [ %1261, %1258 ], [ %675, %680 ], !dbg !314
  %686 = phi ptr [ %1262, %1258 ], [ %676, %680 ], !dbg !319
  %687 = phi ptr [ %1263, %1258 ], [ %24, %680 ], !dbg !320
  tail call void @llvm.dbg.value(metadata ptr %687, metadata !117, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %686, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %685, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 %684, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %683, metadata !125, metadata !DIExpression()), !dbg !314
  %688 = icmp ugt i32 %684, 14, !dbg !625
  br i1 %688, label %827, label %689, !dbg !627

689:                                              ; preds = %682
  %690 = ptrtoint ptr %686 to i64, !dbg !628
  %691 = sub i64 %9, %690, !dbg !628
  %692 = icmp ugt i64 %691, 7, !dbg !628
  br i1 %692, label %696, label %693, !dbg !631, !prof !329

693:                                              ; preds = %689
  %694 = zext nneg i32 %684 to i64, !dbg !628
  tail call void @llvm.dbg.value(metadata ptr %686, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %685, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 %684, metadata !124, metadata !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %683, metadata !125, metadata !DIExpression()), !dbg !314
  %695 = icmp eq ptr %686, %8, !dbg !632
  br i1 %695, label %713, label %707, !dbg !635, !prof !334

696:                                              ; preds = %689
  call void @llvm.dbg.value(metadata ptr %686, metadata !335, metadata !DIExpression()), !dbg !636
  call void @llvm.dbg.value(metadata ptr %686, metadata !343, metadata !DIExpression()), !dbg !639
  tail call void @llvm.dbg.value(metadata ptr %686, metadata !351, metadata !DIExpression()), !dbg !641
  %697 = load i64, ptr %686, align 1, !dbg !643, !tbaa !360
  %698 = zext nneg i32 %684 to i64, !dbg !644
  %699 = shl i64 %697, %698, !dbg !644
  %700 = or i64 %699, %685, !dbg !644
  tail call void @llvm.dbg.value(metadata i64 %700, metadata !123, metadata !DIExpression()), !dbg !314
  %701 = sub nuw nsw i64 64, %698, !dbg !644
  %702 = lshr i64 %701, 3, !dbg !644
  %703 = getelementptr inbounds i8, ptr %686, i64 %702, !dbg !644
  tail call void @llvm.dbg.value(metadata ptr %703, metadata !120, metadata !DIExpression()), !dbg !314
  %704 = trunc i64 %701 to i32, !dbg !644
  %705 = and i32 %704, 120, !dbg !644
  %706 = add nuw nsw i32 %705, %684, !dbg !644
  tail call void @llvm.dbg.value(metadata i32 %706, metadata !124, metadata !DIExpression()), !dbg !314
  br label %827, !dbg !644

707:                                              ; preds = %693
  %708 = getelementptr inbounds i8, ptr %686, i64 1, !dbg !632
  tail call void @llvm.dbg.value(metadata ptr %708, metadata !120, metadata !DIExpression()), !dbg !314
  %709 = load i8, ptr %686, align 1, !dbg !632, !tbaa !364
  %710 = zext i8 %709 to i64, !dbg !632
  %711 = shl nuw nsw i64 %710, %694, !dbg !632
  %712 = or i64 %711, %685, !dbg !632
  tail call void @llvm.dbg.value(metadata i64 %712, metadata !123, metadata !DIExpression()), !dbg !314
  br label %715, !dbg !632

713:                                              ; preds = %693
  %714 = add i64 %683, 1, !dbg !632
  tail call void @llvm.dbg.value(metadata i64 %714, metadata !125, metadata !DIExpression()), !dbg !314
  br label %715

715:                                              ; preds = %713, %707
  %716 = phi i64 [ %683, %707 ], [ %714, %713 ], !dbg !314
  %717 = phi i64 [ %712, %707 ], [ %685, %713 ], !dbg !314
  %718 = phi ptr [ %708, %707 ], [ %8, %713 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %718, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %717, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %716, metadata !125, metadata !DIExpression()), !dbg !314
  %719 = add nuw nsw i64 %694, 8, !dbg !635
  tail call void @llvm.dbg.value(metadata i64 %719, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %718, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %717, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %719, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %716, metadata !125, metadata !DIExpression()), !dbg !314
  %720 = icmp eq ptr %718, %8, !dbg !632
  br i1 %720, label %727, label %721, !dbg !635, !prof !334

721:                                              ; preds = %715
  %722 = getelementptr inbounds i8, ptr %718, i64 1, !dbg !632
  tail call void @llvm.dbg.value(metadata ptr %722, metadata !120, metadata !DIExpression()), !dbg !314
  %723 = load i8, ptr %718, align 1, !dbg !632, !tbaa !364
  %724 = zext i8 %723 to i64, !dbg !632
  %725 = shl nuw nsw i64 %724, %719, !dbg !632
  %726 = or i64 %725, %717, !dbg !632
  tail call void @llvm.dbg.value(metadata i64 %726, metadata !123, metadata !DIExpression()), !dbg !314
  br label %729, !dbg !632

727:                                              ; preds = %715
  %728 = add i64 %716, 1, !dbg !632
  tail call void @llvm.dbg.value(metadata i64 %728, metadata !125, metadata !DIExpression()), !dbg !314
  br label %729

729:                                              ; preds = %727, %721
  %730 = phi i64 [ %716, %721 ], [ %728, %727 ], !dbg !314
  %731 = phi i64 [ %726, %721 ], [ %717, %727 ], !dbg !314
  %732 = phi ptr [ %722, %721 ], [ %8, %727 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %732, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %731, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %730, metadata !125, metadata !DIExpression()), !dbg !314
  %733 = or disjoint i64 %694, 16, !dbg !635
  tail call void @llvm.dbg.value(metadata i64 %733, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %732, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %731, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %733, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %730, metadata !125, metadata !DIExpression()), !dbg !314
  %734 = icmp eq ptr %732, %8, !dbg !632
  br i1 %734, label %741, label %735, !dbg !635, !prof !334

735:                                              ; preds = %729
  %736 = getelementptr inbounds i8, ptr %732, i64 1, !dbg !632
  tail call void @llvm.dbg.value(metadata ptr %736, metadata !120, metadata !DIExpression()), !dbg !314
  %737 = load i8, ptr %732, align 1, !dbg !632, !tbaa !364
  %738 = zext i8 %737 to i64, !dbg !632
  %739 = shl nuw nsw i64 %738, %733, !dbg !632
  %740 = or i64 %739, %731, !dbg !632
  tail call void @llvm.dbg.value(metadata i64 %740, metadata !123, metadata !DIExpression()), !dbg !314
  br label %743, !dbg !632

741:                                              ; preds = %729
  %742 = add i64 %730, 1, !dbg !632
  tail call void @llvm.dbg.value(metadata i64 %742, metadata !125, metadata !DIExpression()), !dbg !314
  br label %743

743:                                              ; preds = %741, %735
  %744 = phi i64 [ %730, %735 ], [ %742, %741 ], !dbg !314
  %745 = phi i64 [ %740, %735 ], [ %731, %741 ], !dbg !314
  %746 = phi ptr [ %736, %735 ], [ %8, %741 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %746, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %745, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %744, metadata !125, metadata !DIExpression()), !dbg !314
  %747 = add nuw nsw i64 %694, 24, !dbg !635
  tail call void @llvm.dbg.value(metadata i64 %747, metadata !124, metadata !DIExpression()), !dbg !314
  %748 = icmp ult i64 %733, 49, !dbg !628
  br i1 %748, label %749, label %821, !dbg !635, !llvm.loop !645

749:                                              ; preds = %743
  tail call void @llvm.dbg.value(metadata ptr %746, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %745, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %747, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %744, metadata !125, metadata !DIExpression()), !dbg !314
  %750 = icmp eq ptr %746, %8, !dbg !632
  br i1 %750, label %757, label %751, !dbg !635, !prof !334

751:                                              ; preds = %749
  %752 = getelementptr inbounds i8, ptr %746, i64 1, !dbg !632
  tail call void @llvm.dbg.value(metadata ptr %752, metadata !120, metadata !DIExpression()), !dbg !314
  %753 = load i8, ptr %746, align 1, !dbg !632, !tbaa !364
  %754 = zext i8 %753 to i64, !dbg !632
  %755 = shl nuw i64 %754, %747, !dbg !632
  %756 = or i64 %755, %745, !dbg !632
  tail call void @llvm.dbg.value(metadata i64 %756, metadata !123, metadata !DIExpression()), !dbg !314
  br label %759, !dbg !632

757:                                              ; preds = %749
  %758 = add i64 %744, 1, !dbg !632
  tail call void @llvm.dbg.value(metadata i64 %758, metadata !125, metadata !DIExpression()), !dbg !314
  br label %759

759:                                              ; preds = %757, %751
  %760 = phi i64 [ %744, %751 ], [ %758, %757 ], !dbg !314
  %761 = phi i64 [ %756, %751 ], [ %745, %757 ], !dbg !314
  %762 = phi ptr [ %752, %751 ], [ %8, %757 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %762, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %761, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %760, metadata !125, metadata !DIExpression()), !dbg !314
  %763 = or disjoint i64 %694, 32, !dbg !635
  tail call void @llvm.dbg.value(metadata i64 %763, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %762, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %761, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %763, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %760, metadata !125, metadata !DIExpression()), !dbg !314
  %764 = icmp eq ptr %762, %8, !dbg !632
  br i1 %764, label %771, label %765, !dbg !635, !prof !334

765:                                              ; preds = %759
  %766 = getelementptr inbounds i8, ptr %762, i64 1, !dbg !632
  tail call void @llvm.dbg.value(metadata ptr %766, metadata !120, metadata !DIExpression()), !dbg !314
  %767 = load i8, ptr %762, align 1, !dbg !632, !tbaa !364
  %768 = zext i8 %767 to i64, !dbg !632
  %769 = shl nuw nsw i64 %768, %763, !dbg !632
  %770 = or i64 %769, %761, !dbg !632
  tail call void @llvm.dbg.value(metadata i64 %770, metadata !123, metadata !DIExpression()), !dbg !314
  br label %773, !dbg !632

771:                                              ; preds = %759
  %772 = add i64 %760, 1, !dbg !632
  tail call void @llvm.dbg.value(metadata i64 %772, metadata !125, metadata !DIExpression()), !dbg !314
  br label %773

773:                                              ; preds = %771, %765
  %774 = phi i64 [ %760, %765 ], [ %772, %771 ], !dbg !314
  %775 = phi i64 [ %770, %765 ], [ %761, %771 ], !dbg !314
  %776 = phi ptr [ %766, %765 ], [ %8, %771 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %776, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %775, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %774, metadata !125, metadata !DIExpression()), !dbg !314
  %777 = add nuw nsw i64 %694, 40, !dbg !635
  tail call void @llvm.dbg.value(metadata i64 %777, metadata !124, metadata !DIExpression()), !dbg !314
  %778 = icmp ult i64 %763, 49, !dbg !628
  br i1 %778, label %779, label %821, !dbg !635, !llvm.loop !645

779:                                              ; preds = %773
  tail call void @llvm.dbg.value(metadata ptr %776, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %775, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %777, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %774, metadata !125, metadata !DIExpression()), !dbg !314
  %780 = icmp eq ptr %776, %8, !dbg !632
  br i1 %780, label %787, label %781, !dbg !635, !prof !334

781:                                              ; preds = %779
  %782 = getelementptr inbounds i8, ptr %776, i64 1, !dbg !632
  tail call void @llvm.dbg.value(metadata ptr %782, metadata !120, metadata !DIExpression()), !dbg !314
  %783 = load i8, ptr %776, align 1, !dbg !632, !tbaa !364
  %784 = zext i8 %783 to i64, !dbg !632
  %785 = shl nuw i64 %784, %777, !dbg !632
  %786 = or i64 %785, %775, !dbg !632
  tail call void @llvm.dbg.value(metadata i64 %786, metadata !123, metadata !DIExpression()), !dbg !314
  br label %789, !dbg !632

787:                                              ; preds = %779
  %788 = add i64 %774, 1, !dbg !632
  tail call void @llvm.dbg.value(metadata i64 %788, metadata !125, metadata !DIExpression()), !dbg !314
  br label %789

789:                                              ; preds = %787, %781
  %790 = phi i64 [ %774, %781 ], [ %788, %787 ], !dbg !314
  %791 = phi i64 [ %786, %781 ], [ %775, %787 ], !dbg !314
  %792 = phi ptr [ %782, %781 ], [ %8, %787 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %792, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %791, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %790, metadata !125, metadata !DIExpression()), !dbg !314
  %793 = or disjoint i64 %694, 48, !dbg !635
  tail call void @llvm.dbg.value(metadata i64 %793, metadata !124, metadata !DIExpression()), !dbg !314
  %794 = icmp ult i32 %684, 9, !dbg !628
  br i1 %794, label %795, label %821, !dbg !635, !llvm.loop !645

795:                                              ; preds = %789
  tail call void @llvm.dbg.value(metadata ptr %792, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %791, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %793, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %790, metadata !125, metadata !DIExpression()), !dbg !314
  %796 = icmp eq ptr %792, %8, !dbg !632
  br i1 %796, label %803, label %797, !dbg !635, !prof !334

797:                                              ; preds = %795
  %798 = getelementptr inbounds i8, ptr %792, i64 1, !dbg !632
  tail call void @llvm.dbg.value(metadata ptr %798, metadata !120, metadata !DIExpression()), !dbg !314
  %799 = load i8, ptr %792, align 1, !dbg !632, !tbaa !364
  %800 = zext i8 %799 to i64, !dbg !632
  %801 = shl nuw i64 %800, %793, !dbg !632
  %802 = or i64 %801, %791, !dbg !632
  tail call void @llvm.dbg.value(metadata i64 %802, metadata !123, metadata !DIExpression()), !dbg !314
  br label %805, !dbg !632

803:                                              ; preds = %795
  %804 = add i64 %790, 1, !dbg !632
  tail call void @llvm.dbg.value(metadata i64 %804, metadata !125, metadata !DIExpression()), !dbg !314
  br label %805

805:                                              ; preds = %803, %797
  %806 = phi i64 [ %790, %797 ], [ %804, %803 ], !dbg !314
  %807 = phi i64 [ %802, %797 ], [ %791, %803 ], !dbg !314
  %808 = phi ptr [ %798, %797 ], [ %8, %803 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %808, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %807, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %806, metadata !125, metadata !DIExpression()), !dbg !314
  %809 = add nuw nsw i64 %694, 56, !dbg !635
  tail call void @llvm.dbg.value(metadata i64 %809, metadata !124, metadata !DIExpression()), !dbg !314
  %810 = icmp eq i32 %684, 0, !dbg !628
  br i1 %810, label %811, label %821, !dbg !635, !llvm.loop !645

811:                                              ; preds = %805
  tail call void @llvm.dbg.value(metadata ptr %808, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %807, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %809, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %806, metadata !125, metadata !DIExpression()), !dbg !314
  %812 = icmp eq ptr %808, %8, !dbg !632
  br i1 %812, label %819, label %813, !dbg !635, !prof !334

813:                                              ; preds = %811
  %814 = getelementptr inbounds i8, ptr %808, i64 1, !dbg !632
  tail call void @llvm.dbg.value(metadata ptr %814, metadata !120, metadata !DIExpression()), !dbg !314
  %815 = load i8, ptr %808, align 1, !dbg !632, !tbaa !364
  %816 = zext i8 %815 to i64, !dbg !632
  %817 = shl nuw i64 %816, %809, !dbg !632
  %818 = or i64 %817, %807, !dbg !632
  tail call void @llvm.dbg.value(metadata i64 %818, metadata !123, metadata !DIExpression()), !dbg !314
  br label %821, !dbg !632

819:                                              ; preds = %811
  %820 = add i64 %806, 1, !dbg !632
  tail call void @llvm.dbg.value(metadata i64 %820, metadata !125, metadata !DIExpression()), !dbg !314
  br label %821

821:                                              ; preds = %813, %819, %805, %789, %773, %743
  %822 = phi i64 [ %744, %743 ], [ %774, %773 ], [ %790, %789 ], [ %806, %805 ], [ %806, %813 ], [ %820, %819 ], !dbg !314
  %823 = phi i64 [ %745, %743 ], [ %775, %773 ], [ %791, %789 ], [ %807, %805 ], [ %818, %813 ], [ %807, %819 ], !dbg !314
  %824 = phi ptr [ %746, %743 ], [ %776, %773 ], [ %792, %789 ], [ %808, %805 ], [ %814, %813 ], [ %8, %819 ], !dbg !314
  %825 = phi i64 [ %747, %743 ], [ %777, %773 ], [ %793, %789 ], [ %809, %805 ], [ 64, %819 ], [ 64, %813 ], !dbg !635
  %826 = trunc i64 %825 to i32, !dbg !646
  br label %827, !dbg !646

827:                                              ; preds = %821, %696, %682
  %828 = phi i64 [ %683, %682 ], [ %683, %696 ], [ %822, %821 ], !dbg !318
  %829 = phi i32 [ %684, %682 ], [ %706, %696 ], [ %826, %821 ], !dbg !314
  %830 = phi i64 [ %685, %682 ], [ %700, %696 ], [ %823, %821 ], !dbg !314
  %831 = phi ptr [ %686, %682 ], [ %703, %696 ], [ %824, %821 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %831, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %830, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 %829, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %828, metadata !125, metadata !DIExpression()), !dbg !314
  %832 = and i64 %830, 1023, !dbg !646
  %833 = getelementptr inbounds [1334 x i32], ptr %0, i64 0, i64 %832, !dbg !647
  %834 = load i32, ptr %833, align 4, !dbg !647, !tbaa !364
  tail call void @llvm.dbg.value(metadata i32 %834, metadata !146, metadata !DIExpression()), !dbg !648
  %835 = icmp sgt i32 %834, -1, !dbg !649
  br i1 %835, label %850, label %836, !dbg !651

836:                                              ; preds = %827
  %837 = lshr i64 %830, 10, !dbg !652
  tail call void @llvm.dbg.value(metadata i64 %837, metadata !123, metadata !DIExpression()), !dbg !314
  %838 = add i32 %829, -10, !dbg !652
  tail call void @llvm.dbg.value(metadata i32 %838, metadata !124, metadata !DIExpression()), !dbg !314
  %839 = lshr i32 %834, 8, !dbg !654
  %840 = and i32 %839, 65535, !dbg !655
  %841 = trunc i64 %837 to i32, !dbg !656
  %842 = and i32 %834, 255, !dbg !656
  %843 = shl nsw i32 -1, %842, !dbg !656
  %844 = xor i32 %843, -1, !dbg !656
  %845 = and i32 %844, %841, !dbg !656
  %846 = add nuw i32 %845, %840, !dbg !657
  %847 = zext i32 %846 to i64, !dbg !658
  %848 = getelementptr inbounds [1334 x i32], ptr %0, i64 0, i64 %847, !dbg !658
  %849 = load i32, ptr %848, align 4, !dbg !658, !tbaa !364
  tail call void @llvm.dbg.value(metadata i32 %849, metadata !146, metadata !DIExpression()), !dbg !648
  br label %850, !dbg !659

850:                                              ; preds = %836, %827
  %851 = phi i32 [ %838, %836 ], [ %829, %827 ], !dbg !314
  %852 = phi i32 [ %849, %836 ], [ %834, %827 ], !dbg !648
  %853 = phi i64 [ %837, %836 ], [ %830, %827 ], !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %853, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 %852, metadata !146, metadata !DIExpression()), !dbg !648
  tail call void @llvm.dbg.value(metadata i32 %851, metadata !124, metadata !DIExpression()), !dbg !314
  %854 = and i32 %852, 255, !dbg !660
  %855 = zext nneg i32 %854 to i64, !dbg !660
  %856 = lshr i64 %853, %855, !dbg !660
  tail call void @llvm.dbg.value(metadata i64 %856, metadata !123, metadata !DIExpression()), !dbg !314
  %857 = sub i32 %851, %854, !dbg !660
  tail call void @llvm.dbg.value(metadata i32 %857, metadata !124, metadata !DIExpression()), !dbg !314
  %858 = and i32 %852, 1073741824, !dbg !661
  %859 = icmp eq i32 %858, 0, !dbg !661
  br i1 %859, label %866, label %860, !dbg !663

860:                                              ; preds = %850
  %861 = icmp eq ptr %687, %7, !dbg !664
  br i1 %861, label %1280, label %862, !dbg !667, !prof !334

862:                                              ; preds = %860
  %863 = lshr i32 %852, 8, !dbg !668
  %864 = trunc i32 %863 to i8, !dbg !669
  %865 = getelementptr inbounds i8, ptr %687, i64 1, !dbg !670
  tail call void @llvm.dbg.value(metadata ptr %865, metadata !117, metadata !DIExpression()), !dbg !314
  store i8 %864, ptr %687, align 1, !dbg !671, !tbaa !364
  br label %1258, !dbg !672

866:                                              ; preds = %850
  %867 = lshr i32 %852, 8, !dbg !673
  tail call void @llvm.dbg.value(metadata i32 %867, metadata !146, metadata !DIExpression()), !dbg !648
  %868 = zext i32 %857 to i64, !dbg !674
  %869 = icmp ugt i32 %857, 56, !dbg !674
  br i1 %869, label %1012, label %870, !dbg !676

870:                                              ; preds = %866
  %871 = ptrtoint ptr %831 to i64, !dbg !677
  %872 = sub i64 %9, %871, !dbg !677
  %873 = icmp ugt i64 %872, 7, !dbg !677
  br i1 %873, label %874, label %884, !dbg !680, !prof !329

874:                                              ; preds = %870
  call void @llvm.dbg.value(metadata ptr %831, metadata !335, metadata !DIExpression()), !dbg !681
  call void @llvm.dbg.value(metadata ptr %831, metadata !343, metadata !DIExpression()), !dbg !684
  tail call void @llvm.dbg.value(metadata ptr %831, metadata !351, metadata !DIExpression()), !dbg !686
  %875 = load i64, ptr %831, align 1, !dbg !688, !tbaa !360
  %876 = shl i64 %875, %868, !dbg !689
  %877 = or i64 %876, %856, !dbg !689
  tail call void @llvm.dbg.value(metadata i64 %877, metadata !123, metadata !DIExpression()), !dbg !314
  %878 = sub nuw nsw i64 64, %868, !dbg !689
  %879 = lshr i64 %878, 3, !dbg !689
  %880 = getelementptr inbounds i8, ptr %831, i64 %879, !dbg !689
  tail call void @llvm.dbg.value(metadata ptr %880, metadata !120, metadata !DIExpression()), !dbg !314
  %881 = trunc i64 %878 to i32, !dbg !689
  %882 = and i32 %881, 120, !dbg !689
  %883 = add nuw nsw i32 %882, %857, !dbg !689
  tail call void @llvm.dbg.value(metadata i32 %883, metadata !124, metadata !DIExpression()), !dbg !314
  br label %1012, !dbg !689

884:                                              ; preds = %870
  tail call void @llvm.dbg.value(metadata ptr %831, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %856, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 %857, metadata !124, metadata !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %828, metadata !125, metadata !DIExpression()), !dbg !314
  %885 = icmp eq ptr %831, %8, !dbg !690
  br i1 %885, label %892, label %886, !dbg !693, !prof !334

886:                                              ; preds = %884
  %887 = getelementptr inbounds i8, ptr %831, i64 1, !dbg !690
  tail call void @llvm.dbg.value(metadata ptr %887, metadata !120, metadata !DIExpression()), !dbg !314
  %888 = load i8, ptr %831, align 1, !dbg !690, !tbaa !364
  %889 = zext i8 %888 to i64, !dbg !690
  %890 = shl nuw i64 %889, %868, !dbg !690
  %891 = or i64 %890, %856, !dbg !690
  tail call void @llvm.dbg.value(metadata i64 %891, metadata !123, metadata !DIExpression()), !dbg !314
  br label %894, !dbg !690

892:                                              ; preds = %884
  %893 = add i64 %828, 1, !dbg !690
  tail call void @llvm.dbg.value(metadata i64 %893, metadata !125, metadata !DIExpression()), !dbg !314
  br label %894

894:                                              ; preds = %892, %886
  %895 = phi i64 [ %828, %886 ], [ %893, %892 ], !dbg !314
  %896 = phi i64 [ %891, %886 ], [ %856, %892 ], !dbg !648
  %897 = phi ptr [ %887, %886 ], [ %8, %892 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %897, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %896, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %895, metadata !125, metadata !DIExpression()), !dbg !314
  %898 = add nuw nsw i64 %868, 8, !dbg !693
  tail call void @llvm.dbg.value(metadata i64 %898, metadata !124, metadata !DIExpression()), !dbg !314
  %899 = icmp ult i32 %857, 49, !dbg !677
  br i1 %899, label %900, label %1006, !dbg !693, !llvm.loop !694

900:                                              ; preds = %894
  tail call void @llvm.dbg.value(metadata ptr %897, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %896, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %898, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %895, metadata !125, metadata !DIExpression()), !dbg !314
  %901 = icmp eq ptr %897, %8, !dbg !690
  br i1 %901, label %908, label %902, !dbg !693, !prof !334

902:                                              ; preds = %900
  %903 = getelementptr inbounds i8, ptr %897, i64 1, !dbg !690
  tail call void @llvm.dbg.value(metadata ptr %903, metadata !120, metadata !DIExpression()), !dbg !314
  %904 = load i8, ptr %897, align 1, !dbg !690, !tbaa !364
  %905 = zext i8 %904 to i64, !dbg !690
  %906 = shl nuw i64 %905, %898, !dbg !690
  %907 = or i64 %906, %896, !dbg !690
  tail call void @llvm.dbg.value(metadata i64 %907, metadata !123, metadata !DIExpression()), !dbg !314
  br label %910, !dbg !690

908:                                              ; preds = %900
  %909 = add i64 %895, 1, !dbg !690
  tail call void @llvm.dbg.value(metadata i64 %909, metadata !125, metadata !DIExpression()), !dbg !314
  br label %910

910:                                              ; preds = %908, %902
  %911 = phi i64 [ %895, %902 ], [ %909, %908 ], !dbg !314
  %912 = phi i64 [ %907, %902 ], [ %896, %908 ], !dbg !648
  %913 = phi ptr [ %903, %902 ], [ %8, %908 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %913, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %912, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %911, metadata !125, metadata !DIExpression()), !dbg !314
  %914 = add nuw nsw i64 %868, 16, !dbg !693
  tail call void @llvm.dbg.value(metadata i64 %914, metadata !124, metadata !DIExpression()), !dbg !314
  %915 = icmp ult i32 %857, 41, !dbg !677
  br i1 %915, label %916, label %1006, !dbg !693, !llvm.loop !694

916:                                              ; preds = %910
  tail call void @llvm.dbg.value(metadata ptr %913, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %912, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %914, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %911, metadata !125, metadata !DIExpression()), !dbg !314
  %917 = icmp eq ptr %913, %8, !dbg !690
  br i1 %917, label %924, label %918, !dbg !693, !prof !334

918:                                              ; preds = %916
  %919 = getelementptr inbounds i8, ptr %913, i64 1, !dbg !690
  tail call void @llvm.dbg.value(metadata ptr %919, metadata !120, metadata !DIExpression()), !dbg !314
  %920 = load i8, ptr %913, align 1, !dbg !690, !tbaa !364
  %921 = zext i8 %920 to i64, !dbg !690
  %922 = shl nuw i64 %921, %914, !dbg !690
  %923 = or i64 %922, %912, !dbg !690
  tail call void @llvm.dbg.value(metadata i64 %923, metadata !123, metadata !DIExpression()), !dbg !314
  br label %926, !dbg !690

924:                                              ; preds = %916
  %925 = add i64 %911, 1, !dbg !690
  tail call void @llvm.dbg.value(metadata i64 %925, metadata !125, metadata !DIExpression()), !dbg !314
  br label %926

926:                                              ; preds = %924, %918
  %927 = phi i64 [ %911, %918 ], [ %925, %924 ], !dbg !314
  %928 = phi i64 [ %923, %918 ], [ %912, %924 ], !dbg !648
  %929 = phi ptr [ %919, %918 ], [ %8, %924 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %929, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %928, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %927, metadata !125, metadata !DIExpression()), !dbg !314
  %930 = add nuw nsw i64 %868, 24, !dbg !693
  tail call void @llvm.dbg.value(metadata i64 %930, metadata !124, metadata !DIExpression()), !dbg !314
  %931 = icmp ult i32 %857, 33, !dbg !677
  br i1 %931, label %932, label %1006, !dbg !693, !llvm.loop !694

932:                                              ; preds = %926
  tail call void @llvm.dbg.value(metadata ptr %929, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %928, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %930, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %927, metadata !125, metadata !DIExpression()), !dbg !314
  %933 = icmp eq ptr %929, %8, !dbg !690
  br i1 %933, label %940, label %934, !dbg !693, !prof !334

934:                                              ; preds = %932
  %935 = getelementptr inbounds i8, ptr %929, i64 1, !dbg !690
  tail call void @llvm.dbg.value(metadata ptr %935, metadata !120, metadata !DIExpression()), !dbg !314
  %936 = load i8, ptr %929, align 1, !dbg !690, !tbaa !364
  %937 = zext i8 %936 to i64, !dbg !690
  %938 = shl nuw i64 %937, %930, !dbg !690
  %939 = or i64 %938, %928, !dbg !690
  tail call void @llvm.dbg.value(metadata i64 %939, metadata !123, metadata !DIExpression()), !dbg !314
  br label %942, !dbg !690

940:                                              ; preds = %932
  %941 = add i64 %927, 1, !dbg !690
  tail call void @llvm.dbg.value(metadata i64 %941, metadata !125, metadata !DIExpression()), !dbg !314
  br label %942

942:                                              ; preds = %940, %934
  %943 = phi i64 [ %927, %934 ], [ %941, %940 ], !dbg !314
  %944 = phi i64 [ %939, %934 ], [ %928, %940 ], !dbg !648
  %945 = phi ptr [ %935, %934 ], [ %8, %940 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %945, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %944, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %943, metadata !125, metadata !DIExpression()), !dbg !314
  %946 = add nuw nsw i64 %868, 32, !dbg !693
  tail call void @llvm.dbg.value(metadata i64 %946, metadata !124, metadata !DIExpression()), !dbg !314
  %947 = icmp ult i32 %857, 25, !dbg !677
  br i1 %947, label %948, label %1006, !dbg !693, !llvm.loop !694

948:                                              ; preds = %942
  tail call void @llvm.dbg.value(metadata ptr %945, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %944, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %946, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %943, metadata !125, metadata !DIExpression()), !dbg !314
  %949 = icmp eq ptr %945, %8, !dbg !690
  br i1 %949, label %956, label %950, !dbg !693, !prof !334

950:                                              ; preds = %948
  %951 = getelementptr inbounds i8, ptr %945, i64 1, !dbg !690
  tail call void @llvm.dbg.value(metadata ptr %951, metadata !120, metadata !DIExpression()), !dbg !314
  %952 = load i8, ptr %945, align 1, !dbg !690, !tbaa !364
  %953 = zext i8 %952 to i64, !dbg !690
  %954 = shl nuw i64 %953, %946, !dbg !690
  %955 = or i64 %954, %944, !dbg !690
  tail call void @llvm.dbg.value(metadata i64 %955, metadata !123, metadata !DIExpression()), !dbg !314
  br label %958, !dbg !690

956:                                              ; preds = %948
  %957 = add i64 %943, 1, !dbg !690
  tail call void @llvm.dbg.value(metadata i64 %957, metadata !125, metadata !DIExpression()), !dbg !314
  br label %958

958:                                              ; preds = %956, %950
  %959 = phi i64 [ %943, %950 ], [ %957, %956 ], !dbg !314
  %960 = phi i64 [ %955, %950 ], [ %944, %956 ], !dbg !648
  %961 = phi ptr [ %951, %950 ], [ %8, %956 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %961, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %960, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %959, metadata !125, metadata !DIExpression()), !dbg !314
  %962 = add nuw nsw i64 %868, 40, !dbg !693
  tail call void @llvm.dbg.value(metadata i64 %962, metadata !124, metadata !DIExpression()), !dbg !314
  %963 = icmp ult i32 %857, 17, !dbg !677
  br i1 %963, label %964, label %1006, !dbg !693, !llvm.loop !694

964:                                              ; preds = %958
  tail call void @llvm.dbg.value(metadata ptr %961, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %960, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %962, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %959, metadata !125, metadata !DIExpression()), !dbg !314
  %965 = icmp eq ptr %961, %8, !dbg !690
  br i1 %965, label %972, label %966, !dbg !693, !prof !334

966:                                              ; preds = %964
  %967 = getelementptr inbounds i8, ptr %961, i64 1, !dbg !690
  tail call void @llvm.dbg.value(metadata ptr %967, metadata !120, metadata !DIExpression()), !dbg !314
  %968 = load i8, ptr %961, align 1, !dbg !690, !tbaa !364
  %969 = zext i8 %968 to i64, !dbg !690
  %970 = shl nuw i64 %969, %962, !dbg !690
  %971 = or i64 %970, %960, !dbg !690
  tail call void @llvm.dbg.value(metadata i64 %971, metadata !123, metadata !DIExpression()), !dbg !314
  br label %974, !dbg !690

972:                                              ; preds = %964
  %973 = add i64 %959, 1, !dbg !690
  tail call void @llvm.dbg.value(metadata i64 %973, metadata !125, metadata !DIExpression()), !dbg !314
  br label %974

974:                                              ; preds = %972, %966
  %975 = phi i64 [ %959, %966 ], [ %973, %972 ], !dbg !314
  %976 = phi i64 [ %971, %966 ], [ %960, %972 ], !dbg !648
  %977 = phi ptr [ %967, %966 ], [ %8, %972 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %977, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %976, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %975, metadata !125, metadata !DIExpression()), !dbg !314
  %978 = add nuw nsw i64 %868, 48, !dbg !693
  tail call void @llvm.dbg.value(metadata i64 %978, metadata !124, metadata !DIExpression()), !dbg !314
  %979 = icmp ult i32 %857, 9, !dbg !677
  br i1 %979, label %980, label %1006, !dbg !693, !llvm.loop !694

980:                                              ; preds = %974
  tail call void @llvm.dbg.value(metadata ptr %977, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %976, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %978, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %975, metadata !125, metadata !DIExpression()), !dbg !314
  %981 = icmp eq ptr %977, %8, !dbg !690
  br i1 %981, label %988, label %982, !dbg !693, !prof !334

982:                                              ; preds = %980
  %983 = getelementptr inbounds i8, ptr %977, i64 1, !dbg !690
  tail call void @llvm.dbg.value(metadata ptr %983, metadata !120, metadata !DIExpression()), !dbg !314
  %984 = load i8, ptr %977, align 1, !dbg !690, !tbaa !364
  %985 = zext i8 %984 to i64, !dbg !690
  %986 = shl nuw i64 %985, %978, !dbg !690
  %987 = or i64 %986, %976, !dbg !690
  tail call void @llvm.dbg.value(metadata i64 %987, metadata !123, metadata !DIExpression()), !dbg !314
  br label %990, !dbg !690

988:                                              ; preds = %980
  %989 = add i64 %975, 1, !dbg !690
  tail call void @llvm.dbg.value(metadata i64 %989, metadata !125, metadata !DIExpression()), !dbg !314
  br label %990

990:                                              ; preds = %988, %982
  %991 = phi i64 [ %975, %982 ], [ %989, %988 ], !dbg !314
  %992 = phi i64 [ %987, %982 ], [ %976, %988 ], !dbg !648
  %993 = phi ptr [ %983, %982 ], [ %8, %988 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %993, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %992, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %991, metadata !125, metadata !DIExpression()), !dbg !314
  %994 = add nuw nsw i64 %868, 56, !dbg !693
  tail call void @llvm.dbg.value(metadata i64 %994, metadata !124, metadata !DIExpression()), !dbg !314
  %995 = icmp eq i32 %857, 0, !dbg !677
  br i1 %995, label %996, label %1006, !dbg !693, !llvm.loop !694

996:                                              ; preds = %990
  tail call void @llvm.dbg.value(metadata ptr %993, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %992, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %994, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %991, metadata !125, metadata !DIExpression()), !dbg !314
  %997 = icmp eq ptr %993, %8, !dbg !690
  br i1 %997, label %1004, label %998, !dbg !693, !prof !334

998:                                              ; preds = %996
  %999 = getelementptr inbounds i8, ptr %993, i64 1, !dbg !690
  tail call void @llvm.dbg.value(metadata ptr %999, metadata !120, metadata !DIExpression()), !dbg !314
  %1000 = load i8, ptr %993, align 1, !dbg !690, !tbaa !364
  %1001 = zext i8 %1000 to i64, !dbg !690
  %1002 = shl nuw i64 %1001, %994, !dbg !690
  %1003 = or i64 %1002, %992, !dbg !690
  tail call void @llvm.dbg.value(metadata i64 %1003, metadata !123, metadata !DIExpression()), !dbg !314
  br label %1006, !dbg !690

1004:                                             ; preds = %996
  %1005 = add i64 %991, 1, !dbg !690
  tail call void @llvm.dbg.value(metadata i64 %1005, metadata !125, metadata !DIExpression()), !dbg !314
  br label %1006

1006:                                             ; preds = %998, %1004, %990, %974, %958, %942, %926, %910, %894
  %1007 = phi i64 [ %895, %894 ], [ %911, %910 ], [ %927, %926 ], [ %943, %942 ], [ %959, %958 ], [ %975, %974 ], [ %991, %990 ], [ %991, %998 ], [ %1005, %1004 ], !dbg !314
  %1008 = phi i64 [ %896, %894 ], [ %912, %910 ], [ %928, %926 ], [ %944, %942 ], [ %960, %958 ], [ %976, %974 ], [ %992, %990 ], [ %1003, %998 ], [ %992, %1004 ], !dbg !648
  %1009 = phi ptr [ %897, %894 ], [ %913, %910 ], [ %929, %926 ], [ %945, %942 ], [ %961, %958 ], [ %977, %974 ], [ %993, %990 ], [ %999, %998 ], [ %8, %1004 ], !dbg !314
  %1010 = phi i64 [ %898, %894 ], [ %914, %910 ], [ %930, %926 ], [ %946, %942 ], [ %962, %958 ], [ %978, %974 ], [ %994, %990 ], [ 64, %1004 ], [ 64, %998 ], !dbg !693
  %1011 = trunc i64 %1010 to i32, !dbg !695
  br label %1012, !dbg !695

1012:                                             ; preds = %1006, %874, %866
  %1013 = phi i64 [ %828, %866 ], [ %828, %874 ], [ %1007, %1006 ], !dbg !318
  %1014 = phi i32 [ %857, %866 ], [ %883, %874 ], [ %1011, %1006 ], !dbg !648
  %1015 = phi i64 [ %856, %866 ], [ %877, %874 ], [ %1008, %1006 ], !dbg !648
  %1016 = phi ptr [ %831, %866 ], [ %880, %874 ], [ %1009, %1006 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %1016, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %1015, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 %1014, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %1013, metadata !125, metadata !DIExpression()), !dbg !314
  %1017 = lshr i32 %852, 16, !dbg !695
  %1018 = trunc i64 %1015 to i32, !dbg !696
  %1019 = and i32 %867, 255, !dbg !696
  %1020 = shl nsw i32 -1, %1019, !dbg !696
  %1021 = xor i32 %1020, -1, !dbg !696
  %1022 = and i32 %1018, %1021, !dbg !696
  tail call void @llvm.dbg.value(metadata i32 %1022, metadata !134, metadata !DIExpression()), !dbg !314
  %1023 = zext nneg i32 %1019 to i64, !dbg !696
  %1024 = lshr i64 %1015, %1023, !dbg !696
  tail call void @llvm.dbg.value(metadata i64 %1024, metadata !123, metadata !DIExpression()), !dbg !314
  %1025 = sub i32 %1014, %1019, !dbg !696
  tail call void @llvm.dbg.value(metadata i32 %1025, metadata !124, metadata !DIExpression()), !dbg !314
  %1026 = add nuw i32 %1022, %1017, !dbg !697
  tail call void @llvm.dbg.value(metadata i32 %1026, metadata !150, metadata !DIExpression()), !dbg !648
  %1027 = zext i32 %1026 to i64, !dbg !698
  %1028 = add nsw i64 %1027, -1, !dbg !698
  %1029 = ptrtoint ptr %687 to i64, !dbg !698
  %1030 = sub i64 %10, %1029, !dbg !698
  %1031 = icmp ult i64 %1028, %1030, !dbg !698
  br i1 %1031, label %1034, label %1032, !dbg !700, !prof !329

1032:                                             ; preds = %1012
  %1033 = icmp eq i32 %1026, 0, !dbg !701
  br i1 %1033, label %1264, label %1280, !dbg !704, !prof !329

1034:                                             ; preds = %1012
  %1035 = and i64 %1024, 255, !dbg !705
  %1036 = getelementptr inbounds %struct.deflate_decompressor, ptr %0, i64 0, i32 1, i64 %1035, !dbg !706
  %1037 = load i32, ptr %1036, align 4, !dbg !706, !tbaa !302
  tail call void @llvm.dbg.value(metadata i32 %1037, metadata !146, metadata !DIExpression()), !dbg !648
  %1038 = icmp sgt i32 %1037, -1, !dbg !707
  br i1 %1038, label %1053, label %1039, !dbg !709

1039:                                             ; preds = %1034
  %1040 = lshr i64 %1024, 8, !dbg !710
  tail call void @llvm.dbg.value(metadata i64 %1040, metadata !123, metadata !DIExpression()), !dbg !314
  %1041 = add i32 %1025, -8, !dbg !710
  tail call void @llvm.dbg.value(metadata i32 %1041, metadata !124, metadata !DIExpression()), !dbg !314
  %1042 = lshr i32 %1037, 8, !dbg !712
  %1043 = and i32 %1042, 65535, !dbg !713
  %1044 = trunc i64 %1040 to i32, !dbg !714
  %1045 = and i32 %1037, 255, !dbg !714
  %1046 = shl nsw i32 -1, %1045, !dbg !714
  %1047 = xor i32 %1046, -1, !dbg !714
  %1048 = and i32 %1047, %1044, !dbg !714
  %1049 = add nuw i32 %1048, %1043, !dbg !715
  %1050 = zext i32 %1049 to i64, !dbg !716
  %1051 = getelementptr inbounds %struct.deflate_decompressor, ptr %0, i64 0, i32 1, i64 %1050, !dbg !716
  %1052 = load i32, ptr %1051, align 4, !dbg !716, !tbaa !302
  tail call void @llvm.dbg.value(metadata i32 %1052, metadata !146, metadata !DIExpression()), !dbg !648
  br label %1053, !dbg !717

1053:                                             ; preds = %1039, %1034
  %1054 = phi i32 [ %1041, %1039 ], [ %1025, %1034 ], !dbg !648
  %1055 = phi i32 [ %1052, %1039 ], [ %1037, %1034 ], !dbg !648
  %1056 = phi i64 [ %1040, %1039 ], [ %1024, %1034 ], !dbg !648
  tail call void @llvm.dbg.value(metadata i64 %1056, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 %1055, metadata !146, metadata !DIExpression()), !dbg !648
  tail call void @llvm.dbg.value(metadata i32 %1054, metadata !124, metadata !DIExpression()), !dbg !314
  %1057 = and i32 %1055, 255, !dbg !718
  %1058 = zext nneg i32 %1057 to i64, !dbg !718
  %1059 = lshr i64 %1056, %1058, !dbg !718
  tail call void @llvm.dbg.value(metadata i64 %1059, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata !DIArgList(i32 %1054, i32 %1057), metadata !124, metadata !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_minus, DW_OP_stack_value)), !dbg !314
  %1060 = lshr i32 %1055, 8, !dbg !719
  tail call void @llvm.dbg.value(metadata i32 %1060, metadata !146, metadata !DIExpression()), !dbg !648
  %1061 = and i32 %1060, 65535, !dbg !720
  %1062 = trunc i64 %1059 to i32, !dbg !721
  %1063 = lshr i32 %1055, 24, !dbg !721
  %1064 = shl nsw i32 -1, %1063, !dbg !721
  %1065 = xor i32 %1064, -1, !dbg !721
  %1066 = and i32 %1062, %1065, !dbg !721
  tail call void @llvm.dbg.value(metadata i32 %1066, metadata !134, metadata !DIExpression()), !dbg !314
  %1067 = zext nneg i32 %1063 to i64, !dbg !721
  %1068 = lshr i64 %1059, %1067, !dbg !721
  tail call void @llvm.dbg.value(metadata i64 %1068, metadata !123, metadata !DIExpression()), !dbg !314
  %1069 = add nuw nsw i32 %1063, %1057, !dbg !721
  %1070 = sub i32 %1054, %1069, !dbg !721
  tail call void @llvm.dbg.value(metadata i32 %1070, metadata !124, metadata !DIExpression()), !dbg !314
  %1071 = add nuw i32 %1066, %1061, !dbg !722
  tail call void @llvm.dbg.value(metadata i32 %1071, metadata !151, metadata !DIExpression()), !dbg !648
  %1072 = zext i32 %1071 to i64, !dbg !723
  %1073 = sub i64 %1029, %14, !dbg !723
  %1074 = icmp slt i64 %1073, %1072, !dbg !723
  br i1 %1074, label %1280, label %1075, !dbg !725, !prof !334

1075:                                             ; preds = %1053
  %1076 = icmp ugt i32 %1026, 24, !dbg !726
  %1077 = icmp ult i32 %1071, 8
  %1078 = or i1 %1076, %1077, !dbg !727
  %1079 = add nuw nsw i64 %1027, 24
  %1080 = icmp ugt i64 %1079, %1030
  %1081 = select i1 %1078, i1 true, i1 %1080, !dbg !727
  %1082 = sub nsw i64 0, %1072, !dbg !728
  %1083 = getelementptr i8, ptr %687, i64 %1082, !dbg !728
  br i1 %1081, label %1092, label %1084, !dbg !727

1084:                                             ; preds = %1075
  call void @llvm.dbg.value(metadata ptr %1083, metadata !729, metadata !DIExpression()), !dbg !735
  call void @llvm.dbg.value(metadata ptr %687, metadata !734, metadata !DIExpression()), !dbg !735
  tail call void @llvm.dbg.value(metadata ptr %1083, metadata !738, metadata !DIExpression()), !dbg !743
  %1085 = load i64, ptr %1083, align 1, !dbg !745, !tbaa !746
  tail call void @llvm.dbg.value(metadata i64 %1085, metadata !748, metadata !DIExpression()), !dbg !754
  tail call void @llvm.dbg.value(metadata ptr %687, metadata !753, metadata !DIExpression()), !dbg !754
  store i64 %1085, ptr %687, align 1, !dbg !756, !tbaa !746
  %1086 = getelementptr inbounds i8, ptr %1083, i64 8, !dbg !757
  %1087 = getelementptr inbounds i8, ptr %687, i64 8, !dbg !758
  call void @llvm.dbg.value(metadata ptr %1086, metadata !729, metadata !DIExpression()), !dbg !759
  call void @llvm.dbg.value(metadata ptr %1087, metadata !734, metadata !DIExpression()), !dbg !759
  tail call void @llvm.dbg.value(metadata ptr %1086, metadata !738, metadata !DIExpression()), !dbg !761
  %1088 = load i64, ptr %1086, align 1, !dbg !763, !tbaa !746
  tail call void @llvm.dbg.value(metadata i64 %1088, metadata !748, metadata !DIExpression()), !dbg !764
  tail call void @llvm.dbg.value(metadata ptr %1087, metadata !753, metadata !DIExpression()), !dbg !764
  store i64 %1088, ptr %1087, align 1, !dbg !766, !tbaa !746
  %1089 = getelementptr inbounds i8, ptr %1083, i64 16, !dbg !767
  %1090 = getelementptr inbounds i8, ptr %687, i64 16, !dbg !768
  call void @llvm.dbg.value(metadata ptr %1089, metadata !729, metadata !DIExpression()), !dbg !769
  call void @llvm.dbg.value(metadata ptr %1090, metadata !734, metadata !DIExpression()), !dbg !769
  tail call void @llvm.dbg.value(metadata ptr %1089, metadata !738, metadata !DIExpression()), !dbg !771
  %1091 = load i64, ptr %1089, align 1, !dbg !773, !tbaa !746
  tail call void @llvm.dbg.value(metadata i64 %1091, metadata !748, metadata !DIExpression()), !dbg !774
  tail call void @llvm.dbg.value(metadata ptr %1090, metadata !753, metadata !DIExpression()), !dbg !774
  store i64 %1091, ptr %1090, align 1, !dbg !776, !tbaa !746
  br label %1256, !dbg !777

1092:                                             ; preds = %1075
  tail call void @llvm.dbg.value(metadata ptr %1083, metadata !152, metadata !DIExpression()), !dbg !778
  tail call void @llvm.dbg.value(metadata ptr %687, metadata !155, metadata !DIExpression()), !dbg !778
  %1093 = getelementptr inbounds i8, ptr %687, i64 %1027, !dbg !779
  tail call void @llvm.dbg.value(metadata ptr %1093, metadata !156, metadata !DIExpression()), !dbg !778
  %1094 = ptrtoint ptr %1093 to i64, !dbg !780
  %1095 = sub i64 %10, %1094, !dbg !780
  %1096 = icmp ugt i64 %1095, 6, !dbg !780
  br i1 %1096, label %1097, label %1197, !dbg !781, !prof !329

1097:                                             ; preds = %1092
  br i1 %1077, label %1143, label %1098, !dbg !782

1098:                                             ; preds = %1097
  call void @llvm.dbg.value(metadata ptr %1083, metadata !729, metadata !DIExpression()), !dbg !783
  call void @llvm.dbg.value(metadata ptr %687, metadata !734, metadata !DIExpression()), !dbg !783
  tail call void @llvm.dbg.value(metadata ptr %1083, metadata !738, metadata !DIExpression()), !dbg !786
  %1099 = load i64, ptr %1083, align 1, !dbg !788, !tbaa !746
  tail call void @llvm.dbg.value(metadata i64 %1099, metadata !748, metadata !DIExpression()), !dbg !789
  tail call void @llvm.dbg.value(metadata ptr %687, metadata !753, metadata !DIExpression()), !dbg !789
  store i64 %1099, ptr %687, align 1, !dbg !791, !tbaa !746
  tail call void @llvm.dbg.value(metadata ptr %1083, metadata !152, metadata !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value)), !dbg !778
  tail call void @llvm.dbg.value(metadata ptr %687, metadata !155, metadata !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value)), !dbg !778
  %1100 = icmp ugt i32 %1026, 8, !dbg !792
  br i1 %1100, label %1101, label %1256, !dbg !794

1101:                                             ; preds = %1098
  %1102 = getelementptr i8, ptr %687, i64 8, !dbg !795
  tail call void @llvm.dbg.value(metadata ptr %1102, metadata !155, metadata !DIExpression()), !dbg !778
  %1103 = add i64 %1029, 16, !dbg !796
  %1104 = tail call i64 @llvm.umax.i64(i64 %1094, i64 %1103), !dbg !796
  %1105 = add i64 %1104, -9, !dbg !796
  %1106 = sub i64 %1105, %1029, !dbg !796
  %1107 = lshr i64 %1106, 3, !dbg !796
  %1108 = add nuw nsw i64 %1107, 1, !dbg !796
  %1109 = icmp ult i64 %1106, 24, !dbg !796
  %1110 = icmp ult i32 %1071, 32, !dbg !796
  %1111 = or i1 %1109, %1110, !dbg !796
  br i1 %1111, label %1133, label %1112, !dbg !796

1112:                                             ; preds = %1101
  %1113 = and i64 %1108, 4611686018427387900, !dbg !796
  %1114 = shl i64 %1113, 3, !dbg !796
  %1115 = getelementptr i8, ptr %1083, i64 %1114, !dbg !796
  %1116 = shl i64 %1113, 3, !dbg !796
  %1117 = getelementptr i8, ptr %1102, i64 %1116, !dbg !796
  br label %1118, !dbg !796

1118:                                             ; preds = %1118, %1112
  %1119 = phi i64 [ 0, %1112 ], [ %1129, %1118 ]
  %1120 = shl i64 %1119, 3, !dbg !796
  %1121 = getelementptr i8, ptr %1083, i64 %1120, !dbg !796
  %1122 = shl i64 %1119, 3, !dbg !796
  %1123 = getelementptr i8, ptr %1102, i64 %1122, !dbg !796
  %1124 = getelementptr inbounds i8, ptr %1121, i64 8, !dbg !798
  %1125 = getelementptr inbounds i8, ptr %1121, i64 24, !dbg !799
  %1126 = load <2 x i64>, ptr %1124, align 1, !dbg !799, !tbaa !746
  %1127 = load <2 x i64>, ptr %1125, align 1, !dbg !799, !tbaa !746
  %1128 = getelementptr i64, ptr %1123, i64 2, !dbg !803
  store <2 x i64> %1126, ptr %1123, align 1, !dbg !803, !tbaa !746
  store <2 x i64> %1127, ptr %1128, align 1, !dbg !803, !tbaa !746
  %1129 = add nuw i64 %1119, 4
  %1130 = icmp eq i64 %1129, %1113
  br i1 %1130, label %1131, label %1118, !llvm.loop !805

1131:                                             ; preds = %1118
  %1132 = icmp eq i64 %1108, %1113, !dbg !809
  br i1 %1132, label %1256, label %1133, !dbg !809

1133:                                             ; preds = %1101, %1131
  %1134 = phi ptr [ %1083, %1101 ], [ %1115, %1131 ]
  %1135 = phi ptr [ %1102, %1101 ], [ %1117, %1131 ]
  br label %1136, !dbg !796

1136:                                             ; preds = %1133, %1136
  %1137 = phi ptr [ %1139, %1136 ], [ %1134, %1133 ]
  %1138 = phi ptr [ %1141, %1136 ], [ %1135, %1133 ], !dbg !798
  %1139 = getelementptr inbounds i8, ptr %1137, i64 8, !dbg !798
  tail call void @llvm.dbg.value(metadata ptr %1138, metadata !155, metadata !DIExpression()), !dbg !778
  tail call void @llvm.dbg.value(metadata ptr %1139, metadata !152, metadata !DIExpression()), !dbg !778
  call void @llvm.dbg.value(metadata ptr %1139, metadata !729, metadata !DIExpression()), !dbg !810
  call void @llvm.dbg.value(metadata ptr %1138, metadata !734, metadata !DIExpression()), !dbg !810
  tail call void @llvm.dbg.value(metadata ptr %1139, metadata !738, metadata !DIExpression()), !dbg !811
  %1140 = load i64, ptr %1139, align 1, !dbg !799, !tbaa !746
  tail call void @llvm.dbg.value(metadata i64 %1140, metadata !748, metadata !DIExpression()), !dbg !812
  tail call void @llvm.dbg.value(metadata ptr %1138, metadata !753, metadata !DIExpression()), !dbg !812
  store i64 %1140, ptr %1138, align 1, !dbg !803, !tbaa !746
  tail call void @llvm.dbg.value(metadata ptr %1139, metadata !152, metadata !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value)), !dbg !778
  %1141 = getelementptr inbounds i8, ptr %1138, i64 8, !dbg !813
  tail call void @llvm.dbg.value(metadata ptr %1141, metadata !155, metadata !DIExpression()), !dbg !778
  %1142 = icmp ult ptr %1141, %1093, !dbg !814
  br i1 %1142, label %1136, label %1256, !dbg !809, !llvm.loop !815

1143:                                             ; preds = %1097
  %1144 = icmp eq i32 %1071, 1, !dbg !816
  br i1 %1144, label %1145, label %1183, !dbg !817

1145:                                             ; preds = %1143
  %1146 = getelementptr inbounds i8, ptr %687, i64 -1, !dbg !818
  %1147 = load i8, ptr %1146, align 1, !dbg !819, !tbaa !364
  tail call void @llvm.dbg.value(metadata i8 %1147, metadata !820, metadata !DIExpression()), !dbg !826
  %1148 = zext i8 %1147 to i64, !dbg !828
  tail call void @llvm.dbg.value(metadata i64 %1148, metadata !825, metadata !DIExpression()), !dbg !826
  %1149 = shl nuw nsw i64 %1148, 8, !dbg !829
  %1150 = or disjoint i64 %1149, %1148, !dbg !830
  tail call void @llvm.dbg.value(metadata i64 %1150, metadata !825, metadata !DIExpression()), !dbg !826
  %1151 = shl nuw nsw i64 %1150, 16, !dbg !831
  %1152 = or disjoint i64 %1151, %1150, !dbg !832
  tail call void @llvm.dbg.value(metadata i64 %1152, metadata !825, metadata !DIExpression()), !dbg !826
  %1153 = shl nuw i64 %1152, 32, !dbg !833
  %1154 = or disjoint i64 %1153, %1152, !dbg !834
  tail call void @llvm.dbg.value(metadata i64 %1154, metadata !825, metadata !DIExpression()), !dbg !826
  tail call void @llvm.dbg.value(metadata i64 %1154, metadata !157, metadata !DIExpression()), !dbg !835
  %1155 = add i64 %1029, 8, !dbg !836
  %1156 = tail call i64 @llvm.umax.i64(i64 %1094, i64 %1155), !dbg !836
  %1157 = xor i64 %1029, -1, !dbg !836
  %1158 = add i64 %1156, %1157, !dbg !836
  %1159 = lshr i64 %1158, 3, !dbg !836
  %1160 = add nuw nsw i64 %1159, 1, !dbg !836
  %1161 = icmp ult i64 %1158, 24, !dbg !836
  br i1 %1161, label %1177, label %1162, !dbg !836

1162:                                             ; preds = %1145
  %1163 = and i64 %1160, 4611686018427387900, !dbg !836
  %1164 = shl i64 %1163, 3, !dbg !836
  %1165 = getelementptr i8, ptr %687, i64 %1164, !dbg !836
  %1166 = insertelement <2 x i64> poison, i64 %1154, i64 0, !dbg !836
  %1167 = shufflevector <2 x i64> %1166, <2 x i64> poison, <2 x i32> zeroinitializer, !dbg !836
  br label %1168, !dbg !836

1168:                                             ; preds = %1168, %1162
  %1169 = phi i64 [ 0, %1162 ], [ %1173, %1168 ]
  %1170 = shl i64 %1169, 3, !dbg !836
  %1171 = getelementptr i8, ptr %687, i64 %1170, !dbg !836
  %1172 = getelementptr i64, ptr %1171, i64 2, !dbg !837
  store <2 x i64> %1167, ptr %1171, align 1, !dbg !837, !tbaa !746
  store <2 x i64> %1167, ptr %1172, align 1, !dbg !837, !tbaa !746
  %1173 = add nuw i64 %1169, 4
  %1174 = icmp eq i64 %1173, %1163
  br i1 %1174, label %1175, label %1168, !llvm.loop !840

1175:                                             ; preds = %1168
  %1176 = icmp eq i64 %1160, %1163, !dbg !842
  br i1 %1176, label %1256, label %1177, !dbg !842

1177:                                             ; preds = %1145, %1175
  %1178 = phi ptr [ %687, %1145 ], [ %1165, %1175 ]
  br label %1179, !dbg !836

1179:                                             ; preds = %1177, %1179
  %1180 = phi ptr [ %1181, %1179 ], [ %1178, %1177 ], !dbg !778
  tail call void @llvm.dbg.value(metadata ptr %1180, metadata !155, metadata !DIExpression()), !dbg !778
  tail call void @llvm.dbg.value(metadata ptr poison, metadata !152, metadata !DIExpression()), !dbg !778
  tail call void @llvm.dbg.value(metadata i64 %1154, metadata !748, metadata !DIExpression()), !dbg !843
  tail call void @llvm.dbg.value(metadata ptr %1180, metadata !753, metadata !DIExpression()), !dbg !843
  store i64 %1154, ptr %1180, align 1, !dbg !837, !tbaa !746
  tail call void @llvm.dbg.value(metadata ptr poison, metadata !152, metadata !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value)), !dbg !778
  %1181 = getelementptr inbounds i8, ptr %1180, i64 8, !dbg !844
  tail call void @llvm.dbg.value(metadata ptr %1181, metadata !155, metadata !DIExpression()), !dbg !778
  %1182 = icmp ult ptr %1181, %1093, !dbg !845
  br i1 %1182, label %1179, label %1256, !dbg !842, !llvm.loop !846

1183:                                             ; preds = %1143
  %1184 = getelementptr inbounds i8, ptr %1083, i64 1, !dbg !847
  tail call void @llvm.dbg.value(metadata ptr %1184, metadata !152, metadata !DIExpression()), !dbg !778
  %1185 = load i8, ptr %1083, align 1, !dbg !849, !tbaa !364
  %1186 = getelementptr inbounds i8, ptr %687, i64 1, !dbg !850
  tail call void @llvm.dbg.value(metadata ptr %1186, metadata !155, metadata !DIExpression()), !dbg !778
  store i8 %1185, ptr %687, align 1, !dbg !851, !tbaa !364
  %1187 = getelementptr i8, ptr %1083, i64 2, !dbg !852
  tail call void @llvm.dbg.value(metadata ptr %1187, metadata !152, metadata !DIExpression()), !dbg !778
  %1188 = load i8, ptr %1184, align 1, !dbg !853, !tbaa !364
  %1189 = getelementptr i8, ptr %687, i64 2, !dbg !854
  tail call void @llvm.dbg.value(metadata ptr %1189, metadata !155, metadata !DIExpression()), !dbg !778
  store i8 %1188, ptr %1186, align 1, !dbg !855, !tbaa !364
  br label %1190, !dbg !856

1190:                                             ; preds = %1190, %1183
  %1191 = phi ptr [ %1187, %1183 ], [ %1193, %1190 ], !dbg !857
  %1192 = phi ptr [ %1189, %1183 ], [ %1195, %1190 ], !dbg !857
  tail call void @llvm.dbg.value(metadata ptr %1192, metadata !155, metadata !DIExpression()), !dbg !778
  tail call void @llvm.dbg.value(metadata ptr %1191, metadata !152, metadata !DIExpression()), !dbg !778
  %1193 = getelementptr inbounds i8, ptr %1191, i64 1, !dbg !858
  tail call void @llvm.dbg.value(metadata ptr %1193, metadata !152, metadata !DIExpression()), !dbg !778
  %1194 = load i8, ptr %1191, align 1, !dbg !860, !tbaa !364
  %1195 = getelementptr inbounds i8, ptr %1192, i64 1, !dbg !861
  tail call void @llvm.dbg.value(metadata ptr %1195, metadata !155, metadata !DIExpression()), !dbg !778
  store i8 %1194, ptr %1192, align 1, !dbg !862, !tbaa !364
  %1196 = icmp ult ptr %1195, %1093, !dbg !863
  br i1 %1196, label %1190, label %1256, !dbg !864, !llvm.loop !865

1197:                                             ; preds = %1092
  %1198 = getelementptr inbounds i8, ptr %1083, i64 1, !dbg !867
  tail call void @llvm.dbg.value(metadata ptr %1198, metadata !152, metadata !DIExpression()), !dbg !778
  %1199 = load i8, ptr %1083, align 1, !dbg !869, !tbaa !364
  %1200 = getelementptr inbounds i8, ptr %687, i64 1, !dbg !870
  tail call void @llvm.dbg.value(metadata ptr %1200, metadata !155, metadata !DIExpression()), !dbg !778
  store i8 %1199, ptr %687, align 1, !dbg !871, !tbaa !364
  %1201 = getelementptr i8, ptr %1083, i64 2, !dbg !872
  tail call void @llvm.dbg.value(metadata ptr %1201, metadata !152, metadata !DIExpression()), !dbg !778
  %1202 = load i8, ptr %1198, align 1, !dbg !873, !tbaa !364
  %1203 = getelementptr i8, ptr %687, i64 2, !dbg !874
  tail call void @llvm.dbg.value(metadata ptr %1203, metadata !155, metadata !DIExpression()), !dbg !778
  store i8 %1202, ptr %1200, align 1, !dbg !875, !tbaa !364
  %1204 = add i64 %1029, 3, !dbg !876
  %1205 = tail call i64 @llvm.umax.i64(i64 %1094, i64 %1204), !dbg !876
  %1206 = add i64 %1205, -2, !dbg !876
  %1207 = sub i64 %1206, %1029, !dbg !876
  %1208 = icmp ult i64 %1207, 8, !dbg !876
  %1209 = icmp ult i32 %1071, 32, !dbg !876
  %1210 = or i1 %1208, %1209, !dbg !876
  br i1 %1210, label %1246, label %1211, !dbg !876

1211:                                             ; preds = %1197
  %1212 = icmp ult i64 %1207, 32, !dbg !876
  br i1 %1212, label %1232, label %1213, !dbg !876

1213:                                             ; preds = %1211
  %1214 = and i64 %1207, -32, !dbg !876
  br label %1215, !dbg !876

1215:                                             ; preds = %1215, %1213
  %1216 = phi i64 [ 0, %1213 ], [ %1223, %1215 ]
  %1217 = getelementptr i8, ptr %1201, i64 %1216, !dbg !876
  %1218 = getelementptr i8, ptr %1203, i64 %1216, !dbg !876
  %1219 = getelementptr i8, ptr %1217, i64 16, !dbg !877
  %1220 = load <16 x i8>, ptr %1217, align 1, !dbg !877, !tbaa !364
  %1221 = load <16 x i8>, ptr %1219, align 1, !dbg !877, !tbaa !364
  %1222 = getelementptr i8, ptr %1218, i64 16, !dbg !879
  store <16 x i8> %1220, ptr %1218, align 1, !dbg !879, !tbaa !364
  store <16 x i8> %1221, ptr %1222, align 1, !dbg !879, !tbaa !364
  %1223 = add nuw i64 %1216, 32
  %1224 = icmp eq i64 %1223, %1214
  br i1 %1224, label %1225, label %1215, !llvm.loop !880

1225:                                             ; preds = %1215
  %1226 = icmp eq i64 %1207, %1214, !dbg !882
  br i1 %1226, label %1256, label %1227, !dbg !882

1227:                                             ; preds = %1225
  %1228 = getelementptr i8, ptr %1203, i64 %1214, !dbg !876
  %1229 = getelementptr i8, ptr %1201, i64 %1214, !dbg !876
  %1230 = and i64 %1207, 24, !dbg !876
  %1231 = icmp eq i64 %1230, 0, !dbg !876
  br i1 %1231, label %1246, label %1232, !dbg !876

1232:                                             ; preds = %1211, %1227
  %1233 = phi i64 [ %1214, %1227 ], [ 0, %1211 ]
  %1234 = and i64 %1207, -8, !dbg !876
  %1235 = getelementptr i8, ptr %1201, i64 %1234, !dbg !876
  %1236 = getelementptr i8, ptr %1203, i64 %1234, !dbg !876
  br label %1237, !dbg !876

1237:                                             ; preds = %1237, %1232
  %1238 = phi i64 [ %1233, %1232 ], [ %1242, %1237 ]
  %1239 = getelementptr i8, ptr %1201, i64 %1238, !dbg !876
  %1240 = getelementptr i8, ptr %1203, i64 %1238, !dbg !876
  %1241 = load <8 x i8>, ptr %1239, align 1, !dbg !877, !tbaa !364
  store <8 x i8> %1241, ptr %1240, align 1, !dbg !879, !tbaa !364
  %1242 = add nuw i64 %1238, 8
  %1243 = icmp eq i64 %1242, %1234
  br i1 %1243, label %1244, label %1237, !llvm.loop !883

1244:                                             ; preds = %1237
  %1245 = icmp eq i64 %1207, %1234, !dbg !882
  br i1 %1245, label %1256, label %1246, !dbg !882

1246:                                             ; preds = %1197, %1227, %1244
  %1247 = phi ptr [ %1201, %1197 ], [ %1229, %1227 ], [ %1235, %1244 ]
  %1248 = phi ptr [ %1203, %1197 ], [ %1228, %1227 ], [ %1236, %1244 ]
  br label %1249, !dbg !876

1249:                                             ; preds = %1246, %1249
  %1250 = phi ptr [ %1252, %1249 ], [ %1247, %1246 ], !dbg !884
  %1251 = phi ptr [ %1254, %1249 ], [ %1248, %1246 ], !dbg !884
  tail call void @llvm.dbg.value(metadata ptr %1251, metadata !155, metadata !DIExpression()), !dbg !778
  tail call void @llvm.dbg.value(metadata ptr %1250, metadata !152, metadata !DIExpression()), !dbg !778
  %1252 = getelementptr inbounds i8, ptr %1250, i64 1, !dbg !885
  tail call void @llvm.dbg.value(metadata ptr %1252, metadata !152, metadata !DIExpression()), !dbg !778
  %1253 = load i8, ptr %1250, align 1, !dbg !877, !tbaa !364
  %1254 = getelementptr inbounds i8, ptr %1251, i64 1, !dbg !886
  tail call void @llvm.dbg.value(metadata ptr %1254, metadata !155, metadata !DIExpression()), !dbg !778
  store i8 %1253, ptr %1251, align 1, !dbg !879, !tbaa !364
  %1255 = icmp ult ptr %1254, %1093, !dbg !887
  br i1 %1255, label %1249, label %1256, !dbg !882, !llvm.loop !888

1256:                                             ; preds = %1249, %1136, %1190, %1179, %1225, %1244, %1131, %1175, %1098, %1084
  %1257 = getelementptr inbounds i8, ptr %687, i64 %1027, !dbg !889
  tail call void @llvm.dbg.value(metadata ptr %1257, metadata !117, metadata !DIExpression()), !dbg !314
  br label %1258, !dbg !890

1258:                                             ; preds = %1256, %862
  %1259 = phi i64 [ %828, %862 ], [ %1013, %1256 ]
  %1260 = phi i32 [ %857, %862 ], [ %1070, %1256 ]
  %1261 = phi i64 [ %856, %862 ], [ %1068, %1256 ]
  %1262 = phi ptr [ %831, %862 ], [ %1016, %1256 ]
  %1263 = phi ptr [ %865, %862 ], [ %1257, %1256 ]
  br label %682, !dbg !314, !llvm.loop !891

1264:                                             ; preds = %1032, %666
  %1265 = phi i64 [ %163, %666 ], [ %1013, %1032 ], !dbg !318
  %1266 = phi i32 [ 0, %666 ], [ %1025, %1032 ], !dbg !314
  %1267 = phi i64 [ 0, %666 ], [ %1024, %1032 ], !dbg !314
  %1268 = phi ptr [ %667, %666 ], [ %1016, %1032 ], !dbg !314
  %1269 = phi ptr [ %668, %666 ], [ %687, %1032 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %1269, metadata !117, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %1268, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %1267, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 %1266, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %1265, metadata !125, metadata !DIExpression()), !dbg !314
  call void @llvm.dbg.label(metadata !163), !dbg !894
  %1270 = and i64 %165, 1, !dbg !895
  %1271 = icmp eq i64 %1270, 0, !dbg !895
  br i1 %1271, label %19, label %1272, !dbg !897

1272:                                             ; preds = %1264
  %1273 = icmp eq ptr %5, null, !dbg !898
  br i1 %1273, label %1277, label %1274, !dbg !900

1274:                                             ; preds = %1272
  %1275 = ptrtoint ptr %1269 to i64, !dbg !901
  %1276 = sub i64 %1275, %14, !dbg !901
  store i64 %1276, ptr %5, align 8, !dbg !903, !tbaa !904
  br label %1279, !dbg !905

1277:                                             ; preds = %1272
  %1278 = icmp eq ptr %1269, %7, !dbg !906
  br i1 %1278, label %1279, label %1280, !dbg !909

1279:                                             ; preds = %1277, %1274
  br label %1280, !dbg !910

1280:                                             ; preds = %1032, %389, %680, %670, %162, %662, %657, %650, %641, %558, %1053, %860, %1277, %1279
  %1281 = phi i32 [ 0, %1279 ], [ 2, %1277 ], [ 3, %860 ], [ 1, %1053 ], [ 1, %558 ], [ 3, %1032 ], [ 1, %389 ], [ 1, %680 ], [ 1, %670 ], [ 1, %162 ], [ 1, %662 ], [ 3, %657 ], [ 1, %650 ], [ 1, %641 ], !dbg !314
  ret i32 %1281, !dbg !911
}

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define internal noundef i32 @deflate_decompress_bmi2(ptr noalias nocapture noundef %0, ptr noalias noundef %1, i64 noundef %2, ptr noalias noundef %3, i64 noundef %4, ptr noundef writeonly %5) #6 !dbg !181 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !183, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !184, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %2, metadata !185, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %3, metadata !186, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %4, metadata !187, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %5, metadata !188, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %3, metadata !189, metadata !DIExpression()), !dbg !912
  %7 = getelementptr inbounds i8, ptr %3, i64 %4, !dbg !913
  tail call void @llvm.dbg.value(metadata ptr %7, metadata !190, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !191, metadata !DIExpression()), !dbg !912
  %8 = getelementptr inbounds i8, ptr %1, i64 %2, !dbg !914
  tail call void @llvm.dbg.value(metadata ptr %8, metadata !192, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 0, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i32 0, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 0, metadata !195, metadata !DIExpression()), !dbg !912
  %9 = ptrtoint ptr %8 to i64
  %10 = ptrtoint ptr %7 to i64
  %11 = getelementptr inbounds %struct.anon, ptr %0, i64 0, i32 1
  %12 = getelementptr inbounds %struct.deflate_decompressor, ptr %0, i64 0, i32 2
  %13 = getelementptr inbounds %struct.deflate_decompressor, ptr %0, i64 0, i32 1
  %14 = ptrtoint ptr %3 to i64
  %15 = getelementptr i8, ptr %0, i64 144, !dbg !915
  %16 = getelementptr i8, ptr %0, i64 256, !dbg !915
  %17 = getelementptr i8, ptr %0, i64 280, !dbg !915
  %18 = getelementptr i8, ptr %0, i64 288, !dbg !915
  br label %19, !dbg !915

19:                                               ; preds = %1264, %6
  %20 = phi i64 [ 0, %6 ], [ %1265, %1264 ], !dbg !916
  %21 = phi i32 [ 0, %6 ], [ %1266, %1264 ], !dbg !912
  %22 = phi i64 [ 0, %6 ], [ %1267, %1264 ], !dbg !912
  %23 = phi ptr [ %1, %6 ], [ %1268, %1264 ], !dbg !917
  %24 = phi ptr [ %3, %6 ], [ %1269, %1264 ], !dbg !918
  tail call void @llvm.dbg.value(metadata ptr %24, metadata !189, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %23, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %22, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i32 %21, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %20, metadata !195, metadata !DIExpression()), !dbg !912
  call void @llvm.dbg.label(metadata !205), !dbg !919
  %25 = icmp ugt i32 %21, 16, !dbg !920
  br i1 %25, label %162, label %26, !dbg !922

26:                                               ; preds = %19
  %27 = ptrtoint ptr %23 to i64, !dbg !923
  %28 = sub i64 %9, %27, !dbg !923
  %29 = icmp ugt i64 %28, 7, !dbg !923
  br i1 %29, label %33, label %30, !dbg !926, !prof !329

30:                                               ; preds = %26
  %31 = zext nneg i32 %21 to i64, !dbg !923
  tail call void @llvm.dbg.value(metadata ptr %23, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %22, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i32 %21, metadata !194, metadata !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %20, metadata !195, metadata !DIExpression()), !dbg !912
  %32 = icmp eq ptr %23, %8, !dbg !927
  br i1 %32, label %50, label %44, !dbg !930, !prof !334

33:                                               ; preds = %26
  call void @llvm.dbg.value(metadata ptr %23, metadata !335, metadata !DIExpression()), !dbg !931
  call void @llvm.dbg.value(metadata ptr %23, metadata !343, metadata !DIExpression()), !dbg !934
  tail call void @llvm.dbg.value(metadata ptr %23, metadata !351, metadata !DIExpression()), !dbg !936
  %34 = load i64, ptr %23, align 1, !dbg !938, !tbaa !360
  %35 = zext nneg i32 %21 to i64, !dbg !939
  %36 = shl i64 %34, %35, !dbg !939
  %37 = or i64 %36, %22, !dbg !939
  tail call void @llvm.dbg.value(metadata i64 %37, metadata !193, metadata !DIExpression()), !dbg !912
  %38 = sub nuw nsw i64 64, %35, !dbg !939
  %39 = lshr i64 %38, 3, !dbg !939
  %40 = getelementptr inbounds i8, ptr %23, i64 %39, !dbg !939
  tail call void @llvm.dbg.value(metadata ptr %40, metadata !191, metadata !DIExpression()), !dbg !912
  %41 = trunc i64 %38 to i32, !dbg !939
  %42 = and i32 %41, 120, !dbg !939
  %43 = add nuw nsw i32 %42, %21, !dbg !939
  tail call void @llvm.dbg.value(metadata i32 %43, metadata !194, metadata !DIExpression()), !dbg !912
  br label %162, !dbg !939

44:                                               ; preds = %30
  %45 = getelementptr inbounds i8, ptr %23, i64 1, !dbg !927
  tail call void @llvm.dbg.value(metadata ptr %45, metadata !191, metadata !DIExpression()), !dbg !912
  %46 = load i8, ptr %23, align 1, !dbg !927, !tbaa !364
  %47 = zext i8 %46 to i64, !dbg !927
  %48 = shl nuw nsw i64 %47, %31, !dbg !927
  %49 = or i64 %48, %22, !dbg !927
  tail call void @llvm.dbg.value(metadata i64 %49, metadata !193, metadata !DIExpression()), !dbg !912
  br label %52, !dbg !927

50:                                               ; preds = %30
  %51 = add i64 %20, 1, !dbg !927
  tail call void @llvm.dbg.value(metadata i64 %51, metadata !195, metadata !DIExpression()), !dbg !912
  br label %52

52:                                               ; preds = %50, %44
  %53 = phi i64 [ %20, %44 ], [ %51, %50 ], !dbg !912
  %54 = phi i64 [ %49, %44 ], [ %22, %50 ], !dbg !912
  %55 = phi ptr [ %45, %44 ], [ %8, %50 ], !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %55, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %54, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %53, metadata !195, metadata !DIExpression()), !dbg !912
  %56 = add nuw nsw i64 %31, 8, !dbg !930
  tail call void @llvm.dbg.value(metadata i64 %56, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %55, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %54, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %56, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %53, metadata !195, metadata !DIExpression()), !dbg !912
  %57 = icmp eq ptr %55, %8, !dbg !927
  br i1 %57, label %64, label %58, !dbg !930, !prof !334

58:                                               ; preds = %52
  %59 = getelementptr inbounds i8, ptr %55, i64 1, !dbg !927
  tail call void @llvm.dbg.value(metadata ptr %59, metadata !191, metadata !DIExpression()), !dbg !912
  %60 = load i8, ptr %55, align 1, !dbg !927, !tbaa !364
  %61 = zext i8 %60 to i64, !dbg !927
  %62 = shl nuw i64 %61, %56, !dbg !927
  %63 = or i64 %62, %54, !dbg !927
  tail call void @llvm.dbg.value(metadata i64 %63, metadata !193, metadata !DIExpression()), !dbg !912
  br label %66, !dbg !927

64:                                               ; preds = %52
  %65 = add i64 %53, 1, !dbg !927
  tail call void @llvm.dbg.value(metadata i64 %65, metadata !195, metadata !DIExpression()), !dbg !912
  br label %66

66:                                               ; preds = %64, %58
  %67 = phi i64 [ %53, %58 ], [ %65, %64 ], !dbg !912
  %68 = phi i64 [ %63, %58 ], [ %54, %64 ], !dbg !912
  %69 = phi ptr [ %59, %58 ], [ %8, %64 ], !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %69, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %68, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %67, metadata !195, metadata !DIExpression()), !dbg !912
  %70 = add nuw nsw i64 %31, 16, !dbg !930
  tail call void @llvm.dbg.value(metadata i64 %70, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %69, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %68, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %70, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %67, metadata !195, metadata !DIExpression()), !dbg !912
  %71 = icmp eq ptr %69, %8, !dbg !927
  br i1 %71, label %78, label %72, !dbg !930, !prof !334

72:                                               ; preds = %66
  %73 = getelementptr inbounds i8, ptr %69, i64 1, !dbg !927
  tail call void @llvm.dbg.value(metadata ptr %73, metadata !191, metadata !DIExpression()), !dbg !912
  %74 = load i8, ptr %69, align 1, !dbg !927, !tbaa !364
  %75 = zext i8 %74 to i64, !dbg !927
  %76 = shl nuw i64 %75, %70, !dbg !927
  %77 = or i64 %76, %68, !dbg !927
  tail call void @llvm.dbg.value(metadata i64 %77, metadata !193, metadata !DIExpression()), !dbg !912
  br label %80, !dbg !927

78:                                               ; preds = %66
  %79 = add i64 %67, 1, !dbg !927
  tail call void @llvm.dbg.value(metadata i64 %79, metadata !195, metadata !DIExpression()), !dbg !912
  br label %80

80:                                               ; preds = %78, %72
  %81 = phi i64 [ %67, %72 ], [ %79, %78 ], !dbg !912
  %82 = phi i64 [ %77, %72 ], [ %68, %78 ], !dbg !912
  %83 = phi ptr [ %73, %72 ], [ %8, %78 ], !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %83, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %82, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %81, metadata !195, metadata !DIExpression()), !dbg !912
  %84 = add nuw nsw i64 %31, 24, !dbg !930
  tail call void @llvm.dbg.value(metadata i64 %84, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %83, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %82, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %84, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %81, metadata !195, metadata !DIExpression()), !dbg !912
  %85 = icmp eq ptr %83, %8, !dbg !927
  br i1 %85, label %92, label %86, !dbg !930, !prof !334

86:                                               ; preds = %80
  %87 = getelementptr inbounds i8, ptr %83, i64 1, !dbg !927
  tail call void @llvm.dbg.value(metadata ptr %87, metadata !191, metadata !DIExpression()), !dbg !912
  %88 = load i8, ptr %83, align 1, !dbg !927, !tbaa !364
  %89 = zext i8 %88 to i64, !dbg !927
  %90 = shl nuw i64 %89, %84, !dbg !927
  %91 = or i64 %90, %82, !dbg !927
  tail call void @llvm.dbg.value(metadata i64 %91, metadata !193, metadata !DIExpression()), !dbg !912
  br label %94, !dbg !927

92:                                               ; preds = %80
  %93 = add i64 %81, 1, !dbg !927
  tail call void @llvm.dbg.value(metadata i64 %93, metadata !195, metadata !DIExpression()), !dbg !912
  br label %94

94:                                               ; preds = %92, %86
  %95 = phi i64 [ %81, %86 ], [ %93, %92 ], !dbg !912
  %96 = phi i64 [ %91, %86 ], [ %82, %92 ], !dbg !912
  %97 = phi ptr [ %87, %86 ], [ %8, %92 ], !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %97, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %96, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %95, metadata !195, metadata !DIExpression()), !dbg !912
  %98 = or disjoint i64 %31, 32, !dbg !930
  tail call void @llvm.dbg.value(metadata i64 %98, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %97, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %96, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %98, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %95, metadata !195, metadata !DIExpression()), !dbg !912
  %99 = icmp eq ptr %97, %8, !dbg !927
  br i1 %99, label %106, label %100, !dbg !930, !prof !334

100:                                              ; preds = %94
  %101 = getelementptr inbounds i8, ptr %97, i64 1, !dbg !927
  tail call void @llvm.dbg.value(metadata ptr %101, metadata !191, metadata !DIExpression()), !dbg !912
  %102 = load i8, ptr %97, align 1, !dbg !927, !tbaa !364
  %103 = zext i8 %102 to i64, !dbg !927
  %104 = shl nuw i64 %103, %98, !dbg !927
  %105 = or i64 %104, %96, !dbg !927
  tail call void @llvm.dbg.value(metadata i64 %105, metadata !193, metadata !DIExpression()), !dbg !912
  br label %108, !dbg !927

106:                                              ; preds = %94
  %107 = add i64 %95, 1, !dbg !927
  tail call void @llvm.dbg.value(metadata i64 %107, metadata !195, metadata !DIExpression()), !dbg !912
  br label %108

108:                                              ; preds = %106, %100
  %109 = phi i64 [ %95, %100 ], [ %107, %106 ], !dbg !912
  %110 = phi i64 [ %105, %100 ], [ %96, %106 ], !dbg !912
  %111 = phi ptr [ %101, %100 ], [ %8, %106 ], !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %111, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %110, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %109, metadata !195, metadata !DIExpression()), !dbg !912
  %112 = add nuw nsw i64 %31, 40, !dbg !930
  tail call void @llvm.dbg.value(metadata i64 %112, metadata !194, metadata !DIExpression()), !dbg !912
  %113 = icmp ult i64 %98, 49, !dbg !923
  br i1 %113, label %114, label %156, !dbg !930, !llvm.loop !940

114:                                              ; preds = %108
  tail call void @llvm.dbg.value(metadata ptr %111, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %110, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %112, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %109, metadata !195, metadata !DIExpression()), !dbg !912
  %115 = icmp eq ptr %111, %8, !dbg !927
  br i1 %115, label %122, label %116, !dbg !930, !prof !334

116:                                              ; preds = %114
  %117 = getelementptr inbounds i8, ptr %111, i64 1, !dbg !927
  tail call void @llvm.dbg.value(metadata ptr %117, metadata !191, metadata !DIExpression()), !dbg !912
  %118 = load i8, ptr %111, align 1, !dbg !927, !tbaa !364
  %119 = zext i8 %118 to i64, !dbg !927
  %120 = shl nuw i64 %119, %112, !dbg !927
  %121 = or i64 %120, %110, !dbg !927
  tail call void @llvm.dbg.value(metadata i64 %121, metadata !193, metadata !DIExpression()), !dbg !912
  br label %124, !dbg !927

122:                                              ; preds = %114
  %123 = add i64 %109, 1, !dbg !927
  tail call void @llvm.dbg.value(metadata i64 %123, metadata !195, metadata !DIExpression()), !dbg !912
  br label %124

124:                                              ; preds = %122, %116
  %125 = phi i64 [ %109, %116 ], [ %123, %122 ], !dbg !912
  %126 = phi i64 [ %121, %116 ], [ %110, %122 ], !dbg !912
  %127 = phi ptr [ %117, %116 ], [ %8, %122 ], !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %127, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %126, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %125, metadata !195, metadata !DIExpression()), !dbg !912
  %128 = add nuw nsw i64 %31, 48, !dbg !930
  tail call void @llvm.dbg.value(metadata i64 %128, metadata !194, metadata !DIExpression()), !dbg !912
  %129 = icmp ult i32 %21, 9, !dbg !923
  br i1 %129, label %130, label %156, !dbg !930, !llvm.loop !940

130:                                              ; preds = %124
  tail call void @llvm.dbg.value(metadata ptr %127, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %126, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %128, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %125, metadata !195, metadata !DIExpression()), !dbg !912
  %131 = icmp eq ptr %127, %8, !dbg !927
  br i1 %131, label %138, label %132, !dbg !930, !prof !334

132:                                              ; preds = %130
  %133 = getelementptr inbounds i8, ptr %127, i64 1, !dbg !927
  tail call void @llvm.dbg.value(metadata ptr %133, metadata !191, metadata !DIExpression()), !dbg !912
  %134 = load i8, ptr %127, align 1, !dbg !927, !tbaa !364
  %135 = zext i8 %134 to i64, !dbg !927
  %136 = shl nuw i64 %135, %128, !dbg !927
  %137 = or i64 %136, %126, !dbg !927
  tail call void @llvm.dbg.value(metadata i64 %137, metadata !193, metadata !DIExpression()), !dbg !912
  br label %140, !dbg !927

138:                                              ; preds = %130
  %139 = add i64 %125, 1, !dbg !927
  tail call void @llvm.dbg.value(metadata i64 %139, metadata !195, metadata !DIExpression()), !dbg !912
  br label %140

140:                                              ; preds = %138, %132
  %141 = phi i64 [ %125, %132 ], [ %139, %138 ], !dbg !912
  %142 = phi i64 [ %137, %132 ], [ %126, %138 ], !dbg !912
  %143 = phi ptr [ %133, %132 ], [ %8, %138 ], !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %143, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %142, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %141, metadata !195, metadata !DIExpression()), !dbg !912
  %144 = add nuw nsw i64 %31, 56, !dbg !930
  tail call void @llvm.dbg.value(metadata i64 %144, metadata !194, metadata !DIExpression()), !dbg !912
  %145 = icmp eq i32 %21, 0, !dbg !923
  br i1 %145, label %146, label %156, !dbg !930, !llvm.loop !940

146:                                              ; preds = %140
  tail call void @llvm.dbg.value(metadata ptr %143, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %142, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %144, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %141, metadata !195, metadata !DIExpression()), !dbg !912
  %147 = icmp eq ptr %143, %8, !dbg !927
  br i1 %147, label %154, label %148, !dbg !930, !prof !334

148:                                              ; preds = %146
  %149 = getelementptr inbounds i8, ptr %143, i64 1, !dbg !927
  tail call void @llvm.dbg.value(metadata ptr %149, metadata !191, metadata !DIExpression()), !dbg !912
  %150 = load i8, ptr %143, align 1, !dbg !927, !tbaa !364
  %151 = zext i8 %150 to i64, !dbg !927
  %152 = shl nuw i64 %151, %144, !dbg !927
  %153 = or i64 %152, %142, !dbg !927
  tail call void @llvm.dbg.value(metadata i64 %153, metadata !193, metadata !DIExpression()), !dbg !912
  br label %156, !dbg !927

154:                                              ; preds = %146
  %155 = add i64 %141, 1, !dbg !927
  tail call void @llvm.dbg.value(metadata i64 %155, metadata !195, metadata !DIExpression()), !dbg !912
  br label %156

156:                                              ; preds = %148, %154, %140, %124, %108
  %157 = phi i64 [ %109, %108 ], [ %125, %124 ], [ %141, %140 ], [ %141, %148 ], [ %155, %154 ], !dbg !912
  %158 = phi i64 [ %110, %108 ], [ %126, %124 ], [ %142, %140 ], [ %153, %148 ], [ %142, %154 ], !dbg !912
  %159 = phi ptr [ %111, %108 ], [ %127, %124 ], [ %143, %140 ], [ %149, %148 ], [ %8, %154 ], !dbg !912
  %160 = phi i64 [ %112, %108 ], [ %128, %124 ], [ %144, %140 ], [ 64, %154 ], [ 64, %148 ], !dbg !930
  %161 = trunc i64 %160 to i32, !dbg !941
  br label %162, !dbg !941

162:                                              ; preds = %156, %33, %19
  %163 = phi i64 [ %20, %19 ], [ %20, %33 ], [ %157, %156 ], !dbg !916
  %164 = phi i32 [ %21, %19 ], [ %43, %33 ], [ %161, %156 ], !dbg !912
  %165 = phi i64 [ %22, %19 ], [ %37, %33 ], [ %158, %156 ], !dbg !912
  %166 = phi ptr [ %23, %19 ], [ %40, %33 ], [ %159, %156 ], !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %166, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %163, metadata !195, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %165, metadata !204, metadata !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value)), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %165, metadata !193, metadata !DIExpression(DW_OP_constu, 1, DW_OP_shr, DW_OP_stack_value)), !dbg !912
  tail call void @llvm.dbg.value(metadata i32 %164, metadata !194, metadata !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value)), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %165, metadata !197, metadata !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value)), !dbg !912
  %167 = trunc i64 %165 to i32, !dbg !941
  %168 = lshr i32 %167, 1, !dbg !941
  %169 = and i32 %168, 3, !dbg !941
  tail call void @llvm.dbg.value(metadata i32 %168, metadata !204, metadata !DIExpression(DW_OP_constu, 3, DW_OP_and, DW_OP_stack_value)), !dbg !912
  %170 = lshr i64 %165, 3, !dbg !941
  tail call void @llvm.dbg.value(metadata i64 %170, metadata !193, metadata !DIExpression()), !dbg !912
  %171 = add i32 %164, -3, !dbg !941
  tail call void @llvm.dbg.value(metadata i32 %171, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i32 %168, metadata !198, metadata !DIExpression(DW_OP_constu, 3, DW_OP_and, DW_OP_stack_value)), !dbg !912
  switch i32 %169, label %1280 [
    i32 2, label %172
    i32 0, label %641
    i32 1, label %669
  ], !dbg !942, !prof !368

172:                                              ; preds = %162
  %173 = trunc i64 %170 to i32, !dbg !943
  %174 = and i32 %173, 31, !dbg !943
  tail call void @llvm.dbg.value(metadata i32 %174, metadata !204, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %165, metadata !193, metadata !DIExpression(DW_OP_constu, 8, DW_OP_shr, DW_OP_stack_value)), !dbg !912
  tail call void @llvm.dbg.value(metadata i32 %164, metadata !194, metadata !DIExpression(DW_OP_constu, 8, DW_OP_minus, DW_OP_stack_value)), !dbg !912
  %175 = add nuw nsw i32 %174, 257, !dbg !944
  tail call void @llvm.dbg.value(metadata i32 %175, metadata !201, metadata !DIExpression()), !dbg !912
  %176 = lshr i32 %167, 8, !dbg !945
  %177 = and i32 %176, 31, !dbg !945
  tail call void @llvm.dbg.value(metadata i32 %177, metadata !204, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %165, metadata !193, metadata !DIExpression(DW_OP_constu, 13, DW_OP_shr, DW_OP_stack_value)), !dbg !912
  tail call void @llvm.dbg.value(metadata i32 %164, metadata !194, metadata !DIExpression(DW_OP_constu, 13, DW_OP_minus, DW_OP_stack_value)), !dbg !912
  %178 = add nuw nsw i32 %177, 1, !dbg !946
  tail call void @llvm.dbg.value(metadata i32 %178, metadata !202, metadata !DIExpression()), !dbg !912
  %179 = lshr i32 %167, 13, !dbg !947
  %180 = and i32 %179, 15, !dbg !947
  tail call void @llvm.dbg.value(metadata i32 %179, metadata !204, metadata !DIExpression(DW_OP_constu, 15, DW_OP_and, DW_OP_stack_value)), !dbg !912
  %181 = lshr i64 %165, 17, !dbg !947
  tail call void @llvm.dbg.value(metadata i64 %181, metadata !193, metadata !DIExpression()), !dbg !912
  %182 = add i32 %164, -17, !dbg !947
  tail call void @llvm.dbg.value(metadata i32 %182, metadata !194, metadata !DIExpression()), !dbg !912
  %183 = add nuw nsw i32 %180, 4, !dbg !948
  tail call void @llvm.dbg.value(metadata i32 %180, metadata !206, metadata !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value)), !dbg !949
  %184 = icmp ugt i32 %182, 56, !dbg !950
  br i1 %184, label %329, label %185, !dbg !954

185:                                              ; preds = %172
  %186 = ptrtoint ptr %166 to i64, !dbg !955
  %187 = sub i64 %9, %186, !dbg !955
  %188 = icmp ugt i64 %187, 7, !dbg !955
  br i1 %188, label %192, label %189, !dbg !958, !prof !329

189:                                              ; preds = %185
  %190 = zext nneg i32 %182 to i64, !dbg !955
  tail call void @llvm.dbg.value(metadata ptr %166, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %181, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i32 %182, metadata !194, metadata !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %163, metadata !195, metadata !DIExpression()), !dbg !912
  %191 = icmp eq ptr %166, %8, !dbg !959
  br i1 %191, label %209, label %203, !dbg !962, !prof !334

192:                                              ; preds = %185
  call void @llvm.dbg.value(metadata ptr %166, metadata !335, metadata !DIExpression()), !dbg !963
  call void @llvm.dbg.value(metadata ptr %166, metadata !343, metadata !DIExpression()), !dbg !966
  tail call void @llvm.dbg.value(metadata ptr %166, metadata !351, metadata !DIExpression()), !dbg !968
  %193 = load i64, ptr %166, align 1, !dbg !970, !tbaa !360
  %194 = zext nneg i32 %182 to i64, !dbg !971
  %195 = shl i64 %193, %194, !dbg !971
  %196 = or i64 %195, %181, !dbg !971
  tail call void @llvm.dbg.value(metadata i64 %196, metadata !193, metadata !DIExpression()), !dbg !912
  %197 = sub nuw nsw i64 64, %194, !dbg !971
  %198 = lshr i64 %197, 3, !dbg !971
  %199 = getelementptr inbounds i8, ptr %166, i64 %198, !dbg !971
  tail call void @llvm.dbg.value(metadata ptr %199, metadata !191, metadata !DIExpression()), !dbg !912
  %200 = trunc i64 %197 to i32, !dbg !971
  %201 = and i32 %200, 120, !dbg !971
  %202 = add nuw nsw i32 %201, %182, !dbg !971
  tail call void @llvm.dbg.value(metadata i32 %202, metadata !194, metadata !DIExpression()), !dbg !912
  br label %329, !dbg !971

203:                                              ; preds = %189
  %204 = getelementptr inbounds i8, ptr %166, i64 1, !dbg !959
  tail call void @llvm.dbg.value(metadata ptr %204, metadata !191, metadata !DIExpression()), !dbg !912
  %205 = load i8, ptr %166, align 1, !dbg !959, !tbaa !364
  %206 = zext i8 %205 to i64, !dbg !959
  %207 = shl nuw i64 %206, %190, !dbg !959
  %208 = or i64 %207, %181, !dbg !959
  tail call void @llvm.dbg.value(metadata i64 %208, metadata !193, metadata !DIExpression()), !dbg !912
  br label %211, !dbg !959

209:                                              ; preds = %189
  %210 = add i64 %163, 1, !dbg !959
  tail call void @llvm.dbg.value(metadata i64 %210, metadata !195, metadata !DIExpression()), !dbg !912
  br label %211

211:                                              ; preds = %209, %203
  %212 = phi i64 [ %163, %203 ], [ %210, %209 ], !dbg !912
  %213 = phi i64 [ %208, %203 ], [ %181, %209 ], !dbg !949
  %214 = phi ptr [ %204, %203 ], [ %8, %209 ], !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %214, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %213, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %212, metadata !195, metadata !DIExpression()), !dbg !912
  %215 = add nuw nsw i64 %190, 8, !dbg !962
  tail call void @llvm.dbg.value(metadata i64 %215, metadata !194, metadata !DIExpression()), !dbg !912
  %216 = icmp ult i32 %182, 49, !dbg !955
  br i1 %216, label %217, label %323, !dbg !962, !llvm.loop !972

217:                                              ; preds = %211
  tail call void @llvm.dbg.value(metadata ptr %214, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %213, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %215, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %212, metadata !195, metadata !DIExpression()), !dbg !912
  %218 = icmp eq ptr %214, %8, !dbg !959
  br i1 %218, label %225, label %219, !dbg !962, !prof !334

219:                                              ; preds = %217
  %220 = getelementptr inbounds i8, ptr %214, i64 1, !dbg !959
  tail call void @llvm.dbg.value(metadata ptr %220, metadata !191, metadata !DIExpression()), !dbg !912
  %221 = load i8, ptr %214, align 1, !dbg !959, !tbaa !364
  %222 = zext i8 %221 to i64, !dbg !959
  %223 = shl nuw i64 %222, %215, !dbg !959
  %224 = or i64 %223, %213, !dbg !959
  tail call void @llvm.dbg.value(metadata i64 %224, metadata !193, metadata !DIExpression()), !dbg !912
  br label %227, !dbg !959

225:                                              ; preds = %217
  %226 = add i64 %212, 1, !dbg !959
  tail call void @llvm.dbg.value(metadata i64 %226, metadata !195, metadata !DIExpression()), !dbg !912
  br label %227

227:                                              ; preds = %225, %219
  %228 = phi i64 [ %212, %219 ], [ %226, %225 ], !dbg !912
  %229 = phi i64 [ %224, %219 ], [ %213, %225 ], !dbg !949
  %230 = phi ptr [ %220, %219 ], [ %8, %225 ], !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %230, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %229, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %228, metadata !195, metadata !DIExpression()), !dbg !912
  %231 = add nuw nsw i64 %190, 16, !dbg !962
  tail call void @llvm.dbg.value(metadata i64 %231, metadata !194, metadata !DIExpression()), !dbg !912
  %232 = icmp ult i32 %182, 41, !dbg !955
  br i1 %232, label %233, label %323, !dbg !962, !llvm.loop !972

233:                                              ; preds = %227
  tail call void @llvm.dbg.value(metadata ptr %230, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %229, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %231, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %228, metadata !195, metadata !DIExpression()), !dbg !912
  %234 = icmp eq ptr %230, %8, !dbg !959
  br i1 %234, label %241, label %235, !dbg !962, !prof !334

235:                                              ; preds = %233
  %236 = getelementptr inbounds i8, ptr %230, i64 1, !dbg !959
  tail call void @llvm.dbg.value(metadata ptr %236, metadata !191, metadata !DIExpression()), !dbg !912
  %237 = load i8, ptr %230, align 1, !dbg !959, !tbaa !364
  %238 = zext i8 %237 to i64, !dbg !959
  %239 = shl nuw i64 %238, %231, !dbg !959
  %240 = or i64 %239, %229, !dbg !959
  tail call void @llvm.dbg.value(metadata i64 %240, metadata !193, metadata !DIExpression()), !dbg !912
  br label %243, !dbg !959

241:                                              ; preds = %233
  %242 = add i64 %228, 1, !dbg !959
  tail call void @llvm.dbg.value(metadata i64 %242, metadata !195, metadata !DIExpression()), !dbg !912
  br label %243

243:                                              ; preds = %241, %235
  %244 = phi i64 [ %228, %235 ], [ %242, %241 ], !dbg !912
  %245 = phi i64 [ %240, %235 ], [ %229, %241 ], !dbg !949
  %246 = phi ptr [ %236, %235 ], [ %8, %241 ], !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %246, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %245, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %244, metadata !195, metadata !DIExpression()), !dbg !912
  %247 = add nuw nsw i64 %190, 24, !dbg !962
  tail call void @llvm.dbg.value(metadata i64 %247, metadata !194, metadata !DIExpression()), !dbg !912
  %248 = icmp ult i32 %182, 33, !dbg !955
  br i1 %248, label %249, label %323, !dbg !962, !llvm.loop !972

249:                                              ; preds = %243
  tail call void @llvm.dbg.value(metadata ptr %246, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %245, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %247, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %244, metadata !195, metadata !DIExpression()), !dbg !912
  %250 = icmp eq ptr %246, %8, !dbg !959
  br i1 %250, label %257, label %251, !dbg !962, !prof !334

251:                                              ; preds = %249
  %252 = getelementptr inbounds i8, ptr %246, i64 1, !dbg !959
  tail call void @llvm.dbg.value(metadata ptr %252, metadata !191, metadata !DIExpression()), !dbg !912
  %253 = load i8, ptr %246, align 1, !dbg !959, !tbaa !364
  %254 = zext i8 %253 to i64, !dbg !959
  %255 = shl nuw i64 %254, %247, !dbg !959
  %256 = or i64 %255, %245, !dbg !959
  tail call void @llvm.dbg.value(metadata i64 %256, metadata !193, metadata !DIExpression()), !dbg !912
  br label %259, !dbg !959

257:                                              ; preds = %249
  %258 = add i64 %244, 1, !dbg !959
  tail call void @llvm.dbg.value(metadata i64 %258, metadata !195, metadata !DIExpression()), !dbg !912
  br label %259

259:                                              ; preds = %257, %251
  %260 = phi i64 [ %244, %251 ], [ %258, %257 ], !dbg !912
  %261 = phi i64 [ %256, %251 ], [ %245, %257 ], !dbg !949
  %262 = phi ptr [ %252, %251 ], [ %8, %257 ], !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %262, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %261, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %260, metadata !195, metadata !DIExpression()), !dbg !912
  %263 = add nuw nsw i64 %190, 32, !dbg !962
  tail call void @llvm.dbg.value(metadata i64 %263, metadata !194, metadata !DIExpression()), !dbg !912
  %264 = icmp ult i32 %182, 25, !dbg !955
  br i1 %264, label %265, label %323, !dbg !962, !llvm.loop !972

265:                                              ; preds = %259
  tail call void @llvm.dbg.value(metadata ptr %262, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %261, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %263, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %260, metadata !195, metadata !DIExpression()), !dbg !912
  %266 = icmp eq ptr %262, %8, !dbg !959
  br i1 %266, label %273, label %267, !dbg !962, !prof !334

267:                                              ; preds = %265
  %268 = getelementptr inbounds i8, ptr %262, i64 1, !dbg !959
  tail call void @llvm.dbg.value(metadata ptr %268, metadata !191, metadata !DIExpression()), !dbg !912
  %269 = load i8, ptr %262, align 1, !dbg !959, !tbaa !364
  %270 = zext i8 %269 to i64, !dbg !959
  %271 = shl nuw i64 %270, %263, !dbg !959
  %272 = or i64 %271, %261, !dbg !959
  tail call void @llvm.dbg.value(metadata i64 %272, metadata !193, metadata !DIExpression()), !dbg !912
  br label %275, !dbg !959

273:                                              ; preds = %265
  %274 = add i64 %260, 1, !dbg !959
  tail call void @llvm.dbg.value(metadata i64 %274, metadata !195, metadata !DIExpression()), !dbg !912
  br label %275

275:                                              ; preds = %273, %267
  %276 = phi i64 [ %260, %267 ], [ %274, %273 ], !dbg !912
  %277 = phi i64 [ %272, %267 ], [ %261, %273 ], !dbg !949
  %278 = phi ptr [ %268, %267 ], [ %8, %273 ], !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %278, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %277, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %276, metadata !195, metadata !DIExpression()), !dbg !912
  %279 = add nuw nsw i64 %190, 40, !dbg !962
  tail call void @llvm.dbg.value(metadata i64 %279, metadata !194, metadata !DIExpression()), !dbg !912
  %280 = icmp ult i32 %182, 17, !dbg !955
  br i1 %280, label %281, label %323, !dbg !962, !llvm.loop !972

281:                                              ; preds = %275
  tail call void @llvm.dbg.value(metadata ptr %278, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %277, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %279, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %276, metadata !195, metadata !DIExpression()), !dbg !912
  %282 = icmp eq ptr %278, %8, !dbg !959
  br i1 %282, label %289, label %283, !dbg !962, !prof !334

283:                                              ; preds = %281
  %284 = getelementptr inbounds i8, ptr %278, i64 1, !dbg !959
  tail call void @llvm.dbg.value(metadata ptr %284, metadata !191, metadata !DIExpression()), !dbg !912
  %285 = load i8, ptr %278, align 1, !dbg !959, !tbaa !364
  %286 = zext i8 %285 to i64, !dbg !959
  %287 = shl nuw i64 %286, %279, !dbg !959
  %288 = or i64 %287, %277, !dbg !959
  tail call void @llvm.dbg.value(metadata i64 %288, metadata !193, metadata !DIExpression()), !dbg !912
  br label %291, !dbg !959

289:                                              ; preds = %281
  %290 = add i64 %276, 1, !dbg !959
  tail call void @llvm.dbg.value(metadata i64 %290, metadata !195, metadata !DIExpression()), !dbg !912
  br label %291

291:                                              ; preds = %289, %283
  %292 = phi i64 [ %276, %283 ], [ %290, %289 ], !dbg !912
  %293 = phi i64 [ %288, %283 ], [ %277, %289 ], !dbg !949
  %294 = phi ptr [ %284, %283 ], [ %8, %289 ], !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %294, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %293, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %292, metadata !195, metadata !DIExpression()), !dbg !912
  %295 = add nuw nsw i64 %190, 48, !dbg !962
  tail call void @llvm.dbg.value(metadata i64 %295, metadata !194, metadata !DIExpression()), !dbg !912
  %296 = icmp ult i32 %182, 9, !dbg !955
  br i1 %296, label %297, label %323, !dbg !962, !llvm.loop !972

297:                                              ; preds = %291
  tail call void @llvm.dbg.value(metadata ptr %294, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %293, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %295, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %292, metadata !195, metadata !DIExpression()), !dbg !912
  %298 = icmp eq ptr %294, %8, !dbg !959
  br i1 %298, label %305, label %299, !dbg !962, !prof !334

299:                                              ; preds = %297
  %300 = getelementptr inbounds i8, ptr %294, i64 1, !dbg !959
  tail call void @llvm.dbg.value(metadata ptr %300, metadata !191, metadata !DIExpression()), !dbg !912
  %301 = load i8, ptr %294, align 1, !dbg !959, !tbaa !364
  %302 = zext i8 %301 to i64, !dbg !959
  %303 = shl nuw i64 %302, %295, !dbg !959
  %304 = or i64 %303, %293, !dbg !959
  tail call void @llvm.dbg.value(metadata i64 %304, metadata !193, metadata !DIExpression()), !dbg !912
  br label %307, !dbg !959

305:                                              ; preds = %297
  %306 = add i64 %292, 1, !dbg !959
  tail call void @llvm.dbg.value(metadata i64 %306, metadata !195, metadata !DIExpression()), !dbg !912
  br label %307

307:                                              ; preds = %305, %299
  %308 = phi i64 [ %292, %299 ], [ %306, %305 ], !dbg !912
  %309 = phi i64 [ %304, %299 ], [ %293, %305 ], !dbg !949
  %310 = phi ptr [ %300, %299 ], [ %8, %305 ], !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %310, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %309, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %308, metadata !195, metadata !DIExpression()), !dbg !912
  %311 = add nuw nsw i64 %190, 56, !dbg !962
  tail call void @llvm.dbg.value(metadata i64 %311, metadata !194, metadata !DIExpression()), !dbg !912
  %312 = icmp eq i32 %182, 0, !dbg !955
  br i1 %312, label %313, label %323, !dbg !962, !llvm.loop !972

313:                                              ; preds = %307
  tail call void @llvm.dbg.value(metadata ptr %310, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %309, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %311, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %308, metadata !195, metadata !DIExpression()), !dbg !912
  %314 = icmp eq ptr %310, %8, !dbg !959
  br i1 %314, label %321, label %315, !dbg !962, !prof !334

315:                                              ; preds = %313
  %316 = getelementptr inbounds i8, ptr %310, i64 1, !dbg !959
  tail call void @llvm.dbg.value(metadata ptr %316, metadata !191, metadata !DIExpression()), !dbg !912
  %317 = load i8, ptr %310, align 1, !dbg !959, !tbaa !364
  %318 = zext i8 %317 to i64, !dbg !959
  %319 = shl nuw i64 %318, %311, !dbg !959
  %320 = or i64 %319, %309, !dbg !959
  tail call void @llvm.dbg.value(metadata i64 %320, metadata !193, metadata !DIExpression()), !dbg !912
  br label %323, !dbg !959

321:                                              ; preds = %313
  %322 = add i64 %308, 1, !dbg !959
  tail call void @llvm.dbg.value(metadata i64 %322, metadata !195, metadata !DIExpression()), !dbg !912
  br label %323

323:                                              ; preds = %315, %321, %307, %291, %275, %259, %243, %227, %211
  %324 = phi i64 [ %212, %211 ], [ %228, %227 ], [ %244, %243 ], [ %260, %259 ], [ %276, %275 ], [ %292, %291 ], [ %308, %307 ], [ %308, %315 ], [ %322, %321 ], !dbg !912
  %325 = phi i64 [ %213, %211 ], [ %229, %227 ], [ %245, %243 ], [ %261, %259 ], [ %277, %275 ], [ %293, %291 ], [ %309, %307 ], [ %320, %315 ], [ %309, %321 ], !dbg !949
  %326 = phi ptr [ %214, %211 ], [ %230, %227 ], [ %246, %243 ], [ %262, %259 ], [ %278, %275 ], [ %294, %291 ], [ %310, %307 ], [ %316, %315 ], [ %8, %321 ], !dbg !912
  %327 = phi i64 [ %215, %211 ], [ %231, %227 ], [ %247, %243 ], [ %263, %259 ], [ %279, %275 ], [ %295, %291 ], [ %311, %307 ], [ 64, %321 ], [ 64, %315 ], !dbg !962
  %328 = trunc i64 %327 to i32, !dbg !973
  br label %329, !dbg !973

329:                                              ; preds = %323, %192, %172
  %330 = phi i64 [ %163, %172 ], [ %163, %192 ], [ %324, %323 ], !dbg !916
  %331 = phi i32 [ %182, %172 ], [ %202, %192 ], [ %328, %323 ], !dbg !949
  %332 = phi i64 [ %181, %172 ], [ %196, %192 ], [ %325, %323 ], !dbg !949
  %333 = phi ptr [ %166, %172 ], [ %199, %192 ], [ %326, %323 ], !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %333, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %332, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i32 %331, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %330, metadata !195, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i32 0, metadata !196, metadata !DIExpression()), !dbg !912
  %334 = zext nneg i32 %183 to i64, !dbg !973
  %335 = mul nsw i32 %180, -3, !dbg !973
  %336 = and i64 %334, 1, !dbg !973
  %337 = and i64 %334, 30, !dbg !973
  br label %357, !dbg !973

338:                                              ; preds = %357
  %339 = add nuw nsw i64 %358, 1, !dbg !973
  %340 = icmp eq i64 %336, 0, !dbg !973
  br i1 %340, label %349, label %341, !dbg !973

341:                                              ; preds = %338
  tail call void @llvm.dbg.value(metadata i64 %372, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i32 poison, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %377, metadata !196, metadata !DIExpression()), !dbg !912
  %342 = trunc i64 %372 to i8, !dbg !975
  %343 = and i8 %342, 7, !dbg !975
  tail call void @llvm.dbg.value(metadata i64 %372, metadata !204, metadata !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_constu, 7, DW_OP_and, DW_OP_stack_value)), !dbg !912
  %344 = lshr i64 %372, 3, !dbg !975
  tail call void @llvm.dbg.value(metadata i64 %344, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i32 poison, metadata !194, metadata !DIExpression(DW_OP_constu, 3, DW_OP_minus, DW_OP_stack_value)), !dbg !912
  %345 = getelementptr inbounds [19 x i8], ptr @deflate_decompress_bmi2.deflate_precode_lens_permutation, i64 0, i64 %377, !dbg !977
  %346 = load i8, ptr %345, align 1, !dbg !977, !tbaa !364
  %347 = zext i8 %346 to i64, !dbg !978
  %348 = getelementptr inbounds [19 x i8], ptr %0, i64 0, i64 %347, !dbg !978
  store i8 %343, ptr %348, align 1, !dbg !979, !tbaa !364
  tail call void @llvm.dbg.value(metadata i64 %377, metadata !196, metadata !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value)), !dbg !912
  br label %349, !dbg !973

349:                                              ; preds = %338, %341
  %350 = phi i64 [ %339, %338 ], [ %378, %341 ]
  %351 = phi i64 [ %369, %338 ], [ %377, %341 ]
  %352 = phi i64 [ %372, %338 ], [ %344, %341 ], !dbg !975
  %353 = add i32 %331, -12, !dbg !973
  %354 = add i32 %335, %353, !dbg !973
  %355 = trunc i64 %351 to i32, !dbg !980
  tail call void @llvm.dbg.value(metadata i64 poison, metadata !196, metadata !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !912
  %356 = icmp ult i32 %355, 18, !dbg !980
  br i1 %356, label %381, label %389, !dbg !983

357:                                              ; preds = %357, %329
  %358 = phi i64 [ 1, %329 ], [ %378, %357 ]
  %359 = phi i64 [ 0, %329 ], [ %377, %357 ]
  %360 = phi i64 [ %332, %329 ], [ %372, %357 ]
  %361 = phi i64 [ 0, %329 ], [ %379, %357 ]
  tail call void @llvm.dbg.value(metadata i64 %360, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i32 poison, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %359, metadata !196, metadata !DIExpression()), !dbg !912
  %362 = trunc i64 %360 to i8, !dbg !975
  %363 = and i8 %362, 7, !dbg !975
  tail call void @llvm.dbg.value(metadata i64 %360, metadata !204, metadata !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_constu, 7, DW_OP_and, DW_OP_stack_value)), !dbg !912
  %364 = lshr i64 %360, 3, !dbg !975
  tail call void @llvm.dbg.value(metadata i64 %364, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i32 poison, metadata !194, metadata !DIExpression(DW_OP_constu, 3, DW_OP_minus, DW_OP_stack_value)), !dbg !912
  %365 = getelementptr inbounds [19 x i8], ptr @deflate_decompress_bmi2.deflate_precode_lens_permutation, i64 0, i64 %359, !dbg !977
  %366 = load i8, ptr %365, align 2, !dbg !977, !tbaa !364
  %367 = zext i8 %366 to i64, !dbg !978
  %368 = getelementptr inbounds [19 x i8], ptr %0, i64 0, i64 %367, !dbg !978
  store i8 %363, ptr %368, align 1, !dbg !979, !tbaa !364
  %369 = or disjoint i64 %359, 1, !dbg !984
  tail call void @llvm.dbg.value(metadata i64 %369, metadata !196, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %364, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i32 poison, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %369, metadata !196, metadata !DIExpression()), !dbg !912
  %370 = trunc i64 %364 to i8, !dbg !975
  %371 = and i8 %370, 7, !dbg !975
  tail call void @llvm.dbg.value(metadata i64 %364, metadata !204, metadata !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_constu, 7, DW_OP_and, DW_OP_stack_value)), !dbg !912
  %372 = lshr i64 %360, 6, !dbg !975
  tail call void @llvm.dbg.value(metadata i64 %372, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i32 poison, metadata !194, metadata !DIExpression(DW_OP_constu, 3, DW_OP_minus, DW_OP_stack_value)), !dbg !912
  %373 = getelementptr inbounds [19 x i8], ptr @deflate_decompress_bmi2.deflate_precode_lens_permutation, i64 0, i64 %369, !dbg !977
  %374 = load i8, ptr %373, align 1, !dbg !977, !tbaa !364
  %375 = zext i8 %374 to i64, !dbg !978
  %376 = getelementptr inbounds [19 x i8], ptr %0, i64 0, i64 %375, !dbg !978
  store i8 %371, ptr %376, align 1, !dbg !979, !tbaa !364
  %377 = add nuw nsw i64 %359, 2, !dbg !984
  tail call void @llvm.dbg.value(metadata i64 %377, metadata !196, metadata !DIExpression()), !dbg !912
  %378 = add nuw nsw i64 %358, 2, !dbg !973
  %379 = add i64 %361, 2, !dbg !973
  %380 = icmp eq i64 %379, %337, !dbg !973
  br i1 %380, label %338, label %357, !dbg !973, !llvm.loop !985

381:                                              ; preds = %349, %381
  %382 = phi i64 [ %387, %381 ], [ %350, %349 ]
  tail call void @llvm.dbg.value(metadata i64 %382, metadata !196, metadata !DIExpression()), !dbg !912
  %383 = getelementptr inbounds [19 x i8], ptr @deflate_decompress_bmi2.deflate_precode_lens_permutation, i64 0, i64 %382, !dbg !987
  %384 = load i8, ptr %383, align 1, !dbg !987, !tbaa !364
  %385 = zext i8 %384 to i64, !dbg !988
  %386 = getelementptr inbounds [19 x i8], ptr %0, i64 0, i64 %385, !dbg !988
  store i8 0, ptr %386, align 1, !dbg !989, !tbaa !364
  %387 = add nuw nsw i64 %382, 1, !dbg !990
  tail call void @llvm.dbg.value(metadata i64 %387, metadata !196, metadata !DIExpression()), !dbg !912
  %388 = icmp ult i64 %382, 18, !dbg !980
  br i1 %388, label %381, label %389, !dbg !983, !llvm.loop !991

389:                                              ; preds = %381, %349
  call void @llvm.dbg.value(metadata ptr %0, metadata !419, metadata !DIExpression()), !dbg !993
  %390 = tail call fastcc noundef zeroext i1 @build_decode_table(ptr noundef nonnull %11, ptr noundef nonnull %0, i32 noundef 19, ptr noundef nonnull @precode_decode_results, i32 noundef 7, i32 noundef 7, ptr noundef nonnull %12), !dbg !996
  br i1 %390, label %391, label %1280, !dbg !997, !prof !329

391:                                              ; preds = %389
  %392 = add nuw nsw i32 %175, %178
  tail call void @llvm.dbg.value(metadata ptr %333, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %352, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i32 %354, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %330, metadata !195, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i32 0, metadata !196, metadata !DIExpression()), !dbg !912
  br label %393, !dbg !998

393:                                              ; preds = %391, %636
  %394 = phi ptr [ %333, %391 ], [ %542, %636 ]
  %395 = phi i64 [ %352, %391 ], [ %639, %636 ]
  %396 = phi i32 [ %354, %391 ], [ %638, %636 ]
  %397 = phi i64 [ %330, %391 ], [ %539, %636 ]
  %398 = phi i32 [ 0, %391 ], [ %637, %636 ]
  tail call void @llvm.dbg.value(metadata ptr %394, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %395, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i32 %396, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %397, metadata !195, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i32 %398, metadata !196, metadata !DIExpression()), !dbg !912
  %399 = icmp ugt i32 %396, 13, !dbg !999
  br i1 %399, label %538, label %400, !dbg !1001

400:                                              ; preds = %393
  %401 = ptrtoint ptr %394 to i64, !dbg !1002
  %402 = sub i64 %9, %401, !dbg !1002
  %403 = icmp ugt i64 %402, 7, !dbg !1002
  br i1 %403, label %407, label %404, !dbg !1005, !prof !329

404:                                              ; preds = %400
  %405 = zext nneg i32 %396 to i64, !dbg !1002
  tail call void @llvm.dbg.value(metadata ptr %394, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %395, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i32 %396, metadata !194, metadata !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %397, metadata !195, metadata !DIExpression()), !dbg !912
  %406 = icmp eq ptr %394, %8, !dbg !1006
  br i1 %406, label %424, label %418, !dbg !1009, !prof !334

407:                                              ; preds = %400
  call void @llvm.dbg.value(metadata ptr %394, metadata !335, metadata !DIExpression()), !dbg !1010
  call void @llvm.dbg.value(metadata ptr %394, metadata !343, metadata !DIExpression()), !dbg !1013
  tail call void @llvm.dbg.value(metadata ptr %394, metadata !351, metadata !DIExpression()), !dbg !1015
  %408 = load i64, ptr %394, align 1, !dbg !1017, !tbaa !360
  %409 = zext nneg i32 %396 to i64, !dbg !1018
  %410 = shl i64 %408, %409, !dbg !1018
  %411 = or i64 %410, %395, !dbg !1018
  tail call void @llvm.dbg.value(metadata i64 %411, metadata !193, metadata !DIExpression()), !dbg !912
  %412 = sub nuw nsw i64 64, %409, !dbg !1018
  %413 = lshr i64 %412, 3, !dbg !1018
  %414 = getelementptr inbounds i8, ptr %394, i64 %413, !dbg !1018
  tail call void @llvm.dbg.value(metadata ptr %414, metadata !191, metadata !DIExpression()), !dbg !912
  %415 = trunc i64 %412 to i32, !dbg !1018
  %416 = and i32 %415, 120, !dbg !1018
  %417 = add nuw nsw i32 %416, %396, !dbg !1018
  tail call void @llvm.dbg.value(metadata i32 %417, metadata !194, metadata !DIExpression()), !dbg !912
  br label %538, !dbg !1018

418:                                              ; preds = %404
  %419 = getelementptr inbounds i8, ptr %394, i64 1, !dbg !1006
  tail call void @llvm.dbg.value(metadata ptr %419, metadata !191, metadata !DIExpression()), !dbg !912
  %420 = load i8, ptr %394, align 1, !dbg !1006, !tbaa !364
  %421 = zext i8 %420 to i64, !dbg !1006
  %422 = shl nuw nsw i64 %421, %405, !dbg !1006
  %423 = or i64 %422, %395, !dbg !1006
  tail call void @llvm.dbg.value(metadata i64 %423, metadata !193, metadata !DIExpression()), !dbg !912
  br label %426, !dbg !1006

424:                                              ; preds = %404
  %425 = add i64 %397, 1, !dbg !1006
  tail call void @llvm.dbg.value(metadata i64 %425, metadata !195, metadata !DIExpression()), !dbg !912
  br label %426

426:                                              ; preds = %424, %418
  %427 = phi i64 [ %397, %418 ], [ %425, %424 ], !dbg !912
  %428 = phi i64 [ %423, %418 ], [ %395, %424 ], !dbg !949
  %429 = phi ptr [ %419, %418 ], [ %8, %424 ], !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %429, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %428, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %427, metadata !195, metadata !DIExpression()), !dbg !912
  %430 = add nuw nsw i64 %405, 8, !dbg !1009
  tail call void @llvm.dbg.value(metadata i64 %430, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %429, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %428, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %430, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %427, metadata !195, metadata !DIExpression()), !dbg !912
  %431 = icmp eq ptr %429, %8, !dbg !1006
  br i1 %431, label %438, label %432, !dbg !1009, !prof !334

432:                                              ; preds = %426
  %433 = getelementptr inbounds i8, ptr %429, i64 1, !dbg !1006
  tail call void @llvm.dbg.value(metadata ptr %433, metadata !191, metadata !DIExpression()), !dbg !912
  %434 = load i8, ptr %429, align 1, !dbg !1006, !tbaa !364
  %435 = zext i8 %434 to i64, !dbg !1006
  %436 = shl nuw nsw i64 %435, %430, !dbg !1006
  %437 = or i64 %436, %428, !dbg !1006
  tail call void @llvm.dbg.value(metadata i64 %437, metadata !193, metadata !DIExpression()), !dbg !912
  br label %440, !dbg !1006

438:                                              ; preds = %426
  %439 = add i64 %427, 1, !dbg !1006
  tail call void @llvm.dbg.value(metadata i64 %439, metadata !195, metadata !DIExpression()), !dbg !912
  br label %440

440:                                              ; preds = %438, %432
  %441 = phi i64 [ %427, %432 ], [ %439, %438 ], !dbg !912
  %442 = phi i64 [ %437, %432 ], [ %428, %438 ], !dbg !949
  %443 = phi ptr [ %433, %432 ], [ %8, %438 ], !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %443, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %442, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %441, metadata !195, metadata !DIExpression()), !dbg !912
  %444 = or disjoint i64 %405, 16, !dbg !1009
  tail call void @llvm.dbg.value(metadata i64 %444, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %443, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %442, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %444, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %441, metadata !195, metadata !DIExpression()), !dbg !912
  %445 = icmp eq ptr %443, %8, !dbg !1006
  br i1 %445, label %452, label %446, !dbg !1009, !prof !334

446:                                              ; preds = %440
  %447 = getelementptr inbounds i8, ptr %443, i64 1, !dbg !1006
  tail call void @llvm.dbg.value(metadata ptr %447, metadata !191, metadata !DIExpression()), !dbg !912
  %448 = load i8, ptr %443, align 1, !dbg !1006, !tbaa !364
  %449 = zext i8 %448 to i64, !dbg !1006
  %450 = shl nuw nsw i64 %449, %444, !dbg !1006
  %451 = or i64 %450, %442, !dbg !1006
  tail call void @llvm.dbg.value(metadata i64 %451, metadata !193, metadata !DIExpression()), !dbg !912
  br label %454, !dbg !1006

452:                                              ; preds = %440
  %453 = add i64 %441, 1, !dbg !1006
  tail call void @llvm.dbg.value(metadata i64 %453, metadata !195, metadata !DIExpression()), !dbg !912
  br label %454

454:                                              ; preds = %452, %446
  %455 = phi i64 [ %441, %446 ], [ %453, %452 ], !dbg !912
  %456 = phi i64 [ %451, %446 ], [ %442, %452 ], !dbg !949
  %457 = phi ptr [ %447, %446 ], [ %8, %452 ], !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %457, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %456, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %455, metadata !195, metadata !DIExpression()), !dbg !912
  %458 = add nuw nsw i64 %405, 24, !dbg !1009
  tail call void @llvm.dbg.value(metadata i64 %458, metadata !194, metadata !DIExpression()), !dbg !912
  %459 = icmp ult i64 %444, 49, !dbg !1002
  br i1 %459, label %460, label %532, !dbg !1009, !llvm.loop !1019

460:                                              ; preds = %454
  tail call void @llvm.dbg.value(metadata ptr %457, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %456, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %458, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %455, metadata !195, metadata !DIExpression()), !dbg !912
  %461 = icmp eq ptr %457, %8, !dbg !1006
  br i1 %461, label %468, label %462, !dbg !1009, !prof !334

462:                                              ; preds = %460
  %463 = getelementptr inbounds i8, ptr %457, i64 1, !dbg !1006
  tail call void @llvm.dbg.value(metadata ptr %463, metadata !191, metadata !DIExpression()), !dbg !912
  %464 = load i8, ptr %457, align 1, !dbg !1006, !tbaa !364
  %465 = zext i8 %464 to i64, !dbg !1006
  %466 = shl nuw i64 %465, %458, !dbg !1006
  %467 = or i64 %466, %456, !dbg !1006
  tail call void @llvm.dbg.value(metadata i64 %467, metadata !193, metadata !DIExpression()), !dbg !912
  br label %470, !dbg !1006

468:                                              ; preds = %460
  %469 = add i64 %455, 1, !dbg !1006
  tail call void @llvm.dbg.value(metadata i64 %469, metadata !195, metadata !DIExpression()), !dbg !912
  br label %470

470:                                              ; preds = %468, %462
  %471 = phi i64 [ %455, %462 ], [ %469, %468 ], !dbg !912
  %472 = phi i64 [ %467, %462 ], [ %456, %468 ], !dbg !949
  %473 = phi ptr [ %463, %462 ], [ %8, %468 ], !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %473, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %472, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %471, metadata !195, metadata !DIExpression()), !dbg !912
  %474 = or disjoint i64 %405, 32, !dbg !1009
  tail call void @llvm.dbg.value(metadata i64 %474, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %473, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %472, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %474, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %471, metadata !195, metadata !DIExpression()), !dbg !912
  %475 = icmp eq ptr %473, %8, !dbg !1006
  br i1 %475, label %482, label %476, !dbg !1009, !prof !334

476:                                              ; preds = %470
  %477 = getelementptr inbounds i8, ptr %473, i64 1, !dbg !1006
  tail call void @llvm.dbg.value(metadata ptr %477, metadata !191, metadata !DIExpression()), !dbg !912
  %478 = load i8, ptr %473, align 1, !dbg !1006, !tbaa !364
  %479 = zext i8 %478 to i64, !dbg !1006
  %480 = shl nuw nsw i64 %479, %474, !dbg !1006
  %481 = or i64 %480, %472, !dbg !1006
  tail call void @llvm.dbg.value(metadata i64 %481, metadata !193, metadata !DIExpression()), !dbg !912
  br label %484, !dbg !1006

482:                                              ; preds = %470
  %483 = add i64 %471, 1, !dbg !1006
  tail call void @llvm.dbg.value(metadata i64 %483, metadata !195, metadata !DIExpression()), !dbg !912
  br label %484

484:                                              ; preds = %482, %476
  %485 = phi i64 [ %471, %476 ], [ %483, %482 ], !dbg !912
  %486 = phi i64 [ %481, %476 ], [ %472, %482 ], !dbg !949
  %487 = phi ptr [ %477, %476 ], [ %8, %482 ], !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %487, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %486, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %485, metadata !195, metadata !DIExpression()), !dbg !912
  %488 = add nuw nsw i64 %405, 40, !dbg !1009
  tail call void @llvm.dbg.value(metadata i64 %488, metadata !194, metadata !DIExpression()), !dbg !912
  %489 = icmp ult i64 %474, 49, !dbg !1002
  br i1 %489, label %490, label %532, !dbg !1009, !llvm.loop !1019

490:                                              ; preds = %484
  tail call void @llvm.dbg.value(metadata ptr %487, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %486, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %488, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %485, metadata !195, metadata !DIExpression()), !dbg !912
  %491 = icmp eq ptr %487, %8, !dbg !1006
  br i1 %491, label %498, label %492, !dbg !1009, !prof !334

492:                                              ; preds = %490
  %493 = getelementptr inbounds i8, ptr %487, i64 1, !dbg !1006
  tail call void @llvm.dbg.value(metadata ptr %493, metadata !191, metadata !DIExpression()), !dbg !912
  %494 = load i8, ptr %487, align 1, !dbg !1006, !tbaa !364
  %495 = zext i8 %494 to i64, !dbg !1006
  %496 = shl nuw i64 %495, %488, !dbg !1006
  %497 = or i64 %496, %486, !dbg !1006
  tail call void @llvm.dbg.value(metadata i64 %497, metadata !193, metadata !DIExpression()), !dbg !912
  br label %500, !dbg !1006

498:                                              ; preds = %490
  %499 = add i64 %485, 1, !dbg !1006
  tail call void @llvm.dbg.value(metadata i64 %499, metadata !195, metadata !DIExpression()), !dbg !912
  br label %500

500:                                              ; preds = %498, %492
  %501 = phi i64 [ %485, %492 ], [ %499, %498 ], !dbg !912
  %502 = phi i64 [ %497, %492 ], [ %486, %498 ], !dbg !949
  %503 = phi ptr [ %493, %492 ], [ %8, %498 ], !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %503, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %502, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %501, metadata !195, metadata !DIExpression()), !dbg !912
  %504 = or disjoint i64 %405, 48, !dbg !1009
  tail call void @llvm.dbg.value(metadata i64 %504, metadata !194, metadata !DIExpression()), !dbg !912
  %505 = icmp ult i32 %396, 9, !dbg !1002
  br i1 %505, label %506, label %532, !dbg !1009, !llvm.loop !1019

506:                                              ; preds = %500
  tail call void @llvm.dbg.value(metadata ptr %503, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %502, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %504, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %501, metadata !195, metadata !DIExpression()), !dbg !912
  %507 = icmp eq ptr %503, %8, !dbg !1006
  br i1 %507, label %514, label %508, !dbg !1009, !prof !334

508:                                              ; preds = %506
  %509 = getelementptr inbounds i8, ptr %503, i64 1, !dbg !1006
  tail call void @llvm.dbg.value(metadata ptr %509, metadata !191, metadata !DIExpression()), !dbg !912
  %510 = load i8, ptr %503, align 1, !dbg !1006, !tbaa !364
  %511 = zext i8 %510 to i64, !dbg !1006
  %512 = shl nuw i64 %511, %504, !dbg !1006
  %513 = or i64 %512, %502, !dbg !1006
  tail call void @llvm.dbg.value(metadata i64 %513, metadata !193, metadata !DIExpression()), !dbg !912
  br label %516, !dbg !1006

514:                                              ; preds = %506
  %515 = add i64 %501, 1, !dbg !1006
  tail call void @llvm.dbg.value(metadata i64 %515, metadata !195, metadata !DIExpression()), !dbg !912
  br label %516

516:                                              ; preds = %514, %508
  %517 = phi i64 [ %501, %508 ], [ %515, %514 ], !dbg !912
  %518 = phi i64 [ %513, %508 ], [ %502, %514 ], !dbg !949
  %519 = phi ptr [ %509, %508 ], [ %8, %514 ], !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %519, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %518, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %517, metadata !195, metadata !DIExpression()), !dbg !912
  %520 = add nuw nsw i64 %405, 56, !dbg !1009
  tail call void @llvm.dbg.value(metadata i64 %520, metadata !194, metadata !DIExpression()), !dbg !912
  %521 = icmp eq i32 %396, 0, !dbg !1002
  br i1 %521, label %522, label %532, !dbg !1009, !llvm.loop !1019

522:                                              ; preds = %516
  tail call void @llvm.dbg.value(metadata ptr %519, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %518, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %520, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %517, metadata !195, metadata !DIExpression()), !dbg !912
  %523 = icmp eq ptr %519, %8, !dbg !1006
  br i1 %523, label %530, label %524, !dbg !1009, !prof !334

524:                                              ; preds = %522
  %525 = getelementptr inbounds i8, ptr %519, i64 1, !dbg !1006
  tail call void @llvm.dbg.value(metadata ptr %525, metadata !191, metadata !DIExpression()), !dbg !912
  %526 = load i8, ptr %519, align 1, !dbg !1006, !tbaa !364
  %527 = zext i8 %526 to i64, !dbg !1006
  %528 = shl nuw i64 %527, %520, !dbg !1006
  %529 = or i64 %528, %518, !dbg !1006
  tail call void @llvm.dbg.value(metadata i64 %529, metadata !193, metadata !DIExpression()), !dbg !912
  br label %532, !dbg !1006

530:                                              ; preds = %522
  %531 = add i64 %517, 1, !dbg !1006
  tail call void @llvm.dbg.value(metadata i64 %531, metadata !195, metadata !DIExpression()), !dbg !912
  br label %532

532:                                              ; preds = %524, %530, %516, %500, %484, %454
  %533 = phi i64 [ %455, %454 ], [ %485, %484 ], [ %501, %500 ], [ %517, %516 ], [ %517, %524 ], [ %531, %530 ], !dbg !912
  %534 = phi i64 [ %456, %454 ], [ %486, %484 ], [ %502, %500 ], [ %518, %516 ], [ %529, %524 ], [ %518, %530 ], !dbg !949
  %535 = phi ptr [ %457, %454 ], [ %487, %484 ], [ %503, %500 ], [ %519, %516 ], [ %525, %524 ], [ %8, %530 ], !dbg !912
  %536 = phi i64 [ %458, %454 ], [ %488, %484 ], [ %504, %500 ], [ %520, %516 ], [ 64, %530 ], [ 64, %524 ], !dbg !1009
  %537 = trunc i64 %536 to i32, !dbg !1020
  br label %538, !dbg !1020

538:                                              ; preds = %532, %407, %393
  %539 = phi i64 [ %397, %393 ], [ %397, %407 ], [ %533, %532 ], !dbg !916
  %540 = phi i32 [ %396, %393 ], [ %417, %407 ], [ %537, %532 ], !dbg !949
  %541 = phi i64 [ %395, %393 ], [ %411, %407 ], [ %534, %532 ], !dbg !949
  %542 = phi ptr [ %394, %393 ], [ %414, %407 ], [ %535, %532 ], !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %542, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %541, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i32 %540, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %539, metadata !195, metadata !DIExpression()), !dbg !912
  %543 = and i64 %541, 127, !dbg !1020
  %544 = getelementptr inbounds %struct.anon, ptr %0, i64 0, i32 1, i64 %543, !dbg !1021
  %545 = load i32, ptr %544, align 4, !dbg !1021, !tbaa !364
  tail call void @llvm.dbg.value(metadata i32 %545, metadata !209, metadata !DIExpression()), !dbg !1022
  %546 = and i32 %545, 255, !dbg !1023
  %547 = zext nneg i32 %546 to i64, !dbg !1023
  %548 = lshr i64 %541, %547, !dbg !1023
  tail call void @llvm.dbg.value(metadata i64 %548, metadata !193, metadata !DIExpression()), !dbg !912
  %549 = sub i32 %540, %546, !dbg !1023
  tail call void @llvm.dbg.value(metadata i32 %549, metadata !194, metadata !DIExpression()), !dbg !912
  %550 = lshr i32 %545, 8, !dbg !1024
  tail call void @llvm.dbg.value(metadata i32 %550, metadata !213, metadata !DIExpression()), !dbg !1022
  %551 = icmp ult i32 %545, 4096, !dbg !1025
  br i1 %551, label %552, label %557, !dbg !1027

552:                                              ; preds = %538
  %553 = trunc i32 %550 to i8, !dbg !1028
  %554 = add nuw nsw i32 %398, 1, !dbg !1030
  tail call void @llvm.dbg.value(metadata i32 %554, metadata !196, metadata !DIExpression()), !dbg !912
  %555 = zext nneg i32 %398 to i64, !dbg !1031
  %556 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %555, !dbg !1031
  store i8 %553, ptr %556, align 1, !dbg !1032, !tbaa !364
  br label %636, !dbg !1033, !llvm.loop !1034

557:                                              ; preds = %538
  switch i32 %550, label %622 [
    i32 16, label %558
    i32 17, label %587
  ], !dbg !1036

558:                                              ; preds = %557
  %559 = icmp eq i32 %398, 0, !dbg !1037
  br i1 %559, label %1280, label %560, !dbg !1041, !prof !334

560:                                              ; preds = %558
  %561 = add nsw i32 %398, -1, !dbg !1042
  %562 = zext i32 %561 to i64, !dbg !1043
  %563 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %562, !dbg !1043
  %564 = load i8, ptr %563, align 1, !dbg !1043, !tbaa !364
  tail call void @llvm.dbg.value(metadata i8 %564, metadata !214, metadata !DIExpression()), !dbg !1022
  %565 = trunc i64 %548 to i32, !dbg !1044
  %566 = and i32 %565, 3, !dbg !1044
  tail call void @llvm.dbg.value(metadata i32 %566, metadata !204, metadata !DIExpression()), !dbg !912
  %567 = lshr i64 %548, 2, !dbg !1044
  tail call void @llvm.dbg.value(metadata i64 %567, metadata !193, metadata !DIExpression()), !dbg !912
  %568 = add i32 %549, -2, !dbg !1044
  tail call void @llvm.dbg.value(metadata i32 %568, metadata !194, metadata !DIExpression()), !dbg !912
  %569 = add nuw nsw i32 %566, 3, !dbg !1045
  tail call void @llvm.dbg.value(metadata i32 %569, metadata !215, metadata !DIExpression()), !dbg !1022
  %570 = zext nneg i32 %398 to i64, !dbg !1046
  %571 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %570, !dbg !1046
  store i8 %564, ptr %571, align 1, !dbg !1047, !tbaa !364
  %572 = add nuw nsw i32 %398, 1, !dbg !1048
  %573 = zext nneg i32 %572 to i64, !dbg !1049
  %574 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %573, !dbg !1049
  store i8 %564, ptr %574, align 1, !dbg !1050, !tbaa !364
  %575 = add nuw nsw i32 %398, 2, !dbg !1051
  %576 = zext nneg i32 %575 to i64, !dbg !1052
  %577 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %576, !dbg !1052
  store i8 %564, ptr %577, align 1, !dbg !1053, !tbaa !364
  %578 = add nuw nsw i32 %398, 3, !dbg !1054
  %579 = zext nneg i32 %578 to i64, !dbg !1055
  %580 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %579, !dbg !1055
  store i8 %564, ptr %580, align 1, !dbg !1056, !tbaa !364
  %581 = add nuw nsw i32 %398, 4, !dbg !1057
  %582 = zext nneg i32 %581 to i64, !dbg !1058
  %583 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %582, !dbg !1058
  store i8 %564, ptr %583, align 1, !dbg !1059, !tbaa !364
  %584 = add nuw nsw i32 %398, 5, !dbg !1060
  %585 = zext nneg i32 %584 to i64, !dbg !1061
  %586 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %585, !dbg !1061
  store i8 %564, ptr %586, align 1, !dbg !1062, !tbaa !364
  tail call void @llvm.dbg.value(metadata !DIArgList(i32 %398, i32 %569), metadata !196, metadata !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value)), !dbg !912
  br label %631, !dbg !1063

587:                                              ; preds = %557
  %588 = trunc i64 %548 to i32, !dbg !1064
  %589 = and i32 %588, 7, !dbg !1064
  tail call void @llvm.dbg.value(metadata i32 %589, metadata !204, metadata !DIExpression()), !dbg !912
  %590 = lshr i64 %548, 3, !dbg !1064
  tail call void @llvm.dbg.value(metadata i64 %590, metadata !193, metadata !DIExpression()), !dbg !912
  %591 = add i32 %549, -3, !dbg !1064
  tail call void @llvm.dbg.value(metadata i32 %591, metadata !194, metadata !DIExpression()), !dbg !912
  %592 = add nuw nsw i32 %589, 3, !dbg !1067
  tail call void @llvm.dbg.value(metadata i32 %592, metadata !215, metadata !DIExpression()), !dbg !1022
  %593 = zext nneg i32 %398 to i64, !dbg !1068
  %594 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %593, !dbg !1068
  store i8 0, ptr %594, align 1, !dbg !1069, !tbaa !364
  %595 = add nuw nsw i32 %398, 1, !dbg !1070
  %596 = zext nneg i32 %595 to i64, !dbg !1071
  %597 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %596, !dbg !1071
  store i8 0, ptr %597, align 1, !dbg !1072, !tbaa !364
  %598 = add nuw nsw i32 %398, 2, !dbg !1073
  %599 = zext nneg i32 %598 to i64, !dbg !1074
  %600 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %599, !dbg !1074
  store i8 0, ptr %600, align 1, !dbg !1075, !tbaa !364
  %601 = add nuw nsw i32 %398, 3, !dbg !1076
  %602 = zext nneg i32 %601 to i64, !dbg !1077
  %603 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %602, !dbg !1077
  store i8 0, ptr %603, align 1, !dbg !1078, !tbaa !364
  %604 = add nuw nsw i32 %398, 4, !dbg !1079
  %605 = zext nneg i32 %604 to i64, !dbg !1080
  %606 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %605, !dbg !1080
  store i8 0, ptr %606, align 1, !dbg !1081, !tbaa !364
  %607 = add nuw nsw i32 %398, 5, !dbg !1082
  %608 = zext nneg i32 %607 to i64, !dbg !1083
  %609 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %608, !dbg !1083
  store i8 0, ptr %609, align 1, !dbg !1084, !tbaa !364
  %610 = add nuw nsw i32 %398, 6, !dbg !1085
  %611 = zext nneg i32 %610 to i64, !dbg !1086
  %612 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %611, !dbg !1086
  store i8 0, ptr %612, align 1, !dbg !1087, !tbaa !364
  %613 = add nuw nsw i32 %398, 7, !dbg !1088
  %614 = zext nneg i32 %613 to i64, !dbg !1089
  %615 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %614, !dbg !1089
  store i8 0, ptr %615, align 1, !dbg !1090, !tbaa !364
  %616 = add nuw nsw i32 %398, 8, !dbg !1091
  %617 = zext nneg i32 %616 to i64, !dbg !1092
  %618 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %617, !dbg !1092
  store i8 0, ptr %618, align 1, !dbg !1093, !tbaa !364
  %619 = add nuw nsw i32 %398, 9, !dbg !1094
  %620 = zext nneg i32 %619 to i64, !dbg !1095
  %621 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %620, !dbg !1095
  store i8 0, ptr %621, align 1, !dbg !1096, !tbaa !364
  tail call void @llvm.dbg.value(metadata !DIArgList(i32 %398, i32 %592), metadata !196, metadata !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value)), !dbg !912
  br label %631, !dbg !1097

622:                                              ; preds = %557
  %623 = trunc i64 %548 to i32, !dbg !1098
  %624 = and i32 %623, 127, !dbg !1098
  tail call void @llvm.dbg.value(metadata i32 %624, metadata !204, metadata !DIExpression()), !dbg !912
  %625 = lshr i64 %548, 7, !dbg !1098
  tail call void @llvm.dbg.value(metadata i64 %625, metadata !193, metadata !DIExpression()), !dbg !912
  %626 = add i32 %549, -7, !dbg !1098
  tail call void @llvm.dbg.value(metadata i32 %626, metadata !194, metadata !DIExpression()), !dbg !912
  %627 = add nuw nsw i32 %624, 11, !dbg !1100
  tail call void @llvm.dbg.value(metadata i32 %627, metadata !215, metadata !DIExpression()), !dbg !1022
  %628 = zext nneg i32 %398 to i64, !dbg !1101
  %629 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %628, !dbg !1101
  %630 = zext nneg i32 %627 to i64, !dbg !1102
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %629, i8 0, i64 %630, i1 false), !dbg !1103
  tail call void @llvm.dbg.value(metadata !DIArgList(i32 %398, i32 %627), metadata !196, metadata !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value)), !dbg !912
  br label %631

631:                                              ; preds = %587, %622, %560
  %632 = phi i32 [ %569, %560 ], [ %592, %587 ], [ %627, %622 ]
  %633 = phi i32 [ %568, %560 ], [ %591, %587 ], [ %626, %622 ], !dbg !1104
  %634 = phi i64 [ %567, %560 ], [ %590, %587 ], [ %625, %622 ], !dbg !1104
  %635 = add nuw nsw i32 %632, %398, !dbg !1104
  tail call void @llvm.dbg.value(metadata i64 %634, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i32 %633, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i32 %635, metadata !196, metadata !DIExpression()), !dbg !912
  br label %636, !dbg !1105

636:                                              ; preds = %631, %552
  %637 = phi i32 [ %554, %552 ], [ %635, %631 ], !dbg !1106
  %638 = phi i32 [ %549, %552 ], [ %633, %631 ], !dbg !1022
  %639 = phi i64 [ %548, %552 ], [ %634, %631 ], !dbg !1022
  tail call void @llvm.dbg.value(metadata ptr %542, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %639, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i32 %638, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %539, metadata !195, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i32 %637, metadata !196, metadata !DIExpression()), !dbg !912
  %640 = icmp ult i32 %637, %392, !dbg !1107
  br i1 %640, label %393, label %670, !dbg !998

641:                                              ; preds = %162
  %642 = lshr i32 %171, 3, !dbg !1108
  %643 = zext nneg i32 %642 to i64, !dbg !1108
  %644 = tail call i64 @llvm.usub.sat.i64(i64 %643, i64 %163), !dbg !1108
  %645 = sub nsw i64 0, %644, !dbg !1108
  %646 = getelementptr inbounds i8, ptr %166, i64 %645, !dbg !1108
  tail call void @llvm.dbg.value(metadata ptr %646, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 0, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i32 0, metadata !194, metadata !DIExpression()), !dbg !912
  %647 = ptrtoint ptr %646 to i64, !dbg !1112
  %648 = sub i64 %9, %647, !dbg !1112
  %649 = icmp slt i64 %648, 4, !dbg !1112
  br i1 %649, label %1280, label %650, !dbg !1114, !prof !334

650:                                              ; preds = %641
  call void @llvm.dbg.value(metadata ptr %646, metadata !546, metadata !DIExpression()), !dbg !1115
  tail call void @llvm.dbg.value(metadata ptr %646, metadata !553, metadata !DIExpression()), !dbg !1117
  %651 = load i16, ptr %646, align 1, !dbg !1119, !tbaa !562
  tail call void @llvm.dbg.value(metadata i16 %651, metadata !203, metadata !DIExpression()), !dbg !912
  %652 = getelementptr inbounds i8, ptr %646, i64 2, !dbg !1120
  tail call void @llvm.dbg.value(metadata ptr %652, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i16 %651, metadata !199, metadata !DIExpression()), !dbg !912
  call void @llvm.dbg.value(metadata ptr %652, metadata !546, metadata !DIExpression()), !dbg !1121
  tail call void @llvm.dbg.value(metadata ptr %652, metadata !553, metadata !DIExpression()), !dbg !1123
  %653 = load i16, ptr %652, align 1, !dbg !1125, !tbaa !562
  tail call void @llvm.dbg.value(metadata i16 %653, metadata !203, metadata !DIExpression()), !dbg !912
  %654 = getelementptr inbounds i8, ptr %646, i64 4, !dbg !1126
  tail call void @llvm.dbg.value(metadata ptr %654, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i16 %653, metadata !200, metadata !DIExpression()), !dbg !912
  %655 = xor i16 %653, %651, !dbg !1127
  %656 = icmp eq i16 %655, -1, !dbg !1127
  br i1 %656, label %657, label %1280, !dbg !1129, !prof !329

657:                                              ; preds = %650
  %658 = zext i16 %651 to i64, !dbg !1130
  %659 = ptrtoint ptr %24 to i64, !dbg !1130
  %660 = sub i64 %10, %659, !dbg !1130
  %661 = icmp slt i64 %660, %658, !dbg !1130
  br i1 %661, label %1280, label %662, !dbg !1132, !prof !334

662:                                              ; preds = %657
  %663 = ptrtoint ptr %654 to i64, !dbg !1133
  %664 = sub i64 %9, %663, !dbg !1133
  %665 = icmp slt i64 %664, %658, !dbg !1133
  br i1 %665, label %1280, label %666, !dbg !1135, !prof !334

666:                                              ; preds = %662
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %24, ptr nonnull align 1 %654, i64 %658, i1 false), !dbg !1136
  %667 = getelementptr inbounds i8, ptr %654, i64 %658, !dbg !1137
  tail call void @llvm.dbg.value(metadata ptr %667, metadata !191, metadata !DIExpression()), !dbg !912
  %668 = getelementptr inbounds i8, ptr %24, i64 %658, !dbg !1138
  tail call void @llvm.dbg.value(metadata ptr %668, metadata !189, metadata !DIExpression()), !dbg !912
  br label %1264, !dbg !1139

669:                                              ; preds = %162
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(144) %0, i8 8, i64 144, i1 false), !dbg !1140, !tbaa !364
  tail call void @llvm.dbg.value(metadata i32 144, metadata !196, metadata !DIExpression()), !dbg !912
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(112) %15, i8 9, i64 112, i1 false), !dbg !1144, !tbaa !364
  tail call void @llvm.dbg.value(metadata i32 256, metadata !196, metadata !DIExpression()), !dbg !912
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %16, i8 7, i64 24, i1 false), !dbg !1147, !tbaa !364
  tail call void @llvm.dbg.value(metadata i32 280, metadata !196, metadata !DIExpression()), !dbg !912
  store i64 578721382704613384, ptr %17, align 1, !dbg !1150
  tail call void @llvm.dbg.value(metadata i32 288, metadata !196, metadata !DIExpression()), !dbg !912
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(32) %18, i8 5, i64 32, i1 false), !dbg !1153, !tbaa !364
  tail call void @llvm.dbg.value(metadata i64 poison, metadata !196, metadata !DIExpression()), !dbg !912
  br label %670, !dbg !1156

670:                                              ; preds = %636, %669
  %671 = phi i32 [ 32, %669 ], [ %178, %636 ], !dbg !1159
  %672 = phi i32 [ 288, %669 ], [ %175, %636 ], !dbg !1159
  %673 = phi i64 [ %163, %669 ], [ %539, %636 ], !dbg !916
  %674 = phi i32 [ %171, %669 ], [ %638, %636 ], !dbg !912
  %675 = phi i64 [ %170, %669 ], [ %639, %636 ], !dbg !912
  %676 = phi ptr [ %166, %669 ], [ %542, %636 ], !dbg !917
  tail call void @llvm.dbg.value(metadata ptr %676, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %675, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i32 %674, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %673, metadata !195, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i32 %672, metadata !201, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i32 %671, metadata !202, metadata !DIExpression()), !dbg !912
  call void @llvm.dbg.value(metadata ptr %0, metadata !606, metadata !DIExpression()), !dbg !1160
  call void @llvm.dbg.value(metadata i32 %672, metadata !607, metadata !DIExpression()), !dbg !1160
  call void @llvm.dbg.value(metadata i32 %671, metadata !608, metadata !DIExpression()), !dbg !1160
  %677 = zext nneg i32 %672 to i64, !dbg !1156
  %678 = getelementptr inbounds i8, ptr %0, i64 %677, !dbg !1156
  %679 = tail call fastcc noundef zeroext i1 @build_decode_table(ptr noundef nonnull %13, ptr noundef nonnull %678, i32 noundef %671, ptr noundef nonnull @offset_decode_results, i32 noundef 8, i32 noundef 15, ptr noundef nonnull %12), !dbg !1161
  br i1 %679, label %680, label %1280, !dbg !1162, !prof !329

680:                                              ; preds = %670
  call void @llvm.dbg.value(metadata ptr %0, metadata !615, metadata !DIExpression()), !dbg !1163
  call void @llvm.dbg.value(metadata i32 %672, metadata !618, metadata !DIExpression()), !dbg !1163
  call void @llvm.dbg.value(metadata i32 %671, metadata !619, metadata !DIExpression()), !dbg !1163
  %681 = tail call fastcc noundef zeroext i1 @build_decode_table(ptr noundef nonnull %0, ptr noundef nonnull %0, i32 noundef %672, ptr noundef nonnull @litlen_decode_results, i32 noundef 10, i32 noundef 15, ptr noundef nonnull %12), !dbg !1166
  br i1 %681, label %682, label %1280, !dbg !1167, !prof !329

682:                                              ; preds = %680, %1258
  %683 = phi i64 [ %1259, %1258 ], [ %673, %680 ], !dbg !916
  %684 = phi i32 [ %1260, %1258 ], [ %674, %680 ], !dbg !912
  %685 = phi i64 [ %1261, %1258 ], [ %675, %680 ], !dbg !912
  %686 = phi ptr [ %1262, %1258 ], [ %676, %680 ], !dbg !917
  %687 = phi ptr [ %1263, %1258 ], [ %24, %680 ], !dbg !918
  tail call void @llvm.dbg.value(metadata ptr %687, metadata !189, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %686, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %685, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i32 %684, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %683, metadata !195, metadata !DIExpression()), !dbg !912
  %688 = icmp ugt i32 %684, 14, !dbg !1168
  br i1 %688, label %827, label %689, !dbg !1170

689:                                              ; preds = %682
  %690 = ptrtoint ptr %686 to i64, !dbg !1171
  %691 = sub i64 %9, %690, !dbg !1171
  %692 = icmp ugt i64 %691, 7, !dbg !1171
  br i1 %692, label %696, label %693, !dbg !1174, !prof !329

693:                                              ; preds = %689
  %694 = zext nneg i32 %684 to i64, !dbg !1171
  tail call void @llvm.dbg.value(metadata ptr %686, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %685, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i32 %684, metadata !194, metadata !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %683, metadata !195, metadata !DIExpression()), !dbg !912
  %695 = icmp eq ptr %686, %8, !dbg !1175
  br i1 %695, label %713, label %707, !dbg !1178, !prof !334

696:                                              ; preds = %689
  call void @llvm.dbg.value(metadata ptr %686, metadata !335, metadata !DIExpression()), !dbg !1179
  call void @llvm.dbg.value(metadata ptr %686, metadata !343, metadata !DIExpression()), !dbg !1182
  tail call void @llvm.dbg.value(metadata ptr %686, metadata !351, metadata !DIExpression()), !dbg !1184
  %697 = load i64, ptr %686, align 1, !dbg !1186, !tbaa !360
  %698 = zext nneg i32 %684 to i64, !dbg !1187
  %699 = shl i64 %697, %698, !dbg !1187
  %700 = or i64 %699, %685, !dbg !1187
  tail call void @llvm.dbg.value(metadata i64 %700, metadata !193, metadata !DIExpression()), !dbg !912
  %701 = sub nuw nsw i64 64, %698, !dbg !1187
  %702 = lshr i64 %701, 3, !dbg !1187
  %703 = getelementptr inbounds i8, ptr %686, i64 %702, !dbg !1187
  tail call void @llvm.dbg.value(metadata ptr %703, metadata !191, metadata !DIExpression()), !dbg !912
  %704 = trunc i64 %701 to i32, !dbg !1187
  %705 = and i32 %704, 120, !dbg !1187
  %706 = add nuw nsw i32 %705, %684, !dbg !1187
  tail call void @llvm.dbg.value(metadata i32 %706, metadata !194, metadata !DIExpression()), !dbg !912
  br label %827, !dbg !1187

707:                                              ; preds = %693
  %708 = getelementptr inbounds i8, ptr %686, i64 1, !dbg !1175
  tail call void @llvm.dbg.value(metadata ptr %708, metadata !191, metadata !DIExpression()), !dbg !912
  %709 = load i8, ptr %686, align 1, !dbg !1175, !tbaa !364
  %710 = zext i8 %709 to i64, !dbg !1175
  %711 = shl nuw nsw i64 %710, %694, !dbg !1175
  %712 = or i64 %711, %685, !dbg !1175
  tail call void @llvm.dbg.value(metadata i64 %712, metadata !193, metadata !DIExpression()), !dbg !912
  br label %715, !dbg !1175

713:                                              ; preds = %693
  %714 = add i64 %683, 1, !dbg !1175
  tail call void @llvm.dbg.value(metadata i64 %714, metadata !195, metadata !DIExpression()), !dbg !912
  br label %715

715:                                              ; preds = %713, %707
  %716 = phi i64 [ %683, %707 ], [ %714, %713 ], !dbg !912
  %717 = phi i64 [ %712, %707 ], [ %685, %713 ], !dbg !912
  %718 = phi ptr [ %708, %707 ], [ %8, %713 ], !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %718, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %717, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %716, metadata !195, metadata !DIExpression()), !dbg !912
  %719 = add nuw nsw i64 %694, 8, !dbg !1178
  tail call void @llvm.dbg.value(metadata i64 %719, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %718, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %717, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %719, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %716, metadata !195, metadata !DIExpression()), !dbg !912
  %720 = icmp eq ptr %718, %8, !dbg !1175
  br i1 %720, label %727, label %721, !dbg !1178, !prof !334

721:                                              ; preds = %715
  %722 = getelementptr inbounds i8, ptr %718, i64 1, !dbg !1175
  tail call void @llvm.dbg.value(metadata ptr %722, metadata !191, metadata !DIExpression()), !dbg !912
  %723 = load i8, ptr %718, align 1, !dbg !1175, !tbaa !364
  %724 = zext i8 %723 to i64, !dbg !1175
  %725 = shl nuw nsw i64 %724, %719, !dbg !1175
  %726 = or i64 %725, %717, !dbg !1175
  tail call void @llvm.dbg.value(metadata i64 %726, metadata !193, metadata !DIExpression()), !dbg !912
  br label %729, !dbg !1175

727:                                              ; preds = %715
  %728 = add i64 %716, 1, !dbg !1175
  tail call void @llvm.dbg.value(metadata i64 %728, metadata !195, metadata !DIExpression()), !dbg !912
  br label %729

729:                                              ; preds = %727, %721
  %730 = phi i64 [ %716, %721 ], [ %728, %727 ], !dbg !912
  %731 = phi i64 [ %726, %721 ], [ %717, %727 ], !dbg !912
  %732 = phi ptr [ %722, %721 ], [ %8, %727 ], !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %732, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %731, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %730, metadata !195, metadata !DIExpression()), !dbg !912
  %733 = or disjoint i64 %694, 16, !dbg !1178
  tail call void @llvm.dbg.value(metadata i64 %733, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %732, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %731, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %733, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %730, metadata !195, metadata !DIExpression()), !dbg !912
  %734 = icmp eq ptr %732, %8, !dbg !1175
  br i1 %734, label %741, label %735, !dbg !1178, !prof !334

735:                                              ; preds = %729
  %736 = getelementptr inbounds i8, ptr %732, i64 1, !dbg !1175
  tail call void @llvm.dbg.value(metadata ptr %736, metadata !191, metadata !DIExpression()), !dbg !912
  %737 = load i8, ptr %732, align 1, !dbg !1175, !tbaa !364
  %738 = zext i8 %737 to i64, !dbg !1175
  %739 = shl nuw nsw i64 %738, %733, !dbg !1175
  %740 = or i64 %739, %731, !dbg !1175
  tail call void @llvm.dbg.value(metadata i64 %740, metadata !193, metadata !DIExpression()), !dbg !912
  br label %743, !dbg !1175

741:                                              ; preds = %729
  %742 = add i64 %730, 1, !dbg !1175
  tail call void @llvm.dbg.value(metadata i64 %742, metadata !195, metadata !DIExpression()), !dbg !912
  br label %743

743:                                              ; preds = %741, %735
  %744 = phi i64 [ %730, %735 ], [ %742, %741 ], !dbg !912
  %745 = phi i64 [ %740, %735 ], [ %731, %741 ], !dbg !912
  %746 = phi ptr [ %736, %735 ], [ %8, %741 ], !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %746, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %745, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %744, metadata !195, metadata !DIExpression()), !dbg !912
  %747 = add nuw nsw i64 %694, 24, !dbg !1178
  tail call void @llvm.dbg.value(metadata i64 %747, metadata !194, metadata !DIExpression()), !dbg !912
  %748 = icmp ult i64 %733, 49, !dbg !1171
  br i1 %748, label %749, label %821, !dbg !1178, !llvm.loop !1188

749:                                              ; preds = %743
  tail call void @llvm.dbg.value(metadata ptr %746, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %745, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %747, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %744, metadata !195, metadata !DIExpression()), !dbg !912
  %750 = icmp eq ptr %746, %8, !dbg !1175
  br i1 %750, label %757, label %751, !dbg !1178, !prof !334

751:                                              ; preds = %749
  %752 = getelementptr inbounds i8, ptr %746, i64 1, !dbg !1175
  tail call void @llvm.dbg.value(metadata ptr %752, metadata !191, metadata !DIExpression()), !dbg !912
  %753 = load i8, ptr %746, align 1, !dbg !1175, !tbaa !364
  %754 = zext i8 %753 to i64, !dbg !1175
  %755 = shl nuw i64 %754, %747, !dbg !1175
  %756 = or i64 %755, %745, !dbg !1175
  tail call void @llvm.dbg.value(metadata i64 %756, metadata !193, metadata !DIExpression()), !dbg !912
  br label %759, !dbg !1175

757:                                              ; preds = %749
  %758 = add i64 %744, 1, !dbg !1175
  tail call void @llvm.dbg.value(metadata i64 %758, metadata !195, metadata !DIExpression()), !dbg !912
  br label %759

759:                                              ; preds = %757, %751
  %760 = phi i64 [ %744, %751 ], [ %758, %757 ], !dbg !912
  %761 = phi i64 [ %756, %751 ], [ %745, %757 ], !dbg !912
  %762 = phi ptr [ %752, %751 ], [ %8, %757 ], !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %762, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %761, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %760, metadata !195, metadata !DIExpression()), !dbg !912
  %763 = or disjoint i64 %694, 32, !dbg !1178
  tail call void @llvm.dbg.value(metadata i64 %763, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %762, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %761, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %763, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %760, metadata !195, metadata !DIExpression()), !dbg !912
  %764 = icmp eq ptr %762, %8, !dbg !1175
  br i1 %764, label %771, label %765, !dbg !1178, !prof !334

765:                                              ; preds = %759
  %766 = getelementptr inbounds i8, ptr %762, i64 1, !dbg !1175
  tail call void @llvm.dbg.value(metadata ptr %766, metadata !191, metadata !DIExpression()), !dbg !912
  %767 = load i8, ptr %762, align 1, !dbg !1175, !tbaa !364
  %768 = zext i8 %767 to i64, !dbg !1175
  %769 = shl nuw nsw i64 %768, %763, !dbg !1175
  %770 = or i64 %769, %761, !dbg !1175
  tail call void @llvm.dbg.value(metadata i64 %770, metadata !193, metadata !DIExpression()), !dbg !912
  br label %773, !dbg !1175

771:                                              ; preds = %759
  %772 = add i64 %760, 1, !dbg !1175
  tail call void @llvm.dbg.value(metadata i64 %772, metadata !195, metadata !DIExpression()), !dbg !912
  br label %773

773:                                              ; preds = %771, %765
  %774 = phi i64 [ %760, %765 ], [ %772, %771 ], !dbg !912
  %775 = phi i64 [ %770, %765 ], [ %761, %771 ], !dbg !912
  %776 = phi ptr [ %766, %765 ], [ %8, %771 ], !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %776, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %775, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %774, metadata !195, metadata !DIExpression()), !dbg !912
  %777 = add nuw nsw i64 %694, 40, !dbg !1178
  tail call void @llvm.dbg.value(metadata i64 %777, metadata !194, metadata !DIExpression()), !dbg !912
  %778 = icmp ult i64 %763, 49, !dbg !1171
  br i1 %778, label %779, label %821, !dbg !1178, !llvm.loop !1188

779:                                              ; preds = %773
  tail call void @llvm.dbg.value(metadata ptr %776, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %775, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %777, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %774, metadata !195, metadata !DIExpression()), !dbg !912
  %780 = icmp eq ptr %776, %8, !dbg !1175
  br i1 %780, label %787, label %781, !dbg !1178, !prof !334

781:                                              ; preds = %779
  %782 = getelementptr inbounds i8, ptr %776, i64 1, !dbg !1175
  tail call void @llvm.dbg.value(metadata ptr %782, metadata !191, metadata !DIExpression()), !dbg !912
  %783 = load i8, ptr %776, align 1, !dbg !1175, !tbaa !364
  %784 = zext i8 %783 to i64, !dbg !1175
  %785 = shl nuw i64 %784, %777, !dbg !1175
  %786 = or i64 %785, %775, !dbg !1175
  tail call void @llvm.dbg.value(metadata i64 %786, metadata !193, metadata !DIExpression()), !dbg !912
  br label %789, !dbg !1175

787:                                              ; preds = %779
  %788 = add i64 %774, 1, !dbg !1175
  tail call void @llvm.dbg.value(metadata i64 %788, metadata !195, metadata !DIExpression()), !dbg !912
  br label %789

789:                                              ; preds = %787, %781
  %790 = phi i64 [ %774, %781 ], [ %788, %787 ], !dbg !912
  %791 = phi i64 [ %786, %781 ], [ %775, %787 ], !dbg !912
  %792 = phi ptr [ %782, %781 ], [ %8, %787 ], !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %792, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %791, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %790, metadata !195, metadata !DIExpression()), !dbg !912
  %793 = or disjoint i64 %694, 48, !dbg !1178
  tail call void @llvm.dbg.value(metadata i64 %793, metadata !194, metadata !DIExpression()), !dbg !912
  %794 = icmp ult i32 %684, 9, !dbg !1171
  br i1 %794, label %795, label %821, !dbg !1178, !llvm.loop !1188

795:                                              ; preds = %789
  tail call void @llvm.dbg.value(metadata ptr %792, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %791, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %793, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %790, metadata !195, metadata !DIExpression()), !dbg !912
  %796 = icmp eq ptr %792, %8, !dbg !1175
  br i1 %796, label %803, label %797, !dbg !1178, !prof !334

797:                                              ; preds = %795
  %798 = getelementptr inbounds i8, ptr %792, i64 1, !dbg !1175
  tail call void @llvm.dbg.value(metadata ptr %798, metadata !191, metadata !DIExpression()), !dbg !912
  %799 = load i8, ptr %792, align 1, !dbg !1175, !tbaa !364
  %800 = zext i8 %799 to i64, !dbg !1175
  %801 = shl nuw i64 %800, %793, !dbg !1175
  %802 = or i64 %801, %791, !dbg !1175
  tail call void @llvm.dbg.value(metadata i64 %802, metadata !193, metadata !DIExpression()), !dbg !912
  br label %805, !dbg !1175

803:                                              ; preds = %795
  %804 = add i64 %790, 1, !dbg !1175
  tail call void @llvm.dbg.value(metadata i64 %804, metadata !195, metadata !DIExpression()), !dbg !912
  br label %805

805:                                              ; preds = %803, %797
  %806 = phi i64 [ %790, %797 ], [ %804, %803 ], !dbg !912
  %807 = phi i64 [ %802, %797 ], [ %791, %803 ], !dbg !912
  %808 = phi ptr [ %798, %797 ], [ %8, %803 ], !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %808, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %807, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %806, metadata !195, metadata !DIExpression()), !dbg !912
  %809 = add nuw nsw i64 %694, 56, !dbg !1178
  tail call void @llvm.dbg.value(metadata i64 %809, metadata !194, metadata !DIExpression()), !dbg !912
  %810 = icmp eq i32 %684, 0, !dbg !1171
  br i1 %810, label %811, label %821, !dbg !1178, !llvm.loop !1188

811:                                              ; preds = %805
  tail call void @llvm.dbg.value(metadata ptr %808, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %807, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %809, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %806, metadata !195, metadata !DIExpression()), !dbg !912
  %812 = icmp eq ptr %808, %8, !dbg !1175
  br i1 %812, label %819, label %813, !dbg !1178, !prof !334

813:                                              ; preds = %811
  %814 = getelementptr inbounds i8, ptr %808, i64 1, !dbg !1175
  tail call void @llvm.dbg.value(metadata ptr %814, metadata !191, metadata !DIExpression()), !dbg !912
  %815 = load i8, ptr %808, align 1, !dbg !1175, !tbaa !364
  %816 = zext i8 %815 to i64, !dbg !1175
  %817 = shl nuw i64 %816, %809, !dbg !1175
  %818 = or i64 %817, %807, !dbg !1175
  tail call void @llvm.dbg.value(metadata i64 %818, metadata !193, metadata !DIExpression()), !dbg !912
  br label %821, !dbg !1175

819:                                              ; preds = %811
  %820 = add i64 %806, 1, !dbg !1175
  tail call void @llvm.dbg.value(metadata i64 %820, metadata !195, metadata !DIExpression()), !dbg !912
  br label %821

821:                                              ; preds = %813, %819, %805, %789, %773, %743
  %822 = phi i64 [ %744, %743 ], [ %774, %773 ], [ %790, %789 ], [ %806, %805 ], [ %806, %813 ], [ %820, %819 ], !dbg !912
  %823 = phi i64 [ %745, %743 ], [ %775, %773 ], [ %791, %789 ], [ %807, %805 ], [ %818, %813 ], [ %807, %819 ], !dbg !912
  %824 = phi ptr [ %746, %743 ], [ %776, %773 ], [ %792, %789 ], [ %808, %805 ], [ %814, %813 ], [ %8, %819 ], !dbg !912
  %825 = phi i64 [ %747, %743 ], [ %777, %773 ], [ %793, %789 ], [ %809, %805 ], [ 64, %819 ], [ 64, %813 ], !dbg !1178
  %826 = trunc i64 %825 to i32, !dbg !1189
  br label %827, !dbg !1189

827:                                              ; preds = %821, %696, %682
  %828 = phi i64 [ %683, %682 ], [ %683, %696 ], [ %822, %821 ], !dbg !916
  %829 = phi i32 [ %684, %682 ], [ %706, %696 ], [ %826, %821 ], !dbg !912
  %830 = phi i64 [ %685, %682 ], [ %700, %696 ], [ %823, %821 ], !dbg !912
  %831 = phi ptr [ %686, %682 ], [ %703, %696 ], [ %824, %821 ], !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %831, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %830, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i32 %829, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %828, metadata !195, metadata !DIExpression()), !dbg !912
  %832 = and i64 %830, 1023, !dbg !1189
  %833 = getelementptr inbounds [1334 x i32], ptr %0, i64 0, i64 %832, !dbg !1190
  %834 = load i32, ptr %833, align 4, !dbg !1190, !tbaa !364
  tail call void @llvm.dbg.value(metadata i32 %834, metadata !216, metadata !DIExpression()), !dbg !1191
  %835 = icmp sgt i32 %834, -1, !dbg !1192
  br i1 %835, label %850, label %836, !dbg !1194

836:                                              ; preds = %827
  %837 = lshr i64 %830, 10, !dbg !1195
  tail call void @llvm.dbg.value(metadata i64 %837, metadata !193, metadata !DIExpression()), !dbg !912
  %838 = add i32 %829, -10, !dbg !1195
  tail call void @llvm.dbg.value(metadata i32 %838, metadata !194, metadata !DIExpression()), !dbg !912
  %839 = lshr i32 %834, 8, !dbg !1197
  %840 = and i32 %839, 65535, !dbg !1198
  %841 = trunc i64 %837 to i32, !dbg !1199
  %842 = and i32 %834, 255, !dbg !1199
  %843 = shl nsw i32 -1, %842, !dbg !1199
  %844 = xor i32 %843, -1, !dbg !1199
  %845 = and i32 %844, %841, !dbg !1199
  %846 = add nuw i32 %845, %840, !dbg !1200
  %847 = zext i32 %846 to i64, !dbg !1201
  %848 = getelementptr inbounds [1334 x i32], ptr %0, i64 0, i64 %847, !dbg !1201
  %849 = load i32, ptr %848, align 4, !dbg !1201, !tbaa !364
  tail call void @llvm.dbg.value(metadata i32 %849, metadata !216, metadata !DIExpression()), !dbg !1191
  br label %850, !dbg !1202

850:                                              ; preds = %836, %827
  %851 = phi i32 [ %838, %836 ], [ %829, %827 ], !dbg !912
  %852 = phi i32 [ %849, %836 ], [ %834, %827 ], !dbg !1191
  %853 = phi i64 [ %837, %836 ], [ %830, %827 ], !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %853, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i32 %852, metadata !216, metadata !DIExpression()), !dbg !1191
  tail call void @llvm.dbg.value(metadata i32 %851, metadata !194, metadata !DIExpression()), !dbg !912
  %854 = and i32 %852, 255, !dbg !1203
  %855 = zext nneg i32 %854 to i64, !dbg !1203
  %856 = lshr i64 %853, %855, !dbg !1203
  tail call void @llvm.dbg.value(metadata i64 %856, metadata !193, metadata !DIExpression()), !dbg !912
  %857 = sub i32 %851, %854, !dbg !1203
  tail call void @llvm.dbg.value(metadata i32 %857, metadata !194, metadata !DIExpression()), !dbg !912
  %858 = and i32 %852, 1073741824, !dbg !1204
  %859 = icmp eq i32 %858, 0, !dbg !1204
  br i1 %859, label %866, label %860, !dbg !1206

860:                                              ; preds = %850
  %861 = icmp eq ptr %687, %7, !dbg !1207
  br i1 %861, label %1280, label %862, !dbg !1210, !prof !334

862:                                              ; preds = %860
  %863 = lshr i32 %852, 8, !dbg !1211
  %864 = trunc i32 %863 to i8, !dbg !1212
  %865 = getelementptr inbounds i8, ptr %687, i64 1, !dbg !1213
  tail call void @llvm.dbg.value(metadata ptr %865, metadata !189, metadata !DIExpression()), !dbg !912
  store i8 %864, ptr %687, align 1, !dbg !1214, !tbaa !364
  br label %1258, !dbg !1215

866:                                              ; preds = %850
  %867 = lshr i32 %852, 8, !dbg !1216
  tail call void @llvm.dbg.value(metadata i32 %867, metadata !216, metadata !DIExpression()), !dbg !1191
  %868 = zext i32 %857 to i64, !dbg !1217
  %869 = icmp ugt i32 %857, 56, !dbg !1217
  br i1 %869, label %1012, label %870, !dbg !1219

870:                                              ; preds = %866
  %871 = ptrtoint ptr %831 to i64, !dbg !1220
  %872 = sub i64 %9, %871, !dbg !1220
  %873 = icmp ugt i64 %872, 7, !dbg !1220
  br i1 %873, label %874, label %884, !dbg !1223, !prof !329

874:                                              ; preds = %870
  call void @llvm.dbg.value(metadata ptr %831, metadata !335, metadata !DIExpression()), !dbg !1224
  call void @llvm.dbg.value(metadata ptr %831, metadata !343, metadata !DIExpression()), !dbg !1227
  tail call void @llvm.dbg.value(metadata ptr %831, metadata !351, metadata !DIExpression()), !dbg !1229
  %875 = load i64, ptr %831, align 1, !dbg !1231, !tbaa !360
  %876 = shl i64 %875, %868, !dbg !1232
  %877 = or i64 %876, %856, !dbg !1232
  tail call void @llvm.dbg.value(metadata i64 %877, metadata !193, metadata !DIExpression()), !dbg !912
  %878 = sub nuw nsw i64 64, %868, !dbg !1232
  %879 = lshr i64 %878, 3, !dbg !1232
  %880 = getelementptr inbounds i8, ptr %831, i64 %879, !dbg !1232
  tail call void @llvm.dbg.value(metadata ptr %880, metadata !191, metadata !DIExpression()), !dbg !912
  %881 = trunc i64 %878 to i32, !dbg !1232
  %882 = and i32 %881, 120, !dbg !1232
  %883 = add nuw nsw i32 %882, %857, !dbg !1232
  tail call void @llvm.dbg.value(metadata i32 %883, metadata !194, metadata !DIExpression()), !dbg !912
  br label %1012, !dbg !1232

884:                                              ; preds = %870
  tail call void @llvm.dbg.value(metadata ptr %831, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %856, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i32 %857, metadata !194, metadata !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %828, metadata !195, metadata !DIExpression()), !dbg !912
  %885 = icmp eq ptr %831, %8, !dbg !1233
  br i1 %885, label %892, label %886, !dbg !1236, !prof !334

886:                                              ; preds = %884
  %887 = getelementptr inbounds i8, ptr %831, i64 1, !dbg !1233
  tail call void @llvm.dbg.value(metadata ptr %887, metadata !191, metadata !DIExpression()), !dbg !912
  %888 = load i8, ptr %831, align 1, !dbg !1233, !tbaa !364
  %889 = zext i8 %888 to i64, !dbg !1233
  %890 = shl nuw i64 %889, %868, !dbg !1233
  %891 = or i64 %890, %856, !dbg !1233
  tail call void @llvm.dbg.value(metadata i64 %891, metadata !193, metadata !DIExpression()), !dbg !912
  br label %894, !dbg !1233

892:                                              ; preds = %884
  %893 = add i64 %828, 1, !dbg !1233
  tail call void @llvm.dbg.value(metadata i64 %893, metadata !195, metadata !DIExpression()), !dbg !912
  br label %894

894:                                              ; preds = %892, %886
  %895 = phi i64 [ %828, %886 ], [ %893, %892 ], !dbg !912
  %896 = phi i64 [ %891, %886 ], [ %856, %892 ], !dbg !1191
  %897 = phi ptr [ %887, %886 ], [ %8, %892 ], !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %897, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %896, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %895, metadata !195, metadata !DIExpression()), !dbg !912
  %898 = add nuw nsw i64 %868, 8, !dbg !1236
  tail call void @llvm.dbg.value(metadata i64 %898, metadata !194, metadata !DIExpression()), !dbg !912
  %899 = icmp ult i32 %857, 49, !dbg !1220
  br i1 %899, label %900, label %1006, !dbg !1236, !llvm.loop !1237

900:                                              ; preds = %894
  tail call void @llvm.dbg.value(metadata ptr %897, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %896, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %898, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %895, metadata !195, metadata !DIExpression()), !dbg !912
  %901 = icmp eq ptr %897, %8, !dbg !1233
  br i1 %901, label %908, label %902, !dbg !1236, !prof !334

902:                                              ; preds = %900
  %903 = getelementptr inbounds i8, ptr %897, i64 1, !dbg !1233
  tail call void @llvm.dbg.value(metadata ptr %903, metadata !191, metadata !DIExpression()), !dbg !912
  %904 = load i8, ptr %897, align 1, !dbg !1233, !tbaa !364
  %905 = zext i8 %904 to i64, !dbg !1233
  %906 = shl nuw i64 %905, %898, !dbg !1233
  %907 = or i64 %906, %896, !dbg !1233
  tail call void @llvm.dbg.value(metadata i64 %907, metadata !193, metadata !DIExpression()), !dbg !912
  br label %910, !dbg !1233

908:                                              ; preds = %900
  %909 = add i64 %895, 1, !dbg !1233
  tail call void @llvm.dbg.value(metadata i64 %909, metadata !195, metadata !DIExpression()), !dbg !912
  br label %910

910:                                              ; preds = %908, %902
  %911 = phi i64 [ %895, %902 ], [ %909, %908 ], !dbg !912
  %912 = phi i64 [ %907, %902 ], [ %896, %908 ], !dbg !1191
  %913 = phi ptr [ %903, %902 ], [ %8, %908 ], !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %913, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %912, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %911, metadata !195, metadata !DIExpression()), !dbg !912
  %914 = add nuw nsw i64 %868, 16, !dbg !1236
  tail call void @llvm.dbg.value(metadata i64 %914, metadata !194, metadata !DIExpression()), !dbg !912
  %915 = icmp ult i32 %857, 41, !dbg !1220
  br i1 %915, label %916, label %1006, !dbg !1236, !llvm.loop !1237

916:                                              ; preds = %910
  tail call void @llvm.dbg.value(metadata ptr %913, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %912, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %914, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %911, metadata !195, metadata !DIExpression()), !dbg !912
  %917 = icmp eq ptr %913, %8, !dbg !1233
  br i1 %917, label %924, label %918, !dbg !1236, !prof !334

918:                                              ; preds = %916
  %919 = getelementptr inbounds i8, ptr %913, i64 1, !dbg !1233
  tail call void @llvm.dbg.value(metadata ptr %919, metadata !191, metadata !DIExpression()), !dbg !912
  %920 = load i8, ptr %913, align 1, !dbg !1233, !tbaa !364
  %921 = zext i8 %920 to i64, !dbg !1233
  %922 = shl nuw i64 %921, %914, !dbg !1233
  %923 = or i64 %922, %912, !dbg !1233
  tail call void @llvm.dbg.value(metadata i64 %923, metadata !193, metadata !DIExpression()), !dbg !912
  br label %926, !dbg !1233

924:                                              ; preds = %916
  %925 = add i64 %911, 1, !dbg !1233
  tail call void @llvm.dbg.value(metadata i64 %925, metadata !195, metadata !DIExpression()), !dbg !912
  br label %926

926:                                              ; preds = %924, %918
  %927 = phi i64 [ %911, %918 ], [ %925, %924 ], !dbg !912
  %928 = phi i64 [ %923, %918 ], [ %912, %924 ], !dbg !1191
  %929 = phi ptr [ %919, %918 ], [ %8, %924 ], !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %929, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %928, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %927, metadata !195, metadata !DIExpression()), !dbg !912
  %930 = add nuw nsw i64 %868, 24, !dbg !1236
  tail call void @llvm.dbg.value(metadata i64 %930, metadata !194, metadata !DIExpression()), !dbg !912
  %931 = icmp ult i32 %857, 33, !dbg !1220
  br i1 %931, label %932, label %1006, !dbg !1236, !llvm.loop !1237

932:                                              ; preds = %926
  tail call void @llvm.dbg.value(metadata ptr %929, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %928, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %930, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %927, metadata !195, metadata !DIExpression()), !dbg !912
  %933 = icmp eq ptr %929, %8, !dbg !1233
  br i1 %933, label %940, label %934, !dbg !1236, !prof !334

934:                                              ; preds = %932
  %935 = getelementptr inbounds i8, ptr %929, i64 1, !dbg !1233
  tail call void @llvm.dbg.value(metadata ptr %935, metadata !191, metadata !DIExpression()), !dbg !912
  %936 = load i8, ptr %929, align 1, !dbg !1233, !tbaa !364
  %937 = zext i8 %936 to i64, !dbg !1233
  %938 = shl nuw i64 %937, %930, !dbg !1233
  %939 = or i64 %938, %928, !dbg !1233
  tail call void @llvm.dbg.value(metadata i64 %939, metadata !193, metadata !DIExpression()), !dbg !912
  br label %942, !dbg !1233

940:                                              ; preds = %932
  %941 = add i64 %927, 1, !dbg !1233
  tail call void @llvm.dbg.value(metadata i64 %941, metadata !195, metadata !DIExpression()), !dbg !912
  br label %942

942:                                              ; preds = %940, %934
  %943 = phi i64 [ %927, %934 ], [ %941, %940 ], !dbg !912
  %944 = phi i64 [ %939, %934 ], [ %928, %940 ], !dbg !1191
  %945 = phi ptr [ %935, %934 ], [ %8, %940 ], !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %945, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %944, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %943, metadata !195, metadata !DIExpression()), !dbg !912
  %946 = add nuw nsw i64 %868, 32, !dbg !1236
  tail call void @llvm.dbg.value(metadata i64 %946, metadata !194, metadata !DIExpression()), !dbg !912
  %947 = icmp ult i32 %857, 25, !dbg !1220
  br i1 %947, label %948, label %1006, !dbg !1236, !llvm.loop !1237

948:                                              ; preds = %942
  tail call void @llvm.dbg.value(metadata ptr %945, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %944, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %946, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %943, metadata !195, metadata !DIExpression()), !dbg !912
  %949 = icmp eq ptr %945, %8, !dbg !1233
  br i1 %949, label %956, label %950, !dbg !1236, !prof !334

950:                                              ; preds = %948
  %951 = getelementptr inbounds i8, ptr %945, i64 1, !dbg !1233
  tail call void @llvm.dbg.value(metadata ptr %951, metadata !191, metadata !DIExpression()), !dbg !912
  %952 = load i8, ptr %945, align 1, !dbg !1233, !tbaa !364
  %953 = zext i8 %952 to i64, !dbg !1233
  %954 = shl nuw i64 %953, %946, !dbg !1233
  %955 = or i64 %954, %944, !dbg !1233
  tail call void @llvm.dbg.value(metadata i64 %955, metadata !193, metadata !DIExpression()), !dbg !912
  br label %958, !dbg !1233

956:                                              ; preds = %948
  %957 = add i64 %943, 1, !dbg !1233
  tail call void @llvm.dbg.value(metadata i64 %957, metadata !195, metadata !DIExpression()), !dbg !912
  br label %958

958:                                              ; preds = %956, %950
  %959 = phi i64 [ %943, %950 ], [ %957, %956 ], !dbg !912
  %960 = phi i64 [ %955, %950 ], [ %944, %956 ], !dbg !1191
  %961 = phi ptr [ %951, %950 ], [ %8, %956 ], !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %961, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %960, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %959, metadata !195, metadata !DIExpression()), !dbg !912
  %962 = add nuw nsw i64 %868, 40, !dbg !1236
  tail call void @llvm.dbg.value(metadata i64 %962, metadata !194, metadata !DIExpression()), !dbg !912
  %963 = icmp ult i32 %857, 17, !dbg !1220
  br i1 %963, label %964, label %1006, !dbg !1236, !llvm.loop !1237

964:                                              ; preds = %958
  tail call void @llvm.dbg.value(metadata ptr %961, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %960, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %962, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %959, metadata !195, metadata !DIExpression()), !dbg !912
  %965 = icmp eq ptr %961, %8, !dbg !1233
  br i1 %965, label %972, label %966, !dbg !1236, !prof !334

966:                                              ; preds = %964
  %967 = getelementptr inbounds i8, ptr %961, i64 1, !dbg !1233
  tail call void @llvm.dbg.value(metadata ptr %967, metadata !191, metadata !DIExpression()), !dbg !912
  %968 = load i8, ptr %961, align 1, !dbg !1233, !tbaa !364
  %969 = zext i8 %968 to i64, !dbg !1233
  %970 = shl nuw i64 %969, %962, !dbg !1233
  %971 = or i64 %970, %960, !dbg !1233
  tail call void @llvm.dbg.value(metadata i64 %971, metadata !193, metadata !DIExpression()), !dbg !912
  br label %974, !dbg !1233

972:                                              ; preds = %964
  %973 = add i64 %959, 1, !dbg !1233
  tail call void @llvm.dbg.value(metadata i64 %973, metadata !195, metadata !DIExpression()), !dbg !912
  br label %974

974:                                              ; preds = %972, %966
  %975 = phi i64 [ %959, %966 ], [ %973, %972 ], !dbg !912
  %976 = phi i64 [ %971, %966 ], [ %960, %972 ], !dbg !1191
  %977 = phi ptr [ %967, %966 ], [ %8, %972 ], !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %977, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %976, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %975, metadata !195, metadata !DIExpression()), !dbg !912
  %978 = add nuw nsw i64 %868, 48, !dbg !1236
  tail call void @llvm.dbg.value(metadata i64 %978, metadata !194, metadata !DIExpression()), !dbg !912
  %979 = icmp ult i32 %857, 9, !dbg !1220
  br i1 %979, label %980, label %1006, !dbg !1236, !llvm.loop !1237

980:                                              ; preds = %974
  tail call void @llvm.dbg.value(metadata ptr %977, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %976, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %978, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %975, metadata !195, metadata !DIExpression()), !dbg !912
  %981 = icmp eq ptr %977, %8, !dbg !1233
  br i1 %981, label %988, label %982, !dbg !1236, !prof !334

982:                                              ; preds = %980
  %983 = getelementptr inbounds i8, ptr %977, i64 1, !dbg !1233
  tail call void @llvm.dbg.value(metadata ptr %983, metadata !191, metadata !DIExpression()), !dbg !912
  %984 = load i8, ptr %977, align 1, !dbg !1233, !tbaa !364
  %985 = zext i8 %984 to i64, !dbg !1233
  %986 = shl nuw i64 %985, %978, !dbg !1233
  %987 = or i64 %986, %976, !dbg !1233
  tail call void @llvm.dbg.value(metadata i64 %987, metadata !193, metadata !DIExpression()), !dbg !912
  br label %990, !dbg !1233

988:                                              ; preds = %980
  %989 = add i64 %975, 1, !dbg !1233
  tail call void @llvm.dbg.value(metadata i64 %989, metadata !195, metadata !DIExpression()), !dbg !912
  br label %990

990:                                              ; preds = %988, %982
  %991 = phi i64 [ %975, %982 ], [ %989, %988 ], !dbg !912
  %992 = phi i64 [ %987, %982 ], [ %976, %988 ], !dbg !1191
  %993 = phi ptr [ %983, %982 ], [ %8, %988 ], !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %993, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %992, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %991, metadata !195, metadata !DIExpression()), !dbg !912
  %994 = add nuw nsw i64 %868, 56, !dbg !1236
  tail call void @llvm.dbg.value(metadata i64 %994, metadata !194, metadata !DIExpression()), !dbg !912
  %995 = icmp eq i32 %857, 0, !dbg !1220
  br i1 %995, label %996, label %1006, !dbg !1236, !llvm.loop !1237

996:                                              ; preds = %990
  tail call void @llvm.dbg.value(metadata ptr %993, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %992, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %994, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %991, metadata !195, metadata !DIExpression()), !dbg !912
  %997 = icmp eq ptr %993, %8, !dbg !1233
  br i1 %997, label %1004, label %998, !dbg !1236, !prof !334

998:                                              ; preds = %996
  %999 = getelementptr inbounds i8, ptr %993, i64 1, !dbg !1233
  tail call void @llvm.dbg.value(metadata ptr %999, metadata !191, metadata !DIExpression()), !dbg !912
  %1000 = load i8, ptr %993, align 1, !dbg !1233, !tbaa !364
  %1001 = zext i8 %1000 to i64, !dbg !1233
  %1002 = shl nuw i64 %1001, %994, !dbg !1233
  %1003 = or i64 %1002, %992, !dbg !1233
  tail call void @llvm.dbg.value(metadata i64 %1003, metadata !193, metadata !DIExpression()), !dbg !912
  br label %1006, !dbg !1233

1004:                                             ; preds = %996
  %1005 = add i64 %991, 1, !dbg !1233
  tail call void @llvm.dbg.value(metadata i64 %1005, metadata !195, metadata !DIExpression()), !dbg !912
  br label %1006

1006:                                             ; preds = %998, %1004, %990, %974, %958, %942, %926, %910, %894
  %1007 = phi i64 [ %895, %894 ], [ %911, %910 ], [ %927, %926 ], [ %943, %942 ], [ %959, %958 ], [ %975, %974 ], [ %991, %990 ], [ %991, %998 ], [ %1005, %1004 ], !dbg !912
  %1008 = phi i64 [ %896, %894 ], [ %912, %910 ], [ %928, %926 ], [ %944, %942 ], [ %960, %958 ], [ %976, %974 ], [ %992, %990 ], [ %1003, %998 ], [ %992, %1004 ], !dbg !1191
  %1009 = phi ptr [ %897, %894 ], [ %913, %910 ], [ %929, %926 ], [ %945, %942 ], [ %961, %958 ], [ %977, %974 ], [ %993, %990 ], [ %999, %998 ], [ %8, %1004 ], !dbg !912
  %1010 = phi i64 [ %898, %894 ], [ %914, %910 ], [ %930, %926 ], [ %946, %942 ], [ %962, %958 ], [ %978, %974 ], [ %994, %990 ], [ 64, %1004 ], [ 64, %998 ], !dbg !1236
  %1011 = trunc i64 %1010 to i32, !dbg !1238
  br label %1012, !dbg !1238

1012:                                             ; preds = %1006, %874, %866
  %1013 = phi i64 [ %828, %866 ], [ %828, %874 ], [ %1007, %1006 ], !dbg !916
  %1014 = phi i32 [ %857, %866 ], [ %883, %874 ], [ %1011, %1006 ], !dbg !1191
  %1015 = phi i64 [ %856, %866 ], [ %877, %874 ], [ %1008, %1006 ], !dbg !1191
  %1016 = phi ptr [ %831, %866 ], [ %880, %874 ], [ %1009, %1006 ], !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %1016, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %1015, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i32 %1014, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %1013, metadata !195, metadata !DIExpression()), !dbg !912
  %1017 = lshr i32 %852, 16, !dbg !1238
  %1018 = trunc i64 %1015 to i32, !dbg !1239
  %1019 = and i32 %867, 255, !dbg !1239
  %1020 = shl nsw i32 -1, %1019, !dbg !1239
  %1021 = xor i32 %1020, -1, !dbg !1239
  %1022 = and i32 %1018, %1021, !dbg !1239
  tail call void @llvm.dbg.value(metadata i32 %1022, metadata !204, metadata !DIExpression()), !dbg !912
  %1023 = zext nneg i32 %1019 to i64, !dbg !1239
  %1024 = lshr i64 %1015, %1023, !dbg !1239
  tail call void @llvm.dbg.value(metadata i64 %1024, metadata !193, metadata !DIExpression()), !dbg !912
  %1025 = sub i32 %1014, %1019, !dbg !1239
  tail call void @llvm.dbg.value(metadata i32 %1025, metadata !194, metadata !DIExpression()), !dbg !912
  %1026 = add nuw i32 %1022, %1017, !dbg !1240
  tail call void @llvm.dbg.value(metadata i32 %1026, metadata !220, metadata !DIExpression()), !dbg !1191
  %1027 = zext i32 %1026 to i64, !dbg !1241
  %1028 = add nsw i64 %1027, -1, !dbg !1241
  %1029 = ptrtoint ptr %687 to i64, !dbg !1241
  %1030 = sub i64 %10, %1029, !dbg !1241
  %1031 = icmp ult i64 %1028, %1030, !dbg !1241
  br i1 %1031, label %1034, label %1032, !dbg !1243, !prof !329

1032:                                             ; preds = %1012
  %1033 = icmp eq i32 %1026, 0, !dbg !1244
  br i1 %1033, label %1264, label %1280, !dbg !1247, !prof !329

1034:                                             ; preds = %1012
  %1035 = and i64 %1024, 255, !dbg !1248
  %1036 = getelementptr inbounds %struct.deflate_decompressor, ptr %0, i64 0, i32 1, i64 %1035, !dbg !1249
  %1037 = load i32, ptr %1036, align 4, !dbg !1249, !tbaa !302
  tail call void @llvm.dbg.value(metadata i32 %1037, metadata !216, metadata !DIExpression()), !dbg !1191
  %1038 = icmp sgt i32 %1037, -1, !dbg !1250
  br i1 %1038, label %1053, label %1039, !dbg !1252

1039:                                             ; preds = %1034
  %1040 = lshr i64 %1024, 8, !dbg !1253
  tail call void @llvm.dbg.value(metadata i64 %1040, metadata !193, metadata !DIExpression()), !dbg !912
  %1041 = add i32 %1025, -8, !dbg !1253
  tail call void @llvm.dbg.value(metadata i32 %1041, metadata !194, metadata !DIExpression()), !dbg !912
  %1042 = lshr i32 %1037, 8, !dbg !1255
  %1043 = and i32 %1042, 65535, !dbg !1256
  %1044 = trunc i64 %1040 to i32, !dbg !1257
  %1045 = and i32 %1037, 255, !dbg !1257
  %1046 = shl nsw i32 -1, %1045, !dbg !1257
  %1047 = xor i32 %1046, -1, !dbg !1257
  %1048 = and i32 %1047, %1044, !dbg !1257
  %1049 = add nuw i32 %1048, %1043, !dbg !1258
  %1050 = zext i32 %1049 to i64, !dbg !1259
  %1051 = getelementptr inbounds %struct.deflate_decompressor, ptr %0, i64 0, i32 1, i64 %1050, !dbg !1259
  %1052 = load i32, ptr %1051, align 4, !dbg !1259, !tbaa !302
  tail call void @llvm.dbg.value(metadata i32 %1052, metadata !216, metadata !DIExpression()), !dbg !1191
  br label %1053, !dbg !1260

1053:                                             ; preds = %1039, %1034
  %1054 = phi i32 [ %1041, %1039 ], [ %1025, %1034 ], !dbg !1191
  %1055 = phi i32 [ %1052, %1039 ], [ %1037, %1034 ], !dbg !1191
  %1056 = phi i64 [ %1040, %1039 ], [ %1024, %1034 ], !dbg !1191
  tail call void @llvm.dbg.value(metadata i64 %1056, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i32 %1055, metadata !216, metadata !DIExpression()), !dbg !1191
  tail call void @llvm.dbg.value(metadata i32 %1054, metadata !194, metadata !DIExpression()), !dbg !912
  %1057 = and i32 %1055, 255, !dbg !1261
  %1058 = zext nneg i32 %1057 to i64, !dbg !1261
  %1059 = lshr i64 %1056, %1058, !dbg !1261
  tail call void @llvm.dbg.value(metadata i64 %1059, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata !DIArgList(i32 %1054, i32 %1057), metadata !194, metadata !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_minus, DW_OP_stack_value)), !dbg !912
  %1060 = lshr i32 %1055, 8, !dbg !1262
  tail call void @llvm.dbg.value(metadata i32 %1060, metadata !216, metadata !DIExpression()), !dbg !1191
  %1061 = and i32 %1060, 65535, !dbg !1263
  %1062 = trunc i64 %1059 to i32, !dbg !1264
  %1063 = lshr i32 %1055, 24, !dbg !1264
  %1064 = shl nsw i32 -1, %1063, !dbg !1264
  %1065 = xor i32 %1064, -1, !dbg !1264
  %1066 = and i32 %1062, %1065, !dbg !1264
  tail call void @llvm.dbg.value(metadata i32 %1066, metadata !204, metadata !DIExpression()), !dbg !912
  %1067 = zext nneg i32 %1063 to i64, !dbg !1264
  %1068 = lshr i64 %1059, %1067, !dbg !1264
  tail call void @llvm.dbg.value(metadata i64 %1068, metadata !193, metadata !DIExpression()), !dbg !912
  %1069 = add nuw nsw i32 %1063, %1057, !dbg !1264
  %1070 = sub i32 %1054, %1069, !dbg !1264
  tail call void @llvm.dbg.value(metadata i32 %1070, metadata !194, metadata !DIExpression()), !dbg !912
  %1071 = add nuw i32 %1066, %1061, !dbg !1265
  tail call void @llvm.dbg.value(metadata i32 %1071, metadata !221, metadata !DIExpression()), !dbg !1191
  %1072 = zext i32 %1071 to i64, !dbg !1266
  %1073 = sub i64 %1029, %14, !dbg !1266
  %1074 = icmp slt i64 %1073, %1072, !dbg !1266
  br i1 %1074, label %1280, label %1075, !dbg !1268, !prof !334

1075:                                             ; preds = %1053
  %1076 = icmp ugt i32 %1026, 24, !dbg !1269
  %1077 = icmp ult i32 %1071, 8
  %1078 = or i1 %1076, %1077, !dbg !1270
  %1079 = add nuw nsw i64 %1027, 24
  %1080 = icmp ugt i64 %1079, %1030
  %1081 = select i1 %1078, i1 true, i1 %1080, !dbg !1270
  %1082 = sub nsw i64 0, %1072, !dbg !1271
  %1083 = getelementptr i8, ptr %687, i64 %1082, !dbg !1271
  br i1 %1081, label %1092, label %1084, !dbg !1270

1084:                                             ; preds = %1075
  call void @llvm.dbg.value(metadata ptr %1083, metadata !729, metadata !DIExpression()), !dbg !1272
  call void @llvm.dbg.value(metadata ptr %687, metadata !734, metadata !DIExpression()), !dbg !1272
  tail call void @llvm.dbg.value(metadata ptr %1083, metadata !738, metadata !DIExpression()), !dbg !1275
  %1085 = load i64, ptr %1083, align 1, !dbg !1277, !tbaa !746
  tail call void @llvm.dbg.value(metadata i64 %1085, metadata !748, metadata !DIExpression()), !dbg !1278
  tail call void @llvm.dbg.value(metadata ptr %687, metadata !753, metadata !DIExpression()), !dbg !1278
  store i64 %1085, ptr %687, align 1, !dbg !1280, !tbaa !746
  %1086 = getelementptr inbounds i8, ptr %1083, i64 8, !dbg !1281
  %1087 = getelementptr inbounds i8, ptr %687, i64 8, !dbg !1282
  call void @llvm.dbg.value(metadata ptr %1086, metadata !729, metadata !DIExpression()), !dbg !1283
  call void @llvm.dbg.value(metadata ptr %1087, metadata !734, metadata !DIExpression()), !dbg !1283
  tail call void @llvm.dbg.value(metadata ptr %1086, metadata !738, metadata !DIExpression()), !dbg !1285
  %1088 = load i64, ptr %1086, align 1, !dbg !1287, !tbaa !746
  tail call void @llvm.dbg.value(metadata i64 %1088, metadata !748, metadata !DIExpression()), !dbg !1288
  tail call void @llvm.dbg.value(metadata ptr %1087, metadata !753, metadata !DIExpression()), !dbg !1288
  store i64 %1088, ptr %1087, align 1, !dbg !1290, !tbaa !746
  %1089 = getelementptr inbounds i8, ptr %1083, i64 16, !dbg !1291
  %1090 = getelementptr inbounds i8, ptr %687, i64 16, !dbg !1292
  call void @llvm.dbg.value(metadata ptr %1089, metadata !729, metadata !DIExpression()), !dbg !1293
  call void @llvm.dbg.value(metadata ptr %1090, metadata !734, metadata !DIExpression()), !dbg !1293
  tail call void @llvm.dbg.value(metadata ptr %1089, metadata !738, metadata !DIExpression()), !dbg !1295
  %1091 = load i64, ptr %1089, align 1, !dbg !1297, !tbaa !746
  tail call void @llvm.dbg.value(metadata i64 %1091, metadata !748, metadata !DIExpression()), !dbg !1298
  tail call void @llvm.dbg.value(metadata ptr %1090, metadata !753, metadata !DIExpression()), !dbg !1298
  store i64 %1091, ptr %1090, align 1, !dbg !1300, !tbaa !746
  br label %1256, !dbg !1301

1092:                                             ; preds = %1075
  tail call void @llvm.dbg.value(metadata ptr %1083, metadata !222, metadata !DIExpression()), !dbg !1302
  tail call void @llvm.dbg.value(metadata ptr %687, metadata !225, metadata !DIExpression()), !dbg !1302
  %1093 = getelementptr inbounds i8, ptr %687, i64 %1027, !dbg !1303
  tail call void @llvm.dbg.value(metadata ptr %1093, metadata !226, metadata !DIExpression()), !dbg !1302
  %1094 = ptrtoint ptr %1093 to i64, !dbg !1304
  %1095 = sub i64 %10, %1094, !dbg !1304
  %1096 = icmp ugt i64 %1095, 6, !dbg !1304
  br i1 %1096, label %1097, label %1197, !dbg !1305, !prof !329

1097:                                             ; preds = %1092
  br i1 %1077, label %1143, label %1098, !dbg !1306

1098:                                             ; preds = %1097
  call void @llvm.dbg.value(metadata ptr %1083, metadata !729, metadata !DIExpression()), !dbg !1307
  call void @llvm.dbg.value(metadata ptr %687, metadata !734, metadata !DIExpression()), !dbg !1307
  tail call void @llvm.dbg.value(metadata ptr %1083, metadata !738, metadata !DIExpression()), !dbg !1310
  %1099 = load i64, ptr %1083, align 1, !dbg !1312, !tbaa !746
  tail call void @llvm.dbg.value(metadata i64 %1099, metadata !748, metadata !DIExpression()), !dbg !1313
  tail call void @llvm.dbg.value(metadata ptr %687, metadata !753, metadata !DIExpression()), !dbg !1313
  store i64 %1099, ptr %687, align 1, !dbg !1315, !tbaa !746
  tail call void @llvm.dbg.value(metadata ptr %1083, metadata !222, metadata !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value)), !dbg !1302
  tail call void @llvm.dbg.value(metadata ptr %687, metadata !225, metadata !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value)), !dbg !1302
  %1100 = icmp ugt i32 %1026, 8, !dbg !1316
  br i1 %1100, label %1101, label %1256, !dbg !1318

1101:                                             ; preds = %1098
  %1102 = getelementptr i8, ptr %687, i64 8, !dbg !1319
  tail call void @llvm.dbg.value(metadata ptr %1102, metadata !225, metadata !DIExpression()), !dbg !1302
  %1103 = add i64 %1029, 16, !dbg !1320
  %1104 = tail call i64 @llvm.umax.i64(i64 %1094, i64 %1103), !dbg !1320
  %1105 = add i64 %1104, -9, !dbg !1320
  %1106 = sub i64 %1105, %1029, !dbg !1320
  %1107 = lshr i64 %1106, 3, !dbg !1320
  %1108 = add nuw nsw i64 %1107, 1, !dbg !1320
  %1109 = icmp ult i64 %1106, 24, !dbg !1320
  %1110 = icmp ult i32 %1071, 32, !dbg !1320
  %1111 = or i1 %1109, %1110, !dbg !1320
  br i1 %1111, label %1133, label %1112, !dbg !1320

1112:                                             ; preds = %1101
  %1113 = and i64 %1108, 4611686018427387900, !dbg !1320
  %1114 = shl i64 %1113, 3, !dbg !1320
  %1115 = getelementptr i8, ptr %1083, i64 %1114, !dbg !1320
  %1116 = shl i64 %1113, 3, !dbg !1320
  %1117 = getelementptr i8, ptr %1102, i64 %1116, !dbg !1320
  br label %1118, !dbg !1320

1118:                                             ; preds = %1118, %1112
  %1119 = phi i64 [ 0, %1112 ], [ %1129, %1118 ]
  %1120 = shl i64 %1119, 3, !dbg !1320
  %1121 = getelementptr i8, ptr %1083, i64 %1120, !dbg !1320
  %1122 = shl i64 %1119, 3, !dbg !1320
  %1123 = getelementptr i8, ptr %1102, i64 %1122, !dbg !1320
  %1124 = getelementptr inbounds i8, ptr %1121, i64 8, !dbg !1322
  %1125 = getelementptr inbounds i8, ptr %1121, i64 24, !dbg !1323
  %1126 = load <2 x i64>, ptr %1124, align 1, !dbg !1323, !tbaa !746
  %1127 = load <2 x i64>, ptr %1125, align 1, !dbg !1323, !tbaa !746
  %1128 = getelementptr i64, ptr %1123, i64 2, !dbg !1327
  store <2 x i64> %1126, ptr %1123, align 1, !dbg !1327, !tbaa !746
  store <2 x i64> %1127, ptr %1128, align 1, !dbg !1327, !tbaa !746
  %1129 = add nuw i64 %1119, 4
  %1130 = icmp eq i64 %1129, %1113
  br i1 %1130, label %1131, label %1118, !llvm.loop !1329

1131:                                             ; preds = %1118
  %1132 = icmp eq i64 %1108, %1113, !dbg !1331
  br i1 %1132, label %1256, label %1133, !dbg !1331

1133:                                             ; preds = %1101, %1131
  %1134 = phi ptr [ %1083, %1101 ], [ %1115, %1131 ]
  %1135 = phi ptr [ %1102, %1101 ], [ %1117, %1131 ]
  br label %1136, !dbg !1320

1136:                                             ; preds = %1133, %1136
  %1137 = phi ptr [ %1139, %1136 ], [ %1134, %1133 ]
  %1138 = phi ptr [ %1141, %1136 ], [ %1135, %1133 ], !dbg !1322
  %1139 = getelementptr inbounds i8, ptr %1137, i64 8, !dbg !1322
  tail call void @llvm.dbg.value(metadata ptr %1138, metadata !225, metadata !DIExpression()), !dbg !1302
  tail call void @llvm.dbg.value(metadata ptr %1139, metadata !222, metadata !DIExpression()), !dbg !1302
  call void @llvm.dbg.value(metadata ptr %1139, metadata !729, metadata !DIExpression()), !dbg !1332
  call void @llvm.dbg.value(metadata ptr %1138, metadata !734, metadata !DIExpression()), !dbg !1332
  tail call void @llvm.dbg.value(metadata ptr %1139, metadata !738, metadata !DIExpression()), !dbg !1333
  %1140 = load i64, ptr %1139, align 1, !dbg !1323, !tbaa !746
  tail call void @llvm.dbg.value(metadata i64 %1140, metadata !748, metadata !DIExpression()), !dbg !1334
  tail call void @llvm.dbg.value(metadata ptr %1138, metadata !753, metadata !DIExpression()), !dbg !1334
  store i64 %1140, ptr %1138, align 1, !dbg !1327, !tbaa !746
  tail call void @llvm.dbg.value(metadata ptr %1139, metadata !222, metadata !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value)), !dbg !1302
  %1141 = getelementptr inbounds i8, ptr %1138, i64 8, !dbg !1335
  tail call void @llvm.dbg.value(metadata ptr %1141, metadata !225, metadata !DIExpression()), !dbg !1302
  %1142 = icmp ult ptr %1141, %1093, !dbg !1336
  br i1 %1142, label %1136, label %1256, !dbg !1331, !llvm.loop !1337

1143:                                             ; preds = %1097
  %1144 = icmp eq i32 %1071, 1, !dbg !1338
  br i1 %1144, label %1145, label %1183, !dbg !1339

1145:                                             ; preds = %1143
  %1146 = getelementptr inbounds i8, ptr %687, i64 -1, !dbg !1340
  %1147 = load i8, ptr %1146, align 1, !dbg !1341, !tbaa !364
  tail call void @llvm.dbg.value(metadata i8 %1147, metadata !820, metadata !DIExpression()), !dbg !1342
  %1148 = zext i8 %1147 to i64, !dbg !1344
  tail call void @llvm.dbg.value(metadata i64 %1148, metadata !825, metadata !DIExpression()), !dbg !1342
  %1149 = shl nuw nsw i64 %1148, 8, !dbg !1345
  %1150 = or disjoint i64 %1149, %1148, !dbg !1346
  tail call void @llvm.dbg.value(metadata i64 %1150, metadata !825, metadata !DIExpression()), !dbg !1342
  %1151 = shl nuw nsw i64 %1150, 16, !dbg !1347
  %1152 = or disjoint i64 %1151, %1150, !dbg !1348
  tail call void @llvm.dbg.value(metadata i64 %1152, metadata !825, metadata !DIExpression()), !dbg !1342
  %1153 = shl nuw i64 %1152, 32, !dbg !1349
  %1154 = or disjoint i64 %1153, %1152, !dbg !1350
  tail call void @llvm.dbg.value(metadata i64 %1154, metadata !825, metadata !DIExpression()), !dbg !1342
  tail call void @llvm.dbg.value(metadata i64 %1154, metadata !227, metadata !DIExpression()), !dbg !1351
  %1155 = add i64 %1029, 8, !dbg !1352
  %1156 = tail call i64 @llvm.umax.i64(i64 %1094, i64 %1155), !dbg !1352
  %1157 = xor i64 %1029, -1, !dbg !1352
  %1158 = add i64 %1156, %1157, !dbg !1352
  %1159 = lshr i64 %1158, 3, !dbg !1352
  %1160 = add nuw nsw i64 %1159, 1, !dbg !1352
  %1161 = icmp ult i64 %1158, 24, !dbg !1352
  br i1 %1161, label %1177, label %1162, !dbg !1352

1162:                                             ; preds = %1145
  %1163 = and i64 %1160, 4611686018427387900, !dbg !1352
  %1164 = shl i64 %1163, 3, !dbg !1352
  %1165 = getelementptr i8, ptr %687, i64 %1164, !dbg !1352
  %1166 = insertelement <2 x i64> poison, i64 %1154, i64 0, !dbg !1352
  %1167 = shufflevector <2 x i64> %1166, <2 x i64> poison, <2 x i32> zeroinitializer, !dbg !1352
  br label %1168, !dbg !1352

1168:                                             ; preds = %1168, %1162
  %1169 = phi i64 [ 0, %1162 ], [ %1173, %1168 ]
  %1170 = shl i64 %1169, 3, !dbg !1352
  %1171 = getelementptr i8, ptr %687, i64 %1170, !dbg !1352
  %1172 = getelementptr i64, ptr %1171, i64 2, !dbg !1353
  store <2 x i64> %1167, ptr %1171, align 1, !dbg !1353, !tbaa !746
  store <2 x i64> %1167, ptr %1172, align 1, !dbg !1353, !tbaa !746
  %1173 = add nuw i64 %1169, 4
  %1174 = icmp eq i64 %1173, %1163
  br i1 %1174, label %1175, label %1168, !llvm.loop !1356

1175:                                             ; preds = %1168
  %1176 = icmp eq i64 %1160, %1163, !dbg !1358
  br i1 %1176, label %1256, label %1177, !dbg !1358

1177:                                             ; preds = %1145, %1175
  %1178 = phi ptr [ %687, %1145 ], [ %1165, %1175 ]
  br label %1179, !dbg !1352

1179:                                             ; preds = %1177, %1179
  %1180 = phi ptr [ %1181, %1179 ], [ %1178, %1177 ], !dbg !1302
  tail call void @llvm.dbg.value(metadata ptr %1180, metadata !225, metadata !DIExpression()), !dbg !1302
  tail call void @llvm.dbg.value(metadata ptr poison, metadata !222, metadata !DIExpression()), !dbg !1302
  tail call void @llvm.dbg.value(metadata i64 %1154, metadata !748, metadata !DIExpression()), !dbg !1359
  tail call void @llvm.dbg.value(metadata ptr %1180, metadata !753, metadata !DIExpression()), !dbg !1359
  store i64 %1154, ptr %1180, align 1, !dbg !1353, !tbaa !746
  tail call void @llvm.dbg.value(metadata ptr poison, metadata !222, metadata !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value)), !dbg !1302
  %1181 = getelementptr inbounds i8, ptr %1180, i64 8, !dbg !1360
  tail call void @llvm.dbg.value(metadata ptr %1181, metadata !225, metadata !DIExpression()), !dbg !1302
  %1182 = icmp ult ptr %1181, %1093, !dbg !1361
  br i1 %1182, label %1179, label %1256, !dbg !1358, !llvm.loop !1362

1183:                                             ; preds = %1143
  %1184 = getelementptr inbounds i8, ptr %1083, i64 1, !dbg !1363
  tail call void @llvm.dbg.value(metadata ptr %1184, metadata !222, metadata !DIExpression()), !dbg !1302
  %1185 = load i8, ptr %1083, align 1, !dbg !1365, !tbaa !364
  %1186 = getelementptr inbounds i8, ptr %687, i64 1, !dbg !1366
  tail call void @llvm.dbg.value(metadata ptr %1186, metadata !225, metadata !DIExpression()), !dbg !1302
  store i8 %1185, ptr %687, align 1, !dbg !1367, !tbaa !364
  %1187 = getelementptr i8, ptr %1083, i64 2, !dbg !1368
  tail call void @llvm.dbg.value(metadata ptr %1187, metadata !222, metadata !DIExpression()), !dbg !1302
  %1188 = load i8, ptr %1184, align 1, !dbg !1369, !tbaa !364
  %1189 = getelementptr i8, ptr %687, i64 2, !dbg !1370
  tail call void @llvm.dbg.value(metadata ptr %1189, metadata !225, metadata !DIExpression()), !dbg !1302
  store i8 %1188, ptr %1186, align 1, !dbg !1371, !tbaa !364
  br label %1190, !dbg !1372

1190:                                             ; preds = %1190, %1183
  %1191 = phi ptr [ %1187, %1183 ], [ %1193, %1190 ], !dbg !1373
  %1192 = phi ptr [ %1189, %1183 ], [ %1195, %1190 ], !dbg !1373
  tail call void @llvm.dbg.value(metadata ptr %1192, metadata !225, metadata !DIExpression()), !dbg !1302
  tail call void @llvm.dbg.value(metadata ptr %1191, metadata !222, metadata !DIExpression()), !dbg !1302
  %1193 = getelementptr inbounds i8, ptr %1191, i64 1, !dbg !1374
  tail call void @llvm.dbg.value(metadata ptr %1193, metadata !222, metadata !DIExpression()), !dbg !1302
  %1194 = load i8, ptr %1191, align 1, !dbg !1376, !tbaa !364
  %1195 = getelementptr inbounds i8, ptr %1192, i64 1, !dbg !1377
  tail call void @llvm.dbg.value(metadata ptr %1195, metadata !225, metadata !DIExpression()), !dbg !1302
  store i8 %1194, ptr %1192, align 1, !dbg !1378, !tbaa !364
  %1196 = icmp ult ptr %1195, %1093, !dbg !1379
  br i1 %1196, label %1190, label %1256, !dbg !1380, !llvm.loop !1381

1197:                                             ; preds = %1092
  %1198 = getelementptr inbounds i8, ptr %1083, i64 1, !dbg !1383
  tail call void @llvm.dbg.value(metadata ptr %1198, metadata !222, metadata !DIExpression()), !dbg !1302
  %1199 = load i8, ptr %1083, align 1, !dbg !1385, !tbaa !364
  %1200 = getelementptr inbounds i8, ptr %687, i64 1, !dbg !1386
  tail call void @llvm.dbg.value(metadata ptr %1200, metadata !225, metadata !DIExpression()), !dbg !1302
  store i8 %1199, ptr %687, align 1, !dbg !1387, !tbaa !364
  %1201 = getelementptr i8, ptr %1083, i64 2, !dbg !1388
  tail call void @llvm.dbg.value(metadata ptr %1201, metadata !222, metadata !DIExpression()), !dbg !1302
  %1202 = load i8, ptr %1198, align 1, !dbg !1389, !tbaa !364
  %1203 = getelementptr i8, ptr %687, i64 2, !dbg !1390
  tail call void @llvm.dbg.value(metadata ptr %1203, metadata !225, metadata !DIExpression()), !dbg !1302
  store i8 %1202, ptr %1200, align 1, !dbg !1391, !tbaa !364
  %1204 = add i64 %1029, 3, !dbg !1392
  %1205 = tail call i64 @llvm.umax.i64(i64 %1094, i64 %1204), !dbg !1392
  %1206 = add i64 %1205, -2, !dbg !1392
  %1207 = sub i64 %1206, %1029, !dbg !1392
  %1208 = icmp ult i64 %1207, 8, !dbg !1392
  %1209 = icmp ult i32 %1071, 32, !dbg !1392
  %1210 = or i1 %1208, %1209, !dbg !1392
  br i1 %1210, label %1246, label %1211, !dbg !1392

1211:                                             ; preds = %1197
  %1212 = icmp ult i64 %1207, 32, !dbg !1392
  br i1 %1212, label %1232, label %1213, !dbg !1392

1213:                                             ; preds = %1211
  %1214 = and i64 %1207, -32, !dbg !1392
  br label %1215, !dbg !1392

1215:                                             ; preds = %1215, %1213
  %1216 = phi i64 [ 0, %1213 ], [ %1223, %1215 ]
  %1217 = getelementptr i8, ptr %1201, i64 %1216, !dbg !1392
  %1218 = getelementptr i8, ptr %1203, i64 %1216, !dbg !1392
  %1219 = getelementptr i8, ptr %1217, i64 16, !dbg !1393
  %1220 = load <16 x i8>, ptr %1217, align 1, !dbg !1393, !tbaa !364
  %1221 = load <16 x i8>, ptr %1219, align 1, !dbg !1393, !tbaa !364
  %1222 = getelementptr i8, ptr %1218, i64 16, !dbg !1395
  store <16 x i8> %1220, ptr %1218, align 1, !dbg !1395, !tbaa !364
  store <16 x i8> %1221, ptr %1222, align 1, !dbg !1395, !tbaa !364
  %1223 = add nuw i64 %1216, 32
  %1224 = icmp eq i64 %1223, %1214
  br i1 %1224, label %1225, label %1215, !llvm.loop !1396

1225:                                             ; preds = %1215
  %1226 = icmp eq i64 %1207, %1214, !dbg !1398
  br i1 %1226, label %1256, label %1227, !dbg !1398

1227:                                             ; preds = %1225
  %1228 = getelementptr i8, ptr %1203, i64 %1214, !dbg !1392
  %1229 = getelementptr i8, ptr %1201, i64 %1214, !dbg !1392
  %1230 = and i64 %1207, 24, !dbg !1392
  %1231 = icmp eq i64 %1230, 0, !dbg !1392
  br i1 %1231, label %1246, label %1232, !dbg !1392

1232:                                             ; preds = %1211, %1227
  %1233 = phi i64 [ %1214, %1227 ], [ 0, %1211 ]
  %1234 = and i64 %1207, -8, !dbg !1392
  %1235 = getelementptr i8, ptr %1201, i64 %1234, !dbg !1392
  %1236 = getelementptr i8, ptr %1203, i64 %1234, !dbg !1392
  br label %1237, !dbg !1392

1237:                                             ; preds = %1237, %1232
  %1238 = phi i64 [ %1233, %1232 ], [ %1242, %1237 ]
  %1239 = getelementptr i8, ptr %1201, i64 %1238, !dbg !1392
  %1240 = getelementptr i8, ptr %1203, i64 %1238, !dbg !1392
  %1241 = load <8 x i8>, ptr %1239, align 1, !dbg !1393, !tbaa !364
  store <8 x i8> %1241, ptr %1240, align 1, !dbg !1395, !tbaa !364
  %1242 = add nuw i64 %1238, 8
  %1243 = icmp eq i64 %1242, %1234
  br i1 %1243, label %1244, label %1237, !llvm.loop !1399

1244:                                             ; preds = %1237
  %1245 = icmp eq i64 %1207, %1234, !dbg !1398
  br i1 %1245, label %1256, label %1246, !dbg !1398

1246:                                             ; preds = %1197, %1227, %1244
  %1247 = phi ptr [ %1201, %1197 ], [ %1229, %1227 ], [ %1235, %1244 ]
  %1248 = phi ptr [ %1203, %1197 ], [ %1228, %1227 ], [ %1236, %1244 ]
  br label %1249, !dbg !1392

1249:                                             ; preds = %1246, %1249
  %1250 = phi ptr [ %1252, %1249 ], [ %1247, %1246 ], !dbg !1400
  %1251 = phi ptr [ %1254, %1249 ], [ %1248, %1246 ], !dbg !1400
  tail call void @llvm.dbg.value(metadata ptr %1251, metadata !225, metadata !DIExpression()), !dbg !1302
  tail call void @llvm.dbg.value(metadata ptr %1250, metadata !222, metadata !DIExpression()), !dbg !1302
  %1252 = getelementptr inbounds i8, ptr %1250, i64 1, !dbg !1401
  tail call void @llvm.dbg.value(metadata ptr %1252, metadata !222, metadata !DIExpression()), !dbg !1302
  %1253 = load i8, ptr %1250, align 1, !dbg !1393, !tbaa !364
  %1254 = getelementptr inbounds i8, ptr %1251, i64 1, !dbg !1402
  tail call void @llvm.dbg.value(metadata ptr %1254, metadata !225, metadata !DIExpression()), !dbg !1302
  store i8 %1253, ptr %1251, align 1, !dbg !1395, !tbaa !364
  %1255 = icmp ult ptr %1254, %1093, !dbg !1403
  br i1 %1255, label %1249, label %1256, !dbg !1398, !llvm.loop !1404

1256:                                             ; preds = %1249, %1136, %1190, %1179, %1225, %1244, %1131, %1175, %1098, %1084
  %1257 = getelementptr inbounds i8, ptr %687, i64 %1027, !dbg !1405
  tail call void @llvm.dbg.value(metadata ptr %1257, metadata !189, metadata !DIExpression()), !dbg !912
  br label %1258, !dbg !1406

1258:                                             ; preds = %1256, %862
  %1259 = phi i64 [ %828, %862 ], [ %1013, %1256 ]
  %1260 = phi i32 [ %857, %862 ], [ %1070, %1256 ]
  %1261 = phi i64 [ %856, %862 ], [ %1068, %1256 ]
  %1262 = phi ptr [ %831, %862 ], [ %1016, %1256 ]
  %1263 = phi ptr [ %865, %862 ], [ %1257, %1256 ]
  br label %682, !dbg !912, !llvm.loop !1407

1264:                                             ; preds = %1032, %666
  %1265 = phi i64 [ %163, %666 ], [ %1013, %1032 ], !dbg !916
  %1266 = phi i32 [ 0, %666 ], [ %1025, %1032 ], !dbg !912
  %1267 = phi i64 [ 0, %666 ], [ %1024, %1032 ], !dbg !912
  %1268 = phi ptr [ %667, %666 ], [ %1016, %1032 ], !dbg !912
  %1269 = phi ptr [ %668, %666 ], [ %687, %1032 ], !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %1269, metadata !189, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata ptr %1268, metadata !191, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %1267, metadata !193, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i32 %1266, metadata !194, metadata !DIExpression()), !dbg !912
  tail call void @llvm.dbg.value(metadata i64 %1265, metadata !195, metadata !DIExpression()), !dbg !912
  call void @llvm.dbg.label(metadata !233), !dbg !1410
  %1270 = and i64 %165, 1, !dbg !1411
  %1271 = icmp eq i64 %1270, 0, !dbg !1411
  br i1 %1271, label %19, label %1272, !dbg !1413

1272:                                             ; preds = %1264
  %1273 = icmp eq ptr %5, null, !dbg !1414
  br i1 %1273, label %1277, label %1274, !dbg !1416

1274:                                             ; preds = %1272
  %1275 = ptrtoint ptr %1269 to i64, !dbg !1417
  %1276 = sub i64 %1275, %14, !dbg !1417
  store i64 %1276, ptr %5, align 8, !dbg !1419, !tbaa !904
  br label %1279, !dbg !1420

1277:                                             ; preds = %1272
  %1278 = icmp eq ptr %1269, %7, !dbg !1421
  br i1 %1278, label %1279, label %1280, !dbg !1424

1279:                                             ; preds = %1277, %1274
  br label %1280, !dbg !1425

1280:                                             ; preds = %1032, %389, %680, %670, %162, %662, %657, %650, %641, %558, %1053, %860, %1277, %1279
  %1281 = phi i32 [ 0, %1279 ], [ 2, %1277 ], [ 3, %860 ], [ 1, %1053 ], [ 1, %558 ], [ 3, %1032 ], [ 1, %389 ], [ 1, %680 ], [ 1, %670 ], [ 1, %162 ], [ 1, %662 ], [ 3, %657 ], [ 1, %650 ], [ 1, %641 ], !dbg !912
  ret i32 %1281, !dbg !1426
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.label(metadata) #7

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #8

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #9

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define internal fastcc noundef zeroext i1 @build_decode_table(ptr nocapture noundef writeonly %0, ptr nocapture noundef readonly %1, i32 noundef %2, ptr nocapture noundef readonly %3, i32 noundef %4, i32 noundef %5, ptr nocapture noundef %6) unnamed_addr #10 !dbg !1427 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !1437, metadata !DIExpression()), !dbg !1473
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !1438, metadata !DIExpression()), !dbg !1473
  tail call void @llvm.dbg.value(metadata i32 %2, metadata !1439, metadata !DIExpression()), !dbg !1473
  tail call void @llvm.dbg.value(metadata ptr %3, metadata !1440, metadata !DIExpression()), !dbg !1473
  tail call void @llvm.dbg.value(metadata i32 %4, metadata !1441, metadata !DIExpression()), !dbg !1473
  tail call void @llvm.dbg.value(metadata i32 %5, metadata !1442, metadata !DIExpression()), !dbg !1473
  tail call void @llvm.dbg.value(metadata ptr %6, metadata !1443, metadata !DIExpression()), !dbg !1473
  tail call void @llvm.dbg.value(metadata ptr %6, metadata !1444, metadata !DIExpression()), !dbg !1473
  %8 = add i32 %5, 1, !dbg !1474
  %9 = zext i32 %8 to i64, !dbg !1475
  tail call void @llvm.dbg.value(metadata ptr %16, metadata !1446, metadata !DIExpression()), !dbg !1473
  %10 = shl nuw nsw i32 %8, 1, !dbg !1476
  %11 = zext nneg i32 %10 to i64, !dbg !1477
  tail call void @llvm.dbg.value(metadata ptr %17, metadata !1447, metadata !DIExpression()), !dbg !1473
  tail call void @llvm.dbg.value(metadata i32 0, metadata !1453, metadata !DIExpression()), !dbg !1473
  tail call void @llvm.dbg.value(metadata i32 -1, metadata !1454, metadata !DIExpression()), !dbg !1473
  tail call void @llvm.dbg.value(metadata i32 0, metadata !1455, metadata !DIExpression()), !dbg !1473
  tail call void @llvm.dbg.value(metadata i32 %4, metadata !1456, metadata !DIExpression()), !dbg !1473
  tail call void @llvm.dbg.value(metadata i32 0, metadata !1457, metadata !DIExpression()), !dbg !1473
  %12 = shl nuw nsw i32 1, %4, !dbg !1478
  tail call void @llvm.dbg.value(metadata i32 %18, metadata !1458, metadata !DIExpression()), !dbg !1473
  tail call void @llvm.dbg.value(metadata i32 0, metadata !1448, metadata !DIExpression()), !dbg !1473
  %13 = zext i32 %5 to i64, !dbg !1479
  %14 = shl nuw nsw i64 %13, 1, !dbg !1479
  %15 = add nuw nsw i64 %14, 2, !dbg !1479
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 2 dereferenceable(1) %6, i8 0, i64 %15, i1 false), !dbg !1481, !tbaa !1483
  tail call void @llvm.dbg.value(metadata i64 poison, metadata !1448, metadata !DIExpression()), !dbg !1473
  %16 = getelementptr inbounds i16, ptr %6, i64 %9, !dbg !1475
  %17 = getelementptr inbounds i16, ptr %6, i64 %11, !dbg !1477
  %18 = add nsw i32 %12, -1, !dbg !1484
  tail call void @llvm.dbg.value(metadata i32 0, metadata !1449, metadata !DIExpression()), !dbg !1473
  %19 = icmp eq i32 %2, 0, !dbg !1485
  br i1 %19, label %74, label %20, !dbg !1488

20:                                               ; preds = %7
  %21 = zext i32 %2 to i64, !dbg !1485
  %22 = and i64 %21, 3, !dbg !1488
  %23 = icmp ult i32 %2, 4, !dbg !1488
  br i1 %23, label %59, label %24, !dbg !1488

24:                                               ; preds = %20
  %25 = and i64 %21, 4294967292, !dbg !1488
  br label %26, !dbg !1488

26:                                               ; preds = %26, %24
  %27 = phi i64 [ 0, %24 ], [ %56, %26 ]
  %28 = phi i64 [ 0, %24 ], [ %57, %26 ]
  tail call void @llvm.dbg.value(metadata i64 %27, metadata !1449, metadata !DIExpression()), !dbg !1473
  %29 = getelementptr inbounds i8, ptr %1, i64 %27, !dbg !1489
  %30 = load i8, ptr %29, align 1, !dbg !1489, !tbaa !364
  %31 = zext i8 %30 to i64, !dbg !1490
  %32 = getelementptr inbounds i16, ptr %6, i64 %31, !dbg !1490
  %33 = load i16, ptr %32, align 2, !dbg !1491, !tbaa !1483
  %34 = add i16 %33, 1, !dbg !1491
  store i16 %34, ptr %32, align 2, !dbg !1491, !tbaa !1483
  %35 = or disjoint i64 %27, 1, !dbg !1492
  tail call void @llvm.dbg.value(metadata i64 %35, metadata !1449, metadata !DIExpression()), !dbg !1473
  tail call void @llvm.dbg.value(metadata i64 %35, metadata !1449, metadata !DIExpression()), !dbg !1473
  %36 = getelementptr inbounds i8, ptr %1, i64 %35, !dbg !1489
  %37 = load i8, ptr %36, align 1, !dbg !1489, !tbaa !364
  %38 = zext i8 %37 to i64, !dbg !1490
  %39 = getelementptr inbounds i16, ptr %6, i64 %38, !dbg !1490
  %40 = load i16, ptr %39, align 2, !dbg !1491, !tbaa !1483
  %41 = add i16 %40, 1, !dbg !1491
  store i16 %41, ptr %39, align 2, !dbg !1491, !tbaa !1483
  %42 = or disjoint i64 %27, 2, !dbg !1492
  tail call void @llvm.dbg.value(metadata i64 %42, metadata !1449, metadata !DIExpression()), !dbg !1473
  tail call void @llvm.dbg.value(metadata i64 %42, metadata !1449, metadata !DIExpression()), !dbg !1473
  %43 = getelementptr inbounds i8, ptr %1, i64 %42, !dbg !1489
  %44 = load i8, ptr %43, align 1, !dbg !1489, !tbaa !364
  %45 = zext i8 %44 to i64, !dbg !1490
  %46 = getelementptr inbounds i16, ptr %6, i64 %45, !dbg !1490
  %47 = load i16, ptr %46, align 2, !dbg !1491, !tbaa !1483
  %48 = add i16 %47, 1, !dbg !1491
  store i16 %48, ptr %46, align 2, !dbg !1491, !tbaa !1483
  %49 = or disjoint i64 %27, 3, !dbg !1492
  tail call void @llvm.dbg.value(metadata i64 %49, metadata !1449, metadata !DIExpression()), !dbg !1473
  tail call void @llvm.dbg.value(metadata i64 %49, metadata !1449, metadata !DIExpression()), !dbg !1473
  %50 = getelementptr inbounds i8, ptr %1, i64 %49, !dbg !1489
  %51 = load i8, ptr %50, align 1, !dbg !1489, !tbaa !364
  %52 = zext i8 %51 to i64, !dbg !1490
  %53 = getelementptr inbounds i16, ptr %6, i64 %52, !dbg !1490
  %54 = load i16, ptr %53, align 2, !dbg !1491, !tbaa !1483
  %55 = add i16 %54, 1, !dbg !1491
  store i16 %55, ptr %53, align 2, !dbg !1491, !tbaa !1483
  %56 = add nuw nsw i64 %27, 4, !dbg !1492
  tail call void @llvm.dbg.value(metadata i64 %56, metadata !1449, metadata !DIExpression()), !dbg !1473
  %57 = add i64 %28, 4, !dbg !1488
  %58 = icmp eq i64 %57, %25, !dbg !1488
  br i1 %58, label %59, label %26, !dbg !1488, !llvm.loop !1493

59:                                               ; preds = %26, %20
  %60 = phi i64 [ 0, %20 ], [ %56, %26 ]
  %61 = icmp eq i64 %22, 0, !dbg !1488
  br i1 %61, label %74, label %62, !dbg !1488

62:                                               ; preds = %59, %62
  %63 = phi i64 [ %71, %62 ], [ %60, %59 ]
  %64 = phi i64 [ %72, %62 ], [ 0, %59 ]
  tail call void @llvm.dbg.value(metadata i64 %63, metadata !1449, metadata !DIExpression()), !dbg !1473
  %65 = getelementptr inbounds i8, ptr %1, i64 %63, !dbg !1489
  %66 = load i8, ptr %65, align 1, !dbg !1489, !tbaa !364
  %67 = zext i8 %66 to i64, !dbg !1490
  %68 = getelementptr inbounds i16, ptr %6, i64 %67, !dbg !1490
  %69 = load i16, ptr %68, align 2, !dbg !1491, !tbaa !1483
  %70 = add i16 %69, 1, !dbg !1491
  store i16 %70, ptr %68, align 2, !dbg !1491, !tbaa !1483
  %71 = add nuw nsw i64 %63, 1, !dbg !1492
  tail call void @llvm.dbg.value(metadata i64 %71, metadata !1449, metadata !DIExpression()), !dbg !1473
  %72 = add i64 %64, 1, !dbg !1488
  %73 = icmp eq i64 %72, %22, !dbg !1488
  br i1 %73, label %74, label %62, !dbg !1488, !llvm.loop !1495

74:                                               ; preds = %59, %62, %7
  store i16 0, ptr %16, align 2, !dbg !1497, !tbaa !1483
  tail call void @llvm.dbg.value(metadata i32 0, metadata !1448, metadata !DIExpression()), !dbg !1473
  %75 = icmp eq i32 %5, 0, !dbg !1498
  br i1 %75, label %96, label %76, !dbg !1501

76:                                               ; preds = %74
  %77 = and i64 %13, 3, !dbg !1501
  %78 = icmp ult i32 %5, 4, !dbg !1501
  br i1 %78, label %81, label %79, !dbg !1501

79:                                               ; preds = %76
  %80 = and i64 %13, 4294967292, !dbg !1501
  br label %103, !dbg !1501

81:                                               ; preds = %103, %76
  %82 = phi i16 [ 0, %76 ], [ %124, %103 ]
  %83 = phi i64 [ 0, %76 ], [ %125, %103 ]
  %84 = icmp eq i64 %77, 0, !dbg !1501
  br i1 %84, label %96, label %85, !dbg !1501

85:                                               ; preds = %81, %85
  %86 = phi i16 [ %91, %85 ], [ %82, %81 ], !dbg !1502
  %87 = phi i64 [ %92, %85 ], [ %83, %81 ]
  %88 = phi i64 [ %94, %85 ], [ 0, %81 ]
  tail call void @llvm.dbg.value(metadata i64 %87, metadata !1448, metadata !DIExpression()), !dbg !1473
  %89 = getelementptr inbounds i16, ptr %6, i64 %87, !dbg !1503
  %90 = load i16, ptr %89, align 2, !dbg !1503, !tbaa !1483
  %91 = add i16 %90, %86, !dbg !1504
  %92 = add nuw nsw i64 %87, 1, !dbg !1505
  %93 = getelementptr inbounds i16, ptr %16, i64 %92, !dbg !1506
  store i16 %91, ptr %93, align 2, !dbg !1507, !tbaa !1483
  tail call void @llvm.dbg.value(metadata i64 %92, metadata !1448, metadata !DIExpression()), !dbg !1473
  %94 = add i64 %88, 1, !dbg !1501
  %95 = icmp eq i64 %94, %77, !dbg !1501
  br i1 %95, label %96, label %85, !dbg !1501, !llvm.loop !1508

96:                                               ; preds = %81, %85, %74
  tail call void @llvm.dbg.value(metadata i32 0, metadata !1449, metadata !DIExpression()), !dbg !1473
  br i1 %19, label %142, label %97, !dbg !1509

97:                                               ; preds = %96
  %98 = zext i32 %2 to i64, !dbg !1511
  %99 = and i64 %98, 1, !dbg !1509
  %100 = icmp eq i32 %2, 1, !dbg !1509
  br i1 %100, label %129, label %101, !dbg !1509

101:                                              ; preds = %97
  %102 = and i64 %98, 4294967294, !dbg !1509
  br label %143, !dbg !1509

103:                                              ; preds = %103, %79
  %104 = phi i16 [ 0, %79 ], [ %124, %103 ], !dbg !1502
  %105 = phi i64 [ 0, %79 ], [ %125, %103 ]
  %106 = phi i64 [ 0, %79 ], [ %127, %103 ]
  tail call void @llvm.dbg.value(metadata i64 %105, metadata !1448, metadata !DIExpression()), !dbg !1473
  %107 = getelementptr inbounds i16, ptr %6, i64 %105, !dbg !1503
  %108 = load i16, ptr %107, align 2, !dbg !1503, !tbaa !1483
  %109 = add i16 %108, %104, !dbg !1504
  %110 = or disjoint i64 %105, 1, !dbg !1505
  %111 = getelementptr inbounds i16, ptr %16, i64 %110, !dbg !1506
  store i16 %109, ptr %111, align 2, !dbg !1507, !tbaa !1483
  tail call void @llvm.dbg.value(metadata i64 %110, metadata !1448, metadata !DIExpression()), !dbg !1473
  tail call void @llvm.dbg.value(metadata i64 %110, metadata !1448, metadata !DIExpression()), !dbg !1473
  %112 = getelementptr inbounds i16, ptr %6, i64 %110, !dbg !1503
  %113 = load i16, ptr %112, align 2, !dbg !1503, !tbaa !1483
  %114 = add i16 %113, %109, !dbg !1504
  %115 = or disjoint i64 %105, 2, !dbg !1505
  %116 = getelementptr inbounds i16, ptr %16, i64 %115, !dbg !1506
  store i16 %114, ptr %116, align 2, !dbg !1507, !tbaa !1483
  tail call void @llvm.dbg.value(metadata i64 %115, metadata !1448, metadata !DIExpression()), !dbg !1473
  tail call void @llvm.dbg.value(metadata i64 %115, metadata !1448, metadata !DIExpression()), !dbg !1473
  %117 = getelementptr inbounds i16, ptr %6, i64 %115, !dbg !1503
  %118 = load i16, ptr %117, align 2, !dbg !1503, !tbaa !1483
  %119 = add i16 %118, %114, !dbg !1504
  %120 = or disjoint i64 %105, 3, !dbg !1505
  %121 = getelementptr inbounds i16, ptr %16, i64 %120, !dbg !1506
  store i16 %119, ptr %121, align 2, !dbg !1507, !tbaa !1483
  tail call void @llvm.dbg.value(metadata i64 %120, metadata !1448, metadata !DIExpression()), !dbg !1473
  tail call void @llvm.dbg.value(metadata i64 %120, metadata !1448, metadata !DIExpression()), !dbg !1473
  %122 = getelementptr inbounds i16, ptr %6, i64 %120, !dbg !1503
  %123 = load i16, ptr %122, align 2, !dbg !1503, !tbaa !1483
  %124 = add i16 %123, %119, !dbg !1504
  %125 = add nuw nsw i64 %105, 4, !dbg !1505
  %126 = getelementptr inbounds i16, ptr %16, i64 %125, !dbg !1506
  store i16 %124, ptr %126, align 2, !dbg !1507, !tbaa !1483
  tail call void @llvm.dbg.value(metadata i64 %125, metadata !1448, metadata !DIExpression()), !dbg !1473
  %127 = add i64 %106, 4, !dbg !1501
  %128 = icmp eq i64 %127, %80, !dbg !1501
  br i1 %128, label %81, label %103, !dbg !1501, !llvm.loop !1513

129:                                              ; preds = %143, %97
  %130 = phi i64 [ 0, %97 ], [ %165, %143 ]
  %131 = icmp eq i64 %99, 0, !dbg !1509
  br i1 %131, label %142, label %132, !dbg !1509

132:                                              ; preds = %129
  tail call void @llvm.dbg.value(metadata i64 %130, metadata !1449, metadata !DIExpression()), !dbg !1473
  %133 = trunc i64 %130 to i16, !dbg !1515
  %134 = getelementptr inbounds i8, ptr %1, i64 %130, !dbg !1516
  %135 = load i8, ptr %134, align 1, !dbg !1516, !tbaa !364
  %136 = zext i8 %135 to i64, !dbg !1517
  %137 = getelementptr inbounds i16, ptr %16, i64 %136, !dbg !1517
  %138 = load i16, ptr %137, align 2, !dbg !1518, !tbaa !1483
  %139 = add i16 %138, 1, !dbg !1518
  store i16 %139, ptr %137, align 2, !dbg !1518, !tbaa !1483
  %140 = zext i16 %138 to i64, !dbg !1519
  %141 = getelementptr inbounds i16, ptr %17, i64 %140, !dbg !1519
  store i16 %133, ptr %141, align 2, !dbg !1520, !tbaa !1483
  tail call void @llvm.dbg.value(metadata i64 %130, metadata !1449, metadata !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value)), !dbg !1473
  br label %142, !dbg !1521

142:                                              ; preds = %132, %129, %96
  tail call void @llvm.dbg.value(metadata i32 1, metadata !1448, metadata !DIExpression()), !dbg !1473
  tail call void @llvm.dbg.value(metadata i32 1, metadata !1450, metadata !DIExpression()), !dbg !1473
  br i1 %75, label %182, label %171, !dbg !1521

143:                                              ; preds = %143, %101
  %144 = phi i64 [ 0, %101 ], [ %165, %143 ]
  %145 = phi i64 [ 0, %101 ], [ %166, %143 ]
  tail call void @llvm.dbg.value(metadata i64 %144, metadata !1449, metadata !DIExpression()), !dbg !1473
  %146 = trunc i64 %144 to i16, !dbg !1515
  %147 = getelementptr inbounds i8, ptr %1, i64 %144, !dbg !1516
  %148 = load i8, ptr %147, align 1, !dbg !1516, !tbaa !364
  %149 = zext i8 %148 to i64, !dbg !1517
  %150 = getelementptr inbounds i16, ptr %16, i64 %149, !dbg !1517
  %151 = load i16, ptr %150, align 2, !dbg !1518, !tbaa !1483
  %152 = add i16 %151, 1, !dbg !1518
  store i16 %152, ptr %150, align 2, !dbg !1518, !tbaa !1483
  %153 = zext i16 %151 to i64, !dbg !1519
  %154 = getelementptr inbounds i16, ptr %17, i64 %153, !dbg !1519
  store i16 %146, ptr %154, align 2, !dbg !1520, !tbaa !1483
  %155 = or disjoint i64 %144, 1, !dbg !1523
  tail call void @llvm.dbg.value(metadata i64 %155, metadata !1449, metadata !DIExpression()), !dbg !1473
  tail call void @llvm.dbg.value(metadata i64 %155, metadata !1449, metadata !DIExpression()), !dbg !1473
  %156 = trunc i64 %155 to i16, !dbg !1515
  %157 = getelementptr inbounds i8, ptr %1, i64 %155, !dbg !1516
  %158 = load i8, ptr %157, align 1, !dbg !1516, !tbaa !364
  %159 = zext i8 %158 to i64, !dbg !1517
  %160 = getelementptr inbounds i16, ptr %16, i64 %159, !dbg !1517
  %161 = load i16, ptr %160, align 2, !dbg !1518, !tbaa !1483
  %162 = add i16 %161, 1, !dbg !1518
  store i16 %162, ptr %160, align 2, !dbg !1518, !tbaa !1483
  %163 = zext i16 %161 to i64, !dbg !1519
  %164 = getelementptr inbounds i16, ptr %17, i64 %163, !dbg !1519
  store i16 %156, ptr %164, align 2, !dbg !1520, !tbaa !1483
  %165 = add nuw nsw i64 %144, 2, !dbg !1523
  tail call void @llvm.dbg.value(metadata i64 %165, metadata !1449, metadata !DIExpression()), !dbg !1473
  %166 = add i64 %145, 2, !dbg !1509
  %167 = icmp eq i64 %166, %102, !dbg !1509
  br i1 %167, label %129, label %143, !dbg !1509, !llvm.loop !1524

168:                                              ; preds = %171
  %169 = add nuw nsw i64 %172, 1, !dbg !1526
  tail call void @llvm.dbg.value(metadata i64 %169, metadata !1448, metadata !DIExpression()), !dbg !1473
  tail call void @llvm.dbg.value(metadata i32 %178, metadata !1450, metadata !DIExpression()), !dbg !1473
  %170 = icmp eq i64 %169, %9, !dbg !1528
  br i1 %170, label %180, label %171, !dbg !1521, !llvm.loop !1529

171:                                              ; preds = %142, %168
  %172 = phi i64 [ %169, %168 ], [ 1, %142 ]
  %173 = phi i32 [ %178, %168 ], [ 1, %142 ]
  tail call void @llvm.dbg.value(metadata i64 %172, metadata !1448, metadata !DIExpression()), !dbg !1473
  tail call void @llvm.dbg.value(metadata i32 %173, metadata !1450, metadata !DIExpression()), !dbg !1473
  %174 = shl i32 %173, 1, !dbg !1531
  tail call void @llvm.dbg.value(metadata i32 %174, metadata !1450, metadata !DIExpression()), !dbg !1473
  %175 = getelementptr inbounds i16, ptr %6, i64 %172, !dbg !1533
  %176 = load i16, ptr %175, align 2, !dbg !1533, !tbaa !1483
  %177 = zext i16 %176 to i32, !dbg !1533
  %178 = sub nsw i32 %174, %177, !dbg !1534
  tail call void @llvm.dbg.value(metadata i32 %178, metadata !1450, metadata !DIExpression()), !dbg !1473
  %179 = icmp slt i32 %178, 0, !dbg !1535
  tail call void @llvm.dbg.value(metadata i64 %172, metadata !1448, metadata !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value)), !dbg !1473
  br i1 %179, label %321, label %168, !dbg !1537, !prof !334

180:                                              ; preds = %168
  %181 = icmp eq i32 %178, 0, !dbg !1538
  br i1 %181, label %219, label %182, !dbg !1539, !prof !1540

182:                                              ; preds = %142, %180
  %183 = phi i32 [ %178, %180 ], [ 1, %142 ]
  %184 = load i32, ptr %3, align 4, !dbg !1541, !tbaa !302
  tail call void @llvm.dbg.value(metadata i32 %184, metadata !1542, metadata !DIExpression()), !dbg !1548
  tail call void @llvm.dbg.value(metadata i32 1, metadata !1547, metadata !DIExpression()), !dbg !1548
  %185 = shl i32 %184, 8, !dbg !1550
  %186 = or disjoint i32 %185, 1, !dbg !1551
  tail call void @llvm.dbg.value(metadata i32 %186, metadata !1459, metadata !DIExpression()), !dbg !1552
  tail call void @llvm.dbg.value(metadata i32 0, metadata !1462, metadata !DIExpression()), !dbg !1553
  %187 = zext nneg i32 %12 to i64, !dbg !1554
  %188 = icmp ult i32 %4, 3, !dbg !1556
  br i1 %188, label %201, label %189, !dbg !1556

189:                                              ; preds = %182
  %190 = and i64 %187, 2147483640, !dbg !1556
  %191 = insertelement <4 x i32> poison, i32 %186, i64 0, !dbg !1556
  %192 = shufflevector <4 x i32> %191, <4 x i32> poison, <4 x i32> zeroinitializer, !dbg !1556
  br label %193, !dbg !1556

193:                                              ; preds = %193, %189
  %194 = phi i64 [ 0, %189 ], [ %197, %193 ], !dbg !1557
  %195 = getelementptr inbounds i32, ptr %0, i64 %194, !dbg !1558
  %196 = getelementptr inbounds i32, ptr %195, i64 4, !dbg !1559
  store <4 x i32> %192, ptr %195, align 4, !dbg !1559, !tbaa !302
  store <4 x i32> %192, ptr %196, align 4, !dbg !1559, !tbaa !302
  %197 = add nuw i64 %194, 8, !dbg !1557
  %198 = icmp eq i64 %197, %190, !dbg !1557
  br i1 %198, label %199, label %193, !dbg !1557, !llvm.loop !1560

199:                                              ; preds = %193
  %200 = icmp eq i64 %190, 0, !dbg !1556
  br i1 %200, label %201, label %203, !dbg !1556

201:                                              ; preds = %182, %199
  %202 = phi i64 [ 0, %182 ], [ %190, %199 ]
  br label %206, !dbg !1556

203:                                              ; preds = %206, %199
  %204 = shl nuw nsw i32 1, %5, !dbg !1562
  %205 = icmp eq i32 %183, %204, !dbg !1564
  br i1 %205, label %321, label %211, !dbg !1565

206:                                              ; preds = %201, %206
  %207 = phi i64 [ %209, %206 ], [ %202, %201 ]
  tail call void @llvm.dbg.value(metadata i64 %207, metadata !1462, metadata !DIExpression()), !dbg !1553
  %208 = getelementptr inbounds i32, ptr %0, i64 %207, !dbg !1558
  store i32 %186, ptr %208, align 4, !dbg !1559, !tbaa !302
  %209 = add nuw nsw i64 %207, 1, !dbg !1557
  tail call void @llvm.dbg.value(metadata i64 %209, metadata !1462, metadata !DIExpression()), !dbg !1553
  %210 = icmp eq i64 %209, %187, !dbg !1554
  br i1 %210, label %203, label %206, !dbg !1556, !llvm.loop !1566

211:                                              ; preds = %203
  %212 = add nsw i32 %5, -1, !dbg !1567
  %213 = shl nuw nsw i32 1, %212, !dbg !1569
  %214 = icmp eq i32 %183, %213, !dbg !1570
  br i1 %214, label %215, label %321, !dbg !1571

215:                                              ; preds = %211
  %216 = getelementptr inbounds i16, ptr %6, i64 1, !dbg !1572
  %217 = load i16, ptr %216, align 2, !dbg !1572, !tbaa !1483
  %218 = icmp eq i16 %217, 1, !dbg !1573
  br i1 %218, label %219, label %321

219:                                              ; preds = %215, %180
  %220 = load i16, ptr %16, align 2, !dbg !1574, !tbaa !1483
  tail call void @llvm.dbg.value(metadata i32 %229, metadata !1451, metadata !DIExpression()), !dbg !1473
  tail call void @llvm.dbg.value(metadata i32 1, metadata !1452, metadata !DIExpression()), !dbg !1473
  br label %221, !dbg !1575

221:                                              ; preds = %221, %219
  %222 = phi i32 [ 1, %219 ], [ %227, %221 ], !dbg !1473
  tail call void @llvm.dbg.value(metadata i32 %222, metadata !1452, metadata !DIExpression()), !dbg !1473
  %223 = zext i32 %222 to i64, !dbg !1576
  %224 = getelementptr inbounds i16, ptr %6, i64 %223, !dbg !1576
  %225 = load i16, ptr %224, align 2, !dbg !1576, !tbaa !1483
  %226 = icmp eq i16 %225, 0, !dbg !1577
  %227 = add i32 %222, 1, !dbg !1578
  tail call void @llvm.dbg.value(metadata i32 %227, metadata !1452, metadata !DIExpression()), !dbg !1473
  br i1 %226, label %221, label %228, !dbg !1575, !llvm.loop !1579

228:                                              ; preds = %221
  %229 = zext i16 %220 to i32, !dbg !1574
  br label %231, !dbg !1580

230:                                              ; preds = %314
  br label %231, !dbg !1581, !llvm.loop !1582

231:                                              ; preds = %230, %228
  %232 = phi i16 [ %225, %228 ], [ %318, %230 ]
  %233 = phi i32 [ 0, %228 ], [ %307, %230 ], !dbg !1473
  %234 = phi i32 [ -1, %228 ], [ %275, %230 ], !dbg !1473
  %235 = phi i32 [ 0, %228 ], [ %276, %230 ], !dbg !1473
  %236 = phi i32 [ %4, %228 ], [ %277, %230 ], !dbg !1473
  %237 = phi i32 [ 0, %228 ], [ %278, %230 ], !dbg !1473
  %238 = phi i32 [ %222, %228 ], [ %315, %230 ], !dbg !1584
  %239 = phi i32 [ %229, %228 ], [ %308, %230 ], !dbg !1473
  tail call void @llvm.dbg.value(metadata i32 %239, metadata !1451, metadata !DIExpression()), !dbg !1473
  tail call void @llvm.dbg.value(metadata i32 %238, metadata !1452, metadata !DIExpression()), !dbg !1473
  tail call void @llvm.dbg.value(metadata i32 %237, metadata !1457, metadata !DIExpression()), !dbg !1473
  tail call void @llvm.dbg.value(metadata i32 %236, metadata !1456, metadata !DIExpression()), !dbg !1473
  tail call void @llvm.dbg.value(metadata i32 %235, metadata !1455, metadata !DIExpression()), !dbg !1473
  tail call void @llvm.dbg.value(metadata i32 %234, metadata !1454, metadata !DIExpression()), !dbg !1473
  tail call void @llvm.dbg.value(metadata i32 %233, metadata !1453, metadata !DIExpression()), !dbg !1473
  %240 = zext i32 %239 to i64, !dbg !1585
  %241 = getelementptr inbounds i16, ptr %17, i64 %240, !dbg !1585
  %242 = load i16, ptr %241, align 2, !dbg !1585, !tbaa !1483
  tail call void @llvm.dbg.value(metadata i16 %242, metadata !1464, metadata !DIExpression(DW_OP_LLVM_convert, 16, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !1586
  %243 = icmp ugt i32 %238, %4, !dbg !1587
  br i1 %243, label %244, label %274, !dbg !1589

244:                                              ; preds = %231
  %245 = and i32 %233, %18, !dbg !1590
  %246 = icmp eq i32 %245, %234, !dbg !1591
  br i1 %246, label %274, label %247, !dbg !1592

247:                                              ; preds = %244
  tail call void @llvm.dbg.value(metadata i32 %245, metadata !1454, metadata !DIExpression()), !dbg !1473
  %248 = shl nuw i32 1, %236, !dbg !1593
  %249 = add i32 %248, %235, !dbg !1595
  tail call void @llvm.dbg.value(metadata i32 %249, metadata !1455, metadata !DIExpression()), !dbg !1473
  %250 = sub i32 %238, %4, !dbg !1596
  tail call void @llvm.dbg.value(metadata i32 %250, metadata !1456, metadata !DIExpression()), !dbg !1473
  %251 = shl nuw i32 1, %250, !dbg !1597
  tail call void @llvm.dbg.value(metadata i32 %251, metadata !1450, metadata !DIExpression()), !dbg !1473
  %252 = zext i16 %232 to i32, !dbg !1598
  %253 = sub nsw i32 %251, %252, !dbg !1602
  tail call void @llvm.dbg.value(metadata i32 %253, metadata !1450, metadata !DIExpression()), !dbg !1473
  %254 = icmp slt i32 %253, 1, !dbg !1603
  br i1 %254, label %267, label %255, !dbg !1605

255:                                              ; preds = %247, %255
  %256 = phi i32 [ %265, %255 ], [ %253, %247 ]
  %257 = phi i32 [ %258, %255 ], [ %250, %247 ]
  tail call void @llvm.dbg.value(metadata i32 %257, metadata !1456, metadata !DIExpression()), !dbg !1473
  %258 = add i32 %257, 1, !dbg !1606
  tail call void @llvm.dbg.value(metadata i32 %258, metadata !1456, metadata !DIExpression()), !dbg !1473
  %259 = shl nuw i32 %256, 1, !dbg !1607
  tail call void @llvm.dbg.value(metadata i32 %259, metadata !1450, metadata !DIExpression()), !dbg !1473
  %260 = add i32 %258, %4, !dbg !1608
  %261 = zext i32 %260 to i64, !dbg !1598
  %262 = getelementptr inbounds i16, ptr %6, i64 %261, !dbg !1598
  %263 = load i16, ptr %262, align 2, !dbg !1598, !tbaa !1483
  %264 = zext i16 %263 to i32, !dbg !1598
  %265 = sub nsw i32 %259, %264, !dbg !1602
  tail call void @llvm.dbg.value(metadata i32 %265, metadata !1450, metadata !DIExpression()), !dbg !1473
  %266 = icmp slt i32 %265, 1, !dbg !1603
  br i1 %266, label %267, label %255, !dbg !1605, !llvm.loop !1609

267:                                              ; preds = %255, %247
  %268 = phi i32 [ %250, %247 ], [ %258, %255 ], !dbg !1612
  tail call void @llvm.dbg.value(metadata i32 %249, metadata !1542, metadata !DIExpression()), !dbg !1613
  tail call void @llvm.dbg.value(metadata i32 %268, metadata !1547, metadata !DIExpression()), !dbg !1613
  %269 = shl i32 %249, 8, !dbg !1615
  %270 = or i32 %269, %268, !dbg !1616
  %271 = or i32 %270, -2147483648, !dbg !1616
  %272 = zext nneg i32 %245 to i64, !dbg !1617
  %273 = getelementptr inbounds i32, ptr %0, i64 %272, !dbg !1617
  store i32 %271, ptr %273, align 4, !dbg !1618, !tbaa !302
  tail call void @llvm.dbg.value(metadata i32 %4, metadata !1457, metadata !DIExpression()), !dbg !1473
  br label %274, !dbg !1619

274:                                              ; preds = %267, %244, %231
  %275 = phi i32 [ %245, %267 ], [ %234, %244 ], [ %234, %231 ], !dbg !1473
  %276 = phi i32 [ %249, %267 ], [ %235, %244 ], [ %235, %231 ], !dbg !1473
  %277 = phi i32 [ %268, %267 ], [ %236, %244 ], [ %236, %231 ], !dbg !1473
  %278 = phi i32 [ %4, %267 ], [ %237, %244 ], [ %237, %231 ], !dbg !1473
  tail call void @llvm.dbg.value(metadata i32 %278, metadata !1457, metadata !DIExpression()), !dbg !1473
  tail call void @llvm.dbg.value(metadata i32 %277, metadata !1456, metadata !DIExpression()), !dbg !1473
  tail call void @llvm.dbg.value(metadata i32 %276, metadata !1455, metadata !DIExpression()), !dbg !1473
  tail call void @llvm.dbg.value(metadata i32 %275, metadata !1454, metadata !DIExpression()), !dbg !1473
  %279 = zext i16 %242 to i64, !dbg !1620
  %280 = getelementptr inbounds i32, ptr %3, i64 %279, !dbg !1620
  %281 = load i32, ptr %280, align 4, !dbg !1620, !tbaa !302
  %282 = sub i32 %238, %278, !dbg !1621
  tail call void @llvm.dbg.value(metadata i32 %281, metadata !1542, metadata !DIExpression()), !dbg !1622
  tail call void @llvm.dbg.value(metadata i32 %282, metadata !1547, metadata !DIExpression()), !dbg !1622
  %283 = shl i32 %281, 8, !dbg !1624
  %284 = or i32 %283, %282, !dbg !1625
  tail call void @llvm.dbg.value(metadata i32 %284, metadata !1468, metadata !DIExpression()), !dbg !1586
  %285 = lshr i32 %233, %278, !dbg !1626
  %286 = add i32 %285, %276, !dbg !1627
  tail call void @llvm.dbg.value(metadata i32 %286, metadata !1469, metadata !DIExpression()), !dbg !1586
  %287 = shl nuw i32 1, %277, !dbg !1628
  %288 = add i32 %287, %276, !dbg !1629
  tail call void @llvm.dbg.value(metadata i32 %288, metadata !1470, metadata !DIExpression()), !dbg !1586
  %289 = shl nuw i32 1, %282, !dbg !1630
  tail call void @llvm.dbg.value(metadata i32 %289, metadata !1471, metadata !DIExpression()), !dbg !1586
  br label %290, !dbg !1631

290:                                              ; preds = %290, %274
  %291 = phi i32 [ %286, %274 ], [ %294, %290 ], !dbg !1586
  tail call void @llvm.dbg.value(metadata i32 %291, metadata !1469, metadata !DIExpression()), !dbg !1586
  %292 = zext i32 %291 to i64, !dbg !1632
  %293 = getelementptr inbounds i32, ptr %0, i64 %292, !dbg !1632
  store i32 %284, ptr %293, align 4, !dbg !1634, !tbaa !302
  %294 = add i32 %291, %289, !dbg !1635
  tail call void @llvm.dbg.value(metadata i32 %294, metadata !1469, metadata !DIExpression()), !dbg !1586
  %295 = icmp ult i32 %294, %288, !dbg !1636
  br i1 %295, label %290, label %296, !dbg !1637, !llvm.loop !1638

296:                                              ; preds = %290
  %297 = add i32 %238, -1, !dbg !1640
  %298 = shl nuw i32 1, %297, !dbg !1641
  tail call void @llvm.dbg.value(metadata i32 %298, metadata !1472, metadata !DIExpression()), !dbg !1586
  br label %299, !dbg !1642

299:                                              ; preds = %299, %296
  %300 = phi i32 [ %298, %296 ], [ %303, %299 ], !dbg !1586
  tail call void @llvm.dbg.value(metadata i32 %300, metadata !1472, metadata !DIExpression()), !dbg !1586
  %301 = and i32 %300, %233, !dbg !1643
  %302 = icmp eq i32 %301, 0, !dbg !1642
  %303 = lshr i32 %300, 1, !dbg !1644
  tail call void @llvm.dbg.value(metadata i32 %303, metadata !1472, metadata !DIExpression()), !dbg !1586
  br i1 %302, label %304, label %299, !dbg !1642, !llvm.loop !1645

304:                                              ; preds = %299
  %305 = add i32 %300, -1, !dbg !1647
  %306 = and i32 %305, %233, !dbg !1648
  tail call void @llvm.dbg.value(metadata i32 %306, metadata !1453, metadata !DIExpression()), !dbg !1473
  %307 = or i32 %306, %300, !dbg !1649
  tail call void @llvm.dbg.value(metadata i32 %307, metadata !1453, metadata !DIExpression()), !dbg !1473
  %308 = add i32 %239, 1, !dbg !1650
  tail call void @llvm.dbg.value(metadata i32 %308, metadata !1451, metadata !DIExpression()), !dbg !1473
  %309 = icmp eq i32 %308, %2, !dbg !1652
  br i1 %309, label %321, label %310, !dbg !1653

310:                                              ; preds = %304
  %311 = zext i32 %238 to i64, !dbg !1654
  %312 = getelementptr inbounds i16, ptr %6, i64 %311, !dbg !1654
  %313 = add i16 %232, -1, !dbg !1655
  store i16 %313, ptr %312, align 2, !dbg !1655, !tbaa !1483
  br label %314, !dbg !1581

314:                                              ; preds = %314, %310
  %315 = phi i32 [ %238, %310 ], [ %320, %314 ], !dbg !1473
  tail call void @llvm.dbg.value(metadata i32 %315, metadata !1452, metadata !DIExpression()), !dbg !1473
  %316 = zext i32 %315 to i64, !dbg !1656
  %317 = getelementptr inbounds i16, ptr %6, i64 %316, !dbg !1656
  %318 = load i16, ptr %317, align 2, !dbg !1656, !tbaa !1483
  %319 = icmp eq i16 %318, 0, !dbg !1657
  %320 = add i32 %315, 1, !dbg !1583
  tail call void @llvm.dbg.value(metadata i32 %320, metadata !1452, metadata !DIExpression()), !dbg !1473
  br i1 %319, label %314, label %230, !dbg !1581, !llvm.loop !1582

321:                                              ; preds = %171, %304, %211, %203, %215
  %322 = phi i1 [ false, %215 ], [ false, %211 ], [ true, %203 ], [ true, %304 ], [ false, %171 ], !dbg !1473
  ret i1 %322, !dbg !1658
}

declare !dbg !1659 void @x86_setup_cpu_features() local_unnamed_addr #11

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.value(metadata, metadata, metadata) #12

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.usub.sat.i64(i64, i64) #12

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #12

attributes #0 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nofree nounwind willreturn memory(inaccessiblemem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { mustprogress nounwind willreturn memory(argmem: readwrite, inaccessiblemem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+bmi2,+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #8 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #9 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #10 = { nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #11 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #12 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #13 = { nounwind }
attributes #14 = { nounwind allocsize(0) }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!236, !237, !238, !239, !240, !241}
!llvm.ident = !{!242}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "decompress_impl", scope: !2, file: !15, line: 809, type: !234, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !13, globals: !62, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-m17_lcx0/src/src/deflate_decompress.c", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-m17_lcx0/src", checksumkind: CSK_MD5, checksum: "5e81faf2fc1543f13d97efe43300b0a1")
!4 = !{!5}
!5 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "decompress_result", file: !6, line: 143, baseType: !7, size: 32, elements: !8)
!6 = !DIFile(filename: "./libdeflate.h", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-m17_lcx0/src", checksumkind: CSK_MD5, checksum: "9e495c17aeac584c23043c161e5fae69")
!7 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!8 = !{!9, !10, !11, !12}
!9 = !DIEnumerator(name: "DECOMPRESS_SUCCESS", value: 0)
!10 = !DIEnumerator(name: "DECOMPRESS_BAD_DATA", value: 1)
!11 = !DIEnumerator(name: "DECOMPRESS_SHORT_OUTPUT", value: 2)
!12 = !DIEnumerator(name: "DECOMPRESS_INSUFFICIENT_SPACE", value: 3)
!13 = !{!14, !21, !26, !30, !18, !34, !36, !37, !46, !51, !56, !61}
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "bitbuf_t", file: !15, line: 154, baseType: !16)
!15 = !DIFile(filename: "src/deflate_decompress.c", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-m17_lcx0/src", checksumkind: CSK_MD5, checksum: "5e81faf2fc1543f13d97efe43300b0a1")
!16 = !DIDerivedType(tag: DW_TAG_typedef, name: "machine_word_t", file: !17, line: 30, baseType: !18)
!17 = !DIFile(filename: "src/util.h", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-m17_lcx0/src", checksumkind: CSK_MD5, checksum: "27b94fbb87a8032517c285c3e44a9d8e")
!18 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !19, line: 18, baseType: !20)
!19 = !DIFile(filename: "/usr/lib/llvm-18/lib/clang/18/include/__stddef_size_t.h", directory: "", checksumkind: CSK_MD5, checksum: "2c44e821a2b1951cde2eb0fb2e656867")
!20 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!21 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !17, line: 17, baseType: !22)
!22 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !23, line: 26, baseType: !24)
!23 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "256fcabbefa27ca8cf5e6d37525e6e16")
!24 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !25, line: 42, baseType: !7)
!25 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "e1865d9fe29fe1b5ced550b7ba458f9e")
!26 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !17, line: 16, baseType: !27)
!27 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint16_t", file: !23, line: 25, baseType: !28)
!28 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint16_t", file: !25, line: 40, baseType: !29)
!29 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!30 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !17, line: 15, baseType: !31)
!31 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint8_t", file: !23, line: 24, baseType: !32)
!32 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint8_t", file: !25, line: 38, baseType: !33)
!33 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!34 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !35, size: 64)
!35 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !30)
!36 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !30, size: 64)
!37 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !38, size: 64)
!38 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !39)
!39 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "u64unaligned", file: !40, line: 19, size: 64, elements: !41)
!40 = !DIFile(filename: "src/unaligned.h", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-m17_lcx0/src", checksumkind: CSK_MD5, checksum: "2d0af80d11c468ef54ca37c71e3038b0")
!41 = !{!42}
!42 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !39, file: !40, line: 19, baseType: !43, size: 64)
!43 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !17, line: 18, baseType: !44)
!44 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint64_t", file: !23, line: 27, baseType: !45)
!45 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint64_t", file: !25, line: 45, baseType: !20)
!46 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !17, line: 22, baseType: !47)
!47 = !DIDerivedType(tag: DW_TAG_typedef, name: "int32_t", file: !48, line: 26, baseType: !49)
!48 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/stdint-intn.h", directory: "", checksumkind: CSK_MD5, checksum: "649b383a60bfa3eb90e85840b2b0be20")
!49 = !DIDerivedType(tag: DW_TAG_typedef, name: "__int32_t", file: !25, line: 41, baseType: !50)
!50 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!51 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !52, size: 64)
!52 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !53)
!53 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "u16unaligned", file: !40, line: 17, size: 16, elements: !54)
!54 = !{!55}
!55 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !53, file: !40, line: 17, baseType: !26, size: 16)
!56 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !57, size: 64)
!57 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !58)
!58 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "machine_word_tunaligned", file: !40, line: 20, size: 64, elements: !59)
!59 = !{!60}
!60 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !58, file: !40, line: 20, baseType: !16, size: 64)
!61 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !58, size: 64)
!62 = !{!0, !63, !165, !169, !174, !179}
!63 = !DIGlobalVariableExpression(var: !64, expr: !DIExpression())
!64 = distinct !DIGlobalVariable(name: "deflate_precode_lens_permutation", scope: !65, file: !66, line: 50, type: !164, isLocal: true, isDefinition: true)
!65 = distinct !DISubprogram(name: "deflate_decompress_default", scope: !66, file: !66, line: 10, type: !67, scopeLine: 14, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !110)
!66 = !DIFile(filename: "src/decompress_impl.h", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-m17_lcx0/src", checksumkind: CSK_MD5, checksum: "8da31799877e80231dea6b8bf61d0400")
!67 = !DISubroutineType(types: !68)
!68 = !{!5, !69, !104, !18, !107, !18, !109}
!69 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !70)
!70 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !71, size: 64)
!71 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "deflate_decompressor", file: !15, line: 94, size: 60672, elements: !72)
!72 = !{!73, !96, !100}
!73 = !DIDerivedType(tag: DW_TAG_member, scope: !71, file: !15, line: 105, baseType: !74, size: 42688)
!74 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !71, file: !15, line: 105, size: 42688, elements: !75)
!75 = !{!76, !81, !92}
!76 = !DIDerivedType(tag: DW_TAG_member, name: "precode_lens", scope: !74, file: !15, line: 106, baseType: !77, size: 152)
!77 = !DICompositeType(tag: DW_TAG_array_type, baseType: !78, size: 152, elements: !79)
!78 = !DIDerivedType(tag: DW_TAG_typedef, name: "len_t", file: !15, line: 86, baseType: !30)
!79 = !{!80}
!80 = !DISubrange(count: 19)
!81 = !DIDerivedType(tag: DW_TAG_member, scope: !74, file: !15, line: 108, baseType: !82, size: 7776)
!82 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !74, file: !15, line: 108, size: 7776, elements: !83)
!83 = !{!84, !88}
!84 = !DIDerivedType(tag: DW_TAG_member, name: "lens", scope: !82, file: !15, line: 109, baseType: !85, size: 3656)
!85 = !DICompositeType(tag: DW_TAG_array_type, baseType: !78, size: 3656, elements: !86)
!86 = !{!87}
!87 = !DISubrange(count: 457)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "precode_decode_table", scope: !82, file: !15, line: 113, baseType: !89, size: 4096, offset: 3680)
!89 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 4096, elements: !90)
!90 = !{!91}
!91 = !DISubrange(count: 128)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "litlen_decode_table", scope: !74, file: !15, line: 116, baseType: !93, size: 42688)
!93 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 42688, elements: !94)
!94 = !{!95}
!95 = !DISubrange(count: 1334)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "offset_decode_table", scope: !71, file: !15, line: 119, baseType: !97, size: 12864, offset: 42688)
!97 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 12864, elements: !98)
!98 = !{!99}
!99 = !DISubrange(count: 402)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "working_space", scope: !71, file: !15, line: 121, baseType: !101, size: 5120, offset: 55552)
!101 = !DICompositeType(tag: DW_TAG_array_type, baseType: !26, size: 5120, elements: !102)
!102 = !{!103}
!103 = !DISubrange(count: 320)
!104 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !105)
!105 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !106, size: 64)
!106 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!107 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !108)
!108 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!109 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 64)
!110 = !{!111, !112, !113, !114, !115, !116, !117, !118, !120, !121, !123, !124, !125, !126, !127, !128, !129, !130, !131, !132, !133, !134, !135, !136, !139, !143, !144, !145, !146, !150, !151, !152, !155, !156, !157, !163}
!111 = !DILocalVariable(name: "d", arg: 1, scope: !65, file: !66, line: 10, type: !69)
!112 = !DILocalVariable(name: "in", arg: 2, scope: !65, file: !66, line: 11, type: !104)
!113 = !DILocalVariable(name: "in_nbytes", arg: 3, scope: !65, file: !66, line: 11, type: !18)
!114 = !DILocalVariable(name: "out", arg: 4, scope: !65, file: !66, line: 12, type: !107)
!115 = !DILocalVariable(name: "out_nbytes_avail", arg: 5, scope: !65, file: !66, line: 12, type: !18)
!116 = !DILocalVariable(name: "actual_out_nbytes_ret", arg: 6, scope: !65, file: !66, line: 13, type: !109)
!117 = !DILocalVariable(name: "out_next", scope: !65, file: !66, line: 15, type: !36)
!118 = !DILocalVariable(name: "out_end", scope: !65, file: !66, line: 16, type: !119)
!119 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !36)
!120 = !DILocalVariable(name: "in_next", scope: !65, file: !66, line: 17, type: !34)
!121 = !DILocalVariable(name: "in_end", scope: !65, file: !66, line: 18, type: !122)
!122 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !34)
!123 = !DILocalVariable(name: "bitbuf", scope: !65, file: !66, line: 19, type: !14)
!124 = !DILocalVariable(name: "bitsleft", scope: !65, file: !66, line: 20, type: !7)
!125 = !DILocalVariable(name: "overrun_count", scope: !65, file: !66, line: 21, type: !18)
!126 = !DILocalVariable(name: "i", scope: !65, file: !66, line: 22, type: !7)
!127 = !DILocalVariable(name: "is_final_block", scope: !65, file: !66, line: 23, type: !7)
!128 = !DILocalVariable(name: "block_type", scope: !65, file: !66, line: 24, type: !7)
!129 = !DILocalVariable(name: "len", scope: !65, file: !66, line: 25, type: !26)
!130 = !DILocalVariable(name: "nlen", scope: !65, file: !66, line: 26, type: !26)
!131 = !DILocalVariable(name: "num_litlen_syms", scope: !65, file: !66, line: 27, type: !7)
!132 = !DILocalVariable(name: "num_offset_syms", scope: !65, file: !66, line: 28, type: !7)
!133 = !DILocalVariable(name: "tmp16", scope: !65, file: !66, line: 29, type: !26)
!134 = !DILocalVariable(name: "tmp32", scope: !65, file: !66, line: 30, type: !21)
!135 = !DILabel(scope: !65, name: "next_block", file: !66, line: 32)
!136 = !DILocalVariable(name: "num_explicit_precode_lens", scope: !137, file: !66, line: 54, type: !7)
!137 = distinct !DILexicalBlock(scope: !138, file: !66, line: 45, column: 55)
!138 = distinct !DILexicalBlock(scope: !65, file: !66, line: 45, column: 6)
!139 = !DILocalVariable(name: "entry", scope: !140, file: !66, line: 90, type: !21)
!140 = distinct !DILexicalBlock(scope: !141, file: !66, line: 89, column: 56)
!141 = distinct !DILexicalBlock(scope: !142, file: !66, line: 89, column: 3)
!142 = distinct !DILexicalBlock(scope: !137, file: !66, line: 89, column: 3)
!143 = !DILocalVariable(name: "presym", scope: !140, file: !66, line: 91, type: !7)
!144 = !DILocalVariable(name: "rep_val", scope: !140, file: !66, line: 92, type: !30)
!145 = !DILocalVariable(name: "rep_count", scope: !140, file: !66, line: 93, type: !7)
!146 = !DILocalVariable(name: "entry", scope: !147, file: !66, line: 225, type: !21)
!147 = distinct !DILexicalBlock(scope: !148, file: !66, line: 224, column: 11)
!148 = distinct !DILexicalBlock(scope: !149, file: !66, line: 224, column: 2)
!149 = distinct !DILexicalBlock(scope: !65, file: !66, line: 224, column: 2)
!150 = !DILocalVariable(name: "length", scope: !147, file: !66, line: 226, type: !21)
!151 = !DILocalVariable(name: "offset", scope: !147, file: !66, line: 227, type: !21)
!152 = !DILocalVariable(name: "src", scope: !153, file: !66, line: 318, type: !34)
!153 = distinct !DILexicalBlock(scope: !154, file: !66, line: 317, column: 10)
!154 = distinct !DILexicalBlock(scope: !147, file: !66, line: 303, column: 7)
!155 = !DILocalVariable(name: "dst", scope: !153, file: !66, line: 319, type: !36)
!156 = !DILocalVariable(name: "end", scope: !153, file: !66, line: 320, type: !36)
!157 = !DILocalVariable(name: "v", scope: !158, file: !66, line: 336, type: !16)
!158 = distinct !DILexicalBlock(scope: !159, file: !66, line: 335, column: 29)
!159 = distinct !DILexicalBlock(scope: !160, file: !66, line: 335, column: 16)
!160 = distinct !DILexicalBlock(scope: !161, file: !66, line: 324, column: 9)
!161 = distinct !DILexicalBlock(scope: !162, file: !66, line: 323, column: 47)
!162 = distinct !DILexicalBlock(scope: !153, file: !66, line: 322, column: 8)
!163 = !DILabel(scope: !65, name: "block_done", file: !66, line: 361)
!164 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 152, elements: !79)
!165 = !DIGlobalVariableExpression(var: !166, expr: !DIExpression())
!166 = distinct !DIGlobalVariable(name: "precode_decode_results", scope: !2, file: !15, line: 343, type: !167, isLocal: true, isDefinition: true)
!167 = !DICompositeType(tag: DW_TAG_array_type, baseType: !168, size: 608, elements: !79)
!168 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !21)
!169 = !DIGlobalVariableExpression(var: !170, expr: !DIExpression())
!170 = distinct !DIGlobalVariable(name: "offset_decode_results", scope: !2, file: !15, line: 444, type: !171, isLocal: true, isDefinition: true)
!171 = !DICompositeType(tag: DW_TAG_array_type, baseType: !168, size: 1024, elements: !172)
!172 = !{!173}
!173 = !DISubrange(count: 32)
!174 = !DIGlobalVariableExpression(var: !175, expr: !DIExpression())
!175 = distinct !DIGlobalVariable(name: "litlen_decode_results", scope: !2, file: !15, line: 350, type: !176, isLocal: true, isDefinition: true)
!176 = !DICompositeType(tag: DW_TAG_array_type, baseType: !168, size: 9216, elements: !177)
!177 = !{!178}
!178 = !DISubrange(count: 288)
!179 = !DIGlobalVariableExpression(var: !180, expr: !DIExpression())
!180 = distinct !DIGlobalVariable(name: "deflate_precode_lens_permutation", scope: !181, file: !66, line: 50, type: !164, isLocal: true, isDefinition: true)
!181 = distinct !DISubprogram(name: "deflate_decompress_bmi2", scope: !66, file: !66, line: 10, type: !67, scopeLine: 14, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !182)
!182 = !{!183, !184, !185, !186, !187, !188, !189, !190, !191, !192, !193, !194, !195, !196, !197, !198, !199, !200, !201, !202, !203, !204, !205, !206, !209, !213, !214, !215, !216, !220, !221, !222, !225, !226, !227, !233}
!183 = !DILocalVariable(name: "d", arg: 1, scope: !181, file: !66, line: 10, type: !69)
!184 = !DILocalVariable(name: "in", arg: 2, scope: !181, file: !66, line: 11, type: !104)
!185 = !DILocalVariable(name: "in_nbytes", arg: 3, scope: !181, file: !66, line: 11, type: !18)
!186 = !DILocalVariable(name: "out", arg: 4, scope: !181, file: !66, line: 12, type: !107)
!187 = !DILocalVariable(name: "out_nbytes_avail", arg: 5, scope: !181, file: !66, line: 12, type: !18)
!188 = !DILocalVariable(name: "actual_out_nbytes_ret", arg: 6, scope: !181, file: !66, line: 13, type: !109)
!189 = !DILocalVariable(name: "out_next", scope: !181, file: !66, line: 15, type: !36)
!190 = !DILocalVariable(name: "out_end", scope: !181, file: !66, line: 16, type: !119)
!191 = !DILocalVariable(name: "in_next", scope: !181, file: !66, line: 17, type: !34)
!192 = !DILocalVariable(name: "in_end", scope: !181, file: !66, line: 18, type: !122)
!193 = !DILocalVariable(name: "bitbuf", scope: !181, file: !66, line: 19, type: !14)
!194 = !DILocalVariable(name: "bitsleft", scope: !181, file: !66, line: 20, type: !7)
!195 = !DILocalVariable(name: "overrun_count", scope: !181, file: !66, line: 21, type: !18)
!196 = !DILocalVariable(name: "i", scope: !181, file: !66, line: 22, type: !7)
!197 = !DILocalVariable(name: "is_final_block", scope: !181, file: !66, line: 23, type: !7)
!198 = !DILocalVariable(name: "block_type", scope: !181, file: !66, line: 24, type: !7)
!199 = !DILocalVariable(name: "len", scope: !181, file: !66, line: 25, type: !26)
!200 = !DILocalVariable(name: "nlen", scope: !181, file: !66, line: 26, type: !26)
!201 = !DILocalVariable(name: "num_litlen_syms", scope: !181, file: !66, line: 27, type: !7)
!202 = !DILocalVariable(name: "num_offset_syms", scope: !181, file: !66, line: 28, type: !7)
!203 = !DILocalVariable(name: "tmp16", scope: !181, file: !66, line: 29, type: !26)
!204 = !DILocalVariable(name: "tmp32", scope: !181, file: !66, line: 30, type: !21)
!205 = !DILabel(scope: !181, name: "next_block", file: !66, line: 32)
!206 = !DILocalVariable(name: "num_explicit_precode_lens", scope: !207, file: !66, line: 54, type: !7)
!207 = distinct !DILexicalBlock(scope: !208, file: !66, line: 45, column: 55)
!208 = distinct !DILexicalBlock(scope: !181, file: !66, line: 45, column: 6)
!209 = !DILocalVariable(name: "entry", scope: !210, file: !66, line: 90, type: !21)
!210 = distinct !DILexicalBlock(scope: !211, file: !66, line: 89, column: 56)
!211 = distinct !DILexicalBlock(scope: !212, file: !66, line: 89, column: 3)
!212 = distinct !DILexicalBlock(scope: !207, file: !66, line: 89, column: 3)
!213 = !DILocalVariable(name: "presym", scope: !210, file: !66, line: 91, type: !7)
!214 = !DILocalVariable(name: "rep_val", scope: !210, file: !66, line: 92, type: !30)
!215 = !DILocalVariable(name: "rep_count", scope: !210, file: !66, line: 93, type: !7)
!216 = !DILocalVariable(name: "entry", scope: !217, file: !66, line: 225, type: !21)
!217 = distinct !DILexicalBlock(scope: !218, file: !66, line: 224, column: 11)
!218 = distinct !DILexicalBlock(scope: !219, file: !66, line: 224, column: 2)
!219 = distinct !DILexicalBlock(scope: !181, file: !66, line: 224, column: 2)
!220 = !DILocalVariable(name: "length", scope: !217, file: !66, line: 226, type: !21)
!221 = !DILocalVariable(name: "offset", scope: !217, file: !66, line: 227, type: !21)
!222 = !DILocalVariable(name: "src", scope: !223, file: !66, line: 318, type: !34)
!223 = distinct !DILexicalBlock(scope: !224, file: !66, line: 317, column: 10)
!224 = distinct !DILexicalBlock(scope: !217, file: !66, line: 303, column: 7)
!225 = !DILocalVariable(name: "dst", scope: !223, file: !66, line: 319, type: !36)
!226 = !DILocalVariable(name: "end", scope: !223, file: !66, line: 320, type: !36)
!227 = !DILocalVariable(name: "v", scope: !228, file: !66, line: 336, type: !16)
!228 = distinct !DILexicalBlock(scope: !229, file: !66, line: 335, column: 29)
!229 = distinct !DILexicalBlock(scope: !230, file: !66, line: 335, column: 16)
!230 = distinct !DILexicalBlock(scope: !231, file: !66, line: 324, column: 9)
!231 = distinct !DILexicalBlock(scope: !232, file: !66, line: 323, column: 47)
!232 = distinct !DILexicalBlock(scope: !223, file: !66, line: 322, column: 8)
!233 = !DILabel(scope: !181, name: "block_done", file: !66, line: 361)
!234 = !DIDerivedType(tag: DW_TAG_typedef, name: "decompress_func_t", file: !15, line: 803, baseType: !235)
!235 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !67, size: 64)
!236 = !{i32 7, !"Dwarf Version", i32 5}
!237 = !{i32 2, !"Debug Info Version", i32 3}
!238 = !{i32 1, !"wchar_size", i32 4}
!239 = !{i32 8, !"PIC Level", i32 2}
!240 = !{i32 7, !"uwtable", i32 2}
!241 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!242 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!243 = distinct !DISubprogram(name: "deflate_decompress", scope: !15, file: !15, line: 838, type: !67, scopeLine: 842, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !244)
!244 = !{!245, !246, !247, !248, !249, !250}
!245 = !DILocalVariable(name: "d", arg: 1, scope: !243, file: !15, line: 838, type: !69)
!246 = !DILocalVariable(name: "in", arg: 2, scope: !243, file: !15, line: 839, type: !104)
!247 = !DILocalVariable(name: "in_nbytes", arg: 3, scope: !243, file: !15, line: 839, type: !18)
!248 = !DILocalVariable(name: "out", arg: 4, scope: !243, file: !15, line: 840, type: !107)
!249 = !DILocalVariable(name: "out_nbytes_avail", arg: 5, scope: !243, file: !15, line: 840, type: !18)
!250 = !DILocalVariable(name: "actual_out_nbytes_ret", arg: 6, scope: !243, file: !15, line: 841, type: !109)
!251 = !DILocation(line: 0, scope: !243)
!252 = !DILocation(line: 844, column: 11, scope: !243)
!253 = !{!254, !254, i64 0}
!254 = !{!"any pointer", !255, i64 0}
!255 = !{!"omnipotent char", !256, i64 0}
!256 = !{!"Simple C/C++ TBAA"}
!257 = !DILocation(line: 844, column: 9, scope: !243)
!258 = !{ptr @deflate_decompress_bmi2, ptr @deflate_decompress_default, ptr @dispatch}
!259 = !DILocation(line: 844, column: 2, scope: !243)
!260 = distinct !DISubprogram(name: "deflate_alloc_decompressor", scope: !15, file: !15, line: 854, type: !261, scopeLine: 855, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2)
!261 = !DISubroutineType(types: !262)
!262 = !{!70}
!263 = !DILocation(line: 856, column: 9, scope: !260)
!264 = !DILocation(line: 856, column: 2, scope: !260)
!265 = !DISubprogram(name: "malloc", scope: !266, file: !266, line: 672, type: !267, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!266 = !DIFile(filename: "/usr/include/stdlib.h", directory: "", checksumkind: CSK_MD5, checksum: "7fa2ecb2348a66f8b44ab9a15abd0b72")
!267 = !DISubroutineType(types: !268)
!268 = !{!108, !18}
!269 = distinct !DISubprogram(name: "deflate_free_decompressor", scope: !15, file: !15, line: 860, type: !270, scopeLine: 861, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !272)
!270 = !DISubroutineType(types: !271)
!271 = !{null, !70}
!272 = !{!273}
!273 = !DILocalVariable(name: "d", arg: 1, scope: !269, file: !15, line: 860, type: !70)
!274 = !DILocation(line: 0, scope: !269)
!275 = !DILocation(line: 862, column: 2, scope: !269)
!276 = !DILocation(line: 863, column: 1, scope: !269)
!277 = !DISubprogram(name: "free", scope: !266, file: !266, line: 687, type: !278, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!278 = !DISubroutineType(types: !279)
!279 = !{null, !108}
!280 = distinct !DISubprogram(name: "dispatch", scope: !15, file: !15, line: 812, type: !67, scopeLine: 816, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !281)
!281 = !{!282, !283, !284, !285, !286, !287, !288}
!282 = !DILocalVariable(name: "d", arg: 1, scope: !280, file: !15, line: 812, type: !69)
!283 = !DILocalVariable(name: "in", arg: 2, scope: !280, file: !15, line: 813, type: !104)
!284 = !DILocalVariable(name: "in_nbytes", arg: 3, scope: !280, file: !15, line: 813, type: !18)
!285 = !DILocalVariable(name: "out", arg: 4, scope: !280, file: !15, line: 814, type: !107)
!286 = !DILocalVariable(name: "out_nbytes_avail", arg: 5, scope: !280, file: !15, line: 814, type: !18)
!287 = !DILocalVariable(name: "actual_out_nbytes_ret", arg: 6, scope: !280, file: !15, line: 815, type: !109)
!288 = !DILocalVariable(name: "f", scope: !280, file: !15, line: 817, type: !234)
!289 = !DILocation(line: 0, scope: !280)
!290 = !DILocalVariable(name: "feature", arg: 1, scope: !291, file: !292, line: 40, type: !21)
!291 = distinct !DISubprogram(name: "x86_have_cpu_feature", scope: !292, file: !292, line: 40, type: !293, scopeLine: 41, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !296)
!292 = !DIFile(filename: "src/x86_cpu_features.h", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-m17_lcx0/src", checksumkind: CSK_MD5, checksum: "59eda7ebbb009fe225cdb6342337d181")
!293 = !DISubroutineType(types: !294)
!294 = !{!295, !21}
!295 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!296 = !{!290}
!297 = !DILocation(line: 0, scope: !291, inlinedAt: !298)
!298 = distinct !DILocation(line: 819, column: 6, scope: !299)
!299 = distinct !DILexicalBlock(scope: !280, file: !15, line: 819, column: 6)
!300 = !DILocation(line: 42, column: 6, scope: !301, inlinedAt: !298)
!301 = distinct !DILexicalBlock(scope: !291, file: !292, line: 42, column: 6)
!302 = !{!303, !303, i64 0}
!303 = !{!"int", !255, i64 0}
!304 = !DILocation(line: 42, column: 24, scope: !301, inlinedAt: !298)
!305 = !DILocation(line: 42, column: 6, scope: !291, inlinedAt: !298)
!306 = !DILocation(line: 43, column: 3, scope: !301, inlinedAt: !298)
!307 = !DILocation(line: 44, column: 9, scope: !291, inlinedAt: !298)
!308 = !DILocation(line: 44, column: 27, scope: !291, inlinedAt: !298)
!309 = !DILocation(line: 819, column: 6, scope: !280)
!310 = !DILocation(line: 822, column: 18, scope: !280)
!311 = !DILocation(line: 823, column: 9, scope: !280)
!312 = !{ptr @deflate_decompress_bmi2, ptr @deflate_decompress_default}
!313 = !DILocation(line: 823, column: 2, scope: !280)
!314 = !DILocation(line: 0, scope: !65)
!315 = !DILocation(line: 16, column: 32, scope: !65)
!316 = !DILocation(line: 18, column: 36, scope: !65)
!317 = !DILocation(line: 30, column: 2, scope: !65)
!318 = !DILocation(line: 21, column: 9, scope: !65)
!319 = !DILocation(line: 17, column: 12, scope: !65)
!320 = !DILocation(line: 15, column: 6, scope: !65)
!321 = !DILocation(line: 32, column: 1, scope: !65)
!322 = !DILocation(line: 37, column: 2, scope: !323)
!323 = distinct !DILexicalBlock(scope: !65, file: !66, line: 37, column: 2)
!324 = !DILocation(line: 37, column: 2, scope: !65)
!325 = !DILocation(line: 37, column: 2, scope: !326)
!326 = distinct !DILexicalBlock(scope: !327, file: !66, line: 37, column: 2)
!327 = distinct !DILexicalBlock(scope: !323, file: !66, line: 37, column: 2)
!328 = !DILocation(line: 37, column: 2, scope: !327)
!329 = !{!"branch_weights", i32 2000, i32 1}
!330 = !DILocation(line: 37, column: 2, scope: !331)
!331 = distinct !DILexicalBlock(scope: !332, file: !66, line: 37, column: 2)
!332 = distinct !DILexicalBlock(scope: !326, file: !66, line: 37, column: 2)
!333 = !DILocation(line: 37, column: 2, scope: !332)
!334 = !{!"branch_weights", i32 1, i32 2000}
!335 = !DILocalVariable(name: "p", arg: 1, scope: !336, file: !40, line: 78, type: !34)
!336 = distinct !DISubprogram(name: "get_unaligned_leword", scope: !40, file: !40, line: 78, type: !337, scopeLine: 79, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !339)
!337 = !DISubroutineType(types: !338)
!338 = !{!16, !34}
!339 = !{!335}
!340 = !DILocation(line: 0, scope: !336, inlinedAt: !341)
!341 = distinct !DILocation(line: 37, column: 2, scope: !342)
!342 = distinct !DILexicalBlock(scope: !326, file: !66, line: 37, column: 2)
!343 = !DILocalVariable(name: "p", arg: 1, scope: !344, file: !40, line: 66, type: !34)
!344 = distinct !DISubprogram(name: "get_unaligned_le64", scope: !40, file: !40, line: 66, type: !345, scopeLine: 67, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !347)
!345 = !DISubroutineType(types: !346)
!346 = !{!43, !34}
!347 = !{!343}
!348 = !DILocation(line: 0, scope: !344, inlinedAt: !349)
!349 = distinct !DILocation(line: 84, column: 10, scope: !350, inlinedAt: !341)
!350 = distinct !DILexicalBlock(scope: !336, file: !40, line: 81, column: 6)
!351 = !DILocalVariable(name: "p", arg: 1, scope: !352, file: !40, line: 19, type: !105)
!352 = distinct !DISubprogram(name: "load_u64_unaligned", scope: !40, file: !40, line: 19, type: !353, scopeLine: 19, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !355)
!353 = !DISubroutineType(types: !354)
!354 = !{!43, !105}
!355 = !{!351}
!356 = !DILocation(line: 0, scope: !352, inlinedAt: !357)
!357 = distinct !DILocation(line: 69, column: 10, scope: !358, inlinedAt: !349)
!358 = distinct !DILexicalBlock(scope: !344, file: !40, line: 68, column: 6)
!359 = !DILocation(line: 19, column: 1, scope: !352, inlinedAt: !357)
!360 = !{!361, !362, i64 0}
!361 = !{!"u64unaligned", !362, i64 0}
!362 = !{!"long", !255, i64 0}
!363 = !DILocation(line: 37, column: 2, scope: !342)
!364 = !{!255, !255, i64 0}
!365 = distinct !{!365, !325, !325}
!366 = !DILocation(line: 43, column: 15, scope: !65)
!367 = !DILocation(line: 45, column: 6, scope: !65)
!368 = !{!"branch_weights", i32 1, i32 2001, i32 2001, i32 2000}
!369 = !DILocation(line: 59, column: 21, scope: !137)
!370 = !DILocation(line: 59, column: 33, scope: !137)
!371 = !DILocation(line: 62, column: 21, scope: !137)
!372 = !DILocation(line: 62, column: 33, scope: !137)
!373 = !DILocation(line: 65, column: 31, scope: !137)
!374 = !DILocation(line: 65, column: 43, scope: !137)
!375 = !DILocation(line: 0, scope: !137)
!376 = !DILocation(line: 71, column: 4, scope: !377)
!377 = distinct !DILexicalBlock(scope: !378, file: !66, line: 71, column: 4)
!378 = distinct !DILexicalBlock(scope: !379, file: !66, line: 69, column: 49)
!379 = distinct !DILexicalBlock(scope: !137, file: !66, line: 69, column: 7)
!380 = !DILocation(line: 71, column: 4, scope: !378)
!381 = !DILocation(line: 71, column: 4, scope: !382)
!382 = distinct !DILexicalBlock(scope: !383, file: !66, line: 71, column: 4)
!383 = distinct !DILexicalBlock(scope: !377, file: !66, line: 71, column: 4)
!384 = !DILocation(line: 71, column: 4, scope: !383)
!385 = !DILocation(line: 71, column: 4, scope: !386)
!386 = distinct !DILexicalBlock(scope: !387, file: !66, line: 71, column: 4)
!387 = distinct !DILexicalBlock(scope: !382, file: !66, line: 71, column: 4)
!388 = !DILocation(line: 71, column: 4, scope: !387)
!389 = !DILocation(line: 0, scope: !336, inlinedAt: !390)
!390 = distinct !DILocation(line: 71, column: 4, scope: !391)
!391 = distinct !DILexicalBlock(scope: !382, file: !66, line: 71, column: 4)
!392 = !DILocation(line: 0, scope: !344, inlinedAt: !393)
!393 = distinct !DILocation(line: 84, column: 10, scope: !350, inlinedAt: !390)
!394 = !DILocation(line: 0, scope: !352, inlinedAt: !395)
!395 = distinct !DILocation(line: 69, column: 10, scope: !358, inlinedAt: !393)
!396 = !DILocation(line: 19, column: 1, scope: !352, inlinedAt: !395)
!397 = !DILocation(line: 71, column: 4, scope: !391)
!398 = distinct !{!398, !381, !381}
!399 = !DILocation(line: 73, column: 4, scope: !400)
!400 = distinct !DILexicalBlock(scope: !378, file: !66, line: 73, column: 4)
!401 = !DILocation(line: 74, column: 60, scope: !402)
!402 = distinct !DILexicalBlock(scope: !400, file: !66, line: 73, column: 4)
!403 = !DILocation(line: 74, column: 21, scope: !402)
!404 = !DILocation(line: 74, column: 5, scope: !402)
!405 = !DILocation(line: 74, column: 58, scope: !402)
!406 = !DILocation(line: 82, column: 12, scope: !407)
!407 = distinct !DILexicalBlock(scope: !408, file: !66, line: 82, column: 3)
!408 = distinct !DILexicalBlock(scope: !137, file: !66, line: 82, column: 3)
!409 = !DILocation(line: 82, column: 3, scope: !408)
!410 = !DILocation(line: 73, column: 48, scope: !402)
!411 = distinct !{!411, !399, !412}
!412 = !DILocation(line: 74, column: 60, scope: !400)
!413 = !DILocation(line: 83, column: 20, scope: !407)
!414 = !DILocation(line: 83, column: 4, scope: !407)
!415 = !DILocation(line: 83, column: 57, scope: !407)
!416 = !DILocation(line: 82, column: 41, scope: !407)
!417 = distinct !{!417, !409, !418}
!418 = !DILocation(line: 83, column: 59, scope: !408)
!419 = !DILocalVariable(name: "d", arg: 1, scope: !420, file: !15, line: 708, type: !70)
!420 = distinct !DISubprogram(name: "build_precode_decode_table", scope: !15, file: !15, line: 708, type: !421, scopeLine: 709, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !423)
!421 = !DISubroutineType(types: !422)
!422 = !{!295, !70}
!423 = !{!419}
!424 = !DILocation(line: 0, scope: !420, inlinedAt: !425)
!425 = distinct !DILocation(line: 86, column: 3, scope: !426)
!426 = distinct !DILexicalBlock(scope: !137, file: !66, line: 86, column: 3)
!427 = !DILocation(line: 713, column: 9, scope: !420, inlinedAt: !425)
!428 = !DILocation(line: 86, column: 3, scope: !137)
!429 = !DILocation(line: 89, column: 3, scope: !142)
!430 = !DILocation(line: 95, column: 4, scope: !431)
!431 = distinct !DILexicalBlock(scope: !140, file: !66, line: 95, column: 4)
!432 = !DILocation(line: 95, column: 4, scope: !140)
!433 = !DILocation(line: 95, column: 4, scope: !434)
!434 = distinct !DILexicalBlock(scope: !435, file: !66, line: 95, column: 4)
!435 = distinct !DILexicalBlock(scope: !431, file: !66, line: 95, column: 4)
!436 = !DILocation(line: 95, column: 4, scope: !435)
!437 = !DILocation(line: 95, column: 4, scope: !438)
!438 = distinct !DILexicalBlock(scope: !439, file: !66, line: 95, column: 4)
!439 = distinct !DILexicalBlock(scope: !434, file: !66, line: 95, column: 4)
!440 = !DILocation(line: 95, column: 4, scope: !439)
!441 = !DILocation(line: 0, scope: !336, inlinedAt: !442)
!442 = distinct !DILocation(line: 95, column: 4, scope: !443)
!443 = distinct !DILexicalBlock(scope: !434, file: !66, line: 95, column: 4)
!444 = !DILocation(line: 0, scope: !344, inlinedAt: !445)
!445 = distinct !DILocation(line: 84, column: 10, scope: !350, inlinedAt: !442)
!446 = !DILocation(line: 0, scope: !352, inlinedAt: !447)
!447 = distinct !DILocation(line: 69, column: 10, scope: !358, inlinedAt: !445)
!448 = !DILocation(line: 19, column: 1, scope: !352, inlinedAt: !447)
!449 = !DILocation(line: 95, column: 4, scope: !443)
!450 = distinct !{!450, !433, !433}
!451 = !DILocation(line: 102, column: 36, scope: !140)
!452 = !DILocation(line: 102, column: 12, scope: !140)
!453 = !DILocation(line: 0, scope: !140)
!454 = !DILocation(line: 103, column: 4, scope: !140)
!455 = !DILocation(line: 104, column: 19, scope: !140)
!456 = !DILocation(line: 106, column: 15, scope: !457)
!457 = distinct !DILexicalBlock(scope: !140, file: !66, line: 106, column: 8)
!458 = !DILocation(line: 106, column: 8, scope: !140)
!459 = !DILocation(line: 108, column: 20, scope: !460)
!460 = distinct !DILexicalBlock(scope: !457, file: !66, line: 106, column: 21)
!461 = !DILocation(line: 108, column: 14, scope: !460)
!462 = !DILocation(line: 108, column: 5, scope: !460)
!463 = !DILocation(line: 108, column: 18, scope: !460)
!464 = !DILocation(line: 109, column: 5, scope: !460)
!465 = distinct !{!465, !429, !466}
!466 = !DILocation(line: 167, column: 3, scope: !142)
!467 = !DILocation(line: 132, column: 8, scope: !140)
!468 = !DILocation(line: 134, column: 5, scope: !469)
!469 = distinct !DILexicalBlock(scope: !470, file: !66, line: 134, column: 5)
!470 = distinct !DILexicalBlock(scope: !471, file: !66, line: 132, column: 22)
!471 = distinct !DILexicalBlock(scope: !140, file: !66, line: 132, column: 8)
!472 = !DILocation(line: 134, column: 5, scope: !470)
!473 = !DILocation(line: 135, column: 25, scope: !470)
!474 = !DILocation(line: 135, column: 15, scope: !470)
!475 = !DILocation(line: 137, column: 21, scope: !470)
!476 = !DILocation(line: 137, column: 19, scope: !470)
!477 = !DILocation(line: 138, column: 5, scope: !470)
!478 = !DILocation(line: 138, column: 20, scope: !470)
!479 = !DILocation(line: 139, column: 15, scope: !470)
!480 = !DILocation(line: 139, column: 5, scope: !470)
!481 = !DILocation(line: 139, column: 20, scope: !470)
!482 = !DILocation(line: 140, column: 15, scope: !470)
!483 = !DILocation(line: 140, column: 5, scope: !470)
!484 = !DILocation(line: 140, column: 20, scope: !470)
!485 = !DILocation(line: 141, column: 15, scope: !470)
!486 = !DILocation(line: 141, column: 5, scope: !470)
!487 = !DILocation(line: 141, column: 20, scope: !470)
!488 = !DILocation(line: 142, column: 15, scope: !470)
!489 = !DILocation(line: 142, column: 5, scope: !470)
!490 = !DILocation(line: 142, column: 20, scope: !470)
!491 = !DILocation(line: 143, column: 15, scope: !470)
!492 = !DILocation(line: 143, column: 5, scope: !470)
!493 = !DILocation(line: 143, column: 20, scope: !470)
!494 = !DILocation(line: 145, column: 4, scope: !470)
!495 = !DILocation(line: 148, column: 21, scope: !496)
!496 = distinct !DILexicalBlock(scope: !497, file: !66, line: 145, column: 29)
!497 = distinct !DILexicalBlock(scope: !471, file: !66, line: 145, column: 15)
!498 = !DILocation(line: 148, column: 19, scope: !496)
!499 = !DILocation(line: 149, column: 5, scope: !496)
!500 = !DILocation(line: 149, column: 20, scope: !496)
!501 = !DILocation(line: 150, column: 15, scope: !496)
!502 = !DILocation(line: 150, column: 5, scope: !496)
!503 = !DILocation(line: 150, column: 20, scope: !496)
!504 = !DILocation(line: 151, column: 15, scope: !496)
!505 = !DILocation(line: 151, column: 5, scope: !496)
!506 = !DILocation(line: 151, column: 20, scope: !496)
!507 = !DILocation(line: 152, column: 15, scope: !496)
!508 = !DILocation(line: 152, column: 5, scope: !496)
!509 = !DILocation(line: 152, column: 20, scope: !496)
!510 = !DILocation(line: 153, column: 15, scope: !496)
!511 = !DILocation(line: 153, column: 5, scope: !496)
!512 = !DILocation(line: 153, column: 20, scope: !496)
!513 = !DILocation(line: 154, column: 15, scope: !496)
!514 = !DILocation(line: 154, column: 5, scope: !496)
!515 = !DILocation(line: 154, column: 20, scope: !496)
!516 = !DILocation(line: 155, column: 15, scope: !496)
!517 = !DILocation(line: 155, column: 5, scope: !496)
!518 = !DILocation(line: 155, column: 20, scope: !496)
!519 = !DILocation(line: 156, column: 15, scope: !496)
!520 = !DILocation(line: 156, column: 5, scope: !496)
!521 = !DILocation(line: 156, column: 20, scope: !496)
!522 = !DILocation(line: 157, column: 15, scope: !496)
!523 = !DILocation(line: 157, column: 5, scope: !496)
!524 = !DILocation(line: 157, column: 20, scope: !496)
!525 = !DILocation(line: 158, column: 15, scope: !496)
!526 = !DILocation(line: 158, column: 5, scope: !496)
!527 = !DILocation(line: 158, column: 20, scope: !496)
!528 = !DILocation(line: 160, column: 4, scope: !496)
!529 = !DILocation(line: 163, column: 22, scope: !530)
!530 = distinct !DILexicalBlock(scope: !497, file: !66, line: 160, column: 11)
!531 = !DILocation(line: 163, column: 20, scope: !530)
!532 = !DILocation(line: 164, column: 13, scope: !530)
!533 = !DILocation(line: 164, column: 28, scope: !530)
!534 = !DILocation(line: 164, column: 5, scope: !530)
!535 = !DILocation(line: 0, scope: !471)
!536 = !DILocation(line: 167, column: 3, scope: !141)
!537 = !DILocation(line: 0, scope: !142)
!538 = !DILocation(line: 89, column: 17, scope: !141)
!539 = !DILocation(line: 173, column: 3, scope: !540)
!540 = distinct !DILexicalBlock(scope: !541, file: !66, line: 173, column: 3)
!541 = distinct !DILexicalBlock(scope: !542, file: !66, line: 168, column: 59)
!542 = distinct !DILexicalBlock(scope: !138, file: !66, line: 168, column: 13)
!543 = !DILocation(line: 175, column: 3, scope: !544)
!544 = distinct !DILexicalBlock(scope: !541, file: !66, line: 175, column: 3)
!545 = !DILocation(line: 175, column: 3, scope: !541)
!546 = !DILocalVariable(name: "p", arg: 1, scope: !547, file: !40, line: 28, type: !34)
!547 = distinct !DISubprogram(name: "get_unaligned_le16", scope: !40, file: !40, line: 28, type: !548, scopeLine: 29, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !550)
!548 = !DISubroutineType(types: !549)
!549 = !{!26, !34}
!550 = !{!546}
!551 = !DILocation(line: 0, scope: !547, inlinedAt: !552)
!552 = distinct !DILocation(line: 177, column: 9, scope: !541)
!553 = !DILocalVariable(name: "p", arg: 1, scope: !554, file: !40, line: 17, type: !105)
!554 = distinct !DISubprogram(name: "load_u16_unaligned", scope: !40, file: !40, line: 17, type: !555, scopeLine: 17, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !557)
!555 = !DISubroutineType(types: !556)
!556 = !{!26, !105}
!557 = !{!553}
!558 = !DILocation(line: 0, scope: !554, inlinedAt: !559)
!559 = distinct !DILocation(line: 31, column: 10, scope: !560, inlinedAt: !552)
!560 = distinct !DILexicalBlock(scope: !547, file: !40, line: 30, column: 6)
!561 = !DILocation(line: 17, column: 1, scope: !554, inlinedAt: !559)
!562 = !{!563, !564, i64 0}
!563 = !{!"u16unaligned", !564, i64 0}
!564 = !{!"short", !255, i64 0}
!565 = !DILocation(line: 177, column: 9, scope: !541)
!566 = !DILocation(line: 0, scope: !547, inlinedAt: !567)
!567 = distinct !DILocation(line: 178, column: 10, scope: !541)
!568 = !DILocation(line: 0, scope: !554, inlinedAt: !569)
!569 = distinct !DILocation(line: 31, column: 10, scope: !560, inlinedAt: !567)
!570 = !DILocation(line: 17, column: 1, scope: !554, inlinedAt: !569)
!571 = !DILocation(line: 178, column: 10, scope: !541)
!572 = !DILocation(line: 180, column: 3, scope: !573)
!573 = distinct !DILexicalBlock(scope: !541, file: !66, line: 180, column: 3)
!574 = !DILocation(line: 180, column: 3, scope: !541)
!575 = !DILocation(line: 181, column: 7, scope: !576)
!576 = distinct !DILexicalBlock(scope: !541, file: !66, line: 181, column: 7)
!577 = !DILocation(line: 181, column: 7, scope: !541)
!578 = !DILocation(line: 183, column: 3, scope: !579)
!579 = distinct !DILexicalBlock(scope: !541, file: !66, line: 183, column: 3)
!580 = !DILocation(line: 183, column: 3, scope: !541)
!581 = !DILocation(line: 185, column: 3, scope: !541)
!582 = !DILocation(line: 186, column: 11, scope: !541)
!583 = !DILocation(line: 187, column: 12, scope: !541)
!584 = !DILocation(line: 189, column: 3, scope: !541)
!585 = !DILocation(line: 202, column: 15, scope: !586)
!586 = distinct !DILexicalBlock(scope: !587, file: !66, line: 201, column: 3)
!587 = distinct !DILexicalBlock(scope: !588, file: !66, line: 201, column: 3)
!588 = distinct !DILexicalBlock(scope: !542, file: !66, line: 191, column: 9)
!589 = !DILocation(line: 204, column: 15, scope: !590)
!590 = distinct !DILexicalBlock(scope: !591, file: !66, line: 203, column: 3)
!591 = distinct !DILexicalBlock(scope: !588, file: !66, line: 203, column: 3)
!592 = !DILocation(line: 206, column: 15, scope: !593)
!593 = distinct !DILexicalBlock(scope: !594, file: !66, line: 205, column: 3)
!594 = distinct !DILexicalBlock(scope: !588, file: !66, line: 205, column: 3)
!595 = !DILocation(line: 208, column: 15, scope: !596)
!596 = distinct !DILexicalBlock(scope: !597, file: !66, line: 207, column: 3)
!597 = distinct !DILexicalBlock(scope: !588, file: !66, line: 207, column: 3)
!598 = !DILocation(line: 211, column: 15, scope: !599)
!599 = distinct !DILexicalBlock(scope: !600, file: !66, line: 210, column: 3)
!600 = distinct !DILexicalBlock(scope: !588, file: !66, line: 210, column: 3)
!601 = !DILocation(line: 748, column: 15, scope: !602, inlinedAt: !609)
!602 = distinct !DISubprogram(name: "build_offset_decode_table", scope: !15, file: !15, line: 741, type: !603, scopeLine: 743, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !605)
!603 = !DISubroutineType(types: !604)
!604 = !{!295, !70, !7, !7}
!605 = !{!606, !607, !608}
!606 = !DILocalVariable(name: "d", arg: 1, scope: !602, file: !15, line: 741, type: !70)
!607 = !DILocalVariable(name: "num_litlen_syms", arg: 2, scope: !602, file: !15, line: 742, type: !7)
!608 = !DILocalVariable(name: "num_offset_syms", arg: 3, scope: !602, file: !15, line: 742, type: !7)
!609 = distinct !DILocation(line: 220, column: 2, scope: !610)
!610 = distinct !DILexicalBlock(scope: !65, file: !66, line: 220, column: 2)
!611 = !DILocation(line: 0, scope: !138)
!612 = !DILocation(line: 0, scope: !602, inlinedAt: !609)
!613 = !DILocation(line: 747, column: 9, scope: !602, inlinedAt: !609)
!614 = !DILocation(line: 220, column: 2, scope: !65)
!615 = !DILocalVariable(name: "d", arg: 1, scope: !616, file: !15, line: 724, type: !70)
!616 = distinct !DISubprogram(name: "build_litlen_decode_table", scope: !15, file: !15, line: 724, type: !603, scopeLine: 726, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !617)
!617 = !{!615, !618, !619}
!618 = !DILocalVariable(name: "num_litlen_syms", arg: 2, scope: !616, file: !15, line: 725, type: !7)
!619 = !DILocalVariable(name: "num_offset_syms", arg: 3, scope: !616, file: !15, line: 725, type: !7)
!620 = !DILocation(line: 0, scope: !616, inlinedAt: !621)
!621 = distinct !DILocation(line: 221, column: 2, scope: !622)
!622 = distinct !DILexicalBlock(scope: !65, file: !66, line: 221, column: 2)
!623 = !DILocation(line: 730, column: 9, scope: !616, inlinedAt: !621)
!624 = !DILocation(line: 221, column: 2, scope: !65)
!625 = !DILocation(line: 230, column: 3, scope: !626)
!626 = distinct !DILexicalBlock(scope: !147, file: !66, line: 230, column: 3)
!627 = !DILocation(line: 230, column: 3, scope: !147)
!628 = !DILocation(line: 230, column: 3, scope: !629)
!629 = distinct !DILexicalBlock(scope: !630, file: !66, line: 230, column: 3)
!630 = distinct !DILexicalBlock(scope: !626, file: !66, line: 230, column: 3)
!631 = !DILocation(line: 230, column: 3, scope: !630)
!632 = !DILocation(line: 230, column: 3, scope: !633)
!633 = distinct !DILexicalBlock(scope: !634, file: !66, line: 230, column: 3)
!634 = distinct !DILexicalBlock(scope: !629, file: !66, line: 230, column: 3)
!635 = !DILocation(line: 230, column: 3, scope: !634)
!636 = !DILocation(line: 0, scope: !336, inlinedAt: !637)
!637 = distinct !DILocation(line: 230, column: 3, scope: !638)
!638 = distinct !DILexicalBlock(scope: !629, file: !66, line: 230, column: 3)
!639 = !DILocation(line: 0, scope: !344, inlinedAt: !640)
!640 = distinct !DILocation(line: 84, column: 10, scope: !350, inlinedAt: !637)
!641 = !DILocation(line: 0, scope: !352, inlinedAt: !642)
!642 = distinct !DILocation(line: 69, column: 10, scope: !358, inlinedAt: !640)
!643 = !DILocation(line: 19, column: 1, scope: !352, inlinedAt: !642)
!644 = !DILocation(line: 230, column: 3, scope: !638)
!645 = distinct !{!645, !628, !628}
!646 = !DILocation(line: 231, column: 34, scope: !147)
!647 = !DILocation(line: 231, column: 11, scope: !147)
!648 = !DILocation(line: 0, scope: !147)
!649 = !DILocation(line: 232, column: 13, scope: !650)
!650 = distinct !DILexicalBlock(scope: !147, file: !66, line: 232, column: 7)
!651 = !DILocation(line: 232, column: 7, scope: !147)
!652 = !DILocation(line: 234, column: 4, scope: !653)
!653 = distinct !DILexicalBlock(scope: !650, file: !66, line: 232, column: 41)
!654 = !DILocation(line: 236, column: 13, scope: !653)
!655 = !DILocation(line: 236, column: 38, scope: !653)
!656 = !DILocation(line: 237, column: 5, scope: !653)
!657 = !DILocation(line: 236, column: 48, scope: !653)
!658 = !DILocation(line: 235, column: 12, scope: !653)
!659 = !DILocation(line: 238, column: 3, scope: !653)
!660 = !DILocation(line: 239, column: 3, scope: !147)
!661 = !DILocation(line: 240, column: 13, scope: !662)
!662 = distinct !DILexicalBlock(scope: !147, file: !66, line: 240, column: 7)
!663 = !DILocation(line: 240, column: 7, scope: !147)
!664 = !DILocation(line: 242, column: 8, scope: !665)
!665 = distinct !DILexicalBlock(scope: !666, file: !66, line: 242, column: 8)
!666 = distinct !DILexicalBlock(scope: !662, file: !66, line: 240, column: 32)
!667 = !DILocation(line: 242, column: 8, scope: !666)
!668 = !DILocation(line: 244, column: 29, scope: !666)
!669 = !DILocation(line: 244, column: 18, scope: !666)
!670 = !DILocation(line: 244, column: 13, scope: !666)
!671 = !DILocation(line: 244, column: 16, scope: !666)
!672 = !DILocation(line: 245, column: 4, scope: !666)
!673 = !DILocation(line: 250, column: 9, scope: !147)
!674 = !DILocation(line: 251, column: 3, scope: !675)
!675 = distinct !DILexicalBlock(scope: !147, file: !66, line: 251, column: 3)
!676 = !DILocation(line: 251, column: 3, scope: !147)
!677 = !DILocation(line: 251, column: 3, scope: !678)
!678 = distinct !DILexicalBlock(scope: !679, file: !66, line: 251, column: 3)
!679 = distinct !DILexicalBlock(scope: !675, file: !66, line: 251, column: 3)
!680 = !DILocation(line: 251, column: 3, scope: !679)
!681 = !DILocation(line: 0, scope: !336, inlinedAt: !682)
!682 = distinct !DILocation(line: 251, column: 3, scope: !683)
!683 = distinct !DILexicalBlock(scope: !678, file: !66, line: 251, column: 3)
!684 = !DILocation(line: 0, scope: !344, inlinedAt: !685)
!685 = distinct !DILocation(line: 84, column: 10, scope: !350, inlinedAt: !682)
!686 = !DILocation(line: 0, scope: !352, inlinedAt: !687)
!687 = distinct !DILocation(line: 69, column: 10, scope: !358, inlinedAt: !685)
!688 = !DILocation(line: 19, column: 1, scope: !352, inlinedAt: !687)
!689 = !DILocation(line: 251, column: 3, scope: !683)
!690 = !DILocation(line: 251, column: 3, scope: !691)
!691 = distinct !DILexicalBlock(scope: !692, file: !66, line: 251, column: 3)
!692 = distinct !DILexicalBlock(scope: !678, file: !66, line: 251, column: 3)
!693 = !DILocation(line: 251, column: 3, scope: !692)
!694 = distinct !{!694, !677, !677}
!695 = !DILocation(line: 255, column: 19, scope: !147)
!696 = !DILocation(line: 256, column: 5, scope: !147)
!697 = !DILocation(line: 255, column: 49, scope: !147)
!698 = !DILocation(line: 264, column: 7, scope: !699)
!699 = distinct !DILexicalBlock(scope: !147, file: !66, line: 264, column: 7)
!700 = !DILocation(line: 264, column: 7, scope: !147)
!701 = !DILocation(line: 265, column: 8, scope: !702)
!702 = distinct !DILexicalBlock(scope: !703, file: !66, line: 265, column: 8)
!703 = distinct !DILexicalBlock(scope: !699, file: !66, line: 264, column: 59)
!704 = !DILocation(line: 0, scope: !703)
!705 = !DILocation(line: 272, column: 34, scope: !147)
!706 = !DILocation(line: 272, column: 11, scope: !147)
!707 = !DILocation(line: 273, column: 13, scope: !708)
!708 = distinct !DILexicalBlock(scope: !147, file: !66, line: 273, column: 7)
!709 = !DILocation(line: 273, column: 7, scope: !147)
!710 = !DILocation(line: 275, column: 4, scope: !711)
!711 = distinct !DILexicalBlock(scope: !708, file: !66, line: 273, column: 41)
!712 = !DILocation(line: 277, column: 13, scope: !711)
!713 = !DILocation(line: 277, column: 38, scope: !711)
!714 = !DILocation(line: 278, column: 5, scope: !711)
!715 = !DILocation(line: 277, column: 48, scope: !711)
!716 = !DILocation(line: 276, column: 12, scope: !711)
!717 = !DILocation(line: 279, column: 3, scope: !711)
!718 = !DILocation(line: 280, column: 3, scope: !147)
!719 = !DILocation(line: 281, column: 9, scope: !147)
!720 = !DILocation(line: 293, column: 19, scope: !147)
!721 = !DILocation(line: 294, column: 5, scope: !147)
!722 = !DILocation(line: 293, column: 47, scope: !147)
!723 = !DILocation(line: 298, column: 3, scope: !724)
!724 = distinct !DILexicalBlock(scope: !147, file: !66, line: 298, column: 3)
!725 = !DILocation(line: 298, column: 3, scope: !147)
!726 = !DILocation(line: 304, column: 14, scope: !154)
!727 = !DILocation(line: 304, column: 32, scope: !154)
!728 = !DILocation(line: 0, scope: !154)
!729 = !DILocalVariable(name: "src", arg: 1, scope: !730, file: !15, line: 771, type: !105)
!730 = distinct !DISubprogram(name: "copy_word_unaligned", scope: !15, file: !15, line: 771, type: !731, scopeLine: 772, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !733)
!731 = !DISubroutineType(types: !732)
!732 = !{null, !105, !108}
!733 = !{!729, !734}
!734 = !DILocalVariable(name: "dst", arg: 2, scope: !730, file: !15, line: 771, type: !108)
!735 = !DILocation(line: 0, scope: !730, inlinedAt: !736)
!736 = distinct !DILocation(line: 311, column: 4, scope: !737)
!737 = distinct !DILexicalBlock(scope: !154, file: !66, line: 307, column: 3)
!738 = !DILocalVariable(name: "p", arg: 1, scope: !739, file: !40, line: 20, type: !105)
!739 = distinct !DISubprogram(name: "load_machine_word_t_unaligned", scope: !40, file: !40, line: 20, type: !740, scopeLine: 20, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !742)
!740 = !DISubroutineType(types: !741)
!741 = !{!16, !105}
!742 = !{!738}
!743 = !DILocation(line: 0, scope: !739, inlinedAt: !744)
!744 = distinct !DILocation(line: 773, column: 23, scope: !730, inlinedAt: !736)
!745 = !DILocation(line: 20, column: 1, scope: !739, inlinedAt: !744)
!746 = !{!747, !362, i64 0}
!747 = !{!"machine_word_tunaligned", !362, i64 0}
!748 = !DILocalVariable(name: "v", arg: 1, scope: !749, file: !40, line: 20, type: !16)
!749 = distinct !DISubprogram(name: "store_machine_word_t_unaligned", scope: !40, file: !40, line: 20, type: !750, scopeLine: 20, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !752)
!750 = !DISubroutineType(types: !751)
!751 = !{null, !16, !108}
!752 = !{!748, !753}
!753 = !DILocalVariable(name: "p", arg: 2, scope: !749, file: !40, line: 20, type: !108)
!754 = !DILocation(line: 0, scope: !749, inlinedAt: !755)
!755 = distinct !DILocation(line: 773, column: 2, scope: !730, inlinedAt: !736)
!756 = !DILocation(line: 20, column: 1, scope: !749, inlinedAt: !755)
!757 = !DILocation(line: 313, column: 42, scope: !737)
!758 = !DILocation(line: 314, column: 19, scope: !737)
!759 = !DILocation(line: 0, scope: !730, inlinedAt: !760)
!760 = distinct !DILocation(line: 313, column: 4, scope: !737)
!761 = !DILocation(line: 0, scope: !739, inlinedAt: !762)
!762 = distinct !DILocation(line: 773, column: 23, scope: !730, inlinedAt: !760)
!763 = !DILocation(line: 20, column: 1, scope: !739, inlinedAt: !762)
!764 = !DILocation(line: 0, scope: !749, inlinedAt: !765)
!765 = distinct !DILocation(line: 773, column: 2, scope: !730, inlinedAt: !760)
!766 = !DILocation(line: 20, column: 1, scope: !749, inlinedAt: !765)
!767 = !DILocation(line: 315, column: 42, scope: !737)
!768 = !DILocation(line: 316, column: 19, scope: !737)
!769 = !DILocation(line: 0, scope: !730, inlinedAt: !770)
!770 = distinct !DILocation(line: 315, column: 4, scope: !737)
!771 = !DILocation(line: 0, scope: !739, inlinedAt: !772)
!772 = distinct !DILocation(line: 773, column: 23, scope: !730, inlinedAt: !770)
!773 = !DILocation(line: 20, column: 1, scope: !739, inlinedAt: !772)
!774 = !DILocation(line: 0, scope: !749, inlinedAt: !775)
!775 = distinct !DILocation(line: 773, column: 2, scope: !730, inlinedAt: !770)
!776 = !DILocation(line: 20, column: 1, scope: !749, inlinedAt: !775)
!777 = !DILocation(line: 317, column: 3, scope: !737)
!778 = !DILocation(line: 0, scope: !153)
!779 = !DILocation(line: 320, column: 23, scope: !153)
!780 = !DILocation(line: 323, column: 8, scope: !162)
!781 = !DILocation(line: 322, column: 8, scope: !153)
!782 = !DILocation(line: 324, column: 9, scope: !161)
!783 = !DILocation(line: 0, scope: !730, inlinedAt: !784)
!784 = distinct !DILocation(line: 325, column: 6, scope: !785)
!785 = distinct !DILexicalBlock(scope: !160, file: !66, line: 324, column: 29)
!786 = !DILocation(line: 0, scope: !739, inlinedAt: !787)
!787 = distinct !DILocation(line: 773, column: 23, scope: !730, inlinedAt: !784)
!788 = !DILocation(line: 20, column: 1, scope: !739, inlinedAt: !787)
!789 = !DILocation(line: 0, scope: !749, inlinedAt: !790)
!790 = distinct !DILocation(line: 773, column: 2, scope: !730, inlinedAt: !784)
!791 = !DILocation(line: 20, column: 1, scope: !749, inlinedAt: !790)
!792 = !DILocation(line: 328, column: 14, scope: !793)
!793 = distinct !DILexicalBlock(scope: !785, file: !66, line: 328, column: 10)
!794 = !DILocation(line: 328, column: 10, scope: !785)
!795 = !DILocation(line: 327, column: 10, scope: !785)
!796 = !DILocation(line: 329, column: 7, scope: !797)
!797 = distinct !DILexicalBlock(scope: !793, file: !66, line: 328, column: 21)
!798 = !DILocation(line: 0, scope: !785)
!799 = !DILocation(line: 20, column: 1, scope: !739, inlinedAt: !800)
!800 = distinct !DILocation(line: 773, column: 23, scope: !730, inlinedAt: !801)
!801 = distinct !DILocation(line: 330, column: 8, scope: !802)
!802 = distinct !DILexicalBlock(scope: !797, file: !66, line: 329, column: 10)
!803 = !DILocation(line: 20, column: 1, scope: !749, inlinedAt: !804)
!804 = distinct !DILocation(line: 773, column: 2, scope: !730, inlinedAt: !801)
!805 = distinct !{!805, !796, !806, !807, !808}
!806 = !DILocation(line: 333, column: 25, scope: !797)
!807 = !{!"llvm.loop.isvectorized", i32 1}
!808 = !{!"llvm.loop.unroll.runtime.disable"}
!809 = !DILocation(line: 333, column: 7, scope: !802)
!810 = !DILocation(line: 0, scope: !730, inlinedAt: !801)
!811 = !DILocation(line: 0, scope: !739, inlinedAt: !800)
!812 = !DILocation(line: 0, scope: !749, inlinedAt: !804)
!813 = !DILocation(line: 332, column: 12, scope: !802)
!814 = !DILocation(line: 333, column: 20, scope: !797)
!815 = distinct !{!815, !796, !806, !807}
!816 = !DILocation(line: 335, column: 23, scope: !159)
!817 = !DILocation(line: 335, column: 16, scope: !160)
!818 = !DILocation(line: 336, column: 43, scope: !158)
!819 = !DILocation(line: 336, column: 37, scope: !158)
!820 = !DILocalVariable(name: "b", arg: 1, scope: !821, file: !15, line: 757, type: !30)
!821 = distinct !DISubprogram(name: "repeat_byte", scope: !15, file: !15, line: 757, type: !822, scopeLine: 758, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !824)
!822 = !DISubroutineType(types: !823)
!823 = !{!16, !30}
!824 = !{!820, !825}
!825 = !DILocalVariable(name: "v", scope: !821, file: !15, line: 759, type: !16)
!826 = !DILocation(line: 0, scope: !821, inlinedAt: !827)
!827 = distinct !DILocation(line: 336, column: 25, scope: !158)
!828 = !DILocation(line: 763, column: 6, scope: !821, inlinedAt: !827)
!829 = !DILocation(line: 764, column: 9, scope: !821, inlinedAt: !827)
!830 = !DILocation(line: 764, column: 4, scope: !821, inlinedAt: !827)
!831 = !DILocation(line: 765, column: 9, scope: !821, inlinedAt: !827)
!832 = !DILocation(line: 765, column: 4, scope: !821, inlinedAt: !827)
!833 = !DILocation(line: 766, column: 9, scope: !821, inlinedAt: !827)
!834 = !DILocation(line: 766, column: 4, scope: !821, inlinedAt: !827)
!835 = !DILocation(line: 0, scope: !158)
!836 = !DILocation(line: 337, column: 6, scope: !158)
!837 = !DILocation(line: 20, column: 1, scope: !749, inlinedAt: !838)
!838 = distinct !DILocation(line: 338, column: 7, scope: !839)
!839 = distinct !DILexicalBlock(scope: !158, file: !66, line: 337, column: 9)
!840 = distinct !{!840, !836, !841, !807, !808}
!841 = !DILocation(line: 341, column: 24, scope: !158)
!842 = !DILocation(line: 341, column: 6, scope: !839)
!843 = !DILocation(line: 0, scope: !749, inlinedAt: !838)
!844 = !DILocation(line: 340, column: 11, scope: !839)
!845 = !DILocation(line: 341, column: 19, scope: !158)
!846 = distinct !{!846, !836, !841, !808, !807}
!847 = !DILocation(line: 343, column: 19, scope: !848)
!848 = distinct !DILexicalBlock(scope: !159, file: !66, line: 342, column: 12)
!849 = !DILocation(line: 343, column: 15, scope: !848)
!850 = !DILocation(line: 343, column: 10, scope: !848)
!851 = !DILocation(line: 343, column: 13, scope: !848)
!852 = !DILocation(line: 344, column: 19, scope: !848)
!853 = !DILocation(line: 344, column: 15, scope: !848)
!854 = !DILocation(line: 344, column: 10, scope: !848)
!855 = !DILocation(line: 344, column: 13, scope: !848)
!856 = !DILocation(line: 345, column: 6, scope: !848)
!857 = !DILocation(line: 0, scope: !848)
!858 = !DILocation(line: 346, column: 20, scope: !859)
!859 = distinct !DILexicalBlock(scope: !848, file: !66, line: 345, column: 9)
!860 = !DILocation(line: 346, column: 16, scope: !859)
!861 = !DILocation(line: 346, column: 11, scope: !859)
!862 = !DILocation(line: 346, column: 14, scope: !859)
!863 = !DILocation(line: 347, column: 19, scope: !848)
!864 = !DILocation(line: 347, column: 6, scope: !859)
!865 = distinct !{!865, !856, !866, !807}
!866 = !DILocation(line: 347, column: 24, scope: !848)
!867 = !DILocation(line: 350, column: 18, scope: !868)
!868 = distinct !DILexicalBlock(scope: !162, file: !66, line: 349, column: 11)
!869 = !DILocation(line: 350, column: 14, scope: !868)
!870 = !DILocation(line: 350, column: 9, scope: !868)
!871 = !DILocation(line: 350, column: 12, scope: !868)
!872 = !DILocation(line: 351, column: 18, scope: !868)
!873 = !DILocation(line: 351, column: 14, scope: !868)
!874 = !DILocation(line: 351, column: 9, scope: !868)
!875 = !DILocation(line: 351, column: 12, scope: !868)
!876 = !DILocation(line: 352, column: 5, scope: !868)
!877 = !DILocation(line: 353, column: 15, scope: !878)
!878 = distinct !DILexicalBlock(scope: !868, file: !66, line: 352, column: 8)
!879 = !DILocation(line: 353, column: 13, scope: !878)
!880 = distinct !{!880, !876, !881, !807, !808}
!881 = !DILocation(line: 354, column: 23, scope: !868)
!882 = !DILocation(line: 354, column: 5, scope: !878)
!883 = distinct !{!883, !876, !881, !807, !808}
!884 = !DILocation(line: 0, scope: !868)
!885 = !DILocation(line: 353, column: 19, scope: !878)
!886 = !DILocation(line: 353, column: 10, scope: !878)
!887 = !DILocation(line: 354, column: 18, scope: !868)
!888 = distinct !{!888, !876, !881, !807}
!889 = !DILocation(line: 358, column: 12, scope: !147)
!890 = !DILocation(line: 359, column: 2, scope: !148)
!891 = distinct !{!891, !892, !893}
!892 = !DILocation(line: 224, column: 2, scope: !149)
!893 = !DILocation(line: 359, column: 2, scope: !149)
!894 = !DILocation(line: 361, column: 1, scope: !65)
!895 = !DILocation(line: 364, column: 7, scope: !896)
!896 = distinct !DILexicalBlock(scope: !65, file: !66, line: 364, column: 6)
!897 = !DILocation(line: 364, column: 6, scope: !65)
!898 = !DILocation(line: 369, column: 6, scope: !899)
!899 = distinct !DILexicalBlock(scope: !65, file: !66, line: 369, column: 6)
!900 = !DILocation(line: 369, column: 6, scope: !65)
!901 = !DILocation(line: 370, column: 37, scope: !902)
!902 = distinct !DILexicalBlock(scope: !899, file: !66, line: 369, column: 29)
!903 = !DILocation(line: 370, column: 26, scope: !902)
!904 = !{!362, !362, i64 0}
!905 = !DILocation(line: 371, column: 2, scope: !902)
!906 = !DILocation(line: 372, column: 16, scope: !907)
!907 = distinct !DILexicalBlock(scope: !908, file: !66, line: 372, column: 7)
!908 = distinct !DILexicalBlock(scope: !899, file: !66, line: 371, column: 9)
!909 = !DILocation(line: 372, column: 7, scope: !908)
!910 = !DILocation(line: 375, column: 2, scope: !65)
!911 = !DILocation(line: 376, column: 1, scope: !65)
!912 = !DILocation(line: 0, scope: !181)
!913 = !DILocation(line: 16, column: 32, scope: !181)
!914 = !DILocation(line: 18, column: 36, scope: !181)
!915 = !DILocation(line: 30, column: 2, scope: !181)
!916 = !DILocation(line: 21, column: 9, scope: !181)
!917 = !DILocation(line: 17, column: 12, scope: !181)
!918 = !DILocation(line: 15, column: 6, scope: !181)
!919 = !DILocation(line: 32, column: 1, scope: !181)
!920 = !DILocation(line: 37, column: 2, scope: !921)
!921 = distinct !DILexicalBlock(scope: !181, file: !66, line: 37, column: 2)
!922 = !DILocation(line: 37, column: 2, scope: !181)
!923 = !DILocation(line: 37, column: 2, scope: !924)
!924 = distinct !DILexicalBlock(scope: !925, file: !66, line: 37, column: 2)
!925 = distinct !DILexicalBlock(scope: !921, file: !66, line: 37, column: 2)
!926 = !DILocation(line: 37, column: 2, scope: !925)
!927 = !DILocation(line: 37, column: 2, scope: !928)
!928 = distinct !DILexicalBlock(scope: !929, file: !66, line: 37, column: 2)
!929 = distinct !DILexicalBlock(scope: !924, file: !66, line: 37, column: 2)
!930 = !DILocation(line: 37, column: 2, scope: !929)
!931 = !DILocation(line: 0, scope: !336, inlinedAt: !932)
!932 = distinct !DILocation(line: 37, column: 2, scope: !933)
!933 = distinct !DILexicalBlock(scope: !924, file: !66, line: 37, column: 2)
!934 = !DILocation(line: 0, scope: !344, inlinedAt: !935)
!935 = distinct !DILocation(line: 84, column: 10, scope: !350, inlinedAt: !932)
!936 = !DILocation(line: 0, scope: !352, inlinedAt: !937)
!937 = distinct !DILocation(line: 69, column: 10, scope: !358, inlinedAt: !935)
!938 = !DILocation(line: 19, column: 1, scope: !352, inlinedAt: !937)
!939 = !DILocation(line: 37, column: 2, scope: !933)
!940 = distinct !{!940, !923, !923}
!941 = !DILocation(line: 43, column: 15, scope: !181)
!942 = !DILocation(line: 45, column: 6, scope: !181)
!943 = !DILocation(line: 59, column: 21, scope: !207)
!944 = !DILocation(line: 59, column: 33, scope: !207)
!945 = !DILocation(line: 62, column: 21, scope: !207)
!946 = !DILocation(line: 62, column: 33, scope: !207)
!947 = !DILocation(line: 65, column: 31, scope: !207)
!948 = !DILocation(line: 65, column: 43, scope: !207)
!949 = !DILocation(line: 0, scope: !207)
!950 = !DILocation(line: 71, column: 4, scope: !951)
!951 = distinct !DILexicalBlock(scope: !952, file: !66, line: 71, column: 4)
!952 = distinct !DILexicalBlock(scope: !953, file: !66, line: 69, column: 49)
!953 = distinct !DILexicalBlock(scope: !207, file: !66, line: 69, column: 7)
!954 = !DILocation(line: 71, column: 4, scope: !952)
!955 = !DILocation(line: 71, column: 4, scope: !956)
!956 = distinct !DILexicalBlock(scope: !957, file: !66, line: 71, column: 4)
!957 = distinct !DILexicalBlock(scope: !951, file: !66, line: 71, column: 4)
!958 = !DILocation(line: 71, column: 4, scope: !957)
!959 = !DILocation(line: 71, column: 4, scope: !960)
!960 = distinct !DILexicalBlock(scope: !961, file: !66, line: 71, column: 4)
!961 = distinct !DILexicalBlock(scope: !956, file: !66, line: 71, column: 4)
!962 = !DILocation(line: 71, column: 4, scope: !961)
!963 = !DILocation(line: 0, scope: !336, inlinedAt: !964)
!964 = distinct !DILocation(line: 71, column: 4, scope: !965)
!965 = distinct !DILexicalBlock(scope: !956, file: !66, line: 71, column: 4)
!966 = !DILocation(line: 0, scope: !344, inlinedAt: !967)
!967 = distinct !DILocation(line: 84, column: 10, scope: !350, inlinedAt: !964)
!968 = !DILocation(line: 0, scope: !352, inlinedAt: !969)
!969 = distinct !DILocation(line: 69, column: 10, scope: !358, inlinedAt: !967)
!970 = !DILocation(line: 19, column: 1, scope: !352, inlinedAt: !969)
!971 = !DILocation(line: 71, column: 4, scope: !965)
!972 = distinct !{!972, !955, !955}
!973 = !DILocation(line: 73, column: 4, scope: !974)
!974 = distinct !DILexicalBlock(scope: !952, file: !66, line: 73, column: 4)
!975 = !DILocation(line: 74, column: 60, scope: !976)
!976 = distinct !DILexicalBlock(scope: !974, file: !66, line: 73, column: 4)
!977 = !DILocation(line: 74, column: 21, scope: !976)
!978 = !DILocation(line: 74, column: 5, scope: !976)
!979 = !DILocation(line: 74, column: 58, scope: !976)
!980 = !DILocation(line: 82, column: 12, scope: !981)
!981 = distinct !DILexicalBlock(scope: !982, file: !66, line: 82, column: 3)
!982 = distinct !DILexicalBlock(scope: !207, file: !66, line: 82, column: 3)
!983 = !DILocation(line: 82, column: 3, scope: !982)
!984 = !DILocation(line: 73, column: 48, scope: !976)
!985 = distinct !{!985, !973, !986}
!986 = !DILocation(line: 74, column: 60, scope: !974)
!987 = !DILocation(line: 83, column: 20, scope: !981)
!988 = !DILocation(line: 83, column: 4, scope: !981)
!989 = !DILocation(line: 83, column: 57, scope: !981)
!990 = !DILocation(line: 82, column: 41, scope: !981)
!991 = distinct !{!991, !983, !992}
!992 = !DILocation(line: 83, column: 59, scope: !982)
!993 = !DILocation(line: 0, scope: !420, inlinedAt: !994)
!994 = distinct !DILocation(line: 86, column: 3, scope: !995)
!995 = distinct !DILexicalBlock(scope: !207, file: !66, line: 86, column: 3)
!996 = !DILocation(line: 713, column: 9, scope: !420, inlinedAt: !994)
!997 = !DILocation(line: 86, column: 3, scope: !207)
!998 = !DILocation(line: 89, column: 3, scope: !212)
!999 = !DILocation(line: 95, column: 4, scope: !1000)
!1000 = distinct !DILexicalBlock(scope: !210, file: !66, line: 95, column: 4)
!1001 = !DILocation(line: 95, column: 4, scope: !210)
!1002 = !DILocation(line: 95, column: 4, scope: !1003)
!1003 = distinct !DILexicalBlock(scope: !1004, file: !66, line: 95, column: 4)
!1004 = distinct !DILexicalBlock(scope: !1000, file: !66, line: 95, column: 4)
!1005 = !DILocation(line: 95, column: 4, scope: !1004)
!1006 = !DILocation(line: 95, column: 4, scope: !1007)
!1007 = distinct !DILexicalBlock(scope: !1008, file: !66, line: 95, column: 4)
!1008 = distinct !DILexicalBlock(scope: !1003, file: !66, line: 95, column: 4)
!1009 = !DILocation(line: 95, column: 4, scope: !1008)
!1010 = !DILocation(line: 0, scope: !336, inlinedAt: !1011)
!1011 = distinct !DILocation(line: 95, column: 4, scope: !1012)
!1012 = distinct !DILexicalBlock(scope: !1003, file: !66, line: 95, column: 4)
!1013 = !DILocation(line: 0, scope: !344, inlinedAt: !1014)
!1014 = distinct !DILocation(line: 84, column: 10, scope: !350, inlinedAt: !1011)
!1015 = !DILocation(line: 0, scope: !352, inlinedAt: !1016)
!1016 = distinct !DILocation(line: 69, column: 10, scope: !358, inlinedAt: !1014)
!1017 = !DILocation(line: 19, column: 1, scope: !352, inlinedAt: !1016)
!1018 = !DILocation(line: 95, column: 4, scope: !1012)
!1019 = distinct !{!1019, !1002, !1002}
!1020 = !DILocation(line: 102, column: 36, scope: !210)
!1021 = !DILocation(line: 102, column: 12, scope: !210)
!1022 = !DILocation(line: 0, scope: !210)
!1023 = !DILocation(line: 103, column: 4, scope: !210)
!1024 = !DILocation(line: 104, column: 19, scope: !210)
!1025 = !DILocation(line: 106, column: 15, scope: !1026)
!1026 = distinct !DILexicalBlock(scope: !210, file: !66, line: 106, column: 8)
!1027 = !DILocation(line: 106, column: 8, scope: !210)
!1028 = !DILocation(line: 108, column: 20, scope: !1029)
!1029 = distinct !DILexicalBlock(scope: !1026, file: !66, line: 106, column: 21)
!1030 = !DILocation(line: 108, column: 14, scope: !1029)
!1031 = !DILocation(line: 108, column: 5, scope: !1029)
!1032 = !DILocation(line: 108, column: 18, scope: !1029)
!1033 = !DILocation(line: 109, column: 5, scope: !1029)
!1034 = distinct !{!1034, !998, !1035}
!1035 = !DILocation(line: 167, column: 3, scope: !212)
!1036 = !DILocation(line: 132, column: 8, scope: !210)
!1037 = !DILocation(line: 134, column: 5, scope: !1038)
!1038 = distinct !DILexicalBlock(scope: !1039, file: !66, line: 134, column: 5)
!1039 = distinct !DILexicalBlock(scope: !1040, file: !66, line: 132, column: 22)
!1040 = distinct !DILexicalBlock(scope: !210, file: !66, line: 132, column: 8)
!1041 = !DILocation(line: 134, column: 5, scope: !1039)
!1042 = !DILocation(line: 135, column: 25, scope: !1039)
!1043 = !DILocation(line: 135, column: 15, scope: !1039)
!1044 = !DILocation(line: 137, column: 21, scope: !1039)
!1045 = !DILocation(line: 137, column: 19, scope: !1039)
!1046 = !DILocation(line: 138, column: 5, scope: !1039)
!1047 = !DILocation(line: 138, column: 20, scope: !1039)
!1048 = !DILocation(line: 139, column: 15, scope: !1039)
!1049 = !DILocation(line: 139, column: 5, scope: !1039)
!1050 = !DILocation(line: 139, column: 20, scope: !1039)
!1051 = !DILocation(line: 140, column: 15, scope: !1039)
!1052 = !DILocation(line: 140, column: 5, scope: !1039)
!1053 = !DILocation(line: 140, column: 20, scope: !1039)
!1054 = !DILocation(line: 141, column: 15, scope: !1039)
!1055 = !DILocation(line: 141, column: 5, scope: !1039)
!1056 = !DILocation(line: 141, column: 20, scope: !1039)
!1057 = !DILocation(line: 142, column: 15, scope: !1039)
!1058 = !DILocation(line: 142, column: 5, scope: !1039)
!1059 = !DILocation(line: 142, column: 20, scope: !1039)
!1060 = !DILocation(line: 143, column: 15, scope: !1039)
!1061 = !DILocation(line: 143, column: 5, scope: !1039)
!1062 = !DILocation(line: 143, column: 20, scope: !1039)
!1063 = !DILocation(line: 145, column: 4, scope: !1039)
!1064 = !DILocation(line: 148, column: 21, scope: !1065)
!1065 = distinct !DILexicalBlock(scope: !1066, file: !66, line: 145, column: 29)
!1066 = distinct !DILexicalBlock(scope: !1040, file: !66, line: 145, column: 15)
!1067 = !DILocation(line: 148, column: 19, scope: !1065)
!1068 = !DILocation(line: 149, column: 5, scope: !1065)
!1069 = !DILocation(line: 149, column: 20, scope: !1065)
!1070 = !DILocation(line: 150, column: 15, scope: !1065)
!1071 = !DILocation(line: 150, column: 5, scope: !1065)
!1072 = !DILocation(line: 150, column: 20, scope: !1065)
!1073 = !DILocation(line: 151, column: 15, scope: !1065)
!1074 = !DILocation(line: 151, column: 5, scope: !1065)
!1075 = !DILocation(line: 151, column: 20, scope: !1065)
!1076 = !DILocation(line: 152, column: 15, scope: !1065)
!1077 = !DILocation(line: 152, column: 5, scope: !1065)
!1078 = !DILocation(line: 152, column: 20, scope: !1065)
!1079 = !DILocation(line: 153, column: 15, scope: !1065)
!1080 = !DILocation(line: 153, column: 5, scope: !1065)
!1081 = !DILocation(line: 153, column: 20, scope: !1065)
!1082 = !DILocation(line: 154, column: 15, scope: !1065)
!1083 = !DILocation(line: 154, column: 5, scope: !1065)
!1084 = !DILocation(line: 154, column: 20, scope: !1065)
!1085 = !DILocation(line: 155, column: 15, scope: !1065)
!1086 = !DILocation(line: 155, column: 5, scope: !1065)
!1087 = !DILocation(line: 155, column: 20, scope: !1065)
!1088 = !DILocation(line: 156, column: 15, scope: !1065)
!1089 = !DILocation(line: 156, column: 5, scope: !1065)
!1090 = !DILocation(line: 156, column: 20, scope: !1065)
!1091 = !DILocation(line: 157, column: 15, scope: !1065)
!1092 = !DILocation(line: 157, column: 5, scope: !1065)
!1093 = !DILocation(line: 157, column: 20, scope: !1065)
!1094 = !DILocation(line: 158, column: 15, scope: !1065)
!1095 = !DILocation(line: 158, column: 5, scope: !1065)
!1096 = !DILocation(line: 158, column: 20, scope: !1065)
!1097 = !DILocation(line: 160, column: 4, scope: !1065)
!1098 = !DILocation(line: 163, column: 22, scope: !1099)
!1099 = distinct !DILexicalBlock(scope: !1066, file: !66, line: 160, column: 11)
!1100 = !DILocation(line: 163, column: 20, scope: !1099)
!1101 = !DILocation(line: 164, column: 13, scope: !1099)
!1102 = !DILocation(line: 164, column: 28, scope: !1099)
!1103 = !DILocation(line: 164, column: 5, scope: !1099)
!1104 = !DILocation(line: 0, scope: !1040)
!1105 = !DILocation(line: 167, column: 3, scope: !211)
!1106 = !DILocation(line: 0, scope: !212)
!1107 = !DILocation(line: 89, column: 17, scope: !211)
!1108 = !DILocation(line: 173, column: 3, scope: !1109)
!1109 = distinct !DILexicalBlock(scope: !1110, file: !66, line: 173, column: 3)
!1110 = distinct !DILexicalBlock(scope: !1111, file: !66, line: 168, column: 59)
!1111 = distinct !DILexicalBlock(scope: !208, file: !66, line: 168, column: 13)
!1112 = !DILocation(line: 175, column: 3, scope: !1113)
!1113 = distinct !DILexicalBlock(scope: !1110, file: !66, line: 175, column: 3)
!1114 = !DILocation(line: 175, column: 3, scope: !1110)
!1115 = !DILocation(line: 0, scope: !547, inlinedAt: !1116)
!1116 = distinct !DILocation(line: 177, column: 9, scope: !1110)
!1117 = !DILocation(line: 0, scope: !554, inlinedAt: !1118)
!1118 = distinct !DILocation(line: 31, column: 10, scope: !560, inlinedAt: !1116)
!1119 = !DILocation(line: 17, column: 1, scope: !554, inlinedAt: !1118)
!1120 = !DILocation(line: 177, column: 9, scope: !1110)
!1121 = !DILocation(line: 0, scope: !547, inlinedAt: !1122)
!1122 = distinct !DILocation(line: 178, column: 10, scope: !1110)
!1123 = !DILocation(line: 0, scope: !554, inlinedAt: !1124)
!1124 = distinct !DILocation(line: 31, column: 10, scope: !560, inlinedAt: !1122)
!1125 = !DILocation(line: 17, column: 1, scope: !554, inlinedAt: !1124)
!1126 = !DILocation(line: 178, column: 10, scope: !1110)
!1127 = !DILocation(line: 180, column: 3, scope: !1128)
!1128 = distinct !DILexicalBlock(scope: !1110, file: !66, line: 180, column: 3)
!1129 = !DILocation(line: 180, column: 3, scope: !1110)
!1130 = !DILocation(line: 181, column: 7, scope: !1131)
!1131 = distinct !DILexicalBlock(scope: !1110, file: !66, line: 181, column: 7)
!1132 = !DILocation(line: 181, column: 7, scope: !1110)
!1133 = !DILocation(line: 183, column: 3, scope: !1134)
!1134 = distinct !DILexicalBlock(scope: !1110, file: !66, line: 183, column: 3)
!1135 = !DILocation(line: 183, column: 3, scope: !1110)
!1136 = !DILocation(line: 185, column: 3, scope: !1110)
!1137 = !DILocation(line: 186, column: 11, scope: !1110)
!1138 = !DILocation(line: 187, column: 12, scope: !1110)
!1139 = !DILocation(line: 189, column: 3, scope: !1110)
!1140 = !DILocation(line: 202, column: 15, scope: !1141)
!1141 = distinct !DILexicalBlock(scope: !1142, file: !66, line: 201, column: 3)
!1142 = distinct !DILexicalBlock(scope: !1143, file: !66, line: 201, column: 3)
!1143 = distinct !DILexicalBlock(scope: !1111, file: !66, line: 191, column: 9)
!1144 = !DILocation(line: 204, column: 15, scope: !1145)
!1145 = distinct !DILexicalBlock(scope: !1146, file: !66, line: 203, column: 3)
!1146 = distinct !DILexicalBlock(scope: !1143, file: !66, line: 203, column: 3)
!1147 = !DILocation(line: 206, column: 15, scope: !1148)
!1148 = distinct !DILexicalBlock(scope: !1149, file: !66, line: 205, column: 3)
!1149 = distinct !DILexicalBlock(scope: !1143, file: !66, line: 205, column: 3)
!1150 = !DILocation(line: 208, column: 15, scope: !1151)
!1151 = distinct !DILexicalBlock(scope: !1152, file: !66, line: 207, column: 3)
!1152 = distinct !DILexicalBlock(scope: !1143, file: !66, line: 207, column: 3)
!1153 = !DILocation(line: 211, column: 15, scope: !1154)
!1154 = distinct !DILexicalBlock(scope: !1155, file: !66, line: 210, column: 3)
!1155 = distinct !DILexicalBlock(scope: !1143, file: !66, line: 210, column: 3)
!1156 = !DILocation(line: 748, column: 15, scope: !602, inlinedAt: !1157)
!1157 = distinct !DILocation(line: 220, column: 2, scope: !1158)
!1158 = distinct !DILexicalBlock(scope: !181, file: !66, line: 220, column: 2)
!1159 = !DILocation(line: 0, scope: !208)
!1160 = !DILocation(line: 0, scope: !602, inlinedAt: !1157)
!1161 = !DILocation(line: 747, column: 9, scope: !602, inlinedAt: !1157)
!1162 = !DILocation(line: 220, column: 2, scope: !181)
!1163 = !DILocation(line: 0, scope: !616, inlinedAt: !1164)
!1164 = distinct !DILocation(line: 221, column: 2, scope: !1165)
!1165 = distinct !DILexicalBlock(scope: !181, file: !66, line: 221, column: 2)
!1166 = !DILocation(line: 730, column: 9, scope: !616, inlinedAt: !1164)
!1167 = !DILocation(line: 221, column: 2, scope: !181)
!1168 = !DILocation(line: 230, column: 3, scope: !1169)
!1169 = distinct !DILexicalBlock(scope: !217, file: !66, line: 230, column: 3)
!1170 = !DILocation(line: 230, column: 3, scope: !217)
!1171 = !DILocation(line: 230, column: 3, scope: !1172)
!1172 = distinct !DILexicalBlock(scope: !1173, file: !66, line: 230, column: 3)
!1173 = distinct !DILexicalBlock(scope: !1169, file: !66, line: 230, column: 3)
!1174 = !DILocation(line: 230, column: 3, scope: !1173)
!1175 = !DILocation(line: 230, column: 3, scope: !1176)
!1176 = distinct !DILexicalBlock(scope: !1177, file: !66, line: 230, column: 3)
!1177 = distinct !DILexicalBlock(scope: !1172, file: !66, line: 230, column: 3)
!1178 = !DILocation(line: 230, column: 3, scope: !1177)
!1179 = !DILocation(line: 0, scope: !336, inlinedAt: !1180)
!1180 = distinct !DILocation(line: 230, column: 3, scope: !1181)
!1181 = distinct !DILexicalBlock(scope: !1172, file: !66, line: 230, column: 3)
!1182 = !DILocation(line: 0, scope: !344, inlinedAt: !1183)
!1183 = distinct !DILocation(line: 84, column: 10, scope: !350, inlinedAt: !1180)
!1184 = !DILocation(line: 0, scope: !352, inlinedAt: !1185)
!1185 = distinct !DILocation(line: 69, column: 10, scope: !358, inlinedAt: !1183)
!1186 = !DILocation(line: 19, column: 1, scope: !352, inlinedAt: !1185)
!1187 = !DILocation(line: 230, column: 3, scope: !1181)
!1188 = distinct !{!1188, !1171, !1171}
!1189 = !DILocation(line: 231, column: 34, scope: !217)
!1190 = !DILocation(line: 231, column: 11, scope: !217)
!1191 = !DILocation(line: 0, scope: !217)
!1192 = !DILocation(line: 232, column: 13, scope: !1193)
!1193 = distinct !DILexicalBlock(scope: !217, file: !66, line: 232, column: 7)
!1194 = !DILocation(line: 232, column: 7, scope: !217)
!1195 = !DILocation(line: 234, column: 4, scope: !1196)
!1196 = distinct !DILexicalBlock(scope: !1193, file: !66, line: 232, column: 41)
!1197 = !DILocation(line: 236, column: 13, scope: !1196)
!1198 = !DILocation(line: 236, column: 38, scope: !1196)
!1199 = !DILocation(line: 237, column: 5, scope: !1196)
!1200 = !DILocation(line: 236, column: 48, scope: !1196)
!1201 = !DILocation(line: 235, column: 12, scope: !1196)
!1202 = !DILocation(line: 238, column: 3, scope: !1196)
!1203 = !DILocation(line: 239, column: 3, scope: !217)
!1204 = !DILocation(line: 240, column: 13, scope: !1205)
!1205 = distinct !DILexicalBlock(scope: !217, file: !66, line: 240, column: 7)
!1206 = !DILocation(line: 240, column: 7, scope: !217)
!1207 = !DILocation(line: 242, column: 8, scope: !1208)
!1208 = distinct !DILexicalBlock(scope: !1209, file: !66, line: 242, column: 8)
!1209 = distinct !DILexicalBlock(scope: !1205, file: !66, line: 240, column: 32)
!1210 = !DILocation(line: 242, column: 8, scope: !1209)
!1211 = !DILocation(line: 244, column: 29, scope: !1209)
!1212 = !DILocation(line: 244, column: 18, scope: !1209)
!1213 = !DILocation(line: 244, column: 13, scope: !1209)
!1214 = !DILocation(line: 244, column: 16, scope: !1209)
!1215 = !DILocation(line: 245, column: 4, scope: !1209)
!1216 = !DILocation(line: 250, column: 9, scope: !217)
!1217 = !DILocation(line: 251, column: 3, scope: !1218)
!1218 = distinct !DILexicalBlock(scope: !217, file: !66, line: 251, column: 3)
!1219 = !DILocation(line: 251, column: 3, scope: !217)
!1220 = !DILocation(line: 251, column: 3, scope: !1221)
!1221 = distinct !DILexicalBlock(scope: !1222, file: !66, line: 251, column: 3)
!1222 = distinct !DILexicalBlock(scope: !1218, file: !66, line: 251, column: 3)
!1223 = !DILocation(line: 251, column: 3, scope: !1222)
!1224 = !DILocation(line: 0, scope: !336, inlinedAt: !1225)
!1225 = distinct !DILocation(line: 251, column: 3, scope: !1226)
!1226 = distinct !DILexicalBlock(scope: !1221, file: !66, line: 251, column: 3)
!1227 = !DILocation(line: 0, scope: !344, inlinedAt: !1228)
!1228 = distinct !DILocation(line: 84, column: 10, scope: !350, inlinedAt: !1225)
!1229 = !DILocation(line: 0, scope: !352, inlinedAt: !1230)
!1230 = distinct !DILocation(line: 69, column: 10, scope: !358, inlinedAt: !1228)
!1231 = !DILocation(line: 19, column: 1, scope: !352, inlinedAt: !1230)
!1232 = !DILocation(line: 251, column: 3, scope: !1226)
!1233 = !DILocation(line: 251, column: 3, scope: !1234)
!1234 = distinct !DILexicalBlock(scope: !1235, file: !66, line: 251, column: 3)
!1235 = distinct !DILexicalBlock(scope: !1221, file: !66, line: 251, column: 3)
!1236 = !DILocation(line: 251, column: 3, scope: !1235)
!1237 = distinct !{!1237, !1220, !1220}
!1238 = !DILocation(line: 255, column: 19, scope: !217)
!1239 = !DILocation(line: 256, column: 5, scope: !217)
!1240 = !DILocation(line: 255, column: 49, scope: !217)
!1241 = !DILocation(line: 264, column: 7, scope: !1242)
!1242 = distinct !DILexicalBlock(scope: !217, file: !66, line: 264, column: 7)
!1243 = !DILocation(line: 264, column: 7, scope: !217)
!1244 = !DILocation(line: 265, column: 8, scope: !1245)
!1245 = distinct !DILexicalBlock(scope: !1246, file: !66, line: 265, column: 8)
!1246 = distinct !DILexicalBlock(scope: !1242, file: !66, line: 264, column: 59)
!1247 = !DILocation(line: 0, scope: !1246)
!1248 = !DILocation(line: 272, column: 34, scope: !217)
!1249 = !DILocation(line: 272, column: 11, scope: !217)
!1250 = !DILocation(line: 273, column: 13, scope: !1251)
!1251 = distinct !DILexicalBlock(scope: !217, file: !66, line: 273, column: 7)
!1252 = !DILocation(line: 273, column: 7, scope: !217)
!1253 = !DILocation(line: 275, column: 4, scope: !1254)
!1254 = distinct !DILexicalBlock(scope: !1251, file: !66, line: 273, column: 41)
!1255 = !DILocation(line: 277, column: 13, scope: !1254)
!1256 = !DILocation(line: 277, column: 38, scope: !1254)
!1257 = !DILocation(line: 278, column: 5, scope: !1254)
!1258 = !DILocation(line: 277, column: 48, scope: !1254)
!1259 = !DILocation(line: 276, column: 12, scope: !1254)
!1260 = !DILocation(line: 279, column: 3, scope: !1254)
!1261 = !DILocation(line: 280, column: 3, scope: !217)
!1262 = !DILocation(line: 281, column: 9, scope: !217)
!1263 = !DILocation(line: 293, column: 19, scope: !217)
!1264 = !DILocation(line: 294, column: 5, scope: !217)
!1265 = !DILocation(line: 293, column: 47, scope: !217)
!1266 = !DILocation(line: 298, column: 3, scope: !1267)
!1267 = distinct !DILexicalBlock(scope: !217, file: !66, line: 298, column: 3)
!1268 = !DILocation(line: 298, column: 3, scope: !217)
!1269 = !DILocation(line: 304, column: 14, scope: !224)
!1270 = !DILocation(line: 304, column: 32, scope: !224)
!1271 = !DILocation(line: 0, scope: !224)
!1272 = !DILocation(line: 0, scope: !730, inlinedAt: !1273)
!1273 = distinct !DILocation(line: 311, column: 4, scope: !1274)
!1274 = distinct !DILexicalBlock(scope: !224, file: !66, line: 307, column: 3)
!1275 = !DILocation(line: 0, scope: !739, inlinedAt: !1276)
!1276 = distinct !DILocation(line: 773, column: 23, scope: !730, inlinedAt: !1273)
!1277 = !DILocation(line: 20, column: 1, scope: !739, inlinedAt: !1276)
!1278 = !DILocation(line: 0, scope: !749, inlinedAt: !1279)
!1279 = distinct !DILocation(line: 773, column: 2, scope: !730, inlinedAt: !1273)
!1280 = !DILocation(line: 20, column: 1, scope: !749, inlinedAt: !1279)
!1281 = !DILocation(line: 313, column: 42, scope: !1274)
!1282 = !DILocation(line: 314, column: 19, scope: !1274)
!1283 = !DILocation(line: 0, scope: !730, inlinedAt: !1284)
!1284 = distinct !DILocation(line: 313, column: 4, scope: !1274)
!1285 = !DILocation(line: 0, scope: !739, inlinedAt: !1286)
!1286 = distinct !DILocation(line: 773, column: 23, scope: !730, inlinedAt: !1284)
!1287 = !DILocation(line: 20, column: 1, scope: !739, inlinedAt: !1286)
!1288 = !DILocation(line: 0, scope: !749, inlinedAt: !1289)
!1289 = distinct !DILocation(line: 773, column: 2, scope: !730, inlinedAt: !1284)
!1290 = !DILocation(line: 20, column: 1, scope: !749, inlinedAt: !1289)
!1291 = !DILocation(line: 315, column: 42, scope: !1274)
!1292 = !DILocation(line: 316, column: 19, scope: !1274)
!1293 = !DILocation(line: 0, scope: !730, inlinedAt: !1294)
!1294 = distinct !DILocation(line: 315, column: 4, scope: !1274)
!1295 = !DILocation(line: 0, scope: !739, inlinedAt: !1296)
!1296 = distinct !DILocation(line: 773, column: 23, scope: !730, inlinedAt: !1294)
!1297 = !DILocation(line: 20, column: 1, scope: !739, inlinedAt: !1296)
!1298 = !DILocation(line: 0, scope: !749, inlinedAt: !1299)
!1299 = distinct !DILocation(line: 773, column: 2, scope: !730, inlinedAt: !1294)
!1300 = !DILocation(line: 20, column: 1, scope: !749, inlinedAt: !1299)
!1301 = !DILocation(line: 317, column: 3, scope: !1274)
!1302 = !DILocation(line: 0, scope: !223)
!1303 = !DILocation(line: 320, column: 23, scope: !223)
!1304 = !DILocation(line: 323, column: 8, scope: !232)
!1305 = !DILocation(line: 322, column: 8, scope: !223)
!1306 = !DILocation(line: 324, column: 9, scope: !231)
!1307 = !DILocation(line: 0, scope: !730, inlinedAt: !1308)
!1308 = distinct !DILocation(line: 325, column: 6, scope: !1309)
!1309 = distinct !DILexicalBlock(scope: !230, file: !66, line: 324, column: 29)
!1310 = !DILocation(line: 0, scope: !739, inlinedAt: !1311)
!1311 = distinct !DILocation(line: 773, column: 23, scope: !730, inlinedAt: !1308)
!1312 = !DILocation(line: 20, column: 1, scope: !739, inlinedAt: !1311)
!1313 = !DILocation(line: 0, scope: !749, inlinedAt: !1314)
!1314 = distinct !DILocation(line: 773, column: 2, scope: !730, inlinedAt: !1308)
!1315 = !DILocation(line: 20, column: 1, scope: !749, inlinedAt: !1314)
!1316 = !DILocation(line: 328, column: 14, scope: !1317)
!1317 = distinct !DILexicalBlock(scope: !1309, file: !66, line: 328, column: 10)
!1318 = !DILocation(line: 328, column: 10, scope: !1309)
!1319 = !DILocation(line: 327, column: 10, scope: !1309)
!1320 = !DILocation(line: 329, column: 7, scope: !1321)
!1321 = distinct !DILexicalBlock(scope: !1317, file: !66, line: 328, column: 21)
!1322 = !DILocation(line: 0, scope: !1309)
!1323 = !DILocation(line: 20, column: 1, scope: !739, inlinedAt: !1324)
!1324 = distinct !DILocation(line: 773, column: 23, scope: !730, inlinedAt: !1325)
!1325 = distinct !DILocation(line: 330, column: 8, scope: !1326)
!1326 = distinct !DILexicalBlock(scope: !1321, file: !66, line: 329, column: 10)
!1327 = !DILocation(line: 20, column: 1, scope: !749, inlinedAt: !1328)
!1328 = distinct !DILocation(line: 773, column: 2, scope: !730, inlinedAt: !1325)
!1329 = distinct !{!1329, !1320, !1330, !807, !808}
!1330 = !DILocation(line: 333, column: 25, scope: !1321)
!1331 = !DILocation(line: 333, column: 7, scope: !1326)
!1332 = !DILocation(line: 0, scope: !730, inlinedAt: !1325)
!1333 = !DILocation(line: 0, scope: !739, inlinedAt: !1324)
!1334 = !DILocation(line: 0, scope: !749, inlinedAt: !1328)
!1335 = !DILocation(line: 332, column: 12, scope: !1326)
!1336 = !DILocation(line: 333, column: 20, scope: !1321)
!1337 = distinct !{!1337, !1320, !1330, !807}
!1338 = !DILocation(line: 335, column: 23, scope: !229)
!1339 = !DILocation(line: 335, column: 16, scope: !230)
!1340 = !DILocation(line: 336, column: 43, scope: !228)
!1341 = !DILocation(line: 336, column: 37, scope: !228)
!1342 = !DILocation(line: 0, scope: !821, inlinedAt: !1343)
!1343 = distinct !DILocation(line: 336, column: 25, scope: !228)
!1344 = !DILocation(line: 763, column: 6, scope: !821, inlinedAt: !1343)
!1345 = !DILocation(line: 764, column: 9, scope: !821, inlinedAt: !1343)
!1346 = !DILocation(line: 764, column: 4, scope: !821, inlinedAt: !1343)
!1347 = !DILocation(line: 765, column: 9, scope: !821, inlinedAt: !1343)
!1348 = !DILocation(line: 765, column: 4, scope: !821, inlinedAt: !1343)
!1349 = !DILocation(line: 766, column: 9, scope: !821, inlinedAt: !1343)
!1350 = !DILocation(line: 766, column: 4, scope: !821, inlinedAt: !1343)
!1351 = !DILocation(line: 0, scope: !228)
!1352 = !DILocation(line: 337, column: 6, scope: !228)
!1353 = !DILocation(line: 20, column: 1, scope: !749, inlinedAt: !1354)
!1354 = distinct !DILocation(line: 338, column: 7, scope: !1355)
!1355 = distinct !DILexicalBlock(scope: !228, file: !66, line: 337, column: 9)
!1356 = distinct !{!1356, !1352, !1357, !807, !808}
!1357 = !DILocation(line: 341, column: 24, scope: !228)
!1358 = !DILocation(line: 341, column: 6, scope: !1355)
!1359 = !DILocation(line: 0, scope: !749, inlinedAt: !1354)
!1360 = !DILocation(line: 340, column: 11, scope: !1355)
!1361 = !DILocation(line: 341, column: 19, scope: !228)
!1362 = distinct !{!1362, !1352, !1357, !808, !807}
!1363 = !DILocation(line: 343, column: 19, scope: !1364)
!1364 = distinct !DILexicalBlock(scope: !229, file: !66, line: 342, column: 12)
!1365 = !DILocation(line: 343, column: 15, scope: !1364)
!1366 = !DILocation(line: 343, column: 10, scope: !1364)
!1367 = !DILocation(line: 343, column: 13, scope: !1364)
!1368 = !DILocation(line: 344, column: 19, scope: !1364)
!1369 = !DILocation(line: 344, column: 15, scope: !1364)
!1370 = !DILocation(line: 344, column: 10, scope: !1364)
!1371 = !DILocation(line: 344, column: 13, scope: !1364)
!1372 = !DILocation(line: 345, column: 6, scope: !1364)
!1373 = !DILocation(line: 0, scope: !1364)
!1374 = !DILocation(line: 346, column: 20, scope: !1375)
!1375 = distinct !DILexicalBlock(scope: !1364, file: !66, line: 345, column: 9)
!1376 = !DILocation(line: 346, column: 16, scope: !1375)
!1377 = !DILocation(line: 346, column: 11, scope: !1375)
!1378 = !DILocation(line: 346, column: 14, scope: !1375)
!1379 = !DILocation(line: 347, column: 19, scope: !1364)
!1380 = !DILocation(line: 347, column: 6, scope: !1375)
!1381 = distinct !{!1381, !1372, !1382, !807}
!1382 = !DILocation(line: 347, column: 24, scope: !1364)
!1383 = !DILocation(line: 350, column: 18, scope: !1384)
!1384 = distinct !DILexicalBlock(scope: !232, file: !66, line: 349, column: 11)
!1385 = !DILocation(line: 350, column: 14, scope: !1384)
!1386 = !DILocation(line: 350, column: 9, scope: !1384)
!1387 = !DILocation(line: 350, column: 12, scope: !1384)
!1388 = !DILocation(line: 351, column: 18, scope: !1384)
!1389 = !DILocation(line: 351, column: 14, scope: !1384)
!1390 = !DILocation(line: 351, column: 9, scope: !1384)
!1391 = !DILocation(line: 351, column: 12, scope: !1384)
!1392 = !DILocation(line: 352, column: 5, scope: !1384)
!1393 = !DILocation(line: 353, column: 15, scope: !1394)
!1394 = distinct !DILexicalBlock(scope: !1384, file: !66, line: 352, column: 8)
!1395 = !DILocation(line: 353, column: 13, scope: !1394)
!1396 = distinct !{!1396, !1392, !1397, !807, !808}
!1397 = !DILocation(line: 354, column: 23, scope: !1384)
!1398 = !DILocation(line: 354, column: 5, scope: !1394)
!1399 = distinct !{!1399, !1392, !1397, !807, !808}
!1400 = !DILocation(line: 0, scope: !1384)
!1401 = !DILocation(line: 353, column: 19, scope: !1394)
!1402 = !DILocation(line: 353, column: 10, scope: !1394)
!1403 = !DILocation(line: 354, column: 18, scope: !1384)
!1404 = distinct !{!1404, !1392, !1397, !807}
!1405 = !DILocation(line: 358, column: 12, scope: !217)
!1406 = !DILocation(line: 359, column: 2, scope: !218)
!1407 = distinct !{!1407, !1408, !1409}
!1408 = !DILocation(line: 224, column: 2, scope: !219)
!1409 = !DILocation(line: 359, column: 2, scope: !219)
!1410 = !DILocation(line: 361, column: 1, scope: !181)
!1411 = !DILocation(line: 364, column: 7, scope: !1412)
!1412 = distinct !DILexicalBlock(scope: !181, file: !66, line: 364, column: 6)
!1413 = !DILocation(line: 364, column: 6, scope: !181)
!1414 = !DILocation(line: 369, column: 6, scope: !1415)
!1415 = distinct !DILexicalBlock(scope: !181, file: !66, line: 369, column: 6)
!1416 = !DILocation(line: 369, column: 6, scope: !181)
!1417 = !DILocation(line: 370, column: 37, scope: !1418)
!1418 = distinct !DILexicalBlock(scope: !1415, file: !66, line: 369, column: 29)
!1419 = !DILocation(line: 370, column: 26, scope: !1418)
!1420 = !DILocation(line: 371, column: 2, scope: !1418)
!1421 = !DILocation(line: 372, column: 16, scope: !1422)
!1422 = distinct !DILexicalBlock(scope: !1423, file: !66, line: 372, column: 7)
!1423 = distinct !DILexicalBlock(scope: !1415, file: !66, line: 371, column: 9)
!1424 = !DILocation(line: 372, column: 7, scope: !1423)
!1425 = !DILocation(line: 375, column: 2, scope: !181)
!1426 = !DILocation(line: 376, column: 1, scope: !181)
!1427 = distinct !DISubprogram(name: "build_decode_table", scope: !15, file: !15, line: 507, type: !1428, scopeLine: 514, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1436)
!1428 = !DISubroutineType(types: !1429)
!1429 = !{!295, !1430, !1431, !1433, !1434, !1433, !1433, !1435}
!1430 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !21, size: 64)
!1431 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1432, size: 64)
!1432 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !78)
!1433 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !7)
!1434 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !168, size: 64)
!1435 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !26, size: 64)
!1436 = !{!1437, !1438, !1439, !1440, !1441, !1442, !1443, !1444, !1446, !1447, !1448, !1449, !1450, !1451, !1452, !1453, !1454, !1455, !1456, !1457, !1458, !1459, !1462, !1464, !1468, !1469, !1470, !1471, !1472}
!1437 = !DILocalVariable(name: "decode_table", arg: 1, scope: !1427, file: !15, line: 507, type: !1430)
!1438 = !DILocalVariable(name: "lens", arg: 2, scope: !1427, file: !15, line: 508, type: !1431)
!1439 = !DILocalVariable(name: "num_syms", arg: 3, scope: !1427, file: !15, line: 509, type: !1433)
!1440 = !DILocalVariable(name: "decode_results", arg: 4, scope: !1427, file: !15, line: 510, type: !1434)
!1441 = !DILocalVariable(name: "table_bits", arg: 5, scope: !1427, file: !15, line: 511, type: !1433)
!1442 = !DILocalVariable(name: "max_codeword_len", arg: 6, scope: !1427, file: !15, line: 512, type: !1433)
!1443 = !DILocalVariable(name: "working_space", arg: 7, scope: !1427, file: !15, line: 513, type: !1435)
!1444 = !DILocalVariable(name: "len_counts", scope: !1427, file: !15, line: 515, type: !1445)
!1445 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !1435)
!1446 = !DILocalVariable(name: "offsets", scope: !1427, file: !15, line: 516, type: !1445)
!1447 = !DILocalVariable(name: "sorted_syms", scope: !1427, file: !15, line: 517, type: !1445)
!1448 = !DILocalVariable(name: "len", scope: !1427, file: !15, line: 518, type: !7)
!1449 = !DILocalVariable(name: "sym", scope: !1427, file: !15, line: 519, type: !7)
!1450 = !DILocalVariable(name: "remainder", scope: !1427, file: !15, line: 520, type: !46)
!1451 = !DILocalVariable(name: "sym_idx", scope: !1427, file: !15, line: 521, type: !7)
!1452 = !DILocalVariable(name: "codeword_len", scope: !1427, file: !15, line: 522, type: !7)
!1453 = !DILocalVariable(name: "codeword_reversed", scope: !1427, file: !15, line: 523, type: !7)
!1454 = !DILocalVariable(name: "cur_codeword_prefix", scope: !1427, file: !15, line: 524, type: !7)
!1455 = !DILocalVariable(name: "cur_table_start", scope: !1427, file: !15, line: 525, type: !7)
!1456 = !DILocalVariable(name: "cur_table_bits", scope: !1427, file: !15, line: 526, type: !7)
!1457 = !DILocalVariable(name: "num_dropped_bits", scope: !1427, file: !15, line: 527, type: !7)
!1458 = !DILocalVariable(name: "table_mask", scope: !1427, file: !15, line: 528, type: !1433)
!1459 = !DILocalVariable(name: "entry", scope: !1460, file: !15, line: 573, type: !21)
!1460 = distinct !DILexicalBlock(scope: !1461, file: !15, line: 565, column: 32)
!1461 = distinct !DILexicalBlock(scope: !1427, file: !15, line: 565, column: 6)
!1462 = !DILocalVariable(name: "i", scope: !1463, file: !15, line: 574, type: !7)
!1463 = distinct !DILexicalBlock(scope: !1460, file: !15, line: 574, column: 3)
!1464 = !DILocalVariable(name: "sym", scope: !1465, file: !15, line: 606, type: !7)
!1465 = distinct !DILexicalBlock(scope: !1466, file: !15, line: 605, column: 11)
!1466 = distinct !DILexicalBlock(scope: !1467, file: !15, line: 605, column: 2)
!1467 = distinct !DILexicalBlock(scope: !1427, file: !15, line: 605, column: 2)
!1468 = !DILocalVariable(name: "entry", scope: !1465, file: !15, line: 607, type: !21)
!1469 = !DILocalVariable(name: "i", scope: !1465, file: !15, line: 608, type: !7)
!1470 = !DILocalVariable(name: "end", scope: !1465, file: !15, line: 609, type: !7)
!1471 = !DILocalVariable(name: "increment", scope: !1465, file: !15, line: 610, type: !7)
!1472 = !DILocalVariable(name: "bit", scope: !1465, file: !15, line: 611, type: !7)
!1473 = !DILocation(line: 0, scope: !1427)
!1474 = !DILocation(line: 516, column: 61, scope: !1427)
!1475 = !DILocation(line: 516, column: 25, scope: !1427)
!1476 = !DILocation(line: 517, column: 45, scope: !1427)
!1477 = !DILocation(line: 517, column: 29, scope: !1427)
!1478 = !DILocation(line: 528, column: 34, scope: !1427)
!1479 = !DILocation(line: 531, column: 2, scope: !1480)
!1480 = distinct !DILexicalBlock(scope: !1427, file: !15, line: 531, column: 2)
!1481 = !DILocation(line: 532, column: 19, scope: !1482)
!1482 = distinct !DILexicalBlock(scope: !1480, file: !15, line: 531, column: 2)
!1483 = !{!564, !564, i64 0}
!1484 = !DILocation(line: 528, column: 49, scope: !1427)
!1485 = !DILocation(line: 533, column: 20, scope: !1486)
!1486 = distinct !DILexicalBlock(scope: !1487, file: !15, line: 533, column: 2)
!1487 = distinct !DILexicalBlock(scope: !1427, file: !15, line: 533, column: 2)
!1488 = !DILocation(line: 533, column: 2, scope: !1487)
!1489 = !DILocation(line: 534, column: 14, scope: !1486)
!1490 = !DILocation(line: 534, column: 3, scope: !1486)
!1491 = !DILocation(line: 534, column: 24, scope: !1486)
!1492 = !DILocation(line: 533, column: 35, scope: !1486)
!1493 = distinct !{!1493, !1488, !1494}
!1494 = !DILocation(line: 534, column: 24, scope: !1487)
!1495 = distinct !{!1495, !1496}
!1496 = !{!"llvm.loop.unroll.disable"}
!1497 = !DILocation(line: 541, column: 13, scope: !1427)
!1498 = !DILocation(line: 542, column: 20, scope: !1499)
!1499 = distinct !DILexicalBlock(scope: !1500, file: !15, line: 542, column: 2)
!1500 = distinct !DILexicalBlock(scope: !1427, file: !15, line: 542, column: 2)
!1501 = !DILocation(line: 542, column: 2, scope: !1500)
!1502 = !DILocation(line: 543, column: 22, scope: !1499)
!1503 = !DILocation(line: 543, column: 37, scope: !1499)
!1504 = !DILocation(line: 543, column: 35, scope: !1499)
!1505 = !DILocation(line: 543, column: 15, scope: !1499)
!1506 = !DILocation(line: 543, column: 3, scope: !1499)
!1507 = !DILocation(line: 543, column: 20, scope: !1499)
!1508 = distinct !{!1508, !1496}
!1509 = !DILocation(line: 546, column: 2, scope: !1510)
!1510 = distinct !DILexicalBlock(scope: !1427, file: !15, line: 546, column: 2)
!1511 = !DILocation(line: 546, column: 20, scope: !1512)
!1512 = distinct !DILexicalBlock(scope: !1510, file: !15, line: 546, column: 2)
!1513 = distinct !{!1513, !1501, !1514}
!1514 = !DILocation(line: 543, column: 51, scope: !1500)
!1515 = !DILocation(line: 547, column: 39, scope: !1512)
!1516 = !DILocation(line: 547, column: 23, scope: !1512)
!1517 = !DILocation(line: 547, column: 15, scope: !1512)
!1518 = !DILocation(line: 547, column: 33, scope: !1512)
!1519 = !DILocation(line: 547, column: 3, scope: !1512)
!1520 = !DILocation(line: 547, column: 37, scope: !1512)
!1521 = !DILocation(line: 555, column: 2, scope: !1522)
!1522 = distinct !DILexicalBlock(scope: !1427, file: !15, line: 555, column: 2)
!1523 = !DILocation(line: 546, column: 35, scope: !1512)
!1524 = distinct !{!1524, !1509, !1525}
!1525 = !DILocation(line: 547, column: 39, scope: !1510)
!1526 = !DILocation(line: 555, column: 44, scope: !1527)
!1527 = distinct !DILexicalBlock(scope: !1522, file: !15, line: 555, column: 2)
!1528 = !DILocation(line: 555, column: 20, scope: !1527)
!1529 = distinct !{!1529, !1521, !1530}
!1530 = !DILocation(line: 563, column: 2, scope: !1522)
!1531 = !DILocation(line: 556, column: 13, scope: !1532)
!1532 = distinct !DILexicalBlock(scope: !1527, file: !15, line: 555, column: 48)
!1533 = !DILocation(line: 557, column: 16, scope: !1532)
!1534 = !DILocation(line: 557, column: 13, scope: !1532)
!1535 = !DILocation(line: 558, column: 7, scope: !1536)
!1536 = distinct !DILexicalBlock(scope: !1532, file: !15, line: 558, column: 7)
!1537 = !DILocation(line: 558, column: 7, scope: !1532)
!1538 = !DILocation(line: 565, column: 6, scope: !1461)
!1539 = !DILocation(line: 565, column: 6, scope: !1427)
!1540 = !{!"branch_weights", i32 -2147483648, i32 0}
!1541 = !DILocation(line: 573, column: 39, scope: !1460)
!1542 = !DILocalVariable(name: "result", arg: 1, scope: !1543, file: !15, line: 464, type: !21)
!1543 = distinct !DISubprogram(name: "make_decode_table_entry", scope: !15, file: !15, line: 464, type: !1544, scopeLine: 465, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1546)
!1544 = !DISubroutineType(types: !1545)
!1545 = !{!21, !21, !21}
!1546 = !{!1542, !1547}
!1547 = !DILocalVariable(name: "length", arg: 2, scope: !1543, file: !15, line: 464, type: !21)
!1548 = !DILocation(line: 0, scope: !1543, inlinedAt: !1549)
!1549 = distinct !DILocation(line: 573, column: 15, scope: !1460)
!1550 = !DILocation(line: 466, column: 17, scope: !1543, inlinedAt: !1549)
!1551 = !DILocation(line: 466, column: 42, scope: !1543, inlinedAt: !1549)
!1552 = !DILocation(line: 0, scope: !1460)
!1553 = !DILocation(line: 0, scope: !1463)
!1554 = !DILocation(line: 574, column: 26, scope: !1555)
!1555 = distinct !DILexicalBlock(scope: !1463, file: !15, line: 574, column: 3)
!1556 = !DILocation(line: 574, column: 3, scope: !1463)
!1557 = !DILocation(line: 574, column: 49, scope: !1555)
!1558 = !DILocation(line: 575, column: 4, scope: !1555)
!1559 = !DILocation(line: 575, column: 20, scope: !1555)
!1560 = distinct !{!1560, !1556, !1561, !807, !808}
!1561 = !DILocation(line: 575, column: 22, scope: !1463)
!1562 = !DILocation(line: 578, column: 24, scope: !1563)
!1563 = distinct !DILexicalBlock(scope: !1460, file: !15, line: 578, column: 7)
!1564 = !DILocation(line: 578, column: 17, scope: !1563)
!1565 = !DILocation(line: 578, column: 7, scope: !1460)
!1566 = distinct !{!1566, !1556, !1561, !808, !807}
!1567 = !DILocation(line: 588, column: 45, scope: !1568)
!1568 = distinct !DILexicalBlock(scope: !1460, file: !15, line: 588, column: 7)
!1569 = !DILocation(line: 588, column: 24, scope: !1568)
!1570 = !DILocation(line: 588, column: 17, scope: !1568)
!1571 = !DILocation(line: 588, column: 51, scope: !1568)
!1572 = !DILocation(line: 589, column: 7, scope: !1568)
!1573 = !DILocation(line: 589, column: 21, scope: !1568)
!1574 = !DILocation(line: 600, column: 12, scope: !1427)
!1575 = !DILocation(line: 602, column: 2, scope: !1427)
!1576 = !DILocation(line: 602, column: 9, scope: !1427)
!1577 = !DILocation(line: 602, column: 34, scope: !1427)
!1578 = !DILocation(line: 603, column: 15, scope: !1427)
!1579 = distinct !{!1579, !1575, !1578}
!1580 = !DILocation(line: 605, column: 2, scope: !1467)
!1581 = !DILocation(line: 701, column: 3, scope: !1465)
!1582 = distinct !{!1582, !1581, !1583}
!1583 = !DILocation(line: 702, column: 16, scope: !1465)
!1584 = !DILocation(line: 601, column: 15, scope: !1427)
!1585 = !DILocation(line: 614, column: 9, scope: !1465)
!1586 = !DILocation(line: 0, scope: !1465)
!1587 = !DILocation(line: 620, column: 20, scope: !1588)
!1588 = distinct !DILexicalBlock(scope: !1465, file: !15, line: 620, column: 7)
!1589 = !DILocation(line: 620, column: 33, scope: !1588)
!1590 = !DILocation(line: 621, column: 26, scope: !1588)
!1591 = !DILocation(line: 621, column: 40, scope: !1588)
!1592 = !DILocation(line: 620, column: 7, scope: !1465)
!1593 = !DILocation(line: 625, column: 26, scope: !1594)
!1594 = distinct !DILexicalBlock(scope: !1588, file: !15, line: 621, column: 64)
!1595 = !DILocation(line: 625, column: 20, scope: !1594)
!1596 = !DILocation(line: 638, column: 34, scope: !1594)
!1597 = !DILocation(line: 639, column: 23, scope: !1594)
!1598 = !DILocation(line: 641, column: 18, scope: !1599)
!1599 = distinct !DILexicalBlock(scope: !1600, file: !15, line: 640, column: 13)
!1600 = distinct !DILexicalBlock(scope: !1601, file: !15, line: 640, column: 4)
!1601 = distinct !DILexicalBlock(scope: !1594, file: !15, line: 640, column: 4)
!1602 = !DILocation(line: 641, column: 15, scope: !1599)
!1603 = !DILocation(line: 643, column: 19, scope: !1604)
!1604 = distinct !DILexicalBlock(scope: !1599, file: !15, line: 643, column: 9)
!1605 = !DILocation(line: 643, column: 9, scope: !1599)
!1606 = !DILocation(line: 645, column: 19, scope: !1599)
!1607 = !DILocation(line: 646, column: 15, scope: !1599)
!1608 = !DILocation(line: 641, column: 40, scope: !1599)
!1609 = distinct !{!1609, !1610, !1611}
!1610 = !DILocation(line: 640, column: 4, scope: !1601)
!1611 = !DILocation(line: 647, column: 4, scope: !1601)
!1612 = !DILocation(line: 0, scope: !1594)
!1613 = !DILocation(line: 0, scope: !1543, inlinedAt: !1614)
!1614 = distinct !DILocation(line: 656, column: 5, scope: !1594)
!1615 = !DILocation(line: 466, column: 17, scope: !1543, inlinedAt: !1614)
!1616 = !DILocation(line: 655, column: 30, scope: !1594)
!1617 = !DILocation(line: 654, column: 4, scope: !1594)
!1618 = !DILocation(line: 654, column: 38, scope: !1594)
!1619 = !DILocation(line: 662, column: 3, scope: !1594)
!1620 = !DILocation(line: 667, column: 35, scope: !1465)
!1621 = !DILocation(line: 668, column: 20, scope: !1465)
!1622 = !DILocation(line: 0, scope: !1543, inlinedAt: !1623)
!1623 = distinct !DILocation(line: 667, column: 11, scope: !1465)
!1624 = !DILocation(line: 466, column: 17, scope: !1543, inlinedAt: !1623)
!1625 = !DILocation(line: 466, column: 42, scope: !1543, inlinedAt: !1623)
!1626 = !DILocation(line: 676, column: 44, scope: !1465)
!1627 = !DILocation(line: 676, column: 23, scope: !1465)
!1628 = !DILocation(line: 677, column: 31, scope: !1465)
!1629 = !DILocation(line: 677, column: 25, scope: !1465)
!1630 = !DILocation(line: 678, column: 18, scope: !1465)
!1631 = !DILocation(line: 679, column: 3, scope: !1465)
!1632 = !DILocation(line: 680, column: 4, scope: !1633)
!1633 = distinct !DILexicalBlock(scope: !1465, file: !15, line: 679, column: 6)
!1634 = !DILocation(line: 680, column: 20, scope: !1633)
!1635 = !DILocation(line: 681, column: 6, scope: !1633)
!1636 = !DILocation(line: 682, column: 14, scope: !1465)
!1637 = !DILocation(line: 682, column: 3, scope: !1633)
!1638 = distinct !{!1638, !1631, !1639}
!1639 = !DILocation(line: 682, column: 19, scope: !1465)
!1640 = !DILocation(line: 687, column: 29, scope: !1465)
!1641 = !DILocation(line: 687, column: 12, scope: !1465)
!1642 = !DILocation(line: 688, column: 3, scope: !1465)
!1643 = !DILocation(line: 688, column: 28, scope: !1465)
!1644 = !DILocation(line: 689, column: 8, scope: !1465)
!1645 = distinct !{!1645, !1642, !1646}
!1646 = !DILocation(line: 689, column: 12, scope: !1465)
!1647 = !DILocation(line: 690, column: 28, scope: !1465)
!1648 = !DILocation(line: 690, column: 21, scope: !1465)
!1649 = !DILocation(line: 691, column: 21, scope: !1465)
!1650 = !DILocation(line: 698, column: 7, scope: !1651)
!1651 = distinct !DILexicalBlock(scope: !1465, file: !15, line: 698, column: 7)
!1652 = !DILocation(line: 698, column: 17, scope: !1651)
!1653 = !DILocation(line: 698, column: 7, scope: !1465)
!1654 = !DILocation(line: 700, column: 3, scope: !1465)
!1655 = !DILocation(line: 700, column: 27, scope: !1465)
!1656 = !DILocation(line: 701, column: 10, scope: !1465)
!1657 = !DILocation(line: 701, column: 35, scope: !1465)
!1658 = !DILocation(line: 704, column: 1, scope: !1427)
!1659 = !DISubprogram(name: "x86_setup_cpu_features", scope: !292, file: !292, line: 36, type: !1660, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1660 = !DISubroutineType(types: !1661)
!1661 = !{null}
