.class public final Lbr/com/thomas/assistente/EyeOffView;
.super Landroid/view/View;
.source "EyeOffView.kt"

.field private paint:Landroid/graphics/Paint;

.method public constructor <init>(Landroid/content/Context;)V
    .locals 3
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V
    :try_start_eye_init
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V
    const v1, 0xff2ee6a6
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v1
    iget v1, v1, Landroid/util/DisplayMetrics;->density:F
    const/high16 v2, 0x40000000    # 2.0f
    mul-float/2addr v1, v2
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V
    iput-object v0, p0, Lbr/com/thomas/assistente/EyeOffView;->paint:Landroid/graphics/Paint;
    :try_end_eye_init
    .catch Ljava/lang/Throwable; {:try_start_eye_init .. :try_end_eye_init} :eye_init_catch
    return-void
    :eye_init_catch
    move-exception v0
    return-void
.end method

.method protected onMeasure(II)V
    .locals 4
    const/16 v0, 0x1c
    move v1, v0
    :try_start_eye_measure
    invoke-virtual {p0}, Lbr/com/thomas/assistente/EyeOffView;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v2
    iget v2, v2, Landroid/util/DisplayMetrics;->density:F
    int-to-float v3, v0
    mul-float/2addr v3, v2
    float-to-int v3, v3
    move v0, v3
    move v1, v3
    invoke-virtual {p0, v0, v1}, Lbr/com/thomas/assistente/EyeOffView;->setMeasuredDimension(II)V
    :try_end_eye_measure
    .catch Ljava/lang/Throwable; {:try_start_eye_measure .. :try_end_eye_measure} :eye_measure_catch
    return-void
    :eye_measure_catch
    move-exception v2
    invoke-virtual {p0, v0, v1}, Lbr/com/thomas/assistente/EyeOffView;->setMeasuredDimension(II)V
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 8
    :try_start_eye_draw
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V
    iget-object v0, p0, Lbr/com/thomas/assistente/EyeOffView;->paint:Landroid/graphics/Paint;
    if-eqz v0, :eye_draw_done
    invoke-virtual {p0}, Lbr/com/thomas/assistente/EyeOffView;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v1
    iget v1, v1, Landroid/util/DisplayMetrics;->density:F
    const/high16 v2, 0x40400000    # 3.0f
    mul-float v2, v2, v1
    const/high16 v3, 0x40e00000    # 7.0f
    mul-float v3, v3, v1
    const/high16 v4, 0x41c80000    # 25.0f
    mul-float v4, v4, v1
    const/high16 v5, 0x41a80000    # 21.0f
    mul-float v5, v5, v1
    new-instance v6, Landroid/graphics/RectF;
    invoke-direct {v6, v2, v3, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V
    invoke-virtual {p1, v6, v0}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V
    const/high16 v6, 0x41600000    # 14.0f
    mul-float v6, v6, v1
    const/high16 v7, 0x40400000    # 3.0f
    mul-float/2addr v7, v1
    invoke-virtual {p1, v6, v6, v7, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
    const/high16 v2, 0x40a00000    # 5.0f
    mul-float v2, v2, v1
    const/high16 v3, 0x41b80000    # 23.0f
    mul-float/2addr v3, v1
    move-object v1, p1
    move v4, v2
    move v5, v3
    move v6, v0
    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
    :eye_draw_done
    :try_end_eye_draw
    .catch Ljava/lang/Throwable; {:try_start_eye_draw .. :try_end_eye_draw} :eye_draw_catch
    return-void
    :eye_draw_catch
    move-exception v0
    return-void
.end method
