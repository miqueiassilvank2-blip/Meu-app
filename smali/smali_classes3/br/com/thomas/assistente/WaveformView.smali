.class public final Lbr/com/thomas/assistente/WaveformView;
.super Landroid/view/View;
.source "NeonPlayerViews.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000b\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0014\n\u0000\n\u0002\u0010\u0007\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0006\n\u0002\u0010\t\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J(\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u001c\u001a\u00020\u00122\u0006\u0010\u001d\u001a\u00020\u00122\u0006\u0010\u001e\u001a\u00020\u00122\u0006\u0010\u001f\u001a\u00020\u0012H\u0014J\u000e\u0010 \u001a\u00020\u001b2\u0006\u0010!\u001a\u00020\"J\u000e\u0010#\u001a\u00020\u001b2\u0006\u0010$\u001a\u00020\rJ\u000e\u0010%\u001a\u00020\u001b2\u0006\u0010$\u001a\u00020\rJ\u0016\u0010&\u001a\u00020\u001b2\u0006\u0010\'\u001a\u00020\u000f2\u0006\u0010(\u001a\u00020\u000fJ\u0008\u0010)\u001a\u00020\u001bH\u0002J\u0010\u0010*\u001a\u00020\u001b2\u0006\u0010+\u001a\u00020,H\u0014J\u0008\u0010-\u001a\u00020\u001bH\u0014R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\rX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0012X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\rX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0014\u001a\u0004\u0018\u00010\u0015X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0016\u0010\u0017\u001a\n \u0019*\u0004\u0018\u00010\u00180\u0018X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006."
    }
    d2 = {
        "Lbr/com/thomas/assistente/WaveformView;",
        "Landroid/view/View;",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "paint",
        "Landroid/graphics/Paint;",
        "rect",
        "Landroid/graphics/RectF;",
        "heights",
        "",
        "progress",
        "",
        "playing",
        "",
        "enabled",
        "seed",
        "",
        "tick",
        "gradient",
        "Landroid/graphics/Shader;",
        "density",
        "animator",
        "Landroid/animation/ValueAnimator;",
        "kotlin.jvm.PlatformType",
        "onSizeChanged",
        "",
        "w",
        "h",
        "oldw",
        "oldh",
        "setTrack",
        "id",
        "",
        "setProgress",
        "value",
        "setAudioLevel",
        "setState",
        "isPlaying",
        "active",
        "animateBars",
        "onDraw",
        "canvas",
        "Landroid/graphics/Canvas;",
        "onDetachedFromWindow",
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
.field private final animator:Landroid/animation/ValueAnimator;

.field private final density:F

.field private enabled:Z

.field private gradient:Landroid/graphics/Shader;

.field private heights:[F

.field private final paint:Landroid/graphics/Paint;

.field private playing:Z

.field private progress:F

.field private final rect:Landroid/graphics/RectF;

.field private seed:I

.field private tick:F


# direct methods
.method public static synthetic $r8$lambda$3ZzgLLh7eZNFxprtVSD4H8pEuyI(Lbr/com/thomas/assistente/WaveformView;Landroid/animation/ValueAnimator;)V
    .locals 0

    invoke-static {p0, p1}, Lbr/com/thomas/assistente/WaveformView;->animator$lambda$1$lambda$0(Lbr/com/thomas/assistente/WaveformView;Landroid/animation/ValueAnimator;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 6
    .param p1, "context"    # Landroid/content/Context;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 67
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 68
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lbr/com/thomas/assistente/WaveformView;->paint:Landroid/graphics/Paint;

    .line 69
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lbr/com/thomas/assistente/WaveformView;->rect:Landroid/graphics/RectF;

    .line 70
    const/16 v0, 0x38

    new-array v2, v0, [F

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_0

    const v4, 0x3e0f5c29    # 0.14f

    aput v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    iput-object v2, p0, Lbr/com/thomas/assistente/WaveformView;->heights:[F

    .line 73
    iput-boolean v1, p0, Lbr/com/thomas/assistente/WaveformView;->enabled:Z

    .line 74
    iput v1, p0, Lbr/com/thomas/assistente/WaveformView;->seed:I

    .line 77
    invoke-virtual {p0}, Lbr/com/thomas/assistente/WaveformView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    iput v0, p0, Lbr/com/thomas/assistente/WaveformView;->density:F

    .line 78
    const/4 v0, 0x2

    new-array v1, v0, [F

    fill-array-data v1, :array_0

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v1

    move-object v2, v1

    .local v2, "$this$animator_u24lambda_u241\\1":Landroid/animation/ValueAnimator;
    const/4 v3, 0x0

    .line 79
    .local v3, "$i$a$-apply-WaveformView$animator$1\\1\\78\\0":I
    const-wide/16 v4, 0x3e8

    invoke-virtual {v2, v4, v5}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 80
    const/4 v4, -0x1

    invoke-virtual {v2, v4}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 81
    new-instance v4, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v4}, Landroid/view/animation/LinearInterpolator;-><init>()V

    check-cast v4, Landroid/animation/TimeInterpolator;

    invoke-virtual {v2, v4}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 82
    new-instance v4, Lbr/com/thomas/assistente/WaveformView$$ExternalSyntheticLambda0;

    invoke-direct {v4, p0}, Lbr/com/thomas/assistente/WaveformView$$ExternalSyntheticLambda0;-><init>(Lbr/com/thomas/assistente/WaveformView;)V

    invoke-virtual {v2, v4}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 83
    nop

    .line 78
    .end local v2    # "$this$animator_u24lambda_u241\\1":Landroid/animation/ValueAnimator;
    .end local v3    # "$i$a$-apply-WaveformView$animator$1\\1\\78\\0":I
    iput-object v1, p0, Lbr/com/thomas/assistente/WaveformView;->animator:Landroid/animation/ValueAnimator;

    .line 84
    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lbr/com/thomas/assistente/WaveformView;->setLayerType(ILandroid/graphics/Paint;)V

    .line 67
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private final animateBars()V
    .locals 7

    .line 106
    iget-boolean v0, p0, Lbr/com/thomas/assistente/WaveformView;->playing:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lbr/com/thomas/assistente/WaveformView;->enabled:Z

    if-nez v0, :cond_0

    goto :goto_1

    .line 107
    :cond_0
    const/4 v0, 0x0

    .local v0, "i":I
    iget-object v1, p0, Lbr/com/thomas/assistente/WaveformView;->heights:[F

    array-length v1, v1

    :goto_0
    if-ge v0, v1, :cond_1

    .line 108
    int-to-float v2, v0

    const v3, 0x3ed70a3d    # 0.42f

    mul-float/2addr v2, v3

    iget v3, p0, Lbr/com/thomas/assistente/WaveformView;->tick:F

    const v4, 0x40c8f5c3    # 6.28f

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    iget v3, p0, Lbr/com/thomas/assistente/WaveformView;->seed:I

    rem-int/lit16 v3, v3, 0x3e5

    int-to-float v3, v3

    const v4, 0x3c23d70a    # 0.01f

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    .line 109
    .local v2, "wave":F
    const v3, 0x3ea3d70a    # 0.32f

    mul-float/2addr v3, v2

    const v4, 0x3ec28f5c    # 0.38f

    add-float/2addr v3, v4

    int-to-float v4, v0

    const v5, 0x3e051eb8    # 0.13f

    mul-float/2addr v4, v5

    iget v5, p0, Lbr/com/thomas/assistente/WaveformView;->tick:F

    const/high16 v6, 0x40000000    # 2.0f

    mul-float/2addr v5, v6

    add-float/2addr v4, v5

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    const v5, 0x3e3851ec    # 0.18f

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    const v4, 0x3da3d70a    # 0.08f

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v3, v4, v5}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v3

    .line 110
    .local v3, "target":F
    iget-object v4, p0, Lbr/com/thomas/assistente/WaveformView;->heights:[F

    iget-object v5, p0, Lbr/com/thomas/assistente/WaveformView;->heights:[F

    aget v5, v5, v0

    const v6, 0x3f3851ec    # 0.72f

    mul-float/2addr v5, v6

    const v6, 0x3e8f5c29    # 0.28f

    mul-float/2addr v6, v3

    add-float/2addr v5, v6

    aput v5, v4, v0

    .line 107
    .end local v2    # "wave":F
    .end local v3    # "target":F
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 112
    .end local v0    # "i":I
    :cond_1
    return-void

    .line 106
    :cond_2
    :goto_1
    return-void
.end method

.method private static final animator$lambda$1$lambda$0(Lbr/com/thomas/assistente/WaveformView;Landroid/animation/ValueAnimator;)V
    .locals 2
    .param p0, "this$0"    # Lbr/com/thomas/assistente/WaveformView;
    .param p1, "it"    # Landroid/animation/ValueAnimator;

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 82
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type kotlin.Float"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    iput v0, p0, Lbr/com/thomas/assistente/WaveformView;->tick:F

    invoke-direct {p0}, Lbr/com/thomas/assistente/WaveformView;->animateBars()V

    invoke-virtual {p0}, Lbr/com/thomas/assistente/WaveformView;->invalidate()V

    return-void
.end method


# virtual methods
.method protected onDetachedFromWindow()V
    .locals 1

    .line 133
    iget-object v0, p0, Lbr/com/thomas/assistente/WaveformView;->animator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 16
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "canvas"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 114
    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 115
    iget-object v2, v0, Lbr/com/thomas/assistente/WaveformView;->heights:[F

    array-length v2, v2

    .line 116
    .local v2, "count":I
    iget v3, v0, Lbr/com/thomas/assistente/WaveformView;->density:F

    const/high16 v4, 0x40400000    # 3.0f

    mul-float/2addr v3, v4

    .line 117
    .local v3, "barW":F
    iget v5, v0, Lbr/com/thomas/assistente/WaveformView;->density:F

    mul-float/2addr v5, v4

    .line 118
    .local v5, "gap":F
    int-to-float v4, v2

    mul-float/2addr v4, v3

    add-int/lit8 v6, v2, -0x1

    int-to-float v6, v6

    mul-float/2addr v6, v5

    add-float/2addr v4, v6

    .line 119
    .local v4, "total":F
    invoke-virtual {v0}, Lbr/com/thomas/assistente/WaveformView;->getWidth()I

    move-result v6

    int-to-float v6, v6

    sub-float/2addr v6, v4

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v6, v7

    .line 120
    .local v6, "start":F
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_0
    const/16 v9, 0xff

    if-ge v8, v2, :cond_2

    .line 121
    iget-boolean v10, v0, Lbr/com/thomas/assistente/WaveformView;->playing:Z

    if-eqz v10, :cond_0

    iget-object v10, v0, Lbr/com/thomas/assistente/WaveformView;->heights:[F

    aget v10, v10, v8

    goto :goto_1

    :cond_0
    rem-int/lit8 v10, v8, 0x4

    int-to-float v10, v10

    const v11, 0x3c9374bc    # 0.018f

    mul-float/2addr v10, v11

    const v11, 0x3e0f5c29    # 0.14f

    add-float/2addr v10, v11

    .line 122
    .local v10, "normalized":F
    :goto_1
    const/high16 v11, 0x40800000    # 4.0f

    iget v12, v0, Lbr/com/thomas/assistente/WaveformView;->density:F

    mul-float/2addr v12, v11

    const/high16 v11, 0x42500000    # 52.0f

    mul-float/2addr v11, v10

    iget v13, v0, Lbr/com/thomas/assistente/WaveformView;->density:F

    mul-float/2addr v11, v13

    add-float/2addr v12, v11

    invoke-virtual {v0}, Lbr/com/thomas/assistente/WaveformView;->getHeight()I

    move-result v11

    int-to-float v11, v11

    invoke-static {v12, v11}, Lkotlin/ranges/RangesKt;->coerceAtMost(FF)F

    move-result v11

    .line 123
    .local v11, "h":F
    int-to-float v12, v8

    add-float v13, v3, v5

    mul-float/2addr v12, v13

    add-float/2addr v12, v6

    .line 124
    .local v12, "x":F
    invoke-virtual {v0}, Lbr/com/thomas/assistente/WaveformView;->getHeight()I

    move-result v13

    int-to-float v13, v13

    sub-float/2addr v13, v11

    div-float/2addr v13, v7

    .line 125
    .local v13, "y":F
    iget-object v14, v0, Lbr/com/thomas/assistente/WaveformView;->rect:Landroid/graphics/RectF;

    add-float v15, v12, v3

    add-float v7, v13, v11

    invoke-virtual {v14, v12, v13, v15, v7}, Landroid/graphics/RectF;->set(FFFF)V

    .line 126
    iget-object v7, v0, Lbr/com/thomas/assistente/WaveformView;->paint:Landroid/graphics/Paint;

    iget-object v14, v0, Lbr/com/thomas/assistente/WaveformView;->gradient:Landroid/graphics/Shader;

    invoke-virtual {v7, v14}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 127
    iget-object v7, v0, Lbr/com/thomas/assistente/WaveformView;->paint:Landroid/graphics/Paint;

    int-to-float v14, v8

    int-to-float v15, v2

    div-float/2addr v14, v15

    iget v15, v0, Lbr/com/thomas/assistente/WaveformView;->progress:F

    cmpg-float v14, v14, v15

    if-gtz v14, :cond_1

    goto :goto_2

    :cond_1
    const/16 v9, 0x66

    :goto_2
    invoke-virtual {v7, v9}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 128
    iget-object v7, v0, Lbr/com/thomas/assistente/WaveformView;->rect:Landroid/graphics/RectF;

    const/4 v9, 0x2

    int-to-float v9, v9

    div-float v14, v3, v9

    div-float v9, v3, v9

    iget-object v15, v0, Lbr/com/thomas/assistente/WaveformView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v14, v9, v15}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 120
    .end local v10    # "normalized":F
    .end local v11    # "h":F
    .end local v12    # "x":F
    .end local v13    # "y":F
    add-int/lit8 v8, v8, 0x1

    const/high16 v7, 0x40000000    # 2.0f

    goto :goto_0

    .line 130
    .end local v8    # "i":I
    :cond_2
    iget-object v7, v0, Lbr/com/thomas/assistente/WaveformView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v9}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 131
    iget-object v7, v0, Lbr/com/thomas/assistente/WaveformView;->paint:Landroid/graphics/Paint;

    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 132
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 8
    .param p1, "w"    # I
    .param p2, "h"    # I
    .param p3, "oldw"    # I
    .param p4, "oldh"    # I

    .line 86
    new-instance v0, Landroid/graphics/LinearGradient;

    int-to-float v3, p1

    int-to-float v4, p2

    sget-object v1, Lbr/com/thomas/assistente/AppTheme;->INSTANCE:Lbr/com/thomas/assistente/AppTheme;

    invoke-virtual {p0}, Lbr/com/thomas/assistente/WaveformView;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v5, "getContext(...)"

    invoke-static {v2, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lbr/com/thomas/assistente/AppTheme;->accent(Landroid/content/Context;)I

    move-result v1

    const v2, -0xdd4701

    const v5, -0xdd1958

    filled-new-array {v1, v2, v5}, [I

    move-result-object v5

    const/4 v6, 0x0

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    check-cast v0, Landroid/graphics/Shader;

    iput-object v0, p0, Lbr/com/thomas/assistente/WaveformView;->gradient:Landroid/graphics/Shader;

    .line 87
    return-void
.end method

.method public final setAudioLevel(F)V
    .locals 7
    .param p1, "value"    # F

    .line 91
    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p1, v0, v1}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v0

    .line 92
    .local v0, "target":F
    const/4 v1, 0x0

    .local v1, "i":I
    iget-object v2, p0, Lbr/com/thomas/assistente/WaveformView;->heights:[F

    array-length v2, v2

    :goto_0
    if-ge v1, v2, :cond_0

    .line 93
    int-to-float v3, v1

    const v4, 0x3ebd70a4    # 0.37f

    mul-float/2addr v3, v4

    iget v4, p0, Lbr/com/thomas/assistente/WaveformView;->seed:I

    int-to-float v4, v4

    add-float/2addr v3, v4

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    double-to-float v3, v3

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v3, v4

    const v4, 0x3ee66666    # 0.45f

    add-float/2addr v3, v4

    mul-float/2addr v3, v0

    .line 94
    .local v3, "harmonic":F
    iget-object v4, p0, Lbr/com/thomas/assistente/WaveformView;->heights:[F

    iget-object v5, p0, Lbr/com/thomas/assistente/WaveformView;->heights:[F

    aget v5, v5, v1

    const v6, 0x3f2e147b    # 0.68f

    mul-float/2addr v5, v6

    const v6, 0x3ea3d70a    # 0.32f

    mul-float/2addr v6, v3

    add-float/2addr v5, v6

    aput v5, v4, v1

    .line 92
    .end local v3    # "harmonic":F
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 96
    .end local v1    # "i":I
    :cond_0
    invoke-virtual {p0}, Lbr/com/thomas/assistente/WaveformView;->invalidate()V

    .line 97
    return-void
.end method

.method public final setProgress(F)V
    .locals 2
    .param p1, "value"    # F

    .line 89
    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p1, v0, v1}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v0

    iput v0, p0, Lbr/com/thomas/assistente/WaveformView;->progress:F

    invoke-virtual {p0}, Lbr/com/thomas/assistente/WaveformView;->invalidate()V

    return-void
.end method

.method public final setState(ZZ)V
    .locals 4
    .param p1, "isPlaying"    # Z
    .param p2, "active"    # Z

    .line 99
    iput-boolean p1, p0, Lbr/com/thomas/assistente/WaveformView;->playing:Z

    .line 100
    iput-boolean p2, p0, Lbr/com/thomas/assistente/WaveformView;->enabled:Z

    .line 101
    if-eqz p2, :cond_0

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lbr/com/thomas/assistente/WaveformView;->getWindowVisibility()I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lbr/com/thomas/assistente/WaveformView;->animator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lbr/com/thomas/assistente/WaveformView;->animator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 102
    :goto_0
    if-nez p1, :cond_2

    iget-object v0, p0, Lbr/com/thomas/assistente/WaveformView;->heights:[F

    array-length v0, v0

    new-array v1, v0, [F

    const/4 v2, 0x0

    :goto_1
    if-ge v2, v0, :cond_1

    const v3, 0x3df5c28f    # 0.12f

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    iput-object v1, p0, Lbr/com/thomas/assistente/WaveformView;->heights:[F

    .line 103
    :cond_2
    invoke-virtual {p0}, Lbr/com/thomas/assistente/WaveformView;->invalidate()V

    .line 104
    return-void
.end method

.method public final setTrack(J)V
    .locals 1
    .param p1, "id"    # J

    .line 88
    invoke-static {p1, p2}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    iput v0, p0, Lbr/com/thomas/assistente/WaveformView;->seed:I

    invoke-direct {p0}, Lbr/com/thomas/assistente/WaveformView;->animateBars()V

    return-void
.end method
