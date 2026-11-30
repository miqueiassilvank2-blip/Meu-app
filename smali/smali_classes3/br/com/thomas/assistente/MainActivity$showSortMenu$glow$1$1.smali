.class public final Lbr/com/thomas/assistente/MainActivity$showSortMenu$glow$1$1;
.super Landroid/graphics/drawable/Drawable;
.source "MainActivity.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lbr/com/thomas/assistente/MainActivity;->showSortMenu()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000/\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016J\u0010\u0010\u0008\u001a\u00020\u00052\u0006\u0010\t\u001a\u00020\nH\u0016J\u0012\u0010\u000b\u001a\u00020\u00052\u0008\u0010\u000c\u001a\u0004\u0018\u00010\rH\u0016J\u0008\u0010\u000e\u001a\u00020\nH\u0016R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000f"
    }
    d2 = {
        "br/com/thomas/assistente/MainActivity$showSortMenu$glow$1$1",
        "Landroid/graphics/drawable/Drawable;",
        "paint",
        "Landroid/graphics/Paint;",
        "draw",
        "",
        "canvas",
        "Landroid/graphics/Canvas;",
        "setAlpha",
        "alpha",
        "",
        "setColorFilter",
        "filter",
        "Landroid/graphics/ColorFilter;",
        "getOpacity",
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
.field private final paint:Landroid/graphics/Paint;

.field final synthetic this$0:Lbr/com/thomas/assistente/MainActivity;


# direct methods
.method constructor <init>(Lbr/com/thomas/assistente/MainActivity;)V
    .locals 2
    .param p1, "$receiver"    # Lbr/com/thomas/assistente/MainActivity;

    iput-object p1, p0, Lbr/com/thomas/assistente/MainActivity$showSortMenu$glow$1$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    .line 1779
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 1780
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lbr/com/thomas/assistente/MainActivity$showSortMenu$glow$1$1;->paint:Landroid/graphics/Paint;

    .line 1779
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 9
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    const-string v0, "canvas"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1782
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$showSortMenu$glow$1$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    const/16 v1, 0xc

    invoke-static {v0, v1}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v0

    int-to-float v0, v0

    .line 1783
    .local v0, "inset":F
    new-instance v1, Landroid/graphics/RectF;

    invoke-virtual {p0}, Lbr/com/thomas/assistente/MainActivity$showSortMenu$glow$1$1;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    add-float/2addr v2, v0

    invoke-virtual {p0}, Lbr/com/thomas/assistente/MainActivity$showSortMenu$glow$1$1;->getBounds()Landroid/graphics/Rect;

    move-result-object v3

    iget v3, v3, Landroid/graphics/Rect;->top:I

    int-to-float v3, v3

    add-float/2addr v3, v0

    invoke-virtual {p0}, Lbr/com/thomas/assistente/MainActivity$showSortMenu$glow$1$1;->getBounds()Landroid/graphics/Rect;

    move-result-object v4

    iget v4, v4, Landroid/graphics/Rect;->right:I

    int-to-float v4, v4

    sub-float/2addr v4, v0

    invoke-virtual {p0}, Lbr/com/thomas/assistente/MainActivity$showSortMenu$glow$1$1;->getBounds()Landroid/graphics/Rect;

    move-result-object v5

    iget v5, v5, Landroid/graphics/Rect;->bottom:I

    int-to-float v5, v5

    sub-float/2addr v5, v0

    invoke-direct {v1, v2, v3, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1784
    .local v1, "rect":Landroid/graphics/RectF;
    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$showSortMenu$glow$1$1;->paint:Landroid/graphics/Paint;

    const v3, -0x66ff8701

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$showSortMenu$glow$1$1;->paint:Landroid/graphics/Paint;

    iget-object v3, p0, Lbr/com/thomas/assistente/MainActivity$showSortMenu$glow$1$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    const/16 v4, 0x14

    invoke-static {v3, v4}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v3

    int-to-float v3, v3

    iget-object v5, p0, Lbr/com/thomas/assistente/MainActivity$showSortMenu$glow$1$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    const/4 v6, 0x5

    invoke-static {v5, v6}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v5

    int-to-float v5, v5

    neg-float v5, v5

    const v7, -0x33e18401    # -4.1545724E7f

    const/4 v8, 0x0

    invoke-virtual {v2, v3, v5, v8, v7}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 1785
    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$showSortMenu$glow$1$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    const/16 v3, 0x1c

    invoke-static {v2, v3}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v2

    int-to-float v2, v2

    iget-object v5, p0, Lbr/com/thomas/assistente/MainActivity$showSortMenu$glow$1$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v5, v3}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v5

    int-to-float v5, v5

    iget-object v7, p0, Lbr/com/thomas/assistente/MainActivity$showSortMenu$glow$1$1;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v5, v7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1786
    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$showSortMenu$glow$1$1;->paint:Landroid/graphics/Paint;

    iget-object v5, p0, Lbr/com/thomas/assistente/MainActivity$showSortMenu$glow$1$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v5, v4}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v4

    int-to-float v4, v4

    iget-object v5, p0, Lbr/com/thomas/assistente/MainActivity$showSortMenu$glow$1$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v5, v6}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v5

    int-to-float v5, v5

    const v6, -0x33ff0078    # -3.3816096E7f

    invoke-virtual {v2, v4, v5, v8, v6}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 1787
    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$showSortMenu$glow$1$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v2, v3}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v2

    int-to-float v2, v2

    iget-object v4, p0, Lbr/com/thomas/assistente/MainActivity$showSortMenu$glow$1$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v4, v3}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v3

    int-to-float v3, v3

    iget-object v4, p0, Lbr/com/thomas/assistente/MainActivity$showSortMenu$glow$1$1;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1788
    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$showSortMenu$glow$1$1;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->clearShadowLayer()V

    .line 1789
    return-void
.end method

.method public getOpacity()I
    .locals 1

    .line 1792
    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 1
    .param p1, "alpha"    # I

    .line 1790
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$showSortMenu$glow$1$1;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1
    .param p1, "filter"    # Landroid/graphics/ColorFilter;

    .line 1791
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$showSortMenu$glow$1$1;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
