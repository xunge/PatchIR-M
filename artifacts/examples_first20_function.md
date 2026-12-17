# 前 20 个实例：源代码与 PatchIR 差分

输入：/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/normalized/train.jsonl

范围：function；表达式内联：True。成功 20，失败 0。

源代码 diff 使用数据集 source_diff；PatchIR 由当前二进制重新生成，输入为完整原始 Module，经 LLVM Verifier 验证。module 范围可能包含当前函数以外的变更；function 范围仍包含全局变量差分。相同 Module 对可能对应多条函数实例，因此出现重复结果是正常现象。空 Diff 不代表源码没有变化。

## 实例 1: show_usage

状态：OK

### 源代码 diff

```diff
--- programs/gzip.c
+++ programs/gzip.c
@@ -14,7 +14,7 @@
 "  -f        overwrite existing output files\n"
 "  -h        print this help\n"
 "  -k        don't delete input files\n"
-"  -S SUF    use suffix .SUF instead of .gz\n"
+"  -S SUF    use suffix SUF instead of .gz\n"
 "  -V        show version and legal information\n",
 	program_invocation_name);
 }
```

before Module 路径：

```text
/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/cache/units/1a8de59fca6311c071f0e5e3206200276b08157e3f316d4d963a572d92a6e8d9/unit.ll
```

after Module 路径：

```text
/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/cache/units/f52054ff760eca9dac028aa8e2d0b5f22054a473bde722e33b8810f6f2f2ca8b/unit.ll
```

### PatchIR diff

```diff
MODULE
- @.str = private unnamed_addr constant [3 x i8] c"gz\00", align 1, !dbg !0
+ @.str = private unnamed_addr constant [4 x i8] c".gz\00", align 1, !dbg !0
- @.str.21 = private unnamed_addr constant [39 x i8] c"%s: already has .%s suffix -- skipping\00", align 1, !dbg !104
+ @.str.21 = private unnamed_addr constant [38 x i8] c"%s: already has %s suffix -- skipping\00", align 1, !dbg !104
- @.str.22 = private unnamed_addr constant [85 x i8] c"Refusing to write compressed data to terminal. Use -f to override.\0AFor help, use -h.\00", align 1, !dbg !106
+ @.str.22 = private unnamed_addr constant [85 x i8] c"Refusing to write compressed data to terminal. Use -f to override.\0AFor help, use -h.\00", align 1, !dbg !109
- @.str.23 = private unnamed_addr constant [41 x i8] c"Bug in libdeflate_gzip_compress_bound()!\00", align 1, !dbg !111
+ @.str.23 = private unnamed_addr constant [41 x i8] c"Bug in libdeflate_gzip_compress_bound()!\00", align 1, !dbg !114
- @.str.5 = private unnamed_addr constant [480 x i8] c"Usage: %s [-LEVEL] [-cdfhkV] [-S SUF] FILE...\0ACompress or decompress the specified FILEs.\0A\0AOptions:\0A  -1        fastest (worst) compression\0A  -6        medium compression (default)\0A  -12       slowest (best) compression\0A  -c        write to standard output\0A  -d        decompress\0A  -f        overwrite existing output files\0A  -h        print this help\0A  -k        don't delete input files\0A  -S SUF    use suffix .SUF instead of .gz\0A  -V        show version and legal information\0A\00", align 1, !dbg !27
+ @.str.5 = private unnamed_addr constant [479 x i8] c"Usage: %s [-LEVEL] [-cdfhkV] [-S SUF] FILE...\0ACompress or decompress the specified FILEs.\0A\0AOptions:\0A  -1        fastest (worst) compression\0A  -6        medium compression (default)\0A  -12       slowest (best) compression\0A  -c        write to standard output\0A  -d        decompress\0A  -f        overwrite existing output files\0A  -h        print this help\0A  -k        don't delete input files\0A  -S SUF    use suffix SUF instead of .gz\0A  -V        show version and legal information\0A\00", align 1, !dbg !27
- @.str.7 = private unnamed_addr constant [50 x i8] c"\22%s\22 does not end with the .%s suffix -- skipping\00", align 1, !dbg !37
+ @.str.7 = private unnamed_addr constant [49 x i8] c"\22%s\22 does not end with the %s suffix -- skipping\00", align 1, !dbg !37
```

### 匹配统计

```text
functions_compared=1 functions_added=0 functions_deleted=0 blocks_matched=1 instructions_matched=6 instructions_added=0 instructions_deleted=0 instructions_modified=0 expressions_inlined=0
```

## 实例 2: xclose

状态：OK

### 源代码 diff

```diff
--- programs/prog_util.c
+++ programs/prog_util.c
@@ -2,23 +2,27 @@
 xclose(struct file_stream *strm)
 {
 	int ret = 0;
-	if (strm->fd >= 0 && !strm->is_standard_stream) {
+
+	if (!strm->is_standard_stream) {
 		if (close(strm->fd) != 0) {
 			msg_errno("Error closing %"TS, strm->name);
 			ret = -1;
 		}
 		free(strm->name);
+	}
 
-		if (strm->mmap_mem != NULL) {
+	if (strm->mmap_token != NULL) {
 #ifdef _WIN32
-			UnmapViewOfFile(strm->mmap_mem);
-			CloseHandle((HANDLE)strm->mmap_token);
+		UnmapViewOfFile(strm->mmap_mem);
+		CloseHandle((HANDLE)strm->mmap_token);
 #else
-			munmap(strm->mmap_mem, strm->mmap_size);
+		munmap(strm->mmap_mem, strm->mmap_size);
 #endif
-			strm->mmap_mem = NULL;
-		}
+		strm->mmap_token = NULL;
+	} else {
+		free(strm->mmap_mem);
 	}
+	strm->mmap_mem = NULL;
 	strm->fd = -1;
 	strm->name = NULL;
 	return ret;
```

before Module 路径：

```text
/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/cache/units/7536823bb422d0423eb4c9c7a07505a9ecc0beedd4c58bdf8d87a7ce2bf85264/unit.ll
```

after Module 路径：

```text
/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/cache/units/44e924d7e2d2d127f642fff32b498d84f7d6bea543c59e75a0bc9fa1d881e362/unit.ll
```

### PatchIR diff

```diff
MODULE
+ @.str.21 = private unnamed_addr constant [90 x i8] c"Out of memory!  %s is too large to be processed by this program as currently implemented.\00", align 1, !dbg !112
FUNC @xclose
@@ bb0
-   %5 = getelementptr inbounds %struct.file_stream, ptr %4, i32 0, i32 0
+   %5 = getelementptr inbounds %struct.file_stream, ptr %4, i32 0, i32 2
-   %6 = load i32, ptr %5, align 8
+   %6 = load i8, ptr %5, align 8
-   %7 = icmp sge i32 %6, 0
-   br i1 %7, label %bb1, label %bb7
+   br i1 trunc i8(%6 to i1), label %bb1, label %bb2

@@ bb1
-   %10 = getelementptr inbounds %struct.file_stream, ptr %9, i32 0, i32 2
+   %10 = getelementptr inbounds %struct.file_stream, ptr %9, i32 0, i32 3
-   %11 = load i8, ptr %10, align 8
+   %11 = load ptr, ptr %10, align 8
-   %12 = trunc i8 %11 to i1
-   br i1 %12, label %bb7, label %bb2
+   br i1 icmp ne ptr(%11, null), label %bb5, label %bb6

@@ bb2
-   br i1 %18, label %bb3, label %bb4
+   br i1 %bb4, label %bb3, label %bb4

@@ bb4
-   call void @free(ptr noundef %26) #9
+   call void @free(ptr noundef %26) #10
-   %27 = load ptr, ptr %2, align 8
-   %28 = getelementptr inbounds %struct.file_stream, ptr %27, i32 0, i32 4
-   %29 = load ptr, ptr %28, align 8
-   %30 = icmp ne ptr %29, null
-   br i1 %30, label %bb5, label %bb6
+   br label %bb1

@@ bb5
-   %38 = call i32 @munmap(ptr noundef %34, i64 noundef %37) #9
+   %38 = call i32 @munmap(ptr noundef %38, i64 noundef %37) #10
-   %40 = getelementptr inbounds %struct.file_stream, ptr %39, i32 0, i32 4
+   %40 = getelementptr inbounds %struct.file_stream, ptr %39, i32 0, i32 3
-   br label %bb6
+   br label %bb7

@@ bb6
+   %38 = load ptr, ptr %2, align 8
+   %40 = load ptr, ptr gep inbounds %struct.file_stream = type { i32, ptr, i8, ptr, ptr, i64 }(%38, 0, 4), align 8
+   call void @free(ptr noundef %40) #10

@@ bb7
+   %42 = load ptr, ptr %2, align 8
+   store ptr null, ptr gep inbounds %struct.file_stream = type { i32, ptr, i8, ptr, ptr, i64 }(%42, 0, 4), align 8
```

### 匹配统计

```text
functions_compared=1 functions_added=0 functions_deleted=0 blocks_matched=8 instructions_matched=49 instructions_added=9 instructions_deleted=6 instructions_modified=12 expressions_inlined=4
```

## 实例 3: xclose

状态：OK

### 源代码 diff

```diff
--- programs/prog_util.c
+++ programs/prog_util.c
@@ -2,23 +2,27 @@
 xclose(struct file_stream *strm)
 {
 	int ret = 0;
-	if (strm->fd >= 0 && !strm->is_standard_stream) {
+
+	if (!strm->is_standard_stream) {
 		if (close(strm->fd) != 0) {
 			msg_errno("Error closing %"TS, strm->name);
 			ret = -1;
 		}
 		free(strm->name);
+	}
 
-		if (strm->mmap_mem != NULL) {
+	if (strm->mmap_token != NULL) {
 #ifdef _WIN32
-			UnmapViewOfFile(strm->mmap_mem);
-			CloseHandle((HANDLE)strm->mmap_token);
+		UnmapViewOfFile(strm->mmap_mem);
+		CloseHandle((HANDLE)strm->mmap_token);
 #else
-			munmap(strm->mmap_mem, strm->mmap_size);
+		munmap(strm->mmap_mem, strm->mmap_size);
 #endif
-			strm->mmap_mem = NULL;
-		}
+		strm->mmap_token = NULL;
+	} else {
+		free(strm->mmap_mem);
 	}
+	strm->mmap_mem = NULL;
 	strm->fd = -1;
 	strm->name = NULL;
 	return ret;
```

before Module 路径：

```text
/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/cache/units/1305cc8902554fe816e8c7e5f76353351a1de1282c99b1e8ad398a3ae71ba310/unit.ll
```

after Module 路径：

```text
/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/cache/units/eb01f0f6d2feff83bfc1d1f8a0f8b973324a7eb6f9ab9efa4977b7aff241494a/unit.ll
```

### PatchIR diff

```diff
MODULE
+ @.str.21 = private unnamed_addr constant [90 x i8] c"Out of memory!  %s is too large to be processed by this program as currently implemented.\00", align 1, !dbg !112
FUNC @xclose
@@ bb0
+   tail call void @free(ptr noundef %19) #19
-   %2 = load i32, ptr %0, align 8, !tbaa !145
-   %3 = icmp sgt i32 %2, -1
-   br i1 %3, label %bb1, label %bb6
+   br label %bb6

@@ bb1
-   %6 = load i8, ptr %5, align 8, !tbaa !156, !range !157, !noundef !158
+   %6 = load i8, ptr %5, align 8, !tbaa !150, !range !158, !noundef !159
-   br i1 %7, label %bb2, label %bb6
+   br i1 %7, label %bb2, label %bb4

@@ bb2
+   %6 = load i32, ptr %0, align 8, !tbaa !164
-   %9 = tail call i32 @close(i32 noundef %2) #17
+   %9 = tail call i32 @close(i32 noundef %6) #19
-   br i1 %10, label %bb4, label %bb3
+   br i1 %10, label %bb7, label %bb3

@@ bb3
-   %13 = load ptr, ptr %12, align 8, !tbaa !167
+   %13 = load ptr, ptr %12, align 8, !tbaa !170
-   br label %bb4
+   br label %bb7

@@ bb4
-   %15 = phi i32 [ -1, %11 ], [ 0, %8 ]
+   %15 = phi i32 [ 0, %1 ], [ %13, %12 ]
-   %16 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1
+   %16 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 3
-   %17 = load ptr, ptr %16, align 8, !tbaa !167
+   %17 = load ptr, ptr %16, align 8, !tbaa !178
-   tail call void @free(ptr noundef %17) #17
-   %19 = load ptr, ptr %18, align 8, !tbaa !174
+   %19 = load ptr, ptr %18, align 8, !tbaa !181
-   %20 = icmp eq ptr %19, null
-   br i1 %20, label %bb6, label %bb5
+   br i1 icmp eq ptr(%17, null), label %bb0, label %bb5

@@ bb5
-   %23 = load i64, ptr %22, align 8, !tbaa !179
+   %23 = load i64, ptr %22, align 8, !tbaa !185
-   %24 = tail call i32 @munmap(ptr noundef nonnull %19, i64 noundef %23) #17
+   %24 = tail call i32 @munmap(ptr noundef %19, i64 noundef %23) #19
-   store ptr null, ptr %18, align 8, !tbaa !174
+   store ptr null, ptr %16, align 8, !tbaa !178

@@ bb6
+   store ptr null, ptr gep inbounds %struct.file_stream = type { i32, ptr, i8, ptr, ptr, i64 }(%0, 0, 4), align 8, !tbaa !181
-   %26 = phi i32 [ 0, %4 ], [ %15, %21 ], [ %15, %14 ], [ 0, %1 ]
-   store i32 -1, ptr %0, align 8, !tbaa !145
+   store i32 -1, ptr %0, align 8, !tbaa !164
-   store ptr null, ptr %27, align 8, !tbaa !167
+   store ptr null, ptr %27, align 8, !tbaa !170
-   ret i32 %26
+   ret i32 %15

@@ bb7
+   %13 = phi i32 [ -1, %9 ], [ 0, %5 ]
+   %14 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1
+   %15 = load ptr, ptr %14, align 8, !tbaa !170
+   tail call void @free(ptr noundef %15) #19
+   br label %bb4
```

### 匹配统计

```text
functions_compared=1 functions_added=0 functions_deleted=0 blocks_matched=7 instructions_matched=27 instructions_added=10 instructions_deleted=5 instructions_modified=18 expressions_inlined=2
```

## 实例 4: xclose

状态：OK

### 源代码 diff

```diff
--- programs/prog_util.c
+++ programs/prog_util.c
@@ -2,23 +2,27 @@
 xclose(struct file_stream *strm)
 {
 	int ret = 0;
-	if (strm->fd >= 0 && !strm->is_standard_stream) {
+
+	if (!strm->is_standard_stream) {
 		if (close(strm->fd) != 0) {
 			msg_errno("Error closing %"TS, strm->name);
 			ret = -1;
 		}
 		free(strm->name);
+	}
 
-		if (strm->mmap_mem != NULL) {
+	if (strm->mmap_token != NULL) {
 #ifdef _WIN32
-			UnmapViewOfFile(strm->mmap_mem);
-			CloseHandle((HANDLE)strm->mmap_token);
+		UnmapViewOfFile(strm->mmap_mem);
+		CloseHandle((HANDLE)strm->mmap_token);
 #else
-			munmap(strm->mmap_mem, strm->mmap_size);
+		munmap(strm->mmap_mem, strm->mmap_size);
 #endif
-			strm->mmap_mem = NULL;
-		}
+		strm->mmap_token = NULL;
+	} else {
+		free(strm->mmap_mem);
 	}
+	strm->mmap_mem = NULL;
 	strm->fd = -1;
 	strm->name = NULL;
 	return ret;
```

before Module 路径：

```text
/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/cache/units/fdefa745e57aacfb8e2fbdbe606a59bb88a2ba70991b495845798a2c535046b2/unit.ll
```

after Module 路径：

```text
/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/cache/units/87c38de99f035509a97f1347fa2bf53a6b2037e5d733d81f5573bfd7e68180bf/unit.ll
```

### PatchIR diff

```diff
MODULE
+ @.str.21 = private unnamed_addr constant [90 x i8] c"Out of memory!  %s is too large to be processed by this program as currently implemented.\00", align 1, !dbg !112
FUNC @xclose
@@ bb0
+   tail call void @free(ptr noundef %19) #19
-   %2 = load i32, ptr %0, align 8, !tbaa !145
-   %3 = icmp sgt i32 %2, -1
-   br i1 %3, label %bb1, label %bb6
+   br label %bb6

@@ bb1
-   %6 = load i8, ptr %5, align 8, !tbaa !156, !range !157, !noundef !158
+   %6 = load i8, ptr %5, align 8, !tbaa !150, !range !158, !noundef !159
-   br i1 %7, label %bb2, label %bb6
+   br i1 %7, label %bb2, label %bb4

@@ bb2
+   %6 = load i32, ptr %0, align 8, !tbaa !164
-   %9 = tail call i32 @close(i32 noundef %2) #17
+   %9 = tail call i32 @close(i32 noundef %6) #19
-   br i1 %10, label %bb4, label %bb3
+   br i1 %10, label %bb7, label %bb3

@@ bb3
-   %13 = load ptr, ptr %12, align 8, !tbaa !167
+   %13 = load ptr, ptr %12, align 8, !tbaa !170
-   br label %bb4
+   br label %bb7

@@ bb4
-   %15 = phi i32 [ -1, %11 ], [ 0, %8 ]
+   %15 = phi i32 [ 0, %1 ], [ %13, %12 ]
-   %16 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1
+   %16 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 3
-   %17 = load ptr, ptr %16, align 8, !tbaa !167
+   %17 = load ptr, ptr %16, align 8, !tbaa !178
-   tail call void @free(ptr noundef %17) #17
-   %19 = load ptr, ptr %18, align 8, !tbaa !174
+   %19 = load ptr, ptr %18, align 8, !tbaa !181
-   %20 = icmp eq ptr %19, null
-   br i1 %20, label %bb6, label %bb5
+   br i1 icmp eq ptr(%17, null), label %bb0, label %bb5

@@ bb5
-   %23 = load i64, ptr %22, align 8, !tbaa !179
+   %23 = load i64, ptr %22, align 8, !tbaa !185
-   %24 = tail call i32 @munmap(ptr noundef nonnull %19, i64 noundef %23) #17
+   %24 = tail call i32 @munmap(ptr noundef %19, i64 noundef %23) #19
-   store ptr null, ptr %18, align 8, !tbaa !174
+   store ptr null, ptr %16, align 8, !tbaa !178

@@ bb6
+   store ptr null, ptr gep inbounds %struct.file_stream = type { i32, ptr, i8, ptr, ptr, i64 }(%0, 0, 4), align 8, !tbaa !181
-   %26 = phi i32 [ 0, %4 ], [ %15, %21 ], [ %15, %14 ], [ 0, %1 ]
-   store i32 -1, ptr %0, align 8, !tbaa !145
+   store i32 -1, ptr %0, align 8, !tbaa !164
-   store ptr null, ptr %27, align 8, !tbaa !167
+   store ptr null, ptr %27, align 8, !tbaa !170
-   ret i32 %26
+   ret i32 %15

@@ bb7
+   %13 = phi i32 [ -1, %9 ], [ 0, %5 ]
+   %14 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1
+   %15 = load ptr, ptr %14, align 8, !tbaa !170
+   tail call void @free(ptr noundef %15) #19
+   br label %bb4
```

### 匹配统计

```text
functions_compared=1 functions_added=0 functions_deleted=0 blocks_matched=7 instructions_matched=27 instructions_added=10 instructions_deleted=5 instructions_modified=18 expressions_inlined=2
```

## 实例 5: xclose

状态：OK

### 源代码 diff

```diff
--- programs/prog_util.c
+++ programs/prog_util.c
@@ -2,23 +2,27 @@
 xclose(struct file_stream *strm)
 {
 	int ret = 0;
-	if (strm->fd >= 0 && !strm->is_standard_stream) {
+
+	if (!strm->is_standard_stream) {
 		if (close(strm->fd) != 0) {
 			msg_errno("Error closing %"TS, strm->name);
 			ret = -1;
 		}
 		free(strm->name);
+	}
 
-		if (strm->mmap_mem != NULL) {
+	if (strm->mmap_token != NULL) {
 #ifdef _WIN32
-			UnmapViewOfFile(strm->mmap_mem);
-			CloseHandle((HANDLE)strm->mmap_token);
+		UnmapViewOfFile(strm->mmap_mem);
+		CloseHandle((HANDLE)strm->mmap_token);
 #else
-			munmap(strm->mmap_mem, strm->mmap_size);
+		munmap(strm->mmap_mem, strm->mmap_size);
 #endif
-			strm->mmap_mem = NULL;
-		}
+		strm->mmap_token = NULL;
+	} else {
+		free(strm->mmap_mem);
 	}
+	strm->mmap_mem = NULL;
 	strm->fd = -1;
 	strm->name = NULL;
 	return ret;
```

before Module 路径：

```text
/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/cache/units/f63480271ab181d5df7b74563c9b2b5d616d356998b03fdc6f6a6ef66c5ce0c2/unit.ll
```

after Module 路径：

```text
/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/cache/units/c4d7929a5648bd53d045284cff2e63a392133ec427a0ce83e9351666b7922bc8/unit.ll
```

### PatchIR diff

```diff
MODULE
+ @.str.21 = private unnamed_addr constant [90 x i8] c"Out of memory!  %s is too large to be processed by this program as currently implemented.\00", align 1, !dbg !112
FUNC @xclose
@@ bb0
+   tail call void @free(ptr noundef %19) #19
-   %2 = load i32, ptr %0, align 8, !tbaa !145
-   %3 = icmp sgt i32 %2, -1
-   br i1 %3, label %bb1, label %bb6
+   br label %bb6

@@ bb1
-   %6 = load i8, ptr %5, align 8, !tbaa !156, !range !157, !noundef !158
+   %6 = load i8, ptr %5, align 8, !tbaa !150, !range !158, !noundef !159
-   br i1 %7, label %bb2, label %bb6
+   br i1 %7, label %bb2, label %bb4

@@ bb2
+   %6 = load i32, ptr %0, align 8, !tbaa !164
-   %9 = tail call i32 @close(i32 noundef %2) #17
+   %9 = tail call i32 @close(i32 noundef %6) #19
-   br i1 %10, label %bb4, label %bb3
+   br i1 %10, label %bb7, label %bb3

@@ bb3
-   %13 = load ptr, ptr %12, align 8, !tbaa !167
+   %13 = load ptr, ptr %12, align 8, !tbaa !170
-   br label %bb4
+   br label %bb7

@@ bb4
-   %15 = phi i32 [ -1, %11 ], [ 0, %8 ]
+   %15 = phi i32 [ 0, %1 ], [ %13, %12 ]
-   %16 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1
+   %16 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 3
-   %17 = load ptr, ptr %16, align 8, !tbaa !167
+   %17 = load ptr, ptr %16, align 8, !tbaa !178
-   tail call void @free(ptr noundef %17) #17
-   %19 = load ptr, ptr %18, align 8, !tbaa !174
+   %19 = load ptr, ptr %18, align 8, !tbaa !181
-   %20 = icmp eq ptr %19, null
-   br i1 %20, label %bb6, label %bb5
+   br i1 icmp eq ptr(%17, null), label %bb0, label %bb5

@@ bb5
-   %23 = load i64, ptr %22, align 8, !tbaa !179
+   %23 = load i64, ptr %22, align 8, !tbaa !185
-   %24 = tail call i32 @munmap(ptr noundef nonnull %19, i64 noundef %23) #17
+   %24 = tail call i32 @munmap(ptr noundef %19, i64 noundef %23) #19
-   store ptr null, ptr %18, align 8, !tbaa !174
+   store ptr null, ptr %16, align 8, !tbaa !178

@@ bb6
+   store ptr null, ptr gep inbounds %struct.file_stream = type { i32, ptr, i8, ptr, ptr, i64 }(%0, 0, 4), align 8, !tbaa !181
-   %26 = phi i32 [ 0, %4 ], [ %15, %21 ], [ %15, %14 ], [ 0, %1 ]
-   store i32 -1, ptr %0, align 8, !tbaa !145
+   store i32 -1, ptr %0, align 8, !tbaa !164
-   store ptr null, ptr %27, align 8, !tbaa !167
+   store ptr null, ptr %27, align 8, !tbaa !170
-   ret i32 %26
+   ret i32 %15

@@ bb7
+   %13 = phi i32 [ -1, %9 ], [ 0, %5 ]
+   %14 = getelementptr inbounds %struct.file_stream, ptr %0, i64 0, i32 1
+   %15 = load ptr, ptr %14, align 8, !tbaa !170
+   tail call void @free(ptr noundef %15) #19
+   br label %bb4
```

### 匹配统计

```text
functions_compared=1 functions_added=0 functions_deleted=0 blocks_matched=7 instructions_matched=27 instructions_added=10 instructions_deleted=5 instructions_modified=18 expressions_inlined=2
```

## 实例 6: xread

状态：OK

### 源代码 diff

```diff
--- programs/prog_util.c
+++ programs/prog_util.c
@@ -9,6 +9,8 @@
 		if (res == 0)
 			break;
 		if (res < 0) {
+			if (errno == EAGAIN || errno == EINTR)
+				continue;
 			msg_errno("Error reading from %"TS, strm->name);
 			return -1;
 		}
```

before Module 路径：

```text
/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/cache/units/9b02c767d83a7e76af79fafe744c96da4837e90e075594ef06c948d64321d3fa/unit.ll
```

after Module 路径：

```text
/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/cache/units/7536823bb422d0423eb4c9c7a07505a9ecc0beedd4c58bdf8d87a7ce2bf85264/unit.ll
```

### PatchIR diff

```diff
FUNC @xread
@@ bb7
-   br i1 %34, label %bb8, label %bb9
+   br i1 %34, label %bb12, label %bb9

@@ bb12
+   %36 = call ptr @__errno_location() #9
+   %37 = load i32, ptr %36, align 4
+   %38 = icmp eq i32 %37, 11
+   br i1 %38, label %bb14, label %bb13

@@ bb13
+   %40 = call ptr @__errno_location() #9
+   %41 = load i32, ptr %40, align 4
+   %42 = icmp eq i32 %41, 4
+   br i1 %42, label %bb14, label %bb8

@@ bb14
+   br label %bb1, !llvm.loop !184
```

### 匹配统计

```text
functions_compared=1 functions_added=0 functions_deleted=0 blocks_matched=12 instructions_matched=60 instructions_added=9 instructions_deleted=0 instructions_modified=1 expressions_inlined=0
```

## 实例 7: xread

状态：OK

### 源代码 diff

```diff
--- programs/prog_util.c
+++ programs/prog_util.c
@@ -9,6 +9,8 @@
 		if (res == 0)
 			break;
 		if (res < 0) {
+			if (errno == EAGAIN || errno == EINTR)
+				continue;
 			msg_errno("Error reading from %"TS, strm->name);
 			return -1;
 		}
```

before Module 路径：

```text
/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/cache/units/ed5e3aa1ae1cdf7399673d29ee296de8c88b8ff8c42015345fe3d73367fca9a5/unit.ll
```

after Module 路径：

```text
/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/cache/units/1305cc8902554fe816e8c7e5f76353351a1de1282c99b1e8ad398a3ae71ba310/unit.ll
```

### PatchIR diff

```diff
FUNC @xread
@@ bb1
-   %6 = phi ptr [ %1, %3 ], [ %22, %21 ]
+   %6 = phi i64 [ %2, %5 ], [ %23, %28 ]
-   %7 = phi i64 [ %2, %3 ], [ %23, %21 ]
+   %7 = phi ptr [ %1, %5 ], [ %22, %28 ]
+   %10 = load i32, ptr %0, align 8, !tbaa !155
+   %11 = tail call i64 @llvm.umin.i64(i64 %6, i64 2147483647)
+   %12 = tail call i64 @read(i32 noundef %10, ptr noundef %7, i64 noundef %11) #17
-   %8 = icmp eq i64 %7, 0
+   %8 = icmp eq i64 %12, 0
-   br i1 %8, label %bb7, label %bb2
+   br i1 %8, label %bb6, label %bb3

@@ bb2
-   %10 = load i32, ptr %0, align 8, !tbaa !156
-   %11 = tail call i64 @llvm.umin.i64(i64 %7, i64 2147483647)
-   %12 = tail call i64 @read(i32 noundef %10, ptr noundef %6, i64 noundef %11) #17
-   %13 = icmp eq i64 %12, 0
+   %13 = icmp eq i64 %2, 0
-   br i1 %13, label %bb6, label %bb3
+   br i1 %13, label %bb7, label %bb0

@@ bb3
-   br i1 %15, label %bb4, label %bb5
+   br i1 %15, label %bb9, label %bb5

@@ bb4
-   %17 = load ptr, ptr %4, align 8, !tbaa !175
+   %17 = load ptr, ptr %4, align 8, !tbaa !181

@@ bb5
-   %19 = getelementptr inbounds i8, ptr %6, i64 %12
+   %19 = getelementptr inbounds i8, ptr %7, i64 %12
-   %20 = sub i64 %7, %12
+   %20 = sub i64 %6, %12

@@ bb6
-   %22 = phi ptr [ %6, %16 ], [ %19, %18 ], [ %6, %9 ]
+   %22 = phi ptr [ %7, %19 ], [ %19, %21 ], [ %7, %7 ], [ %7, %16 ], [ %7, %16 ]
-   %23 = phi i64 [ %7, %16 ], [ %20, %18 ], [ %7, %9 ]
+   %23 = phi i64 [ %6, %19 ], [ %20, %21 ], [ %6, %7 ], [ %6, %16 ], [ %6, %16 ]
-   %24 = phi i32 [ 1, %16 ], [ 0, %18 ], [ 3, %9 ]
+   %24 = phi i32 [ 1, %19 ], [ 0, %21 ], [ 3, %7 ], [ 2, %16 ], [ 2, %16 ]
-   switch i32 %24, label %bb8 [
    i32 0, label %bb1
    i32 3, label %bb7
  ], !llvm.loop !181
+   switch i32 %24, label %bb8 [
    i32 0, label %bb10
    i32 3, label %bb7
    i32 2, label %bb10
  ]

@@ bb7
-   %26 = phi i64 [ %23, %21 ], [ 0, %5 ]
+   %26 = phi i64 [ 0, %3 ], [ 0, %28 ], [ %23, %24 ]

@@ bb8
-   %29 = phi i64 [ %27, %25 ], [ -1, %21 ]
+   %29 = phi i64 [ %27, %30 ], [ -1, %24 ]

@@ bb9
+   %17 = tail call ptr @__errno_location() #18
+   %18 = load i32, ptr %17, align 4, !tbaa !175
+   switch i32 %18, label %bb4 [
    i32 11, label %bb6
    i32 4, label %bb6
  ], !llvm.loop !177

@@ bb10
+   %29 = icmp eq i64 %23, 0
+   br i1 %29, label %bb7, label %bb1, !llvm.loop !177
```

### 匹配统计

```text
functions_compared=1 functions_added=0 functions_deleted=0 blocks_matched=9 instructions_matched=25 instructions_added=8 instructions_deleted=3 instructions_modified=16 expressions_inlined=0
```

## 实例 8: xread

状态：OK

### 源代码 diff

```diff
--- programs/prog_util.c
+++ programs/prog_util.c
@@ -9,6 +9,8 @@
 		if (res == 0)
 			break;
 		if (res < 0) {
+			if (errno == EAGAIN || errno == EINTR)
+				continue;
 			msg_errno("Error reading from %"TS, strm->name);
 			return -1;
 		}
```

before Module 路径：

```text
/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/cache/units/c75f7e771d02cc01422903f66cd810f39da58d499498d232b1f961fd3c228fba/unit.ll
```

after Module 路径：

```text
/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/cache/units/fdefa745e57aacfb8e2fbdbe606a59bb88a2ba70991b495845798a2c535046b2/unit.ll
```

### PatchIR diff

```diff
FUNC @xread
@@ bb1
-   %6 = phi i64 [ %19, %17 ], [ %2, %3 ]
+   %6 = phi i64 [ %25, %23 ], [ %2, %3 ]
-   %7 = phi ptr [ %18, %17 ], [ %1, %3 ]
+   %7 = phi ptr [ %24, %23 ], [ %1, %3 ]

@@ bb2
-   br i1 %13, label %bb3, label %bb4
+   br i1 %13, label %bb7, label %bb4

@@ bb3
-   %16 = load ptr, ptr %15, align 8, !tbaa !174
+   %16 = load ptr, ptr %15, align 8, !tbaa !180

@@ bb4
-   %20 = icmp eq i64 %19, 0
-   br i1 %20, label %bb5, label %bb1
+   br label %bb8

@@ bb5
-   %22 = phi i64 [ 0, %3 ], [ %6, %5 ], [ 0, %17 ]
+   %22 = phi i64 [ 0, %3 ], [ %6, %5 ], [ 0, %23 ]

@@ bb6
-   %25 = phi i64 [ %23, %21 ], [ -1, %14 ]
+   %25 = phi i64 [ %23, %27 ], [ -1, %17 ]

@@ bb7
+   %15 = tail call ptr @__errno_location() #18
+   %16 = load i32, ptr %15, align 4, !tbaa !175
+   switch i32 %16, label %bb3 [
    i32 11, label %bb8
    i32 4, label %bb8
  ], !llvm.loop !177

@@ bb8
+   %24 = phi ptr [ %18, %20 ], [ %7, %14 ], [ %7, %14 ]
+   %25 = phi i64 [ %19, %20 ], [ %6, %14 ], [ %6, %14 ]
+   %26 = icmp eq i64 %25, 0
+   br i1 %26, label %bb5, label %bb1
```

### 匹配统计

```text
functions_compared=1 functions_added=0 functions_deleted=0 blocks_matched=7 instructions_matched=23 instructions_added=7 instructions_deleted=1 instructions_modified=7 expressions_inlined=0
```

## 实例 9: xread

状态：OK

### 源代码 diff

```diff
--- programs/prog_util.c
+++ programs/prog_util.c
@@ -9,6 +9,8 @@
 		if (res == 0)
 			break;
 		if (res < 0) {
+			if (errno == EAGAIN || errno == EINTR)
+				continue;
 			msg_errno("Error reading from %"TS, strm->name);
 			return -1;
 		}
```

before Module 路径：

```text
/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/cache/units/32e3a8f50ec57d269e6eb220aa131fcbe960f6fe6a6cd50e093d832cf0179266/unit.ll
```

after Module 路径：

```text
/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/cache/units/f63480271ab181d5df7b74563c9b2b5d616d356998b03fdc6f6a6ef66c5ce0c2/unit.ll
```

### PatchIR diff

```diff
FUNC @xread
@@ bb1
-   %6 = phi i64 [ %19, %17 ], [ %2, %3 ]
+   %6 = phi i64 [ %25, %23 ], [ %2, %3 ]
-   %7 = phi ptr [ %18, %17 ], [ %1, %3 ]
+   %7 = phi ptr [ %24, %23 ], [ %1, %3 ]

@@ bb2
-   br i1 %13, label %bb3, label %bb4
+   br i1 %13, label %bb7, label %bb4

@@ bb3
-   %16 = load ptr, ptr %15, align 8, !tbaa !174
+   %16 = load ptr, ptr %15, align 8, !tbaa !180

@@ bb4
-   %20 = icmp eq i64 %19, 0
-   br i1 %20, label %bb5, label %bb1
+   br label %bb8

@@ bb5
-   %22 = phi i64 [ 0, %3 ], [ %6, %5 ], [ 0, %17 ]
+   %22 = phi i64 [ 0, %3 ], [ %6, %5 ], [ 0, %23 ]

@@ bb6
-   %25 = phi i64 [ %23, %21 ], [ -1, %14 ]
+   %25 = phi i64 [ %23, %27 ], [ -1, %17 ]

@@ bb7
+   %15 = tail call ptr @__errno_location() #18
+   %16 = load i32, ptr %15, align 4, !tbaa !175
+   switch i32 %16, label %bb3 [
    i32 11, label %bb8
    i32 4, label %bb8
  ], !llvm.loop !177

@@ bb8
+   %24 = phi ptr [ %18, %20 ], [ %7, %14 ], [ %7, %14 ]
+   %25 = phi i64 [ %19, %20 ], [ %6, %14 ], [ %6, %14 ]
+   %26 = icmp eq i64 %25, 0
+   br i1 %26, label %bb5, label %bb1
```

### 匹配统计

```text
functions_compared=1 functions_added=0 functions_deleted=0 blocks_matched=7 instructions_matched=23 instructions_added=7 instructions_deleted=1 instructions_modified=7 expressions_inlined=0
```

## 实例 10: xopen_for_read

状态：OK

### 源代码 diff

```diff
--- programs/prog_util.c
+++ programs/prog_util.c
@@ -1,5 +1,5 @@
 int
-xopen_for_read(const tchar *path, struct file_stream *strm)
+xopen_for_read(const tchar *path, bool symlink_ok, struct file_stream *strm)
 {
 	strm->mmap_mem = NULL;
 
@@ -19,7 +19,8 @@
 	if (strm->name == NULL)
 		return -1;
 
-	strm->fd = topen(path, O_RDONLY | O_BINARY | O_NOFOLLOW | O_SEQUENTIAL);
+	strm->fd = topen(path, O_RDONLY | O_BINARY |
+			 (symlink_ok ? 0 : O_NOFOLLOW) | O_SEQUENTIAL);
 	if (strm->fd < 0) {
 		msg_errno("Can't open %"TS" for reading", strm->name);
 		free(strm->name);
```

before Module 路径：

```text
/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/cache/units/4f4026d14a2c4d166df7b83d5547926242b89a083197ba19d5a133a2b1cd5ebc/unit.ll
```

after Module 路径：

```text
/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/cache/units/9b02c767d83a7e76af79fafe744c96da4837e90e075594ef06c948d64321d3fa/unit.ll
```

### PatchIR diff

```diff
FUNC @xopen_for_read
- signature i32 (ptr, ptr)
+ signature i32 (ptr, i1, ptr)
@@ bb0
+   %4 = alloca i32, align 4
-   %3 = alloca i32, align 4
+   %3 = alloca ptr, align 8
-   %4 = alloca ptr, align 8
+   %4 = alloca i8, align 1
-   store ptr %0, ptr %4, align 8
+   store ptr %0, ptr %3, align 8
+   store i8 zext i1(%1 to i8), ptr %4, align 1
-   store ptr %1, ptr %5, align 8
+   store ptr %2, ptr %5, align 8
-   %8 = load ptr, ptr %4, align 8
+   %8 = load ptr, ptr %3, align 8

@@ bb1
-   store i32 0, ptr %3, align 4
+   store i32 0, ptr %4, align 4

@@ bb2
-   %20 = load ptr, ptr %4, align 8
+   %20 = load ptr, ptr %3, align 8

@@ bb3
-   store i32 -1, ptr %3, align 4
+   store i32 -1, ptr %4, align 4

@@ bb4
-   %30 = load ptr, ptr %4, align 8
+   %30 = load ptr, ptr %3, align 8
+   %34 = load i8, ptr %4, align 1
+   %35 = trunc i8 %34 to i1
+   %36 = zext i1 %35 to i64
-   %31 = call i32 (ptr, i32, ...) @open64(ptr noundef %30, i32 noundef 131072)
+   %31 = call i32 (ptr, i32, ...) @open64(ptr noundef %30, i32 noundef or i32(or i32(0, %37), 0))

@@ bb5
-   store i32 -1, ptr %3, align 4
+   store i32 -1, ptr %4, align 4

@@ bb6
-   store i32 0, ptr %3, align 4
+   store i32 0, ptr %4, align 4

@@ bb7
-   %47 = load i32, ptr %3, align 4
+   %47 = load i32, ptr %4, align 4
```

### 匹配统计

```text
functions_compared=1 functions_added=0 functions_deleted=0 blocks_matched=8 instructions_matched=61 instructions_added=9 instructions_deleted=0 instructions_modified=13 expressions_inlined=4
```

## 实例 11: xopen_for_read

状态：OK

### 源代码 diff

```diff
--- programs/prog_util.c
+++ programs/prog_util.c
@@ -1,5 +1,5 @@
 int
-xopen_for_read(const tchar *path, struct file_stream *strm)
+xopen_for_read(const tchar *path, bool symlink_ok, struct file_stream *strm)
 {
 	strm->mmap_mem = NULL;
 
@@ -19,7 +19,8 @@
 	if (strm->name == NULL)
 		return -1;
 
-	strm->fd = topen(path, O_RDONLY | O_BINARY | O_NOFOLLOW | O_SEQUENTIAL);
+	strm->fd = topen(path, O_RDONLY | O_BINARY |
+			 (symlink_ok ? 0 : O_NOFOLLOW) | O_SEQUENTIAL);
 	if (strm->fd < 0) {
 		msg_errno("Can't open %"TS" for reading", strm->name);
 		free(strm->name);
```

before Module 路径：

```text
/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/cache/units/bb0b9d9a56ae228630db84336197cd4d1fa701446d3d9b8e09495978c6321dd9/unit.ll
```

after Module 路径：

```text
/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/cache/units/ed5e3aa1ae1cdf7399673d29ee296de8c88b8ff8c42015345fe3d73367fca9a5/unit.ll
```

### PatchIR diff

```diff
FUNC @xopen_for_read
- signature i32 (ptr, ptr)
+ signature i32 (ptr, i1, ptr)
@@ bb0
-   %3 = getelementptr inbounds %struct.file_stream, ptr %1, i64 0, i32 4
+   %3 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 4
-   store ptr null, ptr %3, align 8, !tbaa !145
+   store ptr null, ptr %3, align 8, !tbaa !146
-   %5 = getelementptr inbounds %struct.file_stream, ptr %1, i64 0, i32 2
+   %5 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 2

@@ bb1
-   store i8 1, ptr %5, align 8, !tbaa !158
+   store i8 1, ptr %5, align 8, !tbaa !159
-   %7 = getelementptr inbounds %struct.file_stream, ptr %1, i64 0, i32 1
+   %7 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 1
-   store ptr @.str.1, ptr %7, align 8, !tbaa !161
+   store ptr @.str.1, ptr %7, align 8, !tbaa !162
-   store i32 0, ptr %1, align 8, !tbaa !163
+   store i32 0, ptr %2, align 8, !tbaa !164

@@ bb2
-   store i8 0, ptr %5, align 8, !tbaa !158
+   store i8 0, ptr %5, align 8, !tbaa !159
-   %14 = and i1 %13, %12
+   %14 = and i1 %12, %12

@@ bb4
-   %18 = phi ptr [ %16, %15 ], [ %11, %8 ]
+   %18 = phi ptr [ %16, %16 ], [ %11, %9 ]

@@ bb6
-   store i8 34, ptr %18, align 1, !tbaa !197
+   store i8 34, ptr %18, align 1, !tbaa !198
-   store i8 34, ptr %24, align 1, !tbaa !197
+   store i8 34, ptr %24, align 1, !tbaa !198
-   store i8 0, ptr %25, align 1, !tbaa !197
+   store i8 0, ptr %25, align 1, !tbaa !198

@@ bb7
-   %27 = phi ptr [ %18, %21 ], [ null, %20 ]
+   %27 = phi ptr [ %18, %22 ], [ null, %21 ]
-   %28 = getelementptr inbounds %struct.file_stream, ptr %1, i64 0, i32 1
+   %28 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 1
-   store ptr %27, ptr %28, align 8, !tbaa !161
+   store ptr %27, ptr %28, align 8, !tbaa !162

@@ bb8
-   %31 = tail call i32 (ptr, i32, ...) @open64(ptr noundef nonnull %0, i32 noundef 131072) #19
+   %31 = tail call i32 (ptr, i32, ...) @open64(ptr noundef nonnull %0, i32 noundef select i1(%1, 0, 131072)) #19
-   store i32 %31, ptr %1, align 8, !tbaa !163
+   store i32 %31, ptr %2, align 8, !tbaa !164

@@ bb9
-   %34 = load ptr, ptr %28, align 8, !tbaa !161
+   %34 = load ptr, ptr %28, align 8, !tbaa !162
-   %35 = load ptr, ptr %28, align 8, !tbaa !161
+   %35 = load ptr, ptr %28, align 8, !tbaa !162

@@ bb10
-   %37 = phi i32 [ 0, %6 ], [ -1, %33 ], [ -1, %26 ], [ 0, %30 ]
+   %37 = phi i32 [ 0, %7 ], [ -1, %35 ], [ -1, %27 ], [ 0, %31 ]
```

### 匹配统计

```text
functions_compared=1 functions_added=0 functions_deleted=0 blocks_matched=11 instructions_matched=50 instructions_added=1 instructions_deleted=0 instructions_modified=21 expressions_inlined=1
```

## 实例 12: xopen_for_read

状态：OK

### 源代码 diff

```diff
--- programs/prog_util.c
+++ programs/prog_util.c
@@ -1,5 +1,5 @@
 int
-xopen_for_read(const tchar *path, struct file_stream *strm)
+xopen_for_read(const tchar *path, bool symlink_ok, struct file_stream *strm)
 {
 	strm->mmap_mem = NULL;
 
@@ -19,7 +19,8 @@
 	if (strm->name == NULL)
 		return -1;
 
-	strm->fd = topen(path, O_RDONLY | O_BINARY | O_NOFOLLOW | O_SEQUENTIAL);
+	strm->fd = topen(path, O_RDONLY | O_BINARY |
+			 (symlink_ok ? 0 : O_NOFOLLOW) | O_SEQUENTIAL);
 	if (strm->fd < 0) {
 		msg_errno("Can't open %"TS" for reading", strm->name);
 		free(strm->name);
```

before Module 路径：

```text
/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/cache/units/52b6d862ee313a3c9161ee78394b92b46e8cf865230e6fa5b9706b3f1f874a9d/unit.ll
```

after Module 路径：

```text
/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/cache/units/c75f7e771d02cc01422903f66cd810f39da58d499498d232b1f961fd3c228fba/unit.ll
```

### PatchIR diff

```diff
FUNC @xopen_for_read
- signature i32 (ptr, ptr)
+ signature i32 (ptr, i1, ptr)
@@ bb0
-   %3 = getelementptr inbounds %struct.file_stream, ptr %1, i64 0, i32 4
+   %3 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 4
-   store ptr null, ptr %3, align 8, !tbaa !145
+   store ptr null, ptr %3, align 8, !tbaa !146
-   %5 = getelementptr inbounds %struct.file_stream, ptr %1, i64 0, i32 2
+   %5 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 2

@@ bb1
-   store i8 1, ptr %5, align 8, !tbaa !158
+   store i8 1, ptr %5, align 8, !tbaa !159
-   %7 = getelementptr inbounds %struct.file_stream, ptr %1, i64 0, i32 1
+   %7 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 1
-   store ptr @.str.1, ptr %7, align 8, !tbaa !161
+   store ptr @.str.1, ptr %7, align 8, !tbaa !162
-   store i32 0, ptr %1, align 8, !tbaa !163
+   store i32 0, ptr %2, align 8, !tbaa !164

@@ bb2
-   store i8 0, ptr %5, align 8, !tbaa !158
+   store i8 0, ptr %5, align 8, !tbaa !159
-   %14 = and i1 %13, %12
+   %14 = and i1 %12, %12

@@ bb4
-   %18 = phi ptr [ %16, %15 ], [ %11, %8 ]
+   %18 = phi ptr [ %16, %16 ], [ %11, %9 ]

@@ bb5
-   %21 = getelementptr inbounds %struct.file_stream, ptr %1, i64 0, i32 1
+   %21 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 1
-   store ptr null, ptr %21, align 8, !tbaa !161
+   store ptr null, ptr %21, align 8, !tbaa !162

@@ bb6
-   store i8 34, ptr %18, align 1, !tbaa !199
+   store i8 34, ptr %18, align 1, !tbaa !200
-   store i8 34, ptr %25, align 1, !tbaa !199
+   store i8 34, ptr %25, align 1, !tbaa !200
-   store i8 0, ptr %26, align 1, !tbaa !199
+   store i8 0, ptr %26, align 1, !tbaa !200
-   %27 = getelementptr inbounds %struct.file_stream, ptr %1, i64 0, i32 1
+   %27 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 1
-   store ptr %18, ptr %27, align 8, !tbaa !161
+   store ptr %18, ptr %27, align 8, !tbaa !162
-   %28 = tail call i32 (ptr, i32, ...) @open64(ptr noundef nonnull %0, i32 noundef 131072) #19
+   %28 = tail call i32 (ptr, i32, ...) @open64(ptr noundef nonnull %0, i32 noundef select i1(%1, 0, 131072)) #19
-   store i32 %28, ptr %1, align 8, !tbaa !163
+   store i32 %28, ptr %2, align 8, !tbaa !164

@@ bb7
-   %31 = load ptr, ptr %27, align 8, !tbaa !161
+   %31 = load ptr, ptr %27, align 8, !tbaa !162
-   %32 = load ptr, ptr %27, align 8, !tbaa !161
+   %32 = load ptr, ptr %27, align 8, !tbaa !162

@@ bb8
-   %34 = phi i32 [ 0, %6 ], [ -1, %30 ], [ 0, %22 ], [ -1, %20 ]
+   %34 = phi i32 [ 0, %7 ], [ -1, %32 ], [ 0, %23 ], [ -1, %21 ]
```

### 匹配统计

```text
functions_compared=1 functions_added=0 functions_deleted=0 blocks_matched=9 instructions_matched=48 instructions_added=1 instructions_deleted=0 instructions_modified=22 expressions_inlined=1
```

## 实例 13: xopen_for_read

状态：OK

### 源代码 diff

```diff
--- programs/prog_util.c
+++ programs/prog_util.c
@@ -1,5 +1,5 @@
 int
-xopen_for_read(const tchar *path, struct file_stream *strm)
+xopen_for_read(const tchar *path, bool symlink_ok, struct file_stream *strm)
 {
 	strm->mmap_mem = NULL;
 
@@ -19,7 +19,8 @@
 	if (strm->name == NULL)
 		return -1;
 
-	strm->fd = topen(path, O_RDONLY | O_BINARY | O_NOFOLLOW | O_SEQUENTIAL);
+	strm->fd = topen(path, O_RDONLY | O_BINARY |
+			 (symlink_ok ? 0 : O_NOFOLLOW) | O_SEQUENTIAL);
 	if (strm->fd < 0) {
 		msg_errno("Can't open %"TS" for reading", strm->name);
 		free(strm->name);
```

before Module 路径：

```text
/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/cache/units/7087fc5c83178899656b46945f57a8d0395a5f1692615eedb14d41eef2892664/unit.ll
```

after Module 路径：

```text
/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/cache/units/32e3a8f50ec57d269e6eb220aa131fcbe960f6fe6a6cd50e093d832cf0179266/unit.ll
```

### PatchIR diff

```diff
FUNC @xopen_for_read
- signature i32 (ptr, ptr)
+ signature i32 (ptr, i1, ptr)
@@ bb0
-   %3 = getelementptr inbounds %struct.file_stream, ptr %1, i64 0, i32 4
+   %3 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 4
-   store ptr null, ptr %3, align 8, !tbaa !145
+   store ptr null, ptr %3, align 8, !tbaa !146
-   %5 = getelementptr inbounds %struct.file_stream, ptr %1, i64 0, i32 2
+   %5 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 2

@@ bb1
-   store i8 1, ptr %5, align 8, !tbaa !158
+   store i8 1, ptr %5, align 8, !tbaa !159
-   %7 = getelementptr inbounds %struct.file_stream, ptr %1, i64 0, i32 1
+   %7 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 1
-   store ptr @.str.1, ptr %7, align 8, !tbaa !161
+   store ptr @.str.1, ptr %7, align 8, !tbaa !162
-   store i32 0, ptr %1, align 8, !tbaa !163
+   store i32 0, ptr %2, align 8, !tbaa !164

@@ bb2
-   store i8 0, ptr %5, align 8, !tbaa !158
+   store i8 0, ptr %5, align 8, !tbaa !159
-   %14 = and i1 %13, %12
+   %14 = and i1 %12, %12

@@ bb4
-   %18 = phi ptr [ %16, %15 ], [ %11, %8 ]
+   %18 = phi ptr [ %16, %16 ], [ %11, %9 ]

@@ bb5
-   %21 = getelementptr inbounds %struct.file_stream, ptr %1, i64 0, i32 1
+   %21 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 1
-   store ptr null, ptr %21, align 8, !tbaa !161
+   store ptr null, ptr %21, align 8, !tbaa !162

@@ bb6
-   store i8 34, ptr %18, align 1, !tbaa !199
+   store i8 34, ptr %18, align 1, !tbaa !200
-   store i8 34, ptr %25, align 1, !tbaa !199
+   store i8 34, ptr %25, align 1, !tbaa !200
-   store i8 0, ptr %26, align 1, !tbaa !199
+   store i8 0, ptr %26, align 1, !tbaa !200
-   %27 = getelementptr inbounds %struct.file_stream, ptr %1, i64 0, i32 1
+   %27 = getelementptr inbounds %struct.file_stream, ptr %2, i64 0, i32 1
-   store ptr %18, ptr %27, align 8, !tbaa !161
+   store ptr %18, ptr %27, align 8, !tbaa !162
-   %28 = tail call i32 (ptr, i32, ...) @open64(ptr noundef nonnull %0, i32 noundef 131072) #19
+   %28 = tail call i32 (ptr, i32, ...) @open64(ptr noundef nonnull %0, i32 noundef select i1(%1, 0, 131072)) #19
-   store i32 %28, ptr %1, align 8, !tbaa !163
+   store i32 %28, ptr %2, align 8, !tbaa !164

@@ bb7
-   %31 = load ptr, ptr %27, align 8, !tbaa !161
+   %31 = load ptr, ptr %27, align 8, !tbaa !162
-   %32 = load ptr, ptr %27, align 8, !tbaa !161
+   %32 = load ptr, ptr %27, align 8, !tbaa !162

@@ bb8
-   %34 = phi i32 [ 0, %6 ], [ -1, %30 ], [ 0, %22 ], [ -1, %20 ]
+   %34 = phi i32 [ 0, %7 ], [ -1, %32 ], [ 0, %23 ], [ -1, %21 ]
```

### 匹配统计

```text
functions_compared=1 functions_added=0 functions_deleted=0 blocks_matched=9 instructions_matched=48 instructions_added=1 instructions_deleted=0 instructions_modified=22 expressions_inlined=1
```

## 实例 14: xopen_for_write

状态：OK

### 源代码 diff

```diff
--- programs/prog_util.c
+++ programs/prog_util.c
@@ -31,8 +31,8 @@
 		}
 		if (!overwrite) {
 			if (!isatty(STDERR_FILENO) || !isatty(STDIN_FILENO)) {
-				msg("%"TS" already exists; use -f to overwrite",
-				    strm->name);
+				warn("%"TS" already exists; use -f to overwrite",
+				     strm->name);
 				ret = -2; /* warning only */
 				goto err;
 			}
```

before Module 路径：

```text
/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/cache/units/d00ab9f9dc1d48994f2425074a1b6f17305a790c10d2082a86a8d53d28edaddb/unit.ll
```

after Module 路径：

```text
/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/cache/units/990c28f121e4e794aa6b4af355880201dbf65f3a7448f2a562a536c88b814af4/unit.ll
```

### PatchIR diff

```diff
MODULE
- @.str = private unnamed_addr constant [14 x i8] c"Out of memory\00", align 1, !dbg !0
+ @.str = private unnamed_addr constant [14 x i8] c"Out of memory\00", align 1, !dbg !7
- @.str.18 = private unnamed_addr constant [5 x i8] c"%s: \00", align 1, !dbg !90
+ @.str.18 = private unnamed_addr constant [5 x i8] c"%s: \00", align 1, !dbg !94
- @.str.19 = private unnamed_addr constant [6 x i8] c": %s\0A\00", align 1, !dbg !95
+ @.str.19 = private unnamed_addr constant [6 x i8] c": %s\0A\00", align 1, !dbg !99
- @.str.20 = private unnamed_addr constant [2 x i8] c"\0A\00", align 1, !dbg !100
+ @.str.20 = private unnamed_addr constant [2 x i8] c"\0A\00", align 1, !dbg !104
- @.str.21 = private unnamed_addr constant [90 x i8] c"Out of memory!  %s is too large to be processed by this program as currently implemented.\00", align 1, !dbg !105
+ @.str.21 = private unnamed_addr constant [90 x i8] c"Out of memory!  %s is too large to be processed by this program as currently implemented.\00", align 1, !dbg !109
- @prog_invocation_name = global ptr null, align 8, !dbg !7
+ @prog_invocation_name = global ptr null, align 8, !dbg !90
+ @suppress_warnings = global i8 0, align 1, !dbg !0
FUNC @xopen_for_write
@@ bb11
-   call void (ptr, ...) @msg(ptr noundef @.str.5, ptr noundef %65)
+   call void (ptr, ...) @warn(ptr noundef @.str.5, ptr noundef %65)
```

### 匹配统计

```text
functions_compared=1 functions_added=0 functions_deleted=0 blocks_matched=21 instructions_matched=112 instructions_added=0 instructions_deleted=0 instructions_modified=1 expressions_inlined=0
```

## 实例 15: xopen_for_write

状态：OK

### 源代码 diff

```diff
--- programs/prog_util.c
+++ programs/prog_util.c
@@ -31,8 +31,8 @@
 		}
 		if (!overwrite) {
 			if (!isatty(STDERR_FILENO) || !isatty(STDIN_FILENO)) {
-				msg("%"TS" already exists; use -f to overwrite",
-				    strm->name);
+				warn("%"TS" already exists; use -f to overwrite",
+				     strm->name);
 				ret = -2; /* warning only */
 				goto err;
 			}
```

before Module 路径：

```text
/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/cache/units/bad0b0d77447ed5f5c2e3b04b0313bad8e23c53b6fd93b3ac754b619accc92fe/unit.ll
```

after Module 路径：

```text
/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/cache/units/c0845b533f4dd73fcba8418caa26dcdff3e1b69b1853276a8d5cb7bdc56f2b59/unit.ll
```

### PatchIR diff

```diff
MODULE
- @.str = private unnamed_addr constant [14 x i8] c"Out of memory\00", align 1, !dbg !0
+ @.str = private unnamed_addr constant [14 x i8] c"Out of memory\00", align 1, !dbg !7
- @.str.18 = private unnamed_addr constant [5 x i8] c"%s: \00", align 1, !dbg !90
+ @.str.18 = private unnamed_addr constant [5 x i8] c"%s: \00", align 1, !dbg !94
- @.str.19 = private unnamed_addr constant [6 x i8] c": %s\0A\00", align 1, !dbg !95
+ @.str.19 = private unnamed_addr constant [6 x i8] c": %s\0A\00", align 1, !dbg !99
- @.str.21 = private unnamed_addr constant [90 x i8] c"Out of memory!  %s is too large to be processed by this program as currently implemented.\00", align 1, !dbg !105
+ @.str.21 = private unnamed_addr constant [90 x i8] c"Out of memory!  %s is too large to be processed by this program as currently implemented.\00", align 1, !dbg !109
- @prog_invocation_name = local_unnamed_addr global ptr null, align 8, !dbg !7
+ @prog_invocation_name = local_unnamed_addr global ptr null, align 8, !dbg !90
+ @suppress_warnings = local_unnamed_addr global i8 0, align 1, !dbg !0
FUNC @xopen_for_write
@@ bb1
-   store i8 1, ptr %6, align 8, !tbaa !153
+   store i8 1, ptr %6, align 8, !tbaa !155
-   store ptr @.str.3, ptr %8, align 8, !tbaa !163
+   store ptr @.str.3, ptr %8, align 8, !tbaa !165
-   store i32 1, ptr %2, align 8, !tbaa !165
+   store i32 1, ptr %2, align 8, !tbaa !167

@@ bb2
-   store i8 0, ptr %6, align 8, !tbaa !153
+   store i8 0, ptr %6, align 8, !tbaa !155

@@ bb6
-   store i8 34, ptr %19, align 1, !tbaa !199
+   store i8 34, ptr %19, align 1, !tbaa !201
-   store i8 34, ptr %25, align 1, !tbaa !199
+   store i8 34, ptr %25, align 1, !tbaa !201
-   store i8 0, ptr %26, align 1, !tbaa !199
+   store i8 0, ptr %26, align 1, !tbaa !201

@@ bb7
-   store ptr %28, ptr %29, align 8, !tbaa !163
+   store ptr %28, ptr %29, align 8, !tbaa !165

@@ bb8
-   store i32 %32, ptr %2, align 8, !tbaa !165
+   store i32 %32, ptr %2, align 8, !tbaa !167

@@ bb9
-   %36 = load i32, ptr %35, align 4, !tbaa !221
+   %36 = load i32, ptr %35, align 4, !tbaa !223

@@ bb10
-   %39 = load ptr, ptr %29, align 8, !tbaa !163
+   %39 = load ptr, ptr %29, align 8, !tbaa !165

@@ bb14
-   %48 = load ptr, ptr %29, align 8, !tbaa !163
+   %48 = load ptr, ptr %29, align 8, !tbaa !165
-   tail call void (ptr, ...) @msg(ptr noundef nonnull @.str.5, ptr noundef %48)
+   tail call void (ptr, ...) @warn(ptr noundef nonnull @.str.5, ptr noundef %48)

@@ bb15
-   %50 = load ptr, ptr @stderr, align 8, !tbaa !241
+   %50 = load ptr, ptr @stderr, align 8, !tbaa !243
-   %51 = load ptr, ptr @prog_invocation_name, align 8, !tbaa !241
+   %51 = load ptr, ptr @prog_invocation_name, align 8, !tbaa !243
-   %52 = load ptr, ptr %29, align 8, !tbaa !163
+   %52 = load ptr, ptr %29, align 8, !tbaa !165
-   %54 = load ptr, ptr @stdin, align 8, !tbaa !241
+   %54 = load ptr, ptr @stdin, align 8, !tbaa !243

@@ bb18
-   %62 = load ptr, ptr %29, align 8, !tbaa !163
+   %62 = load ptr, ptr %29, align 8, !tbaa !165

@@ bb19
-   %65 = load ptr, ptr %29, align 8, !tbaa !163
+   %65 = load ptr, ptr %29, align 8, !tbaa !165
```

### 匹配统计

```text
functions_compared=1 functions_added=0 functions_deleted=0 blocks_matched=21 instructions_matched=82 instructions_added=0 instructions_deleted=0 instructions_modified=19 expressions_inlined=0
```

## 实例 16: xopen_for_write

状态：OK

### 源代码 diff

```diff
--- programs/prog_util.c
+++ programs/prog_util.c
@@ -31,8 +31,8 @@
 		}
 		if (!overwrite) {
 			if (!isatty(STDERR_FILENO) || !isatty(STDIN_FILENO)) {
-				msg("%"TS" already exists; use -f to overwrite",
-				    strm->name);
+				warn("%"TS" already exists; use -f to overwrite",
+				     strm->name);
 				ret = -2; /* warning only */
 				goto err;
 			}
```

before Module 路径：

```text
/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/cache/units/4f1c581bf84a6d0cec712d40aa7d85786d4448c232c7639543316a53fa72ae2f/unit.ll
```

after Module 路径：

```text
/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/cache/units/2f4ed2b9d8dd2e5a5e5b5431bc28eb34505c27a230a6b2b7d0500e3a0b30f7a5/unit.ll
```

### PatchIR diff

```diff
MODULE
- @.str = private unnamed_addr constant [14 x i8] c"Out of memory\00", align 1, !dbg !0
+ @.str = private unnamed_addr constant [14 x i8] c"Out of memory\00", align 1, !dbg !7
- @.str.18 = private unnamed_addr constant [5 x i8] c"%s: \00", align 1, !dbg !90
+ @.str.18 = private unnamed_addr constant [5 x i8] c"%s: \00", align 1, !dbg !94
- @.str.19 = private unnamed_addr constant [6 x i8] c": %s\0A\00", align 1, !dbg !95
+ @.str.19 = private unnamed_addr constant [6 x i8] c": %s\0A\00", align 1, !dbg !99
- @.str.21 = private unnamed_addr constant [90 x i8] c"Out of memory!  %s is too large to be processed by this program as currently implemented.\00", align 1, !dbg !105
+ @.str.21 = private unnamed_addr constant [90 x i8] c"Out of memory!  %s is too large to be processed by this program as currently implemented.\00", align 1, !dbg !109
- @prog_invocation_name = local_unnamed_addr global ptr null, align 8, !dbg !7
+ @prog_invocation_name = local_unnamed_addr global ptr null, align 8, !dbg !90
+ @suppress_warnings = local_unnamed_addr global i8 0, align 1, !dbg !0
FUNC @xopen_for_write
@@ bb1
-   store i8 1, ptr %6, align 8, !tbaa !153
+   store i8 1, ptr %6, align 8, !tbaa !155
-   store ptr @.str.3, ptr %8, align 8, !tbaa !163
+   store ptr @.str.3, ptr %8, align 8, !tbaa !165
-   store i32 1, ptr %2, align 8, !tbaa !165
+   store i32 1, ptr %2, align 8, !tbaa !167

@@ bb2
-   store i8 0, ptr %6, align 8, !tbaa !153
+   store i8 0, ptr %6, align 8, !tbaa !155

@@ bb5
-   store ptr null, ptr %22, align 8, !tbaa !163
+   store ptr null, ptr %22, align 8, !tbaa !165

@@ bb6
-   store i8 34, ptr %19, align 1, !tbaa !201
+   store i8 34, ptr %19, align 1, !tbaa !203
-   store i8 34, ptr %26, align 1, !tbaa !201
+   store i8 34, ptr %26, align 1, !tbaa !203
-   store i8 0, ptr %27, align 1, !tbaa !201
+   store i8 0, ptr %27, align 1, !tbaa !203
-   store ptr %19, ptr %28, align 8, !tbaa !163
+   store ptr %19, ptr %28, align 8, !tbaa !165

@@ bb7
-   store i32 %30, ptr %2, align 8, !tbaa !165
+   store i32 %30, ptr %2, align 8, !tbaa !167

@@ bb8
-   %34 = load i32, ptr %33, align 4, !tbaa !217
+   %34 = load i32, ptr %33, align 4, !tbaa !219

@@ bb9
-   %37 = load ptr, ptr %28, align 8, !tbaa !163
+   %37 = load ptr, ptr %28, align 8, !tbaa !165

@@ bb13
-   %46 = load ptr, ptr %28, align 8, !tbaa !163
+   %46 = load ptr, ptr %28, align 8, !tbaa !165
-   tail call void (ptr, ...) @msg(ptr noundef nonnull @.str.5, ptr noundef %46)
+   tail call void (ptr, ...) @warn(ptr noundef nonnull @.str.5, ptr noundef %46)

@@ bb14
-   %48 = load ptr, ptr @stderr, align 8, !tbaa !237
+   %48 = load ptr, ptr @stderr, align 8, !tbaa !239
-   %49 = load ptr, ptr @prog_invocation_name, align 8, !tbaa !237
+   %49 = load ptr, ptr @prog_invocation_name, align 8, !tbaa !239
-   %50 = load ptr, ptr %28, align 8, !tbaa !163
+   %50 = load ptr, ptr %28, align 8, !tbaa !165
-   %52 = load ptr, ptr @stdin, align 8, !tbaa !237
+   %52 = load ptr, ptr @stdin, align 8, !tbaa !239

@@ bb17
-   %60 = load ptr, ptr %28, align 8, !tbaa !163
+   %60 = load ptr, ptr %28, align 8, !tbaa !165

@@ bb18
-   %64 = load ptr, ptr %62, align 8, !tbaa !163
+   %64 = load ptr, ptr %62, align 8, !tbaa !165
```

### 匹配统计

```text
functions_compared=1 functions_added=0 functions_deleted=0 blocks_matched=20 instructions_matched=82 instructions_added=0 instructions_deleted=0 instructions_modified=20 expressions_inlined=0
```

## 实例 17: xopen_for_write

状态：OK

### 源代码 diff

```diff
--- programs/prog_util.c
+++ programs/prog_util.c
@@ -31,8 +31,8 @@
 		}
 		if (!overwrite) {
 			if (!isatty(STDERR_FILENO) || !isatty(STDIN_FILENO)) {
-				msg("%"TS" already exists; use -f to overwrite",
-				    strm->name);
+				warn("%"TS" already exists; use -f to overwrite",
+				     strm->name);
 				ret = -2; /* warning only */
 				goto err;
 			}
```

before Module 路径：

```text
/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/cache/units/b19540a8dc636b0b4c5a1350c96f7f2f446ab4562f1ff3ac847c44a758068036/unit.ll
```

after Module 路径：

```text
/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/cache/units/4a2a4189ab49fdde8f3ca9395cac57f2aa4942acf16a6fc115185e2c51e90f23/unit.ll
```

### PatchIR diff

```diff
MODULE
- @.str = private unnamed_addr constant [14 x i8] c"Out of memory\00", align 1, !dbg !0
+ @.str = private unnamed_addr constant [14 x i8] c"Out of memory\00", align 1, !dbg !7
- @.str.18 = private unnamed_addr constant [5 x i8] c"%s: \00", align 1, !dbg !90
+ @.str.18 = private unnamed_addr constant [5 x i8] c"%s: \00", align 1, !dbg !94
- @.str.19 = private unnamed_addr constant [6 x i8] c": %s\0A\00", align 1, !dbg !95
+ @.str.19 = private unnamed_addr constant [6 x i8] c": %s\0A\00", align 1, !dbg !99
- @.str.21 = private unnamed_addr constant [90 x i8] c"Out of memory!  %s is too large to be processed by this program as currently implemented.\00", align 1, !dbg !105
+ @.str.21 = private unnamed_addr constant [90 x i8] c"Out of memory!  %s is too large to be processed by this program as currently implemented.\00", align 1, !dbg !109
- @prog_invocation_name = local_unnamed_addr global ptr null, align 8, !dbg !7
+ @prog_invocation_name = local_unnamed_addr global ptr null, align 8, !dbg !90
+ @suppress_warnings = local_unnamed_addr global i8 0, align 1, !dbg !0
FUNC @xopen_for_write
@@ bb1
-   store i8 1, ptr %6, align 8, !tbaa !153
+   store i8 1, ptr %6, align 8, !tbaa !155
-   store ptr @.str.3, ptr %8, align 8, !tbaa !163
+   store ptr @.str.3, ptr %8, align 8, !tbaa !165
-   store i32 1, ptr %2, align 8, !tbaa !165
+   store i32 1, ptr %2, align 8, !tbaa !167

@@ bb2
-   store i8 0, ptr %6, align 8, !tbaa !153
+   store i8 0, ptr %6, align 8, !tbaa !155

@@ bb5
-   store ptr null, ptr %22, align 8, !tbaa !163
+   store ptr null, ptr %22, align 8, !tbaa !165

@@ bb6
-   store i8 34, ptr %19, align 1, !tbaa !201
+   store i8 34, ptr %19, align 1, !tbaa !203
-   store i8 34, ptr %26, align 1, !tbaa !201
+   store i8 34, ptr %26, align 1, !tbaa !203
-   store i8 0, ptr %27, align 1, !tbaa !201
+   store i8 0, ptr %27, align 1, !tbaa !203
-   store ptr %19, ptr %28, align 8, !tbaa !163
+   store ptr %19, ptr %28, align 8, !tbaa !165

@@ bb7
-   store i32 %30, ptr %2, align 8, !tbaa !165
+   store i32 %30, ptr %2, align 8, !tbaa !167

@@ bb8
-   %34 = load i32, ptr %33, align 4, !tbaa !218
+   %34 = load i32, ptr %33, align 4, !tbaa !220

@@ bb10
-   store i32 %40, ptr %2, align 8, !tbaa !165
+   store i32 %40, ptr %2, align 8, !tbaa !167

@@ bb11
-   %44 = load i32, ptr %43, align 4, !tbaa !218
+   %44 = load i32, ptr %43, align 4, !tbaa !220

@@ bb12
-   %47 = load ptr, ptr %28, align 8, !tbaa !163
+   %47 = load ptr, ptr %28, align 8, !tbaa !165

@@ bb15
-   %55 = load ptr, ptr %28, align 8, !tbaa !163
+   %55 = load ptr, ptr %28, align 8, !tbaa !165
-   tail call void (ptr, ...) @msg(ptr noundef nonnull @.str.5, ptr noundef %55)
+   tail call void (ptr, ...) @warn(ptr noundef nonnull @.str.5, ptr noundef %55)

@@ bb16
-   %57 = load ptr, ptr @stderr, align 8, !tbaa !241
+   %57 = load ptr, ptr @stderr, align 8, !tbaa !243
-   %58 = load ptr, ptr @prog_invocation_name, align 8, !tbaa !241
+   %58 = load ptr, ptr @prog_invocation_name, align 8, !tbaa !243
-   %59 = load ptr, ptr %28, align 8, !tbaa !163
+   %59 = load ptr, ptr %28, align 8, !tbaa !165
-   %61 = load ptr, ptr @stdin, align 8, !tbaa !241
+   %61 = load ptr, ptr @stdin, align 8, !tbaa !243

@@ bb19
-   %69 = load ptr, ptr %28, align 8, !tbaa !163
+   %69 = load ptr, ptr %28, align 8, !tbaa !165

@@ bb20
-   %73 = load ptr, ptr %71, align 8, !tbaa !163
+   %73 = load ptr, ptr %71, align 8, !tbaa !165
```

### 匹配统计

```text
functions_compared=1 functions_added=0 functions_deleted=0 blocks_matched=22 instructions_matched=92 instructions_added=0 instructions_deleted=0 instructions_modified=22 expressions_inlined=0
```

## 实例 18: build_decode_table

状态：OK

### 源代码 diff

```diff
--- src/deflate_decompress.c
+++ src/deflate_decompress.c
@@ -27,6 +27,19 @@
 		len_counts[len] = 0;
 	for (sym = 0; sym < num_syms; sym++)
 		len_counts[lens[sym]]++;
+
+	/* Sort the symbols primarily by increasing codeword length and
+	 * secondarily by increasing symbol value.  */
+
+	/* Initialize 'offsets' so that offsets[len] is the number of codewords
+	 * shorter than 'len' bits, including length 0.  */
+	offsets[0] = 0;
+	for (len = 0; len < max_codeword_len; len++)
+		offsets[len + 1] = offsets[len] + len_counts[len];
+
+	/* Use the 'offsets' array to sort the symbols.  */
+	for (sym = 0; sym < num_syms; sym++)
+		sorted_syms[offsets[lens[sym]]++] = sym;
 
 	/* It is already guaranteed that all lengths are <= max_codeword_len,
 	 * but it cannot be assumed they form a complete prefix code.  A
@@ -71,19 +84,6 @@
 		    len_counts[1] != 1)
 			return false;
 	}
-
-	/* Sort the symbols primarily by increasing codeword length and
-	 * secondarily by increasing symbol value.  */
-
-	/* Initialize 'offsets' so that offsets[len] is the number of codewords
-	 * shorter than 'len' bits, including length 0.  */
-	offsets[0] = 0;
-	for (len = 0; len < max_codeword_len; len++)
-		offsets[len + 1] = offsets[len] + len_counts[len];
-
-	/* Use the 'offsets' array to sort the symbols.  */
-	for (sym = 0; sym < num_syms; sym++)
-		sorted_syms[offsets[lens[sym]]++] = sym;
 
 	/* Generate the decode table entries.  Since we process codewords from
 	 * shortest to longest, the main portion of the decode table is filled
```

before Module 路径：

```text
/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/cache/units/312fdc118321a1b47c900d56dc32f4bf520c95f8806fed593904cf6af90a1013/unit.ll
```

after Module 路径：

```text
/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/cache/units/bab4cd8c3edd9175390757a875e9b6612faaeccd426ae7324143afd65146acc6/unit.ll
```

### PatchIR diff

```diff
FUNC @build_decode_table
@@ bb5
-   br i1 %78, label %bb6, label %bb8
+   br i1 %78, label %bb6, label %bb25

@@ bb8
-   br label %bb9
+   br label %bb30

@@ bb9
-   %97 = icmp ule i32 %95, %96
+   %97 = icmp ult i32 %95, %96
-   br i1 %97, label %bb10, label %bb14
+   br i1 %97, label %bb27, label %bb11

@@ bb10
-   br i1 %115, label %bb11, label %bb12
+   br i1 %115, label %bb20, label %bb12

@@ bb11
-   store i1 false, ptr %14, align 1
+   store i32 0, ptr %26, align 4
-   br label %bb56
+   br label %bb26

@@ bb12
-   br label %bb13
+   br label %bb28

@@ bb13
-   br label %bb9, !llvm.loop !257
+   br label %bb9, !llvm.loop !256

@@ bb14
-   br i1 %128, label %bb15, label %bb25
+   br i1 %128, label %bb15, label %bb33

@@ bb17
-   br label %bb18
+   br label %bb32

@@ bb18
-   %149 = load i32, ptr %37, align 4
+   %149 = load i32, ptr %26, align 4
-   store i32 %150, ptr %37, align 4
+   store i32 %150, ptr %26, align 4
-   br label %bb16, !llvm.loop !294
+   br label %bb26, !llvm.loop !275

@@ bb19
-   br i1 %155, label %bb20, label %bb21
+   br i1 %155, label %bb29, label %bb21

@@ bb20
-   store i1 true, ptr %14, align 1
+   store i1 false, ptr %14, align 1

@@ bb24
-   br label %bb25
+   br label %bb33

@@ bb25
-   br label %bb26
+   br label %bb9

@@ bb26
-   %175 = load i32, ptr %25, align 4
+   %175 = load i32, ptr %26, align 4
-   %176 = load i32, ptr %20, align 4
+   %176 = load i32, ptr %17, align 4
-   br i1 %177, label %bb27, label %bb29
+   br i1 %177, label %bb31, label %bb8

@@ bb27
-   br label %bb28
+   br label %bb13

@@ bb28
-   br label %bb26, !llvm.loop !336
+   br label %bb30, !llvm.loop !299

@@ bb29
-   store i32 0, ptr %26, align 4
+   store i1 true, ptr %14, align 1
-   br label %bb30
+   br label %bb56

@@ bb30
-   %203 = load i32, ptr %26, align 4
+   %203 = load i32, ptr %25, align 4
-   %204 = load i32, ptr %17, align 4
+   %204 = load i32, ptr %20, align 4
-   %205 = icmp ult i32 %203, %204
+   %205 = icmp ule i32 %203, %204
-   br i1 %205, label %bb31, label %bb33
+   br i1 %205, label %bb10, label %bb14

@@ bb31
-   br label %bb32
+   br label %bb18

@@ bb32
-   %223 = load i32, ptr %26, align 4
+   %223 = load i32, ptr %37, align 4
-   store i32 %224, ptr %26, align 4
+   store i32 %224, ptr %37, align 4
-   br label %bb30, !llvm.loop !355
+   br label %bb16, !llvm.loop !336
```

### 匹配统计

```text
functions_compared=1 functions_added=0 functions_deleted=0 blocks_matched=57 instructions_matched=456 instructions_added=0 instructions_deleted=0 instructions_modified=33 expressions_inlined=0
```

## 实例 19: build_decode_table

状态：OK

### 源代码 diff

```diff
--- src/deflate_decompress.c
+++ src/deflate_decompress.c
@@ -27,6 +27,19 @@
 		len_counts[len] = 0;
 	for (sym = 0; sym < num_syms; sym++)
 		len_counts[lens[sym]]++;
+
+	/* Sort the symbols primarily by increasing codeword length and
+	 * secondarily by increasing symbol value.  */
+
+	/* Initialize 'offsets' so that offsets[len] is the number of codewords
+	 * shorter than 'len' bits, including length 0.  */
+	offsets[0] = 0;
+	for (len = 0; len < max_codeword_len; len++)
+		offsets[len + 1] = offsets[len] + len_counts[len];
+
+	/* Use the 'offsets' array to sort the symbols.  */
+	for (sym = 0; sym < num_syms; sym++)
+		sorted_syms[offsets[lens[sym]]++] = sym;
 
 	/* It is already guaranteed that all lengths are <= max_codeword_len,
 	 * but it cannot be assumed they form a complete prefix code.  A
@@ -71,19 +84,6 @@
 		    len_counts[1] != 1)
 			return false;
 	}
-
-	/* Sort the symbols primarily by increasing codeword length and
-	 * secondarily by increasing symbol value.  */
-
-	/* Initialize 'offsets' so that offsets[len] is the number of codewords
-	 * shorter than 'len' bits, including length 0.  */
-	offsets[0] = 0;
-	for (len = 0; len < max_codeword_len; len++)
-		offsets[len + 1] = offsets[len] + len_counts[len];
-
-	/* Use the 'offsets' array to sort the symbols.  */
-	for (sym = 0; sym < num_syms; sym++)
-		sorted_syms[offsets[lens[sym]]++] = sym;
 
 	/* Generate the decode table entries.  Since we process codewords from
 	 * shortest to longest, the main portion of the decode table is filled
```

before Module 路径：

```text
/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/cache/units/81700d7babcbeb906317952dc92921a5936df78bd50e430907daada22251812f/unit.ll
```

after Module 路径：

```text
/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/cache/units/e9d9ee7eacf1fc6bfd6af495fa4f2eb4015d399756e858b22db4c389269a30ac/unit.ll
```

### PatchIR diff

```diff
FUNC @build_decode_table
@@ bb0
+   %8 = add i32 %5, 1
-   tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 2 dereferenceable(1) %6, i8 0, i64 %11, i1 false), !tbaa !296
+   tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 2 dereferenceable(1) %6, i8 0, i64 %11, i1 false), !tbaa !297
-   %12 = add i32 %5, 1
-   %13 = shl nuw nsw i32 %12, 1
+   %13 = shl nuw nsw i32 %8, 1
-   %15 = zext i32 %12 to i64
+   %15 = zext i32 %8 to i64
-   br i1 %19, label %bb2, label %bb1
+   br i1 %19, label %bb13, label %bb1

@@ bb2
-   %23 = icmp eq i32 %5, 0
+   %23 = icmp eq i32 %2, 0
-   br i1 %23, label %bb7, label %bb3
+   br i1 %23, label %bb15, label %bb16

@@ bb3
-   %25 = add i32 %5, 1
-   %26 = zext i32 %25 to i64
+   %26 = zext i16 %106 to i32
-   br label %bb6
+   br label %bb22

@@ bb4
-   %28 = phi i64 [ 0, %20 ], [ %35, %27 ]
+   %28 = phi i64 [ 0, %20 ], [ %35, %22 ]
-   %30 = load i8, ptr %29, align 1, !tbaa !314
+   %30 = load i8, ptr %29, align 1, !tbaa !310
-   %33 = load i16, ptr %32, align 2, !tbaa !296
+   %33 = load i16, ptr %32, align 2, !tbaa !297
-   store i16 %34, ptr %32, align 2, !tbaa !296
+   store i16 %34, ptr %32, align 2, !tbaa !297
-   br i1 %36, label %bb2, label %bb4, !llvm.loop !318
+   br i1 %36, label %bb13, label %bb4, !llvm.loop !314

@@ bb5
-   %39 = icmp eq i64 %38, %26
+   %39 = icmp eq i64 %38, %115
-   br i1 %39, label %bb7, label %bb6, !llvm.loop !322
+   br i1 %39, label %bb7, label %bb6, !llvm.loop !347

@@ bb6
-   %41 = phi i64 [ 1, %24 ], [ %38, %37 ]
+   %41 = phi i64 [ 1, %52 ], [ %38, %67 ]
-   %42 = phi i32 [ 1, %24 ], [ %47, %37 ]
+   %42 = phi i32 [ 1, %52 ], [ %47, %67 ]
-   %45 = load i16, ptr %44, align 2, !tbaa !296
+   %45 = load i16, ptr %44, align 2, !tbaa !297
-   br i1 %48, label %bb35, label %bb5, !prof !331
+   br i1 %48, label %bb35, label %bb5, !prof !356

@@ bb7
-   %50 = phi i32 [ 1, %22 ], [ %47, %37 ]
+   %50 = phi i32 [ 1, %50 ], [ %47, %67 ]
-   br i1 %51, label %bb13, label %bb8, !prof !334
+   br i1 %51, label %bb19, label %bb8, !prof !359

@@ bb8
-   %53 = load i32, ptr %3, align 4, !tbaa !336
+   %53 = load i32, ptr %3, align 4, !tbaa !361

@@ bb10
-   %61 = phi i64 [ 0, %52 ], [ %63, %60 ]
+   %61 = phi i64 [ 0, %82 ], [ %63, %90 ]
-   store i32 %55, ptr %62, align 4, !tbaa !336
+   store i32 %55, ptr %62, align 4, !tbaa !361
-   br i1 %64, label %bb9, label %bb10, !llvm.loop !360
+   br i1 %64, label %bb9, label %bb10, !llvm.loop !385

@@ bb12
-   %71 = load i16, ptr %70, align 2, !tbaa !296
+   %71 = load i16, ptr %70, align 2, !tbaa !297
-   br i1 %72, label %bb13, label %bb35
+   br i1 %72, label %bb19, label %bb35

@@ bb13
-   %74 = phi i1 [ %59, %69 ], [ undef, %49 ]
-   store i16 0, ptr %16, align 2, !tbaa !296
+   store i16 0, ptr %16, align 2, !tbaa !297
-   br i1 %75, label %bb15, label %bb14
+   br i1 %75, label %bb2, label %bb14

@@ bb15
-   %80 = icmp eq i32 %2, 0
+   %80 = icmp eq i32 %5, 0
-   br i1 %80, label %bb19, label %bb16
+   br i1 %80, label %bb7, label %bb21

@@ bb17
-   %84 = phi i16 [ %78, %76 ], [ %88, %83 ]
+   %84 = phi i16 [ %78, %34 ], [ %88, %41 ]
-   %85 = phi i64 [ 0, %76 ], [ %89, %83 ]
+   %85 = phi i64 [ 0, %34 ], [ %89, %41 ]
-   %87 = load i16, ptr %86, align 2, !tbaa !296
+   %87 = load i16, ptr %86, align 2, !tbaa !297
-   store i16 %88, ptr %90, align 2, !tbaa !296
+   store i16 %88, ptr %90, align 2, !tbaa !297
-   br i1 %91, label %bb15, label %bb17, !llvm.loop !383
+   br i1 %91, label %bb2, label %bb17, !llvm.loop !331

@@ bb18
-   %93 = phi i64 [ 0, %81 ], [ %103, %92 ]
+   %93 = phi i64 [ 0, %39 ], [ %103, %54 ]
-   %96 = load i8, ptr %95, align 1, !tbaa !314
+   %96 = load i8, ptr %95, align 1, !tbaa !310
-   %99 = load i16, ptr %98, align 2, !tbaa !296
+   %99 = load i16, ptr %98, align 2, !tbaa !297
-   store i16 %100, ptr %98, align 2, !tbaa !296
+   store i16 %100, ptr %98, align 2, !tbaa !297
-   store i16 %94, ptr %102, align 2, !tbaa !296
+   store i16 %94, ptr %102, align 2, !tbaa !297
-   br i1 %104, label %bb19, label %bb18, !llvm.loop !392
+   br i1 %104, label %bb15, label %bb18, !llvm.loop !344

@@ bb19
+   %104 = phi i1 [ %59, %99 ], [ undef, %79 ]
-   %106 = load i16, ptr %16, align 2, !tbaa !296
+   %106 = load i16, ptr %16, align 2, !tbaa !297

@@ bb20
-   %108 = phi i32 [ 1, %105 ], [ %113, %107 ]
+   %108 = phi i32 [ 1, %103 ], [ %113, %106 ]
-   %109 = zext i32 %108 to i64
+   %109 = zext i32 %109 to i64
-   %110 = getelementptr inbounds i16, ptr %6, i64 %109
+   %110 = getelementptr inbounds i16, ptr %6, i64 %110
-   %111 = load i16, ptr %110, align 2, !tbaa !296
+   %111 = load i16, ptr %111, align 2, !tbaa !297
-   %112 = icmp eq i16 %111, 0
+   %112 = icmp eq i16 %112, 0
-   br i1 %112, label %bb20, label %bb21, !llvm.loop !399
+   br i1 %112, label %bb20, label %bb3, !llvm.loop !399

@@ bb21
-   %115 = zext i16 %106 to i32
+   %115 = zext i32 %8 to i64
-   br label %bb22
+   br label %bb6

@@ bb22
-   %117 = phi i32 [ %195, %210 ], [ 0, %114 ]
+   %117 = phi i32 [ %195, %209 ], [ 0, %113 ]
-   %118 = phi i32 [ %163, %210 ], [ -1, %114 ]
+   %118 = phi i32 [ %163, %209 ], [ -1, %113 ]
-   %119 = phi i32 [ %164, %210 ], [ 0, %114 ]
+   %119 = phi i32 [ %164, %209 ], [ 0, %113 ]
-   %120 = phi i32 [ %165, %210 ], [ %4, %114 ]
+   %120 = phi i32 [ %165, %209 ], [ %4, %113 ]
-   %121 = phi i32 [ %166, %210 ], [ 0, %114 ]
+   %121 = phi i32 [ %166, %209 ], [ 0, %113 ]
-   %122 = phi i32 [ %211, %210 ], [ %108, %114 ]
+   %122 = phi i32 [ %211, %209 ], [ %108, %113 ]
-   %123 = phi i32 [ %196, %210 ], [ %115, %114 ]
+   %123 = phi i32 [ %196, %209 ], [ %26, %113 ]
-   %124 = phi i1 [ %212, %210 ], [ %74, %114 ]
+   %124 = phi i1 [ %212, %209 ], [ %104, %113 ]
-   %126 = getelementptr inbounds i16, ptr %17, i64 %125
+   %126 = getelementptr inbounds i16, ptr %17, i64 %126
-   %127 = load i16, ptr %126, align 2, !tbaa !296
+   %127 = load i16, ptr %127, align 2, !tbaa !297
-   br i1 %128, label %bb23, label %bb27
+   br i1 %bb23, label %bb23, label %bb27

@@ bb23
-   %131 = icmp eq i32 %130, %118
+   %131 = icmp eq i32 %131, %118
-   br i1 %131, label %bb27, label %bb24
+   br i1 %bb24, label %bb27, label %bb24

@@ bb24
-   %134 = add i32 %133, %119
+   %134 = add i32 %134, %119
-   %136 = shl nuw i32 1, %135
+   %136 = shl nuw i32 1, %136
-   %138 = getelementptr inbounds i16, ptr %6, i64 %137
+   %138 = getelementptr inbounds i16, ptr %6, i64 %138
-   %139 = load i16, ptr %138, align 2, !tbaa !296
+   %139 = load i16, ptr %139, align 2, !tbaa !297
-   %140 = zext i16 %139 to i32
+   %140 = zext i16 %140 to i32
-   %141 = sub nsw i32 %136, %140
+   %141 = sub nsw i32 %136, %141
-   %142 = icmp slt i32 %141, 1
+   %142 = icmp slt i32 %142, 1
-   br i1 %142, label %bb26, label %bb25
+   br i1 %bb25, label %bb26, label %bb25

@@ bb25
-   %144 = phi i32 [ %153, %143 ], [ %141, %132 ]
+   %144 = phi i32 [ %153, %142 ], [ %141, %131 ]
-   %145 = phi i32 [ %146, %143 ], [ %135, %132 ]
+   %145 = phi i32 [ %146, %142 ], [ %135, %131 ]
-   %146 = add i32 %145, 1
+   %146 = add i32 %146, 1
-   %149 = zext i32 %148 to i64
+   %149 = zext i32 %149 to i64
-   %150 = getelementptr inbounds i16, ptr %6, i64 %149
+   %150 = getelementptr inbounds i16, ptr %6, i64 %150
-   %151 = load i16, ptr %150, align 2, !tbaa !296
+   %151 = load i16, ptr %151, align 2, !tbaa !297
-   %152 = zext i16 %151 to i32
+   %152 = zext i16 %152 to i32
-   %153 = sub nsw i32 %147, %152
+   %153 = sub nsw i32 %147, %153
-   %154 = icmp slt i32 %153, 1
+   %154 = icmp slt i32 %154, 1
-   br i1 %154, label %bb26, label %bb25, !llvm.loop !426
+   br i1 %bb26, label %bb26, label %bb25, !llvm.loop !426

@@ bb26
-   %156 = phi i32 [ %135, %132 ], [ %146, %143 ]
+   %156 = phi i32 [ %135, %131 ], [ %146, %142 ]
-   %158 = or i32 %157, %156
+   %158 = or i32 %158, %156
-   %159 = or i32 %158, -2147483648
+   %159 = or i32 %159, -2147483648
-   %161 = getelementptr inbounds i32, ptr %0, i64 %160
+   %161 = getelementptr inbounds i32, ptr %0, i64 %161
-   store i32 %159, ptr %161, align 4, !tbaa !336
+   store i32 %159, ptr %161, align 4, !tbaa !361

@@ bb27
-   %163 = phi i32 [ %130, %155 ], [ %118, %129 ], [ %118, %116 ]
+   %163 = phi i32 [ %130, %154 ], [ %118, %128 ], [ %118, %115 ]
-   %164 = phi i32 [ %134, %155 ], [ %119, %129 ], [ %119, %116 ]
+   %164 = phi i32 [ %134, %154 ], [ %119, %128 ], [ %119, %115 ]
-   %165 = phi i32 [ %156, %155 ], [ %120, %129 ], [ %120, %116 ]
+   %165 = phi i32 [ %156, %154 ], [ %120, %128 ], [ %120, %115 ]
-   %166 = phi i32 [ %4, %155 ], [ %121, %129 ], [ %121, %116 ]
+   %166 = phi i32 [ %4, %154 ], [ %121, %128 ], [ %121, %115 ]
-   %168 = getelementptr inbounds i32, ptr %3, i64 %167
+   %168 = getelementptr inbounds i32, ptr %3, i64 %168
-   %169 = load i32, ptr %168, align 4, !tbaa !336
+   %169 = load i32, ptr %169, align 4, !tbaa !361
-   %172 = or i32 %171, %170
+   %172 = or i32 %172, %170
-   %174 = add i32 %173, %164
+   %174 = add i32 %174, %164
-   %176 = add i32 %175, %164
+   %176 = add i32 %176, %164

@@ bb28
-   %179 = phi i32 [ %174, %162 ], [ %182, %178 ]
+   %179 = phi i32 [ %174, %161 ], [ %182, %177 ]
-   %180 = zext i32 %179 to i64
+   %180 = zext i32 %180 to i64
-   %181 = getelementptr inbounds i32, ptr %0, i64 %180
+   %181 = getelementptr inbounds i32, ptr %0, i64 %181
-   store i32 %172, ptr %181, align 4, !tbaa !336
+   store i32 %172, ptr %181, align 4, !tbaa !361
-   %183 = icmp ult i32 %182, %176
+   %183 = icmp ult i32 %183, %176
-   br i1 %183, label %bb28, label %bb29, !llvm.loop !455
+   br i1 %bb29, label %bb28, label %bb29, !llvm.loop !455

@@ bb29
-   %186 = shl nuw i32 1, %185
+   %186 = shl nuw i32 1, %186

@@ bb30
-   %188 = phi i32 [ %186, %184 ], [ %191, %187 ]
+   %188 = phi i32 [ %186, %183 ], [ %191, %186 ]
-   %189 = and i32 %188, %117
+   %189 = and i32 %189, %117
-   %190 = icmp eq i32 %189, 0
+   %190 = icmp eq i32 %190, 0

@@ bb31
-   %194 = and i32 %193, %117
+   %194 = and i32 %194, %117
-   %195 = or i32 %194, %188
+   %195 = or i32 %195, %188
-   %197 = icmp eq i32 %196, %2
+   %197 = icmp eq i32 %197, %2
-   br i1 %197, label %bb34, label %bb32
+   br i1 %bb32, label %bb34, label %bb32

@@ bb32
-   %200 = getelementptr inbounds i16, ptr %6, i64 %199
+   %200 = getelementptr inbounds i16, ptr %6, i64 %200
-   %201 = load i16, ptr %200, align 2, !tbaa !296
+   %201 = load i16, ptr %201, align 2, !tbaa !297
-   %202 = add i16 %201, -1
+   %202 = add i16 %202, -1
-   store i16 %202, ptr %200, align 2, !tbaa !296
+   store i16 %202, ptr %200, align 2, !tbaa !297

@@ bb33
-   %204 = phi i32 [ %122, %198 ], [ %209, %203 ]
+   %204 = phi i32 [ %122, %197 ], [ %209, %202 ]
-   %205 = zext i32 %204 to i64
+   %205 = zext i32 %205 to i64
-   %206 = getelementptr inbounds i16, ptr %6, i64 %205
+   %206 = getelementptr inbounds i16, ptr %6, i64 %206
-   %207 = load i16, ptr %206, align 2, !tbaa !296
+   %207 = load i16, ptr %207, align 2, !tbaa !297
-   %208 = icmp eq i16 %207, 0
+   %208 = icmp eq i16 %208, 0

@@ bb34
-   %211 = phi i32 [ %122, %192 ], [ %204, %203 ]
+   %211 = phi i32 [ %122, %191 ], [ %204, %202 ]
-   %212 = phi i1 [ true, %192 ], [ %124, %203 ]
+   %212 = phi i1 [ true, %191 ], [ %124, %202 ]

@@ bb35
-   %214 = phi i1 [ %59, %69 ], [ %59, %65 ], [ %59, %57 ], [ %212, %210 ], [ false, %40 ]
+   %214 = phi i1 [ %59, %99 ], [ %59, %95 ], [ %59, %87 ], [ %212, %209 ], [ false, %70 ]
```

### 匹配统计

```text
functions_compared=1 functions_added=0 functions_deleted=0 blocks_matched=36 instructions_matched=215 instructions_added=2 instructions_deleted=3 instructions_modified=122 expressions_inlined=0
```

## 实例 20: build_decode_table

状态：OK

### 源代码 diff

```diff
--- src/deflate_decompress.c
+++ src/deflate_decompress.c
@@ -27,6 +27,19 @@
 		len_counts[len] = 0;
 	for (sym = 0; sym < num_syms; sym++)
 		len_counts[lens[sym]]++;
+
+	/* Sort the symbols primarily by increasing codeword length and
+	 * secondarily by increasing symbol value.  */
+
+	/* Initialize 'offsets' so that offsets[len] is the number of codewords
+	 * shorter than 'len' bits, including length 0.  */
+	offsets[0] = 0;
+	for (len = 0; len < max_codeword_len; len++)
+		offsets[len + 1] = offsets[len] + len_counts[len];
+
+	/* Use the 'offsets' array to sort the symbols.  */
+	for (sym = 0; sym < num_syms; sym++)
+		sorted_syms[offsets[lens[sym]]++] = sym;
 
 	/* It is already guaranteed that all lengths are <= max_codeword_len,
 	 * but it cannot be assumed they form a complete prefix code.  A
@@ -71,19 +84,6 @@
 		    len_counts[1] != 1)
 			return false;
 	}
-
-	/* Sort the symbols primarily by increasing codeword length and
-	 * secondarily by increasing symbol value.  */
-
-	/* Initialize 'offsets' so that offsets[len] is the number of codewords
-	 * shorter than 'len' bits, including length 0.  */
-	offsets[0] = 0;
-	for (len = 0; len < max_codeword_len; len++)
-		offsets[len + 1] = offsets[len] + len_counts[len];
-
-	/* Use the 'offsets' array to sort the symbols.  */
-	for (sym = 0; sym < num_syms; sym++)
-		sorted_syms[offsets[lens[sym]]++] = sym;
 
 	/* Generate the decode table entries.  Since we process codewords from
 	 * shortest to longest, the main portion of the decode table is filled
```

before Module 路径：

```text
/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/cache/units/ae498564e7a12904c63d25bed706ad02c3e86efb8e3412222a51929d55ba97e8/unit.ll
```

after Module 路径：

```text
/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/workspace/cache/units/35bde5d426e0e35b74759347c21a38264e45e4b082538a2b069bfd0c85aae81b/unit.ll
```

### PatchIR diff

```diff
FUNC @build_decode_table
@@ bb3
-   %27 = phi i64 [ 0, %20 ], [ %73, %43 ]
+   %27 = phi i64 [ 0, %20 ], [ %73, %26 ]

@@ bb4
-   %30 = phi i64 [ %38, %29 ], [ %27, %26 ]
+   %30 = phi i64 [ %38, %62 ], [ %27, %59 ]
-   %31 = phi i64 [ %39, %29 ], [ 0, %26 ]
+   %31 = phi i64 [ %39, %62 ], [ 0, %59 ]
-   br i1 %40, label %bb5, label %bb4, !llvm.loop !314
+   br i1 %40, label %bb5, label %bb4, !llvm.loop !316

@@ bb5
+   store i16 0, ptr %16, align 2, !tbaa !300
-   br i1 %42, label %bb10, label %bb8
+   br i1 %42, label %bb24, label %bb20

@@ bb6
-   %44 = phi i64 [ 0, %24 ], [ %73, %43 ]
+   %44 = phi i64 [ 0, %24 ], [ %73, %26 ]
-   %45 = phi i64 [ 0, %24 ], [ %74, %43 ]
+   %45 = phi i64 [ 0, %24 ], [ %74, %26 ]
-   br i1 %75, label %bb3, label %bb6, !llvm.loop !320
+   br i1 %75, label %bb3, label %bb6, !llvm.loop !314

@@ bb7
-   br i1 %78, label %bb9, label %bb8, !llvm.loop !323
+   br i1 %78, label %bb9, label %bb8, !llvm.loop !350

@@ bb8
-   %80 = phi i64 [ %77, %76 ], [ 1, %41 ]
+   %80 = phi i64 [ %77, %168 ], [ 1, %142 ]
-   %81 = phi i32 [ %86, %76 ], [ 1, %41 ]
+   %81 = phi i32 [ %86, %168 ], [ 1, %142 ]
-   br i1 %87, label %bb47, label %bb7, !prof !332
+   br i1 %87, label %bb47, label %bb7, !prof !359

@@ bb9
-   br i1 %89, label %bb19, label %bb10, !prof !335
+   br i1 %89, label %bb31, label %bb10, !prof !362

@@ bb10
-   %91 = phi i32 [ %86, %88 ], [ 1, %41 ]
+   %91 = phi i32 [ %86, %180 ], [ 1, %142 ]
-   %92 = load i32, ptr %3, align 4, !tbaa !337
+   %92 = load i32, ptr %3, align 4, !tbaa !364

@@ bb12
-   %102 = phi i64 [ 0, %97 ], [ %105, %101 ]
+   %102 = phi i64 [ 0, %189 ], [ %105, %193 ]
-   store <4 x i32> %100, ptr %103, align 4, !tbaa !337
+   store <4 x i32> %100, ptr %103, align 4, !tbaa !364
-   store <4 x i32> %100, ptr %104, align 4, !tbaa !337
+   store <4 x i32> %100, ptr %104, align 4, !tbaa !364
-   br i1 %106, label %bb13, label %bb12, !llvm.loop !357
+   br i1 %106, label %bb13, label %bb12, !llvm.loop !384

@@ bb14
-   %110 = phi i64 [ 0, %90 ], [ %98, %107 ]
+   %110 = phi i64 [ 0, %182 ], [ %98, %199 ]

@@ bb16
-   %115 = phi i64 [ %117, %114 ], [ %110, %109 ]
+   %115 = phi i64 [ %117, %206 ], [ %110, %201 ]
-   store i32 %94, ptr %116, align 4, !tbaa !337
+   store i32 %94, ptr %116, align 4, !tbaa !364
-   br i1 %118, label %bb15, label %bb16, !llvm.loop !365
+   br i1 %118, label %bb15, label %bb16, !llvm.loop !392

@@ bb18
-   br i1 %126, label %bb19, label %bb47
+   br i1 %126, label %bb31, label %bb47

@@ bb19
-   store i16 0, ptr %16, align 2, !tbaa !300
-   br i1 %42, label %bb24, label %bb20
+   br i1 %42, label %bb10, label %bb8

@@ bb22
-   %134 = phi i16 [ 0, %128 ], [ %176, %155 ]
+   %134 = phi i16 [ 0, %76 ], [ %176, %103 ]
-   %135 = phi i64 [ 0, %128 ], [ %177, %155 ]
+   %135 = phi i64 [ 0, %76 ], [ %177, %103 ]

@@ bb23
-   %138 = phi i16 [ %143, %137 ], [ %134, %133 ]
+   %138 = phi i16 [ %143, %85 ], [ %134, %81 ]
-   %139 = phi i64 [ %144, %137 ], [ %135, %133 ]
+   %139 = phi i64 [ %144, %85 ], [ %135, %81 ]
-   %140 = phi i64 [ %146, %137 ], [ 0, %133 ]
+   %140 = phi i64 [ %146, %85 ], [ 0, %81 ]
-   br i1 %147, label %bb24, label %bb23, !llvm.loop !383
+   br i1 %147, label %bb24, label %bb23, !llvm.loop !329

@@ bb24
-   br i1 %19, label %bb31, label %bb25
+   br i1 %19, label %bb19, label %bb25

@@ bb27
-   %156 = phi i16 [ 0, %131 ], [ %176, %155 ]
+   %156 = phi i16 [ 0, %79 ], [ %176, %103 ]
-   %157 = phi i64 [ 0, %131 ], [ %177, %155 ]
+   %157 = phi i64 [ 0, %79 ], [ %177, %103 ]
-   %158 = phi i64 [ 0, %131 ], [ %179, %155 ]
+   %158 = phi i64 [ 0, %79 ], [ %179, %103 ]
-   br i1 %180, label %bb22, label %bb27, !llvm.loop !388
+   br i1 %180, label %bb22, label %bb27, !llvm.loop !334

@@ bb28
-   %182 = phi i64 [ 0, %153 ], [ %203, %181 ]
+   %182 = phi i64 [ 0, %101 ], [ %203, %143 ]
-   %183 = phi i64 [ 0, %153 ], [ %204, %181 ]
+   %183 = phi i64 [ 0, %101 ], [ %204, %143 ]
-   br i1 %205, label %bb29, label %bb28, !llvm.loop !397
+   br i1 %205, label %bb29, label %bb28, !llvm.loop !345

@@ bb29
-   %207 = phi i64 [ 0, %149 ], [ %203, %181 ]
+   %207 = phi i64 [ 0, %97 ], [ %203, %143 ]
-   br i1 %208, label %bb31, label %bb30
+   br i1 %208, label %bb19, label %bb30

@@ bb30
-   br label %bb31
+   br label %bb19

@@ bb32
-   br i1 %226, label %bb32, label %bb33, !llvm.loop !404
+   br i1 %226, label %bb32, label %bb33, !llvm.loop !405

@@ bb34
-   br label %bb35, !llvm.loop !407
+   br label %bb35, !llvm.loop !408

@@ bb38
-   br i1 %266, label %bb39, label %bb38, !llvm.loop !434
+   br i1 %266, label %bb39, label %bb38, !llvm.loop !435

@@ bb39
-   store i32 %271, ptr %273, align 4, !tbaa !337
+   store i32 %271, ptr %273, align 4, !tbaa !364

@@ bb40
-   %281 = load i32, ptr %280, align 4, !tbaa !337
+   %281 = load i32, ptr %280, align 4, !tbaa !364

@@ bb41
-   store i32 %284, ptr %293, align 4, !tbaa !337
+   store i32 %284, ptr %293, align 4, !tbaa !364
-   br i1 %295, label %bb41, label %bb42, !llvm.loop !463
+   br i1 %295, label %bb41, label %bb42, !llvm.loop !464

@@ bb43
-   br i1 %302, label %bb44, label %bb43, !llvm.loop !470
+   br i1 %302, label %bb44, label %bb43, !llvm.loop !471

@@ bb46
-   br i1 %319, label %bb46, label %bb34, !llvm.loop !407
+   br i1 %319, label %bb46, label %bb34, !llvm.loop !408

@@ bb47
-   %322 = phi i1 [ false, %123 ], [ false, %119 ], [ true, %111 ], [ true, %304 ], [ false, %79 ]
+   %322 = phi i1 [ false, %215 ], [ false, %211 ], [ true, %203 ], [ true, %304 ], [ false, %171 ]
```

### 匹配统计

```text
functions_compared=1 functions_added=0 functions_deleted=0 blocks_matched=48 instructions_matched=339 instructions_added=1 instructions_deleted=1 instructions_modified=52 expressions_inlined=0
```
