# v2 真实函数：源代码 diff 与 PatchIR diff

实例数：5。使用冻结 Module 并检查 SHA-256 与 LLVM Verifier；函数范围，关闭表达式内联。源码 diff 来自数据集原始 source_diff；PatchIR 使用当前 v2 二进制重新生成。

函数范围仍包含相关全局变量、类型及被调用函数声明变化。不同编译优化的实例可能具有相同源码 diff。生成成功不等于语义配对已人工验收。

## 1. show_usage

编译优化：O0；状态：OK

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

### v2 PatchIR diff

```diff
MODULE
- @.str.5 = private unnamed_addr constant [480 x i8] c"Usage: %s [-LEVEL] [-cdfhkV] [-S SUF] FILE...\0ACompress or decompress the specified FILEs.\0A\0AOptions:\0A  -1        fastest (worst) compression\0A  -6        medium compression (default)\0A  -12       slowest (best) compression\0A  -c        write to standard output\0A  -d        decompress\0A  -f        overwrite existing output files\0A  -h        print this help\0A  -k        don't delete input files\0A  -S SUF    use suffix .SUF instead of .gz\0A  -V        show version and legal information\0A\00", align 1
+ @.str.5 = private unnamed_addr constant [479 x i8] c"Usage: %s [-LEVEL] [-cdfhkV] [-S SUF] FILE...\0ACompress or decompress the specified FILEs.\0A\0AOptions:\0A  -1        fastest (worst) compression\0A  -6        medium compression (default)\0A  -12       slowest (best) compression\0A  -c        write to standard output\0A  -d        decompress\0A  -f        overwrite existing output files\0A  -h        print this help\0A  -k        don't delete input files\0A  -S SUF    use suffix SUF instead of .gz\0A  -V        show version and legal information\0A\00", align 1
```

### 匹配统计

```text
functions_compared=1 functions_added=0 functions_deleted=0 blocks_matched=1 instructions_matched=6 instructions_added=0 instructions_deleted=0 instructions_modified=0 expressions_inlined=0
```

## 2. xclose

编译优化：O0；状态：OK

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

### v2 PatchIR diff

```diff
FUNC @xclose
@@ bb0
-   %v3 = load ptr, ptr %v1, align 8
-   %v4 = getelementptr inbounds %struct.file_stream, ptr %v3, i32 0, i32 0
-   %v5 = load i32, ptr %v4, align 8
-   %v6 = icmp sge i32 %v5, 0
-   br i1 %v6, label %bb1, label %bb7
+   br i1 %v11, label %bb1, label %bb2

@@ bb1
-   %v8 = load ptr, ptr %v1, align 8
+   %v8 = load ptr, ptr %v1, align 8
-   %v10 = load i8, ptr %v9, align 8
+   %v10 = load i8, ptr %v9, align 8
-   br i1 %v11, label %bb7, label %bb2
+   br i1 %new3, label %bb5, label %bb6
+   %new0 = load ptr, ptr %v1, align 8
+   %new1 = getelementptr inbounds %struct.file_stream, ptr %new0, i32 0, i32 3
+   %new2 = load ptr, ptr %new1, align 8
+   %new3 = icmp ne ptr %new2, null

@@ bb4
-   %v26 = load ptr, ptr %v1, align 8
-   %v27 = getelementptr inbounds %struct.file_stream, ptr %v26, i32 0, i32 4
-   %v28 = load ptr, ptr %v27, align 8
-   %v29 = icmp ne ptr %v28, null
-   br i1 %v29, label %bb5, label %bb6
+   br label %bb1

@@ bb5
-   %v38 = load ptr, ptr %v1, align 8
+   %v38 = load ptr, ptr %v1, align 8
-   store ptr null, ptr %v39, align 8
+   store ptr null, ptr %v39, align 8
-   br label %bb6
+   br label %bb7
+   %new4 = load ptr, ptr %v1, align 8
+   %new5 = getelementptr inbounds %struct.file_stream, ptr %new4, i32 0, i32 3
+   store ptr null, ptr %new5, align 8

@@ bb6
+   %new6 = load ptr, ptr %v1, align 8
+   %new7 = getelementptr inbounds %struct.file_stream, ptr %new6, i32 0, i32 4
+   %new8 = load ptr, ptr %new7, align 8
+   call void @free(ptr noundef %new8) attrs{ nounwind willreturn memory(none) }
```

### 匹配统计

```text
functions_compared=1 functions_added=0 functions_deleted=0 blocks_matched=8 instructions_matched=46 instructions_added=12 instructions_deleted=9 instructions_modified=7 expressions_inlined=0
```

## 3. xclose

编译优化：O1；状态：OK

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

### v2 PatchIR diff

```diff
FUNC @xclose
@@ bb0
-   %v1 = load i32, ptr %v_arg0, align 8, !tbaa !{!{!"file_stream", !{!"int", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 0, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 8, !{!"_Bool", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 16, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 24, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 32, !{!"long", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 40}, !{!"int", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 0}
+   %v1 = load i32, ptr %v_arg0, align 8, !tbaa !{!{!"file_stream", !{!"int", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 0, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 8, !{!"_Bool", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 16, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 24, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 32, !{!"long", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 40}, !{!"int", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 0}
-   %v2 = icmp sgt i32 %v1, -1
-   br i1 %v2, label %bb1, label %bb6
+   br i1 %v6, label %bb2, label %bb4

@@ bb1
-   %v5 = load i8, ptr %v4, align 8, !tbaa !{!{!"file_stream", !{!"int", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 0, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 8, !{!"_Bool", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 16, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 24, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 32, !{!"long", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 40}, !{!"_Bool", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 16}, !range !{i8 0, i8 2}, !noundef !{}
+   %v5 = load i8, ptr %v4, align 8, !tbaa !{!{!"file_stream", !{!"int", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 0, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 8, !{!"_Bool", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 16, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 24, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 32, !{!"long", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 40}, !{!"_Bool", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 16}, !range !{i8 0, i8 2}, !noundef !{}
-   br i1 %v6, label %bb2, label %bb6

@@ bb2
-   br i1 %v9, label %bb4, label %bb3
+   br i1 %v9, label %bb7, label %bb3

@@ bb4
-   %v16 = load ptr, ptr %v15, align 8, !tbaa !{!{!"file_stream", !{!"int", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 0, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 8, !{!"_Bool", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 16, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 24, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 32, !{!"long", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 40}, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 8}
+   %v16 = load ptr, ptr %v15, align 8, !tbaa !{!{!"file_stream", !{!"int", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 0, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 8, !{!"_Bool", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 16, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 24, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 32, !{!"long", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 40}, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 8}
-   tail call void @free(ptr noundef %v16) attrs{ nounwind }
+   tail call void @free(ptr noundef %v16) attrs{ nounwind }
-   %v19 = icmp eq ptr %v18, null
+   %v19 = icmp eq ptr %new2, null
-   br i1 %v19, label %bb6, label %bb5
+   br i1 %v19, label %bb8, label %bb5
+   %new0 = phi i32 [ 0, %bb0 ], [ %v14, %bb7 ]
+   %new1 = getelementptr inbounds %struct.file_stream, ptr %v_arg0, i64 0, i32 3
+   %new2 = load ptr, ptr %new1, align 8, !tbaa !{!{!"file_stream", !{!"int", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 0, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 8, !{!"_Bool", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 16, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 24, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 32, !{!"long", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 40}, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 24}

@@ bb5
-   %v23 = tail call i32 @munmap(ptr noundef nonnull %v18, i64 noundef %v22) attrs{ nounwind }
+   %v23 = tail call i32 @munmap(ptr noundef %v18, i64 noundef %v22) attrs{ nounwind }
-   store ptr null, ptr %v17, align 8, !tbaa !{!{!"file_stream", !{!"int", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 0, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 8, !{!"_Bool", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 16, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 24, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 32, !{!"long", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 40}, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 32}
+   store ptr null, ptr %new1, align 8, !tbaa !{!{!"file_stream", !{!"int", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 0, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 8, !{!"_Bool", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 16, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 24, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 32, !{!"long", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 40}, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 24}

@@ bb6
-   %v25 = phi i32 [ 0, %bb0 ], [ 0, %bb1 ], [ %v14, %bb4 ], [ %v14, %bb5 ]
-   ret i32 %v25
+   ret i32 %new0
+   %new3 = getelementptr inbounds %struct.file_stream, ptr %v_arg0, i64 0, i32 4
+   store ptr null, ptr %new3, align 8, !tbaa !{!{!"file_stream", !{!"int", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 0, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 8, !{!"_Bool", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 16, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 24, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 32, !{!"long", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 40}, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 32}

@@ bb3
+   br label %bb7

@@ bb8
+   tail call void @free(ptr noundef %v18) attrs{ nounwind }
+   br label %bb6
```

### 匹配统计

```text
functions_compared=1 functions_added=0 functions_deleted=0 blocks_matched=6 instructions_matched=29 instructions_added=8 instructions_deleted=3 instructions_modified=11 expressions_inlined=0
```

## 4. xclose

编译优化：O2；状态：OK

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

### v2 PatchIR diff

```diff
FUNC @xclose
@@ bb0
-   %v1 = load i32, ptr %v_arg0, align 8, !tbaa !{!{!"file_stream", !{!"int", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 0, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 8, !{!"_Bool", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 16, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 24, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 32, !{!"long", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 40}, !{!"int", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 0}
+   %v1 = load i32, ptr %v_arg0, align 8, !tbaa !{!{!"file_stream", !{!"int", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 0, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 8, !{!"_Bool", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 16, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 24, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 32, !{!"long", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 40}, !{!"int", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 0}
-   %v2 = icmp sgt i32 %v1, -1
-   br i1 %v2, label %bb1, label %bb6
+   br i1 %v6, label %bb2, label %bb4

@@ bb1
-   %v5 = load i8, ptr %v4, align 8, !tbaa !{!{!"file_stream", !{!"int", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 0, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 8, !{!"_Bool", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 16, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 24, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 32, !{!"long", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 40}, !{!"_Bool", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 16}, !range !{i8 0, i8 2}, !noundef !{}
+   %v5 = load i8, ptr %v4, align 8, !tbaa !{!{!"file_stream", !{!"int", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 0, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 8, !{!"_Bool", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 16, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 24, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 32, !{!"long", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 40}, !{!"_Bool", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 16}, !range !{i8 0, i8 2}, !noundef !{}
-   br i1 %v6, label %bb2, label %bb6

@@ bb2
-   br i1 %v9, label %bb4, label %bb3
+   br i1 %v9, label %bb7, label %bb3

@@ bb4
-   %v16 = load ptr, ptr %v15, align 8, !tbaa !{!{!"file_stream", !{!"int", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 0, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 8, !{!"_Bool", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 16, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 24, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 32, !{!"long", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 40}, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 8}
+   %v16 = load ptr, ptr %v15, align 8, !tbaa !{!{!"file_stream", !{!"int", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 0, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 8, !{!"_Bool", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 16, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 24, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 32, !{!"long", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 40}, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 8}
-   tail call void @free(ptr noundef %v16) attrs{ nounwind }
+   tail call void @free(ptr noundef %v16) attrs{ nounwind }
-   %v19 = icmp eq ptr %v18, null
+   %v19 = icmp eq ptr %new2, null
-   br i1 %v19, label %bb6, label %bb5
+   br i1 %v19, label %bb8, label %bb5
+   %new0 = phi i32 [ 0, %bb0 ], [ %v14, %bb7 ]
+   %new1 = getelementptr inbounds %struct.file_stream, ptr %v_arg0, i64 0, i32 3
+   %new2 = load ptr, ptr %new1, align 8, !tbaa !{!{!"file_stream", !{!"int", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 0, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 8, !{!"_Bool", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 16, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 24, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 32, !{!"long", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 40}, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 24}

@@ bb5
-   %v23 = tail call i32 @munmap(ptr noundef nonnull %v18, i64 noundef %v22) attrs{ nounwind }
+   %v23 = tail call i32 @munmap(ptr noundef %v18, i64 noundef %v22) attrs{ nounwind }
-   store ptr null, ptr %v17, align 8, !tbaa !{!{!"file_stream", !{!"int", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 0, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 8, !{!"_Bool", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 16, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 24, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 32, !{!"long", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 40}, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 32}
+   store ptr null, ptr %new1, align 8, !tbaa !{!{!"file_stream", !{!"int", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 0, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 8, !{!"_Bool", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 16, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 24, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 32, !{!"long", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 40}, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 24}

@@ bb6
-   %v25 = phi i32 [ 0, %bb0 ], [ 0, %bb1 ], [ %v14, %bb4 ], [ %v14, %bb5 ]
-   ret i32 %v25
+   ret i32 %new0
+   %new3 = getelementptr inbounds %struct.file_stream, ptr %v_arg0, i64 0, i32 4
+   store ptr null, ptr %new3, align 8, !tbaa !{!{!"file_stream", !{!"int", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 0, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 8, !{!"_Bool", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 16, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 24, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 32, !{!"long", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 40}, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 32}

@@ bb3
+   br label %bb7

@@ bb8
+   tail call void @free(ptr noundef %v18) attrs{ nounwind }
+   br label %bb6
```

### 匹配统计

```text
functions_compared=1 functions_added=0 functions_deleted=0 blocks_matched=6 instructions_matched=29 instructions_added=8 instructions_deleted=3 instructions_modified=11 expressions_inlined=0
```

## 5. xclose

编译优化：O3；状态：OK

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

### v2 PatchIR diff

```diff
FUNC @xclose
@@ bb0
-   %v1 = load i32, ptr %v_arg0, align 8, !tbaa !{!{!"file_stream", !{!"int", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 0, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 8, !{!"_Bool", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 16, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 24, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 32, !{!"long", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 40}, !{!"int", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 0}
+   %v1 = load i32, ptr %v_arg0, align 8, !tbaa !{!{!"file_stream", !{!"int", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 0, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 8, !{!"_Bool", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 16, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 24, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 32, !{!"long", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 40}, !{!"int", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 0}
-   %v2 = icmp sgt i32 %v1, -1
-   br i1 %v2, label %bb1, label %bb6
+   br i1 %v6, label %bb2, label %bb4

@@ bb1
-   %v5 = load i8, ptr %v4, align 8, !tbaa !{!{!"file_stream", !{!"int", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 0, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 8, !{!"_Bool", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 16, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 24, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 32, !{!"long", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 40}, !{!"_Bool", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 16}, !range !{i8 0, i8 2}, !noundef !{}
+   %v5 = load i8, ptr %v4, align 8, !tbaa !{!{!"file_stream", !{!"int", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 0, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 8, !{!"_Bool", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 16, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 24, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 32, !{!"long", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 40}, !{!"_Bool", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 16}, !range !{i8 0, i8 2}, !noundef !{}
-   br i1 %v6, label %bb2, label %bb6

@@ bb2
-   br i1 %v9, label %bb4, label %bb3
+   br i1 %v9, label %bb7, label %bb3

@@ bb4
-   %v16 = load ptr, ptr %v15, align 8, !tbaa !{!{!"file_stream", !{!"int", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 0, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 8, !{!"_Bool", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 16, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 24, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 32, !{!"long", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 40}, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 8}
+   %v16 = load ptr, ptr %v15, align 8, !tbaa !{!{!"file_stream", !{!"int", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 0, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 8, !{!"_Bool", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 16, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 24, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 32, !{!"long", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 40}, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 8}
-   tail call void @free(ptr noundef %v16) attrs{ nounwind }
+   tail call void @free(ptr noundef %v16) attrs{ nounwind }
-   %v19 = icmp eq ptr %v18, null
+   %v19 = icmp eq ptr %new2, null
-   br i1 %v19, label %bb6, label %bb5
+   br i1 %v19, label %bb8, label %bb5
+   %new0 = phi i32 [ 0, %bb0 ], [ %v14, %bb7 ]
+   %new1 = getelementptr inbounds %struct.file_stream, ptr %v_arg0, i64 0, i32 3
+   %new2 = load ptr, ptr %new1, align 8, !tbaa !{!{!"file_stream", !{!"int", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 0, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 8, !{!"_Bool", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 16, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 24, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 32, !{!"long", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 40}, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 24}

@@ bb5
-   %v23 = tail call i32 @munmap(ptr noundef nonnull %v18, i64 noundef %v22) attrs{ nounwind }
+   %v23 = tail call i32 @munmap(ptr noundef %v18, i64 noundef %v22) attrs{ nounwind }
-   store ptr null, ptr %v17, align 8, !tbaa !{!{!"file_stream", !{!"int", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 0, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 8, !{!"_Bool", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 16, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 24, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 32, !{!"long", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 40}, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 32}
+   store ptr null, ptr %new1, align 8, !tbaa !{!{!"file_stream", !{!"int", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 0, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 8, !{!"_Bool", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 16, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 24, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 32, !{!"long", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 40}, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 24}

@@ bb6
-   %v25 = phi i32 [ 0, %bb0 ], [ 0, %bb1 ], [ %v14, %bb4 ], [ %v14, %bb5 ]
-   ret i32 %v25
+   ret i32 %new0
+   %new3 = getelementptr inbounds %struct.file_stream, ptr %v_arg0, i64 0, i32 4
+   store ptr null, ptr %new3, align 8, !tbaa !{!{!"file_stream", !{!"int", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 0, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 8, !{!"_Bool", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 16, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 24, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 32, !{!"long", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 40}, !{!"any pointer", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 32}

@@ bb3
+   br label %bb7

@@ bb8
+   tail call void @free(ptr noundef %v18) attrs{ nounwind }
+   br label %bb6
```

### 匹配统计

```text
functions_compared=1 functions_added=0 functions_deleted=0 blocks_matched=6 instructions_matched=29 instructions_added=8 instructions_deleted=3 instructions_modified=11 expressions_inlined=0
```
