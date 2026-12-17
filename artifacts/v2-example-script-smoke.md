# 前 1 个实例：源代码与 PatchIR 差分

输入：/home/jiang/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/normalized/train.jsonl

范围：function；表达式内联：True。成功 1，失败 0。

源代码 diff 使用数据集 source_diff；PatchIR 由当前二进制重新生成，输入为完整原始 Module，经 LLVM Verifier 验证。module 范围可能包含当前函数以外的变更；function 范围包含相关全局变量引用闭包、类型及被调用函数的声明变化。相同 Module 对可能对应多条函数实例，因此出现重复结果是正常现象。空 Diff 不代表源码没有变化。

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
- @.str.5 = private unnamed_addr constant [480 x i8] c"Usage: %s [-LEVEL] [-cdfhkV] [-S SUF] FILE...\0ACompress or decompress the specified FILEs.\0A\0AOptions:\0A  -1        fastest (worst) compression\0A  -6        medium compression (default)\0A  -12       slowest (best) compression\0A  -c        write to standard output\0A  -d        decompress\0A  -f        overwrite existing output files\0A  -h        print this help\0A  -k        don't delete input files\0A  -S SUF    use suffix .SUF instead of .gz\0A  -V        show version and legal information\0A\00", align 1
+ @.str.5 = private unnamed_addr constant [479 x i8] c"Usage: %s [-LEVEL] [-cdfhkV] [-S SUF] FILE...\0ACompress or decompress the specified FILEs.\0A\0AOptions:\0A  -1        fastest (worst) compression\0A  -6        medium compression (default)\0A  -12       slowest (best) compression\0A  -c        write to standard output\0A  -d        decompress\0A  -f        overwrite existing output files\0A  -h        print this help\0A  -k        don't delete input files\0A  -S SUF    use suffix SUF instead of .gz\0A  -V        show version and legal information\0A\00", align 1
```

### 匹配统计

```text
functions_compared=1 functions_added=0 functions_deleted=0 blocks_matched=1 instructions_matched=6 instructions_added=0 instructions_deleted=0 instructions_modified=0 expressions_inlined=0
```
