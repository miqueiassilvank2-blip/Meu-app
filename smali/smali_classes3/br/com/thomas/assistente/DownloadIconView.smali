.class public final Lbr/com/thomas/assistente/DownloadIconView;
.super Landroid/view/View;
.source "DownloadIconView.java"

.field private paint:Landroid/graphics/Paint;

.method public constructor <init>(Landroid/content/Context;)V
    .locals 12
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V
    :try_start_0
    new-instance v0, Landroid/graphics/Paint;
    const/4 v1, 0x3
    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V
    iput-object v0, p0, Lbr/com/thomas/assistente/DownloadIconView;->paint:Landroid/graphics/Paint;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    return-void
    :catch_0
    move-exception v0
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 12
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V
    :try_start_0
    invoke-virtual {p0}, Lbr/com/thomas/assistente/DownloadIconView;->getWidth()I
    move-result v0
    int-to-float v0, v0
    invoke-virtual {p0}, Lbr/com/thomas/assistente/DownloadIconView;->getHeight()I
    move-result v1
    int-to-float v1, v1
    iget-object v2, p0, Lbr/com/thomas/assistente/DownloadIconView;->paint:Landroid/graphics/Paint;
    const v3, 0xff06231c
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V
    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
    const v3, 0x3d8930a3    # 0.067f
    mul-float v3, v3, v0
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V
    sget-object v3, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V
    sget-object v3, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V
    const v3, 0x3f000000    # 0.5f
    mul-float v3, v3, v0
    const v4, 0x3ea8f5c3    # 0.33f
    mul-float v4, v4, v1
    const v5, 0x3f19999a    # 0.6f
    mul-float v5, v5, v1
    move-object v6, p1
    move v7, v3
    move v8, v4
    move v9, v3
    move v10, v5
    move-object v11, v2
    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
    const v4, 0x3ed4fdf4    # 0.416f
    mul-float v4, v4, v0
    const v6, 0x3ef5c28f    # 0.48f
    mul-float v6, v6, v1
    move v7, v4
    move v8, v6
    move v9, v3
    move v10, v5
    move-object v11, v2
    move-object v6, p1
    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
    const v4, 0x3f1cac08    # 0.612f
    mul-float v4, v4, v0
    move v7, v4
    const v8, 0x3ef5c28f    # 0.48f
    mul-float v8, v8, v1
    move v9, v3
    move v10, v5
    move-object v11, v2
    move-object v6, p1
    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
    new-instance v4, Landroid/graphics/Path;
    invoke-direct {v4}, Landroid/graphics/Path;-><init>()V
    const v6, 0x3ea66666    # 0.325f
    mul-float v6, v6, v0
    const v7, 0x3f133333    # 0.575f
    mul-float v7, v7, v1
    invoke-virtual {v4, v6, v7}, Landroid/graphics/Path;->moveTo(FF)V
    const v8, 0x3f000000    # 0.5f
    mul-float v8, v8, v0
    const v9, 0x3f23d70a    # 0.64f
    mul-float v9, v9, v1
    invoke-virtual {v4, v6, v9}, Landroid/graphics/Path;->lineTo(FF)V
    const v10, 0x3f1eb852    # 0.62f
    mul-float v10, v10, v1
    const v11, 0x3ebd70a4    # 0.37f
    mul-float v11, v11, v0
    const v7, 0x3f303127    # 0.688f
    mul-float v7, v7, v1
    invoke-virtual {v4, v6, v7, v11, v7}, Landroid/graphics/Path;->quadTo(FFFF)V
    const v6, 0x3f28f5c3    # 0.66f
    mul-float v6, v6, v0
    invoke-virtual {v4, v6, v7}, Landroid/graphics/Path;->lineTo(FF)V
    const v6, 0x3f343958    # 0.704f
    mul-float v6, v6, v0
    invoke-virtual {v4, v6, v7, v6, v9}, Landroid/graphics/Path;->quadTo(FFFF)V
    const v7, 0x3f133333    # 0.575f
    mul-float v7, v7, v1
    invoke-virtual {v4, v6, v7}, Landroid/graphics/Path;->lineTo(FF)V
    invoke-virtual {p1, v4, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    return-void
    :catch_0
    move-exception v0
    return-void
.end method
