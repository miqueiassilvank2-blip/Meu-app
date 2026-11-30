.class final Lbr/com/thomas/assistente/MainActivity$SoundBarsIndicator;
.super Landroid/view/View;
.source "MainActivity.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lbr/com/thomas/assistente/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "SoundBarsIndicator"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMainActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainActivity.kt\nbr/com/thomas/assistente/MainActivity$SoundBarsIndicator\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,6841:1\n1#2:6842\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\u0008\u0082\u0004\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u000e\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\tJ\u0010\u0010\r\u001a\u00020\u000b2\u0006\u0010\u000e\u001a\u00020\u000fH\u0014R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0010"
    }
    d2 = {
        "Lbr/com/thomas/assistente/MainActivity$SoundBarsIndicator;",
        "Landroid/view/View;",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Lbr/com/thomas/assistente/MainActivity;Landroid/content/Context;)V",
        "paint",
        "Landroid/graphics/Paint;",
        "playing",
        "",
        "setPlaying",
        "",
        "value",
        "onDraw",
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

.field final synthetic this$0:Lbr/com/thomas/assistente/MainActivity;


# direct methods
.method public constructor <init>(Lbr/com/thomas/assistente/MainActivity;Landroid/content/Context;)V
    .locals 5
    .param p1, "this$0"    # Lbr/com/thomas/assistente/MainActivity;
    .param p2, "context"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")V"
        }
    .end annotation

    const-string v0, "context"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5304
    iput-object p1, p0, Lbr/com/thomas/assistente/MainActivity$SoundBarsIndicator;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 5305
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$SoundBarsIndicator;->this$0:Lbr/com/thomas/assistente/MainActivity;

    .line 6842
    move-object v2, v0

    .local v2, "$this$paint_u24lambda_u240\\1":Landroid/graphics/Paint;
    const/4 v3, 0x0

    .line 5305
    .local v3, "$i$a$-apply-MainActivity$SoundBarsIndicator$paint$1\\1\\5305\\0":I
    const/4 v4, -0x1

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v4, 0x2

    invoke-static {v1, v4}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .end local v2    # "$this$paint_u24lambda_u240\\1":Landroid/graphics/Paint;
    .end local v3    # "$i$a$-apply-MainActivity$SoundBarsIndicator$paint$1\\1\\5305\\0":I
    iput-object v0, p0, Lbr/com/thomas/assistente/MainActivity$SoundBarsIndicator;->paint:Landroid/graphics/Paint;

    .line 5304
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 21
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    move-object/from16 v0, p0

    const-string v1, "canvas"

    move-object/from16 v2, p1

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5309
    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 5310
    invoke-virtual {v0}, Lbr/com/thomas/assistente/MainActivity$SoundBarsIndicator;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v1, v3

    .local v1, "mid":F
    invoke-virtual {v0}, Lbr/com/thomas/assistente/MainActivity$SoundBarsIndicator;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float v8, v4, v3

    .local v8, "base":F
    iget-object v3, v0, Lbr/com/thomas/assistente/MainActivity$SoundBarsIndicator;->this$0:Lbr/com/thomas/assistente/MainActivity;

    const/4 v9, 0x4

    invoke-static {v3, v9}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v3

    int-to-float v10, v3

    .line 5311
    .local v10, "gap":F
    iget-boolean v3, v0, Lbr/com/thomas/assistente/MainActivity$SoundBarsIndicator;->playing:Z

    if-eqz v3, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    long-to-double v3, v3

    const-wide v5, 0x4061800000000000L    # 140.0

    div-double/2addr v3, v5

    goto :goto_0

    :cond_0
    const-wide/16 v3, 0x0

    :goto_0
    move-wide v11, v3

    .line 5312
    .local v11, "phase":D
    iget-object v13, v0, Lbr/com/thomas/assistente/MainActivity$SoundBarsIndicator;->this$0:Lbr/com/thomas/assistente/MainActivity;

    const/4 v14, 0x0

    move v15, v14

    :goto_1
    const/4 v3, 0x3

    if-ge v15, v3, :cond_2

    move v4, v15

    .local v4, "i\\1":I
    const/16 v16, 0x0

    .line 5313
    .local v16, "$i$a$-repeat-MainActivity$SoundBarsIndicator$onDraw$1\\1\\5312\\0":I
    const/4 v5, 0x6

    invoke-static {v13, v5}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v5

    int-to-float v5, v5

    const/16 v6, 0xc

    invoke-static {v13, v6}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v6

    int-to-float v6, v6

    const/16 v7, 0x8

    invoke-static {v13, v7}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v7

    int-to-float v7, v7

    new-array v3, v3, [F

    aput v5, v3, v14

    const/4 v5, 0x1

    aput v6, v3, v5

    const/4 v6, 0x2

    aput v7, v3, v6

    aget v17, v3, v4

    .line 5314
    .local v17, "staticHeight\\1":F
    iget-boolean v3, v0, Lbr/com/thomas/assistente/MainActivity$SoundBarsIndicator;->playing:Z

    if-eqz v3, :cond_1

    invoke-static {v13, v9}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v3

    int-to-float v3, v3

    const/16 v7, 0xa

    invoke-static {v13, v7}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v7

    int-to-float v7, v7

    move/from16 v18, v10

    .end local v10    # "gap":F
    .local v18, "gap":F
    int-to-double v9, v4

    const-wide v19, 0x3ffb333333333333L    # 1.7

    mul-double v9, v9, v19

    add-double/2addr v9, v11

    invoke-static {v9, v10}, Ljava/lang/Math;->sin(D)D

    move-result-wide v9

    move/from16 v20, v15

    int-to-double v14, v5

    add-double/2addr v9, v14

    int-to-double v14, v6

    div-double/2addr v9, v14

    double-to-float v5, v9

    mul-float/2addr v7, v5

    add-float/2addr v3, v7

    goto :goto_2

    .end local v18    # "gap":F
    .restart local v10    # "gap":F
    :cond_1
    move/from16 v18, v10

    move/from16 v20, v15

    .end local v10    # "gap":F
    .restart local v18    # "gap":F
    move/from16 v3, v17

    :goto_2
    move v9, v3

    .line 5315
    .local v9, "height\\1":F
    add-int/lit8 v3, v4, -0x1

    int-to-float v3, v3

    mul-float v3, v3, v18

    add-float/2addr v3, v1

    .line 5316
    .local v3, "x\\1":F
    int-to-float v5, v6

    div-float v6, v9, v5

    sub-float v6, v8, v6

    div-float v5, v9, v5

    add-float/2addr v5, v8

    iget-object v7, v0, Lbr/com/thomas/assistente/MainActivity$SoundBarsIndicator;->paint:Landroid/graphics/Paint;

    move v15, v4

    move v4, v6

    move v6, v5

    .end local v4    # "i\\1":I
    .local v15, "i\\1":I
    move v5, v3

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 5317
    nop

    .line 5312
    .end local v3    # "x\\1":F
    .end local v9    # "height\\1":F
    .end local v15    # "i\\1":I
    .end local v16    # "$i$a$-repeat-MainActivity$SoundBarsIndicator$onDraw$1\\1\\5312\\0":I
    .end local v17    # "staticHeight\\1":F
    add-int/lit8 v15, v20, 0x1

    move-object/from16 v2, p1

    move/from16 v10, v18

    const/4 v9, 0x4

    const/4 v14, 0x0

    goto :goto_1

    .line 5318
    .end local v18    # "gap":F
    .restart local v10    # "gap":F
    :cond_2
    move/from16 v18, v10

    .end local v10    # "gap":F
    .restart local v18    # "gap":F
    iget-boolean v2, v0, Lbr/com/thomas/assistente/MainActivity$SoundBarsIndicator;->playing:Z

    if-eqz v2, :cond_3

    const-wide/16 v2, 0x64

    invoke-virtual {v0, v2, v3}, Lbr/com/thomas/assistente/MainActivity$SoundBarsIndicator;->postInvalidateDelayed(J)V

    .line 5319
    :cond_3
    return-void
.end method

.method public final setPlaying(Z)V
    .locals 1
    .param p1, "value"    # Z

    .line 5307
    iget-boolean v0, p0, Lbr/com/thomas/assistente/MainActivity$SoundBarsIndicator;->playing:Z

    if-eq v0, p1, :cond_0

    iput-boolean p1, p0, Lbr/com/thomas/assistente/MainActivity$SoundBarsIndicator;->playing:Z

    invoke-virtual {p0}, Lbr/com/thomas/assistente/MainActivity$SoundBarsIndicator;->invalidate()V

    :cond_0
    return-void
.end method
