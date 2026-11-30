.class public final Lbr/com/thomas/assistente/DownloadSearchAdapter$SoundBarsView;
.super Landroid/view/View;
.source "DownloadSearchAdapter.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lbr/com/thomas/assistente/DownloadSearchAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "SoundBarsView"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nDownloadSearchAdapter.kt\nKotlin\n*S Kotlin\n*F\n+ 1 DownloadSearchAdapter.kt\nbr/com/thomas/assistente/DownloadSearchAdapter$SoundBarsView\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,193:1\n1#2:194\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0010\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u0011H\u0014R\u001a\u0010\u0006\u001a\u00020\u0007X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0008\u0010\t\"\u0004\u0008\n\u0010\u000bR\u000e\u0010\u000c\u001a\u00020\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0012"
    }
    d2 = {
        "Lbr/com/thomas/assistente/DownloadSearchAdapter$SoundBarsView;",
        "Landroid/view/View;",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "playing",
        "",
        "getPlaying",
        "()Z",
        "setPlaying",
        "(Z)V",
        "paint",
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
.field private final paint:Landroid/graphics/Paint;

.field private playing:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 5
    .param p1, "context"    # Landroid/content/Context;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 36
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 38
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    .line 194
    move-object v1, v0

    .local v1, "$this$paint_u24lambda_u240\\1":Landroid/graphics/Paint;
    const/4 v2, 0x0

    .line 38
    .local v2, "$i$a$-apply-DownloadSearchAdapter$SoundBarsView$paint$1\\1\\38\\0":I
    sget-object v3, Lbr/com/thomas/assistente/AppTheme;->INSTANCE:Lbr/com/thomas/assistente/AppTheme;

    invoke-virtual {v3, p1}, Lbr/com/thomas/assistente/AppTheme;->accent(Landroid/content/Context;)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    const/high16 v4, 0x40400000    # 3.0f

    mul-float/2addr v3, v4

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    sget-object v3, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .end local v1    # "$this$paint_u24lambda_u240\\1":Landroid/graphics/Paint;
    .end local v2    # "$i$a$-apply-DownloadSearchAdapter$SoundBarsView$paint$1\\1\\38\\0":I
    iput-object v0, p0, Lbr/com/thomas/assistente/DownloadSearchAdapter$SoundBarsView;->paint:Landroid/graphics/Paint;

    .line 36
    return-void
.end method


# virtual methods
.method public final getPlaying()Z
    .locals 1

    .line 37
    iget-boolean v0, p0, Lbr/com/thomas/assistente/DownloadSearchAdapter$SoundBarsView;->playing:Z

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 16
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    move-object/from16 v0, p0

    const-string v1, "canvas"

    move-object/from16 v2, p1

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 40
    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 41
    invoke-virtual {v0}, Lbr/com/thomas/assistente/DownloadSearchAdapter$SoundBarsView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v1, v3

    .line 42
    .local v1, "centerX":F
    invoke-virtual {v0}, Lbr/com/thomas/assistente/DownloadSearchAdapter$SoundBarsView;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float v8, v4, v3

    .line 43
    .local v8, "centerY":F
    iget-boolean v3, v0, Lbr/com/thomas/assistente/DownloadSearchAdapter$SoundBarsView;->playing:Z

    if-eqz v3, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    long-to-double v3, v3

    const-wide v5, 0x405b800000000000L    # 110.0

    div-double/2addr v3, v5

    goto :goto_0

    :cond_0
    const-wide/16 v3, 0x0

    :goto_0
    move-wide v9, v3

    .line 44
    .local v9, "phase":D
    const/4 v3, -0x1

    move v11, v3

    .local v11, "index":I
    :goto_1
    const/4 v3, 0x2

    if-ge v11, v3, :cond_2

    .line 45
    iget-boolean v3, v0, Lbr/com/thomas/assistente/DownloadSearchAdapter$SoundBarsView;->playing:Z

    if-eqz v3, :cond_1

    int-to-double v3, v11

    const-wide v5, 0x3ffb333333333333L    # 1.7

    mul-double/2addr v3, v5

    add-double/2addr v3, v9

    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Math;->abs(D)D

    move-result-wide v3

    goto :goto_2

    :cond_1
    const/4 v3, 0x3

    new-array v3, v3, [D

    fill-array-data v3, :array_0

    add-int/lit8 v4, v11, 0x1

    aget-wide v4, v3, v4

    move-wide v3, v4

    :goto_2
    move-wide v12, v3

    .line 46
    .local v12, "wave":D
    invoke-virtual {v0}, Lbr/com/thomas/assistente/DownloadSearchAdapter$SoundBarsView;->getHeight()I

    move-result v3

    int-to-double v3, v3

    const-wide v5, 0x3fcd70a3d70a3d71L    # 0.23

    mul-double/2addr v5, v12

    const-wide v14, 0x3fc47ae147ae147bL    # 0.16

    add-double/2addr v5, v14

    mul-double/2addr v3, v5

    double-to-float v14, v3

    .line 47
    .local v14, "half":F
    int-to-float v3, v11

    iget-object v4, v0, Lbr/com/thomas/assistente/DownloadSearchAdapter$SoundBarsView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v4}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v4

    mul-float/2addr v3, v4

    const v4, 0x400ccccd    # 2.2f

    mul-float/2addr v3, v4

    add-float/2addr v3, v1

    .line 48
    .local v3, "x":F
    sub-float v4, v8, v14

    add-float v6, v8, v14

    iget-object v7, v0, Lbr/com/thomas/assistente/DownloadSearchAdapter$SoundBarsView;->paint:Landroid/graphics/Paint;

    move v5, v3

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 44
    .end local v3    # "x":F
    .end local v12    # "wave":D
    .end local v14    # "half":F
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v2, p1

    goto :goto_1

    .line 50
    .end local v11    # "index":I
    :cond_2
    iget-boolean v2, v0, Lbr/com/thomas/assistente/DownloadSearchAdapter$SoundBarsView;->playing:Z

    if-eqz v2, :cond_3

    invoke-virtual {v0}, Lbr/com/thomas/assistente/DownloadSearchAdapter$SoundBarsView;->isAttachedToWindow()Z

    move-result v2

    if-eqz v2, :cond_3

    const-wide/16 v2, 0x50

    invoke-virtual {v0, v2, v3}, Lbr/com/thomas/assistente/DownloadSearchAdapter$SoundBarsView;->postInvalidateDelayed(J)V

    .line 51
    :cond_3
    return-void

    nop

    :array_0
    .array-data 8
        0x3fd6666666666666L    # 0.35
        0x3fe8000000000000L    # 0.75
        0x3fdeb851eb851eb8L    # 0.48
    .end array-data
.end method

.method public final setPlaying(Z)V
    .locals 0
    .param p1, "<set-?>"    # Z

    .line 37
    iput-boolean p1, p0, Lbr/com/thomas/assistente/DownloadSearchAdapter$SoundBarsView;->playing:Z

    return-void
.end method
