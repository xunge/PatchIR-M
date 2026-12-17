# 真实前 20 例：v2 重新评估

函数范围，仅包含引用闭包内全局变量。默认关闭内联。匹配数并非匹配准确率。

## 1: show_usage (O0)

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

### PatchIR diff

```diff
MODULE
- @.str.5 = private unnamed_addr constant [480 x i8] c"Usage: %s [-LEVEL] [-cdfhkV] [-S SUF] FILE...\0ACompress or decompress the specified FILEs.\0A\0AOptions:\0A  -1        fastest (worst) compression\0A  -6        medium compression (default)\0A  -12       slowest (best) compression\0A  -c        write to standard output\0A  -d        decompress\0A  -f        overwrite existing output files\0A  -h        print this help\0A  -k        don't delete input files\0A  -S SUF    use suffix .SUF instead of .gz\0A  -V        show version and legal information\0A\00", align 1
+ @.str.5 = private unnamed_addr constant [479 x i8] c"Usage: %s [-LEVEL] [-cdfhkV] [-S SUF] FILE...\0ACompress or decompress the specified FILEs.\0A\0AOptions:\0A  -1        fastest (worst) compression\0A  -6        medium compression (default)\0A  -12       slowest (best) compression\0A  -c        write to standard output\0A  -d        decompress\0A  -f        overwrite existing output files\0A  -h        print this help\0A  -k        don't delete input files\0A  -S SUF    use suffix SUF instead of .gz\0A  -V        show version and legal information\0A\00", align 1

```

```text
functions_compared=1 functions_added=0 functions_deleted=0 blocks_matched=1 instructions_matched=6 instructions_added=0 instructions_deleted=0 instructions_modified=0 expressions_inlined=0

```

## 2: xclose (O0)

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

### PatchIR diff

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

```text
functions_compared=1 functions_added=0 functions_deleted=0 blocks_matched=8 instructions_matched=46 instructions_added=12 instructions_deleted=9 instructions_modified=7 expressions_inlined=0

```

## 3: xclose (O1)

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

### PatchIR diff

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

```text
functions_compared=1 functions_added=0 functions_deleted=0 blocks_matched=6 instructions_matched=29 instructions_added=8 instructions_deleted=3 instructions_modified=11 expressions_inlined=0

```

## 4: xclose (O2)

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

### PatchIR diff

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

```text
functions_compared=1 functions_added=0 functions_deleted=0 blocks_matched=6 instructions_matched=29 instructions_added=8 instructions_deleted=3 instructions_modified=11 expressions_inlined=0

```

## 5: xclose (O3)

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

### PatchIR diff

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

```text
functions_compared=1 functions_added=0 functions_deleted=0 blocks_matched=6 instructions_matched=29 instructions_added=8 instructions_deleted=3 instructions_modified=11 expressions_inlined=0

```

## 6: xread (O0)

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

### PatchIR diff

```diff
FUNC @xread
@@ bb7
-   br i1 %v31, label %bb8, label %bb9
+   br i1 %v31, label %bb12, label %bb9

@@ bb12
+   %new0 = call ptr @__errno_location() attrs{ nounwind willreturn memory(none) }
+   %new1 = load i32, ptr %new0, align 4
+   %new2 = icmp eq i32 %new1, 11
+   br i1 %new2, label %bb14, label %bb13

@@ bb13
+   %new3 = call ptr @__errno_location() attrs{ nounwind willreturn memory(none) }
+   %new4 = load i32, ptr %new3, align 4
+   %new5 = icmp eq i32 %new4, 4
+   br i1 %new5, label %bb14, label %bb8

@@ bb14
+   br label %bb1


```

```text
functions_compared=1 functions_added=0 functions_deleted=0 blocks_matched=12 instructions_matched=60 instructions_added=9 instructions_deleted=0 instructions_modified=1 expressions_inlined=0

```

## 7: xread (O1)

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

### PatchIR diff

```diff
FUNC @xread
@@ bb0
-   br label %bb1
+   %new0 = icmp eq i64 %v_arg2, 0
+   br i1 %new0, label %bb7, label %bb9

@@ bb1
-   %v3 = phi ptr [ %v_arg1, %bb0 ], [ %v19, %bb6 ]
-   %v4 = phi i64 [ %v_arg2, %bb0 ], [ %v20, %bb6 ]
-   %v5 = icmp eq i64 %v4, 0
+   %v5 = icmp eq i64 %v20, 0
-   br i1 %v5, label %bb7, label %bb2
+   br i1 %v5, label %bb7, label %bb2, !llvm.loop distinct !{!cycle1, !{!"llvm.loop.unroll.disable"}}

@@ bb2
-   %v8 = tail call i64 @llvm.umin.i64(i64 %v4, i64 2147483647)
+   %v8 = tail call i64 @llvm.umin.i64(i64 %new1, i64 2147483647)
-   %v9 = tail call i64 @read(i32 noundef %v7, ptr noundef %v3, i64 noundef %v8) attrs{ nounwind }
+   %v9 = tail call i64 @read(i32 noundef %v7, ptr noundef %new2, i64 noundef %v8) attrs{ nounwind }
+   %new1 = phi i64 [ %v20, %bb1 ], [ %v_arg2, %bb9 ]
+   %new2 = phi ptr [ %v19, %bb1 ], [ %v_arg1, %bb9 ]

@@ bb3
-   br i1 %v12, label %bb4, label %bb5
+   br i1 %v12, label %bb10, label %bb5

@@ bb5
-   %v16 = getelementptr inbounds i8, ptr %v3, i64 %v9
+   %v16 = getelementptr inbounds i8, ptr %new2, i64 %v9
-   %v17 = sub i64 %v4, %v9
+   %v17 = sub i64 %new1, %v9

@@ bb6
-   %v19 = phi ptr [ %v3, %bb2 ], [ %v3, %bb4 ], [ %v16, %bb5 ]
+   %v19 = phi ptr [ %new2, %bb10 ], [ %new2, %bb10 ], [ %new2, %bb2 ], [ %new2, %bb4 ], [ %v16, %bb5 ]
-   %v20 = phi i64 [ %v4, %bb2 ], [ %v4, %bb4 ], [ %v17, %bb5 ]
+   %v20 = phi i64 [ %new1, %bb10 ], [ %new1, %bb10 ], [ %new1, %bb2 ], [ %new1, %bb4 ], [ %v17, %bb5 ]
-   %v21 = phi i32 [ 3, %bb2 ], [ 1, %bb4 ], [ 0, %bb5 ]
+   %v21 = phi i32 [ 2, %bb10 ], [ 2, %bb10 ], [ 3, %bb2 ], [ 1, %bb4 ], [ 0, %bb5 ]
-   switch i32 %v21, label %bb8 [
    i32 0, label %bb1
    i32 3, label %bb7
  ], !llvm.loop distinct !{!cycle1, !{!"llvm.loop.unroll.disable"}}
+   switch i32 %v21, label %bb8 [
    i32 0, label %bb1
    i32 3, label %bb7
    i32 2, label %bb1
  ]

@@ bb7
-   %v23 = phi i64 [ 0, %bb1 ], [ %v20, %bb6 ]
+   %v23 = phi i64 [ 0, %bb0 ], [ 0, %bb1 ], [ %v20, %bb6 ]

@@ bb9
+   br label %bb2

@@ bb10
+   %new3 = tail call ptr @__errno_location() attrs{ nounwind willreturn memory(none) }
+   %new4 = load i32, ptr %new3, align 4, !tbaa !{!{!"int", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, !{!"int", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 0}
+   switch i32 %new4, label %bb4 [
    i32 11, label %bb6
    i32 4, label %bb6
  ], !llvm.loop distinct !{!cycle1, !{!"llvm.loop.unroll.disable"}}


```

```text
functions_compared=1 functions_added=0 functions_deleted=0 blocks_matched=9 instructions_matched=24 instructions_added=9 instructions_deleted=4 instructions_modified=11 expressions_inlined=0

```

## 8: xread (O2)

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

### PatchIR diff

```diff
FUNC @xread
@@ bb1
-   %v3 = phi i64 [ %v_arg2, %bb0 ], [ %v16, %bb4 ]
+   %v3 = phi i64 [ %v_arg2, %bb0 ], [ %new3, %bb4 ]
-   %v4 = phi ptr [ %v_arg1, %bb0 ], [ %v15, %bb4 ]
+   %v4 = phi ptr [ %v_arg1, %bb0 ], [ %new2, %bb4 ]

@@ bb2
-   br i1 %v10, label %bb3, label %bb4
+   br i1 %v10, label %bb7, label %bb8

@@ bb4
-   %v17 = icmp eq i64 %v16, 0
+   %v17 = icmp eq i64 %new3, 0
+   %new2 = phi ptr [ %v4, %bb7 ], [ %v4, %bb7 ], [ %v15, %bb8 ]
+   %new3 = phi i64 [ %v3, %bb7 ], [ %v3, %bb7 ], [ %v16, %bb8 ]

@@ bb7
+   %new0 = tail call ptr @__errno_location() attrs{ nounwind willreturn memory(none) }
+   %new1 = load i32, ptr %new0, align 4, !tbaa !{!{!"int", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, !{!"int", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 0}
+   switch i32 %new1, label %bb3 [
    i32 11, label %bb4
    i32 4, label %bb4
  ]

@@ bb8
+   br label %bb4


```

```text
functions_compared=1 functions_added=0 functions_deleted=0 blocks_matched=7 instructions_matched=24 instructions_added=6 instructions_deleted=0 instructions_modified=4 expressions_inlined=0

```

## 9: xread (O3)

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

### PatchIR diff

```diff
FUNC @xread
@@ bb1
-   %v3 = phi i64 [ %v_arg2, %bb0 ], [ %v16, %bb4 ]
+   %v3 = phi i64 [ %v_arg2, %bb0 ], [ %new3, %bb4 ]
-   %v4 = phi ptr [ %v_arg1, %bb0 ], [ %v15, %bb4 ]
+   %v4 = phi ptr [ %v_arg1, %bb0 ], [ %new2, %bb4 ]

@@ bb2
-   br i1 %v10, label %bb3, label %bb4
+   br i1 %v10, label %bb7, label %bb8

@@ bb4
-   %v17 = icmp eq i64 %v16, 0
+   %v17 = icmp eq i64 %new3, 0
+   %new2 = phi ptr [ %v4, %bb7 ], [ %v4, %bb7 ], [ %v15, %bb8 ]
+   %new3 = phi i64 [ %v3, %bb7 ], [ %v3, %bb7 ], [ %v16, %bb8 ]

@@ bb7
+   %new0 = tail call ptr @__errno_location() attrs{ nounwind willreturn memory(none) }
+   %new1 = load i32, ptr %new0, align 4, !tbaa !{!{!"int", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, !{!"int", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 0}
+   switch i32 %new1, label %bb3 [
    i32 11, label %bb4
    i32 4, label %bb4
  ]

@@ bb8
+   br label %bb4


```

```text
functions_compared=1 functions_added=0 functions_deleted=0 blocks_matched=7 instructions_matched=24 instructions_added=6 instructions_deleted=0 instructions_modified=4 expressions_inlined=0

```

## 10: xopen_for_read (O0)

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

### PatchIR diff

```diff
FUNC @xopen_for_read
- signature i32 (ptr, ptr)
+ signature i32 (ptr, i1, ptr)
- attributes AttributeList[
  { function => noinline nounwind optnone uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
  { arg(0) => noundef }
  { arg(1) => noundef }
]
 cc=0
+ attributes AttributeList[
  { function => noinline nounwind optnone uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
  { arg(0) => noundef }
  { arg(1) => noundef zeroext }
  { arg(2) => noundef }
]
 cc=0
@@ bb0
-   store ptr %v_arg0, ptr %v2, align 8
+   store ptr %new0, ptr %v2, align 8
+   %new2 = alloca i8, align 1
+   %new3 = zext i1 %new1 to i8
+   store i8 %new3, ptr %new2, align 1

@@ bb4
-   %v29 = call i32 (ptr, i32, ...) @open64(ptr noundef %v28, i32 noundef 131072)
+   %v29 = call i32 (ptr, i32, ...) @open64(ptr noundef %v28, i32 noundef %new9)
+   %new4 = load i8, ptr %new2, align 1
+   %new5 = trunc i8 %new4 to i1
+   %new6 = zext i1 %new5 to i64
+   %new7 = select i1 %new5, i32 0, i32 131072
+   %new8 = or i32 0, %new7
+   %new9 = or i32 %new8, 0


```

```text
functions_compared=1 functions_added=0 functions_deleted=0 blocks_matched=8 instructions_matched=61 instructions_added=9 instructions_deleted=0 instructions_modified=2 expressions_inlined=0

```

## 11: xopen_for_read (O1)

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

### PatchIR diff

```diff
FUNC @xopen_for_read
- signature i32 (ptr, ptr)
+ signature i32 (ptr, i1, ptr)
- attributes AttributeList[
  { function => nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
  { return => noundef }
  { arg(0) => noundef readonly }
  { arg(1) => nocapture noundef }
]
 cc=0
+ attributes AttributeList[
  { function => nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
  { return => noundef }
  { arg(0) => noundef readonly }
  { arg(1) => noundef zeroext }
  { arg(2) => nocapture noundef }
]
 cc=0
@@ bb8
-   %v29 = tail call i32 (ptr, i32, ...) @open64(ptr noundef nonnull %v_arg0, i32 noundef 131072) attrs{ cold }
+   %v29 = tail call i32 (ptr, i32, ...) @open64(ptr noundef nonnull %v_arg0, i32 noundef %new1) attrs{ cold }
+   %new1 = select i1 %new0, i32 0, i32 131072


```

```text
functions_compared=1 functions_added=0 functions_deleted=0 blocks_matched=11 instructions_matched=50 instructions_added=1 instructions_deleted=0 instructions_modified=1 expressions_inlined=0

```

## 12: xopen_for_read (O2)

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

### PatchIR diff

```diff
FUNC @xopen_for_read
- signature i32 (ptr, ptr)
+ signature i32 (ptr, i1, ptr)
- attributes AttributeList[
  { function => nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
  { return => noundef }
  { arg(0) => noundef readonly }
  { arg(1) => nocapture noundef }
]
 cc=0
+ attributes AttributeList[
  { function => nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
  { return => noundef }
  { arg(0) => noundef readonly }
  { arg(1) => noundef zeroext }
  { arg(2) => nocapture noundef }
]
 cc=0
@@ bb6
-   %v26 = tail call i32 (ptr, i32, ...) @open64(ptr noundef nonnull %v_arg0, i32 noundef 131072) attrs{ cold }
+   %v26 = tail call i32 (ptr, i32, ...) @open64(ptr noundef nonnull %v_arg0, i32 noundef %new1) attrs{ cold }
+   %new1 = select i1 %new0, i32 0, i32 131072


```

```text
functions_compared=1 functions_added=0 functions_deleted=0 blocks_matched=9 instructions_matched=48 instructions_added=1 instructions_deleted=0 instructions_modified=1 expressions_inlined=0

```

## 13: xopen_for_read (O3)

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

### PatchIR diff

```diff
FUNC @xopen_for_read
- signature i32 (ptr, ptr)
+ signature i32 (ptr, i1, ptr)
- attributes AttributeList[
  { function => nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
  { return => noundef }
  { arg(0) => noundef readonly }
  { arg(1) => nocapture noundef }
]
 cc=0
+ attributes AttributeList[
  { function => nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
  { return => noundef }
  { arg(0) => noundef readonly }
  { arg(1) => noundef zeroext }
  { arg(2) => nocapture noundef }
]
 cc=0
@@ bb6
-   %v26 = tail call i32 (ptr, i32, ...) @open64(ptr noundef nonnull %v_arg0, i32 noundef 131072) attrs{ cold }
+   %v26 = tail call i32 (ptr, i32, ...) @open64(ptr noundef nonnull %v_arg0, i32 noundef %new1) attrs{ cold }
+   %new1 = select i1 %new0, i32 0, i32 131072


```

```text
functions_compared=1 functions_added=0 functions_deleted=0 blocks_matched=9 instructions_matched=48 instructions_added=1 instructions_deleted=0 instructions_modified=1 expressions_inlined=0

```

## 14: xopen_for_write (O0)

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

### PatchIR diff

```diff
FUNC @xopen_for_write
@@ bb11
-   call void (ptr, ...) @msg(ptr noundef @.str.5, ptr noundef %v62)
+   call void (ptr, ...) @warn(ptr noundef @.str.5, ptr noundef %v62)

FUNC @warn
+ declare void (ptr, ...) AttributeList[
  { function => noinline nounwind optnone uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
  { arg(0) => noundef }
]
 cc=0


```

```text
functions_compared=1 functions_added=0 functions_deleted=0 blocks_matched=21 instructions_matched=111 instructions_added=1 instructions_deleted=1 instructions_modified=0 expressions_inlined=0

```

## 15: xopen_for_write (O1)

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

### PatchIR diff

```diff
FUNC @xopen_for_write
@@ bb14
-   tail call void (ptr, ...) @msg(ptr noundef nonnull @.str.5, ptr noundef %v45)
+   tail call void (ptr, ...) @warn(ptr noundef nonnull @.str.5, ptr noundef %v45)

FUNC @warn
+ declare void (ptr, ...) AttributeList[
  { function => nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
  { arg(0) => nocapture noundef readonly }
]
 cc=0


```

```text
functions_compared=1 functions_added=0 functions_deleted=0 blocks_matched=21 instructions_matched=81 instructions_added=1 instructions_deleted=1 instructions_modified=0 expressions_inlined=0

```

## 16: xopen_for_write (O2)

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

### PatchIR diff

```diff
FUNC @xopen_for_write
@@ bb13
-   tail call void (ptr, ...) @msg(ptr noundef nonnull @.str.5, ptr noundef %v43)
+   tail call void (ptr, ...) @warn(ptr noundef nonnull @.str.5, ptr noundef %v43)

FUNC @warn
+ declare void (ptr, ...) AttributeList[
  { function => nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
  { arg(0) => nocapture noundef readonly }
]
 cc=0


```

```text
functions_compared=1 functions_added=0 functions_deleted=0 blocks_matched=20 instructions_matched=81 instructions_added=1 instructions_deleted=1 instructions_modified=0 expressions_inlined=0

```

## 17: xopen_for_write (O3)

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

### PatchIR diff

```diff
FUNC @xopen_for_write
@@ bb15
-   tail call void (ptr, ...) @msg(ptr noundef nonnull @.str.5, ptr noundef %v52)
+   tail call void (ptr, ...) @warn(ptr noundef nonnull @.str.5, ptr noundef %v52)

FUNC @warn
+ declare void (ptr, ...) AttributeList[
  { function => nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
  { arg(0) => nocapture noundef readonly }
]
 cc=0


```

```text
functions_compared=1 functions_added=0 functions_deleted=0 blocks_matched=22 instructions_matched=91 instructions_added=1 instructions_deleted=1 instructions_modified=0 expressions_inlined=0

```

## 18: build_decode_table (O0)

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

### PatchIR diff

```diff
FUNC @build_decode_table
@@ bb5
-   br i1 %v71, label %bb6, label %bb8
+   br i1 %v71, label %bb6, label %bb25

@@ bb14
-   br i1 %v121, label %bb15, label %bb25
+   br i1 %v121, label %bb15, label %bb33

@@ bb24
-   br label %bb25
+   br label %bb33

@@ bb30
-   br i1 %v198, label %bb31, label %bb33
+   br i1 %v198, label %bb31, label %bb8


```

```text
functions_compared=1 functions_added=0 functions_deleted=0 blocks_matched=57 instructions_matched=456 instructions_added=0 instructions_deleted=0 instructions_modified=4 expressions_inlined=0

```

## 19: build_decode_table (O1)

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

### PatchIR diff

```diff
FUNC @build_decode_table
@@ bb0
-   br i1 %v12, label %bb2, label %bb1
+   br i1 %v12, label %bb36, label %bb1

@@ bb3
-   %v18 = add i32 %v_arg5, 1
-   %v19 = zext i32 %v18 to i64
+   %v19 = zext i32 %v5 to i64

@@ bb4
-   br i1 %v29, label %bb2, label %bb4, !llvm.loop distinct !{!cycle1, !{!"llvm.loop.unroll.disable"}}
+   br i1 %v29, label %bb36, label %bb4, !llvm.loop distinct !{!cycle1, !{!"llvm.loop.unroll.disable"}}

@@ bb7
-   br i1 %v44, label %bb13, label %bb8, !prof !{!"branch_weights", i32 2000, i32 1}
+   br i1 %v44, label %bb37, label %bb8, !prof !{!"branch_weights", i32 2000, i32 1}

@@ bb12
-   br i1 %v65, label %bb13, label %bb35
+   br i1 %v65, label %bb37, label %bb35

@@ bb13
-   store i16 0, ptr %v9, align 2, !tbaa !{!{!"short", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, !{!"short", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 0}
+   store i16 0, ptr %v9, align 2, !tbaa !{!{!"short", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, !{!"short", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 0}

@@ bb15
-   br i1 %v73, label %bb19, label %bb16
+   br i1 %v73, label %bb2, label %bb16

@@ bb18
-   br i1 %v97, label %bb19, label %bb18, !llvm.loop distinct !{!cycle1, !{!"llvm.loop.unroll.disable"}}
+   br i1 %v97, label %bb2, label %bb18, !llvm.loop distinct !{!cycle1, !{!"llvm.loop.unroll.disable"}}

@@ bb19
-   %v99 = load i16, ptr %v9, align 2, !tbaa !{!{!"short", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, !{!"short", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 0}
+   %v99 = load i16, ptr %v9, align 2, !tbaa !{!{!"short", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, !{!"short", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 0}

@@ bb20
-   %v101 = phi i32 [ 1, %bb19 ], [ %v106, %bb20 ]
+   %v101 = phi i32 [ %v106, %bb20 ], [ 1, %bb37 ]


```

```text
functions_compared=1 functions_added=0 functions_deleted=0 blocks_matched=34 instructions_matched=217 instructions_added=0 instructions_deleted=1 instructions_modified=10 expressions_inlined=0

```

## 20: build_decode_table (O2)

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

### PatchIR diff

```diff
FUNC @build_decode_table
@@ bb0
-   br i1 %v12, label %bb5, label %bb1
+   br i1 %v12, label %bb48, label %bb1

@@ bb3
-   br i1 %v21, label %bb5, label %bb4
+   br i1 %v21, label %bb48, label %bb4

@@ bb4
-   br i1 %v33, label %bb5, label %bb4, !llvm.loop distinct !{!cycle1, !{!"llvm.loop.unroll.disable"}}
+   br i1 %v33, label %bb48, label %bb4, !llvm.loop distinct !{!cycle1, !{!"llvm.loop.unroll.disable"}}

@@ bb8
-   %v73 = phi i64 [ 1, %bb5 ], [ %v70, %bb7 ]
+   %v73 = phi i64 [ 1, %bb49 ], [ %v70, %bb7 ]
-   %v74 = phi i32 [ 1, %bb5 ], [ %v79, %bb7 ]
+   %v74 = phi i32 [ 1, %bb49 ], [ %v79, %bb7 ]

@@ bb9
-   br i1 %v82, label %bb19, label %bb10, !prof !{!"branch_weights", i32 -2147483648, i32 0}
+   br i1 %v82, label %bb31, label %bb10, !prof !{!"branch_weights", i32 -2147483648, i32 0}

@@ bb10
-   %v84 = phi i32 [ 1, %bb5 ], [ %v79, %bb9 ]
+   %v84 = phi i32 [ 1, %bb49 ], [ %v79, %bb9 ]

@@ bb18
-   br i1 %v119, label %bb19, label %bb47
+   br i1 %v119, label %bb31, label %bb47

@@ bb19
-   store i16 0, ptr %v9, align 2, !tbaa !{!{!"short", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, !{!"short", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 0}
+   store i16 0, ptr %v9, align 2, !tbaa !{!{!"short", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, !{!"short", !{!"omnipotent char", !{!"Simple C/C++ TBAA"}, i64 0}, i64 0}, i64 0}

@@ bb24
-   br i1 %v12, label %bb31, label %bb25
+   br i1 %v12, label %bb49, label %bb25

@@ bb29
-   br i1 %v201, label %bb31, label %bb30
+   br i1 %v201, label %bb49, label %bb30

@@ bb30
-   br label %bb31
+   br label %bb49


```

```text
functions_compared=1 functions_added=0 functions_deleted=0 blocks_matched=46 instructions_matched=340 instructions_added=0 instructions_deleted=0 instructions_modified=12 expressions_inlined=0

```
