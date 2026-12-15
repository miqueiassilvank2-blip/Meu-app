.class public final Lbr/com/thomas/assistente/BarIconView;
.super Landroid/widget/TextView;

.source "BarIconView.kt"

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    invoke-direct {p0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 12
    :try_start_draw
    if-eqz p1, :draw_super
    new-instance v0, Landroid/graphics/Paint;
    const/4 v1, 0x1
    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
    const/high16 v1, 0x40000000    # 2.0f
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V
    invoke-virtual {p0}, Landroid/widget/TextView;->getCurrentTextColor()I
    move-result v1
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V
    invoke-virtual {p0}, Landroid/widget/TextView;->getWidth()I
    move-result v1
    int-to-float v1, v1
    const/high16 v2, 0x40000000    # 2.0f
    div-float/2addr v1, v2
    invoke-virtual {p0}, Landroid/widget/TextView;->getLineCount()I
    move-result v2
    const/4 v3, 0x1
    if-le v2, v3, :draw_center_icon
    const/high16 v2, 0x41900000    # 18.0f
    goto :draw_circle
    :draw_center_icon
    invoke-virtual {p0}, Landroid/widget/TextView;->getHeight()I
    move-result v2
    int-to-float v2, v2
    const/high16 v3, 0x40000000    # 2.0f
    div-float/2addr v2, v3
    :draw_circle
    const/high16 v3, 0x41800000    # 16.0f
    invoke-virtual {p1, v1, v2, v3, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
    :draw_super
    invoke-super {p0, p1}, Landroid/widget/TextView;->onDraw(Landroid/graphics/Canvas;)V
    :try_end_draw
    .catch Ljava/lang/Throwable; {:try_start_draw .. :try_end_draw} :draw_catch
    return-void
    :draw_catch
    move-exception v0
    invoke-super {p0, p1}, Landroid/widget/TextView;->onDraw(Landroid/graphics/Canvas;)V
    return-void
.end method
