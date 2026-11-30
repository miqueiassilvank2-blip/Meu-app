.class public final Lbr/com/thomas/assistente/MainActivity$showEqualizerScreen$curve$1;
.super Landroid/view/View;
.source "MainActivity.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lbr/com/thomas/assistente/MainActivity;->showEqualizerScreen()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMainActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainActivity.kt\nbr/com/thomas/assistente/MainActivity$showEqualizerScreen$curve$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,6841:1\n1573#2:6842\n1604#2,4:6843\n*S KotlinDebug\n*F\n+ 1 MainActivity.kt\nbr/com/thomas/assistente/MainActivity$showEqualizerScreen$curve$1\n*L\n6352#1:6842\n6352#1:6843,4\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001d\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0014R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0008"
    }
    d2 = {
        "br/com/thomas/assistente/MainActivity$showEqualizerScreen$curve$1",
        "Landroid/view/View;",
        "line",
        "Landroid/graphics/Paint;",
        "onDraw",
        "",
        "canvas",
        "Landroid/graphics/Canvas;",
        "app_debug"
    }
    k = 0x1
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $levels:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $rangeMax:I

.field final synthetic $rangeMin:I

.field private final line:Landroid/graphics/Paint;

.field final synthetic this$0:Lbr/com/thomas/assistente/MainActivity;


# direct methods
.method constructor <init>(Lbr/com/thomas/assistente/MainActivity;Ljava/util/List;II)V
    .locals 2
    .param p1, "$receiver"    # Lbr/com/thomas/assistente/MainActivity;
    .param p2, "$levels"    # Ljava/util/List;
    .param p3, "$rangeMax"    # I
    .param p4, "$rangeMin"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lbr/com/thomas/assistente/MainActivity;",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;II)V"
        }
    .end annotation

    iput-object p1, p0, Lbr/com/thomas/assistente/MainActivity$showEqualizerScreen$curve$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    iput-object p2, p0, Lbr/com/thomas/assistente/MainActivity$showEqualizerScreen$curve$1;->$levels:Ljava/util/List;

    iput p3, p0, Lbr/com/thomas/assistente/MainActivity$showEqualizerScreen$curve$1;->$rangeMax:I

    iput p4, p0, Lbr/com/thomas/assistente/MainActivity$showEqualizerScreen$curve$1;->$rangeMin:I

    .line 6341
    move-object v0, p1

    check-cast v0, Landroid/content/Context;

    invoke-direct {p0, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 6342
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lbr/com/thomas/assistente/MainActivity$showEqualizerScreen$curve$1;->line:Landroid/graphics/Paint;

    .line 6341
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 27
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "canvas"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 6344
    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 6345
    iget-object v2, v0, Lbr/com/thomas/assistente/MainActivity$showEqualizerScreen$curve$1;->$levels:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    return-void

    .line 6346
    :cond_0
    iget-object v2, v0, Lbr/com/thomas/assistente/MainActivity$showEqualizerScreen$curve$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    const/16 v3, 0x8

    invoke-static {v2, v3}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v2

    int-to-float v2, v2

    .line 6347
    .local v2, "left":F
    invoke-virtual {v0}, Lbr/com/thomas/assistente/MainActivity$showEqualizerScreen$curve$1;->getWidth()I

    move-result v4

    int-to-float v4, v4

    iget-object v5, v0, Lbr/com/thomas/assistente/MainActivity$showEqualizerScreen$curve$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v5, v3}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v4, v5

    .line 6348
    .local v4, "right":F
    iget-object v5, v0, Lbr/com/thomas/assistente/MainActivity$showEqualizerScreen$curve$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v5, v3}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v5

    int-to-float v7, v5

    .line 6349
    .local v7, "top":F
    invoke-virtual {v0}, Lbr/com/thomas/assistente/MainActivity$showEqualizerScreen$curve$1;->getHeight()I

    move-result v5

    int-to-float v5, v5

    iget-object v6, v0, Lbr/com/thomas/assistente/MainActivity$showEqualizerScreen$curve$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v6, v3}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v3

    int-to-float v3, v3

    sub-float v8, v5, v3

    .line 6350
    .local v8, "bottom":F
    add-float v3, v7, v8

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v3, v5

    .line 6351
    .local v3, "mid":F
    iget v6, v0, Lbr/com/thomas/assistente/MainActivity$showEqualizerScreen$curve$1;->$rangeMax:I

    iget v9, v0, Lbr/com/thomas/assistente/MainActivity$showEqualizerScreen$curve$1;->$rangeMin:I

    sub-int/2addr v6, v9

    const/4 v9, 0x1

    invoke-static {v6, v9}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v10

    .line 6352
    .local v10, "range":I
    iget-object v6, v0, Lbr/com/thomas/assistente/MainActivity$showEqualizerScreen$curve$1;->$levels:Ljava/util/List;

    check-cast v6, Ljava/lang/Iterable;

    .local v6, "$this$mapIndexed\\1":Ljava/lang/Iterable;
    iget-object v11, v0, Lbr/com/thomas/assistente/MainActivity$showEqualizerScreen$curve$1;->$levels:Ljava/util/List;

    iget v12, v0, Lbr/com/thomas/assistente/MainActivity$showEqualizerScreen$curve$1;->$rangeMin:I

    const/4 v13, 0x0

    .line 6842
    .local v13, "$i$f$mapIndexed\\1\\6352":I
    new-instance v14, Ljava/util/ArrayList;

    const/16 v15, 0xa

    invoke-static {v6, v15}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v15

    invoke-direct {v14, v15}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v14, Ljava/util/Collection;

    .local v14, "destination\\2":Ljava/util/Collection;
    move-object v15, v6

    .local v15, "$this$mapIndexedTo\\2":Ljava/lang/Iterable;
    const/16 v16, 0x0

    .line 6843
    .local v16, "$i$f$mapIndexedTo\\2\\6842":I
    const/16 v17, 0x0

    .line 6844
    .local v17, "index\\2":I
    invoke-interface {v15}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v18

    :goto_0
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->hasNext()Z

    move-result v19

    if-eqz v19, :cond_3

    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v19

    .line 6845
    .local v19, "item\\2":Ljava/lang/Object;
    add-int/lit8 v20, v17, 0x1

    .end local v17    # "index\\2":I
    .local v20, "index\\2":I
    if-gez v17, :cond_1

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_1
    move-object/from16 v21, v19

    check-cast v21, Ljava/lang/Number;

    invoke-virtual/range {v21 .. v21}, Ljava/lang/Number;->intValue()I

    move-result v21

    .local v17, "index\\3":I
    .local v21, "level\\3":I
    const/16 v22, 0x0

    .line 6353
    .local v22, "$i$a$-mapIndexed-MainActivity$showEqualizerScreen$curve$1$onDraw$points$1\\3\\6845\\0":I
    move/from16 v23, v5

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v5

    if-ne v5, v9, :cond_2

    add-float v5, v2, v4

    div-float v5, v5, v23

    move/from16 v24, v9

    move/from16 v9, v17

    goto :goto_1

    .line 6354
    :cond_2
    sub-float v5, v4, v2

    move/from16 v24, v9

    move/from16 v9, v17

    .end local v17    # "index\\3":I
    .local v9, "index\\3":I
    int-to-float v1, v9

    mul-float/2addr v5, v1

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    int-to-float v1, v1

    div-float/2addr v5, v1

    add-float/2addr v5, v2

    .line 6353
    :goto_1
    nop

    .line 6355
    .local v5, "x\\3":F
    sub-int v1, v21, v12

    int-to-float v1, v1

    move/from16 v17, v1

    int-to-float v1, v10

    div-float v1, v17, v1

    sub-float v17, v8, v7

    mul-float v1, v1, v17

    sub-float v1, v8, v1

    .line 6356
    .local v1, "y\\3":F
    move/from16 v17, v1

    .end local v1    # "y\\3":F
    .local v17, "y\\3":F
    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    move/from16 v25, v2

    .end local v2    # "left":F
    .local v25, "left":F
    invoke-static/range {v17 .. v17}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    .line 6845
    .end local v5    # "x\\3":F
    .end local v9    # "index\\3":I
    .end local v17    # "y\\3":F
    .end local v21    # "level\\3":I
    .end local v22    # "$i$a$-mapIndexed-MainActivity$showEqualizerScreen$curve$1$onDraw$points$1\\3\\6845\\0":I
    invoke-interface {v14, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v1, p1

    move/from16 v17, v20

    move/from16 v5, v23

    move/from16 v9, v24

    move/from16 v2, v25

    goto :goto_0

    .line 6846
    .end local v19    # "item\\2":Ljava/lang/Object;
    .end local v20    # "index\\2":I
    .end local v25    # "left":F
    .restart local v2    # "left":F
    .local v17, "index\\2":I
    :cond_3
    move/from16 v25, v2

    move/from16 v24, v9

    .end local v2    # "left":F
    .end local v14    # "destination\\2":Ljava/util/Collection;
    .end local v15    # "$this$mapIndexedTo\\2":Ljava/lang/Iterable;
    .end local v16    # "$i$f$mapIndexedTo\\2\\6842":I
    .end local v17    # "index\\2":I
    .restart local v25    # "left":F
    move-object v1, v14

    check-cast v1, Ljava/util/List;

    .line 6842
    nop

    .line 6352
    .end local v6    # "$this$mapIndexed\\1":Ljava/lang/Iterable;
    .end local v13    # "$i$f$mapIndexed\\1\\6352":I
    move-object v9, v1

    .line 6358
    .local v9, "points":Ljava/util/List;
    iget-object v1, v0, Lbr/com/thomas/assistente/MainActivity$showEqualizerScreen$curve$1;->line:Landroid/graphics/Paint;

    const v2, 0x55777780

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 6359
    iget-object v1, v0, Lbr/com/thomas/assistente/MainActivity$showEqualizerScreen$curve$1;->line:Landroid/graphics/Paint;

    iget-object v2, v0, Lbr/com/thomas/assistente/MainActivity$showEqualizerScreen$curve$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    move/from16 v5, v24

    invoke-static {v2, v5}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 6360
    iget-object v6, v0, Lbr/com/thomas/assistente/MainActivity$showEqualizerScreen$curve$1;->line:Landroid/graphics/Paint;

    move v5, v3

    move-object/from16 v1, p1

    move/from16 v2, v25

    .end local v25    # "left":F
    .restart local v2    # "left":F
    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 6361
    new-instance v5, Landroid/graphics/Path;

    invoke-direct {v5}, Landroid/graphics/Path;-><init>()V

    move-object v11, v5

    .local v11, "$this$onDraw_u24lambda_u241\\4":Landroid/graphics/Path;
    const/4 v6, 0x0

    .line 6362
    .local v6, "$i$a$-apply-MainActivity$showEqualizerScreen$curve$1$onDraw$path$1\\4\\6361\\0":I
    invoke-static {v9}, Lkotlin/collections/CollectionsKt;->first(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lkotlin/Pair;

    invoke-virtual {v12}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Number;

    invoke-virtual {v12}, Ljava/lang/Number;->floatValue()F

    move-result v12

    invoke-static {v9}, Lkotlin/collections/CollectionsKt;->first(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lkotlin/Pair;

    invoke-virtual {v13}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Number;

    invoke-virtual {v13}, Ljava/lang/Number;->floatValue()F

    move-result v13

    invoke-virtual {v11, v12, v13}, Landroid/graphics/Path;->moveTo(FF)V

    .line 6363
    const/4 v12, 0x0

    .local v12, "index\\4":I
    invoke-static {v9}, Lkotlin/collections/CollectionsKt;->getLastIndex(Ljava/util/List;)I

    move-result v13

    :goto_2
    if-ge v12, v13, :cond_4

    .line 6364
    invoke-interface {v9, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    move-object/from16 v18, v14

    check-cast v18, Lkotlin/Pair;

    .line 6365
    .local v18, "first\\4":Lkotlin/Pair;
    add-int/lit8 v14, v12, 0x1

    invoke-interface {v9, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    move-object/from16 v19, v14

    check-cast v19, Lkotlin/Pair;

    .line 6366
    .local v19, "second\\4":Lkotlin/Pair;
    invoke-virtual/range {v19 .. v19}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Number;

    invoke-virtual {v14}, Ljava/lang/Number;->floatValue()F

    move-result v14

    invoke-virtual/range {v18 .. v18}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Number;

    invoke-virtual {v15}, Ljava/lang/Number;->floatValue()F

    move-result v15

    sub-float/2addr v14, v15

    const/high16 v15, 0x40400000    # 3.0f

    div-float v20, v14, v15

    .line 6367
    .local v20, "dx\\4":F
    invoke-virtual/range {v18 .. v18}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Number;

    invoke-virtual {v14}, Ljava/lang/Number;->floatValue()F

    move-result v14

    add-float v14, v14, v20

    invoke-virtual/range {v18 .. v18}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Number;

    invoke-virtual {v15}, Ljava/lang/Number;->floatValue()F

    move-result v15

    invoke-virtual/range {v19 .. v19}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Ljava/lang/Number;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Number;->floatValue()F

    move-result v16

    sub-float v16, v16, v20

    invoke-virtual/range {v19 .. v19}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Ljava/lang/Number;

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Number;->floatValue()F

    move-result v17

    .line 6368
    invoke-virtual/range {v19 .. v19}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v21

    check-cast v21, Ljava/lang/Number;

    invoke-virtual/range {v21 .. v21}, Ljava/lang/Number;->floatValue()F

    move-result v21

    invoke-virtual/range {v19 .. v19}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v22

    check-cast v22, Ljava/lang/Number;

    invoke-virtual/range {v22 .. v22}, Ljava/lang/Number;->floatValue()F

    move-result v22

    .line 6367
    move/from16 v26, v22

    move/from16 v22, v12

    move v12, v14

    move/from16 v14, v16

    move/from16 v16, v21

    move/from16 v21, v13

    move v13, v15

    move/from16 v15, v17

    move/from16 v17, v26

    .end local v12    # "index\\4":I
    .local v22, "index\\4":I
    invoke-virtual/range {v11 .. v17}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 6363
    .end local v18    # "first\\4":Lkotlin/Pair;
    .end local v19    # "second\\4":Lkotlin/Pair;
    .end local v20    # "dx\\4":F
    add-int/lit8 v12, v22, 0x1

    move/from16 v13, v21

    .end local v22    # "index\\4":I
    .restart local v12    # "index\\4":I
    goto/16 :goto_2

    :cond_4
    move/from16 v22, v12

    .line 6370
    .end local v12    # "index\\4":I
    nop

    .line 6361
    .end local v6    # "$i$a$-apply-MainActivity$showEqualizerScreen$curve$1$onDraw$path$1\\4\\6361\\0":I
    .end local v11    # "$this$onDraw_u24lambda_u241\\4":Landroid/graphics/Path;
    nop

    .line 6371
    .local v5, "path":Landroid/graphics/Path;
    new-instance v6, Landroid/graphics/Path;

    invoke-direct {v6, v5}, Landroid/graphics/Path;-><init>(Landroid/graphics/Path;)V

    .line 6372
    .local v6, "fill":Landroid/graphics/Path;
    invoke-static {v9}, Lkotlin/collections/CollectionsKt;->last(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lkotlin/Pair;

    invoke-virtual {v11}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Number;

    invoke-virtual {v11}, Ljava/lang/Number;->floatValue()F

    move-result v11

    invoke-virtual {v6, v11, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 6373
    invoke-static {v9}, Lkotlin/collections/CollectionsKt;->first(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lkotlin/Pair;

    invoke-virtual {v11}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Number;

    invoke-virtual {v11}, Ljava/lang/Number;->floatValue()F

    move-result v11

    invoke-virtual {v6, v11, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 6374
    invoke-virtual {v6}, Landroid/graphics/Path;->close()V

    .line 6375
    iget-object v11, v0, Lbr/com/thomas/assistente/MainActivity$showEqualizerScreen$curve$1;->line:Landroid/graphics/Paint;

    sget-object v12, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 6376
    iget-object v11, v0, Lbr/com/thomas/assistente/MainActivity$showEqualizerScreen$curve$1;->line:Landroid/graphics/Paint;

    sget-object v12, Lbr/com/thomas/assistente/AppTheme;->INSTANCE:Lbr/com/thomas/assistente/AppTheme;

    iget-object v13, v0, Lbr/com/thomas/assistente/MainActivity$showEqualizerScreen$curve$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    check-cast v13, Landroid/content/Context;

    invoke-virtual {v12, v13}, Lbr/com/thomas/assistente/AppTheme;->accent(Landroid/content/Context;)I

    move-result v12

    const v13, 0xffffff

    and-int/2addr v12, v13

    const/high16 v13, 0x33000000

    or-int/2addr v12, v13

    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 6377
    iget-object v11, v0, Lbr/com/thomas/assistente/MainActivity$showEqualizerScreen$curve$1;->line:Landroid/graphics/Paint;

    invoke-virtual {v1, v6, v11}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 6378
    iget-object v11, v0, Lbr/com/thomas/assistente/MainActivity$showEqualizerScreen$curve$1;->line:Landroid/graphics/Paint;

    sget-object v12, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 6379
    iget-object v11, v0, Lbr/com/thomas/assistente/MainActivity$showEqualizerScreen$curve$1;->line:Landroid/graphics/Paint;

    iget-object v12, v0, Lbr/com/thomas/assistente/MainActivity$showEqualizerScreen$curve$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    const/4 v13, 0x3

    invoke-static {v12, v13}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v12

    int-to-float v12, v12

    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 6380
    iget-object v11, v0, Lbr/com/thomas/assistente/MainActivity$showEqualizerScreen$curve$1;->line:Landroid/graphics/Paint;

    sget-object v12, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 6381
    iget-object v11, v0, Lbr/com/thomas/assistente/MainActivity$showEqualizerScreen$curve$1;->line:Landroid/graphics/Paint;

    sget-object v12, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 6382
    iget-object v11, v0, Lbr/com/thomas/assistente/MainActivity$showEqualizerScreen$curve$1;->line:Landroid/graphics/Paint;

    sget-object v12, Lbr/com/thomas/assistente/AppTheme;->INSTANCE:Lbr/com/thomas/assistente/AppTheme;

    iget-object v13, v0, Lbr/com/thomas/assistente/MainActivity$showEqualizerScreen$curve$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    check-cast v13, Landroid/content/Context;

    invoke-virtual {v12, v13}, Lbr/com/thomas/assistente/AppTheme;->accent(Landroid/content/Context;)I

    move-result v12

    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 6383
    iget-object v11, v0, Lbr/com/thomas/assistente/MainActivity$showEqualizerScreen$curve$1;->line:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v11}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 6384
    return-void
.end method
