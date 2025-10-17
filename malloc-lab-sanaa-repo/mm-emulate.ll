; ModuleID = 'mm.c'
source_filename = "mm.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%struct.block = type { i64, %union.anon }
%union.anon = type { %struct.freechain_t }
%struct.freechain_t = type { %struct.block*, %struct.block* }

@free_list = internal unnamed_addr global [14 x %struct.block*] zeroinitializer, align 16, !dbg !0
@mini_free_list = internal unnamed_addr global %struct.block* null, align 8, !dbg !67
@heap_start = internal unnamed_addr global %struct.block* null, align 8, !dbg !69

; Function Attrs: nounwind uwtable
define dso_local zeroext i1 @mm_checkheap(i32 noundef %0) local_unnamed_addr #0 !dbg !81 {
  call void @llvm.dbg.value(metadata i32 %0, metadata !86, metadata !DIExpression()), !dbg !95
  %2 = tail call i8* @mem_heap_lo() #4, !dbg !96
  %3 = bitcast i8* %2 to i64*, !dbg !98
  %4 = load i64, i64* %3, align 8, !dbg !99, !tbaa !100
  %5 = icmp eq i64 %4, 3, !dbg !104
  br i1 %5, label %6, label %115, !dbg !105

6:                                                ; preds = %1
  %7 = tail call i8* @mem_heap_lo() #4, !dbg !106
  %8 = getelementptr inbounds i8, i8* %7, i64 8, !dbg !108
  call void @llvm.dbg.value(metadata i8* %8, metadata !87, metadata !DIExpression()), !dbg !95
  %9 = bitcast i8* %8 to i64*, !dbg !109
  %10 = load i64, i64* %9, align 8, !dbg !109, !tbaa !111
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !113, metadata !DIExpression()), !dbg !118
  call void @llvm.dbg.value(metadata i64 %10, metadata !120, metadata !DIExpression()), !dbg !125
  %11 = and i64 %10, -16, !dbg !127
  %12 = icmp eq i64 %11, 0, !dbg !128
  br i1 %12, label %13, label %14, !dbg !129

13:                                               ; preds = %35, %6
  br label %46, !dbg !130

14:                                               ; preds = %6, %35
  %15 = phi i64 [ %41, %35 ], [ %11, %6 ]
  %16 = phi i64* [ %39, %35 ], [ %9, %6 ]
  %17 = phi i8* [ %38, %35 ], [ %8, %6 ]
  call void @llvm.dbg.value(metadata i8* %17, metadata !87, metadata !DIExpression()), !dbg !95
  %18 = getelementptr inbounds i8, i8* %17, i64 8, !dbg !131
  %19 = ptrtoint i8* %18 to i64, !dbg !134
  %20 = and i64 %19, 15, !dbg !135
  %21 = icmp ne i64 %20, 0, !dbg !136
  %22 = icmp ult i64 %15, 32
  %23 = select i1 %21, i1 true, i1 %22, !dbg !137
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !113, metadata !DIExpression()), !dbg !138
  call void @llvm.dbg.value(metadata i64 undef, metadata !120, metadata !DIExpression()), !dbg !141
  br i1 %23, label %115, label %24, !dbg !137

24:                                               ; preds = %14
  %25 = tail call i8* @mem_heap_lo() #4, !dbg !143
  %26 = getelementptr inbounds i8, i8* %25, i64 8, !dbg !145
  %27 = icmp ugt i8* %26, %17, !dbg !146
  br i1 %27, label %115, label %28, !dbg !147

28:                                               ; preds = %24
  %29 = load i64, i64* %16, align 8, !dbg !148, !tbaa !111
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !113, metadata !DIExpression()), !dbg !149
  call void @llvm.dbg.value(metadata i64 %29, metadata !120, metadata !DIExpression()), !dbg !151
  %30 = and i64 %29, -16, !dbg !153
  %31 = getelementptr inbounds i8, i8* %17, i64 %30, !dbg !154
  %32 = tail call i8* @mem_heap_hi() #4, !dbg !155
  %33 = getelementptr inbounds i8, i8* %32, i64 1, !dbg !156
  %34 = icmp ugt i8* %31, %33, !dbg !157
  br i1 %34, label %115, label %35, !dbg !158

35:                                               ; preds = %28
  call void @llvm.dbg.value(metadata i8* %17, metadata !159, metadata !DIExpression()), !dbg !164
  %36 = load i64, i64* %16, align 8, !dbg !166, !tbaa !111
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !113, metadata !DIExpression()), !dbg !167
  call void @llvm.dbg.value(metadata i64 %36, metadata !120, metadata !DIExpression()), !dbg !169
  %37 = and i64 %36, -16, !dbg !171
  %38 = getelementptr inbounds i8, i8* %17, i64 %37, !dbg !172
  call void @llvm.dbg.value(metadata i8* %38, metadata !87, metadata !DIExpression()), !dbg !95
  %39 = bitcast i8* %38 to i64*, !dbg !109
  %40 = load i64, i64* %39, align 8, !dbg !109, !tbaa !111
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !113, metadata !DIExpression()), !dbg !118
  call void @llvm.dbg.value(metadata i64 %40, metadata !120, metadata !DIExpression()), !dbg !125
  %41 = and i64 %40, -16, !dbg !127
  %42 = icmp eq i64 %41, 0, !dbg !128
  br i1 %42, label %13, label %14, !dbg !129, !llvm.loop !173

43:                                               ; preds = %102
  %44 = load %struct.block*, %struct.block** @mini_free_list, align 8, !dbg !95, !tbaa !176
  call void @llvm.dbg.value(metadata %struct.block* %44, metadata !94, metadata !DIExpression()), !dbg !95
  %45 = icmp eq %struct.block* %44, null, !dbg !177
  br i1 %45, label %115, label %109, !dbg !178

46:                                               ; preds = %13, %102
  %47 = phi i64 [ %103, %102 ], [ 0, %13 ]
  call void @llvm.dbg.value(metadata i64 %47, metadata !88, metadata !DIExpression()), !dbg !179
  %48 = getelementptr inbounds [14 x %struct.block*], [14 x %struct.block*]* @free_list, i64 0, i64 %47, !dbg !180
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !90, metadata !DIExpression()), !dbg !181
  call void @llvm.dbg.value(metadata %struct.block* null, metadata !93, metadata !DIExpression()), !dbg !181
  %49 = load %struct.block*, %struct.block** %48, align 8, !dbg !181, !tbaa !176
  br label %50, !dbg !182

50:                                               ; preds = %99, %46
  %51 = phi %struct.block* [ %49, %46 ], [ %65, %99 ], !dbg !181
  %52 = phi %struct.block* [ null, %46 ], [ %51, %99 ], !dbg !181
  call void @llvm.dbg.value(metadata %struct.block* %52, metadata !93, metadata !DIExpression()), !dbg !181
  call void @llvm.dbg.value(metadata %struct.block* %51, metadata !90, metadata !DIExpression()), !dbg !181
  %53 = icmp eq %struct.block* %51, null, !dbg !183
  br i1 %53, label %102, label %54, !dbg !182

54:                                               ; preds = %50
  %55 = getelementptr %struct.block, %struct.block* %51, i64 0, i32 0, !dbg !184
  %56 = load i64, i64* %55, align 8, !dbg !184, !tbaa !111
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !187, metadata !DIExpression()), !dbg !192
  call void @llvm.dbg.value(metadata i64 %56, metadata !194, metadata !DIExpression()), !dbg !199
  %57 = and i64 %56, 1, !dbg !201
  %58 = icmp eq i64 %57, 0, !dbg !202
  br i1 %58, label %59, label %115, !dbg !203

59:                                               ; preds = %54
  %60 = getelementptr inbounds %struct.block, %struct.block* %51, i64 0, i32 1, i32 0, i32 1, !dbg !204
  %61 = load %struct.block*, %struct.block** %60, align 8, !dbg !204, !tbaa !176
  %62 = icmp eq %struct.block* %61, %52, !dbg !206
  br i1 %62, label %63, label %115, !dbg !207

63:                                               ; preds = %59
  %64 = getelementptr inbounds %struct.block, %struct.block* %51, i64 0, i32 1, i32 0, i32 0, !dbg !208
  %65 = load %struct.block*, %struct.block** %64, align 8, !dbg !208, !tbaa !176
  %66 = icmp eq %struct.block* %65, null, !dbg !210
  br i1 %66, label %71, label %67, !dbg !211

67:                                               ; preds = %63
  %68 = getelementptr inbounds %struct.block, %struct.block* %65, i64 0, i32 1, i32 0, i32 1, !dbg !212
  %69 = load %struct.block*, %struct.block** %68, align 8, !dbg !212, !tbaa !176
  %70 = icmp eq %struct.block* %69, %51, !dbg !213
  br i1 %70, label %71, label %115, !dbg !214

71:                                               ; preds = %67, %63
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !113, metadata !DIExpression()), !dbg !215
  call void @llvm.dbg.value(metadata i64 %56, metadata !120, metadata !DIExpression()), !dbg !218
  %72 = and i64 %56, -16, !dbg !220
  call void @llvm.dbg.value(metadata i64 %72, metadata !221, metadata !DIExpression()), !dbg !226
  %73 = icmp ult i64 %72, 33, !dbg !228
  br i1 %73, label %99, label %74, !dbg !230

74:                                               ; preds = %71
  %75 = icmp ult i64 %72, 65, !dbg !231
  br i1 %75, label %99, label %76, !dbg !233

76:                                               ; preds = %74
  %77 = icmp ult i64 %72, 129, !dbg !234
  br i1 %77, label %99, label %78, !dbg !236

78:                                               ; preds = %76
  %79 = icmp ult i64 %72, 257, !dbg !237
  br i1 %79, label %99, label %80, !dbg !239

80:                                               ; preds = %78
  %81 = icmp ult i64 %72, 513, !dbg !240
  br i1 %81, label %99, label %82, !dbg !242

82:                                               ; preds = %80
  %83 = icmp ult i64 %72, 1025, !dbg !243
  br i1 %83, label %99, label %84, !dbg !245

84:                                               ; preds = %82
  %85 = icmp ult i64 %72, 2049, !dbg !246
  br i1 %85, label %99, label %86, !dbg !248

86:                                               ; preds = %84
  %87 = icmp ult i64 %72, 4097, !dbg !249
  br i1 %87, label %99, label %88, !dbg !251

88:                                               ; preds = %86
  %89 = icmp ult i64 %72, 8193, !dbg !252
  br i1 %89, label %99, label %90, !dbg !254

90:                                               ; preds = %88
  %91 = icmp ult i64 %72, 16385, !dbg !255
  br i1 %91, label %99, label %92, !dbg !257

92:                                               ; preds = %90
  %93 = icmp ult i64 %72, 32769, !dbg !258
  br i1 %93, label %99, label %94, !dbg !260

94:                                               ; preds = %92
  %95 = icmp ult i64 %72, 65537, !dbg !261
  br i1 %95, label %99, label %96, !dbg !263

96:                                               ; preds = %94
  %97 = icmp ult i64 %72, 131073, !dbg !264
  %98 = select i1 %97, i64 12, i64 13, !dbg !226
  br label %99, !dbg !226

99:                                               ; preds = %71, %74, %76, %78, %80, %82, %84, %86, %88, %90, %92, %94, %96
  %100 = phi i64 [ 0, %71 ], [ 1, %74 ], [ 2, %76 ], [ 3, %78 ], [ 4, %80 ], [ 5, %82 ], [ 6, %84 ], [ 7, %86 ], [ 8, %88 ], [ 9, %90 ], [ 10, %92 ], [ 11, %94 ], [ %98, %96 ], !dbg !226
  %101 = icmp eq i64 %100, %47, !dbg !266
  br i1 %101, label %50, label %115, !dbg !267, !llvm.loop !268

102:                                              ; preds = %50
  %103 = add nuw nsw i64 %47, 1, !dbg !270
  call void @llvm.dbg.value(metadata i64 %103, metadata !88, metadata !DIExpression()), !dbg !179
  %104 = icmp eq i64 %103, 14, !dbg !271
  br i1 %104, label %43, label %46, !dbg !130, !llvm.loop !272

105:                                              ; preds = %109
  %106 = getelementptr inbounds %struct.block, %struct.block* %110, i64 0, i32 1, i32 0, i32 0, !dbg !274
  %107 = load %struct.block*, %struct.block** %106, align 8, !dbg !95, !tbaa !176
  call void @llvm.dbg.value(metadata %struct.block* %107, metadata !94, metadata !DIExpression()), !dbg !95
  %108 = icmp eq %struct.block* %107, null, !dbg !177
  br i1 %108, label %115, label %109, !dbg !178, !llvm.loop !276

109:                                              ; preds = %43, %105
  %110 = phi %struct.block* [ %107, %105 ], [ %44, %43 ]
  %111 = getelementptr %struct.block, %struct.block* %110, i64 0, i32 0, !dbg !278
  %112 = load i64, i64* %111, align 8, !dbg !278, !tbaa !111
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !113, metadata !DIExpression()), !dbg !280
  call void @llvm.dbg.value(metadata i64 %112, metadata !120, metadata !DIExpression()), !dbg !282
  %113 = and i64 %112, -15, !dbg !284
  %114 = icmp eq i64 %113, 16, !dbg !284
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !187, metadata !DIExpression()), !dbg !285
  call void @llvm.dbg.value(metadata i64 %112, metadata !194, metadata !DIExpression()), !dbg !288
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !94, metadata !DIExpression()), !dbg !95
  br i1 %114, label %105, label %115, !dbg !284

115:                                              ; preds = %24, %28, %14, %54, %59, %67, %99, %105, %109, %43, %1
  %116 = phi i1 [ false, %1 ], [ true, %43 ], [ %114, %109 ], [ %114, %105 ], [ false, %99 ], [ false, %67 ], [ false, %59 ], [ false, %54 ], [ false, %14 ], [ false, %28 ], [ false, %24 ], !dbg !95
  ret i1 %116, !dbg !290
}

declare !dbg !291 i8* @mem_heap_lo() local_unnamed_addr #1

declare !dbg !296 i8* @mem_heap_hi() local_unnamed_addr #1

; Function Attrs: nounwind uwtable
define dso_local zeroext i1 @mm_init() local_unnamed_addr #0 !dbg !297 {
  store %struct.block* null, %struct.block** @mini_free_list, align 8, !dbg !304, !tbaa !305
  call void @llvm.dbg.value(metadata i32 0, metadata !301, metadata !DIExpression()), !dbg !307
  call void @llvm.memset.p0i8.i64(i8* noundef nonnull align 16 dereferenceable(112) bitcast ([14 x %struct.block*]* @free_list to i8*), i8 0, i64 112, i1 false), !dbg !308, !tbaa !305
  call void @llvm.dbg.value(metadata i32 undef, metadata !301, metadata !DIExpression()), !dbg !307
  call void @llvm.dbg.value(metadata i32 undef, metadata !301, metadata !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value)), !dbg !307
  %1 = tail call i8* @mem_sbrk(i64 noundef 16) #4, !dbg !311
  call void @llvm.dbg.value(metadata i8* %1, metadata !303, metadata !DIExpression()), !dbg !312
  %2 = icmp eq i8* %1, inttoptr (i64 -1 to i8*), !dbg !313
  br i1 %2, label %8, label %3, !dbg !315

3:                                                ; preds = %0
  call void @llvm.dbg.value(metadata i8* %1, metadata !303, metadata !DIExpression()), !dbg !312
  %4 = getelementptr inbounds i8, i8* %1, i64 8, !dbg !316
  %5 = bitcast i8* %1 to <2 x i64>*, !dbg !317
  store <2 x i64> <i64 3, i64 3>, <2 x i64>* %5, align 8, !dbg !317, !tbaa !100
  store i8* %4, i8** bitcast (%struct.block** @heap_start to i8**), align 8, !dbg !318, !tbaa !305
  %6 = tail call fastcc %struct.block* @extend_heap(i64 noundef 4096), !dbg !319
  %7 = icmp ne %struct.block* %6, null, !dbg !321
  br label %8, !dbg !312

8:                                                ; preds = %3, %0
  %9 = phi i1 [ false, %0 ], [ %7, %3 ], !dbg !312
  ret i1 %9, !dbg !322
}

declare !dbg !323 i8* @mem_sbrk(i64 noundef) local_unnamed_addr #1

; Function Attrs: nounwind uwtable
define internal fastcc %struct.block* @extend_heap(i64 noundef %0) unnamed_addr #0 !dbg !326 {
  call void @llvm.dbg.value(metadata i64 %0, metadata !330, metadata !DIExpression()), !dbg !336
  call void @llvm.dbg.value(metadata i64 %0, metadata !337, metadata !DIExpression()), !dbg !343
  call void @llvm.dbg.value(metadata i64 16, metadata !342, metadata !DIExpression()), !dbg !343
  %2 = add i64 %0, 15, !dbg !345
  %3 = and i64 %2, -16, !dbg !346
  call void @llvm.dbg.value(metadata i64 %3, metadata !330, metadata !DIExpression()), !dbg !336
  %4 = tail call i8* @mem_sbrk(i64 noundef %3) #4, !dbg !347
  call void @llvm.dbg.value(metadata i8* %4, metadata !331, metadata !DIExpression()), !dbg !336
  %5 = icmp eq i8* %4, inttoptr (i64 -1 to i8*), !dbg !349
  br i1 %5, label %81, label %6, !dbg !350

6:                                                ; preds = %1
  call void @llvm.dbg.value(metadata i8* %4, metadata !351, metadata !DIExpression()), !dbg !356
  %7 = getelementptr inbounds i8, i8* %4, i64 -8, !dbg !358
  %8 = bitcast i8* %7 to %struct.block*, !dbg !359
  call void @llvm.dbg.value(metadata %struct.block* %8, metadata !332, metadata !DIExpression()), !dbg !336
  %9 = bitcast i8* %7 to i64*, !dbg !360
  %10 = load i64, i64* %9, align 8, !dbg !360, !tbaa !111
  call void @llvm.dbg.value(metadata i64 %10, metadata !361, metadata !DIExpression()), !dbg !364
  %11 = and i64 %10, 2, !dbg !366
  call void @llvm.dbg.value(metadata i1 undef, metadata !333, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !336
  call void @llvm.dbg.value(metadata i64 %10, metadata !367, metadata !DIExpression()), !dbg !370
  %12 = and i64 %10, 4, !dbg !372
  call void @llvm.dbg.value(metadata i1 undef, metadata !334, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !336
  call void @llvm.dbg.value(metadata %struct.block* %8, metadata !373, metadata !DIExpression()), !dbg !390
  call void @llvm.dbg.value(metadata i64 %3, metadata !378, metadata !DIExpression()), !dbg !390
  call void @llvm.dbg.value(metadata i1 false, metadata !379, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !390
  call void @llvm.dbg.value(metadata i1 undef, metadata !380, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !390
  call void @llvm.dbg.value(metadata i1 undef, metadata !381, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !390
  call void @llvm.dbg.value(metadata i64 %3, metadata !392, metadata !DIExpression()), !dbg !401
  call void @llvm.dbg.value(metadata i1 false, metadata !397, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !401
  call void @llvm.dbg.value(metadata i1 undef, metadata !398, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !401
  call void @llvm.dbg.value(metadata i1 undef, metadata !399, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !401
  call void @llvm.dbg.value(metadata i64 %3, metadata !400, metadata !DIExpression()), !dbg !401
  call void @llvm.dbg.value(metadata i64 %3, metadata !400, metadata !DIExpression()), !dbg !401
  %13 = or i64 %11, %3, !dbg !403
  call void @llvm.dbg.value(metadata i64 %13, metadata !400, metadata !DIExpression()), !dbg !401
  %14 = or i64 %13, %12, !dbg !404
  call void @llvm.dbg.value(metadata i64 %14, metadata !400, metadata !DIExpression()), !dbg !401
  store i64 %14, i64* %9, align 8, !dbg !405, !tbaa !111
  %15 = icmp ult i64 %3, 17
  br i1 %15, label %21, label %16, !dbg !406

16:                                               ; preds = %6
  call void @llvm.dbg.value(metadata %struct.block* %8, metadata !407, metadata !DIExpression()), !dbg !412
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !113, metadata !DIExpression()), !dbg !414
  call void @llvm.dbg.value(metadata i64 %14, metadata !120, metadata !DIExpression()), !dbg !416
  %17 = getelementptr inbounds i8, i8* %7, i64 %3, !dbg !418
  %18 = getelementptr inbounds i8, i8* %17, i64 -8, !dbg !419
  %19 = bitcast i8* %18 to i64*, !dbg !420
  call void @llvm.dbg.value(metadata i64* %19, metadata !382, metadata !DIExpression()), !dbg !421
  store i64 %14, i64* %19, align 8, !dbg !422, !tbaa !100
  %20 = load i64, i64* %9, align 8, !dbg !423, !tbaa !111
  br label %21, !dbg !425

21:                                               ; preds = %6, %16
  %22 = phi i64 [ %20, %16 ], [ %14, %6 ], !dbg !423
  call void @llvm.dbg.value(metadata %struct.block* %8, metadata !159, metadata !DIExpression()), !dbg !426
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !113, metadata !DIExpression()), !dbg !427
  call void @llvm.dbg.value(metadata i64 %22, metadata !120, metadata !DIExpression()), !dbg !429
  %23 = and i64 %22, -16, !dbg !431
  %24 = getelementptr inbounds i8, i8* %7, i64 %23, !dbg !432
  call void @llvm.dbg.value(metadata i8* %24, metadata !385, metadata !DIExpression()), !dbg !390
  %25 = bitcast i8* %24 to i64*, !dbg !433
  %26 = load i64, i64* %25, align 8, !dbg !433, !tbaa !111
  call void @llvm.dbg.value(metadata i64 %26, metadata !386, metadata !DIExpression()), !dbg !390
  call void @llvm.dbg.value(metadata i1 undef, metadata !387, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !390
  call void @llvm.dbg.value(metadata i64 %26, metadata !120, metadata !DIExpression()), !dbg !434
  call void @llvm.dbg.value(metadata i64 %26, metadata !388, metadata !DIExpression(DW_OP_constu, 18446744073709551600, DW_OP_and, DW_OP_stack_value)), !dbg !390
  %27 = icmp eq i64 %3, 16, !dbg !436
  call void @llvm.dbg.value(metadata i1 %27, metadata !389, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !390
  call void @llvm.dbg.value(metadata i64 %26, metadata !392, metadata !DIExpression(DW_OP_constu, 18446744073709551600, DW_OP_and, DW_OP_stack_value)), !dbg !437
  call void @llvm.dbg.value(metadata i1 undef, metadata !397, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !437
  call void @llvm.dbg.value(metadata i1 false, metadata !398, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !437
  call void @llvm.dbg.value(metadata i1 %27, metadata !399, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !437
  call void @llvm.dbg.value(metadata i64 %26, metadata !400, metadata !DIExpression(DW_OP_constu, 18446744073709551600, DW_OP_and, DW_OP_stack_value)), !dbg !437
  %28 = and i64 %26, -15, !dbg !439
  call void @llvm.dbg.value(metadata i64 %28, metadata !400, metadata !DIExpression()), !dbg !437
  call void @llvm.dbg.value(metadata i64 %28, metadata !400, metadata !DIExpression()), !dbg !437
  %29 = or i64 %28, 4, !dbg !440
  %30 = select i1 %27, i64 %29, i64 %28, !dbg !440
  call void @llvm.dbg.value(metadata i64 %30, metadata !400, metadata !DIExpression()), !dbg !437
  store i64 %30, i64* %25, align 8, !dbg !441, !tbaa !111
  call void @llvm.dbg.value(metadata %struct.block* %8, metadata !159, metadata !DIExpression()), !dbg !442
  %31 = load i64, i64* %9, align 8, !dbg !444, !tbaa !111
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !113, metadata !DIExpression()), !dbg !445
  call void @llvm.dbg.value(metadata i64 %31, metadata !120, metadata !DIExpression()), !dbg !447
  %32 = and i64 %31, -16, !dbg !449
  %33 = getelementptr inbounds i8, i8* %7, i64 %32, !dbg !450
  call void @llvm.dbg.value(metadata i8* %33, metadata !335, metadata !DIExpression()), !dbg !336
  call void @llvm.dbg.value(metadata i8* %33, metadata !451, metadata !DIExpression()), !dbg !456
  %34 = bitcast i8* %33 to i64*, !dbg !458
  store i64 3, i64* %34, align 8, !dbg !459, !tbaa !111
  %35 = tail call fastcc %struct.block* @coalesce_block(%struct.block* noundef nonnull %8), !dbg !460
  call void @llvm.dbg.value(metadata %struct.block* %35, metadata !332, metadata !DIExpression()), !dbg !336
  call void @llvm.dbg.value(metadata %struct.block* %35, metadata !461, metadata !DIExpression()), !dbg !468
  %36 = getelementptr %struct.block, %struct.block* %35, i64 0, i32 0, !dbg !470
  %37 = load i64, i64* %36, align 8, !dbg !470, !tbaa !111
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !113, metadata !DIExpression()), !dbg !471
  call void @llvm.dbg.value(metadata i64 %37, metadata !120, metadata !DIExpression()), !dbg !473
  %38 = and i64 %37, -16, !dbg !475
  %39 = icmp eq i64 %38, 16, !dbg !476
  br i1 %39, label %40, label %43, !dbg !477

40:                                               ; preds = %21
  %41 = load %struct.block*, %struct.block** @mini_free_list, align 8, !dbg !478, !tbaa !305
  %42 = getelementptr inbounds %struct.block, %struct.block* %35, i64 0, i32 1, i32 0, i32 0, !dbg !480
  store %struct.block* %41, %struct.block** %42, align 8, !dbg !481, !tbaa !176
  br label %79, !dbg !482

43:                                               ; preds = %21
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !113, metadata !DIExpression()), !dbg !483
  call void @llvm.dbg.value(metadata i64 %37, metadata !120, metadata !DIExpression()), !dbg !485
  call void @llvm.dbg.value(metadata i64 %38, metadata !221, metadata !DIExpression()), !dbg !487
  %44 = icmp ult i64 %38, 33, !dbg !489
  br i1 %44, label %70, label %45, !dbg !490

45:                                               ; preds = %43
  %46 = icmp ult i64 %38, 65, !dbg !491
  br i1 %46, label %70, label %47, !dbg !492

47:                                               ; preds = %45
  %48 = icmp ult i64 %38, 129, !dbg !493
  br i1 %48, label %70, label %49, !dbg !494

49:                                               ; preds = %47
  %50 = icmp ult i64 %38, 257, !dbg !495
  br i1 %50, label %70, label %51, !dbg !496

51:                                               ; preds = %49
  %52 = icmp ult i64 %38, 513, !dbg !497
  br i1 %52, label %70, label %53, !dbg !498

53:                                               ; preds = %51
  %54 = icmp ult i64 %38, 1025, !dbg !499
  br i1 %54, label %70, label %55, !dbg !500

55:                                               ; preds = %53
  %56 = icmp ult i64 %38, 2049, !dbg !501
  br i1 %56, label %70, label %57, !dbg !502

57:                                               ; preds = %55
  %58 = icmp ult i64 %38, 4097, !dbg !503
  br i1 %58, label %70, label %59, !dbg !504

59:                                               ; preds = %57
  %60 = icmp ult i64 %38, 8193, !dbg !505
  br i1 %60, label %70, label %61, !dbg !506

61:                                               ; preds = %59
  %62 = icmp ult i64 %38, 16385, !dbg !507
  br i1 %62, label %70, label %63, !dbg !508

63:                                               ; preds = %61
  %64 = icmp ult i64 %38, 32769, !dbg !509
  br i1 %64, label %70, label %65, !dbg !510

65:                                               ; preds = %63
  %66 = icmp ult i64 %38, 65537, !dbg !511
  br i1 %66, label %70, label %67, !dbg !512

67:                                               ; preds = %65
  %68 = icmp ult i64 %38, 131073, !dbg !513
  %69 = select i1 %68, i64 12, i64 13, !dbg !487
  br label %70, !dbg !487

70:                                               ; preds = %67, %65, %63, %61, %59, %57, %55, %53, %51, %49, %47, %45, %43
  %71 = phi i64 [ 0, %43 ], [ 1, %45 ], [ 2, %47 ], [ 3, %49 ], [ 4, %51 ], [ 5, %53 ], [ 6, %55 ], [ 7, %57 ], [ 8, %59 ], [ 9, %61 ], [ 10, %63 ], [ 11, %65 ], [ %69, %67 ]
  call void @llvm.dbg.value(metadata i32 undef, metadata !464, metadata !DIExpression()), !dbg !514
  %72 = getelementptr inbounds [14 x %struct.block*], [14 x %struct.block*]* @free_list, i64 0, i64 %71, !dbg !515
  %73 = load %struct.block*, %struct.block** %72, align 8, !dbg !515, !tbaa !305
  call void @llvm.dbg.value(metadata %struct.block* %73, metadata !467, metadata !DIExpression()), !dbg !514
  %74 = getelementptr inbounds %struct.block, %struct.block* %35, i64 0, i32 1, i32 0, i32 0, !dbg !516
  store %struct.block* %73, %struct.block** %74, align 8, !dbg !517, !tbaa !176
  %75 = getelementptr inbounds %struct.block, %struct.block* %35, i64 0, i32 1, i32 0, i32 1, !dbg !518
  store %struct.block* null, %struct.block** %75, align 8, !dbg !519, !tbaa !176
  %76 = icmp eq %struct.block* %73, null, !dbg !520
  br i1 %76, label %79, label %77, !dbg !522

77:                                               ; preds = %70
  %78 = getelementptr inbounds %struct.block, %struct.block* %73, i64 0, i32 1, i32 0, i32 1, !dbg !523
  store %struct.block* %35, %struct.block** %78, align 8, !dbg !524, !tbaa !176
  br label %79, !dbg !525

79:                                               ; preds = %40, %70, %77
  %80 = phi %struct.block** [ @mini_free_list, %40 ], [ %72, %77 ], [ %72, %70 ]
  store %struct.block* %35, %struct.block** %80, align 8, !dbg !526, !tbaa !305
  br label %81

81:                                               ; preds = %1, %79
  %82 = phi %struct.block* [ %35, %79 ], [ null, %1 ], !dbg !336
  ret %struct.block* %82, !dbg !527
}

; Function Attrs: nounwind uwtable
define dso_local i8* @mm_malloc(i64 noundef %0) local_unnamed_addr #0 !dbg !528 {
  call void @llvm.dbg.value(metadata i64 %0, metadata !532, metadata !DIExpression()), !dbg !538
  call void @llvm.dbg.value(metadata i64 0, metadata !533, metadata !DIExpression()), !dbg !538
  call void @llvm.dbg.value(metadata i8* null, metadata !536, metadata !DIExpression()), !dbg !538
  %2 = load %struct.block*, %struct.block** @heap_start, align 8, !dbg !539, !tbaa !305
  %3 = icmp eq %struct.block* %2, null, !dbg !541
  br i1 %3, label %4, label %14, !dbg !542

4:                                                ; preds = %1
  store %struct.block* null, %struct.block** @mini_free_list, align 8, !dbg !543, !tbaa !305
  call void @llvm.dbg.value(metadata i32 0, metadata !301, metadata !DIExpression()) #4, !dbg !547
  tail call void @llvm.memset.p0i8.i64(i8* noundef nonnull align 16 dereferenceable(112) bitcast ([14 x %struct.block*]* @free_list to i8*), i8 0, i64 112, i1 false) #4, !dbg !548, !tbaa !305
  call void @llvm.dbg.value(metadata i32 undef, metadata !301, metadata !DIExpression()) #4, !dbg !547
  call void @llvm.dbg.value(metadata i32 undef, metadata !301, metadata !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value)) #4, !dbg !547
  %5 = tail call i8* @mem_sbrk(i64 noundef 16) #4, !dbg !549
  call void @llvm.dbg.value(metadata i8* %5, metadata !303, metadata !DIExpression()) #4, !dbg !550
  %6 = icmp eq i8* %5, inttoptr (i64 -1 to i8*), !dbg !551
  br i1 %6, label %305, label %7, !dbg !552

7:                                                ; preds = %4
  call void @llvm.dbg.value(metadata i8* %5, metadata !303, metadata !DIExpression()) #4, !dbg !550
  %8 = getelementptr inbounds i8, i8* %5, i64 8, !dbg !553
  %9 = bitcast i8* %5 to <2 x i64>*, !dbg !554
  store <2 x i64> <i64 3, i64 3>, <2 x i64>* %9, align 8, !dbg !554, !tbaa !100
  store i8* %8, i8** bitcast (%struct.block** @heap_start to i8**), align 8, !dbg !555, !tbaa !305
  %10 = tail call fastcc %struct.block* @extend_heap(i64 noundef 4096) #4, !dbg !556
  %11 = icmp eq %struct.block* %10, null, !dbg !557
  %12 = icmp eq i64 %0, 0
  %13 = or i1 %12, %11, !dbg !558
  br i1 %13, label %305, label %16, !dbg !558

14:                                               ; preds = %1
  %15 = icmp eq i64 %0, 0, !dbg !559
  br i1 %15, label %305, label %16, !dbg !561

16:                                               ; preds = %7, %14
  %17 = icmp ult i64 %0, 9, !dbg !562
  br i1 %17, label %25, label %18, !dbg !564

18:                                               ; preds = %16
  call void @llvm.dbg.value(metadata i64 %0, metadata !337, metadata !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value)), !dbg !565
  call void @llvm.dbg.value(metadata i64 16, metadata !342, metadata !DIExpression()), !dbg !565
  %19 = add i64 %0, 23, !dbg !568
  %20 = and i64 %19, -16, !dbg !569
  call void @llvm.dbg.value(metadata i64 %20, metadata !533, metadata !DIExpression()), !dbg !538
  call void @llvm.dbg.value(metadata i64 %20, metadata !570, metadata !DIExpression()), !dbg !585
  call void @llvm.dbg.value(metadata %struct.block* null, metadata !574, metadata !DIExpression()), !dbg !585
  call void @llvm.dbg.value(metadata i64 -1, metadata !575, metadata !DIExpression()), !dbg !585
  %21 = icmp eq i64 %20, 16, !dbg !587
  %22 = load %struct.block*, %struct.block** @mini_free_list, align 8
  %23 = icmp ne %struct.block* %22, null
  %24 = select i1 %21, i1 %23, i1 false, !dbg !589
  br i1 %24, label %126, label %28, !dbg !589

25:                                               ; preds = %16
  call void @llvm.dbg.value(metadata i64 %20, metadata !533, metadata !DIExpression()), !dbg !538
  call void @llvm.dbg.value(metadata i64 %20, metadata !570, metadata !DIExpression()), !dbg !585
  call void @llvm.dbg.value(metadata %struct.block* null, metadata !574, metadata !DIExpression()), !dbg !585
  call void @llvm.dbg.value(metadata i64 -1, metadata !575, metadata !DIExpression()), !dbg !585
  %26 = load %struct.block*, %struct.block** @mini_free_list, align 8
  %27 = icmp eq %struct.block* %26, null
  br i1 %27, label %55, label %126, !dbg !589

28:                                               ; preds = %18
  call void @llvm.dbg.value(metadata i64 %20, metadata !221, metadata !DIExpression()), !dbg !590
  %29 = icmp ult i64 %20, 33, !dbg !592
  br i1 %29, label %55, label %30, !dbg !593

30:                                               ; preds = %28
  %31 = icmp ult i64 %20, 65, !dbg !594
  br i1 %31, label %55, label %32, !dbg !595

32:                                               ; preds = %30
  %33 = icmp ult i64 %20, 129, !dbg !596
  br i1 %33, label %55, label %34, !dbg !597

34:                                               ; preds = %32
  %35 = icmp ult i64 %20, 257, !dbg !598
  br i1 %35, label %55, label %36, !dbg !599

36:                                               ; preds = %34
  %37 = icmp ult i64 %20, 513, !dbg !600
  br i1 %37, label %55, label %38, !dbg !601

38:                                               ; preds = %36
  %39 = icmp ult i64 %20, 1025, !dbg !602
  br i1 %39, label %55, label %40, !dbg !603

40:                                               ; preds = %38
  %41 = icmp ult i64 %20, 2049, !dbg !604
  br i1 %41, label %55, label %42, !dbg !605

42:                                               ; preds = %40
  %43 = icmp ult i64 %20, 4097, !dbg !606
  br i1 %43, label %55, label %44, !dbg !607

44:                                               ; preds = %42
  %45 = icmp ult i64 %20, 8193, !dbg !608
  br i1 %45, label %55, label %46, !dbg !609

46:                                               ; preds = %44
  %47 = icmp ult i64 %20, 16385, !dbg !610
  br i1 %47, label %55, label %48, !dbg !611

48:                                               ; preds = %46
  %49 = icmp ult i64 %20, 32769, !dbg !612
  br i1 %49, label %55, label %50, !dbg !613

50:                                               ; preds = %48
  %51 = icmp ult i64 %20, 65537, !dbg !614
  br i1 %51, label %55, label %52, !dbg !615

52:                                               ; preds = %50
  %53 = icmp ult i64 %20, 131073, !dbg !616
  %54 = select i1 %53, i32 12, i32 13, !dbg !590
  br label %55, !dbg !590

55:                                               ; preds = %25, %52, %50, %48, %46, %44, %42, %40, %38, %36, %34, %32, %30, %28
  %56 = phi i1 [ %21, %28 ], [ %21, %30 ], [ %21, %32 ], [ %21, %34 ], [ %21, %36 ], [ %21, %38 ], [ %21, %40 ], [ %21, %42 ], [ %21, %44 ], [ %21, %46 ], [ %21, %48 ], [ %21, %50 ], [ %21, %52 ], [ true, %25 ]
  %57 = phi i64 [ %20, %28 ], [ %20, %30 ], [ %20, %32 ], [ %20, %34 ], [ %20, %36 ], [ %20, %38 ], [ %20, %40 ], [ %20, %42 ], [ %20, %44 ], [ %20, %46 ], [ %20, %48 ], [ %20, %50 ], [ %20, %52 ], [ 16, %25 ]
  %58 = phi i32 [ 0, %28 ], [ 1, %30 ], [ 2, %32 ], [ 3, %34 ], [ 4, %36 ], [ 5, %38 ], [ 6, %40 ], [ 7, %42 ], [ 8, %44 ], [ 9, %46 ], [ 10, %48 ], [ 11, %50 ], [ %54, %52 ], [ 0, %25 ], !dbg !590
  call void @llvm.dbg.value(metadata i32 %58, metadata !576, metadata !DIExpression()), !dbg !585
  call void @llvm.dbg.value(metadata i32 %58, metadata !577, metadata !DIExpression()), !dbg !617
  call void @llvm.dbg.value(metadata i64 -1, metadata !575, metadata !DIExpression()), !dbg !585
  call void @llvm.dbg.value(metadata %struct.block* null, metadata !574, metadata !DIExpression()), !dbg !585
  %59 = add nuw nsw i32 %58, 2
  %60 = zext i32 %58 to i64, !dbg !618
  %61 = zext i32 %59 to i64, !dbg !618
  br label %62, !dbg !618

62:                                               ; preds = %114, %55
  %63 = phi i64 [ %60, %55 ], [ %117, %114 ]
  %64 = phi i64 [ -1, %55 ], [ %116, %114 ]
  %65 = phi %struct.block* [ null, %55 ], [ %115, %114 ]
  call void @llvm.dbg.value(metadata i64 %63, metadata !577, metadata !DIExpression()), !dbg !617
  call void @llvm.dbg.value(metadata i64 %64, metadata !575, metadata !DIExpression()), !dbg !585
  call void @llvm.dbg.value(metadata %struct.block* %65, metadata !574, metadata !DIExpression()), !dbg !585
  %66 = getelementptr inbounds [14 x %struct.block*], [14 x %struct.block*]* @free_list, i64 0, i64 %63, !dbg !619
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !573, metadata !DIExpression()), !dbg !585
  %67 = load %struct.block*, %struct.block** %66, align 8, !dbg !620, !tbaa !176
  call void @llvm.dbg.value(metadata %struct.block* %67, metadata !573, metadata !DIExpression()), !dbg !585
  %68 = icmp eq %struct.block* %67, null, !dbg !621
  br i1 %68, label %114, label %69, !dbg !622

69:                                               ; preds = %62
  %70 = icmp ugt i64 %63, %61
  br i1 %70, label %92, label %71

71:                                               ; preds = %69, %86
  %72 = phi %struct.block* [ %90, %86 ], [ %67, %69 ]
  %73 = phi i64 [ %88, %86 ], [ %64, %69 ]
  %74 = phi %struct.block* [ %87, %86 ], [ %65, %69 ]
  call void @llvm.dbg.value(metadata i64 %73, metadata !575, metadata !DIExpression()), !dbg !585
  call void @llvm.dbg.value(metadata %struct.block* %74, metadata !574, metadata !DIExpression()), !dbg !585
  %75 = getelementptr %struct.block, %struct.block* %72, i64 0, i32 0, !dbg !623
  %76 = load i64, i64* %75, align 8, !dbg !623, !tbaa !111
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !113, metadata !DIExpression()), !dbg !624
  call void @llvm.dbg.value(metadata i64 %76, metadata !120, metadata !DIExpression()), !dbg !626
  %77 = and i64 %76, -16, !dbg !628
  %78 = icmp ult i64 %77, %57, !dbg !629
  br i1 %78, label %86, label %79, !dbg !630

79:                                               ; preds = %71
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !113, metadata !DIExpression()), !dbg !631
  call void @llvm.dbg.value(metadata i64 %76, metadata !120, metadata !DIExpression()), !dbg !633
  %80 = sub i64 %77, %57, !dbg !635
  call void @llvm.dbg.value(metadata i64 %80, metadata !579, metadata !DIExpression()), !dbg !636
  %81 = icmp eq i64 %80, 0, !dbg !637
  br i1 %81, label %126, label %82, !dbg !639

82:                                               ; preds = %79
  %83 = icmp ult i64 %80, %73, !dbg !640
  %84 = select i1 %83, %struct.block* %72, %struct.block* %74, !dbg !642
  %85 = select i1 %83, i64 %80, i64 %73, !dbg !642
  call void @llvm.dbg.value(metadata i64 %85, metadata !575, metadata !DIExpression()), !dbg !585
  call void @llvm.dbg.value(metadata %struct.block* %84, metadata !574, metadata !DIExpression()), !dbg !585
  br label %86

86:                                               ; preds = %82, %71
  %87 = phi %struct.block* [ %84, %82 ], [ %74, %71 ], !dbg !643
  %88 = phi i64 [ %85, %82 ], [ %73, %71 ], !dbg !644
  call void @llvm.dbg.value(metadata i64 %88, metadata !575, metadata !DIExpression()), !dbg !585
  call void @llvm.dbg.value(metadata %struct.block* %87, metadata !574, metadata !DIExpression()), !dbg !585
  %89 = getelementptr inbounds %struct.block, %struct.block* %72, i64 0, i32 1, i32 0, i32 0, !dbg !645
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !573, metadata !DIExpression()), !dbg !585
  %90 = load %struct.block*, %struct.block** %89, align 8, !dbg !620, !tbaa !176
  call void @llvm.dbg.value(metadata %struct.block* %90, metadata !573, metadata !DIExpression()), !dbg !585
  %91 = icmp eq %struct.block* %90, null, !dbg !621
  br i1 %91, label %114, label %71, !dbg !622, !llvm.loop !646

92:                                               ; preds = %69, %108
  %93 = phi %struct.block* [ %112, %108 ], [ %67, %69 ]
  %94 = phi i64 [ %110, %108 ], [ %64, %69 ]
  %95 = phi %struct.block* [ %109, %108 ], [ %65, %69 ]
  call void @llvm.dbg.value(metadata i64 %94, metadata !575, metadata !DIExpression()), !dbg !585
  call void @llvm.dbg.value(metadata %struct.block* %95, metadata !574, metadata !DIExpression()), !dbg !585
  %96 = getelementptr %struct.block, %struct.block* %93, i64 0, i32 0, !dbg !623
  %97 = load i64, i64* %96, align 8, !dbg !623, !tbaa !111
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !113, metadata !DIExpression()), !dbg !624
  call void @llvm.dbg.value(metadata i64 %97, metadata !120, metadata !DIExpression()), !dbg !626
  %98 = and i64 %97, -16, !dbg !628
  %99 = icmp ult i64 %98, %57, !dbg !629
  br i1 %99, label %108, label %100, !dbg !630

100:                                              ; preds = %92
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !113, metadata !DIExpression()), !dbg !631
  call void @llvm.dbg.value(metadata i64 %97, metadata !120, metadata !DIExpression()), !dbg !633
  %101 = sub i64 %98, %57, !dbg !635
  call void @llvm.dbg.value(metadata i64 %101, metadata !579, metadata !DIExpression()), !dbg !636
  %102 = icmp eq i64 %101, 0, !dbg !637
  br i1 %102, label %126, label %103, !dbg !639

103:                                              ; preds = %100
  %104 = icmp ult i64 %101, %94, !dbg !640
  %105 = select i1 %104, %struct.block* %93, %struct.block* %95, !dbg !642
  %106 = select i1 %104, i64 %101, i64 %94, !dbg !642
  call void @llvm.dbg.value(metadata i64 %106, metadata !575, metadata !DIExpression()), !dbg !585
  call void @llvm.dbg.value(metadata %struct.block* %105, metadata !574, metadata !DIExpression()), !dbg !585
  %107 = icmp eq %struct.block* %105, null, !dbg !648
  br i1 %107, label %108, label %126

108:                                              ; preds = %103, %92
  %109 = phi %struct.block* [ null, %103 ], [ %95, %92 ], !dbg !643
  %110 = phi i64 [ %106, %103 ], [ %94, %92 ], !dbg !644
  call void @llvm.dbg.value(metadata i64 %110, metadata !575, metadata !DIExpression()), !dbg !585
  call void @llvm.dbg.value(metadata %struct.block* %109, metadata !574, metadata !DIExpression()), !dbg !585
  %111 = getelementptr inbounds %struct.block, %struct.block* %93, i64 0, i32 1, i32 0, i32 0, !dbg !645
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !573, metadata !DIExpression()), !dbg !585
  %112 = load %struct.block*, %struct.block** %111, align 8, !dbg !620, !tbaa !176
  call void @llvm.dbg.value(metadata %struct.block* %112, metadata !573, metadata !DIExpression()), !dbg !585
  %113 = icmp eq %struct.block* %112, null, !dbg !621
  br i1 %113, label %114, label %92, !dbg !622, !llvm.loop !650

114:                                              ; preds = %86, %108, %62
  %115 = phi %struct.block* [ %65, %62 ], [ %109, %108 ], [ %87, %86 ], !dbg !643
  %116 = phi i64 [ %64, %62 ], [ %110, %108 ], [ %88, %86 ], !dbg !644
  %117 = add nuw nsw i64 %63, 1, !dbg !651
  call void @llvm.dbg.value(metadata i64 %117, metadata !577, metadata !DIExpression()), !dbg !617
  call void @llvm.dbg.value(metadata i64 %116, metadata !575, metadata !DIExpression()), !dbg !585
  call void @llvm.dbg.value(metadata %struct.block* %115, metadata !574, metadata !DIExpression()), !dbg !585
  %118 = icmp eq i64 %117, 14, !dbg !652
  br i1 %118, label %119, label %62, !dbg !618, !llvm.loop !653

119:                                              ; preds = %114
  call void @llvm.dbg.value(metadata %struct.block* %115, metadata !535, metadata !DIExpression()), !dbg !538
  %120 = icmp eq %struct.block* %115, null, !dbg !655
  br i1 %120, label %121, label %126, !dbg !657

121:                                              ; preds = %119
  call void @llvm.dbg.value(metadata i64 %20, metadata !658, metadata !DIExpression()), !dbg !662
  call void @llvm.dbg.value(metadata i64 4096, metadata !661, metadata !DIExpression()), !dbg !662
  %122 = icmp ugt i64 %57, 4096, !dbg !665
  %123 = select i1 %122, i64 %57, i64 4096, !dbg !666
  call void @llvm.dbg.value(metadata i64 %123, metadata !534, metadata !DIExpression()), !dbg !538
  %124 = tail call fastcc %struct.block* @extend_heap(i64 noundef %123), !dbg !667
  call void @llvm.dbg.value(metadata %struct.block* %124, metadata !535, metadata !DIExpression()), !dbg !538
  %125 = icmp eq %struct.block* %124, null, !dbg !668
  br i1 %125, label %305, label %126, !dbg !670

126:                                              ; preds = %79, %100, %103, %25, %18, %121, %119
  %127 = phi i1 [ %56, %121 ], [ %56, %119 ], [ true, %25 ], [ true, %18 ], [ %56, %103 ], [ %56, %100 ], [ %56, %79 ]
  %128 = phi i64 [ %57, %121 ], [ %57, %119 ], [ 16, %25 ], [ 16, %18 ], [ %57, %103 ], [ %57, %100 ], [ %57, %79 ]
  %129 = phi %struct.block* [ %124, %121 ], [ %115, %119 ], [ %26, %25 ], [ %22, %18 ], [ %93, %100 ], [ %105, %103 ], [ %72, %79 ], !dbg !538
  call void @llvm.dbg.value(metadata %struct.block* %129, metadata !535, metadata !DIExpression()), !dbg !538
  %130 = getelementptr %struct.block, %struct.block* %129, i64 0, i32 0, !dbg !671
  %131 = load i64, i64* %130, align 8, !dbg !671, !tbaa !111
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !113, metadata !DIExpression()), !dbg !672
  call void @llvm.dbg.value(metadata i64 %131, metadata !120, metadata !DIExpression()), !dbg !674
  %132 = and i64 %131, -16, !dbg !676
  call void @llvm.dbg.value(metadata i64 %132, metadata !537, metadata !DIExpression()), !dbg !538
  call void @llvm.dbg.value(metadata %struct.block* %129, metadata !677, metadata !DIExpression()) #4, !dbg !687
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !113, metadata !DIExpression()) #4, !dbg !689
  call void @llvm.dbg.value(metadata i64 %131, metadata !120, metadata !DIExpression()) #4, !dbg !691
  call void @llvm.dbg.value(metadata i64 %132, metadata !680, metadata !DIExpression()) #4, !dbg !687
  %133 = icmp eq i64 %132, 16, !dbg !693
  br i1 %133, label %134, label %148, !dbg !694

134:                                              ; preds = %126, %134
  %135 = phi %struct.block* [ %137, %134 ], [ null, %126 ], !dbg !695
  %136 = phi %struct.block** [ %141, %134 ], [ @mini_free_list, %126 ]
  %137 = load %struct.block*, %struct.block** %136, align 8, !dbg !695, !tbaa !176
  call void @llvm.dbg.value(metadata %struct.block* %137, metadata !681, metadata !DIExpression()) #4, !dbg !695
  call void @llvm.dbg.value(metadata %struct.block* %135, metadata !684, metadata !DIExpression()) #4, !dbg !695
  %138 = icmp ne %struct.block* %137, null, !dbg !696
  %139 = icmp ne %struct.block* %137, %129, !dbg !697
  %140 = and i1 %138, %139, !dbg !697
  call void @llvm.dbg.value(metadata %struct.block* %137, metadata !684, metadata !DIExpression()) #4, !dbg !695
  %141 = getelementptr inbounds %struct.block, %struct.block* %137, i64 0, i32 1, i32 0, i32 0, !dbg !698
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !681, metadata !DIExpression()) #4, !dbg !695
  br i1 %140, label %134, label %142, !dbg !700, !llvm.loop !701

142:                                              ; preds = %134
  %143 = icmp eq %struct.block* %135, null, !dbg !703
  %144 = getelementptr inbounds %struct.block, %struct.block* %129, i64 0, i32 1, i32 0, i32 0, !dbg !705
  %145 = load %struct.block*, %struct.block** %144, align 8, !dbg !705, !tbaa !176
  %146 = getelementptr inbounds %struct.block, %struct.block* %135, i64 0, i32 1, i32 0, i32 0, !dbg !706
  %147 = select i1 %143, %struct.block** @mini_free_list, %struct.block** %146, !dbg !706
  store %struct.block* %145, %struct.block** %147, align 8, !dbg !705, !tbaa !176
  store %struct.block* null, %struct.block** %144, align 8, !dbg !707, !tbaa !176
  br label %193, !dbg !708

148:                                              ; preds = %126
  call void @llvm.dbg.value(metadata i64 %132, metadata !221, metadata !DIExpression()) #4, !dbg !709
  %149 = icmp ult i64 %132, 33, !dbg !711
  br i1 %149, label %175, label %150, !dbg !712

150:                                              ; preds = %148
  %151 = icmp ult i64 %132, 65, !dbg !713
  br i1 %151, label %175, label %152, !dbg !714

152:                                              ; preds = %150
  %153 = icmp ult i64 %132, 129, !dbg !715
  br i1 %153, label %175, label %154, !dbg !716

154:                                              ; preds = %152
  %155 = icmp ult i64 %132, 257, !dbg !717
  br i1 %155, label %175, label %156, !dbg !718

156:                                              ; preds = %154
  %157 = icmp ult i64 %132, 513, !dbg !719
  br i1 %157, label %175, label %158, !dbg !720

158:                                              ; preds = %156
  %159 = icmp ult i64 %132, 1025, !dbg !721
  br i1 %159, label %175, label %160, !dbg !722

160:                                              ; preds = %158
  %161 = icmp ult i64 %132, 2049, !dbg !723
  br i1 %161, label %175, label %162, !dbg !724

162:                                              ; preds = %160
  %163 = icmp ult i64 %132, 4097, !dbg !725
  br i1 %163, label %175, label %164, !dbg !726

164:                                              ; preds = %162
  %165 = icmp ult i64 %132, 8193, !dbg !727
  br i1 %165, label %175, label %166, !dbg !728

166:                                              ; preds = %164
  %167 = icmp ult i64 %132, 16385, !dbg !729
  br i1 %167, label %175, label %168, !dbg !730

168:                                              ; preds = %166
  %169 = icmp ult i64 %132, 32769, !dbg !731
  br i1 %169, label %175, label %170, !dbg !732

170:                                              ; preds = %168
  %171 = icmp ult i64 %132, 65537, !dbg !733
  br i1 %171, label %175, label %172, !dbg !734

172:                                              ; preds = %170
  %173 = icmp ult i64 %132, 131073, !dbg !735
  %174 = select i1 %173, i64 12, i64 13, !dbg !709
  br label %175, !dbg !709

175:                                              ; preds = %172, %170, %168, %166, %164, %162, %160, %158, %156, %154, %152, %150, %148
  %176 = phi i64 [ 0, %148 ], [ 1, %150 ], [ 2, %152 ], [ 3, %154 ], [ 4, %156 ], [ 5, %158 ], [ 6, %160 ], [ 7, %162 ], [ 8, %164 ], [ 9, %166 ], [ 10, %168 ], [ 11, %170 ], [ %174, %172 ]
  call void @llvm.dbg.value(metadata i32 undef, metadata !685, metadata !DIExpression()) #4, !dbg !736
  %177 = getelementptr inbounds %struct.block, %struct.block* %129, i64 0, i32 1, i32 0, !dbg !737
  %178 = getelementptr inbounds %struct.block, %struct.block* %129, i64 0, i32 1, i32 0, i32 1, !dbg !739
  %179 = load %struct.block*, %struct.block** %178, align 8, !dbg !739, !tbaa !176
  %180 = icmp eq %struct.block* %179, null, !dbg !740
  %181 = getelementptr inbounds %struct.freechain_t, %struct.freechain_t* %177, i64 0, i32 0, !dbg !741
  %182 = load %struct.block*, %struct.block** %181, align 8, !dbg !741, !tbaa !176
  %183 = getelementptr inbounds %struct.block, %struct.block* %179, i64 0, i32 1, i32 0, i32 0, !dbg !742
  %184 = getelementptr inbounds [14 x %struct.block*], [14 x %struct.block*]* @free_list, i64 0, i64 %176, !dbg !742
  %185 = select i1 %180, %struct.block** %184, %struct.block** %183, !dbg !742
  store %struct.block* %182, %struct.block** %185, align 8, !dbg !741, !tbaa !176
  %186 = load %struct.block*, %struct.block** %181, align 8, !dbg !743, !tbaa !176
  %187 = icmp eq %struct.block* %186, null, !dbg !745
  br i1 %187, label %191, label %188, !dbg !746

188:                                              ; preds = %175
  %189 = load %struct.block*, %struct.block** %178, align 8, !dbg !747, !tbaa !176
  %190 = getelementptr inbounds %struct.block, %struct.block* %186, i64 0, i32 1, i32 0, i32 1, !dbg !748
  store %struct.block* %189, %struct.block** %190, align 8, !dbg !749, !tbaa !176
  br label %191, !dbg !750

191:                                              ; preds = %188, %175
  %192 = bitcast %struct.freechain_t* %177 to i8*
  tail call void @llvm.memset.p0i8.i64(i8* noundef nonnull align 8 dereferenceable(16) %192, i8 0, i64 16, i1 false) #4, !dbg !751
  br label %193

193:                                              ; preds = %142, %191
  %194 = phi i64 [ 6, %142 ], [ 2, %191 ], !dbg !752
  %195 = load i64, i64* %130, align 8, !dbg !752, !tbaa !111
  call void @llvm.dbg.value(metadata i64 %195, metadata !361, metadata !DIExpression()), !dbg !753
  %196 = and i64 %195, 2, !dbg !755
  call void @llvm.dbg.value(metadata i64 %195, metadata !367, metadata !DIExpression()), !dbg !756
  %197 = and i64 %195, 4, !dbg !758
  call void @llvm.dbg.value(metadata %struct.block* %129, metadata !373, metadata !DIExpression()), !dbg !759
  call void @llvm.dbg.value(metadata i64 %132, metadata !378, metadata !DIExpression()), !dbg !759
  call void @llvm.dbg.value(metadata i1 true, metadata !379, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !759
  call void @llvm.dbg.value(metadata i1 undef, metadata !380, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !759
  call void @llvm.dbg.value(metadata i1 undef, metadata !381, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !759
  call void @llvm.dbg.value(metadata i64 %132, metadata !392, metadata !DIExpression()), !dbg !761
  call void @llvm.dbg.value(metadata i1 true, metadata !397, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !761
  call void @llvm.dbg.value(metadata i1 undef, metadata !398, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !761
  call void @llvm.dbg.value(metadata i1 undef, metadata !399, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !761
  call void @llvm.dbg.value(metadata i64 undef, metadata !400, metadata !DIExpression()), !dbg !761
  %198 = or i64 %132, %196, !dbg !763
  %199 = or i64 %198, %197, !dbg !764
  %200 = or i64 %199, 1, !dbg !764
  call void @llvm.dbg.value(metadata !DIArgList(i64 %197, i64 undef), metadata !400, metadata !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value)), !dbg !761
  store i64 %200, i64* %130, align 8, !dbg !765, !tbaa !111
  %201 = bitcast %struct.block* %129 to i8*, !dbg !766
  call void @llvm.dbg.value(metadata %struct.block* %129, metadata !159, metadata !DIExpression()), !dbg !768
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !113, metadata !DIExpression()), !dbg !769
  call void @llvm.dbg.value(metadata !DIArgList(i64 %197, i64 undef), metadata !120, metadata !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value)), !dbg !771
  %202 = getelementptr inbounds i8, i8* %201, i64 %132, !dbg !773
  call void @llvm.dbg.value(metadata i8* %202, metadata !385, metadata !DIExpression()), !dbg !759
  %203 = bitcast i8* %202 to i64*, !dbg !774
  %204 = load i64, i64* %203, align 8, !dbg !774, !tbaa !111
  call void @llvm.dbg.value(metadata i64 %204, metadata !386, metadata !DIExpression()), !dbg !759
  call void @llvm.dbg.value(metadata i1 undef, metadata !387, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !759
  call void @llvm.dbg.value(metadata i64 %204, metadata !120, metadata !DIExpression()), !dbg !775
  call void @llvm.dbg.value(metadata i64 %204, metadata !388, metadata !DIExpression(DW_OP_constu, 18446744073709551600, DW_OP_and, DW_OP_stack_value)), !dbg !759
  call void @llvm.dbg.value(metadata i1 %133, metadata !389, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !759
  call void @llvm.dbg.value(metadata i64 %204, metadata !392, metadata !DIExpression(DW_OP_constu, 18446744073709551600, DW_OP_and, DW_OP_stack_value)), !dbg !777
  call void @llvm.dbg.value(metadata i1 undef, metadata !397, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !777
  call void @llvm.dbg.value(metadata i1 true, metadata !398, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !777
  call void @llvm.dbg.value(metadata i1 %133, metadata !399, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !777
  call void @llvm.dbg.value(metadata i64 %204, metadata !400, metadata !DIExpression(DW_OP_constu, 18446744073709551600, DW_OP_and, DW_OP_stack_value)), !dbg !777
  %205 = and i64 %204, -15, !dbg !779
  call void @llvm.dbg.value(metadata i64 %205, metadata !400, metadata !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_stack_value)), !dbg !777
  %206 = or i64 %205, %194, !dbg !780
  call void @llvm.dbg.value(metadata i64 %206, metadata !400, metadata !DIExpression()), !dbg !777
  store i64 %206, i64* %203, align 8, !dbg !781, !tbaa !111
  call void @llvm.dbg.value(metadata %struct.block* %129, metadata !782, metadata !DIExpression()), !dbg !796
  call void @llvm.dbg.value(metadata i64 %20, metadata !787, metadata !DIExpression()), !dbg !796
  %207 = load i64, i64* %130, align 8, !dbg !798, !tbaa !111
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !113, metadata !DIExpression()), !dbg !799
  call void @llvm.dbg.value(metadata i64 %207, metadata !120, metadata !DIExpression()), !dbg !801
  %208 = and i64 %207, -16, !dbg !803
  call void @llvm.dbg.value(metadata i64 %208, metadata !788, metadata !DIExpression()), !dbg !796
  %209 = sub i64 %208, %128, !dbg !804
  call void @llvm.dbg.value(metadata i64 %209, metadata !789, metadata !DIExpression()), !dbg !796
  call void @llvm.dbg.value(metadata i1 undef, metadata !790, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !796
  call void @llvm.dbg.value(metadata i1 undef, metadata !791, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !796
  %210 = icmp ugt i64 %209, 15, !dbg !805
  br i1 %210, label %211, label %292, !dbg !806

211:                                              ; preds = %193
  call void @llvm.dbg.value(metadata i1 undef, metadata !791, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !796
  call void @llvm.dbg.value(metadata i1 undef, metadata !790, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !796
  call void @llvm.dbg.value(metadata %struct.block* %129, metadata !373, metadata !DIExpression()), !dbg !807
  call void @llvm.dbg.value(metadata i64 %20, metadata !378, metadata !DIExpression()), !dbg !807
  call void @llvm.dbg.value(metadata i1 true, metadata !379, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !807
  call void @llvm.dbg.value(metadata i1 undef, metadata !380, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !807
  call void @llvm.dbg.value(metadata i1 undef, metadata !381, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !807
  call void @llvm.dbg.value(metadata i64 %20, metadata !392, metadata !DIExpression()), !dbg !809
  call void @llvm.dbg.value(metadata i1 true, metadata !397, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !809
  call void @llvm.dbg.value(metadata i1 undef, metadata !398, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !809
  call void @llvm.dbg.value(metadata i1 undef, metadata !399, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !809
  call void @llvm.dbg.value(metadata !DIArgList(i64 %207, i64 %20), metadata !400, metadata !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 2, DW_OP_and, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value)), !dbg !809
  %212 = and i64 %207, 6, !dbg !811
  %213 = or i64 %128, %212, !dbg !811
  %214 = or i64 %213, 1, !dbg !811
  call void @llvm.dbg.value(metadata !DIArgList(i64 %207, i64 undef, i64 %20), metadata !400, metadata !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 2, DW_OP_and, DW_OP_LLVM_arg, 2, DW_OP_or, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value)), !dbg !809
  store i64 %214, i64* %130, align 8, !dbg !812, !tbaa !111
  call void @llvm.dbg.value(metadata %struct.block* %129, metadata !159, metadata !DIExpression()), !dbg !813
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !113, metadata !DIExpression()), !dbg !815
  call void @llvm.dbg.value(metadata !DIArgList(i64 %207, i64 undef, i64 %20), metadata !120, metadata !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 2, DW_OP_and, DW_OP_LLVM_arg, 2, DW_OP_or, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value)), !dbg !817
  %215 = and i64 %128, -16, !dbg !819
  %216 = getelementptr inbounds i8, i8* %201, i64 %215, !dbg !820
  call void @llvm.dbg.value(metadata i8* %216, metadata !385, metadata !DIExpression()), !dbg !807
  %217 = bitcast i8* %216 to i64*, !dbg !821
  %218 = load i64, i64* %217, align 8, !dbg !821, !tbaa !111
  call void @llvm.dbg.value(metadata i64 %218, metadata !386, metadata !DIExpression()), !dbg !807
  call void @llvm.dbg.value(metadata i1 undef, metadata !387, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !807
  call void @llvm.dbg.value(metadata i64 %218, metadata !120, metadata !DIExpression()), !dbg !822
  call void @llvm.dbg.value(metadata i64 %218, metadata !388, metadata !DIExpression(DW_OP_constu, 18446744073709551600, DW_OP_and, DW_OP_stack_value)), !dbg !807
  call void @llvm.dbg.value(metadata i1 %21, metadata !389, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !807
  call void @llvm.dbg.value(metadata i64 %218, metadata !392, metadata !DIExpression(DW_OP_constu, 18446744073709551600, DW_OP_and, DW_OP_stack_value)), !dbg !824
  call void @llvm.dbg.value(metadata i1 undef, metadata !397, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !824
  call void @llvm.dbg.value(metadata i1 true, metadata !398, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !824
  call void @llvm.dbg.value(metadata i1 %21, metadata !399, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !824
  call void @llvm.dbg.value(metadata i64 %218, metadata !400, metadata !DIExpression(DW_OP_constu, 18446744073709551600, DW_OP_and, DW_OP_stack_value)), !dbg !824
  %219 = and i64 %218, -15, !dbg !826
  call void @llvm.dbg.value(metadata i64 %219, metadata !400, metadata !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_stack_value)), !dbg !824
  %220 = select i1 %127, i64 6, i64 2, !dbg !827
  %221 = or i64 %219, %220, !dbg !827
  call void @llvm.dbg.value(metadata i64 %221, metadata !400, metadata !DIExpression()), !dbg !824
  store i64 %221, i64* %217, align 8, !dbg !828, !tbaa !111
  call void @llvm.dbg.value(metadata i1 %21, metadata !795, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !829
  call void @llvm.dbg.value(metadata %struct.block* %129, metadata !159, metadata !DIExpression()), !dbg !830
  %222 = load i64, i64* %130, align 8, !dbg !832, !tbaa !111
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !113, metadata !DIExpression()), !dbg !833
  call void @llvm.dbg.value(metadata i64 %222, metadata !120, metadata !DIExpression()), !dbg !835
  %223 = and i64 %222, -16, !dbg !837
  %224 = getelementptr inbounds i8, i8* %201, i64 %223, !dbg !838
  call void @llvm.dbg.value(metadata i8* %224, metadata !792, metadata !DIExpression()), !dbg !829
  call void @llvm.dbg.value(metadata i8* %224, metadata !373, metadata !DIExpression()), !dbg !839
  call void @llvm.dbg.value(metadata i64 %209, metadata !378, metadata !DIExpression()), !dbg !839
  call void @llvm.dbg.value(metadata i1 false, metadata !379, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !839
  call void @llvm.dbg.value(metadata i1 true, metadata !380, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !839
  call void @llvm.dbg.value(metadata i1 %21, metadata !381, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !839
  call void @llvm.dbg.value(metadata i64 %209, metadata !392, metadata !DIExpression()), !dbg !841
  call void @llvm.dbg.value(metadata i1 false, metadata !397, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !841
  call void @llvm.dbg.value(metadata i1 true, metadata !398, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !841
  call void @llvm.dbg.value(metadata i1 %21, metadata !399, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !841
  call void @llvm.dbg.value(metadata i64 %209, metadata !400, metadata !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_stack_value)), !dbg !841
  %225 = or i64 %209, %220, !dbg !843
  call void @llvm.dbg.value(metadata !DIArgList(i64 %209, i64 %220), metadata !400, metadata !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value)), !dbg !841
  %226 = bitcast i8* %224 to i64*, !dbg !844
  store i64 %225, i64* %226, align 8, !dbg !845, !tbaa !111
  %227 = icmp eq i64 %209, 16
  br i1 %227, label %234, label %228, !dbg !846

228:                                              ; preds = %211
  call void @llvm.dbg.value(metadata i8* %224, metadata !407, metadata !DIExpression()), !dbg !847
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !113, metadata !DIExpression()), !dbg !849
  call void @llvm.dbg.value(metadata !DIArgList(i64 %209, i64 %220), metadata !120, metadata !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value)), !dbg !851
  %229 = and i64 %209, -16, !dbg !853
  %230 = getelementptr inbounds i8, i8* %224, i64 %229, !dbg !854
  %231 = getelementptr inbounds i8, i8* %230, i64 -8, !dbg !855
  %232 = bitcast i8* %231 to i64*, !dbg !856
  call void @llvm.dbg.value(metadata i64* %232, metadata !382, metadata !DIExpression()), !dbg !857
  store i64 %225, i64* %232, align 8, !dbg !858, !tbaa !100
  %233 = load i64, i64* %226, align 8, !dbg !859, !tbaa !111
  br label %234, !dbg !861

234:                                              ; preds = %228, %211
  %235 = phi i64 [ %233, %228 ], [ %225, %211 ], !dbg !859
  call void @llvm.dbg.value(metadata i8* %224, metadata !159, metadata !DIExpression()), !dbg !862
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !113, metadata !DIExpression()), !dbg !863
  call void @llvm.dbg.value(metadata i64 %235, metadata !120, metadata !DIExpression()), !dbg !865
  %236 = and i64 %235, -16, !dbg !867
  %237 = getelementptr inbounds i8, i8* %224, i64 %236, !dbg !868
  call void @llvm.dbg.value(metadata i8* %237, metadata !385, metadata !DIExpression()), !dbg !839
  %238 = bitcast i8* %237 to i64*, !dbg !869
  %239 = load i64, i64* %238, align 8, !dbg !869, !tbaa !111
  call void @llvm.dbg.value(metadata i64 %239, metadata !386, metadata !DIExpression()), !dbg !839
  call void @llvm.dbg.value(metadata i1 undef, metadata !387, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !839
  call void @llvm.dbg.value(metadata i64 %239, metadata !120, metadata !DIExpression()), !dbg !870
  call void @llvm.dbg.value(metadata i64 %239, metadata !388, metadata !DIExpression(DW_OP_constu, 18446744073709551600, DW_OP_and, DW_OP_stack_value)), !dbg !839
  call void @llvm.dbg.value(metadata i1 %227, metadata !389, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !839
  call void @llvm.dbg.value(metadata i64 %239, metadata !392, metadata !DIExpression(DW_OP_constu, 18446744073709551600, DW_OP_and, DW_OP_stack_value)), !dbg !872
  call void @llvm.dbg.value(metadata i1 undef, metadata !397, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !872
  call void @llvm.dbg.value(metadata i1 false, metadata !398, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !872
  call void @llvm.dbg.value(metadata i1 %227, metadata !399, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !872
  call void @llvm.dbg.value(metadata i64 %239, metadata !400, metadata !DIExpression(DW_OP_constu, 18446744073709551600, DW_OP_and, DW_OP_stack_value)), !dbg !872
  %240 = and i64 %239, -15, !dbg !874
  call void @llvm.dbg.value(metadata i64 %240, metadata !400, metadata !DIExpression()), !dbg !872
  %241 = or i64 %240, 4, !dbg !875
  %242 = select i1 %227, i64 %241, i64 %240, !dbg !875
  call void @llvm.dbg.value(metadata i64 %242, metadata !400, metadata !DIExpression()), !dbg !872
  store i64 %242, i64* %238, align 8, !dbg !876, !tbaa !111
  call void @llvm.dbg.value(metadata i8* %224, metadata !461, metadata !DIExpression()), !dbg !877
  %243 = load i64, i64* %226, align 8, !dbg !879, !tbaa !111
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !113, metadata !DIExpression()), !dbg !880
  call void @llvm.dbg.value(metadata i64 %243, metadata !120, metadata !DIExpression()), !dbg !882
  %244 = and i64 %243, -16, !dbg !884
  %245 = icmp eq i64 %244, 16, !dbg !885
  br i1 %245, label %246, label %250, !dbg !886

246:                                              ; preds = %234
  %247 = load %struct.block*, %struct.block** @mini_free_list, align 8, !dbg !887, !tbaa !305
  %248 = getelementptr inbounds i8, i8* %224, i64 8, !dbg !888
  %249 = bitcast i8* %248 to %struct.block**, !dbg !888
  store %struct.block* %247, %struct.block** %249, align 8, !dbg !889, !tbaa !176
  br label %289, !dbg !890

250:                                              ; preds = %234
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !113, metadata !DIExpression()), !dbg !891
  call void @llvm.dbg.value(metadata i64 %243, metadata !120, metadata !DIExpression()), !dbg !893
  call void @llvm.dbg.value(metadata i64 %244, metadata !221, metadata !DIExpression()), !dbg !895
  %251 = icmp ult i64 %244, 33, !dbg !897
  br i1 %251, label %277, label %252, !dbg !898

252:                                              ; preds = %250
  %253 = icmp ult i64 %244, 65, !dbg !899
  br i1 %253, label %277, label %254, !dbg !900

254:                                              ; preds = %252
  %255 = icmp ult i64 %244, 129, !dbg !901
  br i1 %255, label %277, label %256, !dbg !902

256:                                              ; preds = %254
  %257 = icmp ult i64 %244, 257, !dbg !903
  br i1 %257, label %277, label %258, !dbg !904

258:                                              ; preds = %256
  %259 = icmp ult i64 %244, 513, !dbg !905
  br i1 %259, label %277, label %260, !dbg !906

260:                                              ; preds = %258
  %261 = icmp ult i64 %244, 1025, !dbg !907
  br i1 %261, label %277, label %262, !dbg !908

262:                                              ; preds = %260
  %263 = icmp ult i64 %244, 2049, !dbg !909
  br i1 %263, label %277, label %264, !dbg !910

264:                                              ; preds = %262
  %265 = icmp ult i64 %244, 4097, !dbg !911
  br i1 %265, label %277, label %266, !dbg !912

266:                                              ; preds = %264
  %267 = icmp ult i64 %244, 8193, !dbg !913
  br i1 %267, label %277, label %268, !dbg !914

268:                                              ; preds = %266
  %269 = icmp ult i64 %244, 16385, !dbg !915
  br i1 %269, label %277, label %270, !dbg !916

270:                                              ; preds = %268
  %271 = icmp ult i64 %244, 32769, !dbg !917
  br i1 %271, label %277, label %272, !dbg !918

272:                                              ; preds = %270
  %273 = icmp ult i64 %244, 65537, !dbg !919
  br i1 %273, label %277, label %274, !dbg !920

274:                                              ; preds = %272
  %275 = icmp ult i64 %244, 131073, !dbg !921
  %276 = select i1 %275, i64 12, i64 13, !dbg !895
  br label %277, !dbg !895

277:                                              ; preds = %274, %272, %270, %268, %266, %264, %262, %260, %258, %256, %254, %252, %250
  %278 = phi i64 [ 0, %250 ], [ 1, %252 ], [ 2, %254 ], [ 3, %256 ], [ 4, %258 ], [ 5, %260 ], [ 6, %262 ], [ 7, %264 ], [ 8, %266 ], [ 9, %268 ], [ 10, %270 ], [ 11, %272 ], [ %276, %274 ]
  call void @llvm.dbg.value(metadata i32 undef, metadata !464, metadata !DIExpression()), !dbg !922
  %279 = getelementptr inbounds [14 x %struct.block*], [14 x %struct.block*]* @free_list, i64 0, i64 %278, !dbg !923
  %280 = load %struct.block*, %struct.block** %279, align 8, !dbg !923, !tbaa !305
  call void @llvm.dbg.value(metadata %struct.block* %280, metadata !467, metadata !DIExpression()), !dbg !922
  %281 = getelementptr inbounds i8, i8* %224, i64 8, !dbg !924
  %282 = bitcast i8* %281 to %struct.block**, !dbg !924
  store %struct.block* %280, %struct.block** %282, align 8, !dbg !925, !tbaa !176
  %283 = getelementptr inbounds i8, i8* %224, i64 16, !dbg !926
  %284 = bitcast i8* %283 to %struct.block**, !dbg !926
  store %struct.block* null, %struct.block** %284, align 8, !dbg !927, !tbaa !176
  %285 = icmp eq %struct.block* %280, null, !dbg !928
  br i1 %285, label %289, label %286, !dbg !929

286:                                              ; preds = %277
  %287 = getelementptr inbounds %struct.block, %struct.block* %280, i64 0, i32 1, i32 0, i32 1, !dbg !930
  %288 = bitcast %struct.block** %287 to i8**, !dbg !931
  store i8* %224, i8** %288, align 8, !dbg !931, !tbaa !176
  br label %289, !dbg !932

289:                                              ; preds = %286, %277, %246
  %290 = phi %struct.block** [ @mini_free_list, %246 ], [ %279, %286 ], [ %279, %277 ]
  %291 = bitcast %struct.block** %290 to i8**, !dbg !933
  store i8* %224, i8** %291, align 8, !dbg !933, !tbaa !305
  br label %302, !dbg !934

292:                                              ; preds = %193
  call void @llvm.dbg.value(metadata %struct.block* %129, metadata !373, metadata !DIExpression()), !dbg !935
  call void @llvm.dbg.value(metadata i64 %208, metadata !378, metadata !DIExpression()), !dbg !935
  call void @llvm.dbg.value(metadata i1 true, metadata !379, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !935
  call void @llvm.dbg.value(metadata i1 undef, metadata !380, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !935
  call void @llvm.dbg.value(metadata i1 undef, metadata !381, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !935
  call void @llvm.dbg.value(metadata i64 %208, metadata !392, metadata !DIExpression()), !dbg !938
  call void @llvm.dbg.value(metadata i1 true, metadata !397, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !938
  call void @llvm.dbg.value(metadata i1 undef, metadata !398, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !938
  call void @llvm.dbg.value(metadata i1 undef, metadata !399, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !938
  call void @llvm.dbg.value(metadata i64 undef, metadata !400, metadata !DIExpression()), !dbg !938
  %293 = and i64 %207, -10, !dbg !940
  %294 = or i64 %293, 1, !dbg !940
  call void @llvm.dbg.value(metadata !DIArgList(i64 %207, i64 undef), metadata !400, metadata !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 4, DW_OP_and, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value)), !dbg !938
  store i64 %294, i64* %130, align 8, !dbg !941, !tbaa !111
  call void @llvm.dbg.value(metadata %struct.block* %129, metadata !159, metadata !DIExpression()), !dbg !942
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !113, metadata !DIExpression()), !dbg !944
  call void @llvm.dbg.value(metadata !DIArgList(i64 %207, i64 undef), metadata !120, metadata !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 4, DW_OP_and, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value)), !dbg !946
  %295 = getelementptr inbounds i8, i8* %201, i64 %208, !dbg !948
  call void @llvm.dbg.value(metadata i8* %295, metadata !385, metadata !DIExpression()), !dbg !935
  %296 = bitcast i8* %295 to i64*, !dbg !949
  %297 = load i64, i64* %296, align 8, !dbg !949, !tbaa !111
  call void @llvm.dbg.value(metadata i64 %297, metadata !386, metadata !DIExpression()), !dbg !935
  call void @llvm.dbg.value(metadata i1 undef, metadata !387, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !935
  call void @llvm.dbg.value(metadata i64 %297, metadata !120, metadata !DIExpression()), !dbg !950
  call void @llvm.dbg.value(metadata i64 %297, metadata !388, metadata !DIExpression(DW_OP_constu, 18446744073709551600, DW_OP_and, DW_OP_stack_value)), !dbg !935
  %298 = icmp eq i64 %208, 16, !dbg !952
  call void @llvm.dbg.value(metadata i1 %298, metadata !389, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !935
  call void @llvm.dbg.value(metadata i64 %297, metadata !392, metadata !DIExpression(DW_OP_constu, 18446744073709551600, DW_OP_and, DW_OP_stack_value)), !dbg !953
  call void @llvm.dbg.value(metadata i1 undef, metadata !397, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !953
  call void @llvm.dbg.value(metadata i1 true, metadata !398, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !953
  call void @llvm.dbg.value(metadata i1 %298, metadata !399, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !953
  call void @llvm.dbg.value(metadata i64 %297, metadata !400, metadata !DIExpression(DW_OP_constu, 18446744073709551600, DW_OP_and, DW_OP_stack_value)), !dbg !953
  %299 = and i64 %297, -15, !dbg !955
  call void @llvm.dbg.value(metadata i64 %299, metadata !400, metadata !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_stack_value)), !dbg !953
  %300 = select i1 %298, i64 6, i64 2, !dbg !956
  %301 = or i64 %299, %300, !dbg !956
  call void @llvm.dbg.value(metadata i64 %301, metadata !400, metadata !DIExpression()), !dbg !953
  store i64 %301, i64* %296, align 8, !dbg !957, !tbaa !111
  br label %302

302:                                              ; preds = %289, %292
  call void @llvm.dbg.value(metadata %struct.block* %129, metadata !958, metadata !DIExpression()), !dbg !963
  %303 = getelementptr inbounds %struct.block, %struct.block* %129, i64 0, i32 1, !dbg !965
  %304 = bitcast %union.anon* %303 to i8*, !dbg !966
  call void @llvm.dbg.value(metadata i8* %304, metadata !536, metadata !DIExpression()), !dbg !538
  br label %305

305:                                              ; preds = %4, %121, %14, %7, %302
  %306 = phi i8* [ %304, %302 ], [ null, %7 ], [ null, %14 ], [ null, %121 ], [ null, %4 ], !dbg !538
  ret i8* %306, !dbg !967
}

; Function Attrs: nounwind uwtable
define dso_local void @mm_free(i8* noundef %0) local_unnamed_addr #0 !dbg !968 {
  call void @llvm.dbg.value(metadata i8* %0, metadata !972, metadata !DIExpression()), !dbg !975
  %2 = icmp eq i8* %0, null, !dbg !976
  br i1 %2, label %52, label %3, !dbg !978

3:                                                ; preds = %1
  call void @llvm.dbg.value(metadata i8* %0, metadata !351, metadata !DIExpression()), !dbg !979
  %4 = getelementptr inbounds i8, i8* %0, i64 -8, !dbg !981
  %5 = bitcast i8* %4 to %struct.block*, !dbg !982
  call void @llvm.dbg.value(metadata %struct.block* %5, metadata !973, metadata !DIExpression()), !dbg !975
  %6 = tail call fastcc %struct.block* @coalesce_block(%struct.block* noundef nonnull %5), !dbg !983
  call void @llvm.dbg.value(metadata %struct.block* %6, metadata !974, metadata !DIExpression()), !dbg !975
  call void @llvm.dbg.value(metadata %struct.block* %6, metadata !461, metadata !DIExpression()), !dbg !984
  %7 = getelementptr %struct.block, %struct.block* %6, i64 0, i32 0, !dbg !986
  %8 = load i64, i64* %7, align 8, !dbg !986, !tbaa !111
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !113, metadata !DIExpression()), !dbg !987
  call void @llvm.dbg.value(metadata i64 %8, metadata !120, metadata !DIExpression()), !dbg !989
  %9 = and i64 %8, -16, !dbg !991
  %10 = icmp eq i64 %9, 16, !dbg !992
  br i1 %10, label %11, label %14, !dbg !993

11:                                               ; preds = %3
  %12 = load %struct.block*, %struct.block** @mini_free_list, align 8, !dbg !994, !tbaa !305
  %13 = getelementptr inbounds %struct.block, %struct.block* %6, i64 0, i32 1, i32 0, i32 0, !dbg !995
  store %struct.block* %12, %struct.block** %13, align 8, !dbg !996, !tbaa !176
  br label %50, !dbg !997

14:                                               ; preds = %3
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !113, metadata !DIExpression()), !dbg !998
  call void @llvm.dbg.value(metadata i64 %8, metadata !120, metadata !DIExpression()), !dbg !1000
  call void @llvm.dbg.value(metadata i64 %9, metadata !221, metadata !DIExpression()), !dbg !1002
  %15 = icmp ult i64 %9, 33, !dbg !1004
  br i1 %15, label %41, label %16, !dbg !1005

16:                                               ; preds = %14
  %17 = icmp ult i64 %9, 65, !dbg !1006
  br i1 %17, label %41, label %18, !dbg !1007

18:                                               ; preds = %16
  %19 = icmp ult i64 %9, 129, !dbg !1008
  br i1 %19, label %41, label %20, !dbg !1009

20:                                               ; preds = %18
  %21 = icmp ult i64 %9, 257, !dbg !1010
  br i1 %21, label %41, label %22, !dbg !1011

22:                                               ; preds = %20
  %23 = icmp ult i64 %9, 513, !dbg !1012
  br i1 %23, label %41, label %24, !dbg !1013

24:                                               ; preds = %22
  %25 = icmp ult i64 %9, 1025, !dbg !1014
  br i1 %25, label %41, label %26, !dbg !1015

26:                                               ; preds = %24
  %27 = icmp ult i64 %9, 2049, !dbg !1016
  br i1 %27, label %41, label %28, !dbg !1017

28:                                               ; preds = %26
  %29 = icmp ult i64 %9, 4097, !dbg !1018
  br i1 %29, label %41, label %30, !dbg !1019

30:                                               ; preds = %28
  %31 = icmp ult i64 %9, 8193, !dbg !1020
  br i1 %31, label %41, label %32, !dbg !1021

32:                                               ; preds = %30
  %33 = icmp ult i64 %9, 16385, !dbg !1022
  br i1 %33, label %41, label %34, !dbg !1023

34:                                               ; preds = %32
  %35 = icmp ult i64 %9, 32769, !dbg !1024
  br i1 %35, label %41, label %36, !dbg !1025

36:                                               ; preds = %34
  %37 = icmp ult i64 %9, 65537, !dbg !1026
  br i1 %37, label %41, label %38, !dbg !1027

38:                                               ; preds = %36
  %39 = icmp ult i64 %9, 131073, !dbg !1028
  %40 = select i1 %39, i64 12, i64 13, !dbg !1002
  br label %41, !dbg !1002

41:                                               ; preds = %38, %36, %34, %32, %30, %28, %26, %24, %22, %20, %18, %16, %14
  %42 = phi i64 [ 0, %14 ], [ 1, %16 ], [ 2, %18 ], [ 3, %20 ], [ 4, %22 ], [ 5, %24 ], [ 6, %26 ], [ 7, %28 ], [ 8, %30 ], [ 9, %32 ], [ 10, %34 ], [ 11, %36 ], [ %40, %38 ]
  call void @llvm.dbg.value(metadata i32 undef, metadata !464, metadata !DIExpression()), !dbg !1029
  %43 = getelementptr inbounds [14 x %struct.block*], [14 x %struct.block*]* @free_list, i64 0, i64 %42, !dbg !1030
  %44 = load %struct.block*, %struct.block** %43, align 8, !dbg !1030, !tbaa !305
  call void @llvm.dbg.value(metadata %struct.block* %44, metadata !467, metadata !DIExpression()), !dbg !1029
  %45 = getelementptr inbounds %struct.block, %struct.block* %6, i64 0, i32 1, i32 0, i32 0, !dbg !1031
  store %struct.block* %44, %struct.block** %45, align 8, !dbg !1032, !tbaa !176
  %46 = getelementptr inbounds %struct.block, %struct.block* %6, i64 0, i32 1, i32 0, i32 1, !dbg !1033
  store %struct.block* null, %struct.block** %46, align 8, !dbg !1034, !tbaa !176
  %47 = icmp eq %struct.block* %44, null, !dbg !1035
  br i1 %47, label %50, label %48, !dbg !1036

48:                                               ; preds = %41
  %49 = getelementptr inbounds %struct.block, %struct.block* %44, i64 0, i32 1, i32 0, i32 1, !dbg !1037
  store %struct.block* %6, %struct.block** %49, align 8, !dbg !1038, !tbaa !176
  br label %50, !dbg !1039

50:                                               ; preds = %11, %41, %48
  %51 = phi %struct.block** [ @mini_free_list, %11 ], [ %43, %48 ], [ %43, %41 ]
  store %struct.block* %6, %struct.block** %51, align 8, !dbg !1040, !tbaa !305
  br label %52

52:                                               ; preds = %1, %50
  ret void, !dbg !1041
}

; Function Attrs: nounwind uwtable
define internal fastcc %struct.block* @coalesce_block(%struct.block* noundef %0) unnamed_addr #0 !dbg !1042 {
  call void @llvm.dbg.value(metadata %struct.block* %0, metadata !1044, metadata !DIExpression()), !dbg !1059
  %2 = getelementptr %struct.block, %struct.block* %0, i64 0, i32 0, !dbg !1060
  %3 = load i64, i64* %2, align 8, !dbg !1060, !tbaa !111
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !113, metadata !DIExpression()), !dbg !1061
  call void @llvm.dbg.value(metadata i64 %3, metadata !120, metadata !DIExpression()), !dbg !1063
  %4 = and i64 %3, -16, !dbg !1065
  call void @llvm.dbg.value(metadata i64 %4, metadata !1045, metadata !DIExpression()), !dbg !1059
  call void @llvm.dbg.value(metadata i64 %3, metadata !361, metadata !DIExpression()), !dbg !1066
  %5 = and i64 %3, 2, !dbg !1068
  %6 = icmp ne i64 %5, 0, !dbg !1069
  call void @llvm.dbg.value(metadata i1 %6, metadata !1046, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !1059
  call void @llvm.dbg.value(metadata i64 %3, metadata !367, metadata !DIExpression()), !dbg !1070
  %7 = and i64 %3, 4, !dbg !1072
  %8 = icmp eq i64 %7, 0, !dbg !1073
  call void @llvm.dbg.value(metadata i1 %8, metadata !1047, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !1059
  call void @llvm.dbg.value(metadata %struct.block* %0, metadata !159, metadata !DIExpression()), !dbg !1074
  %9 = bitcast %struct.block* %0 to i8*, !dbg !1076
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !113, metadata !DIExpression()), !dbg !1077
  call void @llvm.dbg.value(metadata i64 %3, metadata !120, metadata !DIExpression()), !dbg !1079
  %10 = getelementptr inbounds i8, i8* %9, i64 %4, !dbg !1081
  %11 = bitcast i8* %10 to %struct.block*, !dbg !1082
  call void @llvm.dbg.value(metadata %struct.block* %11, metadata !1048, metadata !DIExpression()), !dbg !1059
  %12 = bitcast i8* %10 to i64*, !dbg !1083
  %13 = load i64, i64* %12, align 8, !dbg !1083, !tbaa !111
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !187, metadata !DIExpression()), !dbg !1084
  call void @llvm.dbg.value(metadata i64 %13, metadata !194, metadata !DIExpression()), !dbg !1086
  %14 = and i64 %13, 1, !dbg !1088
  %15 = icmp ne i64 %14, 0, !dbg !1089
  call void @llvm.dbg.value(metadata i1 %15, metadata !1049, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !1059
  call void @llvm.dbg.value(metadata i64 %3, metadata !361, metadata !DIExpression()), !dbg !1090
  call void @llvm.dbg.value(metadata i1 %6, metadata !1050, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !1059
  call void @llvm.dbg.value(metadata i64 %3, metadata !367, metadata !DIExpression()), !dbg !1092
  call void @llvm.dbg.value(metadata i1 %8, metadata !1051, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !1059
  %16 = xor i1 %6, true, !dbg !1094
  %17 = xor i1 %15, true, !dbg !1094
  %18 = select i1 %16, i1 true, i1 %17, !dbg !1094
  br i1 %18, label %36, label %19, !dbg !1094

19:                                               ; preds = %1
  call void @llvm.dbg.value(metadata %struct.block* %0, metadata !373, metadata !DIExpression()), !dbg !1095
  call void @llvm.dbg.value(metadata i64 %4, metadata !378, metadata !DIExpression()), !dbg !1095
  call void @llvm.dbg.value(metadata i1 false, metadata !379, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !1095
  call void @llvm.dbg.value(metadata i1 %6, metadata !380, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !1095
  call void @llvm.dbg.value(metadata i1 %8, metadata !381, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !1095
  call void @llvm.dbg.value(metadata i64 %4, metadata !392, metadata !DIExpression()), !dbg !1098
  call void @llvm.dbg.value(metadata i1 false, metadata !397, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !1098
  call void @llvm.dbg.value(metadata i1 %6, metadata !398, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !1098
  call void @llvm.dbg.value(metadata i1 %8, metadata !399, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !1098
  call void @llvm.dbg.value(metadata i64 %4, metadata !400, metadata !DIExpression()), !dbg !1098
  call void @llvm.dbg.value(metadata i64 %4, metadata !400, metadata !DIExpression()), !dbg !1098
  call void @llvm.dbg.value(metadata i64 %3, metadata !400, metadata !DIExpression(DW_OP_constu, 18446744073709551602, DW_OP_and, DW_OP_stack_value)), !dbg !1098
  %20 = and i64 %3, -10, !dbg !1100
  call void @llvm.dbg.value(metadata i64 %20, metadata !400, metadata !DIExpression()), !dbg !1098
  store i64 %20, i64* %2, align 8, !dbg !1101, !tbaa !111
  %21 = icmp ult i64 %4, 17
  br i1 %21, label %26, label %22, !dbg !1102

22:                                               ; preds = %19
  call void @llvm.dbg.value(metadata %struct.block* %0, metadata !407, metadata !DIExpression()), !dbg !1103
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !113, metadata !DIExpression()), !dbg !1105
  call void @llvm.dbg.value(metadata i64 %20, metadata !120, metadata !DIExpression()), !dbg !1107
  %23 = getelementptr inbounds i8, i8* %10, i64 -8, !dbg !1109
  %24 = bitcast i8* %23 to i64*, !dbg !1110
  call void @llvm.dbg.value(metadata i64* %24, metadata !382, metadata !DIExpression()), !dbg !1111
  store i64 %20, i64* %24, align 8, !dbg !1112, !tbaa !100
  %25 = load i64, i64* %2, align 8, !dbg !1113, !tbaa !111
  br label %26, !dbg !1115

26:                                               ; preds = %19, %22
  %27 = phi i64 [ %25, %22 ], [ %20, %19 ], !dbg !1113
  call void @llvm.dbg.value(metadata %struct.block* %0, metadata !159, metadata !DIExpression()), !dbg !1116
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !113, metadata !DIExpression()), !dbg !1117
  call void @llvm.dbg.value(metadata i64 %27, metadata !120, metadata !DIExpression()), !dbg !1119
  %28 = and i64 %27, -16, !dbg !1121
  %29 = getelementptr inbounds i8, i8* %9, i64 %28, !dbg !1122
  call void @llvm.dbg.value(metadata i8* %29, metadata !385, metadata !DIExpression()), !dbg !1095
  %30 = bitcast i8* %29 to i64*, !dbg !1123
  %31 = load i64, i64* %30, align 8, !dbg !1123, !tbaa !111
  call void @llvm.dbg.value(metadata i64 %31, metadata !386, metadata !DIExpression()), !dbg !1095
  call void @llvm.dbg.value(metadata i1 undef, metadata !387, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !1095
  call void @llvm.dbg.value(metadata i64 %31, metadata !120, metadata !DIExpression()), !dbg !1124
  call void @llvm.dbg.value(metadata i64 %31, metadata !388, metadata !DIExpression(DW_OP_constu, 18446744073709551600, DW_OP_and, DW_OP_stack_value)), !dbg !1095
  %32 = icmp eq i64 %4, 16, !dbg !1126
  call void @llvm.dbg.value(metadata i1 %32, metadata !389, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !1095
  call void @llvm.dbg.value(metadata i64 %31, metadata !392, metadata !DIExpression(DW_OP_constu, 18446744073709551600, DW_OP_and, DW_OP_stack_value)), !dbg !1127
  call void @llvm.dbg.value(metadata i1 undef, metadata !397, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !1127
  call void @llvm.dbg.value(metadata i1 false, metadata !398, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !1127
  call void @llvm.dbg.value(metadata i1 %32, metadata !399, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !1127
  call void @llvm.dbg.value(metadata i64 %31, metadata !400, metadata !DIExpression(DW_OP_constu, 18446744073709551600, DW_OP_and, DW_OP_stack_value)), !dbg !1127
  %33 = and i64 %31, -15, !dbg !1129
  call void @llvm.dbg.value(metadata i64 %33, metadata !400, metadata !DIExpression()), !dbg !1127
  call void @llvm.dbg.value(metadata i64 %33, metadata !400, metadata !DIExpression()), !dbg !1127
  %34 = or i64 %33, 4, !dbg !1130
  %35 = select i1 %32, i64 %34, i64 %33, !dbg !1130
  call void @llvm.dbg.value(metadata i64 %35, metadata !400, metadata !DIExpression()), !dbg !1127
  store i64 %35, i64* %30, align 8, !dbg !1131, !tbaa !111
  br label %422, !dbg !1132

36:                                               ; preds = %1
  %37 = select i1 %16, i1 true, i1 %15, !dbg !1133
  br i1 %37, label %123, label %38, !dbg !1133

38:                                               ; preds = %36
  call void @llvm.dbg.value(metadata %struct.block* %11, metadata !677, metadata !DIExpression()) #4, !dbg !1134
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !113, metadata !DIExpression()) #4, !dbg !1137
  call void @llvm.dbg.value(metadata i64 %13, metadata !120, metadata !DIExpression()) #4, !dbg !1139
  %39 = and i64 %13, -16, !dbg !1141
  call void @llvm.dbg.value(metadata i64 %39, metadata !680, metadata !DIExpression()) #4, !dbg !1134
  %40 = icmp eq i64 %39, 16, !dbg !1142
  br i1 %40, label %41, label %56, !dbg !1143

41:                                               ; preds = %38, %41
  %42 = phi %struct.block* [ %44, %41 ], [ null, %38 ], !dbg !1144
  %43 = phi %struct.block** [ %48, %41 ], [ @mini_free_list, %38 ]
  %44 = load %struct.block*, %struct.block** %43, align 8, !dbg !1144, !tbaa !176
  call void @llvm.dbg.value(metadata %struct.block* %44, metadata !681, metadata !DIExpression()) #4, !dbg !1144
  call void @llvm.dbg.value(metadata %struct.block* %42, metadata !684, metadata !DIExpression()) #4, !dbg !1144
  %45 = icmp ne %struct.block* %44, null, !dbg !1145
  %46 = icmp ne %struct.block* %44, %11, !dbg !1146
  %47 = and i1 %45, %46, !dbg !1146
  call void @llvm.dbg.value(metadata %struct.block* %44, metadata !684, metadata !DIExpression()) #4, !dbg !1144
  %48 = getelementptr inbounds %struct.block, %struct.block* %44, i64 0, i32 1, i32 0, i32 0, !dbg !1147
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !681, metadata !DIExpression()) #4, !dbg !1144
  br i1 %47, label %41, label %49, !dbg !1148, !llvm.loop !1149

49:                                               ; preds = %41
  %50 = icmp eq %struct.block* %42, null, !dbg !1151
  %51 = getelementptr inbounds i8, i8* %10, i64 8, !dbg !1152
  %52 = bitcast i8* %51 to %struct.block**, !dbg !1152
  %53 = load %struct.block*, %struct.block** %52, align 8, !dbg !1152, !tbaa !176
  %54 = getelementptr inbounds %struct.block, %struct.block* %42, i64 0, i32 1, i32 0, i32 0, !dbg !1153
  %55 = select i1 %50, %struct.block** @mini_free_list, %struct.block** %54, !dbg !1153
  store %struct.block* %53, %struct.block** %55, align 8, !dbg !1152, !tbaa !176
  store %struct.block* null, %struct.block** %52, align 8, !dbg !1154, !tbaa !176
  br label %101, !dbg !1155

56:                                               ; preds = %38
  call void @llvm.dbg.value(metadata i64 %39, metadata !221, metadata !DIExpression()) #4, !dbg !1156
  %57 = icmp ult i64 %39, 33, !dbg !1158
  br i1 %57, label %83, label %58, !dbg !1159

58:                                               ; preds = %56
  %59 = icmp ult i64 %39, 65, !dbg !1160
  br i1 %59, label %83, label %60, !dbg !1161

60:                                               ; preds = %58
  %61 = icmp ult i64 %39, 129, !dbg !1162
  br i1 %61, label %83, label %62, !dbg !1163

62:                                               ; preds = %60
  %63 = icmp ult i64 %39, 257, !dbg !1164
  br i1 %63, label %83, label %64, !dbg !1165

64:                                               ; preds = %62
  %65 = icmp ult i64 %39, 513, !dbg !1166
  br i1 %65, label %83, label %66, !dbg !1167

66:                                               ; preds = %64
  %67 = icmp ult i64 %39, 1025, !dbg !1168
  br i1 %67, label %83, label %68, !dbg !1169

68:                                               ; preds = %66
  %69 = icmp ult i64 %39, 2049, !dbg !1170
  br i1 %69, label %83, label %70, !dbg !1171

70:                                               ; preds = %68
  %71 = icmp ult i64 %39, 4097, !dbg !1172
  br i1 %71, label %83, label %72, !dbg !1173

72:                                               ; preds = %70
  %73 = icmp ult i64 %39, 8193, !dbg !1174
  br i1 %73, label %83, label %74, !dbg !1175

74:                                               ; preds = %72
  %75 = icmp ult i64 %39, 16385, !dbg !1176
  br i1 %75, label %83, label %76, !dbg !1177

76:                                               ; preds = %74
  %77 = icmp ult i64 %39, 32769, !dbg !1178
  br i1 %77, label %83, label %78, !dbg !1179

78:                                               ; preds = %76
  %79 = icmp ult i64 %39, 65537, !dbg !1180
  br i1 %79, label %83, label %80, !dbg !1181

80:                                               ; preds = %78
  %81 = icmp ult i64 %39, 131073, !dbg !1182
  %82 = select i1 %81, i64 12, i64 13, !dbg !1156
  br label %83, !dbg !1156

83:                                               ; preds = %80, %78, %76, %74, %72, %70, %68, %66, %64, %62, %60, %58, %56
  %84 = phi i64 [ 0, %56 ], [ 1, %58 ], [ 2, %60 ], [ 3, %62 ], [ 4, %64 ], [ 5, %66 ], [ 6, %68 ], [ 7, %70 ], [ 8, %72 ], [ 9, %74 ], [ 10, %76 ], [ 11, %78 ], [ %82, %80 ]
  call void @llvm.dbg.value(metadata i32 undef, metadata !685, metadata !DIExpression()) #4, !dbg !1183
  %85 = getelementptr inbounds i8, i8* %10, i64 8, !dbg !1184
  %86 = getelementptr inbounds i8, i8* %10, i64 16, !dbg !1185
  %87 = bitcast i8* %86 to %struct.block**, !dbg !1185
  %88 = load %struct.block*, %struct.block** %87, align 8, !dbg !1185, !tbaa !176
  %89 = icmp eq %struct.block* %88, null, !dbg !1186
  %90 = bitcast i8* %85 to %struct.block**, !dbg !1187
  %91 = load %struct.block*, %struct.block** %90, align 8, !dbg !1187, !tbaa !176
  %92 = getelementptr inbounds %struct.block, %struct.block* %88, i64 0, i32 1, i32 0, i32 0, !dbg !1188
  %93 = getelementptr inbounds [14 x %struct.block*], [14 x %struct.block*]* @free_list, i64 0, i64 %84, !dbg !1188
  %94 = select i1 %89, %struct.block** %93, %struct.block** %92, !dbg !1188
  store %struct.block* %91, %struct.block** %94, align 8, !dbg !1187, !tbaa !176
  %95 = load %struct.block*, %struct.block** %90, align 8, !dbg !1189, !tbaa !176
  %96 = icmp eq %struct.block* %95, null, !dbg !1190
  br i1 %96, label %100, label %97, !dbg !1191

97:                                               ; preds = %83
  %98 = load %struct.block*, %struct.block** %87, align 8, !dbg !1192, !tbaa !176
  %99 = getelementptr inbounds %struct.block, %struct.block* %95, i64 0, i32 1, i32 0, i32 1, !dbg !1193
  store %struct.block* %98, %struct.block** %99, align 8, !dbg !1194, !tbaa !176
  br label %100, !dbg !1195

100:                                              ; preds = %97, %83
  tail call void @llvm.memset.p0i8.i64(i8* noundef nonnull align 8 dereferenceable(16) %85, i8 0, i64 16, i1 false) #4, !dbg !1196
  br label %101

101:                                              ; preds = %49, %100
  %102 = load i64, i64* %12, align 8, !dbg !1197, !tbaa !111
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !113, metadata !DIExpression()), !dbg !1198
  call void @llvm.dbg.value(metadata i64 %102, metadata !120, metadata !DIExpression()), !dbg !1200
  %103 = and i64 %102, -16, !dbg !1202
  %104 = add i64 %103, %4, !dbg !1203
  call void @llvm.dbg.value(metadata i64 %104, metadata !1045, metadata !DIExpression()), !dbg !1059
  call void @llvm.dbg.value(metadata %struct.block* %0, metadata !373, metadata !DIExpression()), !dbg !1204
  call void @llvm.dbg.value(metadata i64 %104, metadata !378, metadata !DIExpression()), !dbg !1204
  call void @llvm.dbg.value(metadata i1 false, metadata !379, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !1204
  call void @llvm.dbg.value(metadata i1 %6, metadata !380, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !1204
  call void @llvm.dbg.value(metadata i1 %8, metadata !381, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !1204
  call void @llvm.dbg.value(metadata i64 %104, metadata !392, metadata !DIExpression()), !dbg !1206
  call void @llvm.dbg.value(metadata i1 false, metadata !397, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !1206
  call void @llvm.dbg.value(metadata i1 %6, metadata !398, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !1206
  call void @llvm.dbg.value(metadata i1 %8, metadata !399, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !1206
  call void @llvm.dbg.value(metadata i64 %104, metadata !400, metadata !DIExpression()), !dbg !1206
  call void @llvm.dbg.value(metadata i64 %104, metadata !400, metadata !DIExpression()), !dbg !1206
  call void @llvm.dbg.value(metadata !DIArgList(i64 %5, i64 %104), metadata !400, metadata !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value)), !dbg !1206
  %105 = and i64 %3, 6, !dbg !1208
  %106 = or i64 %105, %104, !dbg !1209
  call void @llvm.dbg.value(metadata !DIArgList(i64 %7, i64 %5, i64 %104), metadata !400, metadata !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_arg, 2, DW_OP_or, DW_OP_or, DW_OP_stack_value)), !dbg !1206
  store i64 %106, i64* %2, align 8, !dbg !1210, !tbaa !111
  %107 = icmp ult i64 %104, 17
  br i1 %107, label %113, label %108, !dbg !1211

108:                                              ; preds = %101
  call void @llvm.dbg.value(metadata %struct.block* %0, metadata !407, metadata !DIExpression()), !dbg !1212
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !113, metadata !DIExpression()), !dbg !1214
  call void @llvm.dbg.value(metadata !DIArgList(i64 %7, i64 %5, i64 %104), metadata !120, metadata !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_arg, 2, DW_OP_or, DW_OP_or, DW_OP_stack_value)), !dbg !1216
  %109 = getelementptr inbounds i8, i8* %9, i64 %104, !dbg !1218
  %110 = getelementptr inbounds i8, i8* %109, i64 -8, !dbg !1219
  %111 = bitcast i8* %110 to i64*, !dbg !1220
  call void @llvm.dbg.value(metadata i64* %111, metadata !382, metadata !DIExpression()), !dbg !1221
  store i64 %106, i64* %111, align 8, !dbg !1222, !tbaa !100
  %112 = load i64, i64* %2, align 8, !dbg !1223, !tbaa !111
  br label %113, !dbg !1225

113:                                              ; preds = %101, %108
  %114 = phi i64 [ %112, %108 ], [ %106, %101 ], !dbg !1223
  call void @llvm.dbg.value(metadata %struct.block* %0, metadata !159, metadata !DIExpression()), !dbg !1226
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !113, metadata !DIExpression()), !dbg !1227
  call void @llvm.dbg.value(metadata i64 %114, metadata !120, metadata !DIExpression()), !dbg !1229
  %115 = and i64 %114, -16, !dbg !1231
  %116 = getelementptr inbounds i8, i8* %9, i64 %115, !dbg !1232
  call void @llvm.dbg.value(metadata i8* %116, metadata !385, metadata !DIExpression()), !dbg !1204
  %117 = bitcast i8* %116 to i64*, !dbg !1233
  %118 = load i64, i64* %117, align 8, !dbg !1233, !tbaa !111
  call void @llvm.dbg.value(metadata i64 %118, metadata !386, metadata !DIExpression()), !dbg !1204
  call void @llvm.dbg.value(metadata i1 undef, metadata !387, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !1204
  call void @llvm.dbg.value(metadata i64 %118, metadata !120, metadata !DIExpression()), !dbg !1234
  call void @llvm.dbg.value(metadata i64 %118, metadata !388, metadata !DIExpression(DW_OP_constu, 18446744073709551600, DW_OP_and, DW_OP_stack_value)), !dbg !1204
  %119 = icmp eq i64 %104, 16, !dbg !1236
  call void @llvm.dbg.value(metadata i1 %119, metadata !389, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !1204
  call void @llvm.dbg.value(metadata i64 %118, metadata !392, metadata !DIExpression(DW_OP_constu, 18446744073709551600, DW_OP_and, DW_OP_stack_value)), !dbg !1237
  call void @llvm.dbg.value(metadata i1 undef, metadata !397, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !1237
  call void @llvm.dbg.value(metadata i1 false, metadata !398, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !1237
  call void @llvm.dbg.value(metadata i1 %119, metadata !399, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !1237
  call void @llvm.dbg.value(metadata i64 %118, metadata !400, metadata !DIExpression(DW_OP_constu, 18446744073709551600, DW_OP_and, DW_OP_stack_value)), !dbg !1237
  %120 = and i64 %118, -15, !dbg !1239
  call void @llvm.dbg.value(metadata i64 %120, metadata !400, metadata !DIExpression()), !dbg !1237
  call void @llvm.dbg.value(metadata i64 %120, metadata !400, metadata !DIExpression()), !dbg !1237
  %121 = or i64 %120, 4, !dbg !1240
  %122 = select i1 %119, i64 %121, i64 %120, !dbg !1240
  call void @llvm.dbg.value(metadata i64 %122, metadata !400, metadata !DIExpression()), !dbg !1237
  store i64 %122, i64* %117, align 8, !dbg !1241, !tbaa !111
  br label %422, !dbg !1242

123:                                              ; preds = %36
  %124 = select i1 %6, i1 true, i1 %17, !dbg !1243
  br i1 %124, label %240, label %125, !dbg !1243

125:                                              ; preds = %123
  br i1 %8, label %129, label %126, !dbg !1244

126:                                              ; preds = %125
  %127 = getelementptr inbounds %struct.block, %struct.block* %0, i64 -1, i32 1, !dbg !1245
  %128 = bitcast %union.anon* %127 to %struct.block*, !dbg !1248
  call void @llvm.dbg.value(metadata %struct.block* %128, metadata !1052, metadata !DIExpression()), !dbg !1249
  br label %151, !dbg !1250

129:                                              ; preds = %125
  call void @llvm.dbg.value(metadata %struct.block* %0, metadata !1251, metadata !DIExpression()) #4, !dbg !1259
  %130 = tail call i8* @mem_heap_lo() #4, !dbg !1262
  %131 = getelementptr inbounds i8, i8* %130, i64 8, !dbg !1264
  %132 = bitcast i8* %131 to %struct.block*, !dbg !1265
  %133 = icmp eq %struct.block* %132, %0, !dbg !1266
  br i1 %133, label %151, label %134, !dbg !1267

134:                                              ; preds = %129
  %135 = load i64, i64* %2, align 8, !dbg !1268, !tbaa !111
  call void @llvm.dbg.value(metadata i64 %135, metadata !361, metadata !DIExpression()) #4, !dbg !1269
  %136 = and i64 %135, 2, !dbg !1271
  %137 = icmp eq i64 %136, 0, !dbg !1272
  br i1 %137, label %138, label %151, !dbg !1273

138:                                              ; preds = %134
  call void @llvm.dbg.value(metadata i64 %135, metadata !367, metadata !DIExpression()) #4, !dbg !1274
  %139 = and i64 %135, 4, !dbg !1276
  %140 = icmp eq i64 %139, 0, !dbg !1277
  br i1 %140, label %144, label %141, !dbg !1278

141:                                              ; preds = %138
  %142 = getelementptr inbounds %struct.block, %struct.block* %0, i64 -1, i32 1, !dbg !1279
  %143 = bitcast %union.anon* %142 to %struct.block*, !dbg !1280
  br label %151, !dbg !1281

144:                                              ; preds = %138
  call void @llvm.dbg.value(metadata %struct.block* %0, metadata !1282, metadata !DIExpression()) #4, !dbg !1285
  %145 = getelementptr inbounds i64, i64* %2, i64 -1, !dbg !1287
  call void @llvm.dbg.value(metadata i64* %145, metadata !1254, metadata !DIExpression()) #4, !dbg !1288
  call void @llvm.dbg.value(metadata i64* %145, metadata !1289, metadata !DIExpression()) #4, !dbg !1295
  %146 = load i64, i64* %145, align 8, !dbg !1297, !tbaa !100
  call void @llvm.dbg.value(metadata i64 %146, metadata !120, metadata !DIExpression()) #4, !dbg !1298
  %147 = and i64 %146, -16, !dbg !1300
  call void @llvm.dbg.value(metadata i64 %147, metadata !1294, metadata !DIExpression()) #4, !dbg !1295
  %148 = sub i64 0, %147, !dbg !1301
  %149 = getelementptr inbounds i8, i8* %9, i64 %148, !dbg !1301
  %150 = bitcast i8* %149 to %struct.block*, !dbg !1302
  br label %151

151:                                              ; preds = %144, %141, %134, %129, %126
  %152 = phi %struct.block* [ %128, %126 ], [ %143, %141 ], [ %150, %144 ], [ null, %129 ], [ null, %134 ], !dbg !1303
  call void @llvm.dbg.value(metadata %struct.block* %152, metadata !1052, metadata !DIExpression()), !dbg !1249
  call void @llvm.dbg.value(metadata %struct.block* %152, metadata !677, metadata !DIExpression()) #4, !dbg !1304
  %153 = getelementptr %struct.block, %struct.block* %152, i64 0, i32 0, !dbg !1306
  %154 = load i64, i64* %153, align 8, !dbg !1306, !tbaa !111
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !113, metadata !DIExpression()) #4, !dbg !1307
  call void @llvm.dbg.value(metadata i64 %154, metadata !120, metadata !DIExpression()) #4, !dbg !1309
  %155 = and i64 %154, -16, !dbg !1311
  call void @llvm.dbg.value(metadata i64 %155, metadata !680, metadata !DIExpression()) #4, !dbg !1304
  %156 = icmp eq i64 %155, 16, !dbg !1312
  br i1 %156, label %157, label %171, !dbg !1313

157:                                              ; preds = %151, %157
  %158 = phi %struct.block* [ %160, %157 ], [ null, %151 ], !dbg !1314
  %159 = phi %struct.block** [ %164, %157 ], [ @mini_free_list, %151 ]
  %160 = load %struct.block*, %struct.block** %159, align 8, !dbg !1314, !tbaa !176
  call void @llvm.dbg.value(metadata %struct.block* %160, metadata !681, metadata !DIExpression()) #4, !dbg !1314
  call void @llvm.dbg.value(metadata %struct.block* %158, metadata !684, metadata !DIExpression()) #4, !dbg !1314
  %161 = icmp ne %struct.block* %160, null, !dbg !1315
  %162 = icmp ne %struct.block* %160, %152, !dbg !1316
  %163 = and i1 %161, %162, !dbg !1316
  call void @llvm.dbg.value(metadata %struct.block* %160, metadata !684, metadata !DIExpression()) #4, !dbg !1314
  %164 = getelementptr inbounds %struct.block, %struct.block* %160, i64 0, i32 1, i32 0, i32 0, !dbg !1317
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !681, metadata !DIExpression()) #4, !dbg !1314
  br i1 %163, label %157, label %165, !dbg !1318, !llvm.loop !1319

165:                                              ; preds = %157
  %166 = icmp eq %struct.block* %158, null, !dbg !1321
  %167 = getelementptr inbounds %struct.block, %struct.block* %152, i64 0, i32 1, i32 0, i32 0, !dbg !1322
  %168 = load %struct.block*, %struct.block** %167, align 8, !dbg !1322, !tbaa !176
  %169 = getelementptr inbounds %struct.block, %struct.block* %158, i64 0, i32 1, i32 0, i32 0, !dbg !1323
  %170 = select i1 %166, %struct.block** @mini_free_list, %struct.block** %169, !dbg !1323
  store %struct.block* %168, %struct.block** %170, align 8, !dbg !1322, !tbaa !176
  store %struct.block* null, %struct.block** %167, align 8, !dbg !1324, !tbaa !176
  br label %216, !dbg !1325

171:                                              ; preds = %151
  call void @llvm.dbg.value(metadata i64 %155, metadata !221, metadata !DIExpression()) #4, !dbg !1326
  %172 = icmp ult i64 %155, 33, !dbg !1328
  br i1 %172, label %198, label %173, !dbg !1329

173:                                              ; preds = %171
  %174 = icmp ult i64 %155, 65, !dbg !1330
  br i1 %174, label %198, label %175, !dbg !1331

175:                                              ; preds = %173
  %176 = icmp ult i64 %155, 129, !dbg !1332
  br i1 %176, label %198, label %177, !dbg !1333

177:                                              ; preds = %175
  %178 = icmp ult i64 %155, 257, !dbg !1334
  br i1 %178, label %198, label %179, !dbg !1335

179:                                              ; preds = %177
  %180 = icmp ult i64 %155, 513, !dbg !1336
  br i1 %180, label %198, label %181, !dbg !1337

181:                                              ; preds = %179
  %182 = icmp ult i64 %155, 1025, !dbg !1338
  br i1 %182, label %198, label %183, !dbg !1339

183:                                              ; preds = %181
  %184 = icmp ult i64 %155, 2049, !dbg !1340
  br i1 %184, label %198, label %185, !dbg !1341

185:                                              ; preds = %183
  %186 = icmp ult i64 %155, 4097, !dbg !1342
  br i1 %186, label %198, label %187, !dbg !1343

187:                                              ; preds = %185
  %188 = icmp ult i64 %155, 8193, !dbg !1344
  br i1 %188, label %198, label %189, !dbg !1345

189:                                              ; preds = %187
  %190 = icmp ult i64 %155, 16385, !dbg !1346
  br i1 %190, label %198, label %191, !dbg !1347

191:                                              ; preds = %189
  %192 = icmp ult i64 %155, 32769, !dbg !1348
  br i1 %192, label %198, label %193, !dbg !1349

193:                                              ; preds = %191
  %194 = icmp ult i64 %155, 65537, !dbg !1350
  br i1 %194, label %198, label %195, !dbg !1351

195:                                              ; preds = %193
  %196 = icmp ult i64 %155, 131073, !dbg !1352
  %197 = select i1 %196, i64 12, i64 13, !dbg !1326
  br label %198, !dbg !1326

198:                                              ; preds = %195, %193, %191, %189, %187, %185, %183, %181, %179, %177, %175, %173, %171
  %199 = phi i64 [ 0, %171 ], [ 1, %173 ], [ 2, %175 ], [ 3, %177 ], [ 4, %179 ], [ 5, %181 ], [ 6, %183 ], [ 7, %185 ], [ 8, %187 ], [ 9, %189 ], [ 10, %191 ], [ 11, %193 ], [ %197, %195 ]
  call void @llvm.dbg.value(metadata i32 undef, metadata !685, metadata !DIExpression()) #4, !dbg !1353
  %200 = getelementptr inbounds %struct.block, %struct.block* %152, i64 0, i32 1, i32 0, !dbg !1354
  %201 = getelementptr inbounds %struct.block, %struct.block* %152, i64 0, i32 1, i32 0, i32 1, !dbg !1355
  %202 = load %struct.block*, %struct.block** %201, align 8, !dbg !1355, !tbaa !176
  %203 = icmp eq %struct.block* %202, null, !dbg !1356
  %204 = getelementptr inbounds %struct.freechain_t, %struct.freechain_t* %200, i64 0, i32 0, !dbg !1357
  %205 = load %struct.block*, %struct.block** %204, align 8, !dbg !1357, !tbaa !176
  %206 = getelementptr inbounds %struct.block, %struct.block* %202, i64 0, i32 1, i32 0, i32 0, !dbg !1358
  %207 = getelementptr inbounds [14 x %struct.block*], [14 x %struct.block*]* @free_list, i64 0, i64 %199, !dbg !1358
  %208 = select i1 %203, %struct.block** %207, %struct.block** %206, !dbg !1358
  store %struct.block* %205, %struct.block** %208, align 8, !dbg !1357, !tbaa !176
  %209 = load %struct.block*, %struct.block** %204, align 8, !dbg !1359, !tbaa !176
  %210 = icmp eq %struct.block* %209, null, !dbg !1360
  br i1 %210, label %214, label %211, !dbg !1361

211:                                              ; preds = %198
  %212 = load %struct.block*, %struct.block** %201, align 8, !dbg !1362, !tbaa !176
  %213 = getelementptr inbounds %struct.block, %struct.block* %209, i64 0, i32 1, i32 0, i32 1, !dbg !1363
  store %struct.block* %212, %struct.block** %213, align 8, !dbg !1364, !tbaa !176
  br label %214, !dbg !1365

214:                                              ; preds = %211, %198
  %215 = bitcast %struct.freechain_t* %200 to i8*
  tail call void @llvm.memset.p0i8.i64(i8* noundef nonnull align 8 dereferenceable(16) %215, i8 0, i64 16, i1 false) #4, !dbg !1366
  br label %216

216:                                              ; preds = %165, %214
  %217 = load i64, i64* %153, align 8, !dbg !1367, !tbaa !111
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !113, metadata !DIExpression()), !dbg !1368
  call void @llvm.dbg.value(metadata i64 %217, metadata !120, metadata !DIExpression()), !dbg !1370
  %218 = and i64 %217, -16, !dbg !1372
  %219 = add i64 %218, %4, !dbg !1373
  call void @llvm.dbg.value(metadata i64 %219, metadata !1045, metadata !DIExpression()), !dbg !1059
  call void @llvm.dbg.value(metadata i64 %217, metadata !361, metadata !DIExpression()), !dbg !1374
  call void @llvm.dbg.value(metadata i1 undef, metadata !1050, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !1059
  call void @llvm.dbg.value(metadata i64 %217, metadata !367, metadata !DIExpression()), !dbg !1376
  call void @llvm.dbg.value(metadata i1 undef, metadata !1051, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !1059
  call void @llvm.dbg.value(metadata %struct.block* %152, metadata !373, metadata !DIExpression()), !dbg !1378
  call void @llvm.dbg.value(metadata i64 %219, metadata !378, metadata !DIExpression()), !dbg !1378
  call void @llvm.dbg.value(metadata i1 false, metadata !379, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !1378
  call void @llvm.dbg.value(metadata i1 undef, metadata !380, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !1378
  call void @llvm.dbg.value(metadata i1 undef, metadata !381, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !1378
  call void @llvm.dbg.value(metadata i64 %219, metadata !392, metadata !DIExpression()), !dbg !1380
  call void @llvm.dbg.value(metadata i1 false, metadata !397, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !1380
  call void @llvm.dbg.value(metadata i1 undef, metadata !398, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !1380
  call void @llvm.dbg.value(metadata i1 undef, metadata !399, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !1380
  call void @llvm.dbg.value(metadata i64 %219, metadata !400, metadata !DIExpression()), !dbg !1380
  call void @llvm.dbg.value(metadata !DIArgList(i64 %217, i64 %219), metadata !400, metadata !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 2, DW_OP_and, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value)), !dbg !1380
  %220 = and i64 %217, 6, !dbg !1382
  %221 = or i64 %220, %219, !dbg !1383
  call void @llvm.dbg.value(metadata !DIArgList(i64 %217, i64 %217, i64 %219), metadata !400, metadata !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 4, DW_OP_and, DW_OP_LLVM_arg, 1, DW_OP_constu, 2, DW_OP_and, DW_OP_LLVM_arg, 2, DW_OP_or, DW_OP_or, DW_OP_stack_value)), !dbg !1380
  store i64 %221, i64* %153, align 8, !dbg !1384, !tbaa !111
  %222 = icmp ult i64 %219, 17
  br i1 %222, label %229, label %223, !dbg !1385

223:                                              ; preds = %216
  call void @llvm.dbg.value(metadata %struct.block* %152, metadata !407, metadata !DIExpression()), !dbg !1386
  %224 = bitcast %struct.block* %152 to i8*, !dbg !1388
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !113, metadata !DIExpression()), !dbg !1389
  call void @llvm.dbg.value(metadata !DIArgList(i64 %217, i64 %217, i64 %219), metadata !120, metadata !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 4, DW_OP_and, DW_OP_LLVM_arg, 1, DW_OP_constu, 2, DW_OP_and, DW_OP_LLVM_arg, 2, DW_OP_or, DW_OP_or, DW_OP_stack_value)), !dbg !1391
  %225 = getelementptr inbounds i8, i8* %224, i64 %219, !dbg !1393
  %226 = getelementptr inbounds i8, i8* %225, i64 -8, !dbg !1394
  %227 = bitcast i8* %226 to i64*, !dbg !1395
  call void @llvm.dbg.value(metadata i64* %227, metadata !382, metadata !DIExpression()), !dbg !1396
  store i64 %221, i64* %227, align 8, !dbg !1397, !tbaa !100
  %228 = load i64, i64* %153, align 8, !dbg !1398, !tbaa !111
  br label %229, !dbg !1400

229:                                              ; preds = %216, %223
  %230 = phi i64 [ %228, %223 ], [ %221, %216 ], !dbg !1398
  %231 = bitcast %struct.block* %152 to i8*, !dbg !1401
  call void @llvm.dbg.value(metadata %struct.block* %152, metadata !159, metadata !DIExpression()), !dbg !1402
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !113, metadata !DIExpression()), !dbg !1403
  call void @llvm.dbg.value(metadata i64 %230, metadata !120, metadata !DIExpression()), !dbg !1405
  %232 = and i64 %230, -16, !dbg !1407
  %233 = getelementptr inbounds i8, i8* %231, i64 %232, !dbg !1408
  call void @llvm.dbg.value(metadata i8* %233, metadata !385, metadata !DIExpression()), !dbg !1378
  %234 = bitcast i8* %233 to i64*, !dbg !1409
  %235 = load i64, i64* %234, align 8, !dbg !1409, !tbaa !111
  call void @llvm.dbg.value(metadata i64 %235, metadata !386, metadata !DIExpression()), !dbg !1378
  call void @llvm.dbg.value(metadata i1 undef, metadata !387, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !1378
  call void @llvm.dbg.value(metadata i64 %235, metadata !120, metadata !DIExpression()), !dbg !1410
  call void @llvm.dbg.value(metadata i64 %235, metadata !388, metadata !DIExpression(DW_OP_constu, 18446744073709551600, DW_OP_and, DW_OP_stack_value)), !dbg !1378
  %236 = icmp eq i64 %219, 16, !dbg !1412
  call void @llvm.dbg.value(metadata i1 %236, metadata !389, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !1378
  call void @llvm.dbg.value(metadata i64 %235, metadata !392, metadata !DIExpression(DW_OP_constu, 18446744073709551600, DW_OP_and, DW_OP_stack_value)), !dbg !1413
  call void @llvm.dbg.value(metadata i1 undef, metadata !397, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !1413
  call void @llvm.dbg.value(metadata i1 false, metadata !398, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !1413
  call void @llvm.dbg.value(metadata i1 %236, metadata !399, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !1413
  call void @llvm.dbg.value(metadata i64 %235, metadata !400, metadata !DIExpression(DW_OP_constu, 18446744073709551600, DW_OP_and, DW_OP_stack_value)), !dbg !1413
  %237 = and i64 %235, -15, !dbg !1415
  call void @llvm.dbg.value(metadata i64 %237, metadata !400, metadata !DIExpression()), !dbg !1413
  %238 = or i64 %237, 4, !dbg !1416
  %239 = select i1 %236, i64 %238, i64 %237, !dbg !1416
  call void @llvm.dbg.value(metadata i64 %239, metadata !400, metadata !DIExpression()), !dbg !1413
  store i64 %239, i64* %234, align 8, !dbg !1417, !tbaa !111
  br label %422

240:                                              ; preds = %123
  br i1 %8, label %244, label %241, !dbg !1418

241:                                              ; preds = %240
  %242 = getelementptr inbounds %struct.block, %struct.block* %0, i64 -1, i32 1, !dbg !1419
  %243 = bitcast %union.anon* %242 to %struct.block*, !dbg !1422
  call void @llvm.dbg.value(metadata %struct.block* %243, metadata !1057, metadata !DIExpression()), !dbg !1423
  br label %266, !dbg !1424

244:                                              ; preds = %240
  call void @llvm.dbg.value(metadata %struct.block* %0, metadata !1251, metadata !DIExpression()) #4, !dbg !1425
  %245 = tail call i8* @mem_heap_lo() #4, !dbg !1428
  %246 = getelementptr inbounds i8, i8* %245, i64 8, !dbg !1429
  %247 = bitcast i8* %246 to %struct.block*, !dbg !1430
  %248 = icmp eq %struct.block* %247, %0, !dbg !1431
  br i1 %248, label %266, label %249, !dbg !1432

249:                                              ; preds = %244
  %250 = load i64, i64* %2, align 8, !dbg !1433, !tbaa !111
  call void @llvm.dbg.value(metadata i64 %250, metadata !361, metadata !DIExpression()) #4, !dbg !1434
  %251 = and i64 %250, 2, !dbg !1436
  %252 = icmp eq i64 %251, 0, !dbg !1437
  br i1 %252, label %253, label %266, !dbg !1438

253:                                              ; preds = %249
  call void @llvm.dbg.value(metadata i64 %250, metadata !367, metadata !DIExpression()) #4, !dbg !1439
  %254 = and i64 %250, 4, !dbg !1441
  %255 = icmp eq i64 %254, 0, !dbg !1442
  br i1 %255, label %259, label %256, !dbg !1443

256:                                              ; preds = %253
  %257 = getelementptr inbounds %struct.block, %struct.block* %0, i64 -1, i32 1, !dbg !1444
  %258 = bitcast %union.anon* %257 to %struct.block*, !dbg !1445
  br label %266, !dbg !1446

259:                                              ; preds = %253
  call void @llvm.dbg.value(metadata %struct.block* %0, metadata !1282, metadata !DIExpression()) #4, !dbg !1447
  %260 = getelementptr inbounds i64, i64* %2, i64 -1, !dbg !1449
  call void @llvm.dbg.value(metadata i64* %260, metadata !1254, metadata !DIExpression()) #4, !dbg !1450
  call void @llvm.dbg.value(metadata i64* %260, metadata !1289, metadata !DIExpression()) #4, !dbg !1451
  %261 = load i64, i64* %260, align 8, !dbg !1453, !tbaa !100
  call void @llvm.dbg.value(metadata i64 %261, metadata !120, metadata !DIExpression()) #4, !dbg !1454
  %262 = and i64 %261, -16, !dbg !1456
  call void @llvm.dbg.value(metadata i64 %262, metadata !1294, metadata !DIExpression()) #4, !dbg !1451
  %263 = sub i64 0, %262, !dbg !1457
  %264 = getelementptr inbounds i8, i8* %9, i64 %263, !dbg !1457
  %265 = bitcast i8* %264 to %struct.block*, !dbg !1458
  br label %266

266:                                              ; preds = %259, %256, %249, %244, %241
  %267 = phi %struct.block* [ %243, %241 ], [ %258, %256 ], [ %265, %259 ], [ null, %244 ], [ null, %249 ], !dbg !1459
  call void @llvm.dbg.value(metadata %struct.block* %267, metadata !1057, metadata !DIExpression()), !dbg !1423
  call void @llvm.dbg.value(metadata %struct.block* %267, metadata !677, metadata !DIExpression()) #4, !dbg !1460
  %268 = getelementptr %struct.block, %struct.block* %267, i64 0, i32 0, !dbg !1462
  %269 = load i64, i64* %268, align 8, !dbg !1462, !tbaa !111
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !113, metadata !DIExpression()) #4, !dbg !1463
  call void @llvm.dbg.value(metadata i64 %269, metadata !120, metadata !DIExpression()) #4, !dbg !1465
  %270 = and i64 %269, -16, !dbg !1467
  call void @llvm.dbg.value(metadata i64 %270, metadata !680, metadata !DIExpression()) #4, !dbg !1460
  %271 = icmp eq i64 %270, 16, !dbg !1468
  br i1 %271, label %272, label %286, !dbg !1469

272:                                              ; preds = %266, %272
  %273 = phi %struct.block* [ %275, %272 ], [ null, %266 ], !dbg !1470
  %274 = phi %struct.block** [ %279, %272 ], [ @mini_free_list, %266 ]
  %275 = load %struct.block*, %struct.block** %274, align 8, !dbg !1470, !tbaa !176
  call void @llvm.dbg.value(metadata %struct.block* %275, metadata !681, metadata !DIExpression()) #4, !dbg !1470
  call void @llvm.dbg.value(metadata %struct.block* %273, metadata !684, metadata !DIExpression()) #4, !dbg !1470
  %276 = icmp ne %struct.block* %275, null, !dbg !1471
  %277 = icmp ne %struct.block* %275, %267, !dbg !1472
  %278 = and i1 %276, %277, !dbg !1472
  call void @llvm.dbg.value(metadata %struct.block* %275, metadata !684, metadata !DIExpression()) #4, !dbg !1470
  %279 = getelementptr inbounds %struct.block, %struct.block* %275, i64 0, i32 1, i32 0, i32 0, !dbg !1473
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !681, metadata !DIExpression()) #4, !dbg !1470
  br i1 %278, label %272, label %280, !dbg !1474, !llvm.loop !1475

280:                                              ; preds = %272
  %281 = icmp eq %struct.block* %273, null, !dbg !1477
  %282 = getelementptr inbounds %struct.block, %struct.block* %267, i64 0, i32 1, i32 0, i32 0, !dbg !1478
  %283 = load %struct.block*, %struct.block** %282, align 8, !dbg !1478, !tbaa !176
  %284 = getelementptr inbounds %struct.block, %struct.block* %273, i64 0, i32 1, i32 0, i32 0, !dbg !1479
  %285 = select i1 %281, %struct.block** @mini_free_list, %struct.block** %284, !dbg !1479
  store %struct.block* %283, %struct.block** %285, align 8, !dbg !1478, !tbaa !176
  store %struct.block* null, %struct.block** %282, align 8, !dbg !1480, !tbaa !176
  br label %331, !dbg !1481

286:                                              ; preds = %266
  call void @llvm.dbg.value(metadata i64 %270, metadata !221, metadata !DIExpression()) #4, !dbg !1482
  %287 = icmp ult i64 %270, 33, !dbg !1484
  br i1 %287, label %313, label %288, !dbg !1485

288:                                              ; preds = %286
  %289 = icmp ult i64 %270, 65, !dbg !1486
  br i1 %289, label %313, label %290, !dbg !1487

290:                                              ; preds = %288
  %291 = icmp ult i64 %270, 129, !dbg !1488
  br i1 %291, label %313, label %292, !dbg !1489

292:                                              ; preds = %290
  %293 = icmp ult i64 %270, 257, !dbg !1490
  br i1 %293, label %313, label %294, !dbg !1491

294:                                              ; preds = %292
  %295 = icmp ult i64 %270, 513, !dbg !1492
  br i1 %295, label %313, label %296, !dbg !1493

296:                                              ; preds = %294
  %297 = icmp ult i64 %270, 1025, !dbg !1494
  br i1 %297, label %313, label %298, !dbg !1495

298:                                              ; preds = %296
  %299 = icmp ult i64 %270, 2049, !dbg !1496
  br i1 %299, label %313, label %300, !dbg !1497

300:                                              ; preds = %298
  %301 = icmp ult i64 %270, 4097, !dbg !1498
  br i1 %301, label %313, label %302, !dbg !1499

302:                                              ; preds = %300
  %303 = icmp ult i64 %270, 8193, !dbg !1500
  br i1 %303, label %313, label %304, !dbg !1501

304:                                              ; preds = %302
  %305 = icmp ult i64 %270, 16385, !dbg !1502
  br i1 %305, label %313, label %306, !dbg !1503

306:                                              ; preds = %304
  %307 = icmp ult i64 %270, 32769, !dbg !1504
  br i1 %307, label %313, label %308, !dbg !1505

308:                                              ; preds = %306
  %309 = icmp ult i64 %270, 65537, !dbg !1506
  br i1 %309, label %313, label %310, !dbg !1507

310:                                              ; preds = %308
  %311 = icmp ult i64 %270, 131073, !dbg !1508
  %312 = select i1 %311, i64 12, i64 13, !dbg !1482
  br label %313, !dbg !1482

313:                                              ; preds = %310, %308, %306, %304, %302, %300, %298, %296, %294, %292, %290, %288, %286
  %314 = phi i64 [ 0, %286 ], [ 1, %288 ], [ 2, %290 ], [ 3, %292 ], [ 4, %294 ], [ 5, %296 ], [ 6, %298 ], [ 7, %300 ], [ 8, %302 ], [ 9, %304 ], [ 10, %306 ], [ 11, %308 ], [ %312, %310 ]
  call void @llvm.dbg.value(metadata i32 undef, metadata !685, metadata !DIExpression()) #4, !dbg !1509
  %315 = getelementptr inbounds %struct.block, %struct.block* %267, i64 0, i32 1, i32 0, !dbg !1510
  %316 = getelementptr inbounds %struct.block, %struct.block* %267, i64 0, i32 1, i32 0, i32 1, !dbg !1511
  %317 = load %struct.block*, %struct.block** %316, align 8, !dbg !1511, !tbaa !176
  %318 = icmp eq %struct.block* %317, null, !dbg !1512
  %319 = getelementptr inbounds %struct.freechain_t, %struct.freechain_t* %315, i64 0, i32 0, !dbg !1513
  %320 = load %struct.block*, %struct.block** %319, align 8, !dbg !1513, !tbaa !176
  %321 = getelementptr inbounds %struct.block, %struct.block* %317, i64 0, i32 1, i32 0, i32 0, !dbg !1514
  %322 = getelementptr inbounds [14 x %struct.block*], [14 x %struct.block*]* @free_list, i64 0, i64 %314, !dbg !1514
  %323 = select i1 %318, %struct.block** %322, %struct.block** %321, !dbg !1514
  store %struct.block* %320, %struct.block** %323, align 8, !dbg !1513, !tbaa !176
  %324 = load %struct.block*, %struct.block** %319, align 8, !dbg !1515, !tbaa !176
  %325 = icmp eq %struct.block* %324, null, !dbg !1516
  br i1 %325, label %329, label %326, !dbg !1517

326:                                              ; preds = %313
  %327 = load %struct.block*, %struct.block** %316, align 8, !dbg !1518, !tbaa !176
  %328 = getelementptr inbounds %struct.block, %struct.block* %324, i64 0, i32 1, i32 0, i32 1, !dbg !1519
  store %struct.block* %327, %struct.block** %328, align 8, !dbg !1520, !tbaa !176
  br label %329, !dbg !1521

329:                                              ; preds = %326, %313
  %330 = bitcast %struct.freechain_t* %315 to i8*
  tail call void @llvm.memset.p0i8.i64(i8* noundef nonnull align 8 dereferenceable(16) %330, i8 0, i64 16, i1 false) #4, !dbg !1522
  br label %331

331:                                              ; preds = %280, %329
  call void @llvm.dbg.value(metadata %struct.block* %11, metadata !677, metadata !DIExpression()) #4, !dbg !1523
  %332 = load i64, i64* %12, align 8, !dbg !1525, !tbaa !111
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !113, metadata !DIExpression()) #4, !dbg !1526
  call void @llvm.dbg.value(metadata i64 %332, metadata !120, metadata !DIExpression()) #4, !dbg !1528
  %333 = and i64 %332, -16, !dbg !1530
  call void @llvm.dbg.value(metadata i64 %333, metadata !680, metadata !DIExpression()) #4, !dbg !1523
  %334 = icmp eq i64 %333, 16, !dbg !1531
  br i1 %334, label %335, label %350, !dbg !1532

335:                                              ; preds = %331, %335
  %336 = phi %struct.block* [ %338, %335 ], [ null, %331 ], !dbg !1533
  %337 = phi %struct.block** [ %342, %335 ], [ @mini_free_list, %331 ]
  %338 = load %struct.block*, %struct.block** %337, align 8, !dbg !1533, !tbaa !176
  call void @llvm.dbg.value(metadata %struct.block* %338, metadata !681, metadata !DIExpression()) #4, !dbg !1533
  call void @llvm.dbg.value(metadata %struct.block* %336, metadata !684, metadata !DIExpression()) #4, !dbg !1533
  %339 = icmp ne %struct.block* %338, null, !dbg !1534
  %340 = icmp ne %struct.block* %338, %11, !dbg !1535
  %341 = and i1 %339, %340, !dbg !1535
  call void @llvm.dbg.value(metadata %struct.block* %338, metadata !684, metadata !DIExpression()) #4, !dbg !1533
  %342 = getelementptr inbounds %struct.block, %struct.block* %338, i64 0, i32 1, i32 0, i32 0, !dbg !1536
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !681, metadata !DIExpression()) #4, !dbg !1533
  br i1 %341, label %335, label %343, !dbg !1537, !llvm.loop !1538

343:                                              ; preds = %335
  %344 = icmp eq %struct.block* %336, null, !dbg !1540
  %345 = getelementptr inbounds i8, i8* %10, i64 8, !dbg !1541
  %346 = bitcast i8* %345 to %struct.block**, !dbg !1541
  %347 = load %struct.block*, %struct.block** %346, align 8, !dbg !1541, !tbaa !176
  %348 = getelementptr inbounds %struct.block, %struct.block* %336, i64 0, i32 1, i32 0, i32 0, !dbg !1542
  %349 = select i1 %344, %struct.block** @mini_free_list, %struct.block** %348, !dbg !1542
  store %struct.block* %347, %struct.block** %349, align 8, !dbg !1541, !tbaa !176
  store %struct.block* null, %struct.block** %346, align 8, !dbg !1543, !tbaa !176
  br label %395, !dbg !1544

350:                                              ; preds = %331
  call void @llvm.dbg.value(metadata i64 %333, metadata !221, metadata !DIExpression()) #4, !dbg !1545
  %351 = icmp ult i64 %333, 33, !dbg !1547
  br i1 %351, label %377, label %352, !dbg !1548

352:                                              ; preds = %350
  %353 = icmp ult i64 %333, 65, !dbg !1549
  br i1 %353, label %377, label %354, !dbg !1550

354:                                              ; preds = %352
  %355 = icmp ult i64 %333, 129, !dbg !1551
  br i1 %355, label %377, label %356, !dbg !1552

356:                                              ; preds = %354
  %357 = icmp ult i64 %333, 257, !dbg !1553
  br i1 %357, label %377, label %358, !dbg !1554

358:                                              ; preds = %356
  %359 = icmp ult i64 %333, 513, !dbg !1555
  br i1 %359, label %377, label %360, !dbg !1556

360:                                              ; preds = %358
  %361 = icmp ult i64 %333, 1025, !dbg !1557
  br i1 %361, label %377, label %362, !dbg !1558

362:                                              ; preds = %360
  %363 = icmp ult i64 %333, 2049, !dbg !1559
  br i1 %363, label %377, label %364, !dbg !1560

364:                                              ; preds = %362
  %365 = icmp ult i64 %333, 4097, !dbg !1561
  br i1 %365, label %377, label %366, !dbg !1562

366:                                              ; preds = %364
  %367 = icmp ult i64 %333, 8193, !dbg !1563
  br i1 %367, label %377, label %368, !dbg !1564

368:                                              ; preds = %366
  %369 = icmp ult i64 %333, 16385, !dbg !1565
  br i1 %369, label %377, label %370, !dbg !1566

370:                                              ; preds = %368
  %371 = icmp ult i64 %333, 32769, !dbg !1567
  br i1 %371, label %377, label %372, !dbg !1568

372:                                              ; preds = %370
  %373 = icmp ult i64 %333, 65537, !dbg !1569
  br i1 %373, label %377, label %374, !dbg !1570

374:                                              ; preds = %372
  %375 = icmp ult i64 %333, 131073, !dbg !1571
  %376 = select i1 %375, i64 12, i64 13, !dbg !1545
  br label %377, !dbg !1545

377:                                              ; preds = %374, %372, %370, %368, %366, %364, %362, %360, %358, %356, %354, %352, %350
  %378 = phi i64 [ 0, %350 ], [ 1, %352 ], [ 2, %354 ], [ 3, %356 ], [ 4, %358 ], [ 5, %360 ], [ 6, %362 ], [ 7, %364 ], [ 8, %366 ], [ 9, %368 ], [ 10, %370 ], [ 11, %372 ], [ %376, %374 ]
  call void @llvm.dbg.value(metadata i32 undef, metadata !685, metadata !DIExpression()) #4, !dbg !1572
  %379 = getelementptr inbounds i8, i8* %10, i64 8, !dbg !1573
  %380 = getelementptr inbounds i8, i8* %10, i64 16, !dbg !1574
  %381 = bitcast i8* %380 to %struct.block**, !dbg !1574
  %382 = load %struct.block*, %struct.block** %381, align 8, !dbg !1574, !tbaa !176
  %383 = icmp eq %struct.block* %382, null, !dbg !1575
  %384 = bitcast i8* %379 to %struct.block**, !dbg !1576
  %385 = load %struct.block*, %struct.block** %384, align 8, !dbg !1576, !tbaa !176
  %386 = getelementptr inbounds %struct.block, %struct.block* %382, i64 0, i32 1, i32 0, i32 0, !dbg !1577
  %387 = getelementptr inbounds [14 x %struct.block*], [14 x %struct.block*]* @free_list, i64 0, i64 %378, !dbg !1577
  %388 = select i1 %383, %struct.block** %387, %struct.block** %386, !dbg !1577
  store %struct.block* %385, %struct.block** %388, align 8, !dbg !1576, !tbaa !176
  %389 = load %struct.block*, %struct.block** %384, align 8, !dbg !1578, !tbaa !176
  %390 = icmp eq %struct.block* %389, null, !dbg !1579
  br i1 %390, label %394, label %391, !dbg !1580

391:                                              ; preds = %377
  %392 = load %struct.block*, %struct.block** %381, align 8, !dbg !1581, !tbaa !176
  %393 = getelementptr inbounds %struct.block, %struct.block* %389, i64 0, i32 1, i32 0, i32 1, !dbg !1582
  store %struct.block* %392, %struct.block** %393, align 8, !dbg !1583, !tbaa !176
  br label %394, !dbg !1584

394:                                              ; preds = %391, %377
  tail call void @llvm.memset.p0i8.i64(i8* noundef nonnull align 8 dereferenceable(16) %379, i8 0, i64 16, i1 false) #4, !dbg !1585
  br label %395

395:                                              ; preds = %343, %394
  %396 = load i64, i64* %268, align 8, !dbg !1586, !tbaa !111
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !113, metadata !DIExpression()), !dbg !1587
  call void @llvm.dbg.value(metadata i64 %396, metadata !120, metadata !DIExpression()), !dbg !1589
  %397 = and i64 %396, -16, !dbg !1591
  %398 = load i64, i64* %12, align 8, !dbg !1592, !tbaa !111
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !113, metadata !DIExpression()), !dbg !1593
  call void @llvm.dbg.value(metadata i64 %398, metadata !120, metadata !DIExpression()), !dbg !1595
  %399 = and i64 %398, -16, !dbg !1597
  %400 = add i64 %397, %4, !dbg !1598
  %401 = add i64 %400, %399, !dbg !1599
  call void @llvm.dbg.value(metadata i64 %401, metadata !1045, metadata !DIExpression()), !dbg !1059
  call void @llvm.dbg.value(metadata i64 %396, metadata !361, metadata !DIExpression()), !dbg !1600
  call void @llvm.dbg.value(metadata i1 undef, metadata !1050, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !1059
  call void @llvm.dbg.value(metadata i64 %396, metadata !367, metadata !DIExpression()), !dbg !1602
  call void @llvm.dbg.value(metadata i1 undef, metadata !1051, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !1059
  call void @llvm.dbg.value(metadata %struct.block* %267, metadata !373, metadata !DIExpression()), !dbg !1604
  call void @llvm.dbg.value(metadata i64 %401, metadata !378, metadata !DIExpression()), !dbg !1604
  call void @llvm.dbg.value(metadata i1 false, metadata !379, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !1604
  call void @llvm.dbg.value(metadata i1 undef, metadata !380, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !1604
  call void @llvm.dbg.value(metadata i1 undef, metadata !381, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !1604
  call void @llvm.dbg.value(metadata i64 %401, metadata !392, metadata !DIExpression()), !dbg !1606
  call void @llvm.dbg.value(metadata i1 false, metadata !397, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !1606
  call void @llvm.dbg.value(metadata i1 undef, metadata !398, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !1606
  call void @llvm.dbg.value(metadata i1 undef, metadata !399, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !1606
  call void @llvm.dbg.value(metadata !DIArgList(i64 %396, i64 %401), metadata !400, metadata !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 2, DW_OP_and, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value)), !dbg !1606
  %402 = and i64 %396, 6, !dbg !1608
  %403 = or i64 %402, %401, !dbg !1609
  call void @llvm.dbg.value(metadata !DIArgList(i64 %396, i64 %396, i64 %401), metadata !400, metadata !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 4, DW_OP_and, DW_OP_LLVM_arg, 1, DW_OP_constu, 2, DW_OP_and, DW_OP_LLVM_arg, 2, DW_OP_or, DW_OP_or, DW_OP_stack_value)), !dbg !1606
  store i64 %403, i64* %268, align 8, !dbg !1610, !tbaa !111
  %404 = icmp ult i64 %401, 17
  br i1 %404, label %411, label %405, !dbg !1611

405:                                              ; preds = %395
  call void @llvm.dbg.value(metadata %struct.block* %267, metadata !407, metadata !DIExpression()), !dbg !1612
  %406 = bitcast %struct.block* %267 to i8*, !dbg !1614
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !113, metadata !DIExpression()), !dbg !1615
  call void @llvm.dbg.value(metadata !DIArgList(i64 %396, i64 %396, i64 %401), metadata !120, metadata !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 4, DW_OP_and, DW_OP_LLVM_arg, 1, DW_OP_constu, 2, DW_OP_and, DW_OP_LLVM_arg, 2, DW_OP_or, DW_OP_or, DW_OP_stack_value)), !dbg !1617
  %407 = getelementptr inbounds i8, i8* %406, i64 %401, !dbg !1619
  %408 = getelementptr inbounds i8, i8* %407, i64 -8, !dbg !1620
  %409 = bitcast i8* %408 to i64*, !dbg !1621
  call void @llvm.dbg.value(metadata i64* %409, metadata !382, metadata !DIExpression()), !dbg !1622
  store i64 %403, i64* %409, align 8, !dbg !1623, !tbaa !100
  %410 = load i64, i64* %268, align 8, !dbg !1624, !tbaa !111
  br label %411, !dbg !1626

411:                                              ; preds = %395, %405
  %412 = phi i64 [ %410, %405 ], [ %403, %395 ], !dbg !1624
  %413 = bitcast %struct.block* %267 to i8*, !dbg !1627
  call void @llvm.dbg.value(metadata %struct.block* %267, metadata !159, metadata !DIExpression()), !dbg !1628
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !113, metadata !DIExpression()), !dbg !1629
  call void @llvm.dbg.value(metadata i64 %412, metadata !120, metadata !DIExpression()), !dbg !1631
  %414 = and i64 %412, -16, !dbg !1633
  %415 = getelementptr inbounds i8, i8* %413, i64 %414, !dbg !1634
  call void @llvm.dbg.value(metadata i8* %415, metadata !385, metadata !DIExpression()), !dbg !1604
  %416 = bitcast i8* %415 to i64*, !dbg !1635
  %417 = load i64, i64* %416, align 8, !dbg !1635, !tbaa !111
  call void @llvm.dbg.value(metadata i64 %417, metadata !386, metadata !DIExpression()), !dbg !1604
  call void @llvm.dbg.value(metadata i1 undef, metadata !387, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !1604
  call void @llvm.dbg.value(metadata i64 %417, metadata !120, metadata !DIExpression()), !dbg !1636
  call void @llvm.dbg.value(metadata i64 %417, metadata !388, metadata !DIExpression(DW_OP_constu, 18446744073709551600, DW_OP_and, DW_OP_stack_value)), !dbg !1604
  %418 = icmp eq i64 %401, 16, !dbg !1638
  call void @llvm.dbg.value(metadata i1 %418, metadata !389, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !1604
  call void @llvm.dbg.value(metadata i64 %417, metadata !392, metadata !DIExpression(DW_OP_constu, 18446744073709551600, DW_OP_and, DW_OP_stack_value)), !dbg !1639
  call void @llvm.dbg.value(metadata i1 undef, metadata !397, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !1639
  call void @llvm.dbg.value(metadata i1 false, metadata !398, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !1639
  call void @llvm.dbg.value(metadata i1 %418, metadata !399, metadata !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !1639
  call void @llvm.dbg.value(metadata i64 %417, metadata !400, metadata !DIExpression(DW_OP_constu, 18446744073709551600, DW_OP_and, DW_OP_stack_value)), !dbg !1639
  %419 = and i64 %417, -15, !dbg !1641
  call void @llvm.dbg.value(metadata i64 %419, metadata !400, metadata !DIExpression()), !dbg !1639
  %420 = or i64 %419, 4, !dbg !1642
  %421 = select i1 %418, i64 %420, i64 %419, !dbg !1642
  call void @llvm.dbg.value(metadata i64 %421, metadata !400, metadata !DIExpression()), !dbg !1639
  store i64 %421, i64* %416, align 8, !dbg !1643, !tbaa !111
  br label %422

422:                                              ; preds = %411, %229, %113, %26
  %423 = phi %struct.block* [ %0, %26 ], [ %267, %411 ], [ %152, %229 ], [ %0, %113 ], !dbg !1644
  ret %struct.block* %423, !dbg !1645
}

; Function Attrs: nounwind uwtable
define dso_local i8* @mm_realloc(i8* noundef %0, i64 noundef %1) local_unnamed_addr #0 !dbg !1646 {
  call void @llvm.dbg.value(metadata i8* %0, metadata !1650, metadata !DIExpression()), !dbg !1655
  call void @llvm.dbg.value(metadata i64 %1, metadata !1651, metadata !DIExpression()), !dbg !1655
  call void @llvm.dbg.value(metadata i8* %0, metadata !351, metadata !DIExpression()), !dbg !1656
  %3 = getelementptr inbounds i8, i8* %0, i64 -8, !dbg !1658
  %4 = bitcast i8* %3 to %struct.block*, !dbg !1659
  call void @llvm.dbg.value(metadata %struct.block* %4, metadata !1652, metadata !DIExpression()), !dbg !1655
  %5 = icmp eq i64 %1, 0, !dbg !1660
  %6 = icmp eq i8* %0, null, !dbg !1655
  br i1 %5, label %7, label %55, !dbg !1662

7:                                                ; preds = %2
  call void @llvm.dbg.value(metadata i8* %0, metadata !972, metadata !DIExpression()) #4, !dbg !1663
  br i1 %6, label %118, label %8, !dbg !1666

8:                                                ; preds = %7
  call void @llvm.dbg.value(metadata i8* %0, metadata !351, metadata !DIExpression()) #4, !dbg !1667
  call void @llvm.dbg.value(metadata %struct.block* %4, metadata !973, metadata !DIExpression()) #4, !dbg !1663
  %9 = tail call fastcc %struct.block* @coalesce_block(%struct.block* noundef nonnull %4) #4, !dbg !1669
  call void @llvm.dbg.value(metadata %struct.block* %9, metadata !974, metadata !DIExpression()) #4, !dbg !1663
  call void @llvm.dbg.value(metadata %struct.block* %9, metadata !461, metadata !DIExpression()) #4, !dbg !1670
  %10 = getelementptr %struct.block, %struct.block* %9, i64 0, i32 0, !dbg !1672
  %11 = load i64, i64* %10, align 8, !dbg !1672, !tbaa !111
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !113, metadata !DIExpression()) #4, !dbg !1673
  call void @llvm.dbg.value(metadata i64 %11, metadata !120, metadata !DIExpression()) #4, !dbg !1675
  %12 = and i64 %11, -16, !dbg !1677
  %13 = icmp eq i64 %12, 16, !dbg !1678
  br i1 %13, label %14, label %17, !dbg !1679

14:                                               ; preds = %8
  %15 = load %struct.block*, %struct.block** @mini_free_list, align 8, !dbg !1680, !tbaa !305
  %16 = getelementptr inbounds %struct.block, %struct.block* %9, i64 0, i32 1, i32 0, i32 0, !dbg !1681
  store %struct.block* %15, %struct.block** %16, align 8, !dbg !1682, !tbaa !176
  br label %53, !dbg !1683

17:                                               ; preds = %8
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !113, metadata !DIExpression()) #4, !dbg !1684
  call void @llvm.dbg.value(metadata i64 %11, metadata !120, metadata !DIExpression()) #4, !dbg !1686
  call void @llvm.dbg.value(metadata i64 %12, metadata !221, metadata !DIExpression()) #4, !dbg !1688
  %18 = icmp ult i64 %12, 33, !dbg !1690
  br i1 %18, label %44, label %19, !dbg !1691

19:                                               ; preds = %17
  %20 = icmp ult i64 %12, 65, !dbg !1692
  br i1 %20, label %44, label %21, !dbg !1693

21:                                               ; preds = %19
  %22 = icmp ult i64 %12, 129, !dbg !1694
  br i1 %22, label %44, label %23, !dbg !1695

23:                                               ; preds = %21
  %24 = icmp ult i64 %12, 257, !dbg !1696
  br i1 %24, label %44, label %25, !dbg !1697

25:                                               ; preds = %23
  %26 = icmp ult i64 %12, 513, !dbg !1698
  br i1 %26, label %44, label %27, !dbg !1699

27:                                               ; preds = %25
  %28 = icmp ult i64 %12, 1025, !dbg !1700
  br i1 %28, label %44, label %29, !dbg !1701

29:                                               ; preds = %27
  %30 = icmp ult i64 %12, 2049, !dbg !1702
  br i1 %30, label %44, label %31, !dbg !1703

31:                                               ; preds = %29
  %32 = icmp ult i64 %12, 4097, !dbg !1704
  br i1 %32, label %44, label %33, !dbg !1705

33:                                               ; preds = %31
  %34 = icmp ult i64 %12, 8193, !dbg !1706
  br i1 %34, label %44, label %35, !dbg !1707

35:                                               ; preds = %33
  %36 = icmp ult i64 %12, 16385, !dbg !1708
  br i1 %36, label %44, label %37, !dbg !1709

37:                                               ; preds = %35
  %38 = icmp ult i64 %12, 32769, !dbg !1710
  br i1 %38, label %44, label %39, !dbg !1711

39:                                               ; preds = %37
  %40 = icmp ult i64 %12, 65537, !dbg !1712
  br i1 %40, label %44, label %41, !dbg !1713

41:                                               ; preds = %39
  %42 = icmp ult i64 %12, 131073, !dbg !1714
  %43 = select i1 %42, i64 12, i64 13, !dbg !1688
  br label %44, !dbg !1688

44:                                               ; preds = %41, %39, %37, %35, %33, %31, %29, %27, %25, %23, %21, %19, %17
  %45 = phi i64 [ 0, %17 ], [ 1, %19 ], [ 2, %21 ], [ 3, %23 ], [ 4, %25 ], [ 5, %27 ], [ 6, %29 ], [ 7, %31 ], [ 8, %33 ], [ 9, %35 ], [ 10, %37 ], [ 11, %39 ], [ %43, %41 ]
  call void @llvm.dbg.value(metadata i32 undef, metadata !464, metadata !DIExpression()) #4, !dbg !1715
  %46 = getelementptr inbounds [14 x %struct.block*], [14 x %struct.block*]* @free_list, i64 0, i64 %45, !dbg !1716
  %47 = load %struct.block*, %struct.block** %46, align 8, !dbg !1716, !tbaa !305
  call void @llvm.dbg.value(metadata %struct.block* %47, metadata !467, metadata !DIExpression()) #4, !dbg !1715
  %48 = getelementptr inbounds %struct.block, %struct.block* %9, i64 0, i32 1, i32 0, i32 0, !dbg !1717
  store %struct.block* %47, %struct.block** %48, align 8, !dbg !1718, !tbaa !176
  %49 = getelementptr inbounds %struct.block, %struct.block* %9, i64 0, i32 1, i32 0, i32 1, !dbg !1719
  store %struct.block* null, %struct.block** %49, align 8, !dbg !1720, !tbaa !176
  %50 = icmp eq %struct.block* %47, null, !dbg !1721
  br i1 %50, label %53, label %51, !dbg !1722

51:                                               ; preds = %44
  %52 = getelementptr inbounds %struct.block, %struct.block* %47, i64 0, i32 1, i32 0, i32 1, !dbg !1723
  store %struct.block* %9, %struct.block** %52, align 8, !dbg !1724, !tbaa !176
  br label %53, !dbg !1725

53:                                               ; preds = %51, %44, %14
  %54 = phi %struct.block** [ @mini_free_list, %14 ], [ %46, %51 ], [ %46, %44 ]
  store %struct.block* %9, %struct.block** %54, align 8, !dbg !1726, !tbaa !305
  br label %118

55:                                               ; preds = %2
  %56 = tail call i8* @mm_malloc(i64 noundef %1), !dbg !1655
  br i1 %6, label %118, label %57, !dbg !1727

57:                                               ; preds = %55
  call void @llvm.dbg.value(metadata i8* %56, metadata !1654, metadata !DIExpression()), !dbg !1655
  %58 = icmp eq i8* %56, null, !dbg !1728
  br i1 %58, label %118, label %59, !dbg !1730

59:                                               ; preds = %57
  %60 = bitcast i8* %3 to i64*, !dbg !1731
  %61 = load i64, i64* %60, align 8, !dbg !1731, !tbaa !111
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !1732, metadata !DIExpression()), !dbg !1736
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !113, metadata !DIExpression()), !dbg !1738
  call void @llvm.dbg.value(metadata i64 %61, metadata !120, metadata !DIExpression()), !dbg !1740
  %62 = and i64 %61, -16, !dbg !1742
  call void @llvm.dbg.value(metadata i64 %62, metadata !1735, metadata !DIExpression()), !dbg !1736
  %63 = icmp eq i64 %62, 16, !dbg !1743
  %64 = and i64 %61, 1
  %65 = icmp ne i64 %64, 0
  %66 = or i1 %63, %65, !dbg !1745
  %67 = select i1 %66, i64 -8, i64 -16, !dbg !1745
  %68 = add i64 %67, %62, !dbg !1745
  call void @llvm.dbg.value(metadata i64 %68, metadata !1653, metadata !DIExpression()), !dbg !1655
  %69 = icmp ugt i64 %68, %1, !dbg !1746
  %70 = select i1 %69, i64 %1, i64 %68, !dbg !1748
  call void @llvm.dbg.value(metadata i64 %70, metadata !1653, metadata !DIExpression()), !dbg !1655
  %71 = tail call i8* @mem_memcpy(i8* noundef nonnull %56, i8* noundef nonnull %0, i64 noundef %70) #4, !dbg !1749
  call void @llvm.dbg.value(metadata i8* %0, metadata !972, metadata !DIExpression()) #4, !dbg !1750
  call void @llvm.dbg.value(metadata i8* %0, metadata !351, metadata !DIExpression()) #4, !dbg !1752
  call void @llvm.dbg.value(metadata %struct.block* %4, metadata !973, metadata !DIExpression()) #4, !dbg !1750
  %72 = tail call fastcc %struct.block* @coalesce_block(%struct.block* noundef nonnull %4) #4, !dbg !1754
  call void @llvm.dbg.value(metadata %struct.block* %72, metadata !974, metadata !DIExpression()) #4, !dbg !1750
  call void @llvm.dbg.value(metadata %struct.block* %72, metadata !461, metadata !DIExpression()) #4, !dbg !1755
  %73 = getelementptr %struct.block, %struct.block* %72, i64 0, i32 0, !dbg !1757
  %74 = load i64, i64* %73, align 8, !dbg !1757, !tbaa !111
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !113, metadata !DIExpression()) #4, !dbg !1758
  call void @llvm.dbg.value(metadata i64 %74, metadata !120, metadata !DIExpression()) #4, !dbg !1760
  %75 = and i64 %74, -16, !dbg !1762
  %76 = icmp eq i64 %75, 16, !dbg !1763
  br i1 %76, label %77, label %80, !dbg !1764

77:                                               ; preds = %59
  %78 = load %struct.block*, %struct.block** @mini_free_list, align 8, !dbg !1765, !tbaa !305
  %79 = getelementptr inbounds %struct.block, %struct.block* %72, i64 0, i32 1, i32 0, i32 0, !dbg !1766
  store %struct.block* %78, %struct.block** %79, align 8, !dbg !1767, !tbaa !176
  br label %116, !dbg !1768

80:                                               ; preds = %59
  call void @llvm.dbg.value(metadata %struct.block* undef, metadata !113, metadata !DIExpression()) #4, !dbg !1769
  call void @llvm.dbg.value(metadata i64 %74, metadata !120, metadata !DIExpression()) #4, !dbg !1771
  call void @llvm.dbg.value(metadata i64 %75, metadata !221, metadata !DIExpression()) #4, !dbg !1773
  %81 = icmp ult i64 %75, 33, !dbg !1775
  br i1 %81, label %107, label %82, !dbg !1776

82:                                               ; preds = %80
  %83 = icmp ult i64 %75, 65, !dbg !1777
  br i1 %83, label %107, label %84, !dbg !1778

84:                                               ; preds = %82
  %85 = icmp ult i64 %75, 129, !dbg !1779
  br i1 %85, label %107, label %86, !dbg !1780

86:                                               ; preds = %84
  %87 = icmp ult i64 %75, 257, !dbg !1781
  br i1 %87, label %107, label %88, !dbg !1782

88:                                               ; preds = %86
  %89 = icmp ult i64 %75, 513, !dbg !1783
  br i1 %89, label %107, label %90, !dbg !1784

90:                                               ; preds = %88
  %91 = icmp ult i64 %75, 1025, !dbg !1785
  br i1 %91, label %107, label %92, !dbg !1786

92:                                               ; preds = %90
  %93 = icmp ult i64 %75, 2049, !dbg !1787
  br i1 %93, label %107, label %94, !dbg !1788

94:                                               ; preds = %92
  %95 = icmp ult i64 %75, 4097, !dbg !1789
  br i1 %95, label %107, label %96, !dbg !1790

96:                                               ; preds = %94
  %97 = icmp ult i64 %75, 8193, !dbg !1791
  br i1 %97, label %107, label %98, !dbg !1792

98:                                               ; preds = %96
  %99 = icmp ult i64 %75, 16385, !dbg !1793
  br i1 %99, label %107, label %100, !dbg !1794

100:                                              ; preds = %98
  %101 = icmp ult i64 %75, 32769, !dbg !1795
  br i1 %101, label %107, label %102, !dbg !1796

102:                                              ; preds = %100
  %103 = icmp ult i64 %75, 65537, !dbg !1797
  br i1 %103, label %107, label %104, !dbg !1798

104:                                              ; preds = %102
  %105 = icmp ult i64 %75, 131073, !dbg !1799
  %106 = select i1 %105, i64 12, i64 13, !dbg !1773
  br label %107, !dbg !1773

107:                                              ; preds = %104, %102, %100, %98, %96, %94, %92, %90, %88, %86, %84, %82, %80
  %108 = phi i64 [ 0, %80 ], [ 1, %82 ], [ 2, %84 ], [ 3, %86 ], [ 4, %88 ], [ 5, %90 ], [ 6, %92 ], [ 7, %94 ], [ 8, %96 ], [ 9, %98 ], [ 10, %100 ], [ 11, %102 ], [ %106, %104 ]
  call void @llvm.dbg.value(metadata i32 undef, metadata !464, metadata !DIExpression()) #4, !dbg !1800
  %109 = getelementptr inbounds [14 x %struct.block*], [14 x %struct.block*]* @free_list, i64 0, i64 %108, !dbg !1801
  %110 = load %struct.block*, %struct.block** %109, align 8, !dbg !1801, !tbaa !305
  call void @llvm.dbg.value(metadata %struct.block* %110, metadata !467, metadata !DIExpression()) #4, !dbg !1800
  %111 = getelementptr inbounds %struct.block, %struct.block* %72, i64 0, i32 1, i32 0, i32 0, !dbg !1802
  store %struct.block* %110, %struct.block** %111, align 8, !dbg !1803, !tbaa !176
  %112 = getelementptr inbounds %struct.block, %struct.block* %72, i64 0, i32 1, i32 0, i32 1, !dbg !1804
  store %struct.block* null, %struct.block** %112, align 8, !dbg !1805, !tbaa !176
  %113 = icmp eq %struct.block* %110, null, !dbg !1806
  br i1 %113, label %116, label %114, !dbg !1807

114:                                              ; preds = %107
  %115 = getelementptr inbounds %struct.block, %struct.block* %110, i64 0, i32 1, i32 0, i32 1, !dbg !1808
  store %struct.block* %72, %struct.block** %115, align 8, !dbg !1809, !tbaa !176
  br label %116, !dbg !1810

116:                                              ; preds = %77, %107, %114
  %117 = phi %struct.block** [ @mini_free_list, %77 ], [ %109, %114 ], [ %109, %107 ]
  store %struct.block* %72, %struct.block** %117, align 8, !dbg !1811, !tbaa !305
  br label %118, !dbg !1812

118:                                              ; preds = %55, %53, %7, %57, %116
  %119 = phi i8* [ %56, %116 ], [ null, %57 ], [ null, %7 ], [ null, %53 ], [ %56, %55 ], !dbg !1655
  ret i8* %119, !dbg !1813
}

declare !dbg !1814 i8* @mem_memcpy(i8* noundef, i8* noundef, i64 noundef) local_unnamed_addr #1

; Function Attrs: nounwind uwtable
define dso_local i8* @mm_calloc(i64 noundef %0, i64 noundef %1) local_unnamed_addr #0 !dbg !1819 {
  call void @llvm.dbg.value(metadata i64 %0, metadata !1823, metadata !DIExpression()), !dbg !1827
  call void @llvm.dbg.value(metadata i64 %1, metadata !1824, metadata !DIExpression()), !dbg !1827
  %3 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %0, i64 %1), !dbg !1828
  %4 = extractvalue { i64, i1 } %3, 0, !dbg !1828
  call void @llvm.dbg.value(metadata i64 %4, metadata !1826, metadata !DIExpression()), !dbg !1827
  %5 = icmp eq i64 %0, 0, !dbg !1829
  %6 = icmp eq i64 %1, 0
  %7 = or i1 %5, %6, !dbg !1831
  br i1 %7, label %15, label %8, !dbg !1831

8:                                                ; preds = %2
  %9 = extractvalue { i64, i1 } %3, 1, !dbg !1828
  br i1 %9, label %15, label %10, !dbg !1832

10:                                               ; preds = %8
  %11 = tail call i8* @mm_malloc(i64 noundef %4), !dbg !1833
  call void @llvm.dbg.value(metadata i8* %11, metadata !1825, metadata !DIExpression()), !dbg !1827
  %12 = icmp eq i8* %11, null, !dbg !1834
  br i1 %12, label %15, label %13, !dbg !1836

13:                                               ; preds = %10
  %14 = tail call i8* @mem_memset(i8* noundef nonnull %11, i32 noundef 0, i64 noundef %4) #4, !dbg !1837
  br label %15, !dbg !1838

15:                                               ; preds = %10, %8, %2, %13
  %16 = phi i8* [ %11, %13 ], [ null, %2 ], [ null, %8 ], [ null, %10 ], !dbg !1827
  ret i8* %16, !dbg !1839
}

declare !dbg !1840 i8* @mem_memset(i8* noundef, i32 noundef, i64 noundef) local_unnamed_addr #1

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare void @llvm.dbg.value(metadata, metadata, metadata) #2

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #2

; Function Attrs: argmemonly nofree nounwind willreturn writeonly
declare void @llvm.memset.p0i8.i64(i8* nocapture writeonly, i8, i64, i1 immarg) #3

attributes #0 = { nounwind uwtable "frame-pointer"="none" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { "frame-pointer"="none" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { nofree nosync nounwind readnone speculatable willreturn }
attributes #3 = { argmemonly nofree nounwind willreturn writeonly }
attributes #4 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!74, !75, !76, !77, !78, !79}
!llvm.ident = !{!80}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "free_list", scope: !2, file: !3, line: 160, type: !71, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "Ubuntu clang version 14.0.0-1ubuntu1.1", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !46, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "mm.c", directory: "/afs/andrew.cmu.edu/usr3/sanaak/private/18213/malloc-lab-sanaa-repo", checksumkind: CSK_MD5, checksum: "a0f800ff015fb4bdea25a5d83885bfc8")
!4 = !{!5, !12, !37, !38, !40, !41, !42, !44}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 64)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "word_t", file: !3, line: 99, baseType: !7)
!7 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint64_t", file: !8, line: 27, baseType: !9)
!8 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "2bf2ae53c58c01b1a1b9383b5195125c")
!9 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint64_t", file: !10, line: 45, baseType: !11)
!10 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "d108b5f93a74c50510d7d9bc0ab36df9")
!11 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!12 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!13 = !DIDerivedType(tag: DW_TAG_typedef, name: "block_t", file: !3, line: 153, baseType: !14)
!14 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "block", file: !3, line: 143, size: 192, elements: !15)
!15 = !{!16, !17}
!16 = !DIDerivedType(tag: DW_TAG_member, name: "header", scope: !14, file: !3, line: 145, baseType: !6, size: 64)
!17 = !DIDerivedType(tag: DW_TAG_member, scope: !14, file: !3, line: 147, baseType: !18, size: 128, offset: 64)
!18 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !14, file: !3, line: 147, size: 128, elements: !19)
!19 = !{!20, !26, !32}
!20 = !DIDerivedType(tag: DW_TAG_member, name: "mini_free_pointer", scope: !18, file: !3, line: 148, baseType: !21, size: 64)
!21 = !DIDerivedType(tag: DW_TAG_typedef, name: "minifreechain_t", file: !3, line: 134, baseType: !22)
!22 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !3, line: 132, size: 64, elements: !23)
!23 = !{!24}
!24 = !DIDerivedType(tag: DW_TAG_member, name: "next_free", scope: !22, file: !3, line: 133, baseType: !25, size: 64)
!25 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 64)
!26 = !DIDerivedType(tag: DW_TAG_member, name: "free_pointers", scope: !18, file: !3, line: 149, baseType: !27, size: 128)
!27 = !DIDerivedType(tag: DW_TAG_typedef, name: "freechain_t", file: !3, line: 140, baseType: !28)
!28 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !3, line: 136, size: 128, elements: !29)
!29 = !{!30, !31}
!30 = !DIDerivedType(tag: DW_TAG_member, name: "next_free", scope: !28, file: !3, line: 137, baseType: !25, size: 64)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "prev_free", scope: !28, file: !3, line: 138, baseType: !25, size: 64, offset: 64)
!32 = !DIDerivedType(tag: DW_TAG_member, name: "payload", scope: !18, file: !3, line: 150, baseType: !33)
!33 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, elements: !35)
!34 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!35 = !{!36}
!36 = !DISubrange(count: 0)
!37 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !34, size: 64)
!38 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !39, line: 90, baseType: !11)
!39 = !DIFile(filename: "/usr/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a48e64edacc5b19f56c99745232c963c")
!40 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!41 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!42 = !DIDerivedType(tag: DW_TAG_typedef, name: "intptr_t", file: !39, line: 87, baseType: !43)
!43 = !DIBasicType(name: "long", size: 64, encoding: DW_ATE_signed)
!44 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !45, line: 46, baseType: !11)
!45 = !DIFile(filename: "/usr/lib/llvm-14/lib/clang/14.0.0/include/stddef.h", directory: "", checksumkind: CSK_MD5, checksum: "2499dd2361b915724b073282bea3a7bc")
!46 = !{!47, !50, !52, !54, !56, !0, !58, !61, !63, !65, !67, !69}
!47 = !DIGlobalVariableExpression(var: !48, expr: !DIExpression(DW_OP_constu, 8, DW_OP_stack_value))
!48 = distinct !DIGlobalVariable(name: "wsize", scope: !2, file: !3, line: 102, type: !49, isLocal: true, isDefinition: true)
!49 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !44)
!50 = !DIGlobalVariableExpression(var: !51, expr: !DIExpression(DW_OP_constu, 16, DW_OP_stack_value))
!51 = distinct !DIGlobalVariable(name: "dsize", scope: !2, file: !3, line: 105, type: !49, isLocal: true, isDefinition: true)
!52 = !DIGlobalVariableExpression(var: !53, expr: !DIExpression(DW_OP_constu, 32, DW_OP_stack_value))
!53 = distinct !DIGlobalVariable(name: "min_block_size", scope: !2, file: !3, line: 111, type: !49, isLocal: true, isDefinition: true)
!54 = !DIGlobalVariableExpression(var: !55, expr: !DIExpression(DW_OP_constu, 16, DW_OP_stack_value))
!55 = distinct !DIGlobalVariable(name: "mini_block_size", scope: !2, file: !3, line: 108, type: !49, isLocal: true, isDefinition: true)
!56 = !DIGlobalVariableExpression(var: !57, expr: !DIExpression(DW_OP_constu, 4096, DW_OP_stack_value))
!57 = distinct !DIGlobalVariable(name: "chunksize", scope: !2, file: !3, line: 116, type: !49, isLocal: true, isDefinition: true)
!58 = !DIGlobalVariableExpression(var: !59, expr: !DIExpression(DW_OP_constu, 1, DW_OP_stack_value))
!59 = distinct !DIGlobalVariable(name: "alloc_mask", scope: !2, file: !3, line: 121, type: !60, isLocal: true, isDefinition: true)
!60 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !6)
!61 = !DIGlobalVariableExpression(var: !62, expr: !DIExpression(DW_OP_constu, 2, DW_OP_stack_value))
!62 = distinct !DIGlobalVariable(name: "prev_amask", scope: !2, file: !3, line: 123, type: !60, isLocal: true, isDefinition: true)
!63 = !DIGlobalVariableExpression(var: !64, expr: !DIExpression(DW_OP_constu, 4, DW_OP_stack_value))
!64 = distinct !DIGlobalVariable(name: "prev_minimask", scope: !2, file: !3, line: 125, type: !60, isLocal: true, isDefinition: true)
!65 = !DIGlobalVariableExpression(var: !66, expr: !DIExpression(DW_OP_constu, 18446744073709551600, DW_OP_stack_value))
!66 = distinct !DIGlobalVariable(name: "size_mask", scope: !2, file: !3, line: 129, type: !60, isLocal: true, isDefinition: true)
!67 = !DIGlobalVariableExpression(var: !68, expr: !DIExpression())
!68 = distinct !DIGlobalVariable(name: "mini_free_list", scope: !2, file: !3, line: 161, type: !12, isLocal: true, isDefinition: true)
!69 = !DIGlobalVariableExpression(var: !70, expr: !DIExpression())
!70 = distinct !DIGlobalVariable(name: "heap_start", scope: !2, file: !3, line: 158, type: !12, isLocal: true, isDefinition: true)
!71 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 896, elements: !72)
!72 = !{!73}
!73 = !DISubrange(count: 14)
!74 = !{i32 7, !"Dwarf Version", i32 5}
!75 = !{i32 2, !"Debug Info Version", i32 3}
!76 = !{i32 1, !"wchar_size", i32 4}
!77 = !{i32 7, !"PIC Level", i32 2}
!78 = !{i32 7, !"PIE Level", i32 2}
!79 = !{i32 7, !"uwtable", i32 1}
!80 = !{!"Ubuntu clang version 14.0.0-1ubuntu1.1"}
!81 = distinct !DISubprogram(name: "mm_checkheap", scope: !3, file: !3, line: 709, type: !82, scopeLine: 709, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !85)
!82 = !DISubroutineType(types: !83)
!83 = !{!41, !84}
!84 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!85 = !{!86, !87, !88, !90, !93, !94}
!86 = !DILocalVariable(name: "line", arg: 1, scope: !81, file: !3, line: 709, type: !84)
!87 = !DILocalVariable(name: "block", scope: !81, file: !3, line: 710, type: !12)
!88 = !DILocalVariable(name: "i", scope: !89, file: !3, line: 733, type: !84)
!89 = distinct !DILexicalBlock(scope: !81, file: !3, line: 733, column: 5)
!90 = !DILocalVariable(name: "current", scope: !91, file: !3, line: 734, type: !12)
!91 = distinct !DILexicalBlock(scope: !92, file: !3, line: 733, column: 45)
!92 = distinct !DILexicalBlock(scope: !89, file: !3, line: 733, column: 5)
!93 = !DILocalVariable(name: "prev_in_list", scope: !91, file: !3, line: 735, type: !12)
!94 = !DILocalVariable(name: "miniPos", scope: !81, file: !3, line: 761, type: !12)
!95 = !DILocation(line: 0, scope: !81)
!96 = !DILocation(line: 711, column: 21, scope: !97)
!97 = distinct !DILexicalBlock(scope: !81, file: !3, line: 711, column: 9)
!98 = !DILocation(line: 711, column: 11, scope: !97)
!99 = !DILocation(line: 711, column: 9, scope: !97)
!100 = !{!101, !101, i64 0}
!101 = !{!"long", !102, i64 0}
!102 = !{!"omnipotent char", !103, i64 0}
!103 = !{!"Simple C/C++ TBAA"}
!104 = !DILocation(line: 711, column: 36, scope: !97)
!105 = !DILocation(line: 711, column: 9, scope: !81)
!106 = !DILocation(line: 715, column: 38, scope: !107)
!107 = distinct !DILexicalBlock(scope: !81, file: !3, line: 715, column: 5)
!108 = !DILocation(line: 715, column: 52, scope: !107)
!109 = !DILocation(line: 716, column: 10, scope: !110)
!110 = distinct !DILexicalBlock(scope: !107, file: !3, line: 715, column: 5)
!111 = !{!112, !101, i64 0}
!112 = !{!"block", !101, i64 0, !102, i64 8}
!113 = !DILocalVariable(name: "block", arg: 1, scope: !114, file: !3, line: 246, type: !12)
!114 = distinct !DISubprogram(name: "get_size", scope: !3, file: !3, line: 246, type: !115, scopeLine: 246, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !117)
!115 = !DISubroutineType(types: !116)
!116 = !{!44, !12}
!117 = !{!113}
!118 = !DILocation(line: 0, scope: !114, inlinedAt: !119)
!119 = distinct !DILocation(line: 716, column: 10, scope: !110)
!120 = !DILocalVariable(name: "word", arg: 1, scope: !121, file: !3, line: 237, type: !6)
!121 = distinct !DISubprogram(name: "extract_size", scope: !3, file: !3, line: 237, type: !122, scopeLine: 237, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !124)
!122 = !DISubroutineType(types: !123)
!123 = !{!44, !6}
!124 = !{!120}
!125 = !DILocation(line: 0, scope: !121, inlinedAt: !126)
!126 = distinct !DILocation(line: 247, column: 12, scope: !114, inlinedAt: !119)
!127 = !DILocation(line: 238, column: 18, scope: !121, inlinedAt: !126)
!128 = !DILocation(line: 716, column: 26, scope: !110)
!129 = !DILocation(line: 715, column: 5, scope: !107)
!130 = !DILocation(line: 733, column: 5, scope: !89)
!131 = !DILocation(line: 718, column: 32, scope: !132)
!132 = distinct !DILexicalBlock(scope: !133, file: !3, line: 718, column: 13)
!133 = distinct !DILexicalBlock(scope: !110, file: !3, line: 716, column: 57)
!134 = !DILocation(line: 718, column: 13, scope: !132)
!135 = !DILocation(line: 718, column: 41, scope: !132)
!136 = !DILocation(line: 718, column: 49, scope: !132)
!137 = !DILocation(line: 718, column: 13, scope: !133)
!138 = !DILocation(line: 0, scope: !114, inlinedAt: !139)
!139 = distinct !DILocation(line: 722, column: 13, scope: !140)
!140 = distinct !DILexicalBlock(scope: !133, file: !3, line: 722, column: 13)
!141 = !DILocation(line: 0, scope: !121, inlinedAt: !142)
!142 = distinct !DILocation(line: 247, column: 12, scope: !114, inlinedAt: !139)
!143 = !DILocation(line: 727, column: 40, scope: !144)
!144 = distinct !DILexicalBlock(scope: !133, file: !3, line: 727, column: 13)
!145 = !DILocation(line: 727, column: 54, scope: !144)
!146 = !DILocation(line: 727, column: 29, scope: !144)
!147 = !DILocation(line: 727, column: 62, scope: !144)
!148 = !DILocation(line: 728, column: 31, scope: !144)
!149 = !DILocation(line: 0, scope: !114, inlinedAt: !150)
!150 = distinct !DILocation(line: 728, column: 31, scope: !144)
!151 = !DILocation(line: 0, scope: !121, inlinedAt: !152)
!152 = distinct !DILocation(line: 247, column: 12, scope: !114, inlinedAt: !150)
!153 = !DILocation(line: 238, column: 18, scope: !121, inlinedAt: !152)
!154 = !DILocation(line: 728, column: 29, scope: !144)
!155 = !DILocation(line: 728, column: 58, scope: !144)
!156 = !DILocation(line: 728, column: 72, scope: !144)
!157 = !DILocation(line: 728, column: 47, scope: !144)
!158 = !DILocation(line: 727, column: 13, scope: !133)
!159 = !DILocalVariable(name: "block", arg: 1, scope: !160, file: !3, line: 377, type: !12)
!160 = distinct !DISubprogram(name: "find_next", scope: !3, file: !3, line: 377, type: !161, scopeLine: 377, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !163)
!161 = !DISubroutineType(types: !162)
!162 = !{!12, !12}
!163 = !{!159}
!164 = !DILocation(line: 0, scope: !160, inlinedAt: !165)
!165 = distinct !DILocation(line: 716, column: 39, scope: !110)
!166 = !DILocation(line: 381, column: 40, scope: !160, inlinedAt: !165)
!167 = !DILocation(line: 0, scope: !114, inlinedAt: !168)
!168 = distinct !DILocation(line: 381, column: 40, scope: !160, inlinedAt: !165)
!169 = !DILocation(line: 0, scope: !121, inlinedAt: !170)
!170 = distinct !DILocation(line: 247, column: 12, scope: !114, inlinedAt: !168)
!171 = !DILocation(line: 238, column: 18, scope: !121, inlinedAt: !170)
!172 = !DILocation(line: 381, column: 38, scope: !160, inlinedAt: !165)
!173 = distinct !{!173, !129, !174, !175}
!174 = !DILocation(line: 732, column: 5, scope: !107)
!175 = !{!"llvm.loop.mustprogress"}
!176 = !{!102, !102, i64 0}
!177 = !DILocation(line: 762, column: 20, scope: !81)
!178 = !DILocation(line: 762, column: 5, scope: !81)
!179 = !DILocation(line: 0, scope: !89)
!180 = !DILocation(line: 734, column: 28, scope: !91)
!181 = !DILocation(line: 0, scope: !91)
!182 = !DILocation(line: 736, column: 9, scope: !91)
!183 = !DILocation(line: 736, column: 24, scope: !91)
!184 = !DILocation(line: 737, column: 17, scope: !185)
!185 = distinct !DILexicalBlock(scope: !186, file: !3, line: 737, column: 17)
!186 = distinct !DILexicalBlock(scope: !91, file: !3, line: 736, column: 33)
!187 = !DILocalVariable(name: "block", arg: 1, scope: !188, file: !3, line: 336, type: !12)
!188 = distinct !DISubprogram(name: "get_alloc", scope: !3, file: !3, line: 336, type: !189, scopeLine: 336, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !191)
!189 = !DISubroutineType(types: !190)
!190 = !{!41, !12}
!191 = !{!187}
!192 = !DILocation(line: 0, scope: !188, inlinedAt: !193)
!193 = distinct !DILocation(line: 737, column: 17, scope: !185)
!194 = !DILocalVariable(name: "word", arg: 1, scope: !195, file: !3, line: 306, type: !6)
!195 = distinct !DISubprogram(name: "extract_alloc", scope: !3, file: !3, line: 306, type: !196, scopeLine: 306, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !198)
!196 = !DISubroutineType(types: !197)
!197 = !{!41, !6}
!198 = !{!194}
!199 = !DILocation(line: 0, scope: !195, inlinedAt: !200)
!200 = distinct !DILocation(line: 337, column: 12, scope: !188, inlinedAt: !193)
!201 = !DILocation(line: 307, column: 24, scope: !195, inlinedAt: !200)
!202 = !DILocation(line: 307, column: 12, scope: !195, inlinedAt: !200)
!203 = !DILocation(line: 737, column: 17, scope: !186)
!204 = !DILocation(line: 741, column: 40, scope: !205)
!205 = distinct !DILexicalBlock(scope: !186, file: !3, line: 741, column: 17)
!206 = !DILocation(line: 741, column: 50, scope: !205)
!207 = !DILocation(line: 741, column: 17, scope: !186)
!208 = !DILocation(line: 746, column: 40, scope: !209)
!209 = distinct !DILexicalBlock(scope: !186, file: !3, line: 746, column: 17)
!210 = !DILocation(line: 746, column: 50, scope: !209)
!211 = !DILocation(line: 746, column: 58, scope: !209)
!212 = !DILocation(line: 747, column: 65, scope: !209)
!213 = !DILocation(line: 747, column: 75, scope: !209)
!214 = !DILocation(line: 746, column: 17, scope: !186)
!215 = !DILocation(line: 0, scope: !114, inlinedAt: !216)
!216 = distinct !DILocation(line: 753, column: 29, scope: !217)
!217 = distinct !DILexicalBlock(scope: !186, file: !3, line: 753, column: 17)
!218 = !DILocation(line: 0, scope: !121, inlinedAt: !219)
!219 = distinct !DILocation(line: 247, column: 12, scope: !114, inlinedAt: !216)
!220 = !DILocation(line: 238, column: 18, scope: !121, inlinedAt: !219)
!221 = !DILocalVariable(name: "blockSize", arg: 1, scope: !222, file: !3, line: 468, type: !44)
!222 = distinct !DISubprogram(name: "getSegListi", scope: !3, file: !3, line: 468, type: !223, scopeLine: 468, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !225)
!223 = !DISubroutineType(types: !224)
!224 = !{!84, !44}
!225 = !{!221}
!226 = !DILocation(line: 0, scope: !222, inlinedAt: !227)
!227 = distinct !DILocation(line: 753, column: 17, scope: !217)
!228 = !DILocation(line: 470, column: 19, scope: !229, inlinedAt: !227)
!229 = distinct !DILexicalBlock(scope: !222, file: !3, line: 470, column: 9)
!230 = !DILocation(line: 470, column: 9, scope: !222, inlinedAt: !227)
!231 = !DILocation(line: 471, column: 19, scope: !232, inlinedAt: !227)
!232 = distinct !DILexicalBlock(scope: !222, file: !3, line: 471, column: 9)
!233 = !DILocation(line: 471, column: 9, scope: !222, inlinedAt: !227)
!234 = !DILocation(line: 472, column: 19, scope: !235, inlinedAt: !227)
!235 = distinct !DILexicalBlock(scope: !222, file: !3, line: 472, column: 9)
!236 = !DILocation(line: 472, column: 9, scope: !222, inlinedAt: !227)
!237 = !DILocation(line: 473, column: 19, scope: !238, inlinedAt: !227)
!238 = distinct !DILexicalBlock(scope: !222, file: !3, line: 473, column: 9)
!239 = !DILocation(line: 473, column: 9, scope: !222, inlinedAt: !227)
!240 = !DILocation(line: 474, column: 19, scope: !241, inlinedAt: !227)
!241 = distinct !DILexicalBlock(scope: !222, file: !3, line: 474, column: 9)
!242 = !DILocation(line: 474, column: 9, scope: !222, inlinedAt: !227)
!243 = !DILocation(line: 475, column: 19, scope: !244, inlinedAt: !227)
!244 = distinct !DILexicalBlock(scope: !222, file: !3, line: 475, column: 9)
!245 = !DILocation(line: 475, column: 9, scope: !222, inlinedAt: !227)
!246 = !DILocation(line: 476, column: 19, scope: !247, inlinedAt: !227)
!247 = distinct !DILexicalBlock(scope: !222, file: !3, line: 476, column: 9)
!248 = !DILocation(line: 476, column: 9, scope: !222, inlinedAt: !227)
!249 = !DILocation(line: 477, column: 19, scope: !250, inlinedAt: !227)
!250 = distinct !DILexicalBlock(scope: !222, file: !3, line: 477, column: 9)
!251 = !DILocation(line: 477, column: 9, scope: !222, inlinedAt: !227)
!252 = !DILocation(line: 478, column: 19, scope: !253, inlinedAt: !227)
!253 = distinct !DILexicalBlock(scope: !222, file: !3, line: 478, column: 9)
!254 = !DILocation(line: 478, column: 9, scope: !222, inlinedAt: !227)
!255 = !DILocation(line: 479, column: 19, scope: !256, inlinedAt: !227)
!256 = distinct !DILexicalBlock(scope: !222, file: !3, line: 479, column: 9)
!257 = !DILocation(line: 479, column: 9, scope: !222, inlinedAt: !227)
!258 = !DILocation(line: 480, column: 19, scope: !259, inlinedAt: !227)
!259 = distinct !DILexicalBlock(scope: !222, file: !3, line: 480, column: 9)
!260 = !DILocation(line: 480, column: 9, scope: !222, inlinedAt: !227)
!261 = !DILocation(line: 481, column: 19, scope: !262, inlinedAt: !227)
!262 = distinct !DILexicalBlock(scope: !222, file: !3, line: 481, column: 9)
!263 = !DILocation(line: 481, column: 9, scope: !222, inlinedAt: !227)
!264 = !DILocation(line: 482, column: 19, scope: !265, inlinedAt: !227)
!265 = distinct !DILexicalBlock(scope: !222, file: !3, line: 482, column: 9)
!266 = !DILocation(line: 753, column: 48, scope: !217)
!267 = !DILocation(line: 753, column: 17, scope: !186)
!268 = distinct !{!268, !182, !269, !175}
!269 = !DILocation(line: 759, column: 9, scope: !91)
!270 = !DILocation(line: 733, column: 41, scope: !92)
!271 = !DILocation(line: 733, column: 23, scope: !92)
!272 = distinct !{!272, !130, !273, !175}
!273 = !DILocation(line: 760, column: 5, scope: !89)
!274 = !DILocation(line: 771, column: 46, scope: !275)
!275 = distinct !DILexicalBlock(scope: !81, file: !3, line: 762, column: 29)
!276 = distinct !{!276, !178, !277, !175}
!277 = !DILocation(line: 772, column: 5, scope: !81)
!278 = !DILocation(line: 763, column: 13, scope: !279)
!279 = distinct !DILexicalBlock(scope: !275, file: !3, line: 763, column: 13)
!280 = !DILocation(line: 0, scope: !114, inlinedAt: !281)
!281 = distinct !DILocation(line: 763, column: 13, scope: !279)
!282 = !DILocation(line: 0, scope: !121, inlinedAt: !283)
!283 = distinct !DILocation(line: 247, column: 12, scope: !114, inlinedAt: !281)
!284 = !DILocation(line: 763, column: 13, scope: !275)
!285 = !DILocation(line: 0, scope: !188, inlinedAt: !286)
!286 = distinct !DILocation(line: 767, column: 13, scope: !287)
!287 = distinct !DILexicalBlock(scope: !275, file: !3, line: 767, column: 13)
!288 = !DILocation(line: 0, scope: !195, inlinedAt: !289)
!289 = distinct !DILocation(line: 337, column: 12, scope: !188, inlinedAt: !286)
!290 = !DILocation(line: 774, column: 1, scope: !81)
!291 = !DISubprogram(name: "mem_heap_lo", scope: !292, file: !292, line: 48, type: !293, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !295)
!292 = !DIFile(filename: "./memlib.h", directory: "/afs/andrew.cmu.edu/usr3/sanaak/private/18213/malloc-lab-sanaa-repo", checksumkind: CSK_MD5, checksum: "37b081d8653fabdc7bb50cf8ca5e2d25")
!293 = !DISubroutineType(types: !294)
!294 = !{!40}
!295 = !{}
!296 = !DISubprogram(name: "mem_heap_hi", scope: !292, file: !292, line: 58, type: !293, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !295)
!297 = distinct !DISubprogram(name: "mm_init", scope: !3, file: !3, line: 783, type: !298, scopeLine: 783, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !300)
!298 = !DISubroutineType(types: !299)
!299 = !{!41}
!300 = !{!301, !303}
!301 = !DILocalVariable(name: "i", scope: !302, file: !3, line: 786, type: !84)
!302 = distinct !DILexicalBlock(scope: !297, file: !3, line: 786, column: 5)
!303 = !DILocalVariable(name: "start", scope: !297, file: !3, line: 789, type: !5)
!304 = !DILocation(line: 784, column: 20, scope: !297)
!305 = !{!306, !306, i64 0}
!306 = !{!"any pointer", !102, i64 0}
!307 = !DILocation(line: 0, scope: !302)
!308 = !DILocation(line: 787, column: 22, scope: !309)
!309 = distinct !DILexicalBlock(scope: !310, file: !3, line: 786, column: 45)
!310 = distinct !DILexicalBlock(scope: !302, file: !3, line: 786, column: 5)
!311 = !DILocation(line: 789, column: 32, scope: !297)
!312 = !DILocation(line: 0, scope: !297)
!313 = !DILocation(line: 790, column: 15, scope: !314)
!314 = distinct !DILexicalBlock(scope: !297, file: !3, line: 790, column: 9)
!315 = !DILocation(line: 790, column: 9, scope: !297)
!316 = !DILocation(line: 794, column: 5, scope: !297)
!317 = !DILocation(line: 793, column: 14, scope: !297)
!318 = !DILocation(line: 796, column: 16, scope: !297)
!319 = !DILocation(line: 798, column: 9, scope: !320)
!320 = distinct !DILexicalBlock(scope: !297, file: !3, line: 798, column: 9)
!321 = !DILocation(line: 798, column: 32, scope: !320)
!322 = !DILocation(line: 802, column: 1, scope: !297)
!323 = !DISubprogram(name: "mem_sbrk", scope: !292, file: !292, line: 37, type: !324, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !295)
!324 = !DISubroutineType(types: !325)
!325 = !{!40, !42}
!326 = distinct !DISubprogram(name: "extend_heap", scope: !3, file: !3, line: 609, type: !327, scopeLine: 609, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !329)
!327 = !DISubroutineType(types: !328)
!328 = !{!12, !44}
!329 = !{!330, !331, !332, !333, !334, !335}
!330 = !DILocalVariable(name: "size", arg: 1, scope: !326, file: !3, line: 609, type: !44)
!331 = !DILocalVariable(name: "bp", scope: !326, file: !3, line: 610, type: !40)
!332 = !DILocalVariable(name: "block", scope: !326, file: !3, line: 617, type: !12)
!333 = !DILocalVariable(name: "newpalloc", scope: !326, file: !3, line: 618, type: !41)
!334 = !DILocalVariable(name: "nminialloc", scope: !326, file: !3, line: 619, type: !41)
!335 = !DILocalVariable(name: "block_next", scope: !326, file: !3, line: 622, type: !12)
!336 = !DILocation(line: 0, scope: !326)
!337 = !DILocalVariable(name: "size", arg: 1, scope: !338, file: !3, line: 198, type: !44)
!338 = distinct !DISubprogram(name: "round_up", scope: !3, file: !3, line: 198, type: !339, scopeLine: 198, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !341)
!339 = !DISubroutineType(types: !340)
!340 = !{!44, !44, !44}
!341 = !{!337, !342}
!342 = !DILocalVariable(name: "n", arg: 2, scope: !338, file: !3, line: 198, type: !44)
!343 = !DILocation(line: 0, scope: !338, inlinedAt: !344)
!344 = distinct !DILocation(line: 612, column: 12, scope: !326)
!345 = !DILocation(line: 199, column: 23, scope: !338, inlinedAt: !344)
!346 = !DILocation(line: 199, column: 14, scope: !338, inlinedAt: !344)
!347 = !DILocation(line: 613, column: 15, scope: !348)
!348 = distinct !DILexicalBlock(scope: !326, file: !3, line: 613, column: 9)
!349 = !DILocation(line: 613, column: 41, scope: !348)
!350 = !DILocation(line: 613, column: 9, scope: !326)
!351 = !DILocalVariable(name: "bp", arg: 1, scope: !352, file: !3, line: 256, type: !40)
!352 = distinct !DISubprogram(name: "payload_to_header", scope: !3, file: !3, line: 256, type: !353, scopeLine: 256, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !355)
!353 = !DISubroutineType(types: !354)
!354 = !{!12, !40}
!355 = !{!351}
!356 = !DILocation(line: 0, scope: !352, inlinedAt: !357)
!357 = distinct !DILocation(line: 617, column: 22, scope: !326)
!358 = !DILocation(line: 257, column: 35, scope: !352, inlinedAt: !357)
!359 = !DILocation(line: 257, column: 12, scope: !352, inlinedAt: !357)
!360 = !DILocation(line: 618, column: 46, scope: !326)
!361 = !DILocalVariable(name: "word", arg: 1, scope: !362, file: !3, line: 317, type: !6)
!362 = distinct !DISubprogram(name: "extractPrevAlloc", scope: !3, file: !3, line: 317, type: !196, scopeLine: 317, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !363)
!363 = !{!361}
!364 = !DILocation(line: 0, scope: !362, inlinedAt: !365)
!365 = distinct !DILocation(line: 618, column: 22, scope: !326)
!366 = !DILocation(line: 318, column: 24, scope: !362, inlinedAt: !365)
!367 = !DILocalVariable(name: "word", arg: 1, scope: !368, file: !3, line: 328, type: !6)
!368 = distinct !DISubprogram(name: "extractPrevMini", scope: !3, file: !3, line: 328, type: !196, scopeLine: 328, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !369)
!369 = !{!367}
!370 = !DILocation(line: 0, scope: !368, inlinedAt: !371)
!371 = distinct !DILocation(line: 619, column: 23, scope: !326)
!372 = !DILocation(line: 329, column: 24, scope: !368, inlinedAt: !371)
!373 = !DILocalVariable(name: "block", arg: 1, scope: !374, file: !3, line: 396, type: !12)
!374 = distinct !DISubprogram(name: "write_block", scope: !3, file: !3, line: 396, type: !375, scopeLine: 397, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !377)
!375 = !DISubroutineType(types: !376)
!376 = !{null, !12, !44, !41, !41, !41}
!377 = !{!373, !378, !379, !380, !381, !382, !385, !386, !387, !388, !389}
!378 = !DILocalVariable(name: "size", arg: 2, scope: !374, file: !3, line: 396, type: !44)
!379 = !DILocalVariable(name: "alloc", arg: 3, scope: !374, file: !3, line: 396, type: !41)
!380 = !DILocalVariable(name: "prevAlloc", arg: 4, scope: !374, file: !3, line: 396, type: !41)
!381 = !DILocalVariable(name: "prevMini", arg: 5, scope: !374, file: !3, line: 397, type: !41)
!382 = !DILocalVariable(name: "bfootp", scope: !383, file: !3, line: 402, type: !5)
!383 = distinct !DILexicalBlock(scope: !384, file: !3, line: 401, column: 43)
!384 = distinct !DILexicalBlock(scope: !374, file: !3, line: 401, column: 9)
!385 = !DILocalVariable(name: "nextBlock", scope: !374, file: !3, line: 405, type: !12)
!386 = !DILocalVariable(name: "nextHead", scope: !374, file: !3, line: 406, type: !6)
!387 = !DILocalVariable(name: "nextHeadAlloc", scope: !374, file: !3, line: 407, type: !41)
!388 = !DILocalVariable(name: "next_size", scope: !374, file: !3, line: 408, type: !44)
!389 = !DILocalVariable(name: "isMini", scope: !374, file: !3, line: 409, type: !41)
!390 = !DILocation(line: 0, scope: !374, inlinedAt: !391)
!391 = distinct !DILocation(line: 620, column: 5, scope: !326)
!392 = !DILocalVariable(name: "size", arg: 1, scope: !393, file: !3, line: 216, type: !44)
!393 = distinct !DISubprogram(name: "pack", scope: !3, file: !3, line: 216, type: !394, scopeLine: 216, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !396)
!394 = !DISubroutineType(types: !395)
!395 = !{!6, !44, !41, !41, !41}
!396 = !{!392, !397, !398, !399, !400}
!397 = !DILocalVariable(name: "alloc", arg: 2, scope: !393, file: !3, line: 216, type: !41)
!398 = !DILocalVariable(name: "prevAlloc", arg: 3, scope: !393, file: !3, line: 216, type: !41)
!399 = !DILocalVariable(name: "prevMini", arg: 4, scope: !393, file: !3, line: 216, type: !41)
!400 = !DILocalVariable(name: "word", scope: !393, file: !3, line: 217, type: !6)
!401 = !DILocation(line: 0, scope: !393, inlinedAt: !402)
!402 = distinct !DILocation(line: 400, column: 21, scope: !374, inlinedAt: !391)
!403 = !DILocation(line: 221, column: 9, scope: !393, inlinedAt: !402)
!404 = !DILocation(line: 223, column: 9, scope: !393, inlinedAt: !402)
!405 = !DILocation(line: 400, column: 19, scope: !374, inlinedAt: !391)
!406 = !DILocation(line: 401, column: 16, scope: !384, inlinedAt: !391)
!407 = !DILocalVariable(name: "block", arg: 1, scope: !408, file: !3, line: 279, type: !12)
!408 = distinct !DISubprogram(name: "header_to_footer", scope: !3, file: !3, line: 279, type: !409, scopeLine: 279, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !411)
!409 = !DISubroutineType(types: !410)
!410 = !{!5, !12}
!411 = !{!407}
!412 = !DILocation(line: 0, scope: !408, inlinedAt: !413)
!413 = distinct !DILocation(line: 402, column: 26, scope: !383, inlinedAt: !391)
!414 = !DILocation(line: 0, scope: !114, inlinedAt: !415)
!415 = distinct !DILocation(line: 282, column: 39, scope: !408, inlinedAt: !413)
!416 = !DILocation(line: 0, scope: !121, inlinedAt: !417)
!417 = distinct !DILocation(line: 247, column: 12, scope: !114, inlinedAt: !415)
!418 = !DILocation(line: 282, column: 37, scope: !408, inlinedAt: !413)
!419 = !DILocation(line: 282, column: 55, scope: !408, inlinedAt: !413)
!420 = !DILocation(line: 282, column: 12, scope: !408, inlinedAt: !413)
!421 = !DILocation(line: 0, scope: !383, inlinedAt: !391)
!422 = !DILocation(line: 403, column: 17, scope: !383, inlinedAt: !391)
!423 = !DILocation(line: 381, column: 40, scope: !160, inlinedAt: !424)
!424 = distinct !DILocation(line: 405, column: 26, scope: !374, inlinedAt: !391)
!425 = !DILocation(line: 404, column: 5, scope: !383, inlinedAt: !391)
!426 = !DILocation(line: 0, scope: !160, inlinedAt: !424)
!427 = !DILocation(line: 0, scope: !114, inlinedAt: !428)
!428 = distinct !DILocation(line: 381, column: 40, scope: !160, inlinedAt: !424)
!429 = !DILocation(line: 0, scope: !121, inlinedAt: !430)
!430 = distinct !DILocation(line: 247, column: 12, scope: !114, inlinedAt: !428)
!431 = !DILocation(line: 238, column: 18, scope: !121, inlinedAt: !430)
!432 = !DILocation(line: 381, column: 38, scope: !160, inlinedAt: !424)
!433 = !DILocation(line: 406, column: 34, scope: !374, inlinedAt: !391)
!434 = !DILocation(line: 0, scope: !121, inlinedAt: !435)
!435 = distinct !DILocation(line: 408, column: 24, scope: !374, inlinedAt: !391)
!436 = !DILocation(line: 409, column: 25, scope: !374, inlinedAt: !391)
!437 = !DILocation(line: 0, scope: !393, inlinedAt: !438)
!438 = distinct !DILocation(line: 410, column: 25, scope: !374, inlinedAt: !391)
!439 = !DILocation(line: 218, column: 9, scope: !393, inlinedAt: !438)
!440 = !DILocation(line: 223, column: 9, scope: !393, inlinedAt: !438)
!441 = !DILocation(line: 410, column: 23, scope: !374, inlinedAt: !391)
!442 = !DILocation(line: 0, scope: !160, inlinedAt: !443)
!443 = distinct !DILocation(line: 622, column: 27, scope: !326)
!444 = !DILocation(line: 381, column: 40, scope: !160, inlinedAt: !443)
!445 = !DILocation(line: 0, scope: !114, inlinedAt: !446)
!446 = distinct !DILocation(line: 381, column: 40, scope: !160, inlinedAt: !443)
!447 = !DILocation(line: 0, scope: !121, inlinedAt: !448)
!448 = distinct !DILocation(line: 247, column: 12, scope: !114, inlinedAt: !446)
!449 = !DILocation(line: 238, column: 18, scope: !121, inlinedAt: !448)
!450 = !DILocation(line: 381, column: 38, scope: !160, inlinedAt: !443)
!451 = !DILocalVariable(name: "block", arg: 1, scope: !452, file: !3, line: 362, type: !12)
!452 = distinct !DISubprogram(name: "write_epilogue", scope: !3, file: !3, line: 362, type: !453, scopeLine: 362, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !455)
!453 = !DISubroutineType(types: !454)
!454 = !{null, !12}
!455 = !{!451}
!456 = !DILocation(line: 0, scope: !452, inlinedAt: !457)
!457 = distinct !DILocation(line: 623, column: 5, scope: !326)
!458 = !DILocation(line: 365, column: 12, scope: !452, inlinedAt: !457)
!459 = !DILocation(line: 365, column: 19, scope: !452, inlinedAt: !457)
!460 = !DILocation(line: 625, column: 13, scope: !326)
!461 = !DILocalVariable(name: "block", arg: 1, scope: !462, file: !3, line: 489, type: !12)
!462 = distinct !DISubprogram(name: "add_to_free_list", scope: !3, file: !3, line: 489, type: !453, scopeLine: 489, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !463)
!463 = !{!461, !464, !467}
!464 = !DILocalVariable(name: "i", scope: !465, file: !3, line: 497, type: !84)
!465 = distinct !DILexicalBlock(scope: !466, file: !3, line: 496, column: 12)
!466 = distinct !DILexicalBlock(scope: !462, file: !3, line: 493, column: 9)
!467 = !DILocalVariable(name: "head", scope: !465, file: !3, line: 498, type: !12)
!468 = !DILocation(line: 0, scope: !462, inlinedAt: !469)
!469 = distinct !DILocation(line: 626, column: 5, scope: !326)
!470 = !DILocation(line: 493, column: 9, scope: !466, inlinedAt: !469)
!471 = !DILocation(line: 0, scope: !114, inlinedAt: !472)
!472 = distinct !DILocation(line: 493, column: 9, scope: !466, inlinedAt: !469)
!473 = !DILocation(line: 0, scope: !121, inlinedAt: !474)
!474 = distinct !DILocation(line: 247, column: 12, scope: !114, inlinedAt: !472)
!475 = !DILocation(line: 238, column: 18, scope: !121, inlinedAt: !474)
!476 = !DILocation(line: 493, column: 25, scope: !466, inlinedAt: !469)
!477 = !DILocation(line: 493, column: 9, scope: !462, inlinedAt: !469)
!478 = !DILocation(line: 494, column: 46, scope: !479, inlinedAt: !469)
!479 = distinct !DILexicalBlock(scope: !466, file: !3, line: 493, column: 45)
!480 = !DILocation(line: 494, column: 34, scope: !479, inlinedAt: !469)
!481 = !DILocation(line: 494, column: 44, scope: !479, inlinedAt: !469)
!482 = !DILocation(line: 496, column: 5, scope: !479, inlinedAt: !469)
!483 = !DILocation(line: 0, scope: !114, inlinedAt: !484)
!484 = distinct !DILocation(line: 497, column: 29, scope: !465, inlinedAt: !469)
!485 = !DILocation(line: 0, scope: !121, inlinedAt: !486)
!486 = distinct !DILocation(line: 247, column: 12, scope: !114, inlinedAt: !484)
!487 = !DILocation(line: 0, scope: !222, inlinedAt: !488)
!488 = distinct !DILocation(line: 497, column: 17, scope: !465, inlinedAt: !469)
!489 = !DILocation(line: 470, column: 19, scope: !229, inlinedAt: !488)
!490 = !DILocation(line: 470, column: 9, scope: !222, inlinedAt: !488)
!491 = !DILocation(line: 471, column: 19, scope: !232, inlinedAt: !488)
!492 = !DILocation(line: 471, column: 9, scope: !222, inlinedAt: !488)
!493 = !DILocation(line: 472, column: 19, scope: !235, inlinedAt: !488)
!494 = !DILocation(line: 472, column: 9, scope: !222, inlinedAt: !488)
!495 = !DILocation(line: 473, column: 19, scope: !238, inlinedAt: !488)
!496 = !DILocation(line: 473, column: 9, scope: !222, inlinedAt: !488)
!497 = !DILocation(line: 474, column: 19, scope: !241, inlinedAt: !488)
!498 = !DILocation(line: 474, column: 9, scope: !222, inlinedAt: !488)
!499 = !DILocation(line: 475, column: 19, scope: !244, inlinedAt: !488)
!500 = !DILocation(line: 475, column: 9, scope: !222, inlinedAt: !488)
!501 = !DILocation(line: 476, column: 19, scope: !247, inlinedAt: !488)
!502 = !DILocation(line: 476, column: 9, scope: !222, inlinedAt: !488)
!503 = !DILocation(line: 477, column: 19, scope: !250, inlinedAt: !488)
!504 = !DILocation(line: 477, column: 9, scope: !222, inlinedAt: !488)
!505 = !DILocation(line: 478, column: 19, scope: !253, inlinedAt: !488)
!506 = !DILocation(line: 478, column: 9, scope: !222, inlinedAt: !488)
!507 = !DILocation(line: 479, column: 19, scope: !256, inlinedAt: !488)
!508 = !DILocation(line: 479, column: 9, scope: !222, inlinedAt: !488)
!509 = !DILocation(line: 480, column: 19, scope: !259, inlinedAt: !488)
!510 = !DILocation(line: 480, column: 9, scope: !222, inlinedAt: !488)
!511 = !DILocation(line: 481, column: 19, scope: !262, inlinedAt: !488)
!512 = !DILocation(line: 481, column: 9, scope: !222, inlinedAt: !488)
!513 = !DILocation(line: 482, column: 19, scope: !265, inlinedAt: !488)
!514 = !DILocation(line: 0, scope: !465, inlinedAt: !469)
!515 = !DILocation(line: 498, column: 25, scope: !465, inlinedAt: !469)
!516 = !DILocation(line: 499, column: 30, scope: !465, inlinedAt: !469)
!517 = !DILocation(line: 499, column: 40, scope: !465, inlinedAt: !469)
!518 = !DILocation(line: 500, column: 30, scope: !465, inlinedAt: !469)
!519 = !DILocation(line: 500, column: 40, scope: !465, inlinedAt: !469)
!520 = !DILocation(line: 501, column: 18, scope: !521, inlinedAt: !469)
!521 = distinct !DILexicalBlock(scope: !465, file: !3, line: 501, column: 13)
!522 = !DILocation(line: 501, column: 13, scope: !465, inlinedAt: !469)
!523 = !DILocation(line: 501, column: 47, scope: !521, inlinedAt: !469)
!524 = !DILocation(line: 501, column: 57, scope: !521, inlinedAt: !469)
!525 = !DILocation(line: 501, column: 27, scope: !521, inlinedAt: !469)
!526 = !DILocation(line: 0, scope: !466, inlinedAt: !469)
!527 = !DILocation(line: 628, column: 1, scope: !326)
!528 = distinct !DISubprogram(name: "mm_malloc", scope: !3, file: !3, line: 812, type: !529, scopeLine: 812, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !531)
!529 = !DISubroutineType(types: !530)
!530 = !{!40, !44}
!531 = !{!532, !533, !534, !535, !536, !537}
!532 = !DILocalVariable(name: "size", arg: 1, scope: !528, file: !3, line: 812, type: !44)
!533 = !DILocalVariable(name: "asize", scope: !528, file: !3, line: 815, type: !44)
!534 = !DILocalVariable(name: "extendsize", scope: !528, file: !3, line: 816, type: !44)
!535 = !DILocalVariable(name: "block", scope: !528, file: !3, line: 817, type: !12)
!536 = !DILocalVariable(name: "bp", scope: !528, file: !3, line: 818, type: !40)
!537 = !DILocalVariable(name: "block_size", scope: !528, file: !3, line: 855, type: !44)
!538 = !DILocation(line: 0, scope: !528)
!539 = !DILocation(line: 821, column: 9, scope: !540)
!540 = distinct !DILexicalBlock(scope: !528, file: !3, line: 821, column: 9)
!541 = !DILocation(line: 821, column: 20, scope: !540)
!542 = !DILocation(line: 821, column: 9, scope: !528)
!543 = !DILocation(line: 784, column: 20, scope: !297, inlinedAt: !544)
!544 = distinct !DILocation(line: 822, column: 15, scope: !545)
!545 = distinct !DILexicalBlock(scope: !546, file: !3, line: 822, column: 13)
!546 = distinct !DILexicalBlock(scope: !540, file: !3, line: 821, column: 29)
!547 = !DILocation(line: 0, scope: !302, inlinedAt: !544)
!548 = !DILocation(line: 787, column: 22, scope: !309, inlinedAt: !544)
!549 = !DILocation(line: 789, column: 32, scope: !297, inlinedAt: !544)
!550 = !DILocation(line: 0, scope: !297, inlinedAt: !544)
!551 = !DILocation(line: 790, column: 15, scope: !314, inlinedAt: !544)
!552 = !DILocation(line: 790, column: 9, scope: !297, inlinedAt: !544)
!553 = !DILocation(line: 794, column: 5, scope: !297, inlinedAt: !544)
!554 = !DILocation(line: 793, column: 14, scope: !297, inlinedAt: !544)
!555 = !DILocation(line: 796, column: 16, scope: !297, inlinedAt: !544)
!556 = !DILocation(line: 798, column: 9, scope: !320, inlinedAt: !544)
!557 = !DILocation(line: 798, column: 32, scope: !320, inlinedAt: !544)
!558 = !DILocation(line: 822, column: 13, scope: !546)
!559 = !DILocation(line: 828, column: 14, scope: !560)
!560 = distinct !DILexicalBlock(scope: !528, file: !3, line: 828, column: 9)
!561 = !DILocation(line: 828, column: 9, scope: !528)
!562 = !DILocation(line: 834, column: 14, scope: !563)
!563 = distinct !DILexicalBlock(scope: !528, file: !3, line: 834, column: 9)
!564 = !DILocation(line: 834, column: 9, scope: !528)
!565 = !DILocation(line: 0, scope: !338, inlinedAt: !566)
!566 = distinct !DILocation(line: 837, column: 17, scope: !567)
!567 = distinct !DILexicalBlock(scope: !563, file: !3, line: 836, column: 12)
!568 = !DILocation(line: 199, column: 23, scope: !338, inlinedAt: !566)
!569 = !DILocation(line: 199, column: 14, scope: !338, inlinedAt: !566)
!570 = !DILocalVariable(name: "asize", arg: 1, scope: !571, file: !3, line: 665, type: !44)
!571 = distinct !DISubprogram(name: "find_fit", scope: !3, file: !3, line: 665, type: !327, scopeLine: 665, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !572)
!572 = !{!570, !573, !574, !575, !576, !577, !579}
!573 = !DILocalVariable(name: "block", scope: !571, file: !3, line: 666, type: !12)
!574 = !DILocalVariable(name: "best_fit", scope: !571, file: !3, line: 667, type: !12)
!575 = !DILocalVariable(name: "min_diff", scope: !571, file: !3, line: 668, type: !44)
!576 = !DILocalVariable(name: "index", scope: !571, file: !3, line: 673, type: !84)
!577 = !DILocalVariable(name: "i", scope: !578, file: !3, line: 675, type: !84)
!578 = distinct !DILexicalBlock(scope: !571, file: !3, line: 675, column: 5)
!579 = !DILocalVariable(name: "current_diff", scope: !580, file: !3, line: 679, type: !44)
!580 = distinct !DILexicalBlock(scope: !581, file: !3, line: 678, column: 43)
!581 = distinct !DILexicalBlock(scope: !582, file: !3, line: 678, column: 17)
!582 = distinct !DILexicalBlock(scope: !583, file: !3, line: 677, column: 31)
!583 = distinct !DILexicalBlock(scope: !584, file: !3, line: 675, column: 49)
!584 = distinct !DILexicalBlock(scope: !578, file: !3, line: 675, column: 5)
!585 = !DILocation(line: 0, scope: !571, inlinedAt: !586)
!586 = distinct !DILocation(line: 840, column: 13, scope: !528)
!587 = !DILocation(line: 669, column: 15, scope: !588, inlinedAt: !586)
!588 = distinct !DILexicalBlock(scope: !571, file: !3, line: 669, column: 9)
!589 = !DILocation(line: 669, column: 9, scope: !571, inlinedAt: !586)
!590 = !DILocation(line: 0, scope: !222, inlinedAt: !591)
!591 = distinct !DILocation(line: 673, column: 17, scope: !571, inlinedAt: !586)
!592 = !DILocation(line: 470, column: 19, scope: !229, inlinedAt: !591)
!593 = !DILocation(line: 470, column: 9, scope: !222, inlinedAt: !591)
!594 = !DILocation(line: 471, column: 19, scope: !232, inlinedAt: !591)
!595 = !DILocation(line: 471, column: 9, scope: !222, inlinedAt: !591)
!596 = !DILocation(line: 472, column: 19, scope: !235, inlinedAt: !591)
!597 = !DILocation(line: 472, column: 9, scope: !222, inlinedAt: !591)
!598 = !DILocation(line: 473, column: 19, scope: !238, inlinedAt: !591)
!599 = !DILocation(line: 473, column: 9, scope: !222, inlinedAt: !591)
!600 = !DILocation(line: 474, column: 19, scope: !241, inlinedAt: !591)
!601 = !DILocation(line: 474, column: 9, scope: !222, inlinedAt: !591)
!602 = !DILocation(line: 475, column: 19, scope: !244, inlinedAt: !591)
!603 = !DILocation(line: 475, column: 9, scope: !222, inlinedAt: !591)
!604 = !DILocation(line: 476, column: 19, scope: !247, inlinedAt: !591)
!605 = !DILocation(line: 476, column: 9, scope: !222, inlinedAt: !591)
!606 = !DILocation(line: 477, column: 19, scope: !250, inlinedAt: !591)
!607 = !DILocation(line: 477, column: 9, scope: !222, inlinedAt: !591)
!608 = !DILocation(line: 478, column: 19, scope: !253, inlinedAt: !591)
!609 = !DILocation(line: 478, column: 9, scope: !222, inlinedAt: !591)
!610 = !DILocation(line: 479, column: 19, scope: !256, inlinedAt: !591)
!611 = !DILocation(line: 479, column: 9, scope: !222, inlinedAt: !591)
!612 = !DILocation(line: 480, column: 19, scope: !259, inlinedAt: !591)
!613 = !DILocation(line: 480, column: 9, scope: !222, inlinedAt: !591)
!614 = !DILocation(line: 481, column: 19, scope: !262, inlinedAt: !591)
!615 = !DILocation(line: 481, column: 9, scope: !222, inlinedAt: !591)
!616 = !DILocation(line: 482, column: 19, scope: !265, inlinedAt: !591)
!617 = !DILocation(line: 0, scope: !578, inlinedAt: !586)
!618 = !DILocation(line: 675, column: 5, scope: !578, inlinedAt: !586)
!619 = !DILocation(line: 676, column: 17, scope: !583, inlinedAt: !586)
!620 = !DILocation(line: 0, scope: !583, inlinedAt: !586)
!621 = !DILocation(line: 677, column: 22, scope: !583, inlinedAt: !586)
!622 = !DILocation(line: 677, column: 9, scope: !583, inlinedAt: !586)
!623 = !DILocation(line: 678, column: 17, scope: !581, inlinedAt: !586)
!624 = !DILocation(line: 0, scope: !114, inlinedAt: !625)
!625 = distinct !DILocation(line: 678, column: 17, scope: !581, inlinedAt: !586)
!626 = !DILocation(line: 0, scope: !121, inlinedAt: !627)
!627 = distinct !DILocation(line: 247, column: 12, scope: !114, inlinedAt: !625)
!628 = !DILocation(line: 238, column: 18, scope: !121, inlinedAt: !627)
!629 = !DILocation(line: 678, column: 33, scope: !581, inlinedAt: !586)
!630 = !DILocation(line: 678, column: 17, scope: !582, inlinedAt: !586)
!631 = !DILocation(line: 0, scope: !114, inlinedAt: !632)
!632 = distinct !DILocation(line: 679, column: 39, scope: !580, inlinedAt: !586)
!633 = !DILocation(line: 0, scope: !121, inlinedAt: !634)
!634 = distinct !DILocation(line: 247, column: 12, scope: !114, inlinedAt: !632)
!635 = !DILocation(line: 679, column: 55, scope: !580, inlinedAt: !586)
!636 = !DILocation(line: 0, scope: !580, inlinedAt: !586)
!637 = !DILocation(line: 680, column: 34, scope: !638, inlinedAt: !586)
!638 = distinct !DILexicalBlock(scope: !580, file: !3, line: 680, column: 21)
!639 = !DILocation(line: 680, column: 21, scope: !580, inlinedAt: !586)
!640 = !DILocation(line: 683, column: 34, scope: !641, inlinedAt: !586)
!641 = distinct !DILexicalBlock(scope: !580, file: !3, line: 683, column: 21)
!642 = !DILocation(line: 683, column: 21, scope: !580, inlinedAt: !586)
!643 = !DILocation(line: 667, column: 14, scope: !571, inlinedAt: !586)
!644 = !DILocation(line: 668, column: 12, scope: !571, inlinedAt: !586)
!645 = !DILocation(line: 696, column: 42, scope: !582, inlinedAt: !586)
!646 = distinct !{!646, !622, !647, !175}
!647 = !DILocation(line: 697, column: 9, scope: !583, inlinedAt: !586)
!648 = !DILocation(line: 692, column: 30, scope: !649, inlinedAt: !586)
!649 = distinct !DILexicalBlock(scope: !580, file: !3, line: 692, column: 21)
!650 = distinct !{!650, !622, !647, !175}
!651 = !DILocation(line: 675, column: 45, scope: !584, inlinedAt: !586)
!652 = !DILocation(line: 675, column: 27, scope: !584, inlinedAt: !586)
!653 = distinct !{!653, !618, !654, !175}
!654 = !DILocation(line: 698, column: 5, scope: !578, inlinedAt: !586)
!655 = !DILocation(line: 843, column: 15, scope: !656)
!656 = distinct !DILexicalBlock(scope: !528, file: !3, line: 843, column: 9)
!657 = !DILocation(line: 843, column: 9, scope: !528)
!658 = !DILocalVariable(name: "x", arg: 1, scope: !659, file: !3, line: 188, type: !44)
!659 = distinct !DISubprogram(name: "max", scope: !3, file: !3, line: 188, type: !339, scopeLine: 188, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !660)
!660 = !{!658, !661}
!661 = !DILocalVariable(name: "y", arg: 2, scope: !659, file: !3, line: 188, type: !44)
!662 = !DILocation(line: 0, scope: !659, inlinedAt: !663)
!663 = distinct !DILocation(line: 845, column: 22, scope: !664)
!664 = distinct !DILexicalBlock(scope: !656, file: !3, line: 843, column: 24)
!665 = !DILocation(line: 189, column: 15, scope: !659, inlinedAt: !663)
!666 = !DILocation(line: 189, column: 12, scope: !659, inlinedAt: !663)
!667 = !DILocation(line: 846, column: 17, scope: !664)
!668 = !DILocation(line: 848, column: 19, scope: !669)
!669 = distinct !DILexicalBlock(scope: !664, file: !3, line: 848, column: 13)
!670 = !DILocation(line: 848, column: 13, scope: !664)
!671 = !DILocation(line: 855, column: 25, scope: !528)
!672 = !DILocation(line: 0, scope: !114, inlinedAt: !673)
!673 = distinct !DILocation(line: 855, column: 25, scope: !528)
!674 = !DILocation(line: 0, scope: !121, inlinedAt: !675)
!675 = distinct !DILocation(line: 247, column: 12, scope: !114, inlinedAt: !673)
!676 = !DILocation(line: 238, column: 18, scope: !121, inlinedAt: !675)
!677 = !DILocalVariable(name: "block", arg: 1, scope: !678, file: !3, line: 510, type: !12)
!678 = distinct !DISubprogram(name: "remove_from_free_list", scope: !3, file: !3, line: 510, type: !453, scopeLine: 510, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !679)
!679 = !{!677, !680, !681, !684, !685}
!680 = !DILocalVariable(name: "blockSize", scope: !678, file: !3, line: 513, type: !44)
!681 = !DILocalVariable(name: "current", scope: !682, file: !3, line: 515, type: !12)
!682 = distinct !DILexicalBlock(scope: !683, file: !3, line: 514, column: 39)
!683 = distinct !DILexicalBlock(scope: !678, file: !3, line: 514, column: 9)
!684 = !DILocalVariable(name: "prev", scope: !682, file: !3, line: 516, type: !12)
!685 = !DILocalVariable(name: "index", scope: !686, file: !3, line: 528, type: !84)
!686 = distinct !DILexicalBlock(scope: !683, file: !3, line: 527, column: 12)
!687 = !DILocation(line: 0, scope: !678, inlinedAt: !688)
!688 = distinct !DILocation(line: 856, column: 5, scope: !528)
!689 = !DILocation(line: 0, scope: !114, inlinedAt: !690)
!690 = distinct !DILocation(line: 513, column: 24, scope: !678, inlinedAt: !688)
!691 = !DILocation(line: 0, scope: !121, inlinedAt: !692)
!692 = distinct !DILocation(line: 247, column: 12, scope: !114, inlinedAt: !690)
!693 = !DILocation(line: 514, column: 19, scope: !683, inlinedAt: !688)
!694 = !DILocation(line: 514, column: 9, scope: !678, inlinedAt: !688)
!695 = !DILocation(line: 0, scope: !682, inlinedAt: !688)
!696 = !DILocation(line: 517, column: 24, scope: !682, inlinedAt: !688)
!697 = !DILocation(line: 517, column: 32, scope: !682, inlinedAt: !688)
!698 = !DILocation(line: 519, column: 50, scope: !699, inlinedAt: !688)
!699 = distinct !DILexicalBlock(scope: !682, file: !3, line: 517, column: 53)
!700 = !DILocation(line: 517, column: 9, scope: !682, inlinedAt: !688)
!701 = distinct !{!701, !700, !702, !175}
!702 = !DILocation(line: 520, column: 9, scope: !682, inlinedAt: !688)
!703 = !DILocation(line: 521, column: 18, scope: !704, inlinedAt: !688)
!704 = distinct !DILexicalBlock(scope: !682, file: !3, line: 521, column: 13)
!705 = !DILocation(line: 0, scope: !704, inlinedAt: !688)
!706 = !DILocation(line: 521, column: 13, scope: !682, inlinedAt: !688)
!707 = !DILocation(line: 526, column: 44, scope: !682, inlinedAt: !688)
!708 = !DILocation(line: 527, column: 5, scope: !682, inlinedAt: !688)
!709 = !DILocation(line: 0, scope: !222, inlinedAt: !710)
!710 = distinct !DILocation(line: 528, column: 21, scope: !686, inlinedAt: !688)
!711 = !DILocation(line: 470, column: 19, scope: !229, inlinedAt: !710)
!712 = !DILocation(line: 470, column: 9, scope: !222, inlinedAt: !710)
!713 = !DILocation(line: 471, column: 19, scope: !232, inlinedAt: !710)
!714 = !DILocation(line: 471, column: 9, scope: !222, inlinedAt: !710)
!715 = !DILocation(line: 472, column: 19, scope: !235, inlinedAt: !710)
!716 = !DILocation(line: 472, column: 9, scope: !222, inlinedAt: !710)
!717 = !DILocation(line: 473, column: 19, scope: !238, inlinedAt: !710)
!718 = !DILocation(line: 473, column: 9, scope: !222, inlinedAt: !710)
!719 = !DILocation(line: 474, column: 19, scope: !241, inlinedAt: !710)
!720 = !DILocation(line: 474, column: 9, scope: !222, inlinedAt: !710)
!721 = !DILocation(line: 475, column: 19, scope: !244, inlinedAt: !710)
!722 = !DILocation(line: 475, column: 9, scope: !222, inlinedAt: !710)
!723 = !DILocation(line: 476, column: 19, scope: !247, inlinedAt: !710)
!724 = !DILocation(line: 476, column: 9, scope: !222, inlinedAt: !710)
!725 = !DILocation(line: 477, column: 19, scope: !250, inlinedAt: !710)
!726 = !DILocation(line: 477, column: 9, scope: !222, inlinedAt: !710)
!727 = !DILocation(line: 478, column: 19, scope: !253, inlinedAt: !710)
!728 = !DILocation(line: 478, column: 9, scope: !222, inlinedAt: !710)
!729 = !DILocation(line: 479, column: 19, scope: !256, inlinedAt: !710)
!730 = !DILocation(line: 479, column: 9, scope: !222, inlinedAt: !710)
!731 = !DILocation(line: 480, column: 19, scope: !259, inlinedAt: !710)
!732 = !DILocation(line: 480, column: 9, scope: !222, inlinedAt: !710)
!733 = !DILocation(line: 481, column: 19, scope: !262, inlinedAt: !710)
!734 = !DILocation(line: 481, column: 9, scope: !222, inlinedAt: !710)
!735 = !DILocation(line: 482, column: 19, scope: !265, inlinedAt: !710)
!736 = !DILocation(line: 0, scope: !686, inlinedAt: !688)
!737 = !DILocation(line: 529, column: 20, scope: !738, inlinedAt: !688)
!738 = distinct !DILexicalBlock(scope: !686, file: !3, line: 529, column: 13)
!739 = !DILocation(line: 529, column: 34, scope: !738, inlinedAt: !688)
!740 = !DILocation(line: 529, column: 44, scope: !738, inlinedAt: !688)
!741 = !DILocation(line: 0, scope: !738, inlinedAt: !688)
!742 = !DILocation(line: 529, column: 13, scope: !686, inlinedAt: !688)
!743 = !DILocation(line: 534, column: 34, scope: !744, inlinedAt: !688)
!744 = distinct !DILexicalBlock(scope: !686, file: !3, line: 534, column: 13)
!745 = !DILocation(line: 534, column: 44, scope: !744, inlinedAt: !688)
!746 = !DILocation(line: 534, column: 13, scope: !686, inlinedAt: !688)
!747 = !DILocation(line: 536, column: 38, scope: !744, inlinedAt: !688)
!748 = !DILocation(line: 535, column: 59, scope: !744, inlinedAt: !688)
!749 = !DILocation(line: 535, column: 69, scope: !744, inlinedAt: !688)
!750 = !DILocation(line: 535, column: 13, scope: !744, inlinedAt: !688)
!751 = !DILocation(line: 538, column: 40, scope: !686, inlinedAt: !688)
!752 = !DILocation(line: 857, column: 66, scope: !528)
!753 = !DILocation(line: 0, scope: !362, inlinedAt: !754)
!754 = distinct !DILocation(line: 857, column: 42, scope: !528)
!755 = !DILocation(line: 318, column: 24, scope: !362, inlinedAt: !754)
!756 = !DILocation(line: 0, scope: !368, inlinedAt: !757)
!757 = distinct !DILocation(line: 858, column: 17, scope: !528)
!758 = !DILocation(line: 329, column: 24, scope: !368, inlinedAt: !757)
!759 = !DILocation(line: 0, scope: !374, inlinedAt: !760)
!760 = distinct !DILocation(line: 857, column: 5, scope: !528)
!761 = !DILocation(line: 0, scope: !393, inlinedAt: !762)
!762 = distinct !DILocation(line: 400, column: 21, scope: !374, inlinedAt: !760)
!763 = !DILocation(line: 221, column: 9, scope: !393, inlinedAt: !762)
!764 = !DILocation(line: 223, column: 9, scope: !393, inlinedAt: !762)
!765 = !DILocation(line: 400, column: 19, scope: !374, inlinedAt: !760)
!766 = !DILocation(line: 381, column: 24, scope: !160, inlinedAt: !767)
!767 = distinct !DILocation(line: 405, column: 26, scope: !374, inlinedAt: !760)
!768 = !DILocation(line: 0, scope: !160, inlinedAt: !767)
!769 = !DILocation(line: 0, scope: !114, inlinedAt: !770)
!770 = distinct !DILocation(line: 381, column: 40, scope: !160, inlinedAt: !767)
!771 = !DILocation(line: 0, scope: !121, inlinedAt: !772)
!772 = distinct !DILocation(line: 247, column: 12, scope: !114, inlinedAt: !770)
!773 = !DILocation(line: 381, column: 38, scope: !160, inlinedAt: !767)
!774 = !DILocation(line: 406, column: 34, scope: !374, inlinedAt: !760)
!775 = !DILocation(line: 0, scope: !121, inlinedAt: !776)
!776 = distinct !DILocation(line: 408, column: 24, scope: !374, inlinedAt: !760)
!777 = !DILocation(line: 0, scope: !393, inlinedAt: !778)
!778 = distinct !DILocation(line: 410, column: 25, scope: !374, inlinedAt: !760)
!779 = !DILocation(line: 218, column: 9, scope: !393, inlinedAt: !778)
!780 = !DILocation(line: 223, column: 9, scope: !393, inlinedAt: !778)
!781 = !DILocation(line: 410, column: 23, scope: !374, inlinedAt: !760)
!782 = !DILocalVariable(name: "block", arg: 1, scope: !783, file: !3, line: 637, type: !12)
!783 = distinct !DISubprogram(name: "split_block", scope: !3, file: !3, line: 637, type: !784, scopeLine: 637, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !786)
!784 = !DISubroutineType(types: !785)
!785 = !{null, !12, !44}
!786 = !{!782, !787, !788, !789, !790, !791, !792, !795}
!787 = !DILocalVariable(name: "asize", arg: 2, scope: !783, file: !3, line: 637, type: !44)
!788 = !DILocalVariable(name: "block_size", scope: !783, file: !3, line: 639, type: !44)
!789 = !DILocalVariable(name: "remainder_size", scope: !783, file: !3, line: 640, type: !44)
!790 = !DILocalVariable(name: "prevAlloc", scope: !783, file: !3, line: 642, type: !41)
!791 = !DILocalVariable(name: "prevMini", scope: !783, file: !3, line: 643, type: !41)
!792 = !DILocalVariable(name: "block_next", scope: !793, file: !3, line: 646, type: !12)
!793 = distinct !DILexicalBlock(scope: !794, file: !3, line: 644, column: 44)
!794 = distinct !DILexicalBlock(scope: !783, file: !3, line: 644, column: 9)
!795 = !DILocalVariable(name: "writeCheeck", scope: !793, file: !3, line: 648, type: !41)
!796 = !DILocation(line: 0, scope: !783, inlinedAt: !797)
!797 = distinct !DILocation(line: 861, column: 5, scope: !528)
!798 = !DILocation(line: 639, column: 25, scope: !783, inlinedAt: !797)
!799 = !DILocation(line: 0, scope: !114, inlinedAt: !800)
!800 = distinct !DILocation(line: 639, column: 25, scope: !783, inlinedAt: !797)
!801 = !DILocation(line: 0, scope: !121, inlinedAt: !802)
!802 = distinct !DILocation(line: 247, column: 12, scope: !114, inlinedAt: !800)
!803 = !DILocation(line: 238, column: 18, scope: !121, inlinedAt: !802)
!804 = !DILocation(line: 640, column: 40, scope: !783, inlinedAt: !797)
!805 = !DILocation(line: 644, column: 24, scope: !794, inlinedAt: !797)
!806 = !DILocation(line: 644, column: 9, scope: !783, inlinedAt: !797)
!807 = !DILocation(line: 0, scope: !374, inlinedAt: !808)
!808 = distinct !DILocation(line: 647, column: 9, scope: !793, inlinedAt: !797)
!809 = !DILocation(line: 0, scope: !393, inlinedAt: !810)
!810 = distinct !DILocation(line: 400, column: 21, scope: !374, inlinedAt: !808)
!811 = !DILocation(line: 223, column: 9, scope: !393, inlinedAt: !810)
!812 = !DILocation(line: 400, column: 19, scope: !374, inlinedAt: !808)
!813 = !DILocation(line: 0, scope: !160, inlinedAt: !814)
!814 = distinct !DILocation(line: 405, column: 26, scope: !374, inlinedAt: !808)
!815 = !DILocation(line: 0, scope: !114, inlinedAt: !816)
!816 = distinct !DILocation(line: 381, column: 40, scope: !160, inlinedAt: !814)
!817 = !DILocation(line: 0, scope: !121, inlinedAt: !818)
!818 = distinct !DILocation(line: 247, column: 12, scope: !114, inlinedAt: !816)
!819 = !DILocation(line: 238, column: 18, scope: !121, inlinedAt: !818)
!820 = !DILocation(line: 381, column: 38, scope: !160, inlinedAt: !814)
!821 = !DILocation(line: 406, column: 34, scope: !374, inlinedAt: !808)
!822 = !DILocation(line: 0, scope: !121, inlinedAt: !823)
!823 = distinct !DILocation(line: 408, column: 24, scope: !374, inlinedAt: !808)
!824 = !DILocation(line: 0, scope: !393, inlinedAt: !825)
!825 = distinct !DILocation(line: 410, column: 25, scope: !374, inlinedAt: !808)
!826 = !DILocation(line: 218, column: 9, scope: !393, inlinedAt: !825)
!827 = !DILocation(line: 223, column: 9, scope: !393, inlinedAt: !825)
!828 = !DILocation(line: 410, column: 23, scope: !374, inlinedAt: !808)
!829 = !DILocation(line: 0, scope: !793, inlinedAt: !797)
!830 = !DILocation(line: 0, scope: !160, inlinedAt: !831)
!831 = distinct !DILocation(line: 649, column: 22, scope: !793, inlinedAt: !797)
!832 = !DILocation(line: 381, column: 40, scope: !160, inlinedAt: !831)
!833 = !DILocation(line: 0, scope: !114, inlinedAt: !834)
!834 = distinct !DILocation(line: 381, column: 40, scope: !160, inlinedAt: !831)
!835 = !DILocation(line: 0, scope: !121, inlinedAt: !836)
!836 = distinct !DILocation(line: 247, column: 12, scope: !114, inlinedAt: !834)
!837 = !DILocation(line: 238, column: 18, scope: !121, inlinedAt: !836)
!838 = !DILocation(line: 381, column: 38, scope: !160, inlinedAt: !831)
!839 = !DILocation(line: 0, scope: !374, inlinedAt: !840)
!840 = distinct !DILocation(line: 650, column: 9, scope: !793, inlinedAt: !797)
!841 = !DILocation(line: 0, scope: !393, inlinedAt: !842)
!842 = distinct !DILocation(line: 400, column: 21, scope: !374, inlinedAt: !840)
!843 = !DILocation(line: 223, column: 9, scope: !393, inlinedAt: !842)
!844 = !DILocation(line: 400, column: 12, scope: !374, inlinedAt: !840)
!845 = !DILocation(line: 400, column: 19, scope: !374, inlinedAt: !840)
!846 = !DILocation(line: 401, column: 16, scope: !384, inlinedAt: !840)
!847 = !DILocation(line: 0, scope: !408, inlinedAt: !848)
!848 = distinct !DILocation(line: 402, column: 26, scope: !383, inlinedAt: !840)
!849 = !DILocation(line: 0, scope: !114, inlinedAt: !850)
!850 = distinct !DILocation(line: 282, column: 39, scope: !408, inlinedAt: !848)
!851 = !DILocation(line: 0, scope: !121, inlinedAt: !852)
!852 = distinct !DILocation(line: 247, column: 12, scope: !114, inlinedAt: !850)
!853 = !DILocation(line: 238, column: 18, scope: !121, inlinedAt: !852)
!854 = !DILocation(line: 282, column: 37, scope: !408, inlinedAt: !848)
!855 = !DILocation(line: 282, column: 55, scope: !408, inlinedAt: !848)
!856 = !DILocation(line: 282, column: 12, scope: !408, inlinedAt: !848)
!857 = !DILocation(line: 0, scope: !383, inlinedAt: !840)
!858 = !DILocation(line: 403, column: 17, scope: !383, inlinedAt: !840)
!859 = !DILocation(line: 381, column: 40, scope: !160, inlinedAt: !860)
!860 = distinct !DILocation(line: 405, column: 26, scope: !374, inlinedAt: !840)
!861 = !DILocation(line: 404, column: 5, scope: !383, inlinedAt: !840)
!862 = !DILocation(line: 0, scope: !160, inlinedAt: !860)
!863 = !DILocation(line: 0, scope: !114, inlinedAt: !864)
!864 = distinct !DILocation(line: 381, column: 40, scope: !160, inlinedAt: !860)
!865 = !DILocation(line: 0, scope: !121, inlinedAt: !866)
!866 = distinct !DILocation(line: 247, column: 12, scope: !114, inlinedAt: !864)
!867 = !DILocation(line: 238, column: 18, scope: !121, inlinedAt: !866)
!868 = !DILocation(line: 381, column: 38, scope: !160, inlinedAt: !860)
!869 = !DILocation(line: 406, column: 34, scope: !374, inlinedAt: !840)
!870 = !DILocation(line: 0, scope: !121, inlinedAt: !871)
!871 = distinct !DILocation(line: 408, column: 24, scope: !374, inlinedAt: !840)
!872 = !DILocation(line: 0, scope: !393, inlinedAt: !873)
!873 = distinct !DILocation(line: 410, column: 25, scope: !374, inlinedAt: !840)
!874 = !DILocation(line: 218, column: 9, scope: !393, inlinedAt: !873)
!875 = !DILocation(line: 223, column: 9, scope: !393, inlinedAt: !873)
!876 = !DILocation(line: 410, column: 23, scope: !374, inlinedAt: !840)
!877 = !DILocation(line: 0, scope: !462, inlinedAt: !878)
!878 = distinct !DILocation(line: 651, column: 9, scope: !793, inlinedAt: !797)
!879 = !DILocation(line: 493, column: 9, scope: !466, inlinedAt: !878)
!880 = !DILocation(line: 0, scope: !114, inlinedAt: !881)
!881 = distinct !DILocation(line: 493, column: 9, scope: !466, inlinedAt: !878)
!882 = !DILocation(line: 0, scope: !121, inlinedAt: !883)
!883 = distinct !DILocation(line: 247, column: 12, scope: !114, inlinedAt: !881)
!884 = !DILocation(line: 238, column: 18, scope: !121, inlinedAt: !883)
!885 = !DILocation(line: 493, column: 25, scope: !466, inlinedAt: !878)
!886 = !DILocation(line: 493, column: 9, scope: !462, inlinedAt: !878)
!887 = !DILocation(line: 494, column: 46, scope: !479, inlinedAt: !878)
!888 = !DILocation(line: 494, column: 34, scope: !479, inlinedAt: !878)
!889 = !DILocation(line: 494, column: 44, scope: !479, inlinedAt: !878)
!890 = !DILocation(line: 496, column: 5, scope: !479, inlinedAt: !878)
!891 = !DILocation(line: 0, scope: !114, inlinedAt: !892)
!892 = distinct !DILocation(line: 497, column: 29, scope: !465, inlinedAt: !878)
!893 = !DILocation(line: 0, scope: !121, inlinedAt: !894)
!894 = distinct !DILocation(line: 247, column: 12, scope: !114, inlinedAt: !892)
!895 = !DILocation(line: 0, scope: !222, inlinedAt: !896)
!896 = distinct !DILocation(line: 497, column: 17, scope: !465, inlinedAt: !878)
!897 = !DILocation(line: 470, column: 19, scope: !229, inlinedAt: !896)
!898 = !DILocation(line: 470, column: 9, scope: !222, inlinedAt: !896)
!899 = !DILocation(line: 471, column: 19, scope: !232, inlinedAt: !896)
!900 = !DILocation(line: 471, column: 9, scope: !222, inlinedAt: !896)
!901 = !DILocation(line: 472, column: 19, scope: !235, inlinedAt: !896)
!902 = !DILocation(line: 472, column: 9, scope: !222, inlinedAt: !896)
!903 = !DILocation(line: 473, column: 19, scope: !238, inlinedAt: !896)
!904 = !DILocation(line: 473, column: 9, scope: !222, inlinedAt: !896)
!905 = !DILocation(line: 474, column: 19, scope: !241, inlinedAt: !896)
!906 = !DILocation(line: 474, column: 9, scope: !222, inlinedAt: !896)
!907 = !DILocation(line: 475, column: 19, scope: !244, inlinedAt: !896)
!908 = !DILocation(line: 475, column: 9, scope: !222, inlinedAt: !896)
!909 = !DILocation(line: 476, column: 19, scope: !247, inlinedAt: !896)
!910 = !DILocation(line: 476, column: 9, scope: !222, inlinedAt: !896)
!911 = !DILocation(line: 477, column: 19, scope: !250, inlinedAt: !896)
!912 = !DILocation(line: 477, column: 9, scope: !222, inlinedAt: !896)
!913 = !DILocation(line: 478, column: 19, scope: !253, inlinedAt: !896)
!914 = !DILocation(line: 478, column: 9, scope: !222, inlinedAt: !896)
!915 = !DILocation(line: 479, column: 19, scope: !256, inlinedAt: !896)
!916 = !DILocation(line: 479, column: 9, scope: !222, inlinedAt: !896)
!917 = !DILocation(line: 480, column: 19, scope: !259, inlinedAt: !896)
!918 = !DILocation(line: 480, column: 9, scope: !222, inlinedAt: !896)
!919 = !DILocation(line: 481, column: 19, scope: !262, inlinedAt: !896)
!920 = !DILocation(line: 481, column: 9, scope: !222, inlinedAt: !896)
!921 = !DILocation(line: 482, column: 19, scope: !265, inlinedAt: !896)
!922 = !DILocation(line: 0, scope: !465, inlinedAt: !878)
!923 = !DILocation(line: 498, column: 25, scope: !465, inlinedAt: !878)
!924 = !DILocation(line: 499, column: 30, scope: !465, inlinedAt: !878)
!925 = !DILocation(line: 499, column: 40, scope: !465, inlinedAt: !878)
!926 = !DILocation(line: 500, column: 30, scope: !465, inlinedAt: !878)
!927 = !DILocation(line: 500, column: 40, scope: !465, inlinedAt: !878)
!928 = !DILocation(line: 501, column: 18, scope: !521, inlinedAt: !878)
!929 = !DILocation(line: 501, column: 13, scope: !465, inlinedAt: !878)
!930 = !DILocation(line: 501, column: 47, scope: !521, inlinedAt: !878)
!931 = !DILocation(line: 501, column: 57, scope: !521, inlinedAt: !878)
!932 = !DILocation(line: 501, column: 27, scope: !521, inlinedAt: !878)
!933 = !DILocation(line: 0, scope: !466, inlinedAt: !878)
!934 = !DILocation(line: 652, column: 5, scope: !793, inlinedAt: !797)
!935 = !DILocation(line: 0, scope: !374, inlinedAt: !936)
!936 = distinct !DILocation(line: 653, column: 9, scope: !937, inlinedAt: !797)
!937 = distinct !DILexicalBlock(scope: !794, file: !3, line: 652, column: 12)
!938 = !DILocation(line: 0, scope: !393, inlinedAt: !939)
!939 = distinct !DILocation(line: 400, column: 21, scope: !374, inlinedAt: !936)
!940 = !DILocation(line: 223, column: 9, scope: !393, inlinedAt: !939)
!941 = !DILocation(line: 400, column: 19, scope: !374, inlinedAt: !936)
!942 = !DILocation(line: 0, scope: !160, inlinedAt: !943)
!943 = distinct !DILocation(line: 405, column: 26, scope: !374, inlinedAt: !936)
!944 = !DILocation(line: 0, scope: !114, inlinedAt: !945)
!945 = distinct !DILocation(line: 381, column: 40, scope: !160, inlinedAt: !943)
!946 = !DILocation(line: 0, scope: !121, inlinedAt: !947)
!947 = distinct !DILocation(line: 247, column: 12, scope: !114, inlinedAt: !945)
!948 = !DILocation(line: 381, column: 38, scope: !160, inlinedAt: !943)
!949 = !DILocation(line: 406, column: 34, scope: !374, inlinedAt: !936)
!950 = !DILocation(line: 0, scope: !121, inlinedAt: !951)
!951 = distinct !DILocation(line: 408, column: 24, scope: !374, inlinedAt: !936)
!952 = !DILocation(line: 409, column: 25, scope: !374, inlinedAt: !936)
!953 = !DILocation(line: 0, scope: !393, inlinedAt: !954)
!954 = distinct !DILocation(line: 410, column: 25, scope: !374, inlinedAt: !936)
!955 = !DILocation(line: 218, column: 9, scope: !393, inlinedAt: !954)
!956 = !DILocation(line: 223, column: 9, scope: !393, inlinedAt: !954)
!957 = !DILocation(line: 410, column: 23, scope: !374, inlinedAt: !936)
!958 = !DILocalVariable(name: "block", arg: 1, scope: !959, file: !3, line: 267, type: !12)
!959 = distinct !DISubprogram(name: "header_to_payload", scope: !3, file: !3, line: 267, type: !960, scopeLine: 267, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !962)
!960 = !DISubroutineType(types: !961)
!961 = !{!40, !12}
!962 = !{!958}
!963 = !DILocation(line: 0, scope: !959, inlinedAt: !964)
!964 = distinct !DILocation(line: 863, column: 10, scope: !528)
!965 = !DILocation(line: 269, column: 28, scope: !959, inlinedAt: !964)
!966 = !DILocation(line: 269, column: 20, scope: !959, inlinedAt: !964)
!967 = !DILocation(line: 867, column: 1, scope: !528)
!968 = distinct !DISubprogram(name: "mm_free", scope: !3, file: !3, line: 875, type: !969, scopeLine: 875, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !971)
!969 = !DISubroutineType(types: !970)
!970 = !{null, !40}
!971 = !{!972, !973, !974}
!972 = !DILocalVariable(name: "bp", arg: 1, scope: !968, file: !3, line: 875, type: !40)
!973 = !DILocalVariable(name: "block", scope: !968, file: !3, line: 882, type: !12)
!974 = !DILocalVariable(name: "new_block", scope: !968, file: !3, line: 887, type: !12)
!975 = !DILocation(line: 0, scope: !968)
!976 = !DILocation(line: 878, column: 12, scope: !977)
!977 = distinct !DILexicalBlock(scope: !968, file: !3, line: 878, column: 9)
!978 = !DILocation(line: 878, column: 9, scope: !968)
!979 = !DILocation(line: 0, scope: !352, inlinedAt: !980)
!980 = distinct !DILocation(line: 882, column: 22, scope: !968)
!981 = !DILocation(line: 257, column: 35, scope: !352, inlinedAt: !980)
!982 = !DILocation(line: 257, column: 12, scope: !352, inlinedAt: !980)
!983 = !DILocation(line: 887, column: 26, scope: !968)
!984 = !DILocation(line: 0, scope: !462, inlinedAt: !985)
!985 = distinct !DILocation(line: 888, column: 5, scope: !968)
!986 = !DILocation(line: 493, column: 9, scope: !466, inlinedAt: !985)
!987 = !DILocation(line: 0, scope: !114, inlinedAt: !988)
!988 = distinct !DILocation(line: 493, column: 9, scope: !466, inlinedAt: !985)
!989 = !DILocation(line: 0, scope: !121, inlinedAt: !990)
!990 = distinct !DILocation(line: 247, column: 12, scope: !114, inlinedAt: !988)
!991 = !DILocation(line: 238, column: 18, scope: !121, inlinedAt: !990)
!992 = !DILocation(line: 493, column: 25, scope: !466, inlinedAt: !985)
!993 = !DILocation(line: 493, column: 9, scope: !462, inlinedAt: !985)
!994 = !DILocation(line: 494, column: 46, scope: !479, inlinedAt: !985)
!995 = !DILocation(line: 494, column: 34, scope: !479, inlinedAt: !985)
!996 = !DILocation(line: 494, column: 44, scope: !479, inlinedAt: !985)
!997 = !DILocation(line: 496, column: 5, scope: !479, inlinedAt: !985)
!998 = !DILocation(line: 0, scope: !114, inlinedAt: !999)
!999 = distinct !DILocation(line: 497, column: 29, scope: !465, inlinedAt: !985)
!1000 = !DILocation(line: 0, scope: !121, inlinedAt: !1001)
!1001 = distinct !DILocation(line: 247, column: 12, scope: !114, inlinedAt: !999)
!1002 = !DILocation(line: 0, scope: !222, inlinedAt: !1003)
!1003 = distinct !DILocation(line: 497, column: 17, scope: !465, inlinedAt: !985)
!1004 = !DILocation(line: 470, column: 19, scope: !229, inlinedAt: !1003)
!1005 = !DILocation(line: 470, column: 9, scope: !222, inlinedAt: !1003)
!1006 = !DILocation(line: 471, column: 19, scope: !232, inlinedAt: !1003)
!1007 = !DILocation(line: 471, column: 9, scope: !222, inlinedAt: !1003)
!1008 = !DILocation(line: 472, column: 19, scope: !235, inlinedAt: !1003)
!1009 = !DILocation(line: 472, column: 9, scope: !222, inlinedAt: !1003)
!1010 = !DILocation(line: 473, column: 19, scope: !238, inlinedAt: !1003)
!1011 = !DILocation(line: 473, column: 9, scope: !222, inlinedAt: !1003)
!1012 = !DILocation(line: 474, column: 19, scope: !241, inlinedAt: !1003)
!1013 = !DILocation(line: 474, column: 9, scope: !222, inlinedAt: !1003)
!1014 = !DILocation(line: 475, column: 19, scope: !244, inlinedAt: !1003)
!1015 = !DILocation(line: 475, column: 9, scope: !222, inlinedAt: !1003)
!1016 = !DILocation(line: 476, column: 19, scope: !247, inlinedAt: !1003)
!1017 = !DILocation(line: 476, column: 9, scope: !222, inlinedAt: !1003)
!1018 = !DILocation(line: 477, column: 19, scope: !250, inlinedAt: !1003)
!1019 = !DILocation(line: 477, column: 9, scope: !222, inlinedAt: !1003)
!1020 = !DILocation(line: 478, column: 19, scope: !253, inlinedAt: !1003)
!1021 = !DILocation(line: 478, column: 9, scope: !222, inlinedAt: !1003)
!1022 = !DILocation(line: 479, column: 19, scope: !256, inlinedAt: !1003)
!1023 = !DILocation(line: 479, column: 9, scope: !222, inlinedAt: !1003)
!1024 = !DILocation(line: 480, column: 19, scope: !259, inlinedAt: !1003)
!1025 = !DILocation(line: 480, column: 9, scope: !222, inlinedAt: !1003)
!1026 = !DILocation(line: 481, column: 19, scope: !262, inlinedAt: !1003)
!1027 = !DILocation(line: 481, column: 9, scope: !222, inlinedAt: !1003)
!1028 = !DILocation(line: 482, column: 19, scope: !265, inlinedAt: !1003)
!1029 = !DILocation(line: 0, scope: !465, inlinedAt: !985)
!1030 = !DILocation(line: 498, column: 25, scope: !465, inlinedAt: !985)
!1031 = !DILocation(line: 499, column: 30, scope: !465, inlinedAt: !985)
!1032 = !DILocation(line: 499, column: 40, scope: !465, inlinedAt: !985)
!1033 = !DILocation(line: 500, column: 30, scope: !465, inlinedAt: !985)
!1034 = !DILocation(line: 500, column: 40, scope: !465, inlinedAt: !985)
!1035 = !DILocation(line: 501, column: 18, scope: !521, inlinedAt: !985)
!1036 = !DILocation(line: 501, column: 13, scope: !465, inlinedAt: !985)
!1037 = !DILocation(line: 501, column: 47, scope: !521, inlinedAt: !985)
!1038 = !DILocation(line: 501, column: 57, scope: !521, inlinedAt: !985)
!1039 = !DILocation(line: 501, column: 27, scope: !521, inlinedAt: !985)
!1040 = !DILocation(line: 0, scope: !466, inlinedAt: !985)
!1041 = !DILocation(line: 890, column: 1, scope: !968)
!1042 = distinct !DISubprogram(name: "coalesce_block", scope: !3, file: !3, line: 556, type: !161, scopeLine: 556, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1043)
!1043 = !{!1044, !1045, !1046, !1047, !1048, !1049, !1050, !1051, !1052, !1057}
!1044 = !DILocalVariable(name: "block", arg: 1, scope: !1042, file: !3, line: 556, type: !12)
!1045 = !DILocalVariable(name: "blockSize", scope: !1042, file: !3, line: 557, type: !44)
!1046 = !DILocalVariable(name: "prevAlloc", scope: !1042, file: !3, line: 558, type: !41)
!1047 = !DILocalVariable(name: "prevMini", scope: !1042, file: !3, line: 559, type: !41)
!1048 = !DILocalVariable(name: "nextBlock", scope: !1042, file: !3, line: 560, type: !12)
!1049 = !DILocalVariable(name: "nextAlloc", scope: !1042, file: !3, line: 561, type: !41)
!1050 = !DILocalVariable(name: "writePrevAlloc", scope: !1042, file: !3, line: 562, type: !41)
!1051 = !DILocalVariable(name: "writePrevMini", scope: !1042, file: !3, line: 563, type: !41)
!1052 = !DILocalVariable(name: "prevBlock", scope: !1053, file: !3, line: 573, type: !12)
!1053 = distinct !DILexicalBlock(scope: !1054, file: !3, line: 572, column: 41)
!1054 = distinct !DILexicalBlock(scope: !1055, file: !3, line: 572, column: 16)
!1055 = distinct !DILexicalBlock(scope: !1056, file: !3, line: 567, column: 16)
!1056 = distinct !DILexicalBlock(scope: !1042, file: !3, line: 564, column: 9)
!1057 = !DILocalVariable(name: "prevBlock", scope: !1058, file: !3, line: 586, type: !12)
!1058 = distinct !DILexicalBlock(scope: !1054, file: !3, line: 585, column: 12)
!1059 = !DILocation(line: 0, scope: !1042)
!1060 = !DILocation(line: 557, column: 24, scope: !1042)
!1061 = !DILocation(line: 0, scope: !114, inlinedAt: !1062)
!1062 = distinct !DILocation(line: 557, column: 24, scope: !1042)
!1063 = !DILocation(line: 0, scope: !121, inlinedAt: !1064)
!1064 = distinct !DILocation(line: 247, column: 12, scope: !114, inlinedAt: !1062)
!1065 = !DILocation(line: 238, column: 18, scope: !121, inlinedAt: !1064)
!1066 = !DILocation(line: 0, scope: !362, inlinedAt: !1067)
!1067 = distinct !DILocation(line: 558, column: 22, scope: !1042)
!1068 = !DILocation(line: 318, column: 24, scope: !362, inlinedAt: !1067)
!1069 = !DILocation(line: 318, column: 12, scope: !362, inlinedAt: !1067)
!1070 = !DILocation(line: 0, scope: !368, inlinedAt: !1071)
!1071 = distinct !DILocation(line: 559, column: 21, scope: !1042)
!1072 = !DILocation(line: 329, column: 24, scope: !368, inlinedAt: !1071)
!1073 = !DILocation(line: 329, column: 12, scope: !368, inlinedAt: !1071)
!1074 = !DILocation(line: 0, scope: !160, inlinedAt: !1075)
!1075 = distinct !DILocation(line: 560, column: 26, scope: !1042)
!1076 = !DILocation(line: 381, column: 24, scope: !160, inlinedAt: !1075)
!1077 = !DILocation(line: 0, scope: !114, inlinedAt: !1078)
!1078 = distinct !DILocation(line: 381, column: 40, scope: !160, inlinedAt: !1075)
!1079 = !DILocation(line: 0, scope: !121, inlinedAt: !1080)
!1080 = distinct !DILocation(line: 247, column: 12, scope: !114, inlinedAt: !1078)
!1081 = !DILocation(line: 381, column: 38, scope: !160, inlinedAt: !1075)
!1082 = !DILocation(line: 381, column: 12, scope: !160, inlinedAt: !1075)
!1083 = !DILocation(line: 561, column: 22, scope: !1042)
!1084 = !DILocation(line: 0, scope: !188, inlinedAt: !1085)
!1085 = distinct !DILocation(line: 561, column: 22, scope: !1042)
!1086 = !DILocation(line: 0, scope: !195, inlinedAt: !1087)
!1087 = distinct !DILocation(line: 337, column: 12, scope: !188, inlinedAt: !1085)
!1088 = !DILocation(line: 307, column: 24, scope: !195, inlinedAt: !1087)
!1089 = !DILocation(line: 307, column: 12, scope: !195, inlinedAt: !1087)
!1090 = !DILocation(line: 0, scope: !362, inlinedAt: !1091)
!1091 = distinct !DILocation(line: 562, column: 27, scope: !1042)
!1092 = !DILocation(line: 0, scope: !368, inlinedAt: !1093)
!1093 = distinct !DILocation(line: 563, column: 26, scope: !1042)
!1094 = !DILocation(line: 564, column: 19, scope: !1056)
!1095 = !DILocation(line: 0, scope: !374, inlinedAt: !1096)
!1096 = distinct !DILocation(line: 565, column: 9, scope: !1097)
!1097 = distinct !DILexicalBlock(scope: !1056, file: !3, line: 564, column: 33)
!1098 = !DILocation(line: 0, scope: !393, inlinedAt: !1099)
!1099 = distinct !DILocation(line: 400, column: 21, scope: !374, inlinedAt: !1096)
!1100 = !DILocation(line: 223, column: 9, scope: !393, inlinedAt: !1099)
!1101 = !DILocation(line: 400, column: 19, scope: !374, inlinedAt: !1096)
!1102 = !DILocation(line: 401, column: 16, scope: !384, inlinedAt: !1096)
!1103 = !DILocation(line: 0, scope: !408, inlinedAt: !1104)
!1104 = distinct !DILocation(line: 402, column: 26, scope: !383, inlinedAt: !1096)
!1105 = !DILocation(line: 0, scope: !114, inlinedAt: !1106)
!1106 = distinct !DILocation(line: 282, column: 39, scope: !408, inlinedAt: !1104)
!1107 = !DILocation(line: 0, scope: !121, inlinedAt: !1108)
!1108 = distinct !DILocation(line: 247, column: 12, scope: !114, inlinedAt: !1106)
!1109 = !DILocation(line: 282, column: 55, scope: !408, inlinedAt: !1104)
!1110 = !DILocation(line: 282, column: 12, scope: !408, inlinedAt: !1104)
!1111 = !DILocation(line: 0, scope: !383, inlinedAt: !1096)
!1112 = !DILocation(line: 403, column: 17, scope: !383, inlinedAt: !1096)
!1113 = !DILocation(line: 381, column: 40, scope: !160, inlinedAt: !1114)
!1114 = distinct !DILocation(line: 405, column: 26, scope: !374, inlinedAt: !1096)
!1115 = !DILocation(line: 404, column: 5, scope: !383, inlinedAt: !1096)
!1116 = !DILocation(line: 0, scope: !160, inlinedAt: !1114)
!1117 = !DILocation(line: 0, scope: !114, inlinedAt: !1118)
!1118 = distinct !DILocation(line: 381, column: 40, scope: !160, inlinedAt: !1114)
!1119 = !DILocation(line: 0, scope: !121, inlinedAt: !1120)
!1120 = distinct !DILocation(line: 247, column: 12, scope: !114, inlinedAt: !1118)
!1121 = !DILocation(line: 238, column: 18, scope: !121, inlinedAt: !1120)
!1122 = !DILocation(line: 381, column: 38, scope: !160, inlinedAt: !1114)
!1123 = !DILocation(line: 406, column: 34, scope: !374, inlinedAt: !1096)
!1124 = !DILocation(line: 0, scope: !121, inlinedAt: !1125)
!1125 = distinct !DILocation(line: 408, column: 24, scope: !374, inlinedAt: !1096)
!1126 = !DILocation(line: 409, column: 25, scope: !374, inlinedAt: !1096)
!1127 = !DILocation(line: 0, scope: !393, inlinedAt: !1128)
!1128 = distinct !DILocation(line: 410, column: 25, scope: !374, inlinedAt: !1096)
!1129 = !DILocation(line: 218, column: 9, scope: !393, inlinedAt: !1128)
!1130 = !DILocation(line: 223, column: 9, scope: !393, inlinedAt: !1128)
!1131 = !DILocation(line: 410, column: 23, scope: !374, inlinedAt: !1096)
!1132 = !DILocation(line: 566, column: 9, scope: !1097)
!1133 = !DILocation(line: 567, column: 26, scope: !1055)
!1134 = !DILocation(line: 0, scope: !678, inlinedAt: !1135)
!1135 = distinct !DILocation(line: 568, column: 9, scope: !1136)
!1136 = distinct !DILexicalBlock(scope: !1055, file: !3, line: 567, column: 41)
!1137 = !DILocation(line: 0, scope: !114, inlinedAt: !1138)
!1138 = distinct !DILocation(line: 513, column: 24, scope: !678, inlinedAt: !1135)
!1139 = !DILocation(line: 0, scope: !121, inlinedAt: !1140)
!1140 = distinct !DILocation(line: 247, column: 12, scope: !114, inlinedAt: !1138)
!1141 = !DILocation(line: 238, column: 18, scope: !121, inlinedAt: !1140)
!1142 = !DILocation(line: 514, column: 19, scope: !683, inlinedAt: !1135)
!1143 = !DILocation(line: 514, column: 9, scope: !678, inlinedAt: !1135)
!1144 = !DILocation(line: 0, scope: !682, inlinedAt: !1135)
!1145 = !DILocation(line: 517, column: 24, scope: !682, inlinedAt: !1135)
!1146 = !DILocation(line: 517, column: 32, scope: !682, inlinedAt: !1135)
!1147 = !DILocation(line: 519, column: 50, scope: !699, inlinedAt: !1135)
!1148 = !DILocation(line: 517, column: 9, scope: !682, inlinedAt: !1135)
!1149 = distinct !{!1149, !1148, !1150, !175}
!1150 = !DILocation(line: 520, column: 9, scope: !682, inlinedAt: !1135)
!1151 = !DILocation(line: 521, column: 18, scope: !704, inlinedAt: !1135)
!1152 = !DILocation(line: 0, scope: !704, inlinedAt: !1135)
!1153 = !DILocation(line: 521, column: 13, scope: !682, inlinedAt: !1135)
!1154 = !DILocation(line: 526, column: 44, scope: !682, inlinedAt: !1135)
!1155 = !DILocation(line: 527, column: 5, scope: !682, inlinedAt: !1135)
!1156 = !DILocation(line: 0, scope: !222, inlinedAt: !1157)
!1157 = distinct !DILocation(line: 528, column: 21, scope: !686, inlinedAt: !1135)
!1158 = !DILocation(line: 470, column: 19, scope: !229, inlinedAt: !1157)
!1159 = !DILocation(line: 470, column: 9, scope: !222, inlinedAt: !1157)
!1160 = !DILocation(line: 471, column: 19, scope: !232, inlinedAt: !1157)
!1161 = !DILocation(line: 471, column: 9, scope: !222, inlinedAt: !1157)
!1162 = !DILocation(line: 472, column: 19, scope: !235, inlinedAt: !1157)
!1163 = !DILocation(line: 472, column: 9, scope: !222, inlinedAt: !1157)
!1164 = !DILocation(line: 473, column: 19, scope: !238, inlinedAt: !1157)
!1165 = !DILocation(line: 473, column: 9, scope: !222, inlinedAt: !1157)
!1166 = !DILocation(line: 474, column: 19, scope: !241, inlinedAt: !1157)
!1167 = !DILocation(line: 474, column: 9, scope: !222, inlinedAt: !1157)
!1168 = !DILocation(line: 475, column: 19, scope: !244, inlinedAt: !1157)
!1169 = !DILocation(line: 475, column: 9, scope: !222, inlinedAt: !1157)
!1170 = !DILocation(line: 476, column: 19, scope: !247, inlinedAt: !1157)
!1171 = !DILocation(line: 476, column: 9, scope: !222, inlinedAt: !1157)
!1172 = !DILocation(line: 477, column: 19, scope: !250, inlinedAt: !1157)
!1173 = !DILocation(line: 477, column: 9, scope: !222, inlinedAt: !1157)
!1174 = !DILocation(line: 478, column: 19, scope: !253, inlinedAt: !1157)
!1175 = !DILocation(line: 478, column: 9, scope: !222, inlinedAt: !1157)
!1176 = !DILocation(line: 479, column: 19, scope: !256, inlinedAt: !1157)
!1177 = !DILocation(line: 479, column: 9, scope: !222, inlinedAt: !1157)
!1178 = !DILocation(line: 480, column: 19, scope: !259, inlinedAt: !1157)
!1179 = !DILocation(line: 480, column: 9, scope: !222, inlinedAt: !1157)
!1180 = !DILocation(line: 481, column: 19, scope: !262, inlinedAt: !1157)
!1181 = !DILocation(line: 481, column: 9, scope: !222, inlinedAt: !1157)
!1182 = !DILocation(line: 482, column: 19, scope: !265, inlinedAt: !1157)
!1183 = !DILocation(line: 0, scope: !686, inlinedAt: !1135)
!1184 = !DILocation(line: 529, column: 20, scope: !738, inlinedAt: !1135)
!1185 = !DILocation(line: 529, column: 34, scope: !738, inlinedAt: !1135)
!1186 = !DILocation(line: 529, column: 44, scope: !738, inlinedAt: !1135)
!1187 = !DILocation(line: 0, scope: !738, inlinedAt: !1135)
!1188 = !DILocation(line: 529, column: 13, scope: !686, inlinedAt: !1135)
!1189 = !DILocation(line: 534, column: 34, scope: !744, inlinedAt: !1135)
!1190 = !DILocation(line: 534, column: 44, scope: !744, inlinedAt: !1135)
!1191 = !DILocation(line: 534, column: 13, scope: !686, inlinedAt: !1135)
!1192 = !DILocation(line: 536, column: 38, scope: !744, inlinedAt: !1135)
!1193 = !DILocation(line: 535, column: 59, scope: !744, inlinedAt: !1135)
!1194 = !DILocation(line: 535, column: 69, scope: !744, inlinedAt: !1135)
!1195 = !DILocation(line: 535, column: 13, scope: !744, inlinedAt: !1135)
!1196 = !DILocation(line: 538, column: 40, scope: !686, inlinedAt: !1135)
!1197 = !DILocation(line: 569, column: 22, scope: !1136)
!1198 = !DILocation(line: 0, scope: !114, inlinedAt: !1199)
!1199 = distinct !DILocation(line: 569, column: 22, scope: !1136)
!1200 = !DILocation(line: 0, scope: !121, inlinedAt: !1201)
!1201 = distinct !DILocation(line: 247, column: 12, scope: !114, inlinedAt: !1199)
!1202 = !DILocation(line: 238, column: 18, scope: !121, inlinedAt: !1201)
!1203 = !DILocation(line: 569, column: 19, scope: !1136)
!1204 = !DILocation(line: 0, scope: !374, inlinedAt: !1205)
!1205 = distinct !DILocation(line: 570, column: 9, scope: !1136)
!1206 = !DILocation(line: 0, scope: !393, inlinedAt: !1207)
!1207 = distinct !DILocation(line: 400, column: 21, scope: !374, inlinedAt: !1205)
!1208 = !DILocation(line: 221, column: 9, scope: !393, inlinedAt: !1207)
!1209 = !DILocation(line: 223, column: 9, scope: !393, inlinedAt: !1207)
!1210 = !DILocation(line: 400, column: 19, scope: !374, inlinedAt: !1205)
!1211 = !DILocation(line: 401, column: 16, scope: !384, inlinedAt: !1205)
!1212 = !DILocation(line: 0, scope: !408, inlinedAt: !1213)
!1213 = distinct !DILocation(line: 402, column: 26, scope: !383, inlinedAt: !1205)
!1214 = !DILocation(line: 0, scope: !114, inlinedAt: !1215)
!1215 = distinct !DILocation(line: 282, column: 39, scope: !408, inlinedAt: !1213)
!1216 = !DILocation(line: 0, scope: !121, inlinedAt: !1217)
!1217 = distinct !DILocation(line: 247, column: 12, scope: !114, inlinedAt: !1215)
!1218 = !DILocation(line: 282, column: 37, scope: !408, inlinedAt: !1213)
!1219 = !DILocation(line: 282, column: 55, scope: !408, inlinedAt: !1213)
!1220 = !DILocation(line: 282, column: 12, scope: !408, inlinedAt: !1213)
!1221 = !DILocation(line: 0, scope: !383, inlinedAt: !1205)
!1222 = !DILocation(line: 403, column: 17, scope: !383, inlinedAt: !1205)
!1223 = !DILocation(line: 381, column: 40, scope: !160, inlinedAt: !1224)
!1224 = distinct !DILocation(line: 405, column: 26, scope: !374, inlinedAt: !1205)
!1225 = !DILocation(line: 404, column: 5, scope: !383, inlinedAt: !1205)
!1226 = !DILocation(line: 0, scope: !160, inlinedAt: !1224)
!1227 = !DILocation(line: 0, scope: !114, inlinedAt: !1228)
!1228 = distinct !DILocation(line: 381, column: 40, scope: !160, inlinedAt: !1224)
!1229 = !DILocation(line: 0, scope: !121, inlinedAt: !1230)
!1230 = distinct !DILocation(line: 247, column: 12, scope: !114, inlinedAt: !1228)
!1231 = !DILocation(line: 238, column: 18, scope: !121, inlinedAt: !1230)
!1232 = !DILocation(line: 381, column: 38, scope: !160, inlinedAt: !1224)
!1233 = !DILocation(line: 406, column: 34, scope: !374, inlinedAt: !1205)
!1234 = !DILocation(line: 0, scope: !121, inlinedAt: !1235)
!1235 = distinct !DILocation(line: 408, column: 24, scope: !374, inlinedAt: !1205)
!1236 = !DILocation(line: 409, column: 25, scope: !374, inlinedAt: !1205)
!1237 = !DILocation(line: 0, scope: !393, inlinedAt: !1238)
!1238 = distinct !DILocation(line: 410, column: 25, scope: !374, inlinedAt: !1205)
!1239 = !DILocation(line: 218, column: 9, scope: !393, inlinedAt: !1238)
!1240 = !DILocation(line: 223, column: 9, scope: !393, inlinedAt: !1238)
!1241 = !DILocation(line: 410, column: 23, scope: !374, inlinedAt: !1205)
!1242 = !DILocation(line: 571, column: 9, scope: !1136)
!1243 = !DILocation(line: 572, column: 27, scope: !1054)
!1244 = !DILocation(line: 574, column: 13, scope: !1053)
!1245 = !DILocation(line: 575, column: 51, scope: !1246)
!1246 = distinct !DILexicalBlock(scope: !1247, file: !3, line: 574, column: 23)
!1247 = distinct !DILexicalBlock(scope: !1053, file: !3, line: 574, column: 13)
!1248 = !DILocation(line: 575, column: 25, scope: !1246)
!1249 = !DILocation(line: 0, scope: !1053)
!1250 = !DILocation(line: 576, column: 9, scope: !1246)
!1251 = !DILocalVariable(name: "block", arg: 1, scope: !1252, file: !3, line: 438, type: !12)
!1252 = distinct !DISubprogram(name: "find_prev", scope: !3, file: !3, line: 438, type: !161, scopeLine: 438, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1253)
!1253 = !{!1251, !1254}
!1254 = !DILocalVariable(name: "prevFooter", scope: !1255, file: !3, line: 445, type: !5)
!1255 = distinct !DILexicalBlock(scope: !1256, file: !3, line: 444, column: 14)
!1256 = distinct !DILexicalBlock(scope: !1257, file: !3, line: 443, column: 13)
!1257 = distinct !DILexicalBlock(scope: !1258, file: !3, line: 442, column: 45)
!1258 = distinct !DILexicalBlock(scope: !1252, file: !3, line: 442, column: 9)
!1259 = !DILocation(line: 0, scope: !1252, inlinedAt: !1260)
!1260 = distinct !DILocation(line: 577, column: 25, scope: !1261)
!1261 = distinct !DILexicalBlock(scope: !1247, file: !3, line: 576, column: 16)
!1262 = !DILocation(line: 440, column: 38, scope: !1263, inlinedAt: !1260)
!1263 = distinct !DILexicalBlock(scope: !1252, file: !3, line: 440, column: 9)
!1264 = !DILocation(line: 440, column: 52, scope: !1263, inlinedAt: !1260)
!1265 = !DILocation(line: 440, column: 18, scope: !1263, inlinedAt: !1260)
!1266 = !DILocation(line: 440, column: 15, scope: !1263, inlinedAt: !1260)
!1267 = !DILocation(line: 440, column: 9, scope: !1252, inlinedAt: !1260)
!1268 = !DILocation(line: 442, column: 35, scope: !1258, inlinedAt: !1260)
!1269 = !DILocation(line: 0, scope: !362, inlinedAt: !1270)
!1270 = distinct !DILocation(line: 442, column: 11, scope: !1258, inlinedAt: !1260)
!1271 = !DILocation(line: 318, column: 24, scope: !362, inlinedAt: !1270)
!1272 = !DILocation(line: 318, column: 12, scope: !362, inlinedAt: !1270)
!1273 = !DILocation(line: 442, column: 9, scope: !1252, inlinedAt: !1260)
!1274 = !DILocation(line: 0, scope: !368, inlinedAt: !1275)
!1275 = distinct !DILocation(line: 443, column: 13, scope: !1256, inlinedAt: !1260)
!1276 = !DILocation(line: 329, column: 24, scope: !368, inlinedAt: !1275)
!1277 = !DILocation(line: 329, column: 12, scope: !368, inlinedAt: !1275)
!1278 = !DILocation(line: 443, column: 13, scope: !1257, inlinedAt: !1260)
!1279 = !DILocation(line: 443, column: 78, scope: !1256, inlinedAt: !1260)
!1280 = !DILocation(line: 443, column: 52, scope: !1256, inlinedAt: !1260)
!1281 = !DILocation(line: 443, column: 45, scope: !1256, inlinedAt: !1260)
!1282 = !DILocalVariable(name: "block", arg: 1, scope: !1283, file: !3, line: 418, type: !12)
!1283 = distinct !DISubprogram(name: "find_prev_footer", scope: !3, file: !3, line: 418, type: !409, scopeLine: 418, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1284)
!1284 = !{!1282}
!1285 = !DILocation(line: 0, scope: !1283, inlinedAt: !1286)
!1286 = distinct !DILocation(line: 445, column: 34, scope: !1255, inlinedAt: !1260)
!1287 = !DILocation(line: 420, column: 29, scope: !1283, inlinedAt: !1286)
!1288 = !DILocation(line: 0, scope: !1255, inlinedAt: !1260)
!1289 = !DILocalVariable(name: "footer", arg: 1, scope: !1290, file: !3, line: 292, type: !5)
!1290 = distinct !DISubprogram(name: "footer_to_header", scope: !3, file: !3, line: 292, type: !1291, scopeLine: 292, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1293)
!1291 = !DISubroutineType(types: !1292)
!1292 = !{!12, !5}
!1293 = !{!1289, !1294}
!1294 = !DILocalVariable(name: "size", scope: !1290, file: !3, line: 293, type: !44)
!1295 = !DILocation(line: 0, scope: !1290, inlinedAt: !1296)
!1296 = distinct !DILocation(line: 446, column: 20, scope: !1255, inlinedAt: !1260)
!1297 = !DILocation(line: 293, column: 32, scope: !1290, inlinedAt: !1296)
!1298 = !DILocation(line: 0, scope: !121, inlinedAt: !1299)
!1299 = distinct !DILocation(line: 293, column: 19, scope: !1290, inlinedAt: !1296)
!1300 = !DILocation(line: 238, column: 18, scope: !121, inlinedAt: !1299)
!1301 = !DILocation(line: 295, column: 47, scope: !1290, inlinedAt: !1296)
!1302 = !DILocation(line: 295, column: 12, scope: !1290, inlinedAt: !1296)
!1303 = !DILocation(line: 0, scope: !1247)
!1304 = !DILocation(line: 0, scope: !678, inlinedAt: !1305)
!1305 = distinct !DILocation(line: 579, column: 9, scope: !1053)
!1306 = !DILocation(line: 513, column: 24, scope: !678, inlinedAt: !1305)
!1307 = !DILocation(line: 0, scope: !114, inlinedAt: !1308)
!1308 = distinct !DILocation(line: 513, column: 24, scope: !678, inlinedAt: !1305)
!1309 = !DILocation(line: 0, scope: !121, inlinedAt: !1310)
!1310 = distinct !DILocation(line: 247, column: 12, scope: !114, inlinedAt: !1308)
!1311 = !DILocation(line: 238, column: 18, scope: !121, inlinedAt: !1310)
!1312 = !DILocation(line: 514, column: 19, scope: !683, inlinedAt: !1305)
!1313 = !DILocation(line: 514, column: 9, scope: !678, inlinedAt: !1305)
!1314 = !DILocation(line: 0, scope: !682, inlinedAt: !1305)
!1315 = !DILocation(line: 517, column: 24, scope: !682, inlinedAt: !1305)
!1316 = !DILocation(line: 517, column: 32, scope: !682, inlinedAt: !1305)
!1317 = !DILocation(line: 519, column: 50, scope: !699, inlinedAt: !1305)
!1318 = !DILocation(line: 517, column: 9, scope: !682, inlinedAt: !1305)
!1319 = distinct !{!1319, !1318, !1320, !175}
!1320 = !DILocation(line: 520, column: 9, scope: !682, inlinedAt: !1305)
!1321 = !DILocation(line: 521, column: 18, scope: !704, inlinedAt: !1305)
!1322 = !DILocation(line: 0, scope: !704, inlinedAt: !1305)
!1323 = !DILocation(line: 521, column: 13, scope: !682, inlinedAt: !1305)
!1324 = !DILocation(line: 526, column: 44, scope: !682, inlinedAt: !1305)
!1325 = !DILocation(line: 527, column: 5, scope: !682, inlinedAt: !1305)
!1326 = !DILocation(line: 0, scope: !222, inlinedAt: !1327)
!1327 = distinct !DILocation(line: 528, column: 21, scope: !686, inlinedAt: !1305)
!1328 = !DILocation(line: 470, column: 19, scope: !229, inlinedAt: !1327)
!1329 = !DILocation(line: 470, column: 9, scope: !222, inlinedAt: !1327)
!1330 = !DILocation(line: 471, column: 19, scope: !232, inlinedAt: !1327)
!1331 = !DILocation(line: 471, column: 9, scope: !222, inlinedAt: !1327)
!1332 = !DILocation(line: 472, column: 19, scope: !235, inlinedAt: !1327)
!1333 = !DILocation(line: 472, column: 9, scope: !222, inlinedAt: !1327)
!1334 = !DILocation(line: 473, column: 19, scope: !238, inlinedAt: !1327)
!1335 = !DILocation(line: 473, column: 9, scope: !222, inlinedAt: !1327)
!1336 = !DILocation(line: 474, column: 19, scope: !241, inlinedAt: !1327)
!1337 = !DILocation(line: 474, column: 9, scope: !222, inlinedAt: !1327)
!1338 = !DILocation(line: 475, column: 19, scope: !244, inlinedAt: !1327)
!1339 = !DILocation(line: 475, column: 9, scope: !222, inlinedAt: !1327)
!1340 = !DILocation(line: 476, column: 19, scope: !247, inlinedAt: !1327)
!1341 = !DILocation(line: 476, column: 9, scope: !222, inlinedAt: !1327)
!1342 = !DILocation(line: 477, column: 19, scope: !250, inlinedAt: !1327)
!1343 = !DILocation(line: 477, column: 9, scope: !222, inlinedAt: !1327)
!1344 = !DILocation(line: 478, column: 19, scope: !253, inlinedAt: !1327)
!1345 = !DILocation(line: 478, column: 9, scope: !222, inlinedAt: !1327)
!1346 = !DILocation(line: 479, column: 19, scope: !256, inlinedAt: !1327)
!1347 = !DILocation(line: 479, column: 9, scope: !222, inlinedAt: !1327)
!1348 = !DILocation(line: 480, column: 19, scope: !259, inlinedAt: !1327)
!1349 = !DILocation(line: 480, column: 9, scope: !222, inlinedAt: !1327)
!1350 = !DILocation(line: 481, column: 19, scope: !262, inlinedAt: !1327)
!1351 = !DILocation(line: 481, column: 9, scope: !222, inlinedAt: !1327)
!1352 = !DILocation(line: 482, column: 19, scope: !265, inlinedAt: !1327)
!1353 = !DILocation(line: 0, scope: !686, inlinedAt: !1305)
!1354 = !DILocation(line: 529, column: 20, scope: !738, inlinedAt: !1305)
!1355 = !DILocation(line: 529, column: 34, scope: !738, inlinedAt: !1305)
!1356 = !DILocation(line: 529, column: 44, scope: !738, inlinedAt: !1305)
!1357 = !DILocation(line: 0, scope: !738, inlinedAt: !1305)
!1358 = !DILocation(line: 529, column: 13, scope: !686, inlinedAt: !1305)
!1359 = !DILocation(line: 534, column: 34, scope: !744, inlinedAt: !1305)
!1360 = !DILocation(line: 534, column: 44, scope: !744, inlinedAt: !1305)
!1361 = !DILocation(line: 534, column: 13, scope: !686, inlinedAt: !1305)
!1362 = !DILocation(line: 536, column: 38, scope: !744, inlinedAt: !1305)
!1363 = !DILocation(line: 535, column: 59, scope: !744, inlinedAt: !1305)
!1364 = !DILocation(line: 535, column: 69, scope: !744, inlinedAt: !1305)
!1365 = !DILocation(line: 535, column: 13, scope: !744, inlinedAt: !1305)
!1366 = !DILocation(line: 538, column: 40, scope: !686, inlinedAt: !1305)
!1367 = !DILocation(line: 580, column: 22, scope: !1053)
!1368 = !DILocation(line: 0, scope: !114, inlinedAt: !1369)
!1369 = distinct !DILocation(line: 580, column: 22, scope: !1053)
!1370 = !DILocation(line: 0, scope: !121, inlinedAt: !1371)
!1371 = distinct !DILocation(line: 247, column: 12, scope: !114, inlinedAt: !1369)
!1372 = !DILocation(line: 238, column: 18, scope: !121, inlinedAt: !1371)
!1373 = !DILocation(line: 580, column: 19, scope: !1053)
!1374 = !DILocation(line: 0, scope: !362, inlinedAt: !1375)
!1375 = distinct !DILocation(line: 581, column: 26, scope: !1053)
!1376 = !DILocation(line: 0, scope: !368, inlinedAt: !1377)
!1377 = distinct !DILocation(line: 582, column: 25, scope: !1053)
!1378 = !DILocation(line: 0, scope: !374, inlinedAt: !1379)
!1379 = distinct !DILocation(line: 583, column: 9, scope: !1053)
!1380 = !DILocation(line: 0, scope: !393, inlinedAt: !1381)
!1381 = distinct !DILocation(line: 400, column: 21, scope: !374, inlinedAt: !1379)
!1382 = !DILocation(line: 221, column: 9, scope: !393, inlinedAt: !1381)
!1383 = !DILocation(line: 223, column: 9, scope: !393, inlinedAt: !1381)
!1384 = !DILocation(line: 400, column: 19, scope: !374, inlinedAt: !1379)
!1385 = !DILocation(line: 401, column: 16, scope: !384, inlinedAt: !1379)
!1386 = !DILocation(line: 0, scope: !408, inlinedAt: !1387)
!1387 = distinct !DILocation(line: 402, column: 26, scope: !383, inlinedAt: !1379)
!1388 = !DILocation(line: 282, column: 23, scope: !408, inlinedAt: !1387)
!1389 = !DILocation(line: 0, scope: !114, inlinedAt: !1390)
!1390 = distinct !DILocation(line: 282, column: 39, scope: !408, inlinedAt: !1387)
!1391 = !DILocation(line: 0, scope: !121, inlinedAt: !1392)
!1392 = distinct !DILocation(line: 247, column: 12, scope: !114, inlinedAt: !1390)
!1393 = !DILocation(line: 282, column: 37, scope: !408, inlinedAt: !1387)
!1394 = !DILocation(line: 282, column: 55, scope: !408, inlinedAt: !1387)
!1395 = !DILocation(line: 282, column: 12, scope: !408, inlinedAt: !1387)
!1396 = !DILocation(line: 0, scope: !383, inlinedAt: !1379)
!1397 = !DILocation(line: 403, column: 17, scope: !383, inlinedAt: !1379)
!1398 = !DILocation(line: 381, column: 40, scope: !160, inlinedAt: !1399)
!1399 = distinct !DILocation(line: 405, column: 26, scope: !374, inlinedAt: !1379)
!1400 = !DILocation(line: 404, column: 5, scope: !383, inlinedAt: !1379)
!1401 = !DILocation(line: 381, column: 24, scope: !160, inlinedAt: !1399)
!1402 = !DILocation(line: 0, scope: !160, inlinedAt: !1399)
!1403 = !DILocation(line: 0, scope: !114, inlinedAt: !1404)
!1404 = distinct !DILocation(line: 381, column: 40, scope: !160, inlinedAt: !1399)
!1405 = !DILocation(line: 0, scope: !121, inlinedAt: !1406)
!1406 = distinct !DILocation(line: 247, column: 12, scope: !114, inlinedAt: !1404)
!1407 = !DILocation(line: 238, column: 18, scope: !121, inlinedAt: !1406)
!1408 = !DILocation(line: 381, column: 38, scope: !160, inlinedAt: !1399)
!1409 = !DILocation(line: 406, column: 34, scope: !374, inlinedAt: !1379)
!1410 = !DILocation(line: 0, scope: !121, inlinedAt: !1411)
!1411 = distinct !DILocation(line: 408, column: 24, scope: !374, inlinedAt: !1379)
!1412 = !DILocation(line: 409, column: 25, scope: !374, inlinedAt: !1379)
!1413 = !DILocation(line: 0, scope: !393, inlinedAt: !1414)
!1414 = distinct !DILocation(line: 410, column: 25, scope: !374, inlinedAt: !1379)
!1415 = !DILocation(line: 218, column: 9, scope: !393, inlinedAt: !1414)
!1416 = !DILocation(line: 223, column: 9, scope: !393, inlinedAt: !1414)
!1417 = !DILocation(line: 410, column: 23, scope: !374, inlinedAt: !1379)
!1418 = !DILocation(line: 587, column: 13, scope: !1058)
!1419 = !DILocation(line: 588, column: 51, scope: !1420)
!1420 = distinct !DILexicalBlock(scope: !1421, file: !3, line: 587, column: 23)
!1421 = distinct !DILexicalBlock(scope: !1058, file: !3, line: 587, column: 13)
!1422 = !DILocation(line: 588, column: 25, scope: !1420)
!1423 = !DILocation(line: 0, scope: !1058)
!1424 = !DILocation(line: 589, column: 9, scope: !1420)
!1425 = !DILocation(line: 0, scope: !1252, inlinedAt: !1426)
!1426 = distinct !DILocation(line: 590, column: 25, scope: !1427)
!1427 = distinct !DILexicalBlock(scope: !1421, file: !3, line: 589, column: 16)
!1428 = !DILocation(line: 440, column: 38, scope: !1263, inlinedAt: !1426)
!1429 = !DILocation(line: 440, column: 52, scope: !1263, inlinedAt: !1426)
!1430 = !DILocation(line: 440, column: 18, scope: !1263, inlinedAt: !1426)
!1431 = !DILocation(line: 440, column: 15, scope: !1263, inlinedAt: !1426)
!1432 = !DILocation(line: 440, column: 9, scope: !1252, inlinedAt: !1426)
!1433 = !DILocation(line: 442, column: 35, scope: !1258, inlinedAt: !1426)
!1434 = !DILocation(line: 0, scope: !362, inlinedAt: !1435)
!1435 = distinct !DILocation(line: 442, column: 11, scope: !1258, inlinedAt: !1426)
!1436 = !DILocation(line: 318, column: 24, scope: !362, inlinedAt: !1435)
!1437 = !DILocation(line: 318, column: 12, scope: !362, inlinedAt: !1435)
!1438 = !DILocation(line: 442, column: 9, scope: !1252, inlinedAt: !1426)
!1439 = !DILocation(line: 0, scope: !368, inlinedAt: !1440)
!1440 = distinct !DILocation(line: 443, column: 13, scope: !1256, inlinedAt: !1426)
!1441 = !DILocation(line: 329, column: 24, scope: !368, inlinedAt: !1440)
!1442 = !DILocation(line: 329, column: 12, scope: !368, inlinedAt: !1440)
!1443 = !DILocation(line: 443, column: 13, scope: !1257, inlinedAt: !1426)
!1444 = !DILocation(line: 443, column: 78, scope: !1256, inlinedAt: !1426)
!1445 = !DILocation(line: 443, column: 52, scope: !1256, inlinedAt: !1426)
!1446 = !DILocation(line: 443, column: 45, scope: !1256, inlinedAt: !1426)
!1447 = !DILocation(line: 0, scope: !1283, inlinedAt: !1448)
!1448 = distinct !DILocation(line: 445, column: 34, scope: !1255, inlinedAt: !1426)
!1449 = !DILocation(line: 420, column: 29, scope: !1283, inlinedAt: !1448)
!1450 = !DILocation(line: 0, scope: !1255, inlinedAt: !1426)
!1451 = !DILocation(line: 0, scope: !1290, inlinedAt: !1452)
!1452 = distinct !DILocation(line: 446, column: 20, scope: !1255, inlinedAt: !1426)
!1453 = !DILocation(line: 293, column: 32, scope: !1290, inlinedAt: !1452)
!1454 = !DILocation(line: 0, scope: !121, inlinedAt: !1455)
!1455 = distinct !DILocation(line: 293, column: 19, scope: !1290, inlinedAt: !1452)
!1456 = !DILocation(line: 238, column: 18, scope: !121, inlinedAt: !1455)
!1457 = !DILocation(line: 295, column: 47, scope: !1290, inlinedAt: !1452)
!1458 = !DILocation(line: 295, column: 12, scope: !1290, inlinedAt: !1452)
!1459 = !DILocation(line: 0, scope: !1421)
!1460 = !DILocation(line: 0, scope: !678, inlinedAt: !1461)
!1461 = distinct !DILocation(line: 592, column: 9, scope: !1058)
!1462 = !DILocation(line: 513, column: 24, scope: !678, inlinedAt: !1461)
!1463 = !DILocation(line: 0, scope: !114, inlinedAt: !1464)
!1464 = distinct !DILocation(line: 513, column: 24, scope: !678, inlinedAt: !1461)
!1465 = !DILocation(line: 0, scope: !121, inlinedAt: !1466)
!1466 = distinct !DILocation(line: 247, column: 12, scope: !114, inlinedAt: !1464)
!1467 = !DILocation(line: 238, column: 18, scope: !121, inlinedAt: !1466)
!1468 = !DILocation(line: 514, column: 19, scope: !683, inlinedAt: !1461)
!1469 = !DILocation(line: 514, column: 9, scope: !678, inlinedAt: !1461)
!1470 = !DILocation(line: 0, scope: !682, inlinedAt: !1461)
!1471 = !DILocation(line: 517, column: 24, scope: !682, inlinedAt: !1461)
!1472 = !DILocation(line: 517, column: 32, scope: !682, inlinedAt: !1461)
!1473 = !DILocation(line: 519, column: 50, scope: !699, inlinedAt: !1461)
!1474 = !DILocation(line: 517, column: 9, scope: !682, inlinedAt: !1461)
!1475 = distinct !{!1475, !1474, !1476, !175}
!1476 = !DILocation(line: 520, column: 9, scope: !682, inlinedAt: !1461)
!1477 = !DILocation(line: 521, column: 18, scope: !704, inlinedAt: !1461)
!1478 = !DILocation(line: 0, scope: !704, inlinedAt: !1461)
!1479 = !DILocation(line: 521, column: 13, scope: !682, inlinedAt: !1461)
!1480 = !DILocation(line: 526, column: 44, scope: !682, inlinedAt: !1461)
!1481 = !DILocation(line: 527, column: 5, scope: !682, inlinedAt: !1461)
!1482 = !DILocation(line: 0, scope: !222, inlinedAt: !1483)
!1483 = distinct !DILocation(line: 528, column: 21, scope: !686, inlinedAt: !1461)
!1484 = !DILocation(line: 470, column: 19, scope: !229, inlinedAt: !1483)
!1485 = !DILocation(line: 470, column: 9, scope: !222, inlinedAt: !1483)
!1486 = !DILocation(line: 471, column: 19, scope: !232, inlinedAt: !1483)
!1487 = !DILocation(line: 471, column: 9, scope: !222, inlinedAt: !1483)
!1488 = !DILocation(line: 472, column: 19, scope: !235, inlinedAt: !1483)
!1489 = !DILocation(line: 472, column: 9, scope: !222, inlinedAt: !1483)
!1490 = !DILocation(line: 473, column: 19, scope: !238, inlinedAt: !1483)
!1491 = !DILocation(line: 473, column: 9, scope: !222, inlinedAt: !1483)
!1492 = !DILocation(line: 474, column: 19, scope: !241, inlinedAt: !1483)
!1493 = !DILocation(line: 474, column: 9, scope: !222, inlinedAt: !1483)
!1494 = !DILocation(line: 475, column: 19, scope: !244, inlinedAt: !1483)
!1495 = !DILocation(line: 475, column: 9, scope: !222, inlinedAt: !1483)
!1496 = !DILocation(line: 476, column: 19, scope: !247, inlinedAt: !1483)
!1497 = !DILocation(line: 476, column: 9, scope: !222, inlinedAt: !1483)
!1498 = !DILocation(line: 477, column: 19, scope: !250, inlinedAt: !1483)
!1499 = !DILocation(line: 477, column: 9, scope: !222, inlinedAt: !1483)
!1500 = !DILocation(line: 478, column: 19, scope: !253, inlinedAt: !1483)
!1501 = !DILocation(line: 478, column: 9, scope: !222, inlinedAt: !1483)
!1502 = !DILocation(line: 479, column: 19, scope: !256, inlinedAt: !1483)
!1503 = !DILocation(line: 479, column: 9, scope: !222, inlinedAt: !1483)
!1504 = !DILocation(line: 480, column: 19, scope: !259, inlinedAt: !1483)
!1505 = !DILocation(line: 480, column: 9, scope: !222, inlinedAt: !1483)
!1506 = !DILocation(line: 481, column: 19, scope: !262, inlinedAt: !1483)
!1507 = !DILocation(line: 481, column: 9, scope: !222, inlinedAt: !1483)
!1508 = !DILocation(line: 482, column: 19, scope: !265, inlinedAt: !1483)
!1509 = !DILocation(line: 0, scope: !686, inlinedAt: !1461)
!1510 = !DILocation(line: 529, column: 20, scope: !738, inlinedAt: !1461)
!1511 = !DILocation(line: 529, column: 34, scope: !738, inlinedAt: !1461)
!1512 = !DILocation(line: 529, column: 44, scope: !738, inlinedAt: !1461)
!1513 = !DILocation(line: 0, scope: !738, inlinedAt: !1461)
!1514 = !DILocation(line: 529, column: 13, scope: !686, inlinedAt: !1461)
!1515 = !DILocation(line: 534, column: 34, scope: !744, inlinedAt: !1461)
!1516 = !DILocation(line: 534, column: 44, scope: !744, inlinedAt: !1461)
!1517 = !DILocation(line: 534, column: 13, scope: !686, inlinedAt: !1461)
!1518 = !DILocation(line: 536, column: 38, scope: !744, inlinedAt: !1461)
!1519 = !DILocation(line: 535, column: 59, scope: !744, inlinedAt: !1461)
!1520 = !DILocation(line: 535, column: 69, scope: !744, inlinedAt: !1461)
!1521 = !DILocation(line: 535, column: 13, scope: !744, inlinedAt: !1461)
!1522 = !DILocation(line: 538, column: 40, scope: !686, inlinedAt: !1461)
!1523 = !DILocation(line: 0, scope: !678, inlinedAt: !1524)
!1524 = distinct !DILocation(line: 593, column: 9, scope: !1058)
!1525 = !DILocation(line: 513, column: 24, scope: !678, inlinedAt: !1524)
!1526 = !DILocation(line: 0, scope: !114, inlinedAt: !1527)
!1527 = distinct !DILocation(line: 513, column: 24, scope: !678, inlinedAt: !1524)
!1528 = !DILocation(line: 0, scope: !121, inlinedAt: !1529)
!1529 = distinct !DILocation(line: 247, column: 12, scope: !114, inlinedAt: !1527)
!1530 = !DILocation(line: 238, column: 18, scope: !121, inlinedAt: !1529)
!1531 = !DILocation(line: 514, column: 19, scope: !683, inlinedAt: !1524)
!1532 = !DILocation(line: 514, column: 9, scope: !678, inlinedAt: !1524)
!1533 = !DILocation(line: 0, scope: !682, inlinedAt: !1524)
!1534 = !DILocation(line: 517, column: 24, scope: !682, inlinedAt: !1524)
!1535 = !DILocation(line: 517, column: 32, scope: !682, inlinedAt: !1524)
!1536 = !DILocation(line: 519, column: 50, scope: !699, inlinedAt: !1524)
!1537 = !DILocation(line: 517, column: 9, scope: !682, inlinedAt: !1524)
!1538 = distinct !{!1538, !1537, !1539, !175}
!1539 = !DILocation(line: 520, column: 9, scope: !682, inlinedAt: !1524)
!1540 = !DILocation(line: 521, column: 18, scope: !704, inlinedAt: !1524)
!1541 = !DILocation(line: 0, scope: !704, inlinedAt: !1524)
!1542 = !DILocation(line: 521, column: 13, scope: !682, inlinedAt: !1524)
!1543 = !DILocation(line: 526, column: 44, scope: !682, inlinedAt: !1524)
!1544 = !DILocation(line: 527, column: 5, scope: !682, inlinedAt: !1524)
!1545 = !DILocation(line: 0, scope: !222, inlinedAt: !1546)
!1546 = distinct !DILocation(line: 528, column: 21, scope: !686, inlinedAt: !1524)
!1547 = !DILocation(line: 470, column: 19, scope: !229, inlinedAt: !1546)
!1548 = !DILocation(line: 470, column: 9, scope: !222, inlinedAt: !1546)
!1549 = !DILocation(line: 471, column: 19, scope: !232, inlinedAt: !1546)
!1550 = !DILocation(line: 471, column: 9, scope: !222, inlinedAt: !1546)
!1551 = !DILocation(line: 472, column: 19, scope: !235, inlinedAt: !1546)
!1552 = !DILocation(line: 472, column: 9, scope: !222, inlinedAt: !1546)
!1553 = !DILocation(line: 473, column: 19, scope: !238, inlinedAt: !1546)
!1554 = !DILocation(line: 473, column: 9, scope: !222, inlinedAt: !1546)
!1555 = !DILocation(line: 474, column: 19, scope: !241, inlinedAt: !1546)
!1556 = !DILocation(line: 474, column: 9, scope: !222, inlinedAt: !1546)
!1557 = !DILocation(line: 475, column: 19, scope: !244, inlinedAt: !1546)
!1558 = !DILocation(line: 475, column: 9, scope: !222, inlinedAt: !1546)
!1559 = !DILocation(line: 476, column: 19, scope: !247, inlinedAt: !1546)
!1560 = !DILocation(line: 476, column: 9, scope: !222, inlinedAt: !1546)
!1561 = !DILocation(line: 477, column: 19, scope: !250, inlinedAt: !1546)
!1562 = !DILocation(line: 477, column: 9, scope: !222, inlinedAt: !1546)
!1563 = !DILocation(line: 478, column: 19, scope: !253, inlinedAt: !1546)
!1564 = !DILocation(line: 478, column: 9, scope: !222, inlinedAt: !1546)
!1565 = !DILocation(line: 479, column: 19, scope: !256, inlinedAt: !1546)
!1566 = !DILocation(line: 479, column: 9, scope: !222, inlinedAt: !1546)
!1567 = !DILocation(line: 480, column: 19, scope: !259, inlinedAt: !1546)
!1568 = !DILocation(line: 480, column: 9, scope: !222, inlinedAt: !1546)
!1569 = !DILocation(line: 481, column: 19, scope: !262, inlinedAt: !1546)
!1570 = !DILocation(line: 481, column: 9, scope: !222, inlinedAt: !1546)
!1571 = !DILocation(line: 482, column: 19, scope: !265, inlinedAt: !1546)
!1572 = !DILocation(line: 0, scope: !686, inlinedAt: !1524)
!1573 = !DILocation(line: 529, column: 20, scope: !738, inlinedAt: !1524)
!1574 = !DILocation(line: 529, column: 34, scope: !738, inlinedAt: !1524)
!1575 = !DILocation(line: 529, column: 44, scope: !738, inlinedAt: !1524)
!1576 = !DILocation(line: 0, scope: !738, inlinedAt: !1524)
!1577 = !DILocation(line: 529, column: 13, scope: !686, inlinedAt: !1524)
!1578 = !DILocation(line: 534, column: 34, scope: !744, inlinedAt: !1524)
!1579 = !DILocation(line: 534, column: 44, scope: !744, inlinedAt: !1524)
!1580 = !DILocation(line: 534, column: 13, scope: !686, inlinedAt: !1524)
!1581 = !DILocation(line: 536, column: 38, scope: !744, inlinedAt: !1524)
!1582 = !DILocation(line: 535, column: 59, scope: !744, inlinedAt: !1524)
!1583 = !DILocation(line: 535, column: 69, scope: !744, inlinedAt: !1524)
!1584 = !DILocation(line: 535, column: 13, scope: !744, inlinedAt: !1524)
!1585 = !DILocation(line: 538, column: 40, scope: !686, inlinedAt: !1524)
!1586 = !DILocation(line: 594, column: 22, scope: !1058)
!1587 = !DILocation(line: 0, scope: !114, inlinedAt: !1588)
!1588 = distinct !DILocation(line: 594, column: 22, scope: !1058)
!1589 = !DILocation(line: 0, scope: !121, inlinedAt: !1590)
!1590 = distinct !DILocation(line: 247, column: 12, scope: !114, inlinedAt: !1588)
!1591 = !DILocation(line: 238, column: 18, scope: !121, inlinedAt: !1590)
!1592 = !DILocation(line: 594, column: 44, scope: !1058)
!1593 = !DILocation(line: 0, scope: !114, inlinedAt: !1594)
!1594 = distinct !DILocation(line: 594, column: 44, scope: !1058)
!1595 = !DILocation(line: 0, scope: !121, inlinedAt: !1596)
!1596 = distinct !DILocation(line: 247, column: 12, scope: !114, inlinedAt: !1594)
!1597 = !DILocation(line: 238, column: 18, scope: !121, inlinedAt: !1596)
!1598 = !DILocation(line: 594, column: 42, scope: !1058)
!1599 = !DILocation(line: 594, column: 19, scope: !1058)
!1600 = !DILocation(line: 0, scope: !362, inlinedAt: !1601)
!1601 = distinct !DILocation(line: 595, column: 26, scope: !1058)
!1602 = !DILocation(line: 0, scope: !368, inlinedAt: !1603)
!1603 = distinct !DILocation(line: 596, column: 25, scope: !1058)
!1604 = !DILocation(line: 0, scope: !374, inlinedAt: !1605)
!1605 = distinct !DILocation(line: 597, column: 9, scope: !1058)
!1606 = !DILocation(line: 0, scope: !393, inlinedAt: !1607)
!1607 = distinct !DILocation(line: 400, column: 21, scope: !374, inlinedAt: !1605)
!1608 = !DILocation(line: 221, column: 9, scope: !393, inlinedAt: !1607)
!1609 = !DILocation(line: 223, column: 9, scope: !393, inlinedAt: !1607)
!1610 = !DILocation(line: 400, column: 19, scope: !374, inlinedAt: !1605)
!1611 = !DILocation(line: 401, column: 16, scope: !384, inlinedAt: !1605)
!1612 = !DILocation(line: 0, scope: !408, inlinedAt: !1613)
!1613 = distinct !DILocation(line: 402, column: 26, scope: !383, inlinedAt: !1605)
!1614 = !DILocation(line: 282, column: 23, scope: !408, inlinedAt: !1613)
!1615 = !DILocation(line: 0, scope: !114, inlinedAt: !1616)
!1616 = distinct !DILocation(line: 282, column: 39, scope: !408, inlinedAt: !1613)
!1617 = !DILocation(line: 0, scope: !121, inlinedAt: !1618)
!1618 = distinct !DILocation(line: 247, column: 12, scope: !114, inlinedAt: !1616)
!1619 = !DILocation(line: 282, column: 37, scope: !408, inlinedAt: !1613)
!1620 = !DILocation(line: 282, column: 55, scope: !408, inlinedAt: !1613)
!1621 = !DILocation(line: 282, column: 12, scope: !408, inlinedAt: !1613)
!1622 = !DILocation(line: 0, scope: !383, inlinedAt: !1605)
!1623 = !DILocation(line: 403, column: 17, scope: !383, inlinedAt: !1605)
!1624 = !DILocation(line: 381, column: 40, scope: !160, inlinedAt: !1625)
!1625 = distinct !DILocation(line: 405, column: 26, scope: !374, inlinedAt: !1605)
!1626 = !DILocation(line: 404, column: 5, scope: !383, inlinedAt: !1605)
!1627 = !DILocation(line: 381, column: 24, scope: !160, inlinedAt: !1625)
!1628 = !DILocation(line: 0, scope: !160, inlinedAt: !1625)
!1629 = !DILocation(line: 0, scope: !114, inlinedAt: !1630)
!1630 = distinct !DILocation(line: 381, column: 40, scope: !160, inlinedAt: !1625)
!1631 = !DILocation(line: 0, scope: !121, inlinedAt: !1632)
!1632 = distinct !DILocation(line: 247, column: 12, scope: !114, inlinedAt: !1630)
!1633 = !DILocation(line: 238, column: 18, scope: !121, inlinedAt: !1632)
!1634 = !DILocation(line: 381, column: 38, scope: !160, inlinedAt: !1625)
!1635 = !DILocation(line: 406, column: 34, scope: !374, inlinedAt: !1605)
!1636 = !DILocation(line: 0, scope: !121, inlinedAt: !1637)
!1637 = distinct !DILocation(line: 408, column: 24, scope: !374, inlinedAt: !1605)
!1638 = !DILocation(line: 409, column: 25, scope: !374, inlinedAt: !1605)
!1639 = !DILocation(line: 0, scope: !393, inlinedAt: !1640)
!1640 = distinct !DILocation(line: 410, column: 25, scope: !374, inlinedAt: !1605)
!1641 = !DILocation(line: 218, column: 9, scope: !393, inlinedAt: !1640)
!1642 = !DILocation(line: 223, column: 9, scope: !393, inlinedAt: !1640)
!1643 = !DILocation(line: 410, column: 23, scope: !374, inlinedAt: !1605)
!1644 = !DILocation(line: 0, scope: !1056)
!1645 = !DILocation(line: 600, column: 1, scope: !1042)
!1646 = distinct !DISubprogram(name: "mm_realloc", scope: !3, file: !3, line: 900, type: !1647, scopeLine: 900, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1649)
!1647 = !DISubroutineType(types: !1648)
!1648 = !{!40, !40, !44}
!1649 = !{!1650, !1651, !1652, !1653, !1654}
!1650 = !DILocalVariable(name: "ptr", arg: 1, scope: !1646, file: !3, line: 900, type: !40)
!1651 = !DILocalVariable(name: "size", arg: 2, scope: !1646, file: !3, line: 900, type: !44)
!1652 = !DILocalVariable(name: "block", scope: !1646, file: !3, line: 901, type: !12)
!1653 = !DILocalVariable(name: "copysize", scope: !1646, file: !3, line: 902, type: !44)
!1654 = !DILocalVariable(name: "newptr", scope: !1646, file: !3, line: 903, type: !40)
!1655 = !DILocation(line: 0, scope: !1646)
!1656 = !DILocation(line: 0, scope: !352, inlinedAt: !1657)
!1657 = distinct !DILocation(line: 901, column: 22, scope: !1646)
!1658 = !DILocation(line: 257, column: 35, scope: !352, inlinedAt: !1657)
!1659 = !DILocation(line: 257, column: 12, scope: !352, inlinedAt: !1657)
!1660 = !DILocation(line: 906, column: 14, scope: !1661)
!1661 = distinct !DILexicalBlock(scope: !1646, file: !3, line: 906, column: 9)
!1662 = !DILocation(line: 906, column: 9, scope: !1646)
!1663 = !DILocation(line: 0, scope: !968, inlinedAt: !1664)
!1664 = distinct !DILocation(line: 907, column: 9, scope: !1665)
!1665 = distinct !DILexicalBlock(scope: !1661, file: !3, line: 906, column: 20)
!1666 = !DILocation(line: 878, column: 9, scope: !968, inlinedAt: !1664)
!1667 = !DILocation(line: 0, scope: !352, inlinedAt: !1668)
!1668 = distinct !DILocation(line: 882, column: 22, scope: !968, inlinedAt: !1664)
!1669 = !DILocation(line: 887, column: 26, scope: !968, inlinedAt: !1664)
!1670 = !DILocation(line: 0, scope: !462, inlinedAt: !1671)
!1671 = distinct !DILocation(line: 888, column: 5, scope: !968, inlinedAt: !1664)
!1672 = !DILocation(line: 493, column: 9, scope: !466, inlinedAt: !1671)
!1673 = !DILocation(line: 0, scope: !114, inlinedAt: !1674)
!1674 = distinct !DILocation(line: 493, column: 9, scope: !466, inlinedAt: !1671)
!1675 = !DILocation(line: 0, scope: !121, inlinedAt: !1676)
!1676 = distinct !DILocation(line: 247, column: 12, scope: !114, inlinedAt: !1674)
!1677 = !DILocation(line: 238, column: 18, scope: !121, inlinedAt: !1676)
!1678 = !DILocation(line: 493, column: 25, scope: !466, inlinedAt: !1671)
!1679 = !DILocation(line: 493, column: 9, scope: !462, inlinedAt: !1671)
!1680 = !DILocation(line: 494, column: 46, scope: !479, inlinedAt: !1671)
!1681 = !DILocation(line: 494, column: 34, scope: !479, inlinedAt: !1671)
!1682 = !DILocation(line: 494, column: 44, scope: !479, inlinedAt: !1671)
!1683 = !DILocation(line: 496, column: 5, scope: !479, inlinedAt: !1671)
!1684 = !DILocation(line: 0, scope: !114, inlinedAt: !1685)
!1685 = distinct !DILocation(line: 497, column: 29, scope: !465, inlinedAt: !1671)
!1686 = !DILocation(line: 0, scope: !121, inlinedAt: !1687)
!1687 = distinct !DILocation(line: 247, column: 12, scope: !114, inlinedAt: !1685)
!1688 = !DILocation(line: 0, scope: !222, inlinedAt: !1689)
!1689 = distinct !DILocation(line: 497, column: 17, scope: !465, inlinedAt: !1671)
!1690 = !DILocation(line: 470, column: 19, scope: !229, inlinedAt: !1689)
!1691 = !DILocation(line: 470, column: 9, scope: !222, inlinedAt: !1689)
!1692 = !DILocation(line: 471, column: 19, scope: !232, inlinedAt: !1689)
!1693 = !DILocation(line: 471, column: 9, scope: !222, inlinedAt: !1689)
!1694 = !DILocation(line: 472, column: 19, scope: !235, inlinedAt: !1689)
!1695 = !DILocation(line: 472, column: 9, scope: !222, inlinedAt: !1689)
!1696 = !DILocation(line: 473, column: 19, scope: !238, inlinedAt: !1689)
!1697 = !DILocation(line: 473, column: 9, scope: !222, inlinedAt: !1689)
!1698 = !DILocation(line: 474, column: 19, scope: !241, inlinedAt: !1689)
!1699 = !DILocation(line: 474, column: 9, scope: !222, inlinedAt: !1689)
!1700 = !DILocation(line: 475, column: 19, scope: !244, inlinedAt: !1689)
!1701 = !DILocation(line: 475, column: 9, scope: !222, inlinedAt: !1689)
!1702 = !DILocation(line: 476, column: 19, scope: !247, inlinedAt: !1689)
!1703 = !DILocation(line: 476, column: 9, scope: !222, inlinedAt: !1689)
!1704 = !DILocation(line: 477, column: 19, scope: !250, inlinedAt: !1689)
!1705 = !DILocation(line: 477, column: 9, scope: !222, inlinedAt: !1689)
!1706 = !DILocation(line: 478, column: 19, scope: !253, inlinedAt: !1689)
!1707 = !DILocation(line: 478, column: 9, scope: !222, inlinedAt: !1689)
!1708 = !DILocation(line: 479, column: 19, scope: !256, inlinedAt: !1689)
!1709 = !DILocation(line: 479, column: 9, scope: !222, inlinedAt: !1689)
!1710 = !DILocation(line: 480, column: 19, scope: !259, inlinedAt: !1689)
!1711 = !DILocation(line: 480, column: 9, scope: !222, inlinedAt: !1689)
!1712 = !DILocation(line: 481, column: 19, scope: !262, inlinedAt: !1689)
!1713 = !DILocation(line: 481, column: 9, scope: !222, inlinedAt: !1689)
!1714 = !DILocation(line: 482, column: 19, scope: !265, inlinedAt: !1689)
!1715 = !DILocation(line: 0, scope: !465, inlinedAt: !1671)
!1716 = !DILocation(line: 498, column: 25, scope: !465, inlinedAt: !1671)
!1717 = !DILocation(line: 499, column: 30, scope: !465, inlinedAt: !1671)
!1718 = !DILocation(line: 499, column: 40, scope: !465, inlinedAt: !1671)
!1719 = !DILocation(line: 500, column: 30, scope: !465, inlinedAt: !1671)
!1720 = !DILocation(line: 500, column: 40, scope: !465, inlinedAt: !1671)
!1721 = !DILocation(line: 501, column: 18, scope: !521, inlinedAt: !1671)
!1722 = !DILocation(line: 501, column: 13, scope: !465, inlinedAt: !1671)
!1723 = !DILocation(line: 501, column: 47, scope: !521, inlinedAt: !1671)
!1724 = !DILocation(line: 501, column: 57, scope: !521, inlinedAt: !1671)
!1725 = !DILocation(line: 501, column: 27, scope: !521, inlinedAt: !1671)
!1726 = !DILocation(line: 0, scope: !466, inlinedAt: !1671)
!1727 = !DILocation(line: 911, column: 9, scope: !1646)
!1728 = !DILocation(line: 919, column: 16, scope: !1729)
!1729 = distinct !DILexicalBlock(scope: !1646, file: !3, line: 919, column: 9)
!1730 = !DILocation(line: 919, column: 9, scope: !1646)
!1731 = !DILocation(line: 924, column: 16, scope: !1646)
!1732 = !DILocalVariable(name: "block", arg: 1, scope: !1733, file: !3, line: 348, type: !12)
!1733 = distinct !DISubprogram(name: "get_payload_size", scope: !3, file: !3, line: 348, type: !115, scopeLine: 348, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1734)
!1734 = !{!1732, !1735}
!1735 = !DILocalVariable(name: "asize", scope: !1733, file: !3, line: 349, type: !44)
!1736 = !DILocation(line: 0, scope: !1733, inlinedAt: !1737)
!1737 = distinct !DILocation(line: 924, column: 16, scope: !1646)
!1738 = !DILocation(line: 0, scope: !114, inlinedAt: !1739)
!1739 = distinct !DILocation(line: 349, column: 20, scope: !1733, inlinedAt: !1737)
!1740 = !DILocation(line: 0, scope: !121, inlinedAt: !1741)
!1741 = distinct !DILocation(line: 247, column: 12, scope: !114, inlinedAt: !1739)
!1742 = !DILocation(line: 238, column: 18, scope: !121, inlinedAt: !1741)
!1743 = !DILocation(line: 350, column: 15, scope: !1744, inlinedAt: !1737)
!1744 = distinct !DILexicalBlock(scope: !1733, file: !3, line: 350, column: 9)
!1745 = !DILocation(line: 350, column: 34, scope: !1744, inlinedAt: !1737)
!1746 = !DILocation(line: 925, column: 14, scope: !1747)
!1747 = distinct !DILexicalBlock(scope: !1646, file: !3, line: 925, column: 9)
!1748 = !DILocation(line: 925, column: 9, scope: !1646)
!1749 = !DILocation(line: 928, column: 5, scope: !1646)
!1750 = !DILocation(line: 0, scope: !968, inlinedAt: !1751)
!1751 = distinct !DILocation(line: 931, column: 5, scope: !1646)
!1752 = !DILocation(line: 0, scope: !352, inlinedAt: !1753)
!1753 = distinct !DILocation(line: 882, column: 22, scope: !968, inlinedAt: !1751)
!1754 = !DILocation(line: 887, column: 26, scope: !968, inlinedAt: !1751)
!1755 = !DILocation(line: 0, scope: !462, inlinedAt: !1756)
!1756 = distinct !DILocation(line: 888, column: 5, scope: !968, inlinedAt: !1751)
!1757 = !DILocation(line: 493, column: 9, scope: !466, inlinedAt: !1756)
!1758 = !DILocation(line: 0, scope: !114, inlinedAt: !1759)
!1759 = distinct !DILocation(line: 493, column: 9, scope: !466, inlinedAt: !1756)
!1760 = !DILocation(line: 0, scope: !121, inlinedAt: !1761)
!1761 = distinct !DILocation(line: 247, column: 12, scope: !114, inlinedAt: !1759)
!1762 = !DILocation(line: 238, column: 18, scope: !121, inlinedAt: !1761)
!1763 = !DILocation(line: 493, column: 25, scope: !466, inlinedAt: !1756)
!1764 = !DILocation(line: 493, column: 9, scope: !462, inlinedAt: !1756)
!1765 = !DILocation(line: 494, column: 46, scope: !479, inlinedAt: !1756)
!1766 = !DILocation(line: 494, column: 34, scope: !479, inlinedAt: !1756)
!1767 = !DILocation(line: 494, column: 44, scope: !479, inlinedAt: !1756)
!1768 = !DILocation(line: 496, column: 5, scope: !479, inlinedAt: !1756)
!1769 = !DILocation(line: 0, scope: !114, inlinedAt: !1770)
!1770 = distinct !DILocation(line: 497, column: 29, scope: !465, inlinedAt: !1756)
!1771 = !DILocation(line: 0, scope: !121, inlinedAt: !1772)
!1772 = distinct !DILocation(line: 247, column: 12, scope: !114, inlinedAt: !1770)
!1773 = !DILocation(line: 0, scope: !222, inlinedAt: !1774)
!1774 = distinct !DILocation(line: 497, column: 17, scope: !465, inlinedAt: !1756)
!1775 = !DILocation(line: 470, column: 19, scope: !229, inlinedAt: !1774)
!1776 = !DILocation(line: 470, column: 9, scope: !222, inlinedAt: !1774)
!1777 = !DILocation(line: 471, column: 19, scope: !232, inlinedAt: !1774)
!1778 = !DILocation(line: 471, column: 9, scope: !222, inlinedAt: !1774)
!1779 = !DILocation(line: 472, column: 19, scope: !235, inlinedAt: !1774)
!1780 = !DILocation(line: 472, column: 9, scope: !222, inlinedAt: !1774)
!1781 = !DILocation(line: 473, column: 19, scope: !238, inlinedAt: !1774)
!1782 = !DILocation(line: 473, column: 9, scope: !222, inlinedAt: !1774)
!1783 = !DILocation(line: 474, column: 19, scope: !241, inlinedAt: !1774)
!1784 = !DILocation(line: 474, column: 9, scope: !222, inlinedAt: !1774)
!1785 = !DILocation(line: 475, column: 19, scope: !244, inlinedAt: !1774)
!1786 = !DILocation(line: 475, column: 9, scope: !222, inlinedAt: !1774)
!1787 = !DILocation(line: 476, column: 19, scope: !247, inlinedAt: !1774)
!1788 = !DILocation(line: 476, column: 9, scope: !222, inlinedAt: !1774)
!1789 = !DILocation(line: 477, column: 19, scope: !250, inlinedAt: !1774)
!1790 = !DILocation(line: 477, column: 9, scope: !222, inlinedAt: !1774)
!1791 = !DILocation(line: 478, column: 19, scope: !253, inlinedAt: !1774)
!1792 = !DILocation(line: 478, column: 9, scope: !222, inlinedAt: !1774)
!1793 = !DILocation(line: 479, column: 19, scope: !256, inlinedAt: !1774)
!1794 = !DILocation(line: 479, column: 9, scope: !222, inlinedAt: !1774)
!1795 = !DILocation(line: 480, column: 19, scope: !259, inlinedAt: !1774)
!1796 = !DILocation(line: 480, column: 9, scope: !222, inlinedAt: !1774)
!1797 = !DILocation(line: 481, column: 19, scope: !262, inlinedAt: !1774)
!1798 = !DILocation(line: 481, column: 9, scope: !222, inlinedAt: !1774)
!1799 = !DILocation(line: 482, column: 19, scope: !265, inlinedAt: !1774)
!1800 = !DILocation(line: 0, scope: !465, inlinedAt: !1756)
!1801 = !DILocation(line: 498, column: 25, scope: !465, inlinedAt: !1756)
!1802 = !DILocation(line: 499, column: 30, scope: !465, inlinedAt: !1756)
!1803 = !DILocation(line: 499, column: 40, scope: !465, inlinedAt: !1756)
!1804 = !DILocation(line: 500, column: 30, scope: !465, inlinedAt: !1756)
!1805 = !DILocation(line: 500, column: 40, scope: !465, inlinedAt: !1756)
!1806 = !DILocation(line: 501, column: 18, scope: !521, inlinedAt: !1756)
!1807 = !DILocation(line: 501, column: 13, scope: !465, inlinedAt: !1756)
!1808 = !DILocation(line: 501, column: 47, scope: !521, inlinedAt: !1756)
!1809 = !DILocation(line: 501, column: 57, scope: !521, inlinedAt: !1756)
!1810 = !DILocation(line: 501, column: 27, scope: !521, inlinedAt: !1756)
!1811 = !DILocation(line: 0, scope: !466, inlinedAt: !1756)
!1812 = !DILocation(line: 933, column: 5, scope: !1646)
!1813 = !DILocation(line: 934, column: 1, scope: !1646)
!1814 = !DISubprogram(name: "mem_memcpy", scope: !292, file: !292, line: 113, type: !1815, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !295)
!1815 = !DISubroutineType(types: !1816)
!1816 = !{!40, !40, !1817, !44}
!1817 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1818, size: 64)
!1818 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!1819 = distinct !DISubprogram(name: "mm_calloc", scope: !3, file: !3, line: 944, type: !1820, scopeLine: 944, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1822)
!1820 = !DISubroutineType(types: !1821)
!1821 = !{!40, !44, !44}
!1822 = !{!1823, !1824, !1825, !1826}
!1823 = !DILocalVariable(name: "elements", arg: 1, scope: !1819, file: !3, line: 944, type: !44)
!1824 = !DILocalVariable(name: "size", arg: 2, scope: !1819, file: !3, line: 944, type: !44)
!1825 = !DILocalVariable(name: "bp", scope: !1819, file: !3, line: 945, type: !40)
!1826 = !DILocalVariable(name: "asize", scope: !1819, file: !3, line: 946, type: !44)
!1827 = !DILocation(line: 0, scope: !1819)
!1828 = !DILocation(line: 946, column: 29, scope: !1819)
!1829 = !DILocation(line: 948, column: 18, scope: !1830)
!1830 = distinct !DILexicalBlock(scope: !1819, file: !3, line: 948, column: 9)
!1831 = !DILocation(line: 948, column: 23, scope: !1830)
!1832 = !DILocation(line: 951, column: 9, scope: !1819)
!1833 = !DILocation(line: 956, column: 10, scope: !1819)
!1834 = !DILocation(line: 957, column: 12, scope: !1835)
!1835 = distinct !DILexicalBlock(scope: !1819, file: !3, line: 957, column: 9)
!1836 = !DILocation(line: 957, column: 9, scope: !1819)
!1837 = !DILocation(line: 962, column: 5, scope: !1819)
!1838 = !DILocation(line: 964, column: 5, scope: !1819)
!1839 = !DILocation(line: 965, column: 1, scope: !1819)
!1840 = !DISubprogram(name: "mem_memset", scope: !292, file: !292, line: 122, type: !1841, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !295)
!1841 = !DISubroutineType(types: !1842)
!1842 = !{!40, !40, !84, !44}
