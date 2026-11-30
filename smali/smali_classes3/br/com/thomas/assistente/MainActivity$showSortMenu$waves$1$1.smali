.class public final Lbr/com/thomas/assistente/MainActivity$showSortMenu$waves$1$1;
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
        "br/com/thomas/assistente/MainActivity$showSortMenu$waves$1$1",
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


# direct methods
.method constructor <init>()V
    .locals 2

    .line 1802
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 1803
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lbr/com/thomas/assistente/MainActivity$showSortMenu$waves$1$1;->paint:Landroid/graphics/Paint;

    .line 1802
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 9
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    const-string v0, "canvas"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1805
    invoke-virtual {p0}, Lbr/com/thomas/assistente/MainActivity$showSortMenu$waves$1$1;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v4, v0

    .local v4, "w":F
    invoke-virtual {p0}, Lbr/com/thomas/assistente/MainActivity$showSortMenu$waves$1$1;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    int-to-float v5, v0

    .line 1806
    .local v5, "h":F
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$showSortMenu$waves$1$1;->paint:Landroid/graphics/Paint;

    const v1, 0x3322e6a8

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v0, 0x3f000000    # 0.5f

    mul-float v2, v4, v0

    const v0, 0x3f147ae1    # 0.58f

    mul-float v3, v5, v0

    const v0, 0x3f5c28f6    # 0.86f

    mul-float/2addr v0, v5

    iget-object v8, p0, Lbr/com/thomas/assistente/MainActivity$showSortMenu$waves$1$1;->paint:Landroid/graphics/Paint;

    move v7, v5

    move-object v1, p1

    move v6, v5

    move v5, v0

    .end local v5    # "h":F
    .end local p1    # "canvas":Landroid/graphics/Canvas;
    .local v1, "canvas":Landroid/graphics/Canvas;
    .local v6, "h":F
    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 1807
    move v5, v6

    .end local v6    # "h":F
    .restart local v5    # "h":F
    iget-object p1, p0, Lbr/com/thomas/assistente/MainActivity$showSortMenu$waves$1$1;->paint:Landroid/graphics/Paint;

    const v0, 0x2222b8ff

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    const p1, 0x3f1eb852    # 0.62f

    mul-float v2, v4, p1

    const p1, 0x3f333333    # 0.7f

    mul-float v3, v5, p1

    iget-object v8, p0, Lbr/com/thomas/assistente/MainActivity$showSortMenu$waves$1$1;->paint:Landroid/graphics/Paint;

    move v7, v5

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 1808
    return-void
.end method

.method public getOpacity()I
    .locals 1

    .line 1811
    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 1
    .param p1, "alpha"    # I

    .line 1809
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$showSortMenu$waves$1$1;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1
    .param p1, "filter"    # Landroid/graphics/ColorFilter;

    .line 1810
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$showSortMenu$waves$1$1;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
