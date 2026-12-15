.class public final Lbr/com/thomas/assistente/CheckCircleView;
.super Landroid/view/View;
.source "CheckCircleView.kt"

.method public constructor <init>(Landroid/content/Context;)V
    .locals 12
    :try_start_init
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V
    const/4 v0, 0x0
    invoke-virtual {p0, v0}, Landroid/view/View;->setWillNotDraw(Z)V
    :try_end_init
    .catch Ljava/lang/Throwable; {:try_start_init .. :try_end_init} :catch_init
    return-void
    :catch_init
    move-exception v0
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 12
    :try_start_draw
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V
    new-instance v0, Landroid/graphics/Paint;
    const/4 v1, 0x1
    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
    const v1, 0xff1cff6b
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v1
    iget v1, v1, Landroid/util/DisplayMetrics;->density:F
    const/high16 v2, 0x40400000    # 3.0f
    mul-float v2, v2, v1
    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I
    move-result v2
    int-to-float v2, v2
    const/high16 v3, 0x40000000    # 2.0f
    div-float/2addr v2, v3
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I
    move-result v3
    int-to-float v3, v3
    const/high16 v4, 0x40000000    # 2.0f
    div-float/2addr v3, v4
    const/high16 v4, 0x41600000    # 14.0f
    mul-float v4, v4, v1
    move v5, v2
    move v6, v3
    move v7, v4
    invoke-virtual {p1, v5, v6, v7, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
    new-instance v8, Landroid/graphics/Path;
    invoke-direct {v8}, Landroid/graphics/Path;-><init>()V
    const/high16 v9, 0x3f000000    # 0.5f
    mul-float v9, v9, v1
    const/high16 v10, 0x3f000000    # 0.5f
    mul-float v10, v10, v1
    sub-float v9, v2, v9
    add-float v10, v3, v10
    invoke-virtual {v8, v9, v10}, Landroid/graphics/Path;->moveTo(FF)V
    const/high16 v9, 0x40800000    # 4.0f
    mul-float v9, v9, v1
    sub-float v9, v2, v9
    const/high16 v10, 0x40800000    # 4.0f
    mul-float v10, v10, v1
    add-float v10, v3, v10
    invoke-virtual {v8, v9, v10}, Landroid/graphics/Path;->lineTo(FF)V
    const/high16 v9, 0x40a00000    # 5.0f
    mul-float v9, v9, v1
    add-float v9, v2, v9
    const/high16 v10, 0x40c00000    # 6.0f
    mul-float v10, v10, v1
    sub-float v10, v3, v10
    invoke-virtual {v8, v9, v10}, Landroid/graphics/Path;->lineTo(FF)V
    sget-object v9, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;
    invoke-virtual {v0, v9}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V
    sget-object v9, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;
    invoke-virtual {v0, v9}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V
    invoke-virtual {p1, v8, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V
    :try_end_draw
    .catch Ljava/lang/Throwable; {:try_start_draw .. :try_end_draw} :catch_draw
    return-void
    :catch_draw
    move-exception v0
    return-void
.end method
