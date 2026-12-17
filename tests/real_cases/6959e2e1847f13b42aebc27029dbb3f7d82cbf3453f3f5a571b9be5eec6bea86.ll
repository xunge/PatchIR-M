; ModuleID = '/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-425_l3c9/src/src/deflate_decompress.c'
source_filename = "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-425_l3c9/src/src/deflate_decompress.c"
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
  br i1 %8, label %9, label %10, !dbg !305

9:                                                ; preds = %6
  tail call void @x86_setup_cpu_features() #13, !dbg !306
  br label %10, !dbg !306

10:                                               ; preds = %6, %9
  %11 = load i32, ptr @_x86_cpu_features, align 4, !dbg !307, !tbaa !302
  %12 = and i32 %11, 512, !dbg !308
  %13 = icmp eq i32 %12, 0, !dbg !307
  %14 = select i1 %13, ptr @deflate_decompress_default, ptr @deflate_decompress_bmi2, !dbg !309
  tail call void @llvm.dbg.value(metadata ptr %14, metadata !288, metadata !DIExpression()), !dbg !289
  store ptr %14, ptr @decompress_impl, align 8, !dbg !310, !tbaa !253
  %15 = tail call i32 %14(ptr noundef %0, ptr noundef %1, i64 noundef %2, ptr noundef %3, i64 noundef %4, ptr noundef %5) #13, !dbg !311, !callees !312
  ret i32 %15, !dbg !313
}

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define internal i32 @deflate_decompress_default(ptr noalias nocapture noundef %0, ptr noalias noundef %1, i64 noundef %2, ptr noalias noundef %3, i64 noundef %4, ptr noundef writeonly %5) #5 !dbg !65 {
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
  %10 = ptrtoint ptr %8 to i64
  %11 = ptrtoint ptr %7 to i64
  %12 = ptrtoint ptr %8 to i64
  %13 = getelementptr inbounds %struct.anon, ptr %0, i64 0, i32 1
  %14 = getelementptr inbounds %struct.deflate_decompressor, ptr %0, i64 0, i32 2
  %15 = ptrtoint ptr %8 to i64
  %16 = getelementptr inbounds %struct.deflate_decompressor, ptr %0, i64 0, i32 1
  %17 = getelementptr inbounds %struct.deflate_decompressor, ptr %0, i64 0, i32 2
  %18 = ptrtoint ptr %8 to i64
  %19 = ptrtoint ptr %8 to i64
  %20 = ptrtoint ptr %7 to i64
  %21 = ptrtoint ptr %3 to i64
  %22 = getelementptr i8, ptr %0, i64 144, !dbg !317
  %23 = getelementptr i8, ptr %0, i64 256, !dbg !317
  %24 = getelementptr i8, ptr %0, i64 280, !dbg !317
  %25 = getelementptr i8, ptr %0, i64 288, !dbg !317
  br label %26, !dbg !317

26:                                               ; preds = %660, %6
  %27 = phi i64 [ 0, %6 ], [ %661, %660 ], !dbg !318
  %28 = phi i32 [ 0, %6 ], [ %662, %660 ], !dbg !314
  %29 = phi i64 [ 0, %6 ], [ %663, %660 ], !dbg !314
  %30 = phi ptr [ %1, %6 ], [ %664, %660 ], !dbg !319
  %31 = phi ptr [ %3, %6 ], [ %665, %660 ], !dbg !320
  %32 = phi i32 [ undef, %6 ], [ %666, %660 ]
  tail call void @llvm.dbg.value(metadata ptr %31, metadata !117, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %30, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %29, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 %28, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %27, metadata !125, metadata !DIExpression()), !dbg !314
  call void @llvm.dbg.label(metadata !135), !dbg !321
  %33 = icmp ugt i32 %28, 16, !dbg !322
  br i1 %33, label %73, label %34, !dbg !324

34:                                               ; preds = %26
  %35 = ptrtoint ptr %30 to i64, !dbg !325
  %36 = sub i64 %9, %35, !dbg !325
  %37 = icmp ugt i64 %36, 7, !dbg !325
  br i1 %37, label %40, label %38, !dbg !328, !prof !329

38:                                               ; preds = %34
  %39 = zext nneg i32 %28 to i64, !dbg !325
  br label %51, !dbg !325

40:                                               ; preds = %34
  call void @llvm.dbg.value(metadata ptr %30, metadata !330, metadata !DIExpression()), !dbg !335
  call void @llvm.dbg.value(metadata ptr %30, metadata !338, metadata !DIExpression()), !dbg !343
  tail call void @llvm.dbg.value(metadata ptr %30, metadata !346, metadata !DIExpression()), !dbg !351
  %41 = load i64, ptr %30, align 1, !dbg !354, !tbaa !355
  %42 = zext nneg i32 %28 to i64, !dbg !358
  %43 = shl i64 %41, %42, !dbg !358
  %44 = or i64 %43, %29, !dbg !358
  tail call void @llvm.dbg.value(metadata i64 %44, metadata !123, metadata !DIExpression()), !dbg !314
  %45 = sub nuw nsw i64 64, %42, !dbg !358
  %46 = lshr i64 %45, 3, !dbg !358
  %47 = getelementptr inbounds i8, ptr %30, i64 %46, !dbg !358
  tail call void @llvm.dbg.value(metadata ptr %47, metadata !120, metadata !DIExpression()), !dbg !314
  %48 = trunc i64 %45 to i32, !dbg !358
  %49 = and i32 %48, 120, !dbg !358
  %50 = add nuw nsw i32 %49, %28, !dbg !358
  tail call void @llvm.dbg.value(metadata i32 %50, metadata !124, metadata !DIExpression()), !dbg !314
  br label %73, !dbg !358

51:                                               ; preds = %38, %65
  %52 = phi i64 [ %39, %38 ], [ %69, %65 ], !dbg !318
  %53 = phi i64 [ %27, %38 ], [ %66, %65 ], !dbg !318
  %54 = phi i64 [ %29, %38 ], [ %67, %65 ], !dbg !314
  %55 = phi ptr [ %30, %38 ], [ %68, %65 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %55, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %54, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %52, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %53, metadata !125, metadata !DIExpression()), !dbg !314
  %56 = icmp eq ptr %55, %8, !dbg !359
  br i1 %56, label %63, label %57, !dbg !362, !prof !363

57:                                               ; preds = %51
  %58 = getelementptr inbounds i8, ptr %55, i64 1, !dbg !359
  tail call void @llvm.dbg.value(metadata ptr %58, metadata !120, metadata !DIExpression()), !dbg !314
  %59 = load i8, ptr %55, align 1, !dbg !359, !tbaa !364
  %60 = zext i8 %59 to i64, !dbg !359
  %61 = shl i64 %60, %52, !dbg !359
  %62 = or i64 %61, %54, !dbg !359
  tail call void @llvm.dbg.value(metadata i64 %62, metadata !123, metadata !DIExpression()), !dbg !314
  br label %65, !dbg !359

63:                                               ; preds = %51
  %64 = add i64 %53, 1, !dbg !359
  tail call void @llvm.dbg.value(metadata i64 %64, metadata !125, metadata !DIExpression()), !dbg !314
  br label %65

65:                                               ; preds = %63, %57
  %66 = phi i64 [ %53, %57 ], [ %64, %63 ], !dbg !314
  %67 = phi i64 [ %62, %57 ], [ %54, %63 ], !dbg !314
  %68 = phi ptr [ %58, %57 ], [ %55, %63 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %68, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %67, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %66, metadata !125, metadata !DIExpression()), !dbg !314
  %69 = add nuw nsw i64 %52, 8, !dbg !362
  tail call void @llvm.dbg.value(metadata i64 %69, metadata !124, metadata !DIExpression()), !dbg !314
  %70 = icmp ult i64 %52, 49, !dbg !325
  br i1 %70, label %51, label %71, !dbg !362, !llvm.loop !365

71:                                               ; preds = %65
  %72 = trunc i64 %69 to i32, !dbg !367
  br label %73, !dbg !367

73:                                               ; preds = %71, %40, %26
  %74 = phi i64 [ %27, %26 ], [ %27, %40 ], [ %66, %71 ], !dbg !318
  %75 = phi i32 [ %28, %26 ], [ %50, %40 ], [ %72, %71 ], !dbg !314
  %76 = phi i64 [ %29, %26 ], [ %44, %40 ], [ %67, %71 ], !dbg !314
  %77 = phi ptr [ %30, %26 ], [ %47, %40 ], [ %68, %71 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %77, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %76, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 %75, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %74, metadata !125, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %76, metadata !134, metadata !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value)), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %76, metadata !123, metadata !DIExpression(DW_OP_constu, 1, DW_OP_shr, DW_OP_stack_value)), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 %75, metadata !124, metadata !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value)), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %76, metadata !127, metadata !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value)), !dbg !314
  %78 = trunc i64 %76 to i32, !dbg !367
  %79 = lshr i32 %78, 1, !dbg !367
  %80 = and i32 %79, 3, !dbg !367
  tail call void @llvm.dbg.value(metadata i32 %79, metadata !134, metadata !DIExpression(DW_OP_constu, 3, DW_OP_and, DW_OP_stack_value)), !dbg !314
  %81 = lshr i64 %76, 3, !dbg !367
  tail call void @llvm.dbg.value(metadata i64 %81, metadata !123, metadata !DIExpression()), !dbg !314
  %82 = add i32 %75, -3, !dbg !367
  tail call void @llvm.dbg.value(metadata i32 %82, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 %79, metadata !128, metadata !DIExpression(DW_OP_constu, 3, DW_OP_and, DW_OP_stack_value)), !dbg !314
  switch i32 %80, label %678 [
    i32 2, label %84
    i32 0, label %336
    i32 1, label %83
  ], !dbg !368, !prof !369

83:                                               ; preds = %73
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(144) %0, i8 8, i64 144, i1 false), !dbg !370, !tbaa !364
  tail call void @llvm.dbg.value(metadata i64 undef, metadata !126, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 144, metadata !126, metadata !DIExpression()), !dbg !314
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(112) %22, i8 9, i64 112, i1 false), !dbg !375, !tbaa !364
  tail call void @llvm.dbg.value(metadata i64 undef, metadata !126, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 256, metadata !126, metadata !DIExpression()), !dbg !314
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %23, i8 7, i64 24, i1 false), !dbg !378, !tbaa !364
  tail call void @llvm.dbg.value(metadata i64 undef, metadata !126, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 280, metadata !126, metadata !DIExpression()), !dbg !314
  store i64 578721382704613384, ptr %24, align 1, !dbg !381
  tail call void @llvm.dbg.value(metadata i64 undef, metadata !126, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 288, metadata !126, metadata !DIExpression()), !dbg !314
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(32) %25, i8 5, i64 32, i1 false), !dbg !384, !tbaa !364
  tail call void @llvm.dbg.value(metadata i64 poison, metadata !126, metadata !DIExpression()), !dbg !314
  br label %364, !dbg !387

84:                                               ; preds = %73
  %85 = trunc i64 %81 to i32, !dbg !397
  %86 = and i32 %85, 31, !dbg !397
  tail call void @llvm.dbg.value(metadata i32 %86, metadata !134, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %76, metadata !123, metadata !DIExpression(DW_OP_constu, 8, DW_OP_shr, DW_OP_stack_value)), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 %75, metadata !124, metadata !DIExpression(DW_OP_constu, 8, DW_OP_minus, DW_OP_stack_value)), !dbg !314
  %87 = add nuw nsw i32 %86, 257, !dbg !398
  tail call void @llvm.dbg.value(metadata i32 %87, metadata !131, metadata !DIExpression()), !dbg !314
  %88 = trunc i64 %76 to i32, !dbg !399
  %89 = lshr i32 %88, 8, !dbg !399
  %90 = and i32 %89, 31, !dbg !399
  tail call void @llvm.dbg.value(metadata i32 %90, metadata !134, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %76, metadata !123, metadata !DIExpression(DW_OP_constu, 13, DW_OP_shr, DW_OP_stack_value)), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 %75, metadata !124, metadata !DIExpression(DW_OP_constu, 13, DW_OP_minus, DW_OP_stack_value)), !dbg !314
  %91 = add nuw nsw i32 %90, 1, !dbg !400
  tail call void @llvm.dbg.value(metadata i32 %91, metadata !132, metadata !DIExpression()), !dbg !314
  %92 = lshr i32 %78, 13, !dbg !401
  %93 = and i32 %92, 15, !dbg !401
  tail call void @llvm.dbg.value(metadata i32 %92, metadata !134, metadata !DIExpression(DW_OP_constu, 15, DW_OP_and, DW_OP_stack_value)), !dbg !314
  %94 = lshr i64 %76, 17, !dbg !401
  tail call void @llvm.dbg.value(metadata i64 %94, metadata !123, metadata !DIExpression()), !dbg !314
  %95 = add i32 %75, -17, !dbg !401
  tail call void @llvm.dbg.value(metadata i32 %95, metadata !124, metadata !DIExpression()), !dbg !314
  %96 = add nuw nsw i32 %93, 4, !dbg !402
  tail call void @llvm.dbg.value(metadata i32 %93, metadata !136, metadata !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value)), !dbg !403
  %97 = icmp ugt i32 %95, 56, !dbg !404
  br i1 %97, label %137, label %98, !dbg !408

98:                                               ; preds = %84
  %99 = ptrtoint ptr %77 to i64, !dbg !409
  %100 = sub i64 %12, %99, !dbg !409
  %101 = icmp ugt i64 %100, 7, !dbg !409
  br i1 %101, label %104, label %102, !dbg !412, !prof !329

102:                                              ; preds = %98
  %103 = zext nneg i32 %95 to i64, !dbg !409
  br label %115, !dbg !409

104:                                              ; preds = %98
  call void @llvm.dbg.value(metadata ptr %77, metadata !330, metadata !DIExpression()), !dbg !413
  call void @llvm.dbg.value(metadata ptr %77, metadata !338, metadata !DIExpression()), !dbg !416
  tail call void @llvm.dbg.value(metadata ptr %77, metadata !346, metadata !DIExpression()), !dbg !418
  %105 = load i64, ptr %77, align 1, !dbg !420, !tbaa !355
  %106 = zext nneg i32 %95 to i64, !dbg !421
  %107 = shl i64 %105, %106, !dbg !421
  %108 = or i64 %107, %94, !dbg !421
  tail call void @llvm.dbg.value(metadata i64 %108, metadata !123, metadata !DIExpression()), !dbg !314
  %109 = sub nuw nsw i64 64, %106, !dbg !421
  %110 = lshr i64 %109, 3, !dbg !421
  %111 = getelementptr inbounds i8, ptr %77, i64 %110, !dbg !421
  tail call void @llvm.dbg.value(metadata ptr %111, metadata !120, metadata !DIExpression()), !dbg !314
  %112 = trunc i64 %109 to i32, !dbg !421
  %113 = and i32 %112, 120, !dbg !421
  %114 = add nuw nsw i32 %113, %95, !dbg !421
  tail call void @llvm.dbg.value(metadata i32 %114, metadata !124, metadata !DIExpression()), !dbg !314
  br label %137, !dbg !421

115:                                              ; preds = %102, %129
  %116 = phi i64 [ %103, %102 ], [ %133, %129 ], !dbg !318
  %117 = phi i64 [ %74, %102 ], [ %130, %129 ], !dbg !318
  %118 = phi i64 [ %94, %102 ], [ %131, %129 ], !dbg !403
  %119 = phi ptr [ %77, %102 ], [ %132, %129 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %119, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %118, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %116, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %117, metadata !125, metadata !DIExpression()), !dbg !314
  %120 = icmp eq ptr %119, %8, !dbg !422
  br i1 %120, label %127, label %121, !dbg !425, !prof !363

121:                                              ; preds = %115
  %122 = getelementptr inbounds i8, ptr %119, i64 1, !dbg !422
  tail call void @llvm.dbg.value(metadata ptr %122, metadata !120, metadata !DIExpression()), !dbg !314
  %123 = load i8, ptr %119, align 1, !dbg !422, !tbaa !364
  %124 = zext i8 %123 to i64, !dbg !422
  %125 = shl i64 %124, %116, !dbg !422
  %126 = or i64 %125, %118, !dbg !422
  tail call void @llvm.dbg.value(metadata i64 %126, metadata !123, metadata !DIExpression()), !dbg !314
  br label %129, !dbg !422

127:                                              ; preds = %115
  %128 = add i64 %117, 1, !dbg !422
  tail call void @llvm.dbg.value(metadata i64 %128, metadata !125, metadata !DIExpression()), !dbg !314
  br label %129

129:                                              ; preds = %127, %121
  %130 = phi i64 [ %117, %121 ], [ %128, %127 ], !dbg !314
  %131 = phi i64 [ %126, %121 ], [ %118, %127 ], !dbg !403
  %132 = phi ptr [ %122, %121 ], [ %119, %127 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %132, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %131, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %130, metadata !125, metadata !DIExpression()), !dbg !314
  %133 = add nuw nsw i64 %116, 8, !dbg !425
  tail call void @llvm.dbg.value(metadata i64 %133, metadata !124, metadata !DIExpression()), !dbg !314
  %134 = icmp ult i64 %116, 49, !dbg !409
  br i1 %134, label %115, label %135, !dbg !425, !llvm.loop !426

135:                                              ; preds = %129
  %136 = trunc i64 %133 to i32, !dbg !427
  br label %137, !dbg !427

137:                                              ; preds = %135, %104, %84
  %138 = phi i64 [ %74, %84 ], [ %74, %104 ], [ %130, %135 ], !dbg !318
  %139 = phi i32 [ %95, %84 ], [ %114, %104 ], [ %136, %135 ], !dbg !403
  %140 = phi i64 [ %94, %84 ], [ %108, %104 ], [ %131, %135 ], !dbg !403
  %141 = phi ptr [ %77, %84 ], [ %111, %104 ], [ %132, %135 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %141, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %140, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 %139, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %138, metadata !125, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 0, metadata !126, metadata !DIExpression()), !dbg !314
  %142 = zext nneg i32 %96 to i64, !dbg !427
  %143 = mul nsw i32 %93, -3, !dbg !427
  br label %149, !dbg !427

144:                                              ; preds = %149
  %145 = add i32 %139, -12, !dbg !427
  %146 = add i32 %143, %145, !dbg !427
  %147 = trunc i64 %151 to i32, !dbg !429
  tail call void @llvm.dbg.value(metadata i64 poison, metadata !126, metadata !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !314
  %148 = icmp ult i32 %147, 18, !dbg !429
  br i1 %148, label %163, label %171, !dbg !432

149:                                              ; preds = %137, %149
  %150 = phi i64 [ 1, %137 ], [ %162, %149 ]
  %151 = phi i64 [ 0, %137 ], [ %160, %149 ]
  %152 = phi i64 [ %140, %137 ], [ %155, %149 ]
  tail call void @llvm.dbg.value(metadata i64 %152, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 poison, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %151, metadata !126, metadata !DIExpression()), !dbg !314
  %153 = trunc i64 %152 to i8, !dbg !433
  %154 = and i8 %153, 7, !dbg !433
  tail call void @llvm.dbg.value(metadata i64 %152, metadata !134, metadata !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_constu, 7, DW_OP_and, DW_OP_stack_value)), !dbg !314
  %155 = lshr i64 %152, 3, !dbg !433
  tail call void @llvm.dbg.value(metadata i64 %155, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 poison, metadata !124, metadata !DIExpression(DW_OP_constu, 3, DW_OP_minus, DW_OP_stack_value)), !dbg !314
  %156 = getelementptr inbounds [19 x i8], ptr @deflate_decompress_bmi2.deflate_precode_lens_permutation, i64 0, i64 %151, !dbg !435
  %157 = load i8, ptr %156, align 1, !dbg !435, !tbaa !364
  %158 = zext i8 %157 to i64, !dbg !436
  %159 = getelementptr inbounds [19 x i8], ptr %0, i64 0, i64 %158, !dbg !436
  store i8 %154, ptr %159, align 1, !dbg !437, !tbaa !364
  %160 = add nuw nsw i64 %151, 1, !dbg !438
  tail call void @llvm.dbg.value(metadata i64 %160, metadata !126, metadata !DIExpression()), !dbg !314
  %161 = icmp eq i64 %160, %142, !dbg !439
  %162 = add nuw nsw i64 %150, 1, !dbg !427
  br i1 %161, label %144, label %149, !dbg !427, !llvm.loop !440

163:                                              ; preds = %144, %163
  %164 = phi i64 [ %169, %163 ], [ %150, %144 ]
  tail call void @llvm.dbg.value(metadata i64 %164, metadata !126, metadata !DIExpression()), !dbg !314
  %165 = getelementptr inbounds [19 x i8], ptr @deflate_decompress_bmi2.deflate_precode_lens_permutation, i64 0, i64 %164, !dbg !442
  %166 = load i8, ptr %165, align 1, !dbg !442, !tbaa !364
  %167 = zext i8 %166 to i64, !dbg !443
  %168 = getelementptr inbounds [19 x i8], ptr %0, i64 0, i64 %167, !dbg !443
  store i8 0, ptr %168, align 1, !dbg !444, !tbaa !364
  %169 = add nuw nsw i64 %164, 1, !dbg !445
  tail call void @llvm.dbg.value(metadata i64 %169, metadata !126, metadata !DIExpression()), !dbg !314
  %170 = icmp ult i64 %164, 18, !dbg !429
  br i1 %170, label %163, label %171, !dbg !432, !llvm.loop !446

171:                                              ; preds = %163, %144
  call void @llvm.dbg.value(metadata ptr %0, metadata !448, metadata !DIExpression()), !dbg !453
  %172 = tail call fastcc zeroext i1 @build_decode_table(ptr noundef nonnull %13, ptr noundef %0, i32 noundef 19, ptr noundef nonnull @precode_decode_results, i32 noundef 7, i32 noundef 7, ptr noundef nonnull %14), !dbg !456
  br i1 %172, label %173, label %328, !dbg !457, !prof !329

173:                                              ; preds = %171
  %174 = add nuw nsw i32 %87, %91
  tail call void @llvm.dbg.value(metadata ptr %141, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %155, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 %146, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %138, metadata !125, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 0, metadata !126, metadata !DIExpression()), !dbg !314
  br label %175, !dbg !458

175:                                              ; preds = %173, %326
  %176 = phi i32 [ %32, %173 ], [ %325, %326 ]
  %177 = phi ptr [ %141, %173 ], [ %226, %326 ]
  %178 = phi i64 [ %155, %173 ], [ %324, %326 ]
  %179 = phi i32 [ %146, %173 ], [ %323, %326 ]
  %180 = phi i64 [ %138, %173 ], [ %223, %326 ]
  %181 = phi i32 [ 0, %173 ], [ %322, %326 ]
  tail call void @llvm.dbg.value(metadata ptr %177, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %178, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 %179, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %180, metadata !125, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 %181, metadata !126, metadata !DIExpression()), !dbg !314
  %182 = icmp ugt i32 %179, 13, !dbg !459
  br i1 %182, label %222, label %183, !dbg !461

183:                                              ; preds = %175
  %184 = ptrtoint ptr %177 to i64, !dbg !462
  %185 = sub i64 %15, %184, !dbg !462
  %186 = icmp ugt i64 %185, 7, !dbg !462
  br i1 %186, label %189, label %187, !dbg !465, !prof !329

187:                                              ; preds = %183
  %188 = zext nneg i32 %179 to i64, !dbg !462
  br label %200, !dbg !462

189:                                              ; preds = %183
  call void @llvm.dbg.value(metadata ptr %177, metadata !330, metadata !DIExpression()), !dbg !466
  call void @llvm.dbg.value(metadata ptr %177, metadata !338, metadata !DIExpression()), !dbg !469
  tail call void @llvm.dbg.value(metadata ptr %177, metadata !346, metadata !DIExpression()), !dbg !471
  %190 = load i64, ptr %177, align 1, !dbg !473, !tbaa !355
  %191 = zext nneg i32 %179 to i64, !dbg !474
  %192 = shl i64 %190, %191, !dbg !474
  %193 = or i64 %192, %178, !dbg !474
  tail call void @llvm.dbg.value(metadata i64 %193, metadata !123, metadata !DIExpression()), !dbg !314
  %194 = sub nuw nsw i64 64, %191, !dbg !474
  %195 = lshr i64 %194, 3, !dbg !474
  %196 = getelementptr inbounds i8, ptr %177, i64 %195, !dbg !474
  tail call void @llvm.dbg.value(metadata ptr %196, metadata !120, metadata !DIExpression()), !dbg !314
  %197 = trunc i64 %194 to i32, !dbg !474
  %198 = and i32 %197, 120, !dbg !474
  %199 = add nuw nsw i32 %198, %179, !dbg !474
  tail call void @llvm.dbg.value(metadata i32 %199, metadata !124, metadata !DIExpression()), !dbg !314
  br label %222, !dbg !474

200:                                              ; preds = %187, %214
  %201 = phi i64 [ %188, %187 ], [ %218, %214 ], !dbg !318
  %202 = phi i64 [ %180, %187 ], [ %215, %214 ], !dbg !318
  %203 = phi i64 [ %178, %187 ], [ %216, %214 ], !dbg !403
  %204 = phi ptr [ %177, %187 ], [ %217, %214 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %204, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %203, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %201, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %202, metadata !125, metadata !DIExpression()), !dbg !314
  %205 = icmp eq ptr %204, %8, !dbg !475
  br i1 %205, label %212, label %206, !dbg !478, !prof !363

206:                                              ; preds = %200
  %207 = getelementptr inbounds i8, ptr %204, i64 1, !dbg !475
  tail call void @llvm.dbg.value(metadata ptr %207, metadata !120, metadata !DIExpression()), !dbg !314
  %208 = load i8, ptr %204, align 1, !dbg !475, !tbaa !364
  %209 = zext i8 %208 to i64, !dbg !475
  %210 = shl i64 %209, %201, !dbg !475
  %211 = or i64 %210, %203, !dbg !475
  tail call void @llvm.dbg.value(metadata i64 %211, metadata !123, metadata !DIExpression()), !dbg !314
  br label %214, !dbg !475

212:                                              ; preds = %200
  %213 = add i64 %202, 1, !dbg !475
  tail call void @llvm.dbg.value(metadata i64 %213, metadata !125, metadata !DIExpression()), !dbg !314
  br label %214

214:                                              ; preds = %212, %206
  %215 = phi i64 [ %202, %206 ], [ %213, %212 ], !dbg !314
  %216 = phi i64 [ %211, %206 ], [ %203, %212 ], !dbg !403
  %217 = phi ptr [ %207, %206 ], [ %204, %212 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %217, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %216, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %215, metadata !125, metadata !DIExpression()), !dbg !314
  %218 = add nuw nsw i64 %201, 8, !dbg !478
  tail call void @llvm.dbg.value(metadata i64 %218, metadata !124, metadata !DIExpression()), !dbg !314
  %219 = icmp ult i64 %201, 49, !dbg !462
  br i1 %219, label %200, label %220, !dbg !478, !llvm.loop !479

220:                                              ; preds = %214
  %221 = trunc i64 %218 to i32, !dbg !480
  br label %222, !dbg !480

222:                                              ; preds = %220, %189, %175
  %223 = phi i64 [ %180, %175 ], [ %180, %189 ], [ %215, %220 ], !dbg !318
  %224 = phi i32 [ %179, %175 ], [ %199, %189 ], [ %221, %220 ], !dbg !403
  %225 = phi i64 [ %178, %175 ], [ %193, %189 ], [ %216, %220 ], !dbg !403
  %226 = phi ptr [ %177, %175 ], [ %196, %189 ], [ %217, %220 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %226, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %225, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 %224, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %223, metadata !125, metadata !DIExpression()), !dbg !314
  %227 = and i64 %225, 127, !dbg !480
  %228 = getelementptr inbounds %struct.anon, ptr %0, i64 0, i32 1, i64 %227, !dbg !481
  %229 = load i32, ptr %228, align 4, !dbg !481, !tbaa !364
  tail call void @llvm.dbg.value(metadata i32 %229, metadata !139, metadata !DIExpression()), !dbg !482
  %230 = and i32 %229, 255, !dbg !483
  %231 = zext nneg i32 %230 to i64, !dbg !483
  %232 = lshr i64 %225, %231, !dbg !483
  tail call void @llvm.dbg.value(metadata i64 %232, metadata !123, metadata !DIExpression()), !dbg !314
  %233 = sub i32 %224, %230, !dbg !483
  tail call void @llvm.dbg.value(metadata i32 %233, metadata !124, metadata !DIExpression()), !dbg !314
  %234 = lshr i32 %229, 8, !dbg !484
  tail call void @llvm.dbg.value(metadata i32 %234, metadata !143, metadata !DIExpression()), !dbg !482
  %235 = icmp ult i32 %229, 4096, !dbg !485
  br i1 %235, label %236, label %241, !dbg !487

236:                                              ; preds = %222
  %237 = trunc i32 %234 to i8, !dbg !488
  %238 = add nuw nsw i32 %181, 1, !dbg !490
  tail call void @llvm.dbg.value(metadata i32 %238, metadata !126, metadata !DIExpression()), !dbg !314
  %239 = zext nneg i32 %181 to i64, !dbg !491
  %240 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %239, !dbg !491
  store i8 %237, ptr %240, align 1, !dbg !492, !tbaa !364
  br label %320, !dbg !493, !llvm.loop !494

241:                                              ; preds = %222
  switch i32 %234, label %306 [
    i32 16, label %242
    i32 17, label %271
  ], !dbg !496

242:                                              ; preds = %241
  %243 = icmp eq i32 %181, 0, !dbg !497
  br i1 %243, label %320, label %244, !dbg !501, !prof !363

244:                                              ; preds = %242
  %245 = add nsw i32 %181, -1, !dbg !502
  %246 = zext i32 %245 to i64, !dbg !503
  %247 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %246, !dbg !503
  %248 = load i8, ptr %247, align 1, !dbg !503, !tbaa !364
  tail call void @llvm.dbg.value(metadata i8 %248, metadata !144, metadata !DIExpression()), !dbg !482
  %249 = trunc i64 %232 to i32, !dbg !504
  %250 = and i32 %249, 3, !dbg !504
  tail call void @llvm.dbg.value(metadata i32 %250, metadata !134, metadata !DIExpression()), !dbg !314
  %251 = lshr i64 %232, 2, !dbg !504
  tail call void @llvm.dbg.value(metadata i64 %251, metadata !123, metadata !DIExpression()), !dbg !314
  %252 = add i32 %233, -2, !dbg !504
  tail call void @llvm.dbg.value(metadata i32 %252, metadata !124, metadata !DIExpression()), !dbg !314
  %253 = add nuw nsw i32 %250, 3, !dbg !505
  tail call void @llvm.dbg.value(metadata i32 %253, metadata !145, metadata !DIExpression()), !dbg !482
  %254 = zext nneg i32 %181 to i64, !dbg !506
  %255 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %254, !dbg !506
  store i8 %248, ptr %255, align 1, !dbg !507, !tbaa !364
  %256 = add nuw nsw i32 %181, 1, !dbg !508
  %257 = zext nneg i32 %256 to i64, !dbg !509
  %258 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %257, !dbg !509
  store i8 %248, ptr %258, align 1, !dbg !510, !tbaa !364
  %259 = add nuw nsw i32 %181, 2, !dbg !511
  %260 = zext nneg i32 %259 to i64, !dbg !512
  %261 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %260, !dbg !512
  store i8 %248, ptr %261, align 1, !dbg !513, !tbaa !364
  %262 = add nuw nsw i32 %181, 3, !dbg !514
  %263 = zext nneg i32 %262 to i64, !dbg !515
  %264 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %263, !dbg !515
  store i8 %248, ptr %264, align 1, !dbg !516, !tbaa !364
  %265 = add nuw nsw i32 %181, 4, !dbg !517
  %266 = zext nneg i32 %265 to i64, !dbg !518
  %267 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %266, !dbg !518
  store i8 %248, ptr %267, align 1, !dbg !519, !tbaa !364
  %268 = add nuw nsw i32 %181, 5, !dbg !520
  %269 = zext nneg i32 %268 to i64, !dbg !521
  %270 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %269, !dbg !521
  store i8 %248, ptr %270, align 1, !dbg !522, !tbaa !364
  tail call void @llvm.dbg.value(metadata !DIArgList(i32 %181, i32 %253), metadata !126, metadata !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value)), !dbg !314
  br label %315, !dbg !523

271:                                              ; preds = %241
  %272 = trunc i64 %232 to i32, !dbg !524
  %273 = and i32 %272, 7, !dbg !524
  tail call void @llvm.dbg.value(metadata i32 %273, metadata !134, metadata !DIExpression()), !dbg !314
  %274 = lshr i64 %232, 3, !dbg !524
  tail call void @llvm.dbg.value(metadata i64 %274, metadata !123, metadata !DIExpression()), !dbg !314
  %275 = add i32 %233, -3, !dbg !524
  tail call void @llvm.dbg.value(metadata i32 %275, metadata !124, metadata !DIExpression()), !dbg !314
  %276 = add nuw nsw i32 %273, 3, !dbg !527
  tail call void @llvm.dbg.value(metadata i32 %276, metadata !145, metadata !DIExpression()), !dbg !482
  %277 = zext nneg i32 %181 to i64, !dbg !528
  %278 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %277, !dbg !528
  store i8 0, ptr %278, align 1, !dbg !529, !tbaa !364
  %279 = add nuw nsw i32 %181, 1, !dbg !530
  %280 = zext nneg i32 %279 to i64, !dbg !531
  %281 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %280, !dbg !531
  store i8 0, ptr %281, align 1, !dbg !532, !tbaa !364
  %282 = add nuw nsw i32 %181, 2, !dbg !533
  %283 = zext nneg i32 %282 to i64, !dbg !534
  %284 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %283, !dbg !534
  store i8 0, ptr %284, align 1, !dbg !535, !tbaa !364
  %285 = add nuw nsw i32 %181, 3, !dbg !536
  %286 = zext nneg i32 %285 to i64, !dbg !537
  %287 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %286, !dbg !537
  store i8 0, ptr %287, align 1, !dbg !538, !tbaa !364
  %288 = add nuw nsw i32 %181, 4, !dbg !539
  %289 = zext nneg i32 %288 to i64, !dbg !540
  %290 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %289, !dbg !540
  store i8 0, ptr %290, align 1, !dbg !541, !tbaa !364
  %291 = add nuw nsw i32 %181, 5, !dbg !542
  %292 = zext nneg i32 %291 to i64, !dbg !543
  %293 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %292, !dbg !543
  store i8 0, ptr %293, align 1, !dbg !544, !tbaa !364
  %294 = add nuw nsw i32 %181, 6, !dbg !545
  %295 = zext nneg i32 %294 to i64, !dbg !546
  %296 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %295, !dbg !546
  store i8 0, ptr %296, align 1, !dbg !547, !tbaa !364
  %297 = add nuw nsw i32 %181, 7, !dbg !548
  %298 = zext nneg i32 %297 to i64, !dbg !549
  %299 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %298, !dbg !549
  store i8 0, ptr %299, align 1, !dbg !550, !tbaa !364
  %300 = add nuw nsw i32 %181, 8, !dbg !551
  %301 = zext nneg i32 %300 to i64, !dbg !552
  %302 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %301, !dbg !552
  store i8 0, ptr %302, align 1, !dbg !553, !tbaa !364
  %303 = add nuw nsw i32 %181, 9, !dbg !554
  %304 = zext nneg i32 %303 to i64, !dbg !555
  %305 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %304, !dbg !555
  store i8 0, ptr %305, align 1, !dbg !556, !tbaa !364
  tail call void @llvm.dbg.value(metadata !DIArgList(i32 %181, i32 %276), metadata !126, metadata !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value)), !dbg !314
  br label %315, !dbg !557

306:                                              ; preds = %241
  %307 = trunc i64 %232 to i32, !dbg !558
  %308 = and i32 %307, 127, !dbg !558
  tail call void @llvm.dbg.value(metadata i32 %308, metadata !134, metadata !DIExpression()), !dbg !314
  %309 = lshr i64 %232, 7, !dbg !558
  tail call void @llvm.dbg.value(metadata i64 %309, metadata !123, metadata !DIExpression()), !dbg !314
  %310 = add i32 %233, -7, !dbg !558
  tail call void @llvm.dbg.value(metadata i32 %310, metadata !124, metadata !DIExpression()), !dbg !314
  %311 = add nuw nsw i32 %308, 11, !dbg !560
  tail call void @llvm.dbg.value(metadata i32 %311, metadata !145, metadata !DIExpression()), !dbg !482
  %312 = zext nneg i32 %181 to i64, !dbg !561
  %313 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %312, !dbg !561
  %314 = zext nneg i32 %311 to i64, !dbg !562
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %313, i8 0, i64 %314, i1 false), !dbg !563
  tail call void @llvm.dbg.value(metadata !DIArgList(i32 %181, i32 %311), metadata !126, metadata !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value)), !dbg !314
  br label %315

315:                                              ; preds = %271, %306, %244
  %316 = phi i32 [ %253, %244 ], [ %276, %271 ], [ %311, %306 ]
  %317 = phi i32 [ %252, %244 ], [ %275, %271 ], [ %310, %306 ], !dbg !564
  %318 = phi i64 [ %251, %244 ], [ %274, %271 ], [ %309, %306 ], !dbg !564
  %319 = add nuw nsw i32 %316, %181, !dbg !564
  tail call void @llvm.dbg.value(metadata i64 %318, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 %317, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 %319, metadata !126, metadata !DIExpression()), !dbg !314
  br label %320, !dbg !565

320:                                              ; preds = %242, %315, %236
  %321 = phi i32 [ 18, %236 ], [ 0, %315 ], [ 1, %242 ]
  %322 = phi i32 [ %238, %236 ], [ %319, %315 ], [ %181, %242 ], !dbg !566
  %323 = phi i32 [ %233, %236 ], [ %317, %315 ], [ %233, %242 ], !dbg !482
  %324 = phi i64 [ %232, %236 ], [ %318, %315 ], [ %232, %242 ], !dbg !482
  %325 = phi i32 [ %176, %236 ], [ %176, %315 ], [ 1, %242 ]
  tail call void @llvm.dbg.value(metadata i64 %324, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 %323, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 %322, metadata !126, metadata !DIExpression()), !dbg !314
  switch i32 %321, label %328 [
    i32 0, label %326
    i32 18, label %326
  ]

326:                                              ; preds = %320, %320
  tail call void @llvm.dbg.value(metadata ptr %226, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %324, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 %323, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %223, metadata !125, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 %322, metadata !126, metadata !DIExpression()), !dbg !314
  %327 = icmp ult i32 %322, %174, !dbg !567
  br i1 %327, label %175, label %328, !dbg !458, !llvm.loop !494

328:                                              ; preds = %326, %320, %171
  %329 = phi i32 [ 1, %171 ], [ %321, %320 ], [ 0, %326 ]
  %330 = phi i64 [ %138, %171 ], [ %223, %320 ], [ %223, %326 ], !dbg !318
  %331 = phi i32 [ %146, %171 ], [ %323, %320 ], [ %323, %326 ], !dbg !403
  %332 = phi i64 [ %155, %171 ], [ %324, %320 ], [ %324, %326 ], !dbg !403
  %333 = phi ptr [ %141, %171 ], [ %226, %320 ], [ %226, %326 ], !dbg !319
  %334 = phi i32 [ 1, %171 ], [ %325, %320 ], [ %325, %326 ]
  tail call void @llvm.dbg.value(metadata ptr %333, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %332, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 %331, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %330, metadata !125, metadata !DIExpression()), !dbg !314
  %335 = icmp eq i32 %329, 0
  br i1 %335, label %364, label %678

336:                                              ; preds = %73
  %337 = lshr i32 %82, 3, !dbg !568
  %338 = zext nneg i32 %337 to i64, !dbg !568
  %339 = tail call i64 @llvm.usub.sat.i64(i64 %338, i64 %74), !dbg !568
  %340 = sub nsw i64 0, %339, !dbg !568
  %341 = getelementptr inbounds i8, ptr %77, i64 %340, !dbg !568
  tail call void @llvm.dbg.value(metadata ptr %341, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 0, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 0, metadata !124, metadata !DIExpression()), !dbg !314
  %342 = ptrtoint ptr %341 to i64, !dbg !571
  %343 = sub i64 %10, %342, !dbg !571
  %344 = icmp slt i64 %343, 4, !dbg !571
  br i1 %344, label %678, label %345, !dbg !573, !prof !363

345:                                              ; preds = %336
  call void @llvm.dbg.value(metadata ptr %341, metadata !574, metadata !DIExpression()), !dbg !579
  tail call void @llvm.dbg.value(metadata ptr %341, metadata !581, metadata !DIExpression()), !dbg !586
  %346 = load i16, ptr %341, align 1, !dbg !589, !tbaa !590
  tail call void @llvm.dbg.value(metadata i16 %346, metadata !133, metadata !DIExpression()), !dbg !314
  %347 = getelementptr inbounds i8, ptr %341, i64 2, !dbg !593
  tail call void @llvm.dbg.value(metadata ptr %347, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i16 %346, metadata !129, metadata !DIExpression()), !dbg !314
  call void @llvm.dbg.value(metadata ptr %347, metadata !574, metadata !DIExpression()), !dbg !594
  tail call void @llvm.dbg.value(metadata ptr %347, metadata !581, metadata !DIExpression()), !dbg !596
  %348 = load i16, ptr %347, align 1, !dbg !598, !tbaa !590
  tail call void @llvm.dbg.value(metadata i16 %348, metadata !133, metadata !DIExpression()), !dbg !314
  %349 = getelementptr inbounds i8, ptr %341, i64 4, !dbg !599
  tail call void @llvm.dbg.value(metadata ptr %349, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i16 %348, metadata !130, metadata !DIExpression()), !dbg !314
  %350 = xor i16 %348, %346, !dbg !600
  %351 = icmp eq i16 %350, -1, !dbg !600
  br i1 %351, label %352, label %678, !dbg !602, !prof !329

352:                                              ; preds = %345
  %353 = zext i16 %346 to i64, !dbg !603
  %354 = ptrtoint ptr %31 to i64, !dbg !603
  %355 = sub i64 %11, %354, !dbg !603
  %356 = icmp slt i64 %355, %353, !dbg !603
  br i1 %356, label %678, label %357, !dbg !605, !prof !363

357:                                              ; preds = %352
  %358 = ptrtoint ptr %349 to i64, !dbg !606
  %359 = sub i64 %10, %358, !dbg !606
  %360 = icmp slt i64 %359, %353, !dbg !606
  br i1 %360, label %678, label %361, !dbg !608, !prof !363

361:                                              ; preds = %357
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %31, ptr nonnull align 1 %349, i64 %353, i1 false), !dbg !609
  %362 = getelementptr inbounds i8, ptr %349, i64 %353, !dbg !610
  tail call void @llvm.dbg.value(metadata ptr %362, metadata !120, metadata !DIExpression()), !dbg !314
  %363 = getelementptr inbounds i8, ptr %31, i64 %353, !dbg !611
  tail call void @llvm.dbg.value(metadata ptr %363, metadata !117, metadata !DIExpression()), !dbg !314
  br label %660, !dbg !612

364:                                              ; preds = %83, %328
  %365 = phi i32 [ %91, %328 ], [ 32, %83 ], !dbg !613
  %366 = phi i32 [ %87, %328 ], [ 288, %83 ], !dbg !613
  %367 = phi i64 [ %330, %328 ], [ %74, %83 ], !dbg !318
  %368 = phi i32 [ %331, %328 ], [ %82, %83 ], !dbg !314
  %369 = phi i64 [ %332, %328 ], [ %81, %83 ], !dbg !314
  %370 = phi ptr [ %333, %328 ], [ %77, %83 ], !dbg !319
  %371 = phi i32 [ %334, %328 ], [ %32, %83 ]
  tail call void @llvm.dbg.value(metadata ptr %370, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %369, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 %368, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %367, metadata !125, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 %366, metadata !131, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 %365, metadata !132, metadata !DIExpression()), !dbg !314
  call void @llvm.dbg.value(metadata ptr %0, metadata !392, metadata !DIExpression()), !dbg !614
  call void @llvm.dbg.value(metadata i32 %366, metadata !393, metadata !DIExpression()), !dbg !614
  call void @llvm.dbg.value(metadata i32 %365, metadata !394, metadata !DIExpression()), !dbg !614
  %372 = zext nneg i32 %366 to i64, !dbg !387
  %373 = getelementptr inbounds i8, ptr %0, i64 %372, !dbg !387
  %374 = tail call fastcc zeroext i1 @build_decode_table(ptr noundef nonnull %16, ptr noundef nonnull %373, i32 noundef %365, ptr noundef nonnull @offset_decode_results, i32 noundef 8, i32 noundef 15, ptr noundef nonnull %17), !dbg !615
  br i1 %374, label %375, label %678, !dbg !616, !prof !329

375:                                              ; preds = %364
  call void @llvm.dbg.value(metadata ptr %0, metadata !617, metadata !DIExpression()), !dbg !622
  call void @llvm.dbg.value(metadata i32 %366, metadata !620, metadata !DIExpression()), !dbg !622
  call void @llvm.dbg.value(metadata i32 %365, metadata !621, metadata !DIExpression()), !dbg !622
  %376 = tail call fastcc zeroext i1 @build_decode_table(ptr noundef %0, ptr noundef %0, i32 noundef %366, ptr noundef nonnull @litlen_decode_results, i32 noundef 10, i32 noundef 15, ptr noundef nonnull %17), !dbg !625
  br i1 %376, label %377, label %678, !dbg !626, !prof !329

377:                                              ; preds = %375, %659
  %378 = phi i64 [ %653, %659 ], [ %367, %375 ], !dbg !318
  %379 = phi i32 [ %654, %659 ], [ %368, %375 ], !dbg !314
  %380 = phi i64 [ %655, %659 ], [ %369, %375 ], !dbg !314
  %381 = phi ptr [ %656, %659 ], [ %370, %375 ], !dbg !319
  %382 = phi ptr [ %657, %659 ], [ %31, %375 ], !dbg !320
  %383 = phi i32 [ %658, %659 ], [ %371, %375 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %382, metadata !117, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %381, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %380, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 %379, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %378, metadata !125, metadata !DIExpression()), !dbg !314
  %384 = icmp ugt i32 %379, 14, !dbg !627
  br i1 %384, label %424, label %385, !dbg !629

385:                                              ; preds = %377
  %386 = ptrtoint ptr %381 to i64, !dbg !630
  %387 = sub i64 %18, %386, !dbg !630
  %388 = icmp ugt i64 %387, 7, !dbg !630
  br i1 %388, label %391, label %389, !dbg !633, !prof !329

389:                                              ; preds = %385
  %390 = zext nneg i32 %379 to i64, !dbg !630
  br label %402, !dbg !630

391:                                              ; preds = %385
  call void @llvm.dbg.value(metadata ptr %381, metadata !330, metadata !DIExpression()), !dbg !634
  call void @llvm.dbg.value(metadata ptr %381, metadata !338, metadata !DIExpression()), !dbg !637
  tail call void @llvm.dbg.value(metadata ptr %381, metadata !346, metadata !DIExpression()), !dbg !639
  %392 = load i64, ptr %381, align 1, !dbg !641, !tbaa !355
  %393 = zext nneg i32 %379 to i64, !dbg !642
  %394 = shl i64 %392, %393, !dbg !642
  %395 = or i64 %394, %380, !dbg !642
  tail call void @llvm.dbg.value(metadata i64 %395, metadata !123, metadata !DIExpression()), !dbg !314
  %396 = sub nuw nsw i64 64, %393, !dbg !642
  %397 = lshr i64 %396, 3, !dbg !642
  %398 = getelementptr inbounds i8, ptr %381, i64 %397, !dbg !642
  tail call void @llvm.dbg.value(metadata ptr %398, metadata !120, metadata !DIExpression()), !dbg !314
  %399 = trunc i64 %396 to i32, !dbg !642
  %400 = and i32 %399, 120, !dbg !642
  %401 = add nuw nsw i32 %400, %379, !dbg !642
  tail call void @llvm.dbg.value(metadata i32 %401, metadata !124, metadata !DIExpression()), !dbg !314
  br label %424, !dbg !642

402:                                              ; preds = %389, %416
  %403 = phi i64 [ %390, %389 ], [ %420, %416 ], !dbg !318
  %404 = phi i64 [ %378, %389 ], [ %417, %416 ], !dbg !318
  %405 = phi i64 [ %380, %389 ], [ %418, %416 ], !dbg !314
  %406 = phi ptr [ %381, %389 ], [ %419, %416 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %406, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %405, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %403, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %404, metadata !125, metadata !DIExpression()), !dbg !314
  %407 = icmp eq ptr %406, %8, !dbg !643
  br i1 %407, label %414, label %408, !dbg !646, !prof !363

408:                                              ; preds = %402
  %409 = getelementptr inbounds i8, ptr %406, i64 1, !dbg !643
  tail call void @llvm.dbg.value(metadata ptr %409, metadata !120, metadata !DIExpression()), !dbg !314
  %410 = load i8, ptr %406, align 1, !dbg !643, !tbaa !364
  %411 = zext i8 %410 to i64, !dbg !643
  %412 = shl i64 %411, %403, !dbg !643
  %413 = or i64 %412, %405, !dbg !643
  tail call void @llvm.dbg.value(metadata i64 %413, metadata !123, metadata !DIExpression()), !dbg !314
  br label %416, !dbg !643

414:                                              ; preds = %402
  %415 = add i64 %404, 1, !dbg !643
  tail call void @llvm.dbg.value(metadata i64 %415, metadata !125, metadata !DIExpression()), !dbg !314
  br label %416

416:                                              ; preds = %414, %408
  %417 = phi i64 [ %404, %408 ], [ %415, %414 ], !dbg !314
  %418 = phi i64 [ %413, %408 ], [ %405, %414 ], !dbg !314
  %419 = phi ptr [ %409, %408 ], [ %406, %414 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %419, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %418, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %417, metadata !125, metadata !DIExpression()), !dbg !314
  %420 = add nuw nsw i64 %403, 8, !dbg !646
  tail call void @llvm.dbg.value(metadata i64 %420, metadata !124, metadata !DIExpression()), !dbg !314
  %421 = icmp ult i64 %403, 49, !dbg !630
  br i1 %421, label %402, label %422, !dbg !646, !llvm.loop !647

422:                                              ; preds = %416
  %423 = trunc i64 %420 to i32, !dbg !648
  br label %424, !dbg !648

424:                                              ; preds = %422, %391, %377
  %425 = phi i64 [ %378, %377 ], [ %378, %391 ], [ %417, %422 ], !dbg !318
  %426 = phi i32 [ %379, %377 ], [ %401, %391 ], [ %423, %422 ], !dbg !314
  %427 = phi i64 [ %380, %377 ], [ %395, %391 ], [ %418, %422 ], !dbg !314
  %428 = phi ptr [ %381, %377 ], [ %398, %391 ], [ %419, %422 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %428, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %427, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 %426, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %425, metadata !125, metadata !DIExpression()), !dbg !314
  %429 = and i64 %427, 1023, !dbg !648
  %430 = getelementptr inbounds [1334 x i32], ptr %0, i64 0, i64 %429, !dbg !649
  %431 = load i32, ptr %430, align 4, !dbg !649, !tbaa !364
  tail call void @llvm.dbg.value(metadata i32 %431, metadata !146, metadata !DIExpression()), !dbg !650
  %432 = icmp sgt i32 %431, -1, !dbg !651
  br i1 %432, label %447, label %433, !dbg !653

433:                                              ; preds = %424
  %434 = lshr i64 %427, 10, !dbg !654
  tail call void @llvm.dbg.value(metadata i64 %434, metadata !123, metadata !DIExpression()), !dbg !314
  %435 = add i32 %426, -10, !dbg !654
  tail call void @llvm.dbg.value(metadata i32 %435, metadata !124, metadata !DIExpression()), !dbg !314
  %436 = lshr i32 %431, 8, !dbg !656
  %437 = and i32 %436, 65535, !dbg !657
  %438 = trunc i64 %434 to i32, !dbg !658
  %439 = and i32 %431, 255, !dbg !658
  %440 = shl nsw i32 -1, %439, !dbg !658
  %441 = xor i32 %440, -1, !dbg !658
  %442 = and i32 %441, %438, !dbg !658
  %443 = add nuw i32 %442, %437, !dbg !659
  %444 = zext i32 %443 to i64, !dbg !660
  %445 = getelementptr inbounds [1334 x i32], ptr %0, i64 0, i64 %444, !dbg !660
  %446 = load i32, ptr %445, align 4, !dbg !660, !tbaa !364
  tail call void @llvm.dbg.value(metadata i32 %446, metadata !146, metadata !DIExpression()), !dbg !650
  br label %447, !dbg !661

447:                                              ; preds = %433, %424
  %448 = phi i32 [ %435, %433 ], [ %426, %424 ], !dbg !314
  %449 = phi i32 [ %446, %433 ], [ %431, %424 ], !dbg !650
  %450 = phi i64 [ %434, %433 ], [ %427, %424 ], !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %450, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 %449, metadata !146, metadata !DIExpression()), !dbg !650
  tail call void @llvm.dbg.value(metadata i32 %448, metadata !124, metadata !DIExpression()), !dbg !314
  %451 = and i32 %449, 255, !dbg !662
  %452 = zext nneg i32 %451 to i64, !dbg !662
  %453 = lshr i64 %450, %452, !dbg !662
  tail call void @llvm.dbg.value(metadata i64 %453, metadata !123, metadata !DIExpression()), !dbg !314
  %454 = sub i32 %448, %451, !dbg !662
  tail call void @llvm.dbg.value(metadata i32 %454, metadata !124, metadata !DIExpression()), !dbg !314
  %455 = and i32 %449, 1073741824, !dbg !663
  %456 = icmp eq i32 %455, 0, !dbg !663
  br i1 %456, label %463, label %457, !dbg !665

457:                                              ; preds = %447
  %458 = icmp eq ptr %382, %7, !dbg !666
  br i1 %458, label %651, label %459, !dbg !669, !prof !363

459:                                              ; preds = %457
  %460 = lshr i32 %449, 8, !dbg !670
  %461 = trunc i32 %460 to i8, !dbg !671
  %462 = getelementptr inbounds i8, ptr %382, i64 1, !dbg !672
  tail call void @llvm.dbg.value(metadata ptr %462, metadata !117, metadata !DIExpression()), !dbg !314
  store i8 %461, ptr %382, align 1, !dbg !673, !tbaa !364
  br label %651, !dbg !674, !llvm.loop !675

463:                                              ; preds = %447
  %464 = lshr i32 %449, 8, !dbg !678
  tail call void @llvm.dbg.value(metadata i32 %464, metadata !146, metadata !DIExpression()), !dbg !650
  %465 = zext i32 %454 to i64, !dbg !679
  %466 = icmp ugt i32 %454, 56, !dbg !679
  br i1 %466, label %505, label %467, !dbg !681

467:                                              ; preds = %463
  %468 = ptrtoint ptr %428 to i64, !dbg !682
  %469 = sub i64 %19, %468, !dbg !682
  %470 = icmp ugt i64 %469, 7, !dbg !682
  br i1 %470, label %473, label %471, !dbg !685, !prof !329

471:                                              ; preds = %467
  %472 = zext nneg i32 %454 to i64, !dbg !682
  br label %483, !dbg !682

473:                                              ; preds = %467
  call void @llvm.dbg.value(metadata ptr %428, metadata !330, metadata !DIExpression()), !dbg !686
  call void @llvm.dbg.value(metadata ptr %428, metadata !338, metadata !DIExpression()), !dbg !689
  tail call void @llvm.dbg.value(metadata ptr %428, metadata !346, metadata !DIExpression()), !dbg !691
  %474 = load i64, ptr %428, align 1, !dbg !693, !tbaa !355
  %475 = shl i64 %474, %465, !dbg !694
  %476 = or i64 %475, %453, !dbg !694
  tail call void @llvm.dbg.value(metadata i64 %476, metadata !123, metadata !DIExpression()), !dbg !314
  %477 = sub nuw nsw i64 64, %465, !dbg !694
  %478 = lshr i64 %477, 3, !dbg !694
  %479 = getelementptr inbounds i8, ptr %428, i64 %478, !dbg !694
  tail call void @llvm.dbg.value(metadata ptr %479, metadata !120, metadata !DIExpression()), !dbg !314
  %480 = trunc i64 %477 to i32, !dbg !694
  %481 = and i32 %480, 120, !dbg !694
  %482 = add nuw nsw i32 %481, %454, !dbg !694
  tail call void @llvm.dbg.value(metadata i32 %482, metadata !124, metadata !DIExpression()), !dbg !314
  br label %505, !dbg !694

483:                                              ; preds = %471, %497
  %484 = phi i64 [ %472, %471 ], [ %501, %497 ], !dbg !318
  %485 = phi i64 [ %425, %471 ], [ %498, %497 ], !dbg !318
  %486 = phi i64 [ %453, %471 ], [ %499, %497 ], !dbg !650
  %487 = phi ptr [ %428, %471 ], [ %500, %497 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %487, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %486, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %484, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %485, metadata !125, metadata !DIExpression()), !dbg !314
  %488 = icmp eq ptr %487, %8, !dbg !695
  br i1 %488, label %495, label %489, !dbg !698, !prof !363

489:                                              ; preds = %483
  %490 = getelementptr inbounds i8, ptr %487, i64 1, !dbg !695
  tail call void @llvm.dbg.value(metadata ptr %490, metadata !120, metadata !DIExpression()), !dbg !314
  %491 = load i8, ptr %487, align 1, !dbg !695, !tbaa !364
  %492 = zext i8 %491 to i64, !dbg !695
  %493 = shl i64 %492, %484, !dbg !695
  %494 = or i64 %493, %486, !dbg !695
  tail call void @llvm.dbg.value(metadata i64 %494, metadata !123, metadata !DIExpression()), !dbg !314
  br label %497, !dbg !695

495:                                              ; preds = %483
  %496 = add i64 %485, 1, !dbg !695
  tail call void @llvm.dbg.value(metadata i64 %496, metadata !125, metadata !DIExpression()), !dbg !314
  br label %497

497:                                              ; preds = %495, %489
  %498 = phi i64 [ %485, %489 ], [ %496, %495 ], !dbg !314
  %499 = phi i64 [ %494, %489 ], [ %486, %495 ], !dbg !650
  %500 = phi ptr [ %490, %489 ], [ %487, %495 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %500, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %499, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %498, metadata !125, metadata !DIExpression()), !dbg !314
  %501 = add nuw nsw i64 %484, 8, !dbg !698
  tail call void @llvm.dbg.value(metadata i64 %501, metadata !124, metadata !DIExpression()), !dbg !314
  %502 = icmp ult i64 %484, 49, !dbg !682
  br i1 %502, label %483, label %503, !dbg !698, !llvm.loop !699

503:                                              ; preds = %497
  %504 = trunc i64 %501 to i32, !dbg !700
  br label %505, !dbg !700

505:                                              ; preds = %503, %473, %463
  %506 = phi i64 [ %425, %463 ], [ %425, %473 ], [ %498, %503 ], !dbg !318
  %507 = phi i32 [ %454, %463 ], [ %482, %473 ], [ %504, %503 ], !dbg !650
  %508 = phi i64 [ %453, %463 ], [ %476, %473 ], [ %499, %503 ], !dbg !650
  %509 = phi ptr [ %428, %463 ], [ %479, %473 ], [ %500, %503 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %509, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %508, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 %507, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %506, metadata !125, metadata !DIExpression()), !dbg !314
  %510 = lshr i32 %449, 16, !dbg !700
  %511 = trunc i64 %508 to i32, !dbg !701
  %512 = and i32 %464, 255, !dbg !701
  %513 = shl nsw i32 -1, %512, !dbg !701
  %514 = xor i32 %513, -1, !dbg !701
  %515 = and i32 %511, %514, !dbg !701
  tail call void @llvm.dbg.value(metadata i32 %515, metadata !134, metadata !DIExpression()), !dbg !314
  %516 = zext nneg i32 %512 to i64, !dbg !701
  %517 = lshr i64 %508, %516, !dbg !701
  tail call void @llvm.dbg.value(metadata i64 %517, metadata !123, metadata !DIExpression()), !dbg !314
  %518 = sub i32 %507, %512, !dbg !701
  tail call void @llvm.dbg.value(metadata i32 %518, metadata !124, metadata !DIExpression()), !dbg !314
  %519 = add nuw i32 %515, %510, !dbg !702
  tail call void @llvm.dbg.value(metadata i32 %519, metadata !150, metadata !DIExpression()), !dbg !650
  %520 = zext i32 %519 to i64, !dbg !703
  %521 = add nsw i64 %520, -1, !dbg !703
  %522 = ptrtoint ptr %382 to i64, !dbg !703
  %523 = sub i64 %20, %522, !dbg !703
  %524 = icmp ult i64 %521, %523, !dbg !703
  br i1 %524, label %529, label %525, !dbg !705, !prof !329

525:                                              ; preds = %505
  %526 = icmp eq i32 %519, 0, !dbg !706
  %527 = select i1 %526, i32 25, i32 1, !dbg !709, !prof !329
  %528 = select i1 %526, i32 %383, i32 3, !dbg !709, !prof !329
  br label %651, !dbg !709

529:                                              ; preds = %505
  %530 = and i64 %517, 255, !dbg !710
  %531 = getelementptr inbounds %struct.deflate_decompressor, ptr %0, i64 0, i32 1, i64 %530, !dbg !711
  %532 = load i32, ptr %531, align 4, !dbg !711, !tbaa !302
  tail call void @llvm.dbg.value(metadata i32 %532, metadata !146, metadata !DIExpression()), !dbg !650
  %533 = icmp sgt i32 %532, -1, !dbg !712
  br i1 %533, label %548, label %534, !dbg !714

534:                                              ; preds = %529
  %535 = lshr i64 %517, 8, !dbg !715
  tail call void @llvm.dbg.value(metadata i64 %535, metadata !123, metadata !DIExpression()), !dbg !314
  %536 = add i32 %518, -8, !dbg !715
  tail call void @llvm.dbg.value(metadata i32 %536, metadata !124, metadata !DIExpression()), !dbg !314
  %537 = lshr i32 %532, 8, !dbg !717
  %538 = and i32 %537, 65535, !dbg !718
  %539 = trunc i64 %535 to i32, !dbg !719
  %540 = and i32 %532, 255, !dbg !719
  %541 = shl nsw i32 -1, %540, !dbg !719
  %542 = xor i32 %541, -1, !dbg !719
  %543 = and i32 %542, %539, !dbg !719
  %544 = add nuw i32 %543, %538, !dbg !720
  %545 = zext i32 %544 to i64, !dbg !721
  %546 = getelementptr inbounds %struct.deflate_decompressor, ptr %0, i64 0, i32 1, i64 %545, !dbg !721
  %547 = load i32, ptr %546, align 4, !dbg !721, !tbaa !302
  tail call void @llvm.dbg.value(metadata i32 %547, metadata !146, metadata !DIExpression()), !dbg !650
  br label %548, !dbg !722

548:                                              ; preds = %534, %529
  %549 = phi i32 [ %536, %534 ], [ %518, %529 ], !dbg !650
  %550 = phi i32 [ %547, %534 ], [ %532, %529 ], !dbg !650
  %551 = phi i64 [ %535, %534 ], [ %517, %529 ], !dbg !650
  tail call void @llvm.dbg.value(metadata i64 %551, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 %550, metadata !146, metadata !DIExpression()), !dbg !650
  tail call void @llvm.dbg.value(metadata i32 %549, metadata !124, metadata !DIExpression()), !dbg !314
  %552 = and i32 %550, 255, !dbg !723
  %553 = zext nneg i32 %552 to i64, !dbg !723
  %554 = lshr i64 %551, %553, !dbg !723
  tail call void @llvm.dbg.value(metadata i64 %554, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata !DIArgList(i32 %549, i32 %552), metadata !124, metadata !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_minus, DW_OP_stack_value)), !dbg !314
  %555 = lshr i32 %550, 8, !dbg !724
  tail call void @llvm.dbg.value(metadata i32 %555, metadata !146, metadata !DIExpression()), !dbg !650
  %556 = and i32 %555, 65535, !dbg !725
  %557 = trunc i64 %554 to i32, !dbg !726
  %558 = lshr i32 %550, 24, !dbg !726
  %559 = shl nsw i32 -1, %558, !dbg !726
  %560 = xor i32 %559, -1, !dbg !726
  %561 = and i32 %557, %560, !dbg !726
  tail call void @llvm.dbg.value(metadata i32 %561, metadata !134, metadata !DIExpression()), !dbg !314
  %562 = zext nneg i32 %558 to i64, !dbg !726
  %563 = lshr i64 %554, %562, !dbg !726
  tail call void @llvm.dbg.value(metadata i64 %563, metadata !123, metadata !DIExpression()), !dbg !314
  %564 = add nuw nsw i32 %558, %552, !dbg !726
  %565 = sub i32 %549, %564, !dbg !726
  tail call void @llvm.dbg.value(metadata i32 %565, metadata !124, metadata !DIExpression()), !dbg !314
  %566 = add nuw i32 %561, %556, !dbg !727
  tail call void @llvm.dbg.value(metadata i32 %566, metadata !151, metadata !DIExpression()), !dbg !650
  %567 = zext i32 %566 to i64, !dbg !728
  %568 = sub i64 %522, %21, !dbg !728
  %569 = icmp slt i64 %568, %567, !dbg !728
  br i1 %569, label %651, label %570, !dbg !730, !prof !363

570:                                              ; preds = %548
  %571 = icmp ugt i32 %519, 24, !dbg !731
  %572 = icmp ult i32 %566, 8
  %573 = or i1 %571, %572, !dbg !732
  %574 = add nuw nsw i64 %520, 24
  %575 = icmp ugt i64 %574, %523
  %576 = select i1 %573, i1 true, i1 %575, !dbg !732
  %577 = sub nsw i64 0, %567, !dbg !733
  %578 = getelementptr i8, ptr %382, i64 %577, !dbg !733
  br i1 %576, label %587, label %579, !dbg !732

579:                                              ; preds = %570
  call void @llvm.dbg.value(metadata ptr %578, metadata !734, metadata !DIExpression()), !dbg !740
  call void @llvm.dbg.value(metadata ptr %382, metadata !739, metadata !DIExpression()), !dbg !740
  tail call void @llvm.dbg.value(metadata ptr %578, metadata !743, metadata !DIExpression()), !dbg !748
  %580 = load i64, ptr %578, align 1, !dbg !750, !tbaa !751
  tail call void @llvm.dbg.value(metadata i64 %580, metadata !753, metadata !DIExpression()), !dbg !759
  tail call void @llvm.dbg.value(metadata ptr %382, metadata !758, metadata !DIExpression()), !dbg !759
  store i64 %580, ptr %382, align 1, !dbg !761, !tbaa !751
  %581 = getelementptr inbounds i8, ptr %578, i64 8, !dbg !762
  %582 = getelementptr inbounds i8, ptr %382, i64 8, !dbg !763
  call void @llvm.dbg.value(metadata ptr %581, metadata !734, metadata !DIExpression()), !dbg !764
  call void @llvm.dbg.value(metadata ptr %582, metadata !739, metadata !DIExpression()), !dbg !764
  tail call void @llvm.dbg.value(metadata ptr %581, metadata !743, metadata !DIExpression()), !dbg !766
  %583 = load i64, ptr %581, align 1, !dbg !768, !tbaa !751
  tail call void @llvm.dbg.value(metadata i64 %583, metadata !753, metadata !DIExpression()), !dbg !769
  tail call void @llvm.dbg.value(metadata ptr %582, metadata !758, metadata !DIExpression()), !dbg !769
  store i64 %583, ptr %582, align 1, !dbg !771, !tbaa !751
  %584 = getelementptr inbounds i8, ptr %578, i64 16, !dbg !772
  %585 = getelementptr inbounds i8, ptr %382, i64 16, !dbg !773
  call void @llvm.dbg.value(metadata ptr %584, metadata !734, metadata !DIExpression()), !dbg !774
  call void @llvm.dbg.value(metadata ptr %585, metadata !739, metadata !DIExpression()), !dbg !774
  tail call void @llvm.dbg.value(metadata ptr %584, metadata !743, metadata !DIExpression()), !dbg !776
  %586 = load i64, ptr %584, align 1, !dbg !778, !tbaa !751
  tail call void @llvm.dbg.value(metadata i64 %586, metadata !753, metadata !DIExpression()), !dbg !779
  tail call void @llvm.dbg.value(metadata ptr %585, metadata !758, metadata !DIExpression()), !dbg !779
  store i64 %586, ptr %585, align 1, !dbg !781, !tbaa !751
  br label %649, !dbg !782

587:                                              ; preds = %570
  tail call void @llvm.dbg.value(metadata ptr %578, metadata !152, metadata !DIExpression()), !dbg !783
  tail call void @llvm.dbg.value(metadata ptr %382, metadata !155, metadata !DIExpression()), !dbg !783
  %588 = getelementptr inbounds i8, ptr %382, i64 %520, !dbg !784
  tail call void @llvm.dbg.value(metadata ptr %588, metadata !156, metadata !DIExpression()), !dbg !783
  %589 = ptrtoint ptr %588 to i64, !dbg !785
  %590 = sub i64 %20, %589, !dbg !785
  %591 = icmp ugt i64 %590, 6, !dbg !785
  br i1 %591, label %592, label %635, !dbg !786, !prof !329

592:                                              ; preds = %587
  br i1 %572, label %605, label %593, !dbg !787

593:                                              ; preds = %592
  call void @llvm.dbg.value(metadata ptr %578, metadata !734, metadata !DIExpression()), !dbg !788
  call void @llvm.dbg.value(metadata ptr %382, metadata !739, metadata !DIExpression()), !dbg !788
  tail call void @llvm.dbg.value(metadata ptr %578, metadata !743, metadata !DIExpression()), !dbg !791
  %594 = load i64, ptr %578, align 1, !dbg !793, !tbaa !751
  tail call void @llvm.dbg.value(metadata i64 %594, metadata !753, metadata !DIExpression()), !dbg !794
  tail call void @llvm.dbg.value(metadata ptr %382, metadata !758, metadata !DIExpression()), !dbg !794
  store i64 %594, ptr %382, align 1, !dbg !796, !tbaa !751
  tail call void @llvm.dbg.value(metadata ptr %578, metadata !152, metadata !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value)), !dbg !783
  tail call void @llvm.dbg.value(metadata ptr %382, metadata !155, metadata !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value)), !dbg !783
  %595 = icmp ugt i32 %519, 8, !dbg !797
  br i1 %595, label %596, label %649, !dbg !799

596:                                              ; preds = %593
  %597 = getelementptr i8, ptr %382, i64 8, !dbg !800
  tail call void @llvm.dbg.value(metadata ptr %597, metadata !155, metadata !DIExpression()), !dbg !783
  br label %598, !dbg !801

598:                                              ; preds = %596, %598
  %599 = phi ptr [ %601, %598 ], [ %578, %596 ]
  %600 = phi ptr [ %603, %598 ], [ %597, %596 ], !dbg !803
  %601 = getelementptr inbounds i8, ptr %599, i64 8, !dbg !803
  tail call void @llvm.dbg.value(metadata ptr %600, metadata !155, metadata !DIExpression()), !dbg !783
  tail call void @llvm.dbg.value(metadata ptr %601, metadata !152, metadata !DIExpression()), !dbg !783
  call void @llvm.dbg.value(metadata ptr %601, metadata !734, metadata !DIExpression()), !dbg !804
  call void @llvm.dbg.value(metadata ptr %600, metadata !739, metadata !DIExpression()), !dbg !804
  tail call void @llvm.dbg.value(metadata ptr %601, metadata !743, metadata !DIExpression()), !dbg !807
  %602 = load i64, ptr %601, align 1, !dbg !809, !tbaa !751
  tail call void @llvm.dbg.value(metadata i64 %602, metadata !753, metadata !DIExpression()), !dbg !810
  tail call void @llvm.dbg.value(metadata ptr %600, metadata !758, metadata !DIExpression()), !dbg !810
  store i64 %602, ptr %600, align 1, !dbg !812, !tbaa !751
  tail call void @llvm.dbg.value(metadata ptr %601, metadata !152, metadata !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value)), !dbg !783
  %603 = getelementptr inbounds i8, ptr %600, i64 8, !dbg !813
  tail call void @llvm.dbg.value(metadata ptr %603, metadata !155, metadata !DIExpression()), !dbg !783
  %604 = icmp ult ptr %603, %588, !dbg !814
  br i1 %604, label %598, label %649, !dbg !815, !llvm.loop !816

605:                                              ; preds = %592
  %606 = icmp eq i32 %566, 1, !dbg !818
  br i1 %606, label %607, label %621, !dbg !819

607:                                              ; preds = %605
  %608 = getelementptr inbounds i8, ptr %382, i64 -1, !dbg !820
  %609 = load i8, ptr %608, align 1, !dbg !821, !tbaa !364
  tail call void @llvm.dbg.value(metadata i8 %609, metadata !822, metadata !DIExpression()), !dbg !828
  %610 = zext i8 %609 to i64, !dbg !830
  tail call void @llvm.dbg.value(metadata i64 %610, metadata !827, metadata !DIExpression()), !dbg !828
  %611 = shl nuw nsw i64 %610, 8, !dbg !831
  %612 = or disjoint i64 %611, %610, !dbg !832
  tail call void @llvm.dbg.value(metadata i64 %612, metadata !827, metadata !DIExpression()), !dbg !828
  %613 = shl nuw nsw i64 %612, 16, !dbg !833
  %614 = or disjoint i64 %613, %612, !dbg !834
  tail call void @llvm.dbg.value(metadata i64 %614, metadata !827, metadata !DIExpression()), !dbg !828
  %615 = shl nuw i64 %614, 32, !dbg !835
  %616 = or disjoint i64 %615, %614, !dbg !836
  tail call void @llvm.dbg.value(metadata i64 %616, metadata !827, metadata !DIExpression()), !dbg !828
  tail call void @llvm.dbg.value(metadata i64 %616, metadata !157, metadata !DIExpression()), !dbg !837
  br label %617, !dbg !838

617:                                              ; preds = %617, %607
  %618 = phi ptr [ %382, %607 ], [ %619, %617 ], !dbg !783
  tail call void @llvm.dbg.value(metadata ptr %618, metadata !155, metadata !DIExpression()), !dbg !783
  tail call void @llvm.dbg.value(metadata ptr poison, metadata !152, metadata !DIExpression()), !dbg !783
  tail call void @llvm.dbg.value(metadata i64 %616, metadata !753, metadata !DIExpression()), !dbg !839
  tail call void @llvm.dbg.value(metadata ptr %618, metadata !758, metadata !DIExpression()), !dbg !839
  store i64 %616, ptr %618, align 1, !dbg !842, !tbaa !751
  tail call void @llvm.dbg.value(metadata ptr poison, metadata !152, metadata !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value)), !dbg !783
  %619 = getelementptr inbounds i8, ptr %618, i64 8, !dbg !843
  tail call void @llvm.dbg.value(metadata ptr %619, metadata !155, metadata !DIExpression()), !dbg !783
  %620 = icmp ult ptr %619, %588, !dbg !844
  br i1 %620, label %617, label %649, !dbg !845, !llvm.loop !846

621:                                              ; preds = %605
  %622 = getelementptr inbounds i8, ptr %578, i64 1, !dbg !848
  tail call void @llvm.dbg.value(metadata ptr %622, metadata !152, metadata !DIExpression()), !dbg !783
  %623 = load i8, ptr %578, align 1, !dbg !850, !tbaa !364
  %624 = getelementptr inbounds i8, ptr %382, i64 1, !dbg !851
  tail call void @llvm.dbg.value(metadata ptr %624, metadata !155, metadata !DIExpression()), !dbg !783
  store i8 %623, ptr %382, align 1, !dbg !852, !tbaa !364
  %625 = getelementptr i8, ptr %578, i64 2, !dbg !853
  tail call void @llvm.dbg.value(metadata ptr %625, metadata !152, metadata !DIExpression()), !dbg !783
  %626 = load i8, ptr %622, align 1, !dbg !854, !tbaa !364
  %627 = getelementptr i8, ptr %382, i64 2, !dbg !855
  tail call void @llvm.dbg.value(metadata ptr %627, metadata !155, metadata !DIExpression()), !dbg !783
  store i8 %626, ptr %624, align 1, !dbg !856, !tbaa !364
  br label %628, !dbg !857

628:                                              ; preds = %628, %621
  %629 = phi ptr [ %625, %621 ], [ %631, %628 ], !dbg !858
  %630 = phi ptr [ %627, %621 ], [ %633, %628 ], !dbg !858
  tail call void @llvm.dbg.value(metadata ptr %630, metadata !155, metadata !DIExpression()), !dbg !783
  tail call void @llvm.dbg.value(metadata ptr %629, metadata !152, metadata !DIExpression()), !dbg !783
  %631 = getelementptr inbounds i8, ptr %629, i64 1, !dbg !859
  tail call void @llvm.dbg.value(metadata ptr %631, metadata !152, metadata !DIExpression()), !dbg !783
  %632 = load i8, ptr %629, align 1, !dbg !861, !tbaa !364
  %633 = getelementptr inbounds i8, ptr %630, i64 1, !dbg !862
  tail call void @llvm.dbg.value(metadata ptr %633, metadata !155, metadata !DIExpression()), !dbg !783
  store i8 %632, ptr %630, align 1, !dbg !863, !tbaa !364
  %634 = icmp ult ptr %633, %588, !dbg !864
  br i1 %634, label %628, label %649, !dbg !865, !llvm.loop !866

635:                                              ; preds = %587
  %636 = getelementptr inbounds i8, ptr %578, i64 1, !dbg !868
  tail call void @llvm.dbg.value(metadata ptr %636, metadata !152, metadata !DIExpression()), !dbg !783
  %637 = load i8, ptr %578, align 1, !dbg !870, !tbaa !364
  %638 = getelementptr inbounds i8, ptr %382, i64 1, !dbg !871
  tail call void @llvm.dbg.value(metadata ptr %638, metadata !155, metadata !DIExpression()), !dbg !783
  store i8 %637, ptr %382, align 1, !dbg !872, !tbaa !364
  %639 = getelementptr i8, ptr %578, i64 2, !dbg !873
  tail call void @llvm.dbg.value(metadata ptr %639, metadata !152, metadata !DIExpression()), !dbg !783
  %640 = load i8, ptr %636, align 1, !dbg !874, !tbaa !364
  %641 = getelementptr i8, ptr %382, i64 2, !dbg !875
  tail call void @llvm.dbg.value(metadata ptr %641, metadata !155, metadata !DIExpression()), !dbg !783
  store i8 %640, ptr %638, align 1, !dbg !876, !tbaa !364
  br label %642, !dbg !877

642:                                              ; preds = %642, %635
  %643 = phi ptr [ %639, %635 ], [ %645, %642 ], !dbg !878
  %644 = phi ptr [ %641, %635 ], [ %647, %642 ], !dbg !878
  tail call void @llvm.dbg.value(metadata ptr %644, metadata !155, metadata !DIExpression()), !dbg !783
  tail call void @llvm.dbg.value(metadata ptr %643, metadata !152, metadata !DIExpression()), !dbg !783
  %645 = getelementptr inbounds i8, ptr %643, i64 1, !dbg !879
  tail call void @llvm.dbg.value(metadata ptr %645, metadata !152, metadata !DIExpression()), !dbg !783
  %646 = load i8, ptr %643, align 1, !dbg !881, !tbaa !364
  %647 = getelementptr inbounds i8, ptr %644, i64 1, !dbg !882
  tail call void @llvm.dbg.value(metadata ptr %647, metadata !155, metadata !DIExpression()), !dbg !783
  store i8 %646, ptr %644, align 1, !dbg !883, !tbaa !364
  %648 = icmp ult ptr %647, %588, !dbg !884
  br i1 %648, label %642, label %649, !dbg !885, !llvm.loop !886

649:                                              ; preds = %642, %598, %628, %617, %593, %579
  %650 = getelementptr inbounds i8, ptr %382, i64 %520, !dbg !888
  tail call void @llvm.dbg.value(metadata ptr %650, metadata !117, metadata !DIExpression()), !dbg !314
  br label %651, !dbg !889

651:                                              ; preds = %548, %525, %457, %649, %459
  %652 = phi i32 [ 42, %459 ], [ 0, %649 ], [ 1, %457 ], [ %527, %525 ], [ 1, %548 ]
  %653 = phi i64 [ %425, %459 ], [ %506, %649 ], [ %425, %457 ], [ %506, %525 ], [ %506, %548 ], !dbg !318
  %654 = phi i32 [ %454, %459 ], [ %565, %649 ], [ %454, %457 ], [ %518, %525 ], [ %565, %548 ], !dbg !650
  %655 = phi i64 [ %453, %459 ], [ %563, %649 ], [ %453, %457 ], [ %517, %525 ], [ %563, %548 ], !dbg !650
  %656 = phi ptr [ %428, %459 ], [ %509, %649 ], [ %428, %457 ], [ %509, %525 ], [ %509, %548 ], !dbg !319
  %657 = phi ptr [ %462, %459 ], [ %650, %649 ], [ %382, %457 ], [ %382, %525 ], [ %382, %548 ], !dbg !314
  %658 = phi i32 [ %383, %459 ], [ %383, %649 ], [ 3, %457 ], [ %528, %525 ], [ 1, %548 ], !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %657, metadata !117, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %656, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %655, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 %654, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %653, metadata !125, metadata !DIExpression()), !dbg !314
  switch i32 %652, label %678 [
    i32 0, label %659
    i32 42, label %659
    i32 25, label %660
  ]

659:                                              ; preds = %651, %651
  br label %377, !dbg !314, !llvm.loop !675

660:                                              ; preds = %651, %361
  %661 = phi i64 [ %74, %361 ], [ %653, %651 ], !dbg !318
  %662 = phi i32 [ 0, %361 ], [ %654, %651 ], !dbg !314
  %663 = phi i64 [ 0, %361 ], [ %655, %651 ], !dbg !314
  %664 = phi ptr [ %362, %361 ], [ %656, %651 ], !dbg !314
  %665 = phi ptr [ %363, %361 ], [ %657, %651 ], !dbg !314
  %666 = phi i32 [ %32, %361 ], [ %658, %651 ]
  tail call void @llvm.dbg.value(metadata ptr %665, metadata !117, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata ptr %664, metadata !120, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %663, metadata !123, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i32 %662, metadata !124, metadata !DIExpression()), !dbg !314
  tail call void @llvm.dbg.value(metadata i64 %661, metadata !125, metadata !DIExpression()), !dbg !314
  call void @llvm.dbg.label(metadata !163), !dbg !890
  %667 = and i64 %76, 1, !dbg !891
  %668 = icmp eq i64 %667, 0, !dbg !891
  br i1 %668, label %26, label %669, !dbg !893

669:                                              ; preds = %660
  %670 = icmp eq ptr %5, null, !dbg !894
  br i1 %670, label %675, label %671, !dbg !896

671:                                              ; preds = %669
  %672 = ptrtoint ptr %665 to i64, !dbg !897
  %673 = ptrtoint ptr %3 to i64, !dbg !897
  %674 = sub i64 %672, %673, !dbg !897
  store i64 %674, ptr %5, align 8, !dbg !899, !tbaa !900
  br label %677, !dbg !901

675:                                              ; preds = %669
  %676 = icmp eq ptr %665, %7, !dbg !902
  br i1 %676, label %677, label %678, !dbg !905

677:                                              ; preds = %675, %671
  br label %678, !dbg !906

678:                                              ; preds = %375, %364, %73, %357, %352, %345, %336, %328, %651, %675, %677
  %679 = phi i32 [ 0, %677 ], [ 2, %675 ], [ %658, %651 ], [ %334, %328 ], [ 1, %336 ], [ 1, %345 ], [ 3, %352 ], [ 1, %357 ], [ 1, %73 ], [ 1, %364 ], [ 1, %375 ], !dbg !314
  ret i32 %679, !dbg !907
}

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define internal i32 @deflate_decompress_bmi2(ptr noalias nocapture noundef %0, ptr noalias noundef %1, i64 noundef %2, ptr noalias noundef %3, i64 noundef %4, ptr noundef writeonly %5) #6 !dbg !181 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !183, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !184, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %2, metadata !185, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata ptr %3, metadata !186, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %4, metadata !187, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata ptr %5, metadata !188, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata ptr %3, metadata !189, metadata !DIExpression()), !dbg !908
  %7 = getelementptr inbounds i8, ptr %3, i64 %4, !dbg !909
  tail call void @llvm.dbg.value(metadata ptr %7, metadata !190, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !191, metadata !DIExpression()), !dbg !908
  %8 = getelementptr inbounds i8, ptr %1, i64 %2, !dbg !910
  tail call void @llvm.dbg.value(metadata ptr %8, metadata !192, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 0, metadata !193, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i32 0, metadata !194, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 0, metadata !195, metadata !DIExpression()), !dbg !908
  %9 = ptrtoint ptr %8 to i64
  %10 = ptrtoint ptr %8 to i64
  %11 = ptrtoint ptr %7 to i64
  %12 = ptrtoint ptr %8 to i64
  %13 = getelementptr inbounds %struct.anon, ptr %0, i64 0, i32 1
  %14 = getelementptr inbounds %struct.deflate_decompressor, ptr %0, i64 0, i32 2
  %15 = ptrtoint ptr %8 to i64
  %16 = getelementptr inbounds %struct.deflate_decompressor, ptr %0, i64 0, i32 1
  %17 = getelementptr inbounds %struct.deflate_decompressor, ptr %0, i64 0, i32 2
  %18 = ptrtoint ptr %8 to i64
  %19 = ptrtoint ptr %8 to i64
  %20 = ptrtoint ptr %7 to i64
  %21 = ptrtoint ptr %3 to i64
  %22 = getelementptr i8, ptr %0, i64 144, !dbg !911
  %23 = getelementptr i8, ptr %0, i64 256, !dbg !911
  %24 = getelementptr i8, ptr %0, i64 280, !dbg !911
  %25 = getelementptr i8, ptr %0, i64 288, !dbg !911
  br label %26, !dbg !911

26:                                               ; preds = %660, %6
  %27 = phi i64 [ 0, %6 ], [ %661, %660 ], !dbg !912
  %28 = phi i32 [ 0, %6 ], [ %662, %660 ], !dbg !908
  %29 = phi i64 [ 0, %6 ], [ %663, %660 ], !dbg !908
  %30 = phi ptr [ %1, %6 ], [ %664, %660 ], !dbg !913
  %31 = phi ptr [ %3, %6 ], [ %665, %660 ], !dbg !914
  %32 = phi i32 [ undef, %6 ], [ %666, %660 ]
  tail call void @llvm.dbg.value(metadata ptr %31, metadata !189, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata ptr %30, metadata !191, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %29, metadata !193, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i32 %28, metadata !194, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %27, metadata !195, metadata !DIExpression()), !dbg !908
  call void @llvm.dbg.label(metadata !205), !dbg !915
  %33 = icmp ugt i32 %28, 16, !dbg !916
  br i1 %33, label %73, label %34, !dbg !918

34:                                               ; preds = %26
  %35 = ptrtoint ptr %30 to i64, !dbg !919
  %36 = sub i64 %9, %35, !dbg !919
  %37 = icmp ugt i64 %36, 7, !dbg !919
  br i1 %37, label %40, label %38, !dbg !922, !prof !329

38:                                               ; preds = %34
  %39 = zext nneg i32 %28 to i64, !dbg !919
  br label %51, !dbg !919

40:                                               ; preds = %34
  call void @llvm.dbg.value(metadata ptr %30, metadata !330, metadata !DIExpression()), !dbg !923
  call void @llvm.dbg.value(metadata ptr %30, metadata !338, metadata !DIExpression()), !dbg !926
  tail call void @llvm.dbg.value(metadata ptr %30, metadata !346, metadata !DIExpression()), !dbg !928
  %41 = load i64, ptr %30, align 1, !dbg !930, !tbaa !355
  %42 = zext nneg i32 %28 to i64, !dbg !931
  %43 = shl i64 %41, %42, !dbg !931
  %44 = or i64 %43, %29, !dbg !931
  tail call void @llvm.dbg.value(metadata i64 %44, metadata !193, metadata !DIExpression()), !dbg !908
  %45 = sub nuw nsw i64 64, %42, !dbg !931
  %46 = lshr i64 %45, 3, !dbg !931
  %47 = getelementptr inbounds i8, ptr %30, i64 %46, !dbg !931
  tail call void @llvm.dbg.value(metadata ptr %47, metadata !191, metadata !DIExpression()), !dbg !908
  %48 = trunc i64 %45 to i32, !dbg !931
  %49 = and i32 %48, 120, !dbg !931
  %50 = add nuw nsw i32 %49, %28, !dbg !931
  tail call void @llvm.dbg.value(metadata i32 %50, metadata !194, metadata !DIExpression()), !dbg !908
  br label %73, !dbg !931

51:                                               ; preds = %38, %65
  %52 = phi i64 [ %39, %38 ], [ %69, %65 ], !dbg !912
  %53 = phi i64 [ %27, %38 ], [ %66, %65 ], !dbg !912
  %54 = phi i64 [ %29, %38 ], [ %67, %65 ], !dbg !908
  %55 = phi ptr [ %30, %38 ], [ %68, %65 ], !dbg !908
  tail call void @llvm.dbg.value(metadata ptr %55, metadata !191, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %54, metadata !193, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %52, metadata !194, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %53, metadata !195, metadata !DIExpression()), !dbg !908
  %56 = icmp eq ptr %55, %8, !dbg !932
  br i1 %56, label %63, label %57, !dbg !935, !prof !363

57:                                               ; preds = %51
  %58 = getelementptr inbounds i8, ptr %55, i64 1, !dbg !932
  tail call void @llvm.dbg.value(metadata ptr %58, metadata !191, metadata !DIExpression()), !dbg !908
  %59 = load i8, ptr %55, align 1, !dbg !932, !tbaa !364
  %60 = zext i8 %59 to i64, !dbg !932
  %61 = shl i64 %60, %52, !dbg !932
  %62 = or i64 %61, %54, !dbg !932
  tail call void @llvm.dbg.value(metadata i64 %62, metadata !193, metadata !DIExpression()), !dbg !908
  br label %65, !dbg !932

63:                                               ; preds = %51
  %64 = add i64 %53, 1, !dbg !932
  tail call void @llvm.dbg.value(metadata i64 %64, metadata !195, metadata !DIExpression()), !dbg !908
  br label %65

65:                                               ; preds = %63, %57
  %66 = phi i64 [ %53, %57 ], [ %64, %63 ], !dbg !908
  %67 = phi i64 [ %62, %57 ], [ %54, %63 ], !dbg !908
  %68 = phi ptr [ %58, %57 ], [ %55, %63 ], !dbg !908
  tail call void @llvm.dbg.value(metadata ptr %68, metadata !191, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %67, metadata !193, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %66, metadata !195, metadata !DIExpression()), !dbg !908
  %69 = add nuw nsw i64 %52, 8, !dbg !935
  tail call void @llvm.dbg.value(metadata i64 %69, metadata !194, metadata !DIExpression()), !dbg !908
  %70 = icmp ult i64 %52, 49, !dbg !919
  br i1 %70, label %51, label %71, !dbg !935, !llvm.loop !936

71:                                               ; preds = %65
  %72 = trunc i64 %69 to i32, !dbg !937
  br label %73, !dbg !937

73:                                               ; preds = %71, %40, %26
  %74 = phi i64 [ %27, %26 ], [ %27, %40 ], [ %66, %71 ], !dbg !912
  %75 = phi i32 [ %28, %26 ], [ %50, %40 ], [ %72, %71 ], !dbg !908
  %76 = phi i64 [ %29, %26 ], [ %44, %40 ], [ %67, %71 ], !dbg !908
  %77 = phi ptr [ %30, %26 ], [ %47, %40 ], [ %68, %71 ], !dbg !908
  tail call void @llvm.dbg.value(metadata ptr %77, metadata !191, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %76, metadata !193, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i32 %75, metadata !194, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %74, metadata !195, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %76, metadata !204, metadata !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value)), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %76, metadata !193, metadata !DIExpression(DW_OP_constu, 1, DW_OP_shr, DW_OP_stack_value)), !dbg !908
  tail call void @llvm.dbg.value(metadata i32 %75, metadata !194, metadata !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value)), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %76, metadata !197, metadata !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value)), !dbg !908
  %78 = trunc i64 %76 to i32, !dbg !937
  %79 = lshr i32 %78, 1, !dbg !937
  %80 = and i32 %79, 3, !dbg !937
  tail call void @llvm.dbg.value(metadata i32 %79, metadata !204, metadata !DIExpression(DW_OP_constu, 3, DW_OP_and, DW_OP_stack_value)), !dbg !908
  %81 = lshr i64 %76, 3, !dbg !937
  tail call void @llvm.dbg.value(metadata i64 %81, metadata !193, metadata !DIExpression()), !dbg !908
  %82 = add i32 %75, -3, !dbg !937
  tail call void @llvm.dbg.value(metadata i32 %82, metadata !194, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i32 %79, metadata !198, metadata !DIExpression(DW_OP_constu, 3, DW_OP_and, DW_OP_stack_value)), !dbg !908
  switch i32 %80, label %678 [
    i32 2, label %84
    i32 0, label %336
    i32 1, label %83
  ], !dbg !938, !prof !369

83:                                               ; preds = %73
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(144) %0, i8 8, i64 144, i1 false), !dbg !939, !tbaa !364
  tail call void @llvm.dbg.value(metadata i64 undef, metadata !196, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i32 144, metadata !196, metadata !DIExpression()), !dbg !908
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(112) %22, i8 9, i64 112, i1 false), !dbg !944, !tbaa !364
  tail call void @llvm.dbg.value(metadata i64 undef, metadata !196, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i32 256, metadata !196, metadata !DIExpression()), !dbg !908
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %23, i8 7, i64 24, i1 false), !dbg !947, !tbaa !364
  tail call void @llvm.dbg.value(metadata i64 undef, metadata !196, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i32 280, metadata !196, metadata !DIExpression()), !dbg !908
  store i64 578721382704613384, ptr %24, align 1, !dbg !950
  tail call void @llvm.dbg.value(metadata i64 undef, metadata !196, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i32 288, metadata !196, metadata !DIExpression()), !dbg !908
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(32) %25, i8 5, i64 32, i1 false), !dbg !953, !tbaa !364
  tail call void @llvm.dbg.value(metadata i64 poison, metadata !196, metadata !DIExpression()), !dbg !908
  br label %364, !dbg !956

84:                                               ; preds = %73
  %85 = trunc i64 %81 to i32, !dbg !959
  %86 = and i32 %85, 31, !dbg !959
  tail call void @llvm.dbg.value(metadata i32 %86, metadata !204, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %76, metadata !193, metadata !DIExpression(DW_OP_constu, 8, DW_OP_shr, DW_OP_stack_value)), !dbg !908
  tail call void @llvm.dbg.value(metadata i32 %75, metadata !194, metadata !DIExpression(DW_OP_constu, 8, DW_OP_minus, DW_OP_stack_value)), !dbg !908
  %87 = add nuw nsw i32 %86, 257, !dbg !960
  tail call void @llvm.dbg.value(metadata i32 %87, metadata !201, metadata !DIExpression()), !dbg !908
  %88 = trunc i64 %76 to i32, !dbg !961
  %89 = lshr i32 %88, 8, !dbg !961
  %90 = and i32 %89, 31, !dbg !961
  tail call void @llvm.dbg.value(metadata i32 %90, metadata !204, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %76, metadata !193, metadata !DIExpression(DW_OP_constu, 13, DW_OP_shr, DW_OP_stack_value)), !dbg !908
  tail call void @llvm.dbg.value(metadata i32 %75, metadata !194, metadata !DIExpression(DW_OP_constu, 13, DW_OP_minus, DW_OP_stack_value)), !dbg !908
  %91 = add nuw nsw i32 %90, 1, !dbg !962
  tail call void @llvm.dbg.value(metadata i32 %91, metadata !202, metadata !DIExpression()), !dbg !908
  %92 = lshr i32 %78, 13, !dbg !963
  %93 = and i32 %92, 15, !dbg !963
  tail call void @llvm.dbg.value(metadata i32 %92, metadata !204, metadata !DIExpression(DW_OP_constu, 15, DW_OP_and, DW_OP_stack_value)), !dbg !908
  %94 = lshr i64 %76, 17, !dbg !963
  tail call void @llvm.dbg.value(metadata i64 %94, metadata !193, metadata !DIExpression()), !dbg !908
  %95 = add i32 %75, -17, !dbg !963
  tail call void @llvm.dbg.value(metadata i32 %95, metadata !194, metadata !DIExpression()), !dbg !908
  %96 = add nuw nsw i32 %93, 4, !dbg !964
  tail call void @llvm.dbg.value(metadata i32 %93, metadata !206, metadata !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value)), !dbg !965
  %97 = icmp ugt i32 %95, 56, !dbg !966
  br i1 %97, label %137, label %98, !dbg !970

98:                                               ; preds = %84
  %99 = ptrtoint ptr %77 to i64, !dbg !971
  %100 = sub i64 %12, %99, !dbg !971
  %101 = icmp ugt i64 %100, 7, !dbg !971
  br i1 %101, label %104, label %102, !dbg !974, !prof !329

102:                                              ; preds = %98
  %103 = zext nneg i32 %95 to i64, !dbg !971
  br label %115, !dbg !971

104:                                              ; preds = %98
  call void @llvm.dbg.value(metadata ptr %77, metadata !330, metadata !DIExpression()), !dbg !975
  call void @llvm.dbg.value(metadata ptr %77, metadata !338, metadata !DIExpression()), !dbg !978
  tail call void @llvm.dbg.value(metadata ptr %77, metadata !346, metadata !DIExpression()), !dbg !980
  %105 = load i64, ptr %77, align 1, !dbg !982, !tbaa !355
  %106 = zext nneg i32 %95 to i64, !dbg !983
  %107 = shl i64 %105, %106, !dbg !983
  %108 = or i64 %107, %94, !dbg !983
  tail call void @llvm.dbg.value(metadata i64 %108, metadata !193, metadata !DIExpression()), !dbg !908
  %109 = sub nuw nsw i64 64, %106, !dbg !983
  %110 = lshr i64 %109, 3, !dbg !983
  %111 = getelementptr inbounds i8, ptr %77, i64 %110, !dbg !983
  tail call void @llvm.dbg.value(metadata ptr %111, metadata !191, metadata !DIExpression()), !dbg !908
  %112 = trunc i64 %109 to i32, !dbg !983
  %113 = and i32 %112, 120, !dbg !983
  %114 = add nuw nsw i32 %113, %95, !dbg !983
  tail call void @llvm.dbg.value(metadata i32 %114, metadata !194, metadata !DIExpression()), !dbg !908
  br label %137, !dbg !983

115:                                              ; preds = %102, %129
  %116 = phi i64 [ %103, %102 ], [ %133, %129 ], !dbg !912
  %117 = phi i64 [ %74, %102 ], [ %130, %129 ], !dbg !912
  %118 = phi i64 [ %94, %102 ], [ %131, %129 ], !dbg !965
  %119 = phi ptr [ %77, %102 ], [ %132, %129 ], !dbg !908
  tail call void @llvm.dbg.value(metadata ptr %119, metadata !191, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %118, metadata !193, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %116, metadata !194, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %117, metadata !195, metadata !DIExpression()), !dbg !908
  %120 = icmp eq ptr %119, %8, !dbg !984
  br i1 %120, label %127, label %121, !dbg !987, !prof !363

121:                                              ; preds = %115
  %122 = getelementptr inbounds i8, ptr %119, i64 1, !dbg !984
  tail call void @llvm.dbg.value(metadata ptr %122, metadata !191, metadata !DIExpression()), !dbg !908
  %123 = load i8, ptr %119, align 1, !dbg !984, !tbaa !364
  %124 = zext i8 %123 to i64, !dbg !984
  %125 = shl i64 %124, %116, !dbg !984
  %126 = or i64 %125, %118, !dbg !984
  tail call void @llvm.dbg.value(metadata i64 %126, metadata !193, metadata !DIExpression()), !dbg !908
  br label %129, !dbg !984

127:                                              ; preds = %115
  %128 = add i64 %117, 1, !dbg !984
  tail call void @llvm.dbg.value(metadata i64 %128, metadata !195, metadata !DIExpression()), !dbg !908
  br label %129

129:                                              ; preds = %127, %121
  %130 = phi i64 [ %117, %121 ], [ %128, %127 ], !dbg !908
  %131 = phi i64 [ %126, %121 ], [ %118, %127 ], !dbg !965
  %132 = phi ptr [ %122, %121 ], [ %119, %127 ], !dbg !908
  tail call void @llvm.dbg.value(metadata ptr %132, metadata !191, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %131, metadata !193, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %130, metadata !195, metadata !DIExpression()), !dbg !908
  %133 = add nuw nsw i64 %116, 8, !dbg !987
  tail call void @llvm.dbg.value(metadata i64 %133, metadata !194, metadata !DIExpression()), !dbg !908
  %134 = icmp ult i64 %116, 49, !dbg !971
  br i1 %134, label %115, label %135, !dbg !987, !llvm.loop !988

135:                                              ; preds = %129
  %136 = trunc i64 %133 to i32, !dbg !989
  br label %137, !dbg !989

137:                                              ; preds = %135, %104, %84
  %138 = phi i64 [ %74, %84 ], [ %74, %104 ], [ %130, %135 ], !dbg !912
  %139 = phi i32 [ %95, %84 ], [ %114, %104 ], [ %136, %135 ], !dbg !965
  %140 = phi i64 [ %94, %84 ], [ %108, %104 ], [ %131, %135 ], !dbg !965
  %141 = phi ptr [ %77, %84 ], [ %111, %104 ], [ %132, %135 ], !dbg !908
  tail call void @llvm.dbg.value(metadata ptr %141, metadata !191, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %140, metadata !193, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i32 %139, metadata !194, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %138, metadata !195, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i32 0, metadata !196, metadata !DIExpression()), !dbg !908
  %142 = zext nneg i32 %96 to i64, !dbg !989
  %143 = mul nsw i32 %93, -3, !dbg !989
  br label %149, !dbg !989

144:                                              ; preds = %149
  %145 = add i32 %139, -12, !dbg !989
  %146 = add i32 %143, %145, !dbg !989
  %147 = trunc i64 %151 to i32, !dbg !991
  tail call void @llvm.dbg.value(metadata i64 poison, metadata !196, metadata !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !908
  %148 = icmp ult i32 %147, 18, !dbg !991
  br i1 %148, label %163, label %171, !dbg !994

149:                                              ; preds = %137, %149
  %150 = phi i64 [ 1, %137 ], [ %162, %149 ]
  %151 = phi i64 [ 0, %137 ], [ %160, %149 ]
  %152 = phi i64 [ %140, %137 ], [ %155, %149 ]
  tail call void @llvm.dbg.value(metadata i64 %152, metadata !193, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i32 poison, metadata !194, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %151, metadata !196, metadata !DIExpression()), !dbg !908
  %153 = trunc i64 %152 to i8, !dbg !995
  %154 = and i8 %153, 7, !dbg !995
  tail call void @llvm.dbg.value(metadata i64 %152, metadata !204, metadata !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_constu, 7, DW_OP_and, DW_OP_stack_value)), !dbg !908
  %155 = lshr i64 %152, 3, !dbg !995
  tail call void @llvm.dbg.value(metadata i64 %155, metadata !193, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i32 poison, metadata !194, metadata !DIExpression(DW_OP_constu, 3, DW_OP_minus, DW_OP_stack_value)), !dbg !908
  %156 = getelementptr inbounds [19 x i8], ptr @deflate_decompress_bmi2.deflate_precode_lens_permutation, i64 0, i64 %151, !dbg !997
  %157 = load i8, ptr %156, align 1, !dbg !997, !tbaa !364
  %158 = zext i8 %157 to i64, !dbg !998
  %159 = getelementptr inbounds [19 x i8], ptr %0, i64 0, i64 %158, !dbg !998
  store i8 %154, ptr %159, align 1, !dbg !999, !tbaa !364
  %160 = add nuw nsw i64 %151, 1, !dbg !1000
  tail call void @llvm.dbg.value(metadata i64 %160, metadata !196, metadata !DIExpression()), !dbg !908
  %161 = icmp eq i64 %160, %142, !dbg !1001
  %162 = add nuw nsw i64 %150, 1, !dbg !989
  br i1 %161, label %144, label %149, !dbg !989, !llvm.loop !1002

163:                                              ; preds = %144, %163
  %164 = phi i64 [ %169, %163 ], [ %150, %144 ]
  tail call void @llvm.dbg.value(metadata i64 %164, metadata !196, metadata !DIExpression()), !dbg !908
  %165 = getelementptr inbounds [19 x i8], ptr @deflate_decompress_bmi2.deflate_precode_lens_permutation, i64 0, i64 %164, !dbg !1004
  %166 = load i8, ptr %165, align 1, !dbg !1004, !tbaa !364
  %167 = zext i8 %166 to i64, !dbg !1005
  %168 = getelementptr inbounds [19 x i8], ptr %0, i64 0, i64 %167, !dbg !1005
  store i8 0, ptr %168, align 1, !dbg !1006, !tbaa !364
  %169 = add nuw nsw i64 %164, 1, !dbg !1007
  tail call void @llvm.dbg.value(metadata i64 %169, metadata !196, metadata !DIExpression()), !dbg !908
  %170 = icmp ult i64 %164, 18, !dbg !991
  br i1 %170, label %163, label %171, !dbg !994, !llvm.loop !1008

171:                                              ; preds = %163, %144
  call void @llvm.dbg.value(metadata ptr %0, metadata !448, metadata !DIExpression()), !dbg !1010
  %172 = tail call fastcc zeroext i1 @build_decode_table(ptr noundef nonnull %13, ptr noundef %0, i32 noundef 19, ptr noundef nonnull @precode_decode_results, i32 noundef 7, i32 noundef 7, ptr noundef nonnull %14), !dbg !1013
  br i1 %172, label %173, label %328, !dbg !1014, !prof !329

173:                                              ; preds = %171
  %174 = add nuw nsw i32 %87, %91
  tail call void @llvm.dbg.value(metadata ptr %141, metadata !191, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %155, metadata !193, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i32 %146, metadata !194, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %138, metadata !195, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i32 0, metadata !196, metadata !DIExpression()), !dbg !908
  br label %175, !dbg !1015

175:                                              ; preds = %173, %326
  %176 = phi i32 [ %32, %173 ], [ %325, %326 ]
  %177 = phi ptr [ %141, %173 ], [ %226, %326 ]
  %178 = phi i64 [ %155, %173 ], [ %324, %326 ]
  %179 = phi i32 [ %146, %173 ], [ %323, %326 ]
  %180 = phi i64 [ %138, %173 ], [ %223, %326 ]
  %181 = phi i32 [ 0, %173 ], [ %322, %326 ]
  tail call void @llvm.dbg.value(metadata ptr %177, metadata !191, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %178, metadata !193, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i32 %179, metadata !194, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %180, metadata !195, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i32 %181, metadata !196, metadata !DIExpression()), !dbg !908
  %182 = icmp ugt i32 %179, 13, !dbg !1016
  br i1 %182, label %222, label %183, !dbg !1018

183:                                              ; preds = %175
  %184 = ptrtoint ptr %177 to i64, !dbg !1019
  %185 = sub i64 %15, %184, !dbg !1019
  %186 = icmp ugt i64 %185, 7, !dbg !1019
  br i1 %186, label %189, label %187, !dbg !1022, !prof !329

187:                                              ; preds = %183
  %188 = zext nneg i32 %179 to i64, !dbg !1019
  br label %200, !dbg !1019

189:                                              ; preds = %183
  call void @llvm.dbg.value(metadata ptr %177, metadata !330, metadata !DIExpression()), !dbg !1023
  call void @llvm.dbg.value(metadata ptr %177, metadata !338, metadata !DIExpression()), !dbg !1026
  tail call void @llvm.dbg.value(metadata ptr %177, metadata !346, metadata !DIExpression()), !dbg !1028
  %190 = load i64, ptr %177, align 1, !dbg !1030, !tbaa !355
  %191 = zext nneg i32 %179 to i64, !dbg !1031
  %192 = shl i64 %190, %191, !dbg !1031
  %193 = or i64 %192, %178, !dbg !1031
  tail call void @llvm.dbg.value(metadata i64 %193, metadata !193, metadata !DIExpression()), !dbg !908
  %194 = sub nuw nsw i64 64, %191, !dbg !1031
  %195 = lshr i64 %194, 3, !dbg !1031
  %196 = getelementptr inbounds i8, ptr %177, i64 %195, !dbg !1031
  tail call void @llvm.dbg.value(metadata ptr %196, metadata !191, metadata !DIExpression()), !dbg !908
  %197 = trunc i64 %194 to i32, !dbg !1031
  %198 = and i32 %197, 120, !dbg !1031
  %199 = add nuw nsw i32 %198, %179, !dbg !1031
  tail call void @llvm.dbg.value(metadata i32 %199, metadata !194, metadata !DIExpression()), !dbg !908
  br label %222, !dbg !1031

200:                                              ; preds = %187, %214
  %201 = phi i64 [ %188, %187 ], [ %218, %214 ], !dbg !912
  %202 = phi i64 [ %180, %187 ], [ %215, %214 ], !dbg !912
  %203 = phi i64 [ %178, %187 ], [ %216, %214 ], !dbg !965
  %204 = phi ptr [ %177, %187 ], [ %217, %214 ], !dbg !908
  tail call void @llvm.dbg.value(metadata ptr %204, metadata !191, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %203, metadata !193, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %201, metadata !194, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %202, metadata !195, metadata !DIExpression()), !dbg !908
  %205 = icmp eq ptr %204, %8, !dbg !1032
  br i1 %205, label %212, label %206, !dbg !1035, !prof !363

206:                                              ; preds = %200
  %207 = getelementptr inbounds i8, ptr %204, i64 1, !dbg !1032
  tail call void @llvm.dbg.value(metadata ptr %207, metadata !191, metadata !DIExpression()), !dbg !908
  %208 = load i8, ptr %204, align 1, !dbg !1032, !tbaa !364
  %209 = zext i8 %208 to i64, !dbg !1032
  %210 = shl i64 %209, %201, !dbg !1032
  %211 = or i64 %210, %203, !dbg !1032
  tail call void @llvm.dbg.value(metadata i64 %211, metadata !193, metadata !DIExpression()), !dbg !908
  br label %214, !dbg !1032

212:                                              ; preds = %200
  %213 = add i64 %202, 1, !dbg !1032
  tail call void @llvm.dbg.value(metadata i64 %213, metadata !195, metadata !DIExpression()), !dbg !908
  br label %214

214:                                              ; preds = %212, %206
  %215 = phi i64 [ %202, %206 ], [ %213, %212 ], !dbg !908
  %216 = phi i64 [ %211, %206 ], [ %203, %212 ], !dbg !965
  %217 = phi ptr [ %207, %206 ], [ %204, %212 ], !dbg !908
  tail call void @llvm.dbg.value(metadata ptr %217, metadata !191, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %216, metadata !193, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %215, metadata !195, metadata !DIExpression()), !dbg !908
  %218 = add nuw nsw i64 %201, 8, !dbg !1035
  tail call void @llvm.dbg.value(metadata i64 %218, metadata !194, metadata !DIExpression()), !dbg !908
  %219 = icmp ult i64 %201, 49, !dbg !1019
  br i1 %219, label %200, label %220, !dbg !1035, !llvm.loop !1036

220:                                              ; preds = %214
  %221 = trunc i64 %218 to i32, !dbg !1037
  br label %222, !dbg !1037

222:                                              ; preds = %220, %189, %175
  %223 = phi i64 [ %180, %175 ], [ %180, %189 ], [ %215, %220 ], !dbg !912
  %224 = phi i32 [ %179, %175 ], [ %199, %189 ], [ %221, %220 ], !dbg !965
  %225 = phi i64 [ %178, %175 ], [ %193, %189 ], [ %216, %220 ], !dbg !965
  %226 = phi ptr [ %177, %175 ], [ %196, %189 ], [ %217, %220 ], !dbg !908
  tail call void @llvm.dbg.value(metadata ptr %226, metadata !191, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %225, metadata !193, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i32 %224, metadata !194, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %223, metadata !195, metadata !DIExpression()), !dbg !908
  %227 = and i64 %225, 127, !dbg !1037
  %228 = getelementptr inbounds %struct.anon, ptr %0, i64 0, i32 1, i64 %227, !dbg !1038
  %229 = load i32, ptr %228, align 4, !dbg !1038, !tbaa !364
  tail call void @llvm.dbg.value(metadata i32 %229, metadata !209, metadata !DIExpression()), !dbg !1039
  %230 = and i32 %229, 255, !dbg !1040
  %231 = zext nneg i32 %230 to i64, !dbg !1040
  %232 = lshr i64 %225, %231, !dbg !1040
  tail call void @llvm.dbg.value(metadata i64 %232, metadata !193, metadata !DIExpression()), !dbg !908
  %233 = sub i32 %224, %230, !dbg !1040
  tail call void @llvm.dbg.value(metadata i32 %233, metadata !194, metadata !DIExpression()), !dbg !908
  %234 = lshr i32 %229, 8, !dbg !1041
  tail call void @llvm.dbg.value(metadata i32 %234, metadata !213, metadata !DIExpression()), !dbg !1039
  %235 = icmp ult i32 %229, 4096, !dbg !1042
  br i1 %235, label %236, label %241, !dbg !1044

236:                                              ; preds = %222
  %237 = trunc i32 %234 to i8, !dbg !1045
  %238 = add nuw nsw i32 %181, 1, !dbg !1047
  tail call void @llvm.dbg.value(metadata i32 %238, metadata !196, metadata !DIExpression()), !dbg !908
  %239 = zext nneg i32 %181 to i64, !dbg !1048
  %240 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %239, !dbg !1048
  store i8 %237, ptr %240, align 1, !dbg !1049, !tbaa !364
  br label %320, !dbg !1050, !llvm.loop !1051

241:                                              ; preds = %222
  switch i32 %234, label %306 [
    i32 16, label %242
    i32 17, label %271
  ], !dbg !1053

242:                                              ; preds = %241
  %243 = icmp eq i32 %181, 0, !dbg !1054
  br i1 %243, label %320, label %244, !dbg !1058, !prof !363

244:                                              ; preds = %242
  %245 = add nsw i32 %181, -1, !dbg !1059
  %246 = zext i32 %245 to i64, !dbg !1060
  %247 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %246, !dbg !1060
  %248 = load i8, ptr %247, align 1, !dbg !1060, !tbaa !364
  tail call void @llvm.dbg.value(metadata i8 %248, metadata !214, metadata !DIExpression()), !dbg !1039
  %249 = trunc i64 %232 to i32, !dbg !1061
  %250 = and i32 %249, 3, !dbg !1061
  tail call void @llvm.dbg.value(metadata i32 %250, metadata !204, metadata !DIExpression()), !dbg !908
  %251 = lshr i64 %232, 2, !dbg !1061
  tail call void @llvm.dbg.value(metadata i64 %251, metadata !193, metadata !DIExpression()), !dbg !908
  %252 = add i32 %233, -2, !dbg !1061
  tail call void @llvm.dbg.value(metadata i32 %252, metadata !194, metadata !DIExpression()), !dbg !908
  %253 = add nuw nsw i32 %250, 3, !dbg !1062
  tail call void @llvm.dbg.value(metadata i32 %253, metadata !215, metadata !DIExpression()), !dbg !1039
  %254 = zext nneg i32 %181 to i64, !dbg !1063
  %255 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %254, !dbg !1063
  store i8 %248, ptr %255, align 1, !dbg !1064, !tbaa !364
  %256 = add nuw nsw i32 %181, 1, !dbg !1065
  %257 = zext nneg i32 %256 to i64, !dbg !1066
  %258 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %257, !dbg !1066
  store i8 %248, ptr %258, align 1, !dbg !1067, !tbaa !364
  %259 = add nuw nsw i32 %181, 2, !dbg !1068
  %260 = zext nneg i32 %259 to i64, !dbg !1069
  %261 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %260, !dbg !1069
  store i8 %248, ptr %261, align 1, !dbg !1070, !tbaa !364
  %262 = add nuw nsw i32 %181, 3, !dbg !1071
  %263 = zext nneg i32 %262 to i64, !dbg !1072
  %264 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %263, !dbg !1072
  store i8 %248, ptr %264, align 1, !dbg !1073, !tbaa !364
  %265 = add nuw nsw i32 %181, 4, !dbg !1074
  %266 = zext nneg i32 %265 to i64, !dbg !1075
  %267 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %266, !dbg !1075
  store i8 %248, ptr %267, align 1, !dbg !1076, !tbaa !364
  %268 = add nuw nsw i32 %181, 5, !dbg !1077
  %269 = zext nneg i32 %268 to i64, !dbg !1078
  %270 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %269, !dbg !1078
  store i8 %248, ptr %270, align 1, !dbg !1079, !tbaa !364
  tail call void @llvm.dbg.value(metadata !DIArgList(i32 %181, i32 %253), metadata !196, metadata !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value)), !dbg !908
  br label %315, !dbg !1080

271:                                              ; preds = %241
  %272 = trunc i64 %232 to i32, !dbg !1081
  %273 = and i32 %272, 7, !dbg !1081
  tail call void @llvm.dbg.value(metadata i32 %273, metadata !204, metadata !DIExpression()), !dbg !908
  %274 = lshr i64 %232, 3, !dbg !1081
  tail call void @llvm.dbg.value(metadata i64 %274, metadata !193, metadata !DIExpression()), !dbg !908
  %275 = add i32 %233, -3, !dbg !1081
  tail call void @llvm.dbg.value(metadata i32 %275, metadata !194, metadata !DIExpression()), !dbg !908
  %276 = add nuw nsw i32 %273, 3, !dbg !1084
  tail call void @llvm.dbg.value(metadata i32 %276, metadata !215, metadata !DIExpression()), !dbg !1039
  %277 = zext nneg i32 %181 to i64, !dbg !1085
  %278 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %277, !dbg !1085
  store i8 0, ptr %278, align 1, !dbg !1086, !tbaa !364
  %279 = add nuw nsw i32 %181, 1, !dbg !1087
  %280 = zext nneg i32 %279 to i64, !dbg !1088
  %281 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %280, !dbg !1088
  store i8 0, ptr %281, align 1, !dbg !1089, !tbaa !364
  %282 = add nuw nsw i32 %181, 2, !dbg !1090
  %283 = zext nneg i32 %282 to i64, !dbg !1091
  %284 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %283, !dbg !1091
  store i8 0, ptr %284, align 1, !dbg !1092, !tbaa !364
  %285 = add nuw nsw i32 %181, 3, !dbg !1093
  %286 = zext nneg i32 %285 to i64, !dbg !1094
  %287 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %286, !dbg !1094
  store i8 0, ptr %287, align 1, !dbg !1095, !tbaa !364
  %288 = add nuw nsw i32 %181, 4, !dbg !1096
  %289 = zext nneg i32 %288 to i64, !dbg !1097
  %290 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %289, !dbg !1097
  store i8 0, ptr %290, align 1, !dbg !1098, !tbaa !364
  %291 = add nuw nsw i32 %181, 5, !dbg !1099
  %292 = zext nneg i32 %291 to i64, !dbg !1100
  %293 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %292, !dbg !1100
  store i8 0, ptr %293, align 1, !dbg !1101, !tbaa !364
  %294 = add nuw nsw i32 %181, 6, !dbg !1102
  %295 = zext nneg i32 %294 to i64, !dbg !1103
  %296 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %295, !dbg !1103
  store i8 0, ptr %296, align 1, !dbg !1104, !tbaa !364
  %297 = add nuw nsw i32 %181, 7, !dbg !1105
  %298 = zext nneg i32 %297 to i64, !dbg !1106
  %299 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %298, !dbg !1106
  store i8 0, ptr %299, align 1, !dbg !1107, !tbaa !364
  %300 = add nuw nsw i32 %181, 8, !dbg !1108
  %301 = zext nneg i32 %300 to i64, !dbg !1109
  %302 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %301, !dbg !1109
  store i8 0, ptr %302, align 1, !dbg !1110, !tbaa !364
  %303 = add nuw nsw i32 %181, 9, !dbg !1111
  %304 = zext nneg i32 %303 to i64, !dbg !1112
  %305 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %304, !dbg !1112
  store i8 0, ptr %305, align 1, !dbg !1113, !tbaa !364
  tail call void @llvm.dbg.value(metadata !DIArgList(i32 %181, i32 %276), metadata !196, metadata !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value)), !dbg !908
  br label %315, !dbg !1114

306:                                              ; preds = %241
  %307 = trunc i64 %232 to i32, !dbg !1115
  %308 = and i32 %307, 127, !dbg !1115
  tail call void @llvm.dbg.value(metadata i32 %308, metadata !204, metadata !DIExpression()), !dbg !908
  %309 = lshr i64 %232, 7, !dbg !1115
  tail call void @llvm.dbg.value(metadata i64 %309, metadata !193, metadata !DIExpression()), !dbg !908
  %310 = add i32 %233, -7, !dbg !1115
  tail call void @llvm.dbg.value(metadata i32 %310, metadata !194, metadata !DIExpression()), !dbg !908
  %311 = add nuw nsw i32 %308, 11, !dbg !1117
  tail call void @llvm.dbg.value(metadata i32 %311, metadata !215, metadata !DIExpression()), !dbg !1039
  %312 = zext nneg i32 %181 to i64, !dbg !1118
  %313 = getelementptr inbounds [457 x i8], ptr %0, i64 0, i64 %312, !dbg !1118
  %314 = zext nneg i32 %311 to i64, !dbg !1119
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %313, i8 0, i64 %314, i1 false), !dbg !1120
  tail call void @llvm.dbg.value(metadata !DIArgList(i32 %181, i32 %311), metadata !196, metadata !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value)), !dbg !908
  br label %315

315:                                              ; preds = %271, %306, %244
  %316 = phi i32 [ %253, %244 ], [ %276, %271 ], [ %311, %306 ]
  %317 = phi i32 [ %252, %244 ], [ %275, %271 ], [ %310, %306 ], !dbg !1121
  %318 = phi i64 [ %251, %244 ], [ %274, %271 ], [ %309, %306 ], !dbg !1121
  %319 = add nuw nsw i32 %316, %181, !dbg !1121
  tail call void @llvm.dbg.value(metadata i64 %318, metadata !193, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i32 %317, metadata !194, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i32 %319, metadata !196, metadata !DIExpression()), !dbg !908
  br label %320, !dbg !1122

320:                                              ; preds = %242, %315, %236
  %321 = phi i32 [ 18, %236 ], [ 0, %315 ], [ 1, %242 ]
  %322 = phi i32 [ %238, %236 ], [ %319, %315 ], [ %181, %242 ], !dbg !1123
  %323 = phi i32 [ %233, %236 ], [ %317, %315 ], [ %233, %242 ], !dbg !1039
  %324 = phi i64 [ %232, %236 ], [ %318, %315 ], [ %232, %242 ], !dbg !1039
  %325 = phi i32 [ %176, %236 ], [ %176, %315 ], [ 1, %242 ]
  tail call void @llvm.dbg.value(metadata i64 %324, metadata !193, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i32 %323, metadata !194, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i32 %322, metadata !196, metadata !DIExpression()), !dbg !908
  switch i32 %321, label %328 [
    i32 0, label %326
    i32 18, label %326
  ]

326:                                              ; preds = %320, %320
  tail call void @llvm.dbg.value(metadata ptr %226, metadata !191, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %324, metadata !193, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i32 %323, metadata !194, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %223, metadata !195, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i32 %322, metadata !196, metadata !DIExpression()), !dbg !908
  %327 = icmp ult i32 %322, %174, !dbg !1124
  br i1 %327, label %175, label %328, !dbg !1015, !llvm.loop !1051

328:                                              ; preds = %326, %320, %171
  %329 = phi i32 [ 1, %171 ], [ %321, %320 ], [ 0, %326 ]
  %330 = phi i64 [ %138, %171 ], [ %223, %320 ], [ %223, %326 ], !dbg !912
  %331 = phi i32 [ %146, %171 ], [ %323, %320 ], [ %323, %326 ], !dbg !965
  %332 = phi i64 [ %155, %171 ], [ %324, %320 ], [ %324, %326 ], !dbg !965
  %333 = phi ptr [ %141, %171 ], [ %226, %320 ], [ %226, %326 ], !dbg !913
  %334 = phi i32 [ 1, %171 ], [ %325, %320 ], [ %325, %326 ]
  tail call void @llvm.dbg.value(metadata ptr %333, metadata !191, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %332, metadata !193, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i32 %331, metadata !194, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %330, metadata !195, metadata !DIExpression()), !dbg !908
  %335 = icmp eq i32 %329, 0
  br i1 %335, label %364, label %678

336:                                              ; preds = %73
  %337 = lshr i32 %82, 3, !dbg !1125
  %338 = zext nneg i32 %337 to i64, !dbg !1125
  %339 = tail call i64 @llvm.usub.sat.i64(i64 %338, i64 %74), !dbg !1125
  %340 = sub nsw i64 0, %339, !dbg !1125
  %341 = getelementptr inbounds i8, ptr %77, i64 %340, !dbg !1125
  tail call void @llvm.dbg.value(metadata ptr %341, metadata !191, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 0, metadata !193, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i32 0, metadata !194, metadata !DIExpression()), !dbg !908
  %342 = ptrtoint ptr %341 to i64, !dbg !1128
  %343 = sub i64 %10, %342, !dbg !1128
  %344 = icmp slt i64 %343, 4, !dbg !1128
  br i1 %344, label %678, label %345, !dbg !1130, !prof !363

345:                                              ; preds = %336
  call void @llvm.dbg.value(metadata ptr %341, metadata !574, metadata !DIExpression()), !dbg !1131
  tail call void @llvm.dbg.value(metadata ptr %341, metadata !581, metadata !DIExpression()), !dbg !1133
  %346 = load i16, ptr %341, align 1, !dbg !1135, !tbaa !590
  tail call void @llvm.dbg.value(metadata i16 %346, metadata !203, metadata !DIExpression()), !dbg !908
  %347 = getelementptr inbounds i8, ptr %341, i64 2, !dbg !1136
  tail call void @llvm.dbg.value(metadata ptr %347, metadata !191, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i16 %346, metadata !199, metadata !DIExpression()), !dbg !908
  call void @llvm.dbg.value(metadata ptr %347, metadata !574, metadata !DIExpression()), !dbg !1137
  tail call void @llvm.dbg.value(metadata ptr %347, metadata !581, metadata !DIExpression()), !dbg !1139
  %348 = load i16, ptr %347, align 1, !dbg !1141, !tbaa !590
  tail call void @llvm.dbg.value(metadata i16 %348, metadata !203, metadata !DIExpression()), !dbg !908
  %349 = getelementptr inbounds i8, ptr %341, i64 4, !dbg !1142
  tail call void @llvm.dbg.value(metadata ptr %349, metadata !191, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i16 %348, metadata !200, metadata !DIExpression()), !dbg !908
  %350 = xor i16 %348, %346, !dbg !1143
  %351 = icmp eq i16 %350, -1, !dbg !1143
  br i1 %351, label %352, label %678, !dbg !1145, !prof !329

352:                                              ; preds = %345
  %353 = zext i16 %346 to i64, !dbg !1146
  %354 = ptrtoint ptr %31 to i64, !dbg !1146
  %355 = sub i64 %11, %354, !dbg !1146
  %356 = icmp slt i64 %355, %353, !dbg !1146
  br i1 %356, label %678, label %357, !dbg !1148, !prof !363

357:                                              ; preds = %352
  %358 = ptrtoint ptr %349 to i64, !dbg !1149
  %359 = sub i64 %10, %358, !dbg !1149
  %360 = icmp slt i64 %359, %353, !dbg !1149
  br i1 %360, label %678, label %361, !dbg !1151, !prof !363

361:                                              ; preds = %357
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %31, ptr nonnull align 1 %349, i64 %353, i1 false), !dbg !1152
  %362 = getelementptr inbounds i8, ptr %349, i64 %353, !dbg !1153
  tail call void @llvm.dbg.value(metadata ptr %362, metadata !191, metadata !DIExpression()), !dbg !908
  %363 = getelementptr inbounds i8, ptr %31, i64 %353, !dbg !1154
  tail call void @llvm.dbg.value(metadata ptr %363, metadata !189, metadata !DIExpression()), !dbg !908
  br label %660, !dbg !1155

364:                                              ; preds = %83, %328
  %365 = phi i32 [ %91, %328 ], [ 32, %83 ], !dbg !1156
  %366 = phi i32 [ %87, %328 ], [ 288, %83 ], !dbg !1156
  %367 = phi i64 [ %330, %328 ], [ %74, %83 ], !dbg !912
  %368 = phi i32 [ %331, %328 ], [ %82, %83 ], !dbg !908
  %369 = phi i64 [ %332, %328 ], [ %81, %83 ], !dbg !908
  %370 = phi ptr [ %333, %328 ], [ %77, %83 ], !dbg !913
  %371 = phi i32 [ %334, %328 ], [ %32, %83 ]
  tail call void @llvm.dbg.value(metadata ptr %370, metadata !191, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %369, metadata !193, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i32 %368, metadata !194, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %367, metadata !195, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i32 %366, metadata !201, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i32 %365, metadata !202, metadata !DIExpression()), !dbg !908
  call void @llvm.dbg.value(metadata ptr %0, metadata !392, metadata !DIExpression()), !dbg !1157
  call void @llvm.dbg.value(metadata i32 %366, metadata !393, metadata !DIExpression()), !dbg !1157
  call void @llvm.dbg.value(metadata i32 %365, metadata !394, metadata !DIExpression()), !dbg !1157
  %372 = zext nneg i32 %366 to i64, !dbg !956
  %373 = getelementptr inbounds i8, ptr %0, i64 %372, !dbg !956
  %374 = tail call fastcc zeroext i1 @build_decode_table(ptr noundef nonnull %16, ptr noundef nonnull %373, i32 noundef %365, ptr noundef nonnull @offset_decode_results, i32 noundef 8, i32 noundef 15, ptr noundef nonnull %17), !dbg !1158
  br i1 %374, label %375, label %678, !dbg !1159, !prof !329

375:                                              ; preds = %364
  call void @llvm.dbg.value(metadata ptr %0, metadata !617, metadata !DIExpression()), !dbg !1160
  call void @llvm.dbg.value(metadata i32 %366, metadata !620, metadata !DIExpression()), !dbg !1160
  call void @llvm.dbg.value(metadata i32 %365, metadata !621, metadata !DIExpression()), !dbg !1160
  %376 = tail call fastcc zeroext i1 @build_decode_table(ptr noundef %0, ptr noundef %0, i32 noundef %366, ptr noundef nonnull @litlen_decode_results, i32 noundef 10, i32 noundef 15, ptr noundef nonnull %17), !dbg !1163
  br i1 %376, label %377, label %678, !dbg !1164, !prof !329

377:                                              ; preds = %375, %659
  %378 = phi i64 [ %653, %659 ], [ %367, %375 ], !dbg !912
  %379 = phi i32 [ %654, %659 ], [ %368, %375 ], !dbg !908
  %380 = phi i64 [ %655, %659 ], [ %369, %375 ], !dbg !908
  %381 = phi ptr [ %656, %659 ], [ %370, %375 ], !dbg !913
  %382 = phi ptr [ %657, %659 ], [ %31, %375 ], !dbg !914
  %383 = phi i32 [ %658, %659 ], [ %371, %375 ], !dbg !908
  tail call void @llvm.dbg.value(metadata ptr %382, metadata !189, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata ptr %381, metadata !191, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %380, metadata !193, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i32 %379, metadata !194, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %378, metadata !195, metadata !DIExpression()), !dbg !908
  %384 = icmp ugt i32 %379, 14, !dbg !1165
  br i1 %384, label %424, label %385, !dbg !1167

385:                                              ; preds = %377
  %386 = ptrtoint ptr %381 to i64, !dbg !1168
  %387 = sub i64 %18, %386, !dbg !1168
  %388 = icmp ugt i64 %387, 7, !dbg !1168
  br i1 %388, label %391, label %389, !dbg !1171, !prof !329

389:                                              ; preds = %385
  %390 = zext nneg i32 %379 to i64, !dbg !1168
  br label %402, !dbg !1168

391:                                              ; preds = %385
  call void @llvm.dbg.value(metadata ptr %381, metadata !330, metadata !DIExpression()), !dbg !1172
  call void @llvm.dbg.value(metadata ptr %381, metadata !338, metadata !DIExpression()), !dbg !1175
  tail call void @llvm.dbg.value(metadata ptr %381, metadata !346, metadata !DIExpression()), !dbg !1177
  %392 = load i64, ptr %381, align 1, !dbg !1179, !tbaa !355
  %393 = zext nneg i32 %379 to i64, !dbg !1180
  %394 = shl i64 %392, %393, !dbg !1180
  %395 = or i64 %394, %380, !dbg !1180
  tail call void @llvm.dbg.value(metadata i64 %395, metadata !193, metadata !DIExpression()), !dbg !908
  %396 = sub nuw nsw i64 64, %393, !dbg !1180
  %397 = lshr i64 %396, 3, !dbg !1180
  %398 = getelementptr inbounds i8, ptr %381, i64 %397, !dbg !1180
  tail call void @llvm.dbg.value(metadata ptr %398, metadata !191, metadata !DIExpression()), !dbg !908
  %399 = trunc i64 %396 to i32, !dbg !1180
  %400 = and i32 %399, 120, !dbg !1180
  %401 = add nuw nsw i32 %400, %379, !dbg !1180
  tail call void @llvm.dbg.value(metadata i32 %401, metadata !194, metadata !DIExpression()), !dbg !908
  br label %424, !dbg !1180

402:                                              ; preds = %389, %416
  %403 = phi i64 [ %390, %389 ], [ %420, %416 ], !dbg !912
  %404 = phi i64 [ %378, %389 ], [ %417, %416 ], !dbg !912
  %405 = phi i64 [ %380, %389 ], [ %418, %416 ], !dbg !908
  %406 = phi ptr [ %381, %389 ], [ %419, %416 ], !dbg !908
  tail call void @llvm.dbg.value(metadata ptr %406, metadata !191, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %405, metadata !193, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %403, metadata !194, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %404, metadata !195, metadata !DIExpression()), !dbg !908
  %407 = icmp eq ptr %406, %8, !dbg !1181
  br i1 %407, label %414, label %408, !dbg !1184, !prof !363

408:                                              ; preds = %402
  %409 = getelementptr inbounds i8, ptr %406, i64 1, !dbg !1181
  tail call void @llvm.dbg.value(metadata ptr %409, metadata !191, metadata !DIExpression()), !dbg !908
  %410 = load i8, ptr %406, align 1, !dbg !1181, !tbaa !364
  %411 = zext i8 %410 to i64, !dbg !1181
  %412 = shl i64 %411, %403, !dbg !1181
  %413 = or i64 %412, %405, !dbg !1181
  tail call void @llvm.dbg.value(metadata i64 %413, metadata !193, metadata !DIExpression()), !dbg !908
  br label %416, !dbg !1181

414:                                              ; preds = %402
  %415 = add i64 %404, 1, !dbg !1181
  tail call void @llvm.dbg.value(metadata i64 %415, metadata !195, metadata !DIExpression()), !dbg !908
  br label %416

416:                                              ; preds = %414, %408
  %417 = phi i64 [ %404, %408 ], [ %415, %414 ], !dbg !908
  %418 = phi i64 [ %413, %408 ], [ %405, %414 ], !dbg !908
  %419 = phi ptr [ %409, %408 ], [ %406, %414 ], !dbg !908
  tail call void @llvm.dbg.value(metadata ptr %419, metadata !191, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %418, metadata !193, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %417, metadata !195, metadata !DIExpression()), !dbg !908
  %420 = add nuw nsw i64 %403, 8, !dbg !1184
  tail call void @llvm.dbg.value(metadata i64 %420, metadata !194, metadata !DIExpression()), !dbg !908
  %421 = icmp ult i64 %403, 49, !dbg !1168
  br i1 %421, label %402, label %422, !dbg !1184, !llvm.loop !1185

422:                                              ; preds = %416
  %423 = trunc i64 %420 to i32, !dbg !1186
  br label %424, !dbg !1186

424:                                              ; preds = %422, %391, %377
  %425 = phi i64 [ %378, %377 ], [ %378, %391 ], [ %417, %422 ], !dbg !912
  %426 = phi i32 [ %379, %377 ], [ %401, %391 ], [ %423, %422 ], !dbg !908
  %427 = phi i64 [ %380, %377 ], [ %395, %391 ], [ %418, %422 ], !dbg !908
  %428 = phi ptr [ %381, %377 ], [ %398, %391 ], [ %419, %422 ], !dbg !908
  tail call void @llvm.dbg.value(metadata ptr %428, metadata !191, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %427, metadata !193, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i32 %426, metadata !194, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %425, metadata !195, metadata !DIExpression()), !dbg !908
  %429 = and i64 %427, 1023, !dbg !1186
  %430 = getelementptr inbounds [1334 x i32], ptr %0, i64 0, i64 %429, !dbg !1187
  %431 = load i32, ptr %430, align 4, !dbg !1187, !tbaa !364
  tail call void @llvm.dbg.value(metadata i32 %431, metadata !216, metadata !DIExpression()), !dbg !1188
  %432 = icmp sgt i32 %431, -1, !dbg !1189
  br i1 %432, label %447, label %433, !dbg !1191

433:                                              ; preds = %424
  %434 = lshr i64 %427, 10, !dbg !1192
  tail call void @llvm.dbg.value(metadata i64 %434, metadata !193, metadata !DIExpression()), !dbg !908
  %435 = add i32 %426, -10, !dbg !1192
  tail call void @llvm.dbg.value(metadata i32 %435, metadata !194, metadata !DIExpression()), !dbg !908
  %436 = lshr i32 %431, 8, !dbg !1194
  %437 = and i32 %436, 65535, !dbg !1195
  %438 = trunc i64 %434 to i32, !dbg !1196
  %439 = and i32 %431, 255, !dbg !1196
  %440 = shl nsw i32 -1, %439, !dbg !1196
  %441 = xor i32 %440, -1, !dbg !1196
  %442 = and i32 %441, %438, !dbg !1196
  %443 = add nuw i32 %442, %437, !dbg !1197
  %444 = zext i32 %443 to i64, !dbg !1198
  %445 = getelementptr inbounds [1334 x i32], ptr %0, i64 0, i64 %444, !dbg !1198
  %446 = load i32, ptr %445, align 4, !dbg !1198, !tbaa !364
  tail call void @llvm.dbg.value(metadata i32 %446, metadata !216, metadata !DIExpression()), !dbg !1188
  br label %447, !dbg !1199

447:                                              ; preds = %433, %424
  %448 = phi i32 [ %435, %433 ], [ %426, %424 ], !dbg !908
  %449 = phi i32 [ %446, %433 ], [ %431, %424 ], !dbg !1188
  %450 = phi i64 [ %434, %433 ], [ %427, %424 ], !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %450, metadata !193, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i32 %449, metadata !216, metadata !DIExpression()), !dbg !1188
  tail call void @llvm.dbg.value(metadata i32 %448, metadata !194, metadata !DIExpression()), !dbg !908
  %451 = and i32 %449, 255, !dbg !1200
  %452 = zext nneg i32 %451 to i64, !dbg !1200
  %453 = lshr i64 %450, %452, !dbg !1200
  tail call void @llvm.dbg.value(metadata i64 %453, metadata !193, metadata !DIExpression()), !dbg !908
  %454 = sub i32 %448, %451, !dbg !1200
  tail call void @llvm.dbg.value(metadata i32 %454, metadata !194, metadata !DIExpression()), !dbg !908
  %455 = and i32 %449, 1073741824, !dbg !1201
  %456 = icmp eq i32 %455, 0, !dbg !1201
  br i1 %456, label %463, label %457, !dbg !1203

457:                                              ; preds = %447
  %458 = icmp eq ptr %382, %7, !dbg !1204
  br i1 %458, label %651, label %459, !dbg !1207, !prof !363

459:                                              ; preds = %457
  %460 = lshr i32 %449, 8, !dbg !1208
  %461 = trunc i32 %460 to i8, !dbg !1209
  %462 = getelementptr inbounds i8, ptr %382, i64 1, !dbg !1210
  tail call void @llvm.dbg.value(metadata ptr %462, metadata !189, metadata !DIExpression()), !dbg !908
  store i8 %461, ptr %382, align 1, !dbg !1211, !tbaa !364
  br label %651, !dbg !1212, !llvm.loop !1213

463:                                              ; preds = %447
  %464 = lshr i32 %449, 8, !dbg !1216
  tail call void @llvm.dbg.value(metadata i32 %464, metadata !216, metadata !DIExpression()), !dbg !1188
  %465 = zext i32 %454 to i64, !dbg !1217
  %466 = icmp ugt i32 %454, 56, !dbg !1217
  br i1 %466, label %505, label %467, !dbg !1219

467:                                              ; preds = %463
  %468 = ptrtoint ptr %428 to i64, !dbg !1220
  %469 = sub i64 %19, %468, !dbg !1220
  %470 = icmp ugt i64 %469, 7, !dbg !1220
  br i1 %470, label %473, label %471, !dbg !1223, !prof !329

471:                                              ; preds = %467
  %472 = zext nneg i32 %454 to i64, !dbg !1220
  br label %483, !dbg !1220

473:                                              ; preds = %467
  call void @llvm.dbg.value(metadata ptr %428, metadata !330, metadata !DIExpression()), !dbg !1224
  call void @llvm.dbg.value(metadata ptr %428, metadata !338, metadata !DIExpression()), !dbg !1227
  tail call void @llvm.dbg.value(metadata ptr %428, metadata !346, metadata !DIExpression()), !dbg !1229
  %474 = load i64, ptr %428, align 1, !dbg !1231, !tbaa !355
  %475 = shl i64 %474, %465, !dbg !1232
  %476 = or i64 %475, %453, !dbg !1232
  tail call void @llvm.dbg.value(metadata i64 %476, metadata !193, metadata !DIExpression()), !dbg !908
  %477 = sub nuw nsw i64 64, %465, !dbg !1232
  %478 = lshr i64 %477, 3, !dbg !1232
  %479 = getelementptr inbounds i8, ptr %428, i64 %478, !dbg !1232
  tail call void @llvm.dbg.value(metadata ptr %479, metadata !191, metadata !DIExpression()), !dbg !908
  %480 = trunc i64 %477 to i32, !dbg !1232
  %481 = and i32 %480, 120, !dbg !1232
  %482 = add nuw nsw i32 %481, %454, !dbg !1232
  tail call void @llvm.dbg.value(metadata i32 %482, metadata !194, metadata !DIExpression()), !dbg !908
  br label %505, !dbg !1232

483:                                              ; preds = %471, %497
  %484 = phi i64 [ %472, %471 ], [ %501, %497 ], !dbg !912
  %485 = phi i64 [ %425, %471 ], [ %498, %497 ], !dbg !912
  %486 = phi i64 [ %453, %471 ], [ %499, %497 ], !dbg !1188
  %487 = phi ptr [ %428, %471 ], [ %500, %497 ], !dbg !908
  tail call void @llvm.dbg.value(metadata ptr %487, metadata !191, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %486, metadata !193, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %484, metadata !194, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %485, metadata !195, metadata !DIExpression()), !dbg !908
  %488 = icmp eq ptr %487, %8, !dbg !1233
  br i1 %488, label %495, label %489, !dbg !1236, !prof !363

489:                                              ; preds = %483
  %490 = getelementptr inbounds i8, ptr %487, i64 1, !dbg !1233
  tail call void @llvm.dbg.value(metadata ptr %490, metadata !191, metadata !DIExpression()), !dbg !908
  %491 = load i8, ptr %487, align 1, !dbg !1233, !tbaa !364
  %492 = zext i8 %491 to i64, !dbg !1233
  %493 = shl i64 %492, %484, !dbg !1233
  %494 = or i64 %493, %486, !dbg !1233
  tail call void @llvm.dbg.value(metadata i64 %494, metadata !193, metadata !DIExpression()), !dbg !908
  br label %497, !dbg !1233

495:                                              ; preds = %483
  %496 = add i64 %485, 1, !dbg !1233
  tail call void @llvm.dbg.value(metadata i64 %496, metadata !195, metadata !DIExpression()), !dbg !908
  br label %497

497:                                              ; preds = %495, %489
  %498 = phi i64 [ %485, %489 ], [ %496, %495 ], !dbg !908
  %499 = phi i64 [ %494, %489 ], [ %486, %495 ], !dbg !1188
  %500 = phi ptr [ %490, %489 ], [ %487, %495 ], !dbg !908
  tail call void @llvm.dbg.value(metadata ptr %500, metadata !191, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %499, metadata !193, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %498, metadata !195, metadata !DIExpression()), !dbg !908
  %501 = add nuw nsw i64 %484, 8, !dbg !1236
  tail call void @llvm.dbg.value(metadata i64 %501, metadata !194, metadata !DIExpression()), !dbg !908
  %502 = icmp ult i64 %484, 49, !dbg !1220
  br i1 %502, label %483, label %503, !dbg !1236, !llvm.loop !1237

503:                                              ; preds = %497
  %504 = trunc i64 %501 to i32, !dbg !1238
  br label %505, !dbg !1238

505:                                              ; preds = %503, %473, %463
  %506 = phi i64 [ %425, %463 ], [ %425, %473 ], [ %498, %503 ], !dbg !912
  %507 = phi i32 [ %454, %463 ], [ %482, %473 ], [ %504, %503 ], !dbg !1188
  %508 = phi i64 [ %453, %463 ], [ %476, %473 ], [ %499, %503 ], !dbg !1188
  %509 = phi ptr [ %428, %463 ], [ %479, %473 ], [ %500, %503 ], !dbg !908
  tail call void @llvm.dbg.value(metadata ptr %509, metadata !191, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %508, metadata !193, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i32 %507, metadata !194, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %506, metadata !195, metadata !DIExpression()), !dbg !908
  %510 = lshr i32 %449, 16, !dbg !1238
  %511 = trunc i64 %508 to i32, !dbg !1239
  %512 = and i32 %464, 255, !dbg !1239
  %513 = shl nsw i32 -1, %512, !dbg !1239
  %514 = xor i32 %513, -1, !dbg !1239
  %515 = and i32 %511, %514, !dbg !1239
  tail call void @llvm.dbg.value(metadata i32 %515, metadata !204, metadata !DIExpression()), !dbg !908
  %516 = zext nneg i32 %512 to i64, !dbg !1239
  %517 = lshr i64 %508, %516, !dbg !1239
  tail call void @llvm.dbg.value(metadata i64 %517, metadata !193, metadata !DIExpression()), !dbg !908
  %518 = sub i32 %507, %512, !dbg !1239
  tail call void @llvm.dbg.value(metadata i32 %518, metadata !194, metadata !DIExpression()), !dbg !908
  %519 = add nuw i32 %515, %510, !dbg !1240
  tail call void @llvm.dbg.value(metadata i32 %519, metadata !220, metadata !DIExpression()), !dbg !1188
  %520 = zext i32 %519 to i64, !dbg !1241
  %521 = add nsw i64 %520, -1, !dbg !1241
  %522 = ptrtoint ptr %382 to i64, !dbg !1241
  %523 = sub i64 %20, %522, !dbg !1241
  %524 = icmp ult i64 %521, %523, !dbg !1241
  br i1 %524, label %529, label %525, !dbg !1243, !prof !329

525:                                              ; preds = %505
  %526 = icmp eq i32 %519, 0, !dbg !1244
  %527 = select i1 %526, i32 25, i32 1, !dbg !1247, !prof !329
  %528 = select i1 %526, i32 %383, i32 3, !dbg !1247, !prof !329
  br label %651, !dbg !1247

529:                                              ; preds = %505
  %530 = and i64 %517, 255, !dbg !1248
  %531 = getelementptr inbounds %struct.deflate_decompressor, ptr %0, i64 0, i32 1, i64 %530, !dbg !1249
  %532 = load i32, ptr %531, align 4, !dbg !1249, !tbaa !302
  tail call void @llvm.dbg.value(metadata i32 %532, metadata !216, metadata !DIExpression()), !dbg !1188
  %533 = icmp sgt i32 %532, -1, !dbg !1250
  br i1 %533, label %548, label %534, !dbg !1252

534:                                              ; preds = %529
  %535 = lshr i64 %517, 8, !dbg !1253
  tail call void @llvm.dbg.value(metadata i64 %535, metadata !193, metadata !DIExpression()), !dbg !908
  %536 = add i32 %518, -8, !dbg !1253
  tail call void @llvm.dbg.value(metadata i32 %536, metadata !194, metadata !DIExpression()), !dbg !908
  %537 = lshr i32 %532, 8, !dbg !1255
  %538 = and i32 %537, 65535, !dbg !1256
  %539 = trunc i64 %535 to i32, !dbg !1257
  %540 = and i32 %532, 255, !dbg !1257
  %541 = shl nsw i32 -1, %540, !dbg !1257
  %542 = xor i32 %541, -1, !dbg !1257
  %543 = and i32 %542, %539, !dbg !1257
  %544 = add nuw i32 %543, %538, !dbg !1258
  %545 = zext i32 %544 to i64, !dbg !1259
  %546 = getelementptr inbounds %struct.deflate_decompressor, ptr %0, i64 0, i32 1, i64 %545, !dbg !1259
  %547 = load i32, ptr %546, align 4, !dbg !1259, !tbaa !302
  tail call void @llvm.dbg.value(metadata i32 %547, metadata !216, metadata !DIExpression()), !dbg !1188
  br label %548, !dbg !1260

548:                                              ; preds = %534, %529
  %549 = phi i32 [ %536, %534 ], [ %518, %529 ], !dbg !1188
  %550 = phi i32 [ %547, %534 ], [ %532, %529 ], !dbg !1188
  %551 = phi i64 [ %535, %534 ], [ %517, %529 ], !dbg !1188
  tail call void @llvm.dbg.value(metadata i64 %551, metadata !193, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i32 %550, metadata !216, metadata !DIExpression()), !dbg !1188
  tail call void @llvm.dbg.value(metadata i32 %549, metadata !194, metadata !DIExpression()), !dbg !908
  %552 = and i32 %550, 255, !dbg !1261
  %553 = zext nneg i32 %552 to i64, !dbg !1261
  %554 = lshr i64 %551, %553, !dbg !1261
  tail call void @llvm.dbg.value(metadata i64 %554, metadata !193, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata !DIArgList(i32 %549, i32 %552), metadata !194, metadata !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_minus, DW_OP_stack_value)), !dbg !908
  %555 = lshr i32 %550, 8, !dbg !1262
  tail call void @llvm.dbg.value(metadata i32 %555, metadata !216, metadata !DIExpression()), !dbg !1188
  %556 = and i32 %555, 65535, !dbg !1263
  %557 = trunc i64 %554 to i32, !dbg !1264
  %558 = lshr i32 %550, 24, !dbg !1264
  %559 = shl nsw i32 -1, %558, !dbg !1264
  %560 = xor i32 %559, -1, !dbg !1264
  %561 = and i32 %557, %560, !dbg !1264
  tail call void @llvm.dbg.value(metadata i32 %561, metadata !204, metadata !DIExpression()), !dbg !908
  %562 = zext nneg i32 %558 to i64, !dbg !1264
  %563 = lshr i64 %554, %562, !dbg !1264
  tail call void @llvm.dbg.value(metadata i64 %563, metadata !193, metadata !DIExpression()), !dbg !908
  %564 = add nuw nsw i32 %558, %552, !dbg !1264
  %565 = sub i32 %549, %564, !dbg !1264
  tail call void @llvm.dbg.value(metadata i32 %565, metadata !194, metadata !DIExpression()), !dbg !908
  %566 = add nuw i32 %561, %556, !dbg !1265
  tail call void @llvm.dbg.value(metadata i32 %566, metadata !221, metadata !DIExpression()), !dbg !1188
  %567 = zext i32 %566 to i64, !dbg !1266
  %568 = sub i64 %522, %21, !dbg !1266
  %569 = icmp slt i64 %568, %567, !dbg !1266
  br i1 %569, label %651, label %570, !dbg !1268, !prof !363

570:                                              ; preds = %548
  %571 = icmp ugt i32 %519, 24, !dbg !1269
  %572 = icmp ult i32 %566, 8
  %573 = or i1 %571, %572, !dbg !1270
  %574 = add nuw nsw i64 %520, 24
  %575 = icmp ugt i64 %574, %523
  %576 = select i1 %573, i1 true, i1 %575, !dbg !1270
  %577 = sub nsw i64 0, %567, !dbg !1271
  %578 = getelementptr i8, ptr %382, i64 %577, !dbg !1271
  br i1 %576, label %587, label %579, !dbg !1270

579:                                              ; preds = %570
  call void @llvm.dbg.value(metadata ptr %578, metadata !734, metadata !DIExpression()), !dbg !1272
  call void @llvm.dbg.value(metadata ptr %382, metadata !739, metadata !DIExpression()), !dbg !1272
  tail call void @llvm.dbg.value(metadata ptr %578, metadata !743, metadata !DIExpression()), !dbg !1275
  %580 = load i64, ptr %578, align 1, !dbg !1277, !tbaa !751
  tail call void @llvm.dbg.value(metadata i64 %580, metadata !753, metadata !DIExpression()), !dbg !1278
  tail call void @llvm.dbg.value(metadata ptr %382, metadata !758, metadata !DIExpression()), !dbg !1278
  store i64 %580, ptr %382, align 1, !dbg !1280, !tbaa !751
  %581 = getelementptr inbounds i8, ptr %578, i64 8, !dbg !1281
  %582 = getelementptr inbounds i8, ptr %382, i64 8, !dbg !1282
  call void @llvm.dbg.value(metadata ptr %581, metadata !734, metadata !DIExpression()), !dbg !1283
  call void @llvm.dbg.value(metadata ptr %582, metadata !739, metadata !DIExpression()), !dbg !1283
  tail call void @llvm.dbg.value(metadata ptr %581, metadata !743, metadata !DIExpression()), !dbg !1285
  %583 = load i64, ptr %581, align 1, !dbg !1287, !tbaa !751
  tail call void @llvm.dbg.value(metadata i64 %583, metadata !753, metadata !DIExpression()), !dbg !1288
  tail call void @llvm.dbg.value(metadata ptr %582, metadata !758, metadata !DIExpression()), !dbg !1288
  store i64 %583, ptr %582, align 1, !dbg !1290, !tbaa !751
  %584 = getelementptr inbounds i8, ptr %578, i64 16, !dbg !1291
  %585 = getelementptr inbounds i8, ptr %382, i64 16, !dbg !1292
  call void @llvm.dbg.value(metadata ptr %584, metadata !734, metadata !DIExpression()), !dbg !1293
  call void @llvm.dbg.value(metadata ptr %585, metadata !739, metadata !DIExpression()), !dbg !1293
  tail call void @llvm.dbg.value(metadata ptr %584, metadata !743, metadata !DIExpression()), !dbg !1295
  %586 = load i64, ptr %584, align 1, !dbg !1297, !tbaa !751
  tail call void @llvm.dbg.value(metadata i64 %586, metadata !753, metadata !DIExpression()), !dbg !1298
  tail call void @llvm.dbg.value(metadata ptr %585, metadata !758, metadata !DIExpression()), !dbg !1298
  store i64 %586, ptr %585, align 1, !dbg !1300, !tbaa !751
  br label %649, !dbg !1301

587:                                              ; preds = %570
  tail call void @llvm.dbg.value(metadata ptr %578, metadata !222, metadata !DIExpression()), !dbg !1302
  tail call void @llvm.dbg.value(metadata ptr %382, metadata !225, metadata !DIExpression()), !dbg !1302
  %588 = getelementptr inbounds i8, ptr %382, i64 %520, !dbg !1303
  tail call void @llvm.dbg.value(metadata ptr %588, metadata !226, metadata !DIExpression()), !dbg !1302
  %589 = ptrtoint ptr %588 to i64, !dbg !1304
  %590 = sub i64 %20, %589, !dbg !1304
  %591 = icmp ugt i64 %590, 6, !dbg !1304
  br i1 %591, label %592, label %635, !dbg !1305, !prof !329

592:                                              ; preds = %587
  br i1 %572, label %605, label %593, !dbg !1306

593:                                              ; preds = %592
  call void @llvm.dbg.value(metadata ptr %578, metadata !734, metadata !DIExpression()), !dbg !1307
  call void @llvm.dbg.value(metadata ptr %382, metadata !739, metadata !DIExpression()), !dbg !1307
  tail call void @llvm.dbg.value(metadata ptr %578, metadata !743, metadata !DIExpression()), !dbg !1310
  %594 = load i64, ptr %578, align 1, !dbg !1312, !tbaa !751
  tail call void @llvm.dbg.value(metadata i64 %594, metadata !753, metadata !DIExpression()), !dbg !1313
  tail call void @llvm.dbg.value(metadata ptr %382, metadata !758, metadata !DIExpression()), !dbg !1313
  store i64 %594, ptr %382, align 1, !dbg !1315, !tbaa !751
  tail call void @llvm.dbg.value(metadata ptr %578, metadata !222, metadata !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value)), !dbg !1302
  tail call void @llvm.dbg.value(metadata ptr %382, metadata !225, metadata !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value)), !dbg !1302
  %595 = icmp ugt i32 %519, 8, !dbg !1316
  br i1 %595, label %596, label %649, !dbg !1318

596:                                              ; preds = %593
  %597 = getelementptr i8, ptr %382, i64 8, !dbg !1319
  tail call void @llvm.dbg.value(metadata ptr %597, metadata !225, metadata !DIExpression()), !dbg !1302
  br label %598, !dbg !1320

598:                                              ; preds = %596, %598
  %599 = phi ptr [ %601, %598 ], [ %578, %596 ]
  %600 = phi ptr [ %603, %598 ], [ %597, %596 ], !dbg !1322
  %601 = getelementptr inbounds i8, ptr %599, i64 8, !dbg !1322
  tail call void @llvm.dbg.value(metadata ptr %600, metadata !225, metadata !DIExpression()), !dbg !1302
  tail call void @llvm.dbg.value(metadata ptr %601, metadata !222, metadata !DIExpression()), !dbg !1302
  call void @llvm.dbg.value(metadata ptr %601, metadata !734, metadata !DIExpression()), !dbg !1323
  call void @llvm.dbg.value(metadata ptr %600, metadata !739, metadata !DIExpression()), !dbg !1323
  tail call void @llvm.dbg.value(metadata ptr %601, metadata !743, metadata !DIExpression()), !dbg !1326
  %602 = load i64, ptr %601, align 1, !dbg !1328, !tbaa !751
  tail call void @llvm.dbg.value(metadata i64 %602, metadata !753, metadata !DIExpression()), !dbg !1329
  tail call void @llvm.dbg.value(metadata ptr %600, metadata !758, metadata !DIExpression()), !dbg !1329
  store i64 %602, ptr %600, align 1, !dbg !1331, !tbaa !751
  tail call void @llvm.dbg.value(metadata ptr %601, metadata !222, metadata !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value)), !dbg !1302
  %603 = getelementptr inbounds i8, ptr %600, i64 8, !dbg !1332
  tail call void @llvm.dbg.value(metadata ptr %603, metadata !225, metadata !DIExpression()), !dbg !1302
  %604 = icmp ult ptr %603, %588, !dbg !1333
  br i1 %604, label %598, label %649, !dbg !1334, !llvm.loop !1335

605:                                              ; preds = %592
  %606 = icmp eq i32 %566, 1, !dbg !1337
  br i1 %606, label %607, label %621, !dbg !1338

607:                                              ; preds = %605
  %608 = getelementptr inbounds i8, ptr %382, i64 -1, !dbg !1339
  %609 = load i8, ptr %608, align 1, !dbg !1340, !tbaa !364
  tail call void @llvm.dbg.value(metadata i8 %609, metadata !822, metadata !DIExpression()), !dbg !1341
  %610 = zext i8 %609 to i64, !dbg !1343
  tail call void @llvm.dbg.value(metadata i64 %610, metadata !827, metadata !DIExpression()), !dbg !1341
  %611 = shl nuw nsw i64 %610, 8, !dbg !1344
  %612 = or disjoint i64 %611, %610, !dbg !1345
  tail call void @llvm.dbg.value(metadata i64 %612, metadata !827, metadata !DIExpression()), !dbg !1341
  %613 = shl nuw nsw i64 %612, 16, !dbg !1346
  %614 = or disjoint i64 %613, %612, !dbg !1347
  tail call void @llvm.dbg.value(metadata i64 %614, metadata !827, metadata !DIExpression()), !dbg !1341
  %615 = shl nuw i64 %614, 32, !dbg !1348
  %616 = or disjoint i64 %615, %614, !dbg !1349
  tail call void @llvm.dbg.value(metadata i64 %616, metadata !827, metadata !DIExpression()), !dbg !1341
  tail call void @llvm.dbg.value(metadata i64 %616, metadata !227, metadata !DIExpression()), !dbg !1350
  br label %617, !dbg !1351

617:                                              ; preds = %617, %607
  %618 = phi ptr [ %382, %607 ], [ %619, %617 ], !dbg !1302
  tail call void @llvm.dbg.value(metadata ptr %618, metadata !225, metadata !DIExpression()), !dbg !1302
  tail call void @llvm.dbg.value(metadata ptr poison, metadata !222, metadata !DIExpression()), !dbg !1302
  tail call void @llvm.dbg.value(metadata i64 %616, metadata !753, metadata !DIExpression()), !dbg !1352
  tail call void @llvm.dbg.value(metadata ptr %618, metadata !758, metadata !DIExpression()), !dbg !1352
  store i64 %616, ptr %618, align 1, !dbg !1355, !tbaa !751
  tail call void @llvm.dbg.value(metadata ptr poison, metadata !222, metadata !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value)), !dbg !1302
  %619 = getelementptr inbounds i8, ptr %618, i64 8, !dbg !1356
  tail call void @llvm.dbg.value(metadata ptr %619, metadata !225, metadata !DIExpression()), !dbg !1302
  %620 = icmp ult ptr %619, %588, !dbg !1357
  br i1 %620, label %617, label %649, !dbg !1358, !llvm.loop !1359

621:                                              ; preds = %605
  %622 = getelementptr inbounds i8, ptr %578, i64 1, !dbg !1361
  tail call void @llvm.dbg.value(metadata ptr %622, metadata !222, metadata !DIExpression()), !dbg !1302
  %623 = load i8, ptr %578, align 1, !dbg !1363, !tbaa !364
  %624 = getelementptr inbounds i8, ptr %382, i64 1, !dbg !1364
  tail call void @llvm.dbg.value(metadata ptr %624, metadata !225, metadata !DIExpression()), !dbg !1302
  store i8 %623, ptr %382, align 1, !dbg !1365, !tbaa !364
  %625 = getelementptr i8, ptr %578, i64 2, !dbg !1366
  tail call void @llvm.dbg.value(metadata ptr %625, metadata !222, metadata !DIExpression()), !dbg !1302
  %626 = load i8, ptr %622, align 1, !dbg !1367, !tbaa !364
  %627 = getelementptr i8, ptr %382, i64 2, !dbg !1368
  tail call void @llvm.dbg.value(metadata ptr %627, metadata !225, metadata !DIExpression()), !dbg !1302
  store i8 %626, ptr %624, align 1, !dbg !1369, !tbaa !364
  br label %628, !dbg !1370

628:                                              ; preds = %628, %621
  %629 = phi ptr [ %625, %621 ], [ %631, %628 ], !dbg !1371
  %630 = phi ptr [ %627, %621 ], [ %633, %628 ], !dbg !1371
  tail call void @llvm.dbg.value(metadata ptr %630, metadata !225, metadata !DIExpression()), !dbg !1302
  tail call void @llvm.dbg.value(metadata ptr %629, metadata !222, metadata !DIExpression()), !dbg !1302
  %631 = getelementptr inbounds i8, ptr %629, i64 1, !dbg !1372
  tail call void @llvm.dbg.value(metadata ptr %631, metadata !222, metadata !DIExpression()), !dbg !1302
  %632 = load i8, ptr %629, align 1, !dbg !1374, !tbaa !364
  %633 = getelementptr inbounds i8, ptr %630, i64 1, !dbg !1375
  tail call void @llvm.dbg.value(metadata ptr %633, metadata !225, metadata !DIExpression()), !dbg !1302
  store i8 %632, ptr %630, align 1, !dbg !1376, !tbaa !364
  %634 = icmp ult ptr %633, %588, !dbg !1377
  br i1 %634, label %628, label %649, !dbg !1378, !llvm.loop !1379

635:                                              ; preds = %587
  %636 = getelementptr inbounds i8, ptr %578, i64 1, !dbg !1381
  tail call void @llvm.dbg.value(metadata ptr %636, metadata !222, metadata !DIExpression()), !dbg !1302
  %637 = load i8, ptr %578, align 1, !dbg !1383, !tbaa !364
  %638 = getelementptr inbounds i8, ptr %382, i64 1, !dbg !1384
  tail call void @llvm.dbg.value(metadata ptr %638, metadata !225, metadata !DIExpression()), !dbg !1302
  store i8 %637, ptr %382, align 1, !dbg !1385, !tbaa !364
  %639 = getelementptr i8, ptr %578, i64 2, !dbg !1386
  tail call void @llvm.dbg.value(metadata ptr %639, metadata !222, metadata !DIExpression()), !dbg !1302
  %640 = load i8, ptr %636, align 1, !dbg !1387, !tbaa !364
  %641 = getelementptr i8, ptr %382, i64 2, !dbg !1388
  tail call void @llvm.dbg.value(metadata ptr %641, metadata !225, metadata !DIExpression()), !dbg !1302
  store i8 %640, ptr %638, align 1, !dbg !1389, !tbaa !364
  br label %642, !dbg !1390

642:                                              ; preds = %642, %635
  %643 = phi ptr [ %639, %635 ], [ %645, %642 ], !dbg !1391
  %644 = phi ptr [ %641, %635 ], [ %647, %642 ], !dbg !1391
  tail call void @llvm.dbg.value(metadata ptr %644, metadata !225, metadata !DIExpression()), !dbg !1302
  tail call void @llvm.dbg.value(metadata ptr %643, metadata !222, metadata !DIExpression()), !dbg !1302
  %645 = getelementptr inbounds i8, ptr %643, i64 1, !dbg !1392
  tail call void @llvm.dbg.value(metadata ptr %645, metadata !222, metadata !DIExpression()), !dbg !1302
  %646 = load i8, ptr %643, align 1, !dbg !1394, !tbaa !364
  %647 = getelementptr inbounds i8, ptr %644, i64 1, !dbg !1395
  tail call void @llvm.dbg.value(metadata ptr %647, metadata !225, metadata !DIExpression()), !dbg !1302
  store i8 %646, ptr %644, align 1, !dbg !1396, !tbaa !364
  %648 = icmp ult ptr %647, %588, !dbg !1397
  br i1 %648, label %642, label %649, !dbg !1398, !llvm.loop !1399

649:                                              ; preds = %642, %598, %628, %617, %593, %579
  %650 = getelementptr inbounds i8, ptr %382, i64 %520, !dbg !1401
  tail call void @llvm.dbg.value(metadata ptr %650, metadata !189, metadata !DIExpression()), !dbg !908
  br label %651, !dbg !1402

651:                                              ; preds = %548, %525, %457, %649, %459
  %652 = phi i32 [ 42, %459 ], [ 0, %649 ], [ 1, %457 ], [ %527, %525 ], [ 1, %548 ]
  %653 = phi i64 [ %425, %459 ], [ %506, %649 ], [ %425, %457 ], [ %506, %525 ], [ %506, %548 ], !dbg !912
  %654 = phi i32 [ %454, %459 ], [ %565, %649 ], [ %454, %457 ], [ %518, %525 ], [ %565, %548 ], !dbg !1188
  %655 = phi i64 [ %453, %459 ], [ %563, %649 ], [ %453, %457 ], [ %517, %525 ], [ %563, %548 ], !dbg !1188
  %656 = phi ptr [ %428, %459 ], [ %509, %649 ], [ %428, %457 ], [ %509, %525 ], [ %509, %548 ], !dbg !913
  %657 = phi ptr [ %462, %459 ], [ %650, %649 ], [ %382, %457 ], [ %382, %525 ], [ %382, %548 ], !dbg !908
  %658 = phi i32 [ %383, %459 ], [ %383, %649 ], [ 3, %457 ], [ %528, %525 ], [ 1, %548 ], !dbg !908
  tail call void @llvm.dbg.value(metadata ptr %657, metadata !189, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata ptr %656, metadata !191, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %655, metadata !193, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i32 %654, metadata !194, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %653, metadata !195, metadata !DIExpression()), !dbg !908
  switch i32 %652, label %678 [
    i32 0, label %659
    i32 42, label %659
    i32 25, label %660
  ]

659:                                              ; preds = %651, %651
  br label %377, !dbg !908, !llvm.loop !1213

660:                                              ; preds = %651, %361
  %661 = phi i64 [ %74, %361 ], [ %653, %651 ], !dbg !912
  %662 = phi i32 [ 0, %361 ], [ %654, %651 ], !dbg !908
  %663 = phi i64 [ 0, %361 ], [ %655, %651 ], !dbg !908
  %664 = phi ptr [ %362, %361 ], [ %656, %651 ], !dbg !908
  %665 = phi ptr [ %363, %361 ], [ %657, %651 ], !dbg !908
  %666 = phi i32 [ %32, %361 ], [ %658, %651 ]
  tail call void @llvm.dbg.value(metadata ptr %665, metadata !189, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata ptr %664, metadata !191, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %663, metadata !193, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i32 %662, metadata !194, metadata !DIExpression()), !dbg !908
  tail call void @llvm.dbg.value(metadata i64 %661, metadata !195, metadata !DIExpression()), !dbg !908
  call void @llvm.dbg.label(metadata !233), !dbg !1403
  %667 = and i64 %76, 1, !dbg !1404
  %668 = icmp eq i64 %667, 0, !dbg !1404
  br i1 %668, label %26, label %669, !dbg !1406

669:                                              ; preds = %660
  %670 = icmp eq ptr %5, null, !dbg !1407
  br i1 %670, label %675, label %671, !dbg !1409

671:                                              ; preds = %669
  %672 = ptrtoint ptr %665 to i64, !dbg !1410
  %673 = ptrtoint ptr %3 to i64, !dbg !1410
  %674 = sub i64 %672, %673, !dbg !1410
  store i64 %674, ptr %5, align 8, !dbg !1412, !tbaa !900
  br label %677, !dbg !1413

675:                                              ; preds = %669
  %676 = icmp eq ptr %665, %7, !dbg !1414
  br i1 %676, label %677, label %678, !dbg !1417

677:                                              ; preds = %675, %671
  br label %678, !dbg !1418

678:                                              ; preds = %375, %364, %73, %357, %352, %345, %336, %328, %651, %675, %677
  %679 = phi i32 [ 0, %677 ], [ 2, %675 ], [ %658, %651 ], [ %334, %328 ], [ 1, %336 ], [ 1, %345 ], [ 3, %352 ], [ 1, %357 ], [ 1, %73 ], [ 1, %364 ], [ 1, %375 ], !dbg !908
  ret i32 %679, !dbg !1419
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.label(metadata) #7

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #8

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #9

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define internal fastcc zeroext i1 @build_decode_table(ptr nocapture noundef writeonly %0, ptr nocapture noundef readonly %1, i32 noundef %2, ptr nocapture noundef readonly %3, i32 noundef %4, i32 noundef %5, ptr nocapture noundef %6) unnamed_addr #10 !dbg !1420 {
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !1430, metadata !DIExpression()), !dbg !1466
  tail call void @llvm.dbg.value(metadata ptr %1, metadata !1431, metadata !DIExpression()), !dbg !1466
  tail call void @llvm.dbg.value(metadata i32 %2, metadata !1432, metadata !DIExpression()), !dbg !1466
  tail call void @llvm.dbg.value(metadata ptr %3, metadata !1433, metadata !DIExpression()), !dbg !1466
  tail call void @llvm.dbg.value(metadata i32 %4, metadata !1434, metadata !DIExpression()), !dbg !1466
  tail call void @llvm.dbg.value(metadata i32 %5, metadata !1435, metadata !DIExpression()), !dbg !1466
  tail call void @llvm.dbg.value(metadata ptr %6, metadata !1436, metadata !DIExpression()), !dbg !1466
  tail call void @llvm.dbg.value(metadata ptr %6, metadata !1437, metadata !DIExpression()), !dbg !1466
  tail call void @llvm.dbg.value(metadata ptr %16, metadata !1439, metadata !DIExpression()), !dbg !1466
  tail call void @llvm.dbg.value(metadata ptr %17, metadata !1440, metadata !DIExpression()), !dbg !1466
  tail call void @llvm.dbg.value(metadata i32 0, metadata !1446, metadata !DIExpression()), !dbg !1466
  tail call void @llvm.dbg.value(metadata i32 -1, metadata !1447, metadata !DIExpression()), !dbg !1466
  tail call void @llvm.dbg.value(metadata i32 0, metadata !1448, metadata !DIExpression()), !dbg !1466
  tail call void @llvm.dbg.value(metadata i32 %4, metadata !1449, metadata !DIExpression()), !dbg !1466
  tail call void @llvm.dbg.value(metadata i32 0, metadata !1450, metadata !DIExpression()), !dbg !1466
  %8 = shl nuw nsw i32 1, %4, !dbg !1467
  tail call void @llvm.dbg.value(metadata i32 %18, metadata !1451, metadata !DIExpression()), !dbg !1466
  tail call void @llvm.dbg.value(metadata i32 0, metadata !1441, metadata !DIExpression()), !dbg !1466
  %9 = zext i32 %5 to i64, !dbg !1468
  %10 = shl nuw nsw i64 %9, 1, !dbg !1468
  %11 = add nuw nsw i64 %10, 2, !dbg !1468
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 2 dereferenceable(1) %6, i8 0, i64 %11, i1 false), !dbg !1470, !tbaa !1472
  %12 = add i32 %5, 1, !dbg !1473
  %13 = shl nuw nsw i32 %12, 1, !dbg !1474
  %14 = zext nneg i32 %13 to i64, !dbg !1475
  %15 = zext i32 %12 to i64, !dbg !1476
  tail call void @llvm.dbg.value(metadata i64 poison, metadata !1441, metadata !DIExpression()), !dbg !1466
  %16 = getelementptr i16, ptr %6, i64 %15, !dbg !1476
  %17 = getelementptr inbounds i16, ptr %6, i64 %14, !dbg !1475
  %18 = add nsw i32 %8, -1, !dbg !1477
  tail call void @llvm.dbg.value(metadata i32 0, metadata !1442, metadata !DIExpression()), !dbg !1466
  %19 = icmp eq i32 %2, 0, !dbg !1478
  br i1 %19, label %22, label %20, !dbg !1481

20:                                               ; preds = %7
  %21 = zext i32 %2 to i64, !dbg !1478
  br label %27, !dbg !1481

22:                                               ; preds = %27, %7
  tail call void @llvm.dbg.value(metadata i32 1, metadata !1441, metadata !DIExpression()), !dbg !1466
  tail call void @llvm.dbg.value(metadata i32 1, metadata !1443, metadata !DIExpression()), !dbg !1466
  %23 = icmp eq i32 %5, 0, !dbg !1482
  br i1 %23, label %49, label %24, !dbg !1485

24:                                               ; preds = %22
  %25 = add i32 %5, 1, !dbg !1485
  %26 = zext i32 %25 to i64, !dbg !1482
  br label %40, !dbg !1485

27:                                               ; preds = %20, %27
  %28 = phi i64 [ 0, %20 ], [ %35, %27 ]
  tail call void @llvm.dbg.value(metadata i64 %28, metadata !1442, metadata !DIExpression()), !dbg !1466
  %29 = getelementptr inbounds i8, ptr %1, i64 %28, !dbg !1486
  %30 = load i8, ptr %29, align 1, !dbg !1486, !tbaa !364
  %31 = zext i8 %30 to i64, !dbg !1487
  %32 = getelementptr inbounds i16, ptr %6, i64 %31, !dbg !1487
  %33 = load i16, ptr %32, align 2, !dbg !1488, !tbaa !1472
  %34 = add i16 %33, 1, !dbg !1488
  store i16 %34, ptr %32, align 2, !dbg !1488, !tbaa !1472
  %35 = add nuw nsw i64 %28, 1, !dbg !1489
  tail call void @llvm.dbg.value(metadata i64 %35, metadata !1442, metadata !DIExpression()), !dbg !1466
  %36 = icmp eq i64 %35, %21, !dbg !1478
  br i1 %36, label %22, label %27, !dbg !1481, !llvm.loop !1490

37:                                               ; preds = %40
  %38 = add nuw nsw i64 %41, 1, !dbg !1492
  tail call void @llvm.dbg.value(metadata i64 %38, metadata !1441, metadata !DIExpression()), !dbg !1466
  tail call void @llvm.dbg.value(metadata i64 %38, metadata !1441, metadata !DIExpression()), !dbg !1466
  tail call void @llvm.dbg.value(metadata i32 %47, metadata !1443, metadata !DIExpression()), !dbg !1466
  %39 = icmp eq i64 %38, %26, !dbg !1482
  br i1 %39, label %49, label %40, !dbg !1485, !llvm.loop !1493

40:                                               ; preds = %24, %37
  %41 = phi i64 [ 1, %24 ], [ %38, %37 ]
  %42 = phi i32 [ 1, %24 ], [ %47, %37 ]
  tail call void @llvm.dbg.value(metadata i64 %41, metadata !1441, metadata !DIExpression()), !dbg !1466
  tail call void @llvm.dbg.value(metadata i32 %42, metadata !1443, metadata !DIExpression()), !dbg !1466
  %43 = shl i32 %42, 1, !dbg !1495
  tail call void @llvm.dbg.value(metadata i32 %43, metadata !1443, metadata !DIExpression()), !dbg !1466
  %44 = getelementptr inbounds i16, ptr %6, i64 %41, !dbg !1497
  %45 = load i16, ptr %44, align 2, !dbg !1497, !tbaa !1472
  %46 = zext i16 %45 to i32, !dbg !1497
  %47 = sub nsw i32 %43, %46, !dbg !1498
  tail call void @llvm.dbg.value(metadata i32 %47, metadata !1443, metadata !DIExpression()), !dbg !1466
  %48 = icmp slt i32 %47, 0, !dbg !1499
  tail call void @llvm.dbg.value(metadata i64 %41, metadata !1441, metadata !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value)), !dbg !1466
  br i1 %48, label %213, label %37, !dbg !1501, !prof !363

49:                                               ; preds = %37, %22
  %50 = phi i32 [ 1, %22 ], [ %47, %37 ], !dbg !1466
  %51 = icmp eq i32 %50, 0, !dbg !1502
  br i1 %51, label %73, label %52, !dbg !1503, !prof !329

52:                                               ; preds = %49
  %53 = load i32, ptr %3, align 4, !dbg !1504, !tbaa !302
  tail call void @llvm.dbg.value(metadata i32 %53, metadata !1505, metadata !DIExpression()), !dbg !1511
  tail call void @llvm.dbg.value(metadata i32 1, metadata !1510, metadata !DIExpression()), !dbg !1511
  %54 = shl i32 %53, 8, !dbg !1513
  %55 = or disjoint i32 %54, 1, !dbg !1514
  tail call void @llvm.dbg.value(metadata i32 %55, metadata !1452, metadata !DIExpression()), !dbg !1515
  tail call void @llvm.dbg.value(metadata i32 0, metadata !1455, metadata !DIExpression()), !dbg !1516
  %56 = zext nneg i32 %8 to i64, !dbg !1517
  br label %60, !dbg !1519

57:                                               ; preds = %60
  %58 = shl nuw nsw i32 1, %5, !dbg !1520
  %59 = icmp eq i32 %50, %58, !dbg !1522
  br i1 %59, label %213, label %65, !dbg !1523

60:                                               ; preds = %52, %60
  %61 = phi i64 [ 0, %52 ], [ %63, %60 ]
  tail call void @llvm.dbg.value(metadata i64 %61, metadata !1455, metadata !DIExpression()), !dbg !1516
  %62 = getelementptr inbounds i32, ptr %0, i64 %61, !dbg !1524
  store i32 %55, ptr %62, align 4, !dbg !1525, !tbaa !302
  %63 = add nuw nsw i64 %61, 1, !dbg !1526
  tail call void @llvm.dbg.value(metadata i64 %63, metadata !1455, metadata !DIExpression()), !dbg !1516
  %64 = icmp eq i64 %63, %56, !dbg !1517
  br i1 %64, label %57, label %60, !dbg !1519, !llvm.loop !1527

65:                                               ; preds = %57
  %66 = add nsw i32 %5, -1, !dbg !1529
  %67 = shl nuw nsw i32 1, %66, !dbg !1531
  %68 = icmp eq i32 %50, %67, !dbg !1532
  br i1 %68, label %69, label %213, !dbg !1533

69:                                               ; preds = %65
  %70 = getelementptr inbounds i16, ptr %6, i64 1, !dbg !1534
  %71 = load i16, ptr %70, align 2, !dbg !1534, !tbaa !1472
  %72 = icmp eq i16 %71, 1, !dbg !1535
  br i1 %72, label %73, label %213

73:                                               ; preds = %69, %49
  %74 = phi i1 [ %59, %69 ], [ undef, %49 ]
  store i16 0, ptr %16, align 2, !dbg !1536, !tbaa !1472
  tail call void @llvm.dbg.value(metadata i32 0, metadata !1441, metadata !DIExpression()), !dbg !1466
  %75 = icmp eq i32 %5, 0, !dbg !1537
  br i1 %75, label %79, label %76, !dbg !1540

76:                                               ; preds = %73
  %77 = zext i32 %5 to i64, !dbg !1537
  %78 = load i16, ptr %16, align 2
  br label %83, !dbg !1540

79:                                               ; preds = %83, %73
  tail call void @llvm.dbg.value(metadata i32 0, metadata !1442, metadata !DIExpression()), !dbg !1466
  %80 = icmp eq i32 %2, 0, !dbg !1541
  br i1 %80, label %105, label %81, !dbg !1544

81:                                               ; preds = %79
  %82 = zext i32 %2 to i64, !dbg !1541
  br label %92, !dbg !1544

83:                                               ; preds = %76, %83
  %84 = phi i16 [ %78, %76 ], [ %88, %83 ]
  %85 = phi i64 [ 0, %76 ], [ %89, %83 ]
  tail call void @llvm.dbg.value(metadata i64 %85, metadata !1441, metadata !DIExpression()), !dbg !1466
  %86 = getelementptr inbounds i16, ptr %6, i64 %85, !dbg !1545
  %87 = load i16, ptr %86, align 2, !dbg !1545, !tbaa !1472
  %88 = add i16 %87, %84, !dbg !1546
  %89 = add nuw nsw i64 %85, 1, !dbg !1547
  %90 = getelementptr inbounds i16, ptr %16, i64 %89, !dbg !1548
  store i16 %88, ptr %90, align 2, !dbg !1549, !tbaa !1472
  tail call void @llvm.dbg.value(metadata i64 %89, metadata !1441, metadata !DIExpression()), !dbg !1466
  %91 = icmp eq i64 %89, %77, !dbg !1537
  br i1 %91, label %79, label %83, !dbg !1540, !llvm.loop !1550

92:                                               ; preds = %81, %92
  %93 = phi i64 [ 0, %81 ], [ %103, %92 ]
  tail call void @llvm.dbg.value(metadata i64 %93, metadata !1442, metadata !DIExpression()), !dbg !1466
  %94 = trunc i64 %93 to i16, !dbg !1552
  %95 = getelementptr inbounds i8, ptr %1, i64 %93, !dbg !1553
  %96 = load i8, ptr %95, align 1, !dbg !1553, !tbaa !364
  %97 = zext i8 %96 to i64, !dbg !1554
  %98 = getelementptr inbounds i16, ptr %16, i64 %97, !dbg !1554
  %99 = load i16, ptr %98, align 2, !dbg !1555, !tbaa !1472
  %100 = add i16 %99, 1, !dbg !1555
  store i16 %100, ptr %98, align 2, !dbg !1555, !tbaa !1472
  %101 = zext i16 %99 to i64, !dbg !1556
  %102 = getelementptr inbounds i16, ptr %17, i64 %101, !dbg !1556
  store i16 %94, ptr %102, align 2, !dbg !1557, !tbaa !1472
  %103 = add nuw nsw i64 %93, 1, !dbg !1558
  tail call void @llvm.dbg.value(metadata i64 %103, metadata !1442, metadata !DIExpression()), !dbg !1466
  %104 = icmp eq i64 %103, %82, !dbg !1541
  br i1 %104, label %105, label %92, !dbg !1544, !llvm.loop !1559

105:                                              ; preds = %92, %79
  %106 = load i16, ptr %16, align 2, !dbg !1561, !tbaa !1472
  tail call void @llvm.dbg.value(metadata i32 %115, metadata !1444, metadata !DIExpression()), !dbg !1466
  tail call void @llvm.dbg.value(metadata i32 1, metadata !1445, metadata !DIExpression()), !dbg !1466
  br label %107, !dbg !1562

107:                                              ; preds = %107, %105
  %108 = phi i32 [ 1, %105 ], [ %113, %107 ], !dbg !1466
  tail call void @llvm.dbg.value(metadata i32 %108, metadata !1445, metadata !DIExpression()), !dbg !1466
  %109 = zext i32 %108 to i64, !dbg !1563
  %110 = getelementptr inbounds i16, ptr %6, i64 %109, !dbg !1563
  %111 = load i16, ptr %110, align 2, !dbg !1563, !tbaa !1472
  %112 = icmp eq i16 %111, 0, !dbg !1564
  %113 = add i32 %108, 1, !dbg !1565
  tail call void @llvm.dbg.value(metadata i32 %113, metadata !1445, metadata !DIExpression()), !dbg !1466
  br i1 %112, label %107, label %114, !dbg !1562, !llvm.loop !1566

114:                                              ; preds = %107
  %115 = zext i16 %106 to i32, !dbg !1561
  br label %116, !dbg !1567

116:                                              ; preds = %114, %210
  %117 = phi i32 [ %195, %210 ], [ 0, %114 ], !dbg !1466
  %118 = phi i32 [ %163, %210 ], [ -1, %114 ], !dbg !1466
  %119 = phi i32 [ %164, %210 ], [ 0, %114 ], !dbg !1466
  %120 = phi i32 [ %165, %210 ], [ %4, %114 ], !dbg !1466
  %121 = phi i32 [ %166, %210 ], [ 0, %114 ], !dbg !1466
  %122 = phi i32 [ %211, %210 ], [ %108, %114 ], !dbg !1568
  %123 = phi i32 [ %196, %210 ], [ %115, %114 ], !dbg !1466
  %124 = phi i1 [ %212, %210 ], [ %74, %114 ], !dbg !1466
  tail call void @llvm.dbg.value(metadata i32 %123, metadata !1444, metadata !DIExpression()), !dbg !1466
  tail call void @llvm.dbg.value(metadata i32 %122, metadata !1445, metadata !DIExpression()), !dbg !1466
  tail call void @llvm.dbg.value(metadata i32 %121, metadata !1450, metadata !DIExpression()), !dbg !1466
  tail call void @llvm.dbg.value(metadata i32 %120, metadata !1449, metadata !DIExpression()), !dbg !1466
  tail call void @llvm.dbg.value(metadata i32 %119, metadata !1448, metadata !DIExpression()), !dbg !1466
  tail call void @llvm.dbg.value(metadata i32 %118, metadata !1447, metadata !DIExpression()), !dbg !1466
  tail call void @llvm.dbg.value(metadata i32 %117, metadata !1446, metadata !DIExpression()), !dbg !1466
  %125 = zext i32 %123 to i64, !dbg !1569
  %126 = getelementptr inbounds i16, ptr %17, i64 %125, !dbg !1569
  %127 = load i16, ptr %126, align 2, !dbg !1569, !tbaa !1472
  tail call void @llvm.dbg.value(metadata i16 %127, metadata !1457, metadata !DIExpression(DW_OP_LLVM_convert, 16, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !1570
  %128 = icmp ugt i32 %122, %4, !dbg !1571
  br i1 %128, label %129, label %162, !dbg !1573

129:                                              ; preds = %116
  %130 = and i32 %117, %18, !dbg !1574
  %131 = icmp eq i32 %130, %118, !dbg !1575
  br i1 %131, label %162, label %132, !dbg !1576

132:                                              ; preds = %129
  tail call void @llvm.dbg.value(metadata i32 %130, metadata !1447, metadata !DIExpression()), !dbg !1466
  %133 = shl nuw i32 1, %120, !dbg !1577
  %134 = add i32 %133, %119, !dbg !1579
  tail call void @llvm.dbg.value(metadata i32 %134, metadata !1448, metadata !DIExpression()), !dbg !1466
  %135 = sub i32 %122, %4, !dbg !1580
  tail call void @llvm.dbg.value(metadata i32 %135, metadata !1449, metadata !DIExpression()), !dbg !1466
  %136 = shl nuw i32 1, %135, !dbg !1581
  tail call void @llvm.dbg.value(metadata i32 %136, metadata !1443, metadata !DIExpression()), !dbg !1466
  tail call void @llvm.dbg.value(metadata i32 %135, metadata !1449, metadata !DIExpression()), !dbg !1466
  %137 = zext i32 %122 to i64, !dbg !1582
  %138 = getelementptr inbounds i16, ptr %6, i64 %137, !dbg !1582
  %139 = load i16, ptr %138, align 2, !dbg !1582, !tbaa !1472
  %140 = zext i16 %139 to i32, !dbg !1582
  %141 = sub nsw i32 %136, %140, !dbg !1586
  tail call void @llvm.dbg.value(metadata i32 %141, metadata !1443, metadata !DIExpression()), !dbg !1466
  %142 = icmp slt i32 %141, 1, !dbg !1587
  br i1 %142, label %155, label %143, !dbg !1589

143:                                              ; preds = %132, %143
  %144 = phi i32 [ %153, %143 ], [ %141, %132 ]
  %145 = phi i32 [ %146, %143 ], [ %135, %132 ]
  tail call void @llvm.dbg.value(metadata i32 %145, metadata !1449, metadata !DIExpression()), !dbg !1466
  %146 = add i32 %145, 1, !dbg !1590
  tail call void @llvm.dbg.value(metadata i32 %146, metadata !1449, metadata !DIExpression()), !dbg !1466
  %147 = shl nuw i32 %144, 1, !dbg !1591
  tail call void @llvm.dbg.value(metadata i32 %147, metadata !1443, metadata !DIExpression()), !dbg !1466
  %148 = add i32 %146, %4, !dbg !1592
  %149 = zext i32 %148 to i64, !dbg !1582
  %150 = getelementptr inbounds i16, ptr %6, i64 %149, !dbg !1582
  %151 = load i16, ptr %150, align 2, !dbg !1582, !tbaa !1472
  %152 = zext i16 %151 to i32, !dbg !1582
  %153 = sub nsw i32 %147, %152, !dbg !1586
  tail call void @llvm.dbg.value(metadata i32 %153, metadata !1443, metadata !DIExpression()), !dbg !1466
  %154 = icmp slt i32 %153, 1, !dbg !1587
  br i1 %154, label %155, label %143, !dbg !1589, !llvm.loop !1593

155:                                              ; preds = %143, %132
  %156 = phi i32 [ %135, %132 ], [ %146, %143 ], !dbg !1596
  tail call void @llvm.dbg.value(metadata i32 %134, metadata !1505, metadata !DIExpression()), !dbg !1597
  tail call void @llvm.dbg.value(metadata i32 %156, metadata !1510, metadata !DIExpression()), !dbg !1597
  %157 = shl i32 %134, 8, !dbg !1599
  %158 = or i32 %157, %156, !dbg !1600
  %159 = or i32 %158, -2147483648, !dbg !1600
  %160 = zext nneg i32 %130 to i64, !dbg !1601
  %161 = getelementptr inbounds i32, ptr %0, i64 %160, !dbg !1601
  store i32 %159, ptr %161, align 4, !dbg !1602, !tbaa !302
  tail call void @llvm.dbg.value(metadata i32 %4, metadata !1450, metadata !DIExpression()), !dbg !1466
  br label %162, !dbg !1603

162:                                              ; preds = %155, %129, %116
  %163 = phi i32 [ %130, %155 ], [ %118, %129 ], [ %118, %116 ], !dbg !1466
  %164 = phi i32 [ %134, %155 ], [ %119, %129 ], [ %119, %116 ], !dbg !1466
  %165 = phi i32 [ %156, %155 ], [ %120, %129 ], [ %120, %116 ], !dbg !1466
  %166 = phi i32 [ %4, %155 ], [ %121, %129 ], [ %121, %116 ], !dbg !1466
  tail call void @llvm.dbg.value(metadata i32 %166, metadata !1450, metadata !DIExpression()), !dbg !1466
  tail call void @llvm.dbg.value(metadata i32 %165, metadata !1449, metadata !DIExpression()), !dbg !1466
  tail call void @llvm.dbg.value(metadata i32 %164, metadata !1448, metadata !DIExpression()), !dbg !1466
  tail call void @llvm.dbg.value(metadata i32 %163, metadata !1447, metadata !DIExpression()), !dbg !1466
  %167 = zext i16 %127 to i64, !dbg !1604
  %168 = getelementptr inbounds i32, ptr %3, i64 %167, !dbg !1604
  %169 = load i32, ptr %168, align 4, !dbg !1604, !tbaa !302
  %170 = sub i32 %122, %166, !dbg !1605
  tail call void @llvm.dbg.value(metadata i32 %169, metadata !1505, metadata !DIExpression()), !dbg !1606
  tail call void @llvm.dbg.value(metadata i32 %170, metadata !1510, metadata !DIExpression()), !dbg !1606
  %171 = shl i32 %169, 8, !dbg !1608
  %172 = or i32 %171, %170, !dbg !1609
  tail call void @llvm.dbg.value(metadata i32 %172, metadata !1461, metadata !DIExpression()), !dbg !1570
  %173 = lshr i32 %117, %166, !dbg !1610
  %174 = add i32 %173, %164, !dbg !1611
  tail call void @llvm.dbg.value(metadata i32 %174, metadata !1462, metadata !DIExpression()), !dbg !1570
  %175 = shl nuw i32 1, %165, !dbg !1612
  %176 = add i32 %175, %164, !dbg !1613
  tail call void @llvm.dbg.value(metadata i32 %176, metadata !1463, metadata !DIExpression()), !dbg !1570
  %177 = shl nuw i32 1, %170, !dbg !1614
  tail call void @llvm.dbg.value(metadata i32 %177, metadata !1464, metadata !DIExpression()), !dbg !1570
  br label %178, !dbg !1615

178:                                              ; preds = %178, %162
  %179 = phi i32 [ %174, %162 ], [ %182, %178 ], !dbg !1570
  tail call void @llvm.dbg.value(metadata i32 %179, metadata !1462, metadata !DIExpression()), !dbg !1570
  %180 = zext i32 %179 to i64, !dbg !1616
  %181 = getelementptr inbounds i32, ptr %0, i64 %180, !dbg !1616
  store i32 %172, ptr %181, align 4, !dbg !1618, !tbaa !302
  %182 = add i32 %179, %177, !dbg !1619
  tail call void @llvm.dbg.value(metadata i32 %182, metadata !1462, metadata !DIExpression()), !dbg !1570
  %183 = icmp ult i32 %182, %176, !dbg !1620
  br i1 %183, label %178, label %184, !dbg !1621, !llvm.loop !1622

184:                                              ; preds = %178
  %185 = add i32 %122, -1, !dbg !1624
  %186 = shl nuw i32 1, %185, !dbg !1625
  tail call void @llvm.dbg.value(metadata i32 %186, metadata !1465, metadata !DIExpression()), !dbg !1570
  br label %187, !dbg !1626

187:                                              ; preds = %187, %184
  %188 = phi i32 [ %186, %184 ], [ %191, %187 ], !dbg !1570
  tail call void @llvm.dbg.value(metadata i32 %188, metadata !1465, metadata !DIExpression()), !dbg !1570
  %189 = and i32 %188, %117, !dbg !1627
  %190 = icmp eq i32 %189, 0, !dbg !1626
  %191 = lshr i32 %188, 1, !dbg !1628
  tail call void @llvm.dbg.value(metadata i32 %191, metadata !1465, metadata !DIExpression()), !dbg !1570
  br i1 %190, label %192, label %187, !dbg !1626, !llvm.loop !1629

192:                                              ; preds = %187
  %193 = add i32 %188, -1, !dbg !1631
  %194 = and i32 %193, %117, !dbg !1632
  tail call void @llvm.dbg.value(metadata i32 %194, metadata !1446, metadata !DIExpression()), !dbg !1466
  %195 = or i32 %194, %188, !dbg !1633
  tail call void @llvm.dbg.value(metadata i32 %195, metadata !1446, metadata !DIExpression()), !dbg !1466
  %196 = add i32 %123, 1, !dbg !1634
  tail call void @llvm.dbg.value(metadata i32 %196, metadata !1444, metadata !DIExpression()), !dbg !1466
  %197 = icmp eq i32 %196, %2, !dbg !1636
  br i1 %197, label %210, label %198, !dbg !1637

198:                                              ; preds = %192
  %199 = zext i32 %122 to i64, !dbg !1638
  %200 = getelementptr inbounds i16, ptr %6, i64 %199, !dbg !1638
  %201 = load i16, ptr %200, align 2, !dbg !1639, !tbaa !1472
  %202 = add i16 %201, -1, !dbg !1639
  store i16 %202, ptr %200, align 2, !dbg !1639, !tbaa !1472
  br label %203, !dbg !1640

203:                                              ; preds = %203, %198
  %204 = phi i32 [ %122, %198 ], [ %209, %203 ], !dbg !1466
  tail call void @llvm.dbg.value(metadata i32 %204, metadata !1445, metadata !DIExpression()), !dbg !1466
  %205 = zext i32 %204 to i64, !dbg !1641
  %206 = getelementptr inbounds i16, ptr %6, i64 %205, !dbg !1641
  %207 = load i16, ptr %206, align 2, !dbg !1641, !tbaa !1472
  %208 = icmp eq i16 %207, 0, !dbg !1642
  %209 = add i32 %204, 1, !dbg !1643
  tail call void @llvm.dbg.value(metadata i32 %209, metadata !1445, metadata !DIExpression()), !dbg !1466
  br i1 %208, label %203, label %210, !dbg !1640, !llvm.loop !1644

210:                                              ; preds = %203, %192
  %211 = phi i32 [ %122, %192 ], [ %204, %203 ], !dbg !1568
  %212 = phi i1 [ true, %192 ], [ %124, %203 ], !dbg !1466
  tail call void @llvm.dbg.value(metadata i32 %211, metadata !1445, metadata !DIExpression()), !dbg !1466
  br i1 %197, label %213, label %116, !llvm.loop !1645

213:                                              ; preds = %40, %210, %57, %65, %69
  %214 = phi i1 [ %59, %69 ], [ %59, %65 ], [ %59, %57 ], [ %212, %210 ], [ false, %40 ], !dbg !1466
  ret i1 %214, !dbg !1647
}

declare !dbg !1648 void @x86_setup_cpu_features() local_unnamed_addr #11

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.value(metadata, metadata, metadata) #12

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.usub.sat.i64(i64, i64) #12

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
!3 = !DIFile(filename: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-425_l3c9/src/src/deflate_decompress.c", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-425_l3c9/src", checksumkind: CSK_MD5, checksum: "feee93bea688fab890f954fc39b6064f")
!4 = !{!5}
!5 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "decompress_result", file: !6, line: 143, baseType: !7, size: 32, elements: !8)
!6 = !DIFile(filename: "./libdeflate.h", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-425_l3c9/src", checksumkind: CSK_MD5, checksum: "9e495c17aeac584c23043c161e5fae69")
!7 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!8 = !{!9, !10, !11, !12}
!9 = !DIEnumerator(name: "DECOMPRESS_SUCCESS", value: 0)
!10 = !DIEnumerator(name: "DECOMPRESS_BAD_DATA", value: 1)
!11 = !DIEnumerator(name: "DECOMPRESS_SHORT_OUTPUT", value: 2)
!12 = !DIEnumerator(name: "DECOMPRESS_INSUFFICIENT_SPACE", value: 3)
!13 = !{!14, !21, !26, !30, !18, !34, !36, !37, !46, !51, !56, !61}
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "bitbuf_t", file: !15, line: 154, baseType: !16)
!15 = !DIFile(filename: "src/deflate_decompress.c", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-425_l3c9/src", checksumkind: CSK_MD5, checksum: "feee93bea688fab890f954fc39b6064f")
!16 = !DIDerivedType(tag: DW_TAG_typedef, name: "machine_word_t", file: !17, line: 30, baseType: !18)
!17 = !DIFile(filename: "src/util.h", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-425_l3c9/src", checksumkind: CSK_MD5, checksum: "27b94fbb87a8032517c285c3e44a9d8e")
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
!40 = !DIFile(filename: "src/unaligned.h", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-425_l3c9/src", checksumkind: CSK_MD5, checksum: "2d0af80d11c468ef54ca37c71e3038b0")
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
!66 = !DIFile(filename: "src/decompress_impl.h", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-425_l3c9/src", checksumkind: CSK_MD5, checksum: "8da31799877e80231dea6b8bf61d0400")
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
!292 = !DIFile(filename: "src/x86_cpu_features.h", directory: "/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/work/libdeflate-425_l3c9/src", checksumkind: CSK_MD5, checksum: "59eda7ebbb009fe225cdb6342337d181")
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
!330 = !DILocalVariable(name: "p", arg: 1, scope: !331, file: !40, line: 78, type: !34)
!331 = distinct !DISubprogram(name: "get_unaligned_leword", scope: !40, file: !40, line: 78, type: !332, scopeLine: 79, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !334)
!332 = !DISubroutineType(types: !333)
!333 = !{!16, !34}
!334 = !{!330}
!335 = !DILocation(line: 0, scope: !331, inlinedAt: !336)
!336 = distinct !DILocation(line: 37, column: 2, scope: !337)
!337 = distinct !DILexicalBlock(scope: !326, file: !66, line: 37, column: 2)
!338 = !DILocalVariable(name: "p", arg: 1, scope: !339, file: !40, line: 66, type: !34)
!339 = distinct !DISubprogram(name: "get_unaligned_le64", scope: !40, file: !40, line: 66, type: !340, scopeLine: 67, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !342)
!340 = !DISubroutineType(types: !341)
!341 = !{!43, !34}
!342 = !{!338}
!343 = !DILocation(line: 0, scope: !339, inlinedAt: !344)
!344 = distinct !DILocation(line: 84, column: 10, scope: !345, inlinedAt: !336)
!345 = distinct !DILexicalBlock(scope: !331, file: !40, line: 81, column: 6)
!346 = !DILocalVariable(name: "p", arg: 1, scope: !347, file: !40, line: 19, type: !105)
!347 = distinct !DISubprogram(name: "load_u64_unaligned", scope: !40, file: !40, line: 19, type: !348, scopeLine: 19, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !350)
!348 = !DISubroutineType(types: !349)
!349 = !{!43, !105}
!350 = !{!346}
!351 = !DILocation(line: 0, scope: !347, inlinedAt: !352)
!352 = distinct !DILocation(line: 69, column: 10, scope: !353, inlinedAt: !344)
!353 = distinct !DILexicalBlock(scope: !339, file: !40, line: 68, column: 6)
!354 = !DILocation(line: 19, column: 1, scope: !347, inlinedAt: !352)
!355 = !{!356, !357, i64 0}
!356 = !{!"u64unaligned", !357, i64 0}
!357 = !{!"long", !255, i64 0}
!358 = !DILocation(line: 37, column: 2, scope: !337)
!359 = !DILocation(line: 37, column: 2, scope: !360)
!360 = distinct !DILexicalBlock(scope: !361, file: !66, line: 37, column: 2)
!361 = distinct !DILexicalBlock(scope: !326, file: !66, line: 37, column: 2)
!362 = !DILocation(line: 37, column: 2, scope: !361)
!363 = !{!"branch_weights", i32 1, i32 2000}
!364 = !{!255, !255, i64 0}
!365 = distinct !{!365, !325, !325, !366}
!366 = !{!"llvm.loop.unroll.disable"}
!367 = !DILocation(line: 43, column: 15, scope: !65)
!368 = !DILocation(line: 45, column: 6, scope: !65)
!369 = !{!"branch_weights", i32 1, i32 2001, i32 2001, i32 2000}
!370 = !DILocation(line: 202, column: 15, scope: !371)
!371 = distinct !DILexicalBlock(scope: !372, file: !66, line: 201, column: 3)
!372 = distinct !DILexicalBlock(scope: !373, file: !66, line: 201, column: 3)
!373 = distinct !DILexicalBlock(scope: !374, file: !66, line: 191, column: 9)
!374 = distinct !DILexicalBlock(scope: !138, file: !66, line: 168, column: 13)
!375 = !DILocation(line: 204, column: 15, scope: !376)
!376 = distinct !DILexicalBlock(scope: !377, file: !66, line: 203, column: 3)
!377 = distinct !DILexicalBlock(scope: !373, file: !66, line: 203, column: 3)
!378 = !DILocation(line: 206, column: 15, scope: !379)
!379 = distinct !DILexicalBlock(scope: !380, file: !66, line: 205, column: 3)
!380 = distinct !DILexicalBlock(scope: !373, file: !66, line: 205, column: 3)
!381 = !DILocation(line: 208, column: 15, scope: !382)
!382 = distinct !DILexicalBlock(scope: !383, file: !66, line: 207, column: 3)
!383 = distinct !DILexicalBlock(scope: !373, file: !66, line: 207, column: 3)
!384 = !DILocation(line: 211, column: 15, scope: !385)
!385 = distinct !DILexicalBlock(scope: !386, file: !66, line: 210, column: 3)
!386 = distinct !DILexicalBlock(scope: !373, file: !66, line: 210, column: 3)
!387 = !DILocation(line: 748, column: 15, scope: !388, inlinedAt: !395)
!388 = distinct !DISubprogram(name: "build_offset_decode_table", scope: !15, file: !15, line: 741, type: !389, scopeLine: 743, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !391)
!389 = !DISubroutineType(types: !390)
!390 = !{!295, !70, !7, !7}
!391 = !{!392, !393, !394}
!392 = !DILocalVariable(name: "d", arg: 1, scope: !388, file: !15, line: 741, type: !70)
!393 = !DILocalVariable(name: "num_litlen_syms", arg: 2, scope: !388, file: !15, line: 742, type: !7)
!394 = !DILocalVariable(name: "num_offset_syms", arg: 3, scope: !388, file: !15, line: 742, type: !7)
!395 = distinct !DILocation(line: 220, column: 2, scope: !396)
!396 = distinct !DILexicalBlock(scope: !65, file: !66, line: 220, column: 2)
!397 = !DILocation(line: 59, column: 21, scope: !137)
!398 = !DILocation(line: 59, column: 33, scope: !137)
!399 = !DILocation(line: 62, column: 21, scope: !137)
!400 = !DILocation(line: 62, column: 33, scope: !137)
!401 = !DILocation(line: 65, column: 31, scope: !137)
!402 = !DILocation(line: 65, column: 43, scope: !137)
!403 = !DILocation(line: 0, scope: !137)
!404 = !DILocation(line: 71, column: 4, scope: !405)
!405 = distinct !DILexicalBlock(scope: !406, file: !66, line: 71, column: 4)
!406 = distinct !DILexicalBlock(scope: !407, file: !66, line: 69, column: 49)
!407 = distinct !DILexicalBlock(scope: !137, file: !66, line: 69, column: 7)
!408 = !DILocation(line: 71, column: 4, scope: !406)
!409 = !DILocation(line: 71, column: 4, scope: !410)
!410 = distinct !DILexicalBlock(scope: !411, file: !66, line: 71, column: 4)
!411 = distinct !DILexicalBlock(scope: !405, file: !66, line: 71, column: 4)
!412 = !DILocation(line: 71, column: 4, scope: !411)
!413 = !DILocation(line: 0, scope: !331, inlinedAt: !414)
!414 = distinct !DILocation(line: 71, column: 4, scope: !415)
!415 = distinct !DILexicalBlock(scope: !410, file: !66, line: 71, column: 4)
!416 = !DILocation(line: 0, scope: !339, inlinedAt: !417)
!417 = distinct !DILocation(line: 84, column: 10, scope: !345, inlinedAt: !414)
!418 = !DILocation(line: 0, scope: !347, inlinedAt: !419)
!419 = distinct !DILocation(line: 69, column: 10, scope: !353, inlinedAt: !417)
!420 = !DILocation(line: 19, column: 1, scope: !347, inlinedAt: !419)
!421 = !DILocation(line: 71, column: 4, scope: !415)
!422 = !DILocation(line: 71, column: 4, scope: !423)
!423 = distinct !DILexicalBlock(scope: !424, file: !66, line: 71, column: 4)
!424 = distinct !DILexicalBlock(scope: !410, file: !66, line: 71, column: 4)
!425 = !DILocation(line: 71, column: 4, scope: !424)
!426 = distinct !{!426, !409, !409, !366}
!427 = !DILocation(line: 73, column: 4, scope: !428)
!428 = distinct !DILexicalBlock(scope: !406, file: !66, line: 73, column: 4)
!429 = !DILocation(line: 82, column: 12, scope: !430)
!430 = distinct !DILexicalBlock(scope: !431, file: !66, line: 82, column: 3)
!431 = distinct !DILexicalBlock(scope: !137, file: !66, line: 82, column: 3)
!432 = !DILocation(line: 82, column: 3, scope: !431)
!433 = !DILocation(line: 74, column: 60, scope: !434)
!434 = distinct !DILexicalBlock(scope: !428, file: !66, line: 73, column: 4)
!435 = !DILocation(line: 74, column: 21, scope: !434)
!436 = !DILocation(line: 74, column: 5, scope: !434)
!437 = !DILocation(line: 74, column: 58, scope: !434)
!438 = !DILocation(line: 73, column: 48, scope: !434)
!439 = !DILocation(line: 73, column: 18, scope: !434)
!440 = distinct !{!440, !427, !441, !366}
!441 = !DILocation(line: 74, column: 60, scope: !428)
!442 = !DILocation(line: 83, column: 20, scope: !430)
!443 = !DILocation(line: 83, column: 4, scope: !430)
!444 = !DILocation(line: 83, column: 57, scope: !430)
!445 = !DILocation(line: 82, column: 41, scope: !430)
!446 = distinct !{!446, !432, !447, !366}
!447 = !DILocation(line: 83, column: 59, scope: !431)
!448 = !DILocalVariable(name: "d", arg: 1, scope: !449, file: !15, line: 708, type: !70)
!449 = distinct !DISubprogram(name: "build_precode_decode_table", scope: !15, file: !15, line: 708, type: !450, scopeLine: 709, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !452)
!450 = !DISubroutineType(types: !451)
!451 = !{!295, !70}
!452 = !{!448}
!453 = !DILocation(line: 0, scope: !449, inlinedAt: !454)
!454 = distinct !DILocation(line: 86, column: 3, scope: !455)
!455 = distinct !DILexicalBlock(scope: !137, file: !66, line: 86, column: 3)
!456 = !DILocation(line: 713, column: 9, scope: !449, inlinedAt: !454)
!457 = !DILocation(line: 86, column: 3, scope: !137)
!458 = !DILocation(line: 89, column: 3, scope: !142)
!459 = !DILocation(line: 95, column: 4, scope: !460)
!460 = distinct !DILexicalBlock(scope: !140, file: !66, line: 95, column: 4)
!461 = !DILocation(line: 95, column: 4, scope: !140)
!462 = !DILocation(line: 95, column: 4, scope: !463)
!463 = distinct !DILexicalBlock(scope: !464, file: !66, line: 95, column: 4)
!464 = distinct !DILexicalBlock(scope: !460, file: !66, line: 95, column: 4)
!465 = !DILocation(line: 95, column: 4, scope: !464)
!466 = !DILocation(line: 0, scope: !331, inlinedAt: !467)
!467 = distinct !DILocation(line: 95, column: 4, scope: !468)
!468 = distinct !DILexicalBlock(scope: !463, file: !66, line: 95, column: 4)
!469 = !DILocation(line: 0, scope: !339, inlinedAt: !470)
!470 = distinct !DILocation(line: 84, column: 10, scope: !345, inlinedAt: !467)
!471 = !DILocation(line: 0, scope: !347, inlinedAt: !472)
!472 = distinct !DILocation(line: 69, column: 10, scope: !353, inlinedAt: !470)
!473 = !DILocation(line: 19, column: 1, scope: !347, inlinedAt: !472)
!474 = !DILocation(line: 95, column: 4, scope: !468)
!475 = !DILocation(line: 95, column: 4, scope: !476)
!476 = distinct !DILexicalBlock(scope: !477, file: !66, line: 95, column: 4)
!477 = distinct !DILexicalBlock(scope: !463, file: !66, line: 95, column: 4)
!478 = !DILocation(line: 95, column: 4, scope: !477)
!479 = distinct !{!479, !462, !462, !366}
!480 = !DILocation(line: 102, column: 36, scope: !140)
!481 = !DILocation(line: 102, column: 12, scope: !140)
!482 = !DILocation(line: 0, scope: !140)
!483 = !DILocation(line: 103, column: 4, scope: !140)
!484 = !DILocation(line: 104, column: 19, scope: !140)
!485 = !DILocation(line: 106, column: 15, scope: !486)
!486 = distinct !DILexicalBlock(scope: !140, file: !66, line: 106, column: 8)
!487 = !DILocation(line: 106, column: 8, scope: !140)
!488 = !DILocation(line: 108, column: 20, scope: !489)
!489 = distinct !DILexicalBlock(scope: !486, file: !66, line: 106, column: 21)
!490 = !DILocation(line: 108, column: 14, scope: !489)
!491 = !DILocation(line: 108, column: 5, scope: !489)
!492 = !DILocation(line: 108, column: 18, scope: !489)
!493 = !DILocation(line: 109, column: 5, scope: !489)
!494 = distinct !{!494, !458, !495, !366}
!495 = !DILocation(line: 167, column: 3, scope: !142)
!496 = !DILocation(line: 132, column: 8, scope: !140)
!497 = !DILocation(line: 134, column: 5, scope: !498)
!498 = distinct !DILexicalBlock(scope: !499, file: !66, line: 134, column: 5)
!499 = distinct !DILexicalBlock(scope: !500, file: !66, line: 132, column: 22)
!500 = distinct !DILexicalBlock(scope: !140, file: !66, line: 132, column: 8)
!501 = !DILocation(line: 134, column: 5, scope: !499)
!502 = !DILocation(line: 135, column: 25, scope: !499)
!503 = !DILocation(line: 135, column: 15, scope: !499)
!504 = !DILocation(line: 137, column: 21, scope: !499)
!505 = !DILocation(line: 137, column: 19, scope: !499)
!506 = !DILocation(line: 138, column: 5, scope: !499)
!507 = !DILocation(line: 138, column: 20, scope: !499)
!508 = !DILocation(line: 139, column: 15, scope: !499)
!509 = !DILocation(line: 139, column: 5, scope: !499)
!510 = !DILocation(line: 139, column: 20, scope: !499)
!511 = !DILocation(line: 140, column: 15, scope: !499)
!512 = !DILocation(line: 140, column: 5, scope: !499)
!513 = !DILocation(line: 140, column: 20, scope: !499)
!514 = !DILocation(line: 141, column: 15, scope: !499)
!515 = !DILocation(line: 141, column: 5, scope: !499)
!516 = !DILocation(line: 141, column: 20, scope: !499)
!517 = !DILocation(line: 142, column: 15, scope: !499)
!518 = !DILocation(line: 142, column: 5, scope: !499)
!519 = !DILocation(line: 142, column: 20, scope: !499)
!520 = !DILocation(line: 143, column: 15, scope: !499)
!521 = !DILocation(line: 143, column: 5, scope: !499)
!522 = !DILocation(line: 143, column: 20, scope: !499)
!523 = !DILocation(line: 145, column: 4, scope: !499)
!524 = !DILocation(line: 148, column: 21, scope: !525)
!525 = distinct !DILexicalBlock(scope: !526, file: !66, line: 145, column: 29)
!526 = distinct !DILexicalBlock(scope: !500, file: !66, line: 145, column: 15)
!527 = !DILocation(line: 148, column: 19, scope: !525)
!528 = !DILocation(line: 149, column: 5, scope: !525)
!529 = !DILocation(line: 149, column: 20, scope: !525)
!530 = !DILocation(line: 150, column: 15, scope: !525)
!531 = !DILocation(line: 150, column: 5, scope: !525)
!532 = !DILocation(line: 150, column: 20, scope: !525)
!533 = !DILocation(line: 151, column: 15, scope: !525)
!534 = !DILocation(line: 151, column: 5, scope: !525)
!535 = !DILocation(line: 151, column: 20, scope: !525)
!536 = !DILocation(line: 152, column: 15, scope: !525)
!537 = !DILocation(line: 152, column: 5, scope: !525)
!538 = !DILocation(line: 152, column: 20, scope: !525)
!539 = !DILocation(line: 153, column: 15, scope: !525)
!540 = !DILocation(line: 153, column: 5, scope: !525)
!541 = !DILocation(line: 153, column: 20, scope: !525)
!542 = !DILocation(line: 154, column: 15, scope: !525)
!543 = !DILocation(line: 154, column: 5, scope: !525)
!544 = !DILocation(line: 154, column: 20, scope: !525)
!545 = !DILocation(line: 155, column: 15, scope: !525)
!546 = !DILocation(line: 155, column: 5, scope: !525)
!547 = !DILocation(line: 155, column: 20, scope: !525)
!548 = !DILocation(line: 156, column: 15, scope: !525)
!549 = !DILocation(line: 156, column: 5, scope: !525)
!550 = !DILocation(line: 156, column: 20, scope: !525)
!551 = !DILocation(line: 157, column: 15, scope: !525)
!552 = !DILocation(line: 157, column: 5, scope: !525)
!553 = !DILocation(line: 157, column: 20, scope: !525)
!554 = !DILocation(line: 158, column: 15, scope: !525)
!555 = !DILocation(line: 158, column: 5, scope: !525)
!556 = !DILocation(line: 158, column: 20, scope: !525)
!557 = !DILocation(line: 160, column: 4, scope: !525)
!558 = !DILocation(line: 163, column: 22, scope: !559)
!559 = distinct !DILexicalBlock(scope: !526, file: !66, line: 160, column: 11)
!560 = !DILocation(line: 163, column: 20, scope: !559)
!561 = !DILocation(line: 164, column: 13, scope: !559)
!562 = !DILocation(line: 164, column: 28, scope: !559)
!563 = !DILocation(line: 164, column: 5, scope: !559)
!564 = !DILocation(line: 0, scope: !500)
!565 = !DILocation(line: 167, column: 3, scope: !141)
!566 = !DILocation(line: 0, scope: !142)
!567 = !DILocation(line: 89, column: 17, scope: !141)
!568 = !DILocation(line: 173, column: 3, scope: !569)
!569 = distinct !DILexicalBlock(scope: !570, file: !66, line: 173, column: 3)
!570 = distinct !DILexicalBlock(scope: !374, file: !66, line: 168, column: 59)
!571 = !DILocation(line: 175, column: 3, scope: !572)
!572 = distinct !DILexicalBlock(scope: !570, file: !66, line: 175, column: 3)
!573 = !DILocation(line: 175, column: 3, scope: !570)
!574 = !DILocalVariable(name: "p", arg: 1, scope: !575, file: !40, line: 28, type: !34)
!575 = distinct !DISubprogram(name: "get_unaligned_le16", scope: !40, file: !40, line: 28, type: !576, scopeLine: 29, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !578)
!576 = !DISubroutineType(types: !577)
!577 = !{!26, !34}
!578 = !{!574}
!579 = !DILocation(line: 0, scope: !575, inlinedAt: !580)
!580 = distinct !DILocation(line: 177, column: 9, scope: !570)
!581 = !DILocalVariable(name: "p", arg: 1, scope: !582, file: !40, line: 17, type: !105)
!582 = distinct !DISubprogram(name: "load_u16_unaligned", scope: !40, file: !40, line: 17, type: !583, scopeLine: 17, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !585)
!583 = !DISubroutineType(types: !584)
!584 = !{!26, !105}
!585 = !{!581}
!586 = !DILocation(line: 0, scope: !582, inlinedAt: !587)
!587 = distinct !DILocation(line: 31, column: 10, scope: !588, inlinedAt: !580)
!588 = distinct !DILexicalBlock(scope: !575, file: !40, line: 30, column: 6)
!589 = !DILocation(line: 17, column: 1, scope: !582, inlinedAt: !587)
!590 = !{!591, !592, i64 0}
!591 = !{!"u16unaligned", !592, i64 0}
!592 = !{!"short", !255, i64 0}
!593 = !DILocation(line: 177, column: 9, scope: !570)
!594 = !DILocation(line: 0, scope: !575, inlinedAt: !595)
!595 = distinct !DILocation(line: 178, column: 10, scope: !570)
!596 = !DILocation(line: 0, scope: !582, inlinedAt: !597)
!597 = distinct !DILocation(line: 31, column: 10, scope: !588, inlinedAt: !595)
!598 = !DILocation(line: 17, column: 1, scope: !582, inlinedAt: !597)
!599 = !DILocation(line: 178, column: 10, scope: !570)
!600 = !DILocation(line: 180, column: 3, scope: !601)
!601 = distinct !DILexicalBlock(scope: !570, file: !66, line: 180, column: 3)
!602 = !DILocation(line: 180, column: 3, scope: !570)
!603 = !DILocation(line: 181, column: 7, scope: !604)
!604 = distinct !DILexicalBlock(scope: !570, file: !66, line: 181, column: 7)
!605 = !DILocation(line: 181, column: 7, scope: !570)
!606 = !DILocation(line: 183, column: 3, scope: !607)
!607 = distinct !DILexicalBlock(scope: !570, file: !66, line: 183, column: 3)
!608 = !DILocation(line: 183, column: 3, scope: !570)
!609 = !DILocation(line: 185, column: 3, scope: !570)
!610 = !DILocation(line: 186, column: 11, scope: !570)
!611 = !DILocation(line: 187, column: 12, scope: !570)
!612 = !DILocation(line: 189, column: 3, scope: !570)
!613 = !DILocation(line: 0, scope: !138)
!614 = !DILocation(line: 0, scope: !388, inlinedAt: !395)
!615 = !DILocation(line: 747, column: 9, scope: !388, inlinedAt: !395)
!616 = !DILocation(line: 220, column: 2, scope: !65)
!617 = !DILocalVariable(name: "d", arg: 1, scope: !618, file: !15, line: 724, type: !70)
!618 = distinct !DISubprogram(name: "build_litlen_decode_table", scope: !15, file: !15, line: 724, type: !389, scopeLine: 726, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !619)
!619 = !{!617, !620, !621}
!620 = !DILocalVariable(name: "num_litlen_syms", arg: 2, scope: !618, file: !15, line: 725, type: !7)
!621 = !DILocalVariable(name: "num_offset_syms", arg: 3, scope: !618, file: !15, line: 725, type: !7)
!622 = !DILocation(line: 0, scope: !618, inlinedAt: !623)
!623 = distinct !DILocation(line: 221, column: 2, scope: !624)
!624 = distinct !DILexicalBlock(scope: !65, file: !66, line: 221, column: 2)
!625 = !DILocation(line: 730, column: 9, scope: !618, inlinedAt: !623)
!626 = !DILocation(line: 221, column: 2, scope: !65)
!627 = !DILocation(line: 230, column: 3, scope: !628)
!628 = distinct !DILexicalBlock(scope: !147, file: !66, line: 230, column: 3)
!629 = !DILocation(line: 230, column: 3, scope: !147)
!630 = !DILocation(line: 230, column: 3, scope: !631)
!631 = distinct !DILexicalBlock(scope: !632, file: !66, line: 230, column: 3)
!632 = distinct !DILexicalBlock(scope: !628, file: !66, line: 230, column: 3)
!633 = !DILocation(line: 230, column: 3, scope: !632)
!634 = !DILocation(line: 0, scope: !331, inlinedAt: !635)
!635 = distinct !DILocation(line: 230, column: 3, scope: !636)
!636 = distinct !DILexicalBlock(scope: !631, file: !66, line: 230, column: 3)
!637 = !DILocation(line: 0, scope: !339, inlinedAt: !638)
!638 = distinct !DILocation(line: 84, column: 10, scope: !345, inlinedAt: !635)
!639 = !DILocation(line: 0, scope: !347, inlinedAt: !640)
!640 = distinct !DILocation(line: 69, column: 10, scope: !353, inlinedAt: !638)
!641 = !DILocation(line: 19, column: 1, scope: !347, inlinedAt: !640)
!642 = !DILocation(line: 230, column: 3, scope: !636)
!643 = !DILocation(line: 230, column: 3, scope: !644)
!644 = distinct !DILexicalBlock(scope: !645, file: !66, line: 230, column: 3)
!645 = distinct !DILexicalBlock(scope: !631, file: !66, line: 230, column: 3)
!646 = !DILocation(line: 230, column: 3, scope: !645)
!647 = distinct !{!647, !630, !630, !366}
!648 = !DILocation(line: 231, column: 34, scope: !147)
!649 = !DILocation(line: 231, column: 11, scope: !147)
!650 = !DILocation(line: 0, scope: !147)
!651 = !DILocation(line: 232, column: 13, scope: !652)
!652 = distinct !DILexicalBlock(scope: !147, file: !66, line: 232, column: 7)
!653 = !DILocation(line: 232, column: 7, scope: !147)
!654 = !DILocation(line: 234, column: 4, scope: !655)
!655 = distinct !DILexicalBlock(scope: !652, file: !66, line: 232, column: 41)
!656 = !DILocation(line: 236, column: 13, scope: !655)
!657 = !DILocation(line: 236, column: 38, scope: !655)
!658 = !DILocation(line: 237, column: 5, scope: !655)
!659 = !DILocation(line: 236, column: 48, scope: !655)
!660 = !DILocation(line: 235, column: 12, scope: !655)
!661 = !DILocation(line: 238, column: 3, scope: !655)
!662 = !DILocation(line: 239, column: 3, scope: !147)
!663 = !DILocation(line: 240, column: 13, scope: !664)
!664 = distinct !DILexicalBlock(scope: !147, file: !66, line: 240, column: 7)
!665 = !DILocation(line: 240, column: 7, scope: !147)
!666 = !DILocation(line: 242, column: 8, scope: !667)
!667 = distinct !DILexicalBlock(scope: !668, file: !66, line: 242, column: 8)
!668 = distinct !DILexicalBlock(scope: !664, file: !66, line: 240, column: 32)
!669 = !DILocation(line: 242, column: 8, scope: !668)
!670 = !DILocation(line: 244, column: 29, scope: !668)
!671 = !DILocation(line: 244, column: 18, scope: !668)
!672 = !DILocation(line: 244, column: 13, scope: !668)
!673 = !DILocation(line: 244, column: 16, scope: !668)
!674 = !DILocation(line: 245, column: 4, scope: !668)
!675 = distinct !{!675, !676, !677, !366}
!676 = !DILocation(line: 224, column: 2, scope: !149)
!677 = !DILocation(line: 359, column: 2, scope: !149)
!678 = !DILocation(line: 250, column: 9, scope: !147)
!679 = !DILocation(line: 251, column: 3, scope: !680)
!680 = distinct !DILexicalBlock(scope: !147, file: !66, line: 251, column: 3)
!681 = !DILocation(line: 251, column: 3, scope: !147)
!682 = !DILocation(line: 251, column: 3, scope: !683)
!683 = distinct !DILexicalBlock(scope: !684, file: !66, line: 251, column: 3)
!684 = distinct !DILexicalBlock(scope: !680, file: !66, line: 251, column: 3)
!685 = !DILocation(line: 251, column: 3, scope: !684)
!686 = !DILocation(line: 0, scope: !331, inlinedAt: !687)
!687 = distinct !DILocation(line: 251, column: 3, scope: !688)
!688 = distinct !DILexicalBlock(scope: !683, file: !66, line: 251, column: 3)
!689 = !DILocation(line: 0, scope: !339, inlinedAt: !690)
!690 = distinct !DILocation(line: 84, column: 10, scope: !345, inlinedAt: !687)
!691 = !DILocation(line: 0, scope: !347, inlinedAt: !692)
!692 = distinct !DILocation(line: 69, column: 10, scope: !353, inlinedAt: !690)
!693 = !DILocation(line: 19, column: 1, scope: !347, inlinedAt: !692)
!694 = !DILocation(line: 251, column: 3, scope: !688)
!695 = !DILocation(line: 251, column: 3, scope: !696)
!696 = distinct !DILexicalBlock(scope: !697, file: !66, line: 251, column: 3)
!697 = distinct !DILexicalBlock(scope: !683, file: !66, line: 251, column: 3)
!698 = !DILocation(line: 251, column: 3, scope: !697)
!699 = distinct !{!699, !682, !682, !366}
!700 = !DILocation(line: 255, column: 19, scope: !147)
!701 = !DILocation(line: 256, column: 5, scope: !147)
!702 = !DILocation(line: 255, column: 49, scope: !147)
!703 = !DILocation(line: 264, column: 7, scope: !704)
!704 = distinct !DILexicalBlock(scope: !147, file: !66, line: 264, column: 7)
!705 = !DILocation(line: 264, column: 7, scope: !147)
!706 = !DILocation(line: 265, column: 8, scope: !707)
!707 = distinct !DILexicalBlock(scope: !708, file: !66, line: 265, column: 8)
!708 = distinct !DILexicalBlock(scope: !704, file: !66, line: 264, column: 59)
!709 = !DILocation(line: 0, scope: !708)
!710 = !DILocation(line: 272, column: 34, scope: !147)
!711 = !DILocation(line: 272, column: 11, scope: !147)
!712 = !DILocation(line: 273, column: 13, scope: !713)
!713 = distinct !DILexicalBlock(scope: !147, file: !66, line: 273, column: 7)
!714 = !DILocation(line: 273, column: 7, scope: !147)
!715 = !DILocation(line: 275, column: 4, scope: !716)
!716 = distinct !DILexicalBlock(scope: !713, file: !66, line: 273, column: 41)
!717 = !DILocation(line: 277, column: 13, scope: !716)
!718 = !DILocation(line: 277, column: 38, scope: !716)
!719 = !DILocation(line: 278, column: 5, scope: !716)
!720 = !DILocation(line: 277, column: 48, scope: !716)
!721 = !DILocation(line: 276, column: 12, scope: !716)
!722 = !DILocation(line: 279, column: 3, scope: !716)
!723 = !DILocation(line: 280, column: 3, scope: !147)
!724 = !DILocation(line: 281, column: 9, scope: !147)
!725 = !DILocation(line: 293, column: 19, scope: !147)
!726 = !DILocation(line: 294, column: 5, scope: !147)
!727 = !DILocation(line: 293, column: 47, scope: !147)
!728 = !DILocation(line: 298, column: 3, scope: !729)
!729 = distinct !DILexicalBlock(scope: !147, file: !66, line: 298, column: 3)
!730 = !DILocation(line: 298, column: 3, scope: !147)
!731 = !DILocation(line: 304, column: 14, scope: !154)
!732 = !DILocation(line: 304, column: 32, scope: !154)
!733 = !DILocation(line: 0, scope: !154)
!734 = !DILocalVariable(name: "src", arg: 1, scope: !735, file: !15, line: 771, type: !105)
!735 = distinct !DISubprogram(name: "copy_word_unaligned", scope: !15, file: !15, line: 771, type: !736, scopeLine: 772, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !738)
!736 = !DISubroutineType(types: !737)
!737 = !{null, !105, !108}
!738 = !{!734, !739}
!739 = !DILocalVariable(name: "dst", arg: 2, scope: !735, file: !15, line: 771, type: !108)
!740 = !DILocation(line: 0, scope: !735, inlinedAt: !741)
!741 = distinct !DILocation(line: 311, column: 4, scope: !742)
!742 = distinct !DILexicalBlock(scope: !154, file: !66, line: 307, column: 3)
!743 = !DILocalVariable(name: "p", arg: 1, scope: !744, file: !40, line: 20, type: !105)
!744 = distinct !DISubprogram(name: "load_machine_word_t_unaligned", scope: !40, file: !40, line: 20, type: !745, scopeLine: 20, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !747)
!745 = !DISubroutineType(types: !746)
!746 = !{!16, !105}
!747 = !{!743}
!748 = !DILocation(line: 0, scope: !744, inlinedAt: !749)
!749 = distinct !DILocation(line: 773, column: 23, scope: !735, inlinedAt: !741)
!750 = !DILocation(line: 20, column: 1, scope: !744, inlinedAt: !749)
!751 = !{!752, !357, i64 0}
!752 = !{!"machine_word_tunaligned", !357, i64 0}
!753 = !DILocalVariable(name: "v", arg: 1, scope: !754, file: !40, line: 20, type: !16)
!754 = distinct !DISubprogram(name: "store_machine_word_t_unaligned", scope: !40, file: !40, line: 20, type: !755, scopeLine: 20, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !757)
!755 = !DISubroutineType(types: !756)
!756 = !{null, !16, !108}
!757 = !{!753, !758}
!758 = !DILocalVariable(name: "p", arg: 2, scope: !754, file: !40, line: 20, type: !108)
!759 = !DILocation(line: 0, scope: !754, inlinedAt: !760)
!760 = distinct !DILocation(line: 773, column: 2, scope: !735, inlinedAt: !741)
!761 = !DILocation(line: 20, column: 1, scope: !754, inlinedAt: !760)
!762 = !DILocation(line: 313, column: 42, scope: !742)
!763 = !DILocation(line: 314, column: 19, scope: !742)
!764 = !DILocation(line: 0, scope: !735, inlinedAt: !765)
!765 = distinct !DILocation(line: 313, column: 4, scope: !742)
!766 = !DILocation(line: 0, scope: !744, inlinedAt: !767)
!767 = distinct !DILocation(line: 773, column: 23, scope: !735, inlinedAt: !765)
!768 = !DILocation(line: 20, column: 1, scope: !744, inlinedAt: !767)
!769 = !DILocation(line: 0, scope: !754, inlinedAt: !770)
!770 = distinct !DILocation(line: 773, column: 2, scope: !735, inlinedAt: !765)
!771 = !DILocation(line: 20, column: 1, scope: !754, inlinedAt: !770)
!772 = !DILocation(line: 315, column: 42, scope: !742)
!773 = !DILocation(line: 316, column: 19, scope: !742)
!774 = !DILocation(line: 0, scope: !735, inlinedAt: !775)
!775 = distinct !DILocation(line: 315, column: 4, scope: !742)
!776 = !DILocation(line: 0, scope: !744, inlinedAt: !777)
!777 = distinct !DILocation(line: 773, column: 23, scope: !735, inlinedAt: !775)
!778 = !DILocation(line: 20, column: 1, scope: !744, inlinedAt: !777)
!779 = !DILocation(line: 0, scope: !754, inlinedAt: !780)
!780 = distinct !DILocation(line: 773, column: 2, scope: !735, inlinedAt: !775)
!781 = !DILocation(line: 20, column: 1, scope: !754, inlinedAt: !780)
!782 = !DILocation(line: 317, column: 3, scope: !742)
!783 = !DILocation(line: 0, scope: !153)
!784 = !DILocation(line: 320, column: 23, scope: !153)
!785 = !DILocation(line: 323, column: 8, scope: !162)
!786 = !DILocation(line: 322, column: 8, scope: !153)
!787 = !DILocation(line: 324, column: 9, scope: !161)
!788 = !DILocation(line: 0, scope: !735, inlinedAt: !789)
!789 = distinct !DILocation(line: 325, column: 6, scope: !790)
!790 = distinct !DILexicalBlock(scope: !160, file: !66, line: 324, column: 29)
!791 = !DILocation(line: 0, scope: !744, inlinedAt: !792)
!792 = distinct !DILocation(line: 773, column: 23, scope: !735, inlinedAt: !789)
!793 = !DILocation(line: 20, column: 1, scope: !744, inlinedAt: !792)
!794 = !DILocation(line: 0, scope: !754, inlinedAt: !795)
!795 = distinct !DILocation(line: 773, column: 2, scope: !735, inlinedAt: !789)
!796 = !DILocation(line: 20, column: 1, scope: !754, inlinedAt: !795)
!797 = !DILocation(line: 328, column: 14, scope: !798)
!798 = distinct !DILexicalBlock(scope: !790, file: !66, line: 328, column: 10)
!799 = !DILocation(line: 328, column: 10, scope: !790)
!800 = !DILocation(line: 327, column: 10, scope: !790)
!801 = !DILocation(line: 329, column: 7, scope: !802)
!802 = distinct !DILexicalBlock(scope: !798, file: !66, line: 328, column: 21)
!803 = !DILocation(line: 0, scope: !790)
!804 = !DILocation(line: 0, scope: !735, inlinedAt: !805)
!805 = distinct !DILocation(line: 330, column: 8, scope: !806)
!806 = distinct !DILexicalBlock(scope: !802, file: !66, line: 329, column: 10)
!807 = !DILocation(line: 0, scope: !744, inlinedAt: !808)
!808 = distinct !DILocation(line: 773, column: 23, scope: !735, inlinedAt: !805)
!809 = !DILocation(line: 20, column: 1, scope: !744, inlinedAt: !808)
!810 = !DILocation(line: 0, scope: !754, inlinedAt: !811)
!811 = distinct !DILocation(line: 773, column: 2, scope: !735, inlinedAt: !805)
!812 = !DILocation(line: 20, column: 1, scope: !754, inlinedAt: !811)
!813 = !DILocation(line: 332, column: 12, scope: !806)
!814 = !DILocation(line: 333, column: 20, scope: !802)
!815 = !DILocation(line: 333, column: 7, scope: !806)
!816 = distinct !{!816, !801, !817, !366}
!817 = !DILocation(line: 333, column: 25, scope: !802)
!818 = !DILocation(line: 335, column: 23, scope: !159)
!819 = !DILocation(line: 335, column: 16, scope: !160)
!820 = !DILocation(line: 336, column: 43, scope: !158)
!821 = !DILocation(line: 336, column: 37, scope: !158)
!822 = !DILocalVariable(name: "b", arg: 1, scope: !823, file: !15, line: 757, type: !30)
!823 = distinct !DISubprogram(name: "repeat_byte", scope: !15, file: !15, line: 757, type: !824, scopeLine: 758, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !826)
!824 = !DISubroutineType(types: !825)
!825 = !{!16, !30}
!826 = !{!822, !827}
!827 = !DILocalVariable(name: "v", scope: !823, file: !15, line: 759, type: !16)
!828 = !DILocation(line: 0, scope: !823, inlinedAt: !829)
!829 = distinct !DILocation(line: 336, column: 25, scope: !158)
!830 = !DILocation(line: 763, column: 6, scope: !823, inlinedAt: !829)
!831 = !DILocation(line: 764, column: 9, scope: !823, inlinedAt: !829)
!832 = !DILocation(line: 764, column: 4, scope: !823, inlinedAt: !829)
!833 = !DILocation(line: 765, column: 9, scope: !823, inlinedAt: !829)
!834 = !DILocation(line: 765, column: 4, scope: !823, inlinedAt: !829)
!835 = !DILocation(line: 766, column: 9, scope: !823, inlinedAt: !829)
!836 = !DILocation(line: 766, column: 4, scope: !823, inlinedAt: !829)
!837 = !DILocation(line: 0, scope: !158)
!838 = !DILocation(line: 337, column: 6, scope: !158)
!839 = !DILocation(line: 0, scope: !754, inlinedAt: !840)
!840 = distinct !DILocation(line: 338, column: 7, scope: !841)
!841 = distinct !DILexicalBlock(scope: !158, file: !66, line: 337, column: 9)
!842 = !DILocation(line: 20, column: 1, scope: !754, inlinedAt: !840)
!843 = !DILocation(line: 340, column: 11, scope: !841)
!844 = !DILocation(line: 341, column: 19, scope: !158)
!845 = !DILocation(line: 341, column: 6, scope: !841)
!846 = distinct !{!846, !838, !847, !366}
!847 = !DILocation(line: 341, column: 24, scope: !158)
!848 = !DILocation(line: 343, column: 19, scope: !849)
!849 = distinct !DILexicalBlock(scope: !159, file: !66, line: 342, column: 12)
!850 = !DILocation(line: 343, column: 15, scope: !849)
!851 = !DILocation(line: 343, column: 10, scope: !849)
!852 = !DILocation(line: 343, column: 13, scope: !849)
!853 = !DILocation(line: 344, column: 19, scope: !849)
!854 = !DILocation(line: 344, column: 15, scope: !849)
!855 = !DILocation(line: 344, column: 10, scope: !849)
!856 = !DILocation(line: 344, column: 13, scope: !849)
!857 = !DILocation(line: 345, column: 6, scope: !849)
!858 = !DILocation(line: 0, scope: !849)
!859 = !DILocation(line: 346, column: 20, scope: !860)
!860 = distinct !DILexicalBlock(scope: !849, file: !66, line: 345, column: 9)
!861 = !DILocation(line: 346, column: 16, scope: !860)
!862 = !DILocation(line: 346, column: 11, scope: !860)
!863 = !DILocation(line: 346, column: 14, scope: !860)
!864 = !DILocation(line: 347, column: 19, scope: !849)
!865 = !DILocation(line: 347, column: 6, scope: !860)
!866 = distinct !{!866, !857, !867, !366}
!867 = !DILocation(line: 347, column: 24, scope: !849)
!868 = !DILocation(line: 350, column: 18, scope: !869)
!869 = distinct !DILexicalBlock(scope: !162, file: !66, line: 349, column: 11)
!870 = !DILocation(line: 350, column: 14, scope: !869)
!871 = !DILocation(line: 350, column: 9, scope: !869)
!872 = !DILocation(line: 350, column: 12, scope: !869)
!873 = !DILocation(line: 351, column: 18, scope: !869)
!874 = !DILocation(line: 351, column: 14, scope: !869)
!875 = !DILocation(line: 351, column: 9, scope: !869)
!876 = !DILocation(line: 351, column: 12, scope: !869)
!877 = !DILocation(line: 352, column: 5, scope: !869)
!878 = !DILocation(line: 0, scope: !869)
!879 = !DILocation(line: 353, column: 19, scope: !880)
!880 = distinct !DILexicalBlock(scope: !869, file: !66, line: 352, column: 8)
!881 = !DILocation(line: 353, column: 15, scope: !880)
!882 = !DILocation(line: 353, column: 10, scope: !880)
!883 = !DILocation(line: 353, column: 13, scope: !880)
!884 = !DILocation(line: 354, column: 18, scope: !869)
!885 = !DILocation(line: 354, column: 5, scope: !880)
!886 = distinct !{!886, !877, !887, !366}
!887 = !DILocation(line: 354, column: 23, scope: !869)
!888 = !DILocation(line: 358, column: 12, scope: !147)
!889 = !DILocation(line: 359, column: 2, scope: !148)
!890 = !DILocation(line: 361, column: 1, scope: !65)
!891 = !DILocation(line: 364, column: 7, scope: !892)
!892 = distinct !DILexicalBlock(scope: !65, file: !66, line: 364, column: 6)
!893 = !DILocation(line: 364, column: 6, scope: !65)
!894 = !DILocation(line: 369, column: 6, scope: !895)
!895 = distinct !DILexicalBlock(scope: !65, file: !66, line: 369, column: 6)
!896 = !DILocation(line: 369, column: 6, scope: !65)
!897 = !DILocation(line: 370, column: 37, scope: !898)
!898 = distinct !DILexicalBlock(scope: !895, file: !66, line: 369, column: 29)
!899 = !DILocation(line: 370, column: 26, scope: !898)
!900 = !{!357, !357, i64 0}
!901 = !DILocation(line: 371, column: 2, scope: !898)
!902 = !DILocation(line: 372, column: 16, scope: !903)
!903 = distinct !DILexicalBlock(scope: !904, file: !66, line: 372, column: 7)
!904 = distinct !DILexicalBlock(scope: !895, file: !66, line: 371, column: 9)
!905 = !DILocation(line: 372, column: 7, scope: !904)
!906 = !DILocation(line: 375, column: 2, scope: !65)
!907 = !DILocation(line: 376, column: 1, scope: !65)
!908 = !DILocation(line: 0, scope: !181)
!909 = !DILocation(line: 16, column: 32, scope: !181)
!910 = !DILocation(line: 18, column: 36, scope: !181)
!911 = !DILocation(line: 30, column: 2, scope: !181)
!912 = !DILocation(line: 21, column: 9, scope: !181)
!913 = !DILocation(line: 17, column: 12, scope: !181)
!914 = !DILocation(line: 15, column: 6, scope: !181)
!915 = !DILocation(line: 32, column: 1, scope: !181)
!916 = !DILocation(line: 37, column: 2, scope: !917)
!917 = distinct !DILexicalBlock(scope: !181, file: !66, line: 37, column: 2)
!918 = !DILocation(line: 37, column: 2, scope: !181)
!919 = !DILocation(line: 37, column: 2, scope: !920)
!920 = distinct !DILexicalBlock(scope: !921, file: !66, line: 37, column: 2)
!921 = distinct !DILexicalBlock(scope: !917, file: !66, line: 37, column: 2)
!922 = !DILocation(line: 37, column: 2, scope: !921)
!923 = !DILocation(line: 0, scope: !331, inlinedAt: !924)
!924 = distinct !DILocation(line: 37, column: 2, scope: !925)
!925 = distinct !DILexicalBlock(scope: !920, file: !66, line: 37, column: 2)
!926 = !DILocation(line: 0, scope: !339, inlinedAt: !927)
!927 = distinct !DILocation(line: 84, column: 10, scope: !345, inlinedAt: !924)
!928 = !DILocation(line: 0, scope: !347, inlinedAt: !929)
!929 = distinct !DILocation(line: 69, column: 10, scope: !353, inlinedAt: !927)
!930 = !DILocation(line: 19, column: 1, scope: !347, inlinedAt: !929)
!931 = !DILocation(line: 37, column: 2, scope: !925)
!932 = !DILocation(line: 37, column: 2, scope: !933)
!933 = distinct !DILexicalBlock(scope: !934, file: !66, line: 37, column: 2)
!934 = distinct !DILexicalBlock(scope: !920, file: !66, line: 37, column: 2)
!935 = !DILocation(line: 37, column: 2, scope: !934)
!936 = distinct !{!936, !919, !919, !366}
!937 = !DILocation(line: 43, column: 15, scope: !181)
!938 = !DILocation(line: 45, column: 6, scope: !181)
!939 = !DILocation(line: 202, column: 15, scope: !940)
!940 = distinct !DILexicalBlock(scope: !941, file: !66, line: 201, column: 3)
!941 = distinct !DILexicalBlock(scope: !942, file: !66, line: 201, column: 3)
!942 = distinct !DILexicalBlock(scope: !943, file: !66, line: 191, column: 9)
!943 = distinct !DILexicalBlock(scope: !208, file: !66, line: 168, column: 13)
!944 = !DILocation(line: 204, column: 15, scope: !945)
!945 = distinct !DILexicalBlock(scope: !946, file: !66, line: 203, column: 3)
!946 = distinct !DILexicalBlock(scope: !942, file: !66, line: 203, column: 3)
!947 = !DILocation(line: 206, column: 15, scope: !948)
!948 = distinct !DILexicalBlock(scope: !949, file: !66, line: 205, column: 3)
!949 = distinct !DILexicalBlock(scope: !942, file: !66, line: 205, column: 3)
!950 = !DILocation(line: 208, column: 15, scope: !951)
!951 = distinct !DILexicalBlock(scope: !952, file: !66, line: 207, column: 3)
!952 = distinct !DILexicalBlock(scope: !942, file: !66, line: 207, column: 3)
!953 = !DILocation(line: 211, column: 15, scope: !954)
!954 = distinct !DILexicalBlock(scope: !955, file: !66, line: 210, column: 3)
!955 = distinct !DILexicalBlock(scope: !942, file: !66, line: 210, column: 3)
!956 = !DILocation(line: 748, column: 15, scope: !388, inlinedAt: !957)
!957 = distinct !DILocation(line: 220, column: 2, scope: !958)
!958 = distinct !DILexicalBlock(scope: !181, file: !66, line: 220, column: 2)
!959 = !DILocation(line: 59, column: 21, scope: !207)
!960 = !DILocation(line: 59, column: 33, scope: !207)
!961 = !DILocation(line: 62, column: 21, scope: !207)
!962 = !DILocation(line: 62, column: 33, scope: !207)
!963 = !DILocation(line: 65, column: 31, scope: !207)
!964 = !DILocation(line: 65, column: 43, scope: !207)
!965 = !DILocation(line: 0, scope: !207)
!966 = !DILocation(line: 71, column: 4, scope: !967)
!967 = distinct !DILexicalBlock(scope: !968, file: !66, line: 71, column: 4)
!968 = distinct !DILexicalBlock(scope: !969, file: !66, line: 69, column: 49)
!969 = distinct !DILexicalBlock(scope: !207, file: !66, line: 69, column: 7)
!970 = !DILocation(line: 71, column: 4, scope: !968)
!971 = !DILocation(line: 71, column: 4, scope: !972)
!972 = distinct !DILexicalBlock(scope: !973, file: !66, line: 71, column: 4)
!973 = distinct !DILexicalBlock(scope: !967, file: !66, line: 71, column: 4)
!974 = !DILocation(line: 71, column: 4, scope: !973)
!975 = !DILocation(line: 0, scope: !331, inlinedAt: !976)
!976 = distinct !DILocation(line: 71, column: 4, scope: !977)
!977 = distinct !DILexicalBlock(scope: !972, file: !66, line: 71, column: 4)
!978 = !DILocation(line: 0, scope: !339, inlinedAt: !979)
!979 = distinct !DILocation(line: 84, column: 10, scope: !345, inlinedAt: !976)
!980 = !DILocation(line: 0, scope: !347, inlinedAt: !981)
!981 = distinct !DILocation(line: 69, column: 10, scope: !353, inlinedAt: !979)
!982 = !DILocation(line: 19, column: 1, scope: !347, inlinedAt: !981)
!983 = !DILocation(line: 71, column: 4, scope: !977)
!984 = !DILocation(line: 71, column: 4, scope: !985)
!985 = distinct !DILexicalBlock(scope: !986, file: !66, line: 71, column: 4)
!986 = distinct !DILexicalBlock(scope: !972, file: !66, line: 71, column: 4)
!987 = !DILocation(line: 71, column: 4, scope: !986)
!988 = distinct !{!988, !971, !971, !366}
!989 = !DILocation(line: 73, column: 4, scope: !990)
!990 = distinct !DILexicalBlock(scope: !968, file: !66, line: 73, column: 4)
!991 = !DILocation(line: 82, column: 12, scope: !992)
!992 = distinct !DILexicalBlock(scope: !993, file: !66, line: 82, column: 3)
!993 = distinct !DILexicalBlock(scope: !207, file: !66, line: 82, column: 3)
!994 = !DILocation(line: 82, column: 3, scope: !993)
!995 = !DILocation(line: 74, column: 60, scope: !996)
!996 = distinct !DILexicalBlock(scope: !990, file: !66, line: 73, column: 4)
!997 = !DILocation(line: 74, column: 21, scope: !996)
!998 = !DILocation(line: 74, column: 5, scope: !996)
!999 = !DILocation(line: 74, column: 58, scope: !996)
!1000 = !DILocation(line: 73, column: 48, scope: !996)
!1001 = !DILocation(line: 73, column: 18, scope: !996)
!1002 = distinct !{!1002, !989, !1003, !366}
!1003 = !DILocation(line: 74, column: 60, scope: !990)
!1004 = !DILocation(line: 83, column: 20, scope: !992)
!1005 = !DILocation(line: 83, column: 4, scope: !992)
!1006 = !DILocation(line: 83, column: 57, scope: !992)
!1007 = !DILocation(line: 82, column: 41, scope: !992)
!1008 = distinct !{!1008, !994, !1009, !366}
!1009 = !DILocation(line: 83, column: 59, scope: !993)
!1010 = !DILocation(line: 0, scope: !449, inlinedAt: !1011)
!1011 = distinct !DILocation(line: 86, column: 3, scope: !1012)
!1012 = distinct !DILexicalBlock(scope: !207, file: !66, line: 86, column: 3)
!1013 = !DILocation(line: 713, column: 9, scope: !449, inlinedAt: !1011)
!1014 = !DILocation(line: 86, column: 3, scope: !207)
!1015 = !DILocation(line: 89, column: 3, scope: !212)
!1016 = !DILocation(line: 95, column: 4, scope: !1017)
!1017 = distinct !DILexicalBlock(scope: !210, file: !66, line: 95, column: 4)
!1018 = !DILocation(line: 95, column: 4, scope: !210)
!1019 = !DILocation(line: 95, column: 4, scope: !1020)
!1020 = distinct !DILexicalBlock(scope: !1021, file: !66, line: 95, column: 4)
!1021 = distinct !DILexicalBlock(scope: !1017, file: !66, line: 95, column: 4)
!1022 = !DILocation(line: 95, column: 4, scope: !1021)
!1023 = !DILocation(line: 0, scope: !331, inlinedAt: !1024)
!1024 = distinct !DILocation(line: 95, column: 4, scope: !1025)
!1025 = distinct !DILexicalBlock(scope: !1020, file: !66, line: 95, column: 4)
!1026 = !DILocation(line: 0, scope: !339, inlinedAt: !1027)
!1027 = distinct !DILocation(line: 84, column: 10, scope: !345, inlinedAt: !1024)
!1028 = !DILocation(line: 0, scope: !347, inlinedAt: !1029)
!1029 = distinct !DILocation(line: 69, column: 10, scope: !353, inlinedAt: !1027)
!1030 = !DILocation(line: 19, column: 1, scope: !347, inlinedAt: !1029)
!1031 = !DILocation(line: 95, column: 4, scope: !1025)
!1032 = !DILocation(line: 95, column: 4, scope: !1033)
!1033 = distinct !DILexicalBlock(scope: !1034, file: !66, line: 95, column: 4)
!1034 = distinct !DILexicalBlock(scope: !1020, file: !66, line: 95, column: 4)
!1035 = !DILocation(line: 95, column: 4, scope: !1034)
!1036 = distinct !{!1036, !1019, !1019, !366}
!1037 = !DILocation(line: 102, column: 36, scope: !210)
!1038 = !DILocation(line: 102, column: 12, scope: !210)
!1039 = !DILocation(line: 0, scope: !210)
!1040 = !DILocation(line: 103, column: 4, scope: !210)
!1041 = !DILocation(line: 104, column: 19, scope: !210)
!1042 = !DILocation(line: 106, column: 15, scope: !1043)
!1043 = distinct !DILexicalBlock(scope: !210, file: !66, line: 106, column: 8)
!1044 = !DILocation(line: 106, column: 8, scope: !210)
!1045 = !DILocation(line: 108, column: 20, scope: !1046)
!1046 = distinct !DILexicalBlock(scope: !1043, file: !66, line: 106, column: 21)
!1047 = !DILocation(line: 108, column: 14, scope: !1046)
!1048 = !DILocation(line: 108, column: 5, scope: !1046)
!1049 = !DILocation(line: 108, column: 18, scope: !1046)
!1050 = !DILocation(line: 109, column: 5, scope: !1046)
!1051 = distinct !{!1051, !1015, !1052, !366}
!1052 = !DILocation(line: 167, column: 3, scope: !212)
!1053 = !DILocation(line: 132, column: 8, scope: !210)
!1054 = !DILocation(line: 134, column: 5, scope: !1055)
!1055 = distinct !DILexicalBlock(scope: !1056, file: !66, line: 134, column: 5)
!1056 = distinct !DILexicalBlock(scope: !1057, file: !66, line: 132, column: 22)
!1057 = distinct !DILexicalBlock(scope: !210, file: !66, line: 132, column: 8)
!1058 = !DILocation(line: 134, column: 5, scope: !1056)
!1059 = !DILocation(line: 135, column: 25, scope: !1056)
!1060 = !DILocation(line: 135, column: 15, scope: !1056)
!1061 = !DILocation(line: 137, column: 21, scope: !1056)
!1062 = !DILocation(line: 137, column: 19, scope: !1056)
!1063 = !DILocation(line: 138, column: 5, scope: !1056)
!1064 = !DILocation(line: 138, column: 20, scope: !1056)
!1065 = !DILocation(line: 139, column: 15, scope: !1056)
!1066 = !DILocation(line: 139, column: 5, scope: !1056)
!1067 = !DILocation(line: 139, column: 20, scope: !1056)
!1068 = !DILocation(line: 140, column: 15, scope: !1056)
!1069 = !DILocation(line: 140, column: 5, scope: !1056)
!1070 = !DILocation(line: 140, column: 20, scope: !1056)
!1071 = !DILocation(line: 141, column: 15, scope: !1056)
!1072 = !DILocation(line: 141, column: 5, scope: !1056)
!1073 = !DILocation(line: 141, column: 20, scope: !1056)
!1074 = !DILocation(line: 142, column: 15, scope: !1056)
!1075 = !DILocation(line: 142, column: 5, scope: !1056)
!1076 = !DILocation(line: 142, column: 20, scope: !1056)
!1077 = !DILocation(line: 143, column: 15, scope: !1056)
!1078 = !DILocation(line: 143, column: 5, scope: !1056)
!1079 = !DILocation(line: 143, column: 20, scope: !1056)
!1080 = !DILocation(line: 145, column: 4, scope: !1056)
!1081 = !DILocation(line: 148, column: 21, scope: !1082)
!1082 = distinct !DILexicalBlock(scope: !1083, file: !66, line: 145, column: 29)
!1083 = distinct !DILexicalBlock(scope: !1057, file: !66, line: 145, column: 15)
!1084 = !DILocation(line: 148, column: 19, scope: !1082)
!1085 = !DILocation(line: 149, column: 5, scope: !1082)
!1086 = !DILocation(line: 149, column: 20, scope: !1082)
!1087 = !DILocation(line: 150, column: 15, scope: !1082)
!1088 = !DILocation(line: 150, column: 5, scope: !1082)
!1089 = !DILocation(line: 150, column: 20, scope: !1082)
!1090 = !DILocation(line: 151, column: 15, scope: !1082)
!1091 = !DILocation(line: 151, column: 5, scope: !1082)
!1092 = !DILocation(line: 151, column: 20, scope: !1082)
!1093 = !DILocation(line: 152, column: 15, scope: !1082)
!1094 = !DILocation(line: 152, column: 5, scope: !1082)
!1095 = !DILocation(line: 152, column: 20, scope: !1082)
!1096 = !DILocation(line: 153, column: 15, scope: !1082)
!1097 = !DILocation(line: 153, column: 5, scope: !1082)
!1098 = !DILocation(line: 153, column: 20, scope: !1082)
!1099 = !DILocation(line: 154, column: 15, scope: !1082)
!1100 = !DILocation(line: 154, column: 5, scope: !1082)
!1101 = !DILocation(line: 154, column: 20, scope: !1082)
!1102 = !DILocation(line: 155, column: 15, scope: !1082)
!1103 = !DILocation(line: 155, column: 5, scope: !1082)
!1104 = !DILocation(line: 155, column: 20, scope: !1082)
!1105 = !DILocation(line: 156, column: 15, scope: !1082)
!1106 = !DILocation(line: 156, column: 5, scope: !1082)
!1107 = !DILocation(line: 156, column: 20, scope: !1082)
!1108 = !DILocation(line: 157, column: 15, scope: !1082)
!1109 = !DILocation(line: 157, column: 5, scope: !1082)
!1110 = !DILocation(line: 157, column: 20, scope: !1082)
!1111 = !DILocation(line: 158, column: 15, scope: !1082)
!1112 = !DILocation(line: 158, column: 5, scope: !1082)
!1113 = !DILocation(line: 158, column: 20, scope: !1082)
!1114 = !DILocation(line: 160, column: 4, scope: !1082)
!1115 = !DILocation(line: 163, column: 22, scope: !1116)
!1116 = distinct !DILexicalBlock(scope: !1083, file: !66, line: 160, column: 11)
!1117 = !DILocation(line: 163, column: 20, scope: !1116)
!1118 = !DILocation(line: 164, column: 13, scope: !1116)
!1119 = !DILocation(line: 164, column: 28, scope: !1116)
!1120 = !DILocation(line: 164, column: 5, scope: !1116)
!1121 = !DILocation(line: 0, scope: !1057)
!1122 = !DILocation(line: 167, column: 3, scope: !211)
!1123 = !DILocation(line: 0, scope: !212)
!1124 = !DILocation(line: 89, column: 17, scope: !211)
!1125 = !DILocation(line: 173, column: 3, scope: !1126)
!1126 = distinct !DILexicalBlock(scope: !1127, file: !66, line: 173, column: 3)
!1127 = distinct !DILexicalBlock(scope: !943, file: !66, line: 168, column: 59)
!1128 = !DILocation(line: 175, column: 3, scope: !1129)
!1129 = distinct !DILexicalBlock(scope: !1127, file: !66, line: 175, column: 3)
!1130 = !DILocation(line: 175, column: 3, scope: !1127)
!1131 = !DILocation(line: 0, scope: !575, inlinedAt: !1132)
!1132 = distinct !DILocation(line: 177, column: 9, scope: !1127)
!1133 = !DILocation(line: 0, scope: !582, inlinedAt: !1134)
!1134 = distinct !DILocation(line: 31, column: 10, scope: !588, inlinedAt: !1132)
!1135 = !DILocation(line: 17, column: 1, scope: !582, inlinedAt: !1134)
!1136 = !DILocation(line: 177, column: 9, scope: !1127)
!1137 = !DILocation(line: 0, scope: !575, inlinedAt: !1138)
!1138 = distinct !DILocation(line: 178, column: 10, scope: !1127)
!1139 = !DILocation(line: 0, scope: !582, inlinedAt: !1140)
!1140 = distinct !DILocation(line: 31, column: 10, scope: !588, inlinedAt: !1138)
!1141 = !DILocation(line: 17, column: 1, scope: !582, inlinedAt: !1140)
!1142 = !DILocation(line: 178, column: 10, scope: !1127)
!1143 = !DILocation(line: 180, column: 3, scope: !1144)
!1144 = distinct !DILexicalBlock(scope: !1127, file: !66, line: 180, column: 3)
!1145 = !DILocation(line: 180, column: 3, scope: !1127)
!1146 = !DILocation(line: 181, column: 7, scope: !1147)
!1147 = distinct !DILexicalBlock(scope: !1127, file: !66, line: 181, column: 7)
!1148 = !DILocation(line: 181, column: 7, scope: !1127)
!1149 = !DILocation(line: 183, column: 3, scope: !1150)
!1150 = distinct !DILexicalBlock(scope: !1127, file: !66, line: 183, column: 3)
!1151 = !DILocation(line: 183, column: 3, scope: !1127)
!1152 = !DILocation(line: 185, column: 3, scope: !1127)
!1153 = !DILocation(line: 186, column: 11, scope: !1127)
!1154 = !DILocation(line: 187, column: 12, scope: !1127)
!1155 = !DILocation(line: 189, column: 3, scope: !1127)
!1156 = !DILocation(line: 0, scope: !208)
!1157 = !DILocation(line: 0, scope: !388, inlinedAt: !957)
!1158 = !DILocation(line: 747, column: 9, scope: !388, inlinedAt: !957)
!1159 = !DILocation(line: 220, column: 2, scope: !181)
!1160 = !DILocation(line: 0, scope: !618, inlinedAt: !1161)
!1161 = distinct !DILocation(line: 221, column: 2, scope: !1162)
!1162 = distinct !DILexicalBlock(scope: !181, file: !66, line: 221, column: 2)
!1163 = !DILocation(line: 730, column: 9, scope: !618, inlinedAt: !1161)
!1164 = !DILocation(line: 221, column: 2, scope: !181)
!1165 = !DILocation(line: 230, column: 3, scope: !1166)
!1166 = distinct !DILexicalBlock(scope: !217, file: !66, line: 230, column: 3)
!1167 = !DILocation(line: 230, column: 3, scope: !217)
!1168 = !DILocation(line: 230, column: 3, scope: !1169)
!1169 = distinct !DILexicalBlock(scope: !1170, file: !66, line: 230, column: 3)
!1170 = distinct !DILexicalBlock(scope: !1166, file: !66, line: 230, column: 3)
!1171 = !DILocation(line: 230, column: 3, scope: !1170)
!1172 = !DILocation(line: 0, scope: !331, inlinedAt: !1173)
!1173 = distinct !DILocation(line: 230, column: 3, scope: !1174)
!1174 = distinct !DILexicalBlock(scope: !1169, file: !66, line: 230, column: 3)
!1175 = !DILocation(line: 0, scope: !339, inlinedAt: !1176)
!1176 = distinct !DILocation(line: 84, column: 10, scope: !345, inlinedAt: !1173)
!1177 = !DILocation(line: 0, scope: !347, inlinedAt: !1178)
!1178 = distinct !DILocation(line: 69, column: 10, scope: !353, inlinedAt: !1176)
!1179 = !DILocation(line: 19, column: 1, scope: !347, inlinedAt: !1178)
!1180 = !DILocation(line: 230, column: 3, scope: !1174)
!1181 = !DILocation(line: 230, column: 3, scope: !1182)
!1182 = distinct !DILexicalBlock(scope: !1183, file: !66, line: 230, column: 3)
!1183 = distinct !DILexicalBlock(scope: !1169, file: !66, line: 230, column: 3)
!1184 = !DILocation(line: 230, column: 3, scope: !1183)
!1185 = distinct !{!1185, !1168, !1168, !366}
!1186 = !DILocation(line: 231, column: 34, scope: !217)
!1187 = !DILocation(line: 231, column: 11, scope: !217)
!1188 = !DILocation(line: 0, scope: !217)
!1189 = !DILocation(line: 232, column: 13, scope: !1190)
!1190 = distinct !DILexicalBlock(scope: !217, file: !66, line: 232, column: 7)
!1191 = !DILocation(line: 232, column: 7, scope: !217)
!1192 = !DILocation(line: 234, column: 4, scope: !1193)
!1193 = distinct !DILexicalBlock(scope: !1190, file: !66, line: 232, column: 41)
!1194 = !DILocation(line: 236, column: 13, scope: !1193)
!1195 = !DILocation(line: 236, column: 38, scope: !1193)
!1196 = !DILocation(line: 237, column: 5, scope: !1193)
!1197 = !DILocation(line: 236, column: 48, scope: !1193)
!1198 = !DILocation(line: 235, column: 12, scope: !1193)
!1199 = !DILocation(line: 238, column: 3, scope: !1193)
!1200 = !DILocation(line: 239, column: 3, scope: !217)
!1201 = !DILocation(line: 240, column: 13, scope: !1202)
!1202 = distinct !DILexicalBlock(scope: !217, file: !66, line: 240, column: 7)
!1203 = !DILocation(line: 240, column: 7, scope: !217)
!1204 = !DILocation(line: 242, column: 8, scope: !1205)
!1205 = distinct !DILexicalBlock(scope: !1206, file: !66, line: 242, column: 8)
!1206 = distinct !DILexicalBlock(scope: !1202, file: !66, line: 240, column: 32)
!1207 = !DILocation(line: 242, column: 8, scope: !1206)
!1208 = !DILocation(line: 244, column: 29, scope: !1206)
!1209 = !DILocation(line: 244, column: 18, scope: !1206)
!1210 = !DILocation(line: 244, column: 13, scope: !1206)
!1211 = !DILocation(line: 244, column: 16, scope: !1206)
!1212 = !DILocation(line: 245, column: 4, scope: !1206)
!1213 = distinct !{!1213, !1214, !1215, !366}
!1214 = !DILocation(line: 224, column: 2, scope: !219)
!1215 = !DILocation(line: 359, column: 2, scope: !219)
!1216 = !DILocation(line: 250, column: 9, scope: !217)
!1217 = !DILocation(line: 251, column: 3, scope: !1218)
!1218 = distinct !DILexicalBlock(scope: !217, file: !66, line: 251, column: 3)
!1219 = !DILocation(line: 251, column: 3, scope: !217)
!1220 = !DILocation(line: 251, column: 3, scope: !1221)
!1221 = distinct !DILexicalBlock(scope: !1222, file: !66, line: 251, column: 3)
!1222 = distinct !DILexicalBlock(scope: !1218, file: !66, line: 251, column: 3)
!1223 = !DILocation(line: 251, column: 3, scope: !1222)
!1224 = !DILocation(line: 0, scope: !331, inlinedAt: !1225)
!1225 = distinct !DILocation(line: 251, column: 3, scope: !1226)
!1226 = distinct !DILexicalBlock(scope: !1221, file: !66, line: 251, column: 3)
!1227 = !DILocation(line: 0, scope: !339, inlinedAt: !1228)
!1228 = distinct !DILocation(line: 84, column: 10, scope: !345, inlinedAt: !1225)
!1229 = !DILocation(line: 0, scope: !347, inlinedAt: !1230)
!1230 = distinct !DILocation(line: 69, column: 10, scope: !353, inlinedAt: !1228)
!1231 = !DILocation(line: 19, column: 1, scope: !347, inlinedAt: !1230)
!1232 = !DILocation(line: 251, column: 3, scope: !1226)
!1233 = !DILocation(line: 251, column: 3, scope: !1234)
!1234 = distinct !DILexicalBlock(scope: !1235, file: !66, line: 251, column: 3)
!1235 = distinct !DILexicalBlock(scope: !1221, file: !66, line: 251, column: 3)
!1236 = !DILocation(line: 251, column: 3, scope: !1235)
!1237 = distinct !{!1237, !1220, !1220, !366}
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
!1272 = !DILocation(line: 0, scope: !735, inlinedAt: !1273)
!1273 = distinct !DILocation(line: 311, column: 4, scope: !1274)
!1274 = distinct !DILexicalBlock(scope: !224, file: !66, line: 307, column: 3)
!1275 = !DILocation(line: 0, scope: !744, inlinedAt: !1276)
!1276 = distinct !DILocation(line: 773, column: 23, scope: !735, inlinedAt: !1273)
!1277 = !DILocation(line: 20, column: 1, scope: !744, inlinedAt: !1276)
!1278 = !DILocation(line: 0, scope: !754, inlinedAt: !1279)
!1279 = distinct !DILocation(line: 773, column: 2, scope: !735, inlinedAt: !1273)
!1280 = !DILocation(line: 20, column: 1, scope: !754, inlinedAt: !1279)
!1281 = !DILocation(line: 313, column: 42, scope: !1274)
!1282 = !DILocation(line: 314, column: 19, scope: !1274)
!1283 = !DILocation(line: 0, scope: !735, inlinedAt: !1284)
!1284 = distinct !DILocation(line: 313, column: 4, scope: !1274)
!1285 = !DILocation(line: 0, scope: !744, inlinedAt: !1286)
!1286 = distinct !DILocation(line: 773, column: 23, scope: !735, inlinedAt: !1284)
!1287 = !DILocation(line: 20, column: 1, scope: !744, inlinedAt: !1286)
!1288 = !DILocation(line: 0, scope: !754, inlinedAt: !1289)
!1289 = distinct !DILocation(line: 773, column: 2, scope: !735, inlinedAt: !1284)
!1290 = !DILocation(line: 20, column: 1, scope: !754, inlinedAt: !1289)
!1291 = !DILocation(line: 315, column: 42, scope: !1274)
!1292 = !DILocation(line: 316, column: 19, scope: !1274)
!1293 = !DILocation(line: 0, scope: !735, inlinedAt: !1294)
!1294 = distinct !DILocation(line: 315, column: 4, scope: !1274)
!1295 = !DILocation(line: 0, scope: !744, inlinedAt: !1296)
!1296 = distinct !DILocation(line: 773, column: 23, scope: !735, inlinedAt: !1294)
!1297 = !DILocation(line: 20, column: 1, scope: !744, inlinedAt: !1296)
!1298 = !DILocation(line: 0, scope: !754, inlinedAt: !1299)
!1299 = distinct !DILocation(line: 773, column: 2, scope: !735, inlinedAt: !1294)
!1300 = !DILocation(line: 20, column: 1, scope: !754, inlinedAt: !1299)
!1301 = !DILocation(line: 317, column: 3, scope: !1274)
!1302 = !DILocation(line: 0, scope: !223)
!1303 = !DILocation(line: 320, column: 23, scope: !223)
!1304 = !DILocation(line: 323, column: 8, scope: !232)
!1305 = !DILocation(line: 322, column: 8, scope: !223)
!1306 = !DILocation(line: 324, column: 9, scope: !231)
!1307 = !DILocation(line: 0, scope: !735, inlinedAt: !1308)
!1308 = distinct !DILocation(line: 325, column: 6, scope: !1309)
!1309 = distinct !DILexicalBlock(scope: !230, file: !66, line: 324, column: 29)
!1310 = !DILocation(line: 0, scope: !744, inlinedAt: !1311)
!1311 = distinct !DILocation(line: 773, column: 23, scope: !735, inlinedAt: !1308)
!1312 = !DILocation(line: 20, column: 1, scope: !744, inlinedAt: !1311)
!1313 = !DILocation(line: 0, scope: !754, inlinedAt: !1314)
!1314 = distinct !DILocation(line: 773, column: 2, scope: !735, inlinedAt: !1308)
!1315 = !DILocation(line: 20, column: 1, scope: !754, inlinedAt: !1314)
!1316 = !DILocation(line: 328, column: 14, scope: !1317)
!1317 = distinct !DILexicalBlock(scope: !1309, file: !66, line: 328, column: 10)
!1318 = !DILocation(line: 328, column: 10, scope: !1309)
!1319 = !DILocation(line: 327, column: 10, scope: !1309)
!1320 = !DILocation(line: 329, column: 7, scope: !1321)
!1321 = distinct !DILexicalBlock(scope: !1317, file: !66, line: 328, column: 21)
!1322 = !DILocation(line: 0, scope: !1309)
!1323 = !DILocation(line: 0, scope: !735, inlinedAt: !1324)
!1324 = distinct !DILocation(line: 330, column: 8, scope: !1325)
!1325 = distinct !DILexicalBlock(scope: !1321, file: !66, line: 329, column: 10)
!1326 = !DILocation(line: 0, scope: !744, inlinedAt: !1327)
!1327 = distinct !DILocation(line: 773, column: 23, scope: !735, inlinedAt: !1324)
!1328 = !DILocation(line: 20, column: 1, scope: !744, inlinedAt: !1327)
!1329 = !DILocation(line: 0, scope: !754, inlinedAt: !1330)
!1330 = distinct !DILocation(line: 773, column: 2, scope: !735, inlinedAt: !1324)
!1331 = !DILocation(line: 20, column: 1, scope: !754, inlinedAt: !1330)
!1332 = !DILocation(line: 332, column: 12, scope: !1325)
!1333 = !DILocation(line: 333, column: 20, scope: !1321)
!1334 = !DILocation(line: 333, column: 7, scope: !1325)
!1335 = distinct !{!1335, !1320, !1336, !366}
!1336 = !DILocation(line: 333, column: 25, scope: !1321)
!1337 = !DILocation(line: 335, column: 23, scope: !229)
!1338 = !DILocation(line: 335, column: 16, scope: !230)
!1339 = !DILocation(line: 336, column: 43, scope: !228)
!1340 = !DILocation(line: 336, column: 37, scope: !228)
!1341 = !DILocation(line: 0, scope: !823, inlinedAt: !1342)
!1342 = distinct !DILocation(line: 336, column: 25, scope: !228)
!1343 = !DILocation(line: 763, column: 6, scope: !823, inlinedAt: !1342)
!1344 = !DILocation(line: 764, column: 9, scope: !823, inlinedAt: !1342)
!1345 = !DILocation(line: 764, column: 4, scope: !823, inlinedAt: !1342)
!1346 = !DILocation(line: 765, column: 9, scope: !823, inlinedAt: !1342)
!1347 = !DILocation(line: 765, column: 4, scope: !823, inlinedAt: !1342)
!1348 = !DILocation(line: 766, column: 9, scope: !823, inlinedAt: !1342)
!1349 = !DILocation(line: 766, column: 4, scope: !823, inlinedAt: !1342)
!1350 = !DILocation(line: 0, scope: !228)
!1351 = !DILocation(line: 337, column: 6, scope: !228)
!1352 = !DILocation(line: 0, scope: !754, inlinedAt: !1353)
!1353 = distinct !DILocation(line: 338, column: 7, scope: !1354)
!1354 = distinct !DILexicalBlock(scope: !228, file: !66, line: 337, column: 9)
!1355 = !DILocation(line: 20, column: 1, scope: !754, inlinedAt: !1353)
!1356 = !DILocation(line: 340, column: 11, scope: !1354)
!1357 = !DILocation(line: 341, column: 19, scope: !228)
!1358 = !DILocation(line: 341, column: 6, scope: !1354)
!1359 = distinct !{!1359, !1351, !1360, !366}
!1360 = !DILocation(line: 341, column: 24, scope: !228)
!1361 = !DILocation(line: 343, column: 19, scope: !1362)
!1362 = distinct !DILexicalBlock(scope: !229, file: !66, line: 342, column: 12)
!1363 = !DILocation(line: 343, column: 15, scope: !1362)
!1364 = !DILocation(line: 343, column: 10, scope: !1362)
!1365 = !DILocation(line: 343, column: 13, scope: !1362)
!1366 = !DILocation(line: 344, column: 19, scope: !1362)
!1367 = !DILocation(line: 344, column: 15, scope: !1362)
!1368 = !DILocation(line: 344, column: 10, scope: !1362)
!1369 = !DILocation(line: 344, column: 13, scope: !1362)
!1370 = !DILocation(line: 345, column: 6, scope: !1362)
!1371 = !DILocation(line: 0, scope: !1362)
!1372 = !DILocation(line: 346, column: 20, scope: !1373)
!1373 = distinct !DILexicalBlock(scope: !1362, file: !66, line: 345, column: 9)
!1374 = !DILocation(line: 346, column: 16, scope: !1373)
!1375 = !DILocation(line: 346, column: 11, scope: !1373)
!1376 = !DILocation(line: 346, column: 14, scope: !1373)
!1377 = !DILocation(line: 347, column: 19, scope: !1362)
!1378 = !DILocation(line: 347, column: 6, scope: !1373)
!1379 = distinct !{!1379, !1370, !1380, !366}
!1380 = !DILocation(line: 347, column: 24, scope: !1362)
!1381 = !DILocation(line: 350, column: 18, scope: !1382)
!1382 = distinct !DILexicalBlock(scope: !232, file: !66, line: 349, column: 11)
!1383 = !DILocation(line: 350, column: 14, scope: !1382)
!1384 = !DILocation(line: 350, column: 9, scope: !1382)
!1385 = !DILocation(line: 350, column: 12, scope: !1382)
!1386 = !DILocation(line: 351, column: 18, scope: !1382)
!1387 = !DILocation(line: 351, column: 14, scope: !1382)
!1388 = !DILocation(line: 351, column: 9, scope: !1382)
!1389 = !DILocation(line: 351, column: 12, scope: !1382)
!1390 = !DILocation(line: 352, column: 5, scope: !1382)
!1391 = !DILocation(line: 0, scope: !1382)
!1392 = !DILocation(line: 353, column: 19, scope: !1393)
!1393 = distinct !DILexicalBlock(scope: !1382, file: !66, line: 352, column: 8)
!1394 = !DILocation(line: 353, column: 15, scope: !1393)
!1395 = !DILocation(line: 353, column: 10, scope: !1393)
!1396 = !DILocation(line: 353, column: 13, scope: !1393)
!1397 = !DILocation(line: 354, column: 18, scope: !1382)
!1398 = !DILocation(line: 354, column: 5, scope: !1393)
!1399 = distinct !{!1399, !1390, !1400, !366}
!1400 = !DILocation(line: 354, column: 23, scope: !1382)
!1401 = !DILocation(line: 358, column: 12, scope: !217)
!1402 = !DILocation(line: 359, column: 2, scope: !218)
!1403 = !DILocation(line: 361, column: 1, scope: !181)
!1404 = !DILocation(line: 364, column: 7, scope: !1405)
!1405 = distinct !DILexicalBlock(scope: !181, file: !66, line: 364, column: 6)
!1406 = !DILocation(line: 364, column: 6, scope: !181)
!1407 = !DILocation(line: 369, column: 6, scope: !1408)
!1408 = distinct !DILexicalBlock(scope: !181, file: !66, line: 369, column: 6)
!1409 = !DILocation(line: 369, column: 6, scope: !181)
!1410 = !DILocation(line: 370, column: 37, scope: !1411)
!1411 = distinct !DILexicalBlock(scope: !1408, file: !66, line: 369, column: 29)
!1412 = !DILocation(line: 370, column: 26, scope: !1411)
!1413 = !DILocation(line: 371, column: 2, scope: !1411)
!1414 = !DILocation(line: 372, column: 16, scope: !1415)
!1415 = distinct !DILexicalBlock(scope: !1416, file: !66, line: 372, column: 7)
!1416 = distinct !DILexicalBlock(scope: !1408, file: !66, line: 371, column: 9)
!1417 = !DILocation(line: 372, column: 7, scope: !1416)
!1418 = !DILocation(line: 375, column: 2, scope: !181)
!1419 = !DILocation(line: 376, column: 1, scope: !181)
!1420 = distinct !DISubprogram(name: "build_decode_table", scope: !15, file: !15, line: 507, type: !1421, scopeLine: 514, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1429)
!1421 = !DISubroutineType(types: !1422)
!1422 = !{!295, !1423, !1424, !1426, !1427, !1426, !1426, !1428}
!1423 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !21, size: 64)
!1424 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1425, size: 64)
!1425 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !78)
!1426 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !7)
!1427 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !168, size: 64)
!1428 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !26, size: 64)
!1429 = !{!1430, !1431, !1432, !1433, !1434, !1435, !1436, !1437, !1439, !1440, !1441, !1442, !1443, !1444, !1445, !1446, !1447, !1448, !1449, !1450, !1451, !1452, !1455, !1457, !1461, !1462, !1463, !1464, !1465}
!1430 = !DILocalVariable(name: "decode_table", arg: 1, scope: !1420, file: !15, line: 507, type: !1423)
!1431 = !DILocalVariable(name: "lens", arg: 2, scope: !1420, file: !15, line: 508, type: !1424)
!1432 = !DILocalVariable(name: "num_syms", arg: 3, scope: !1420, file: !15, line: 509, type: !1426)
!1433 = !DILocalVariable(name: "decode_results", arg: 4, scope: !1420, file: !15, line: 510, type: !1427)
!1434 = !DILocalVariable(name: "table_bits", arg: 5, scope: !1420, file: !15, line: 511, type: !1426)
!1435 = !DILocalVariable(name: "max_codeword_len", arg: 6, scope: !1420, file: !15, line: 512, type: !1426)
!1436 = !DILocalVariable(name: "working_space", arg: 7, scope: !1420, file: !15, line: 513, type: !1428)
!1437 = !DILocalVariable(name: "len_counts", scope: !1420, file: !15, line: 515, type: !1438)
!1438 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !1428)
!1439 = !DILocalVariable(name: "offsets", scope: !1420, file: !15, line: 516, type: !1438)
!1440 = !DILocalVariable(name: "sorted_syms", scope: !1420, file: !15, line: 517, type: !1438)
!1441 = !DILocalVariable(name: "len", scope: !1420, file: !15, line: 518, type: !7)
!1442 = !DILocalVariable(name: "sym", scope: !1420, file: !15, line: 519, type: !7)
!1443 = !DILocalVariable(name: "remainder", scope: !1420, file: !15, line: 520, type: !46)
!1444 = !DILocalVariable(name: "sym_idx", scope: !1420, file: !15, line: 521, type: !7)
!1445 = !DILocalVariable(name: "codeword_len", scope: !1420, file: !15, line: 522, type: !7)
!1446 = !DILocalVariable(name: "codeword_reversed", scope: !1420, file: !15, line: 523, type: !7)
!1447 = !DILocalVariable(name: "cur_codeword_prefix", scope: !1420, file: !15, line: 524, type: !7)
!1448 = !DILocalVariable(name: "cur_table_start", scope: !1420, file: !15, line: 525, type: !7)
!1449 = !DILocalVariable(name: "cur_table_bits", scope: !1420, file: !15, line: 526, type: !7)
!1450 = !DILocalVariable(name: "num_dropped_bits", scope: !1420, file: !15, line: 527, type: !7)
!1451 = !DILocalVariable(name: "table_mask", scope: !1420, file: !15, line: 528, type: !1426)
!1452 = !DILocalVariable(name: "entry", scope: !1453, file: !15, line: 560, type: !21)
!1453 = distinct !DILexicalBlock(scope: !1454, file: !15, line: 552, column: 32)
!1454 = distinct !DILexicalBlock(scope: !1420, file: !15, line: 552, column: 6)
!1455 = !DILocalVariable(name: "i", scope: !1456, file: !15, line: 561, type: !7)
!1456 = distinct !DILexicalBlock(scope: !1453, file: !15, line: 561, column: 3)
!1457 = !DILocalVariable(name: "sym", scope: !1458, file: !15, line: 606, type: !7)
!1458 = distinct !DILexicalBlock(scope: !1459, file: !15, line: 605, column: 11)
!1459 = distinct !DILexicalBlock(scope: !1460, file: !15, line: 605, column: 2)
!1460 = distinct !DILexicalBlock(scope: !1420, file: !15, line: 605, column: 2)
!1461 = !DILocalVariable(name: "entry", scope: !1458, file: !15, line: 607, type: !21)
!1462 = !DILocalVariable(name: "i", scope: !1458, file: !15, line: 608, type: !7)
!1463 = !DILocalVariable(name: "end", scope: !1458, file: !15, line: 609, type: !7)
!1464 = !DILocalVariable(name: "increment", scope: !1458, file: !15, line: 610, type: !7)
!1465 = !DILocalVariable(name: "bit", scope: !1458, file: !15, line: 611, type: !7)
!1466 = !DILocation(line: 0, scope: !1420)
!1467 = !DILocation(line: 528, column: 34, scope: !1420)
!1468 = !DILocation(line: 531, column: 2, scope: !1469)
!1469 = distinct !DILexicalBlock(scope: !1420, file: !15, line: 531, column: 2)
!1470 = !DILocation(line: 532, column: 19, scope: !1471)
!1471 = distinct !DILexicalBlock(scope: !1469, file: !15, line: 531, column: 2)
!1472 = !{!592, !592, i64 0}
!1473 = !DILocation(line: 516, column: 61, scope: !1420)
!1474 = !DILocation(line: 517, column: 45, scope: !1420)
!1475 = !DILocation(line: 517, column: 29, scope: !1420)
!1476 = !DILocation(line: 516, column: 25, scope: !1420)
!1477 = !DILocation(line: 528, column: 49, scope: !1420)
!1478 = !DILocation(line: 533, column: 20, scope: !1479)
!1479 = distinct !DILexicalBlock(scope: !1480, file: !15, line: 533, column: 2)
!1480 = distinct !DILexicalBlock(scope: !1420, file: !15, line: 533, column: 2)
!1481 = !DILocation(line: 533, column: 2, scope: !1480)
!1482 = !DILocation(line: 542, column: 20, scope: !1483)
!1483 = distinct !DILexicalBlock(scope: !1484, file: !15, line: 542, column: 2)
!1484 = distinct !DILexicalBlock(scope: !1420, file: !15, line: 542, column: 2)
!1485 = !DILocation(line: 542, column: 2, scope: !1484)
!1486 = !DILocation(line: 534, column: 14, scope: !1479)
!1487 = !DILocation(line: 534, column: 3, scope: !1479)
!1488 = !DILocation(line: 534, column: 24, scope: !1479)
!1489 = !DILocation(line: 533, column: 35, scope: !1479)
!1490 = distinct !{!1490, !1481, !1491, !366}
!1491 = !DILocation(line: 534, column: 24, scope: !1480)
!1492 = !DILocation(line: 542, column: 44, scope: !1483)
!1493 = distinct !{!1493, !1485, !1494, !366}
!1494 = !DILocation(line: 550, column: 2, scope: !1484)
!1495 = !DILocation(line: 543, column: 13, scope: !1496)
!1496 = distinct !DILexicalBlock(scope: !1483, file: !15, line: 542, column: 48)
!1497 = !DILocation(line: 544, column: 16, scope: !1496)
!1498 = !DILocation(line: 544, column: 13, scope: !1496)
!1499 = !DILocation(line: 545, column: 7, scope: !1500)
!1500 = distinct !DILexicalBlock(scope: !1496, file: !15, line: 545, column: 7)
!1501 = !DILocation(line: 545, column: 7, scope: !1496)
!1502 = !DILocation(line: 552, column: 6, scope: !1454)
!1503 = !DILocation(line: 552, column: 6, scope: !1420)
!1504 = !DILocation(line: 560, column: 39, scope: !1453)
!1505 = !DILocalVariable(name: "result", arg: 1, scope: !1506, file: !15, line: 464, type: !21)
!1506 = distinct !DISubprogram(name: "make_decode_table_entry", scope: !15, file: !15, line: 464, type: !1507, scopeLine: 465, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1509)
!1507 = !DISubroutineType(types: !1508)
!1508 = !{!21, !21, !21}
!1509 = !{!1505, !1510}
!1510 = !DILocalVariable(name: "length", arg: 2, scope: !1506, file: !15, line: 464, type: !21)
!1511 = !DILocation(line: 0, scope: !1506, inlinedAt: !1512)
!1512 = distinct !DILocation(line: 560, column: 15, scope: !1453)
!1513 = !DILocation(line: 466, column: 17, scope: !1506, inlinedAt: !1512)
!1514 = !DILocation(line: 466, column: 42, scope: !1506, inlinedAt: !1512)
!1515 = !DILocation(line: 0, scope: !1453)
!1516 = !DILocation(line: 0, scope: !1456)
!1517 = !DILocation(line: 561, column: 26, scope: !1518)
!1518 = distinct !DILexicalBlock(scope: !1456, file: !15, line: 561, column: 3)
!1519 = !DILocation(line: 561, column: 3, scope: !1456)
!1520 = !DILocation(line: 565, column: 24, scope: !1521)
!1521 = distinct !DILexicalBlock(scope: !1453, file: !15, line: 565, column: 7)
!1522 = !DILocation(line: 565, column: 17, scope: !1521)
!1523 = !DILocation(line: 565, column: 7, scope: !1453)
!1524 = !DILocation(line: 562, column: 4, scope: !1518)
!1525 = !DILocation(line: 562, column: 20, scope: !1518)
!1526 = !DILocation(line: 561, column: 49, scope: !1518)
!1527 = distinct !{!1527, !1519, !1528, !366}
!1528 = !DILocation(line: 562, column: 22, scope: !1456)
!1529 = !DILocation(line: 575, column: 45, scope: !1530)
!1530 = distinct !DILexicalBlock(scope: !1453, file: !15, line: 575, column: 7)
!1531 = !DILocation(line: 575, column: 24, scope: !1530)
!1532 = !DILocation(line: 575, column: 17, scope: !1530)
!1533 = !DILocation(line: 575, column: 51, scope: !1530)
!1534 = !DILocation(line: 576, column: 7, scope: !1530)
!1535 = !DILocation(line: 576, column: 21, scope: !1530)
!1536 = !DILocation(line: 585, column: 13, scope: !1420)
!1537 = !DILocation(line: 586, column: 20, scope: !1538)
!1538 = distinct !DILexicalBlock(scope: !1539, file: !15, line: 586, column: 2)
!1539 = distinct !DILexicalBlock(scope: !1420, file: !15, line: 586, column: 2)
!1540 = !DILocation(line: 586, column: 2, scope: !1539)
!1541 = !DILocation(line: 590, column: 20, scope: !1542)
!1542 = distinct !DILexicalBlock(scope: !1543, file: !15, line: 590, column: 2)
!1543 = distinct !DILexicalBlock(scope: !1420, file: !15, line: 590, column: 2)
!1544 = !DILocation(line: 590, column: 2, scope: !1543)
!1545 = !DILocation(line: 587, column: 37, scope: !1538)
!1546 = !DILocation(line: 587, column: 35, scope: !1538)
!1547 = !DILocation(line: 587, column: 15, scope: !1538)
!1548 = !DILocation(line: 587, column: 3, scope: !1538)
!1549 = !DILocation(line: 587, column: 20, scope: !1538)
!1550 = distinct !{!1550, !1540, !1551, !366}
!1551 = !DILocation(line: 587, column: 51, scope: !1539)
!1552 = !DILocation(line: 591, column: 39, scope: !1542)
!1553 = !DILocation(line: 591, column: 23, scope: !1542)
!1554 = !DILocation(line: 591, column: 15, scope: !1542)
!1555 = !DILocation(line: 591, column: 33, scope: !1542)
!1556 = !DILocation(line: 591, column: 3, scope: !1542)
!1557 = !DILocation(line: 591, column: 37, scope: !1542)
!1558 = !DILocation(line: 590, column: 35, scope: !1542)
!1559 = distinct !{!1559, !1544, !1560, !366}
!1560 = !DILocation(line: 591, column: 39, scope: !1543)
!1561 = !DILocation(line: 600, column: 12, scope: !1420)
!1562 = !DILocation(line: 602, column: 2, scope: !1420)
!1563 = !DILocation(line: 602, column: 9, scope: !1420)
!1564 = !DILocation(line: 602, column: 34, scope: !1420)
!1565 = !DILocation(line: 603, column: 15, scope: !1420)
!1566 = distinct !{!1566, !1562, !1565, !366}
!1567 = !DILocation(line: 605, column: 2, scope: !1460)
!1568 = !DILocation(line: 601, column: 15, scope: !1420)
!1569 = !DILocation(line: 614, column: 9, scope: !1458)
!1570 = !DILocation(line: 0, scope: !1458)
!1571 = !DILocation(line: 620, column: 20, scope: !1572)
!1572 = distinct !DILexicalBlock(scope: !1458, file: !15, line: 620, column: 7)
!1573 = !DILocation(line: 620, column: 33, scope: !1572)
!1574 = !DILocation(line: 621, column: 26, scope: !1572)
!1575 = !DILocation(line: 621, column: 40, scope: !1572)
!1576 = !DILocation(line: 620, column: 7, scope: !1458)
!1577 = !DILocation(line: 625, column: 26, scope: !1578)
!1578 = distinct !DILexicalBlock(scope: !1572, file: !15, line: 621, column: 64)
!1579 = !DILocation(line: 625, column: 20, scope: !1578)
!1580 = !DILocation(line: 638, column: 34, scope: !1578)
!1581 = !DILocation(line: 639, column: 23, scope: !1578)
!1582 = !DILocation(line: 641, column: 18, scope: !1583)
!1583 = distinct !DILexicalBlock(scope: !1584, file: !15, line: 640, column: 13)
!1584 = distinct !DILexicalBlock(scope: !1585, file: !15, line: 640, column: 4)
!1585 = distinct !DILexicalBlock(scope: !1578, file: !15, line: 640, column: 4)
!1586 = !DILocation(line: 641, column: 15, scope: !1583)
!1587 = !DILocation(line: 643, column: 19, scope: !1588)
!1588 = distinct !DILexicalBlock(scope: !1583, file: !15, line: 643, column: 9)
!1589 = !DILocation(line: 643, column: 9, scope: !1583)
!1590 = !DILocation(line: 645, column: 19, scope: !1583)
!1591 = !DILocation(line: 646, column: 15, scope: !1583)
!1592 = !DILocation(line: 641, column: 40, scope: !1583)
!1593 = distinct !{!1593, !1594, !1595, !366}
!1594 = !DILocation(line: 640, column: 4, scope: !1585)
!1595 = !DILocation(line: 647, column: 4, scope: !1585)
!1596 = !DILocation(line: 0, scope: !1578)
!1597 = !DILocation(line: 0, scope: !1506, inlinedAt: !1598)
!1598 = distinct !DILocation(line: 656, column: 5, scope: !1578)
!1599 = !DILocation(line: 466, column: 17, scope: !1506, inlinedAt: !1598)
!1600 = !DILocation(line: 655, column: 30, scope: !1578)
!1601 = !DILocation(line: 654, column: 4, scope: !1578)
!1602 = !DILocation(line: 654, column: 38, scope: !1578)
!1603 = !DILocation(line: 662, column: 3, scope: !1578)
!1604 = !DILocation(line: 667, column: 35, scope: !1458)
!1605 = !DILocation(line: 668, column: 20, scope: !1458)
!1606 = !DILocation(line: 0, scope: !1506, inlinedAt: !1607)
!1607 = distinct !DILocation(line: 667, column: 11, scope: !1458)
!1608 = !DILocation(line: 466, column: 17, scope: !1506, inlinedAt: !1607)
!1609 = !DILocation(line: 466, column: 42, scope: !1506, inlinedAt: !1607)
!1610 = !DILocation(line: 676, column: 44, scope: !1458)
!1611 = !DILocation(line: 676, column: 23, scope: !1458)
!1612 = !DILocation(line: 677, column: 31, scope: !1458)
!1613 = !DILocation(line: 677, column: 25, scope: !1458)
!1614 = !DILocation(line: 678, column: 18, scope: !1458)
!1615 = !DILocation(line: 679, column: 3, scope: !1458)
!1616 = !DILocation(line: 680, column: 4, scope: !1617)
!1617 = distinct !DILexicalBlock(scope: !1458, file: !15, line: 679, column: 6)
!1618 = !DILocation(line: 680, column: 20, scope: !1617)
!1619 = !DILocation(line: 681, column: 6, scope: !1617)
!1620 = !DILocation(line: 682, column: 14, scope: !1458)
!1621 = !DILocation(line: 682, column: 3, scope: !1617)
!1622 = distinct !{!1622, !1615, !1623, !366}
!1623 = !DILocation(line: 682, column: 19, scope: !1458)
!1624 = !DILocation(line: 687, column: 29, scope: !1458)
!1625 = !DILocation(line: 687, column: 12, scope: !1458)
!1626 = !DILocation(line: 688, column: 3, scope: !1458)
!1627 = !DILocation(line: 688, column: 28, scope: !1458)
!1628 = !DILocation(line: 689, column: 8, scope: !1458)
!1629 = distinct !{!1629, !1626, !1630, !366}
!1630 = !DILocation(line: 689, column: 12, scope: !1458)
!1631 = !DILocation(line: 690, column: 28, scope: !1458)
!1632 = !DILocation(line: 690, column: 21, scope: !1458)
!1633 = !DILocation(line: 691, column: 21, scope: !1458)
!1634 = !DILocation(line: 698, column: 7, scope: !1635)
!1635 = distinct !DILexicalBlock(scope: !1458, file: !15, line: 698, column: 7)
!1636 = !DILocation(line: 698, column: 17, scope: !1635)
!1637 = !DILocation(line: 698, column: 7, scope: !1458)
!1638 = !DILocation(line: 700, column: 3, scope: !1458)
!1639 = !DILocation(line: 700, column: 27, scope: !1458)
!1640 = !DILocation(line: 701, column: 3, scope: !1458)
!1641 = !DILocation(line: 701, column: 10, scope: !1458)
!1642 = !DILocation(line: 701, column: 35, scope: !1458)
!1643 = !DILocation(line: 702, column: 16, scope: !1458)
!1644 = distinct !{!1644, !1640, !1643, !366}
!1645 = distinct !{!1645, !1567, !1646, !366}
!1646 = !DILocation(line: 703, column: 2, scope: !1460)
!1647 = !DILocation(line: 704, column: 1, scope: !1420)
!1648 = !DISubprogram(name: "x86_setup_cpu_features", scope: !292, file: !292, line: 36, type: !1649, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1649 = !DISubroutineType(types: !1650)
!1650 = !{null}
