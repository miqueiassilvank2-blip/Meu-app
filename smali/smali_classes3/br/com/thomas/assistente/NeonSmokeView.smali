.class public final Lbr/com/thomas/assistente/NeonSmokeView;
.super Landroid/view/View;
.source "NeonPlayerViews.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000X\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0011\n\u0002\u0010\u0007\n\u0002\u0008\u0002\n\u0002\u0010\u0014\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J(\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\u001c2\u0006\u0010\u001d\u001a\u00020\u001c2\u0006\u0010\u001e\u001a\u00020\u001c2\u0006\u0010\u001f\u001a\u00020\u001cH\u0014J\u0016\u0010 \u001a\u00020\u001a2\u0006\u0010!\u001a\u00020\u000f2\u0006\u0010\"\u001a\u00020\u000fJ\u0010\u0010#\u001a\u00020\u001a2\u0006\u0010$\u001a\u00020%H\u0014J\u0008\u0010&\u001a\u00020\u001aH\u0014R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0016\u0010\u0008\u001a\u0008\u0012\u0004\u0012\u00020\n0\tX\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u000bR\u000e\u0010\u000c\u001a\u00020\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0018\u0010\u0013\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00140\tX\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u0015R\u0016\u0010\u0016\u001a\n \u0018*\u0004\u0018\u00010\u00170\u0017X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\'"
    }
    d2 = {
        "Lbr/com/thomas/assistente/NeonSmokeView;",
        "Landroid/view/View;",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "paint",
        "Landroid/graphics/Paint;",
        "centers",
        "",
        "",
        "[Ljava/lang/Float;",
        "phases",
        "",
        "playing",
        "",
        "enabled",
        "level",
        "phase",
        "gradients",
        "Landroid/graphics/RadialGradient;",
        "[Landroid/graphics/RadialGradient;",
        "animator",
        "Landroid/animation/ValueAnimator;",
        "kotlin.jvm.PlatformType",
        "onSizeChanged",
        "",
        "w",
        "",
        "h",
        "oldw",
        "oldh",
        "setState",
        "isPlaying",
        "active",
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

.field private final centers:[Ljava/lang/Float;

.field private enabled:Z

.field private final gradients:[Landroid/graphics/RadialGradient;

.field private level:F

.field private final paint:Landroid/graphics/Paint;

.field private phase:F

.field private final phases:[F

.field private playing:Z


# direct methods
.method public static synthetic $r8$lambda$gAxCT6n50bP3vEyEvrXoVkZ9-4E(Lbr/com/thomas/assistente/NeonSmokeView;Landroid/animation/ValueAnimator;)V
    .locals 0

    invoke-static {p0, p1}, Lbr/com/thomas/assistente/NeonSmokeView;->animator$lambda$1$lambda$0(Lbr/com/thomas/assistente/NeonSmokeView;Landroid/animation/ValueAnimator;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 6
    .param p1, "context"    # Landroid/content/Context;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 16
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 17
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lbr/com/thomas/assistente/NeonSmokeView;->paint:Landroid/graphics/Paint;

    .line 18
    const v0, 0x3df5c28f    # 0.12f

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    const v2, 0x3eae147b    # 0.34f

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    const v3, 0x3f0f5c29    # 0.56f

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    const v4, 0x3f47ae14    # 0.78f

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    const v5, 0x3f666666    # 0.9f

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    filled-new-array {v0, v2, v3, v4, v5}, [Ljava/lang/Float;

    move-result-object v0

    iput-object v0, p0, Lbr/com/thomas/assistente/NeonSmokeView;->centers:[Ljava/lang/Float;

    .line 19
    const/4 v0, 0x5

    new-array v2, v0, [F

    fill-array-data v2, :array_0

    iput-object v2, p0, Lbr/com/thomas/assistente/NeonSmokeView;->phases:[F

    .line 21
    iput-boolean v1, p0, Lbr/com/thomas/assistente/NeonSmokeView;->enabled:Z

    .line 22
    const v1, 0x3e19999a    # 0.15f

    iput v1, p0, Lbr/com/thomas/assistente/NeonSmokeView;->level:F

    .line 24
    new-array v0, v0, [Landroid/graphics/RadialGradient;

    iput-object v0, p0, Lbr/com/thomas/assistente/NeonSmokeView;->gradients:[Landroid/graphics/RadialGradient;

    .line 25
    const/4 v0, 0x2

    new-array v1, v0, [F

    fill-array-data v1, :array_1

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v1

    move-object v2, v1

    .local v2, "$this$animator_u24lambda_u241\\1":Landroid/animation/ValueAnimator;
    const/4 v3, 0x0

    .line 26
    .local v3, "$i$a$-apply-NeonSmokeView$animator$1\\1\\25\\0":I
    const-wide/16 v4, 0x4e20

    invoke-virtual {v2, v4, v5}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 27
    const/4 v4, -0x1

    invoke-virtual {v2, v4}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 28
    new-instance v4, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v4}, Landroid/view/animation/LinearInterpolator;-><init>()V

    check-cast v4, Landroid/animation/TimeInterpolator;

    invoke-virtual {v2, v4}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 29
    new-instance v4, Lbr/com/thomas/assistente/NeonSmokeView$$ExternalSyntheticLambda0;

    invoke-direct {v4, p0}, Lbr/com/thomas/assistente/NeonSmokeView$$ExternalSyntheticLambda0;-><init>(Lbr/com/thomas/assistente/NeonSmokeView;)V

    invoke-virtual {v2, v4}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 30
    nop

    .line 25
    .end local v2    # "$this$animator_u24lambda_u241\\1":Landroid/animation/ValueAnimator;
    .end local v3    # "$i$a$-apply-NeonSmokeView$animator$1\\1\\25\\0":I
    iput-object v1, p0, Lbr/com/thomas/assistente/NeonSmokeView;->animator:Landroid/animation/ValueAnimator;

    .line 31
    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lbr/com/thomas/assistente/NeonSmokeView;->setLayerType(ILandroid/graphics/Paint;)V

    .line 16
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3fd9999a    # 1.7f
        0x404ccccd    # 3.2f
        0x4099999a    # 4.8f
        0x40c33333    # 6.1f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private static final animator$lambda$1$lambda$0(Lbr/com/thomas/assistente/NeonSmokeView;Landroid/animation/ValueAnimator;)V
    .locals 2
    .param p0, "this$0"    # Lbr/com/thomas/assistente/NeonSmokeView;
    .param p1, "it"    # Landroid/animation/ValueAnimator;

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 29
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type kotlin.Float"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    iput v0, p0, Lbr/com/thomas/assistente/NeonSmokeView;->phase:F

    invoke-virtual {p0}, Lbr/com/thomas/assistente/NeonSmokeView;->invalidate()V

    return-void
.end method


# virtual methods
.method protected onDetachedFromWindow()V
    .locals 1

    .line 64
    iget-object v0, p0, Lbr/com/thomas/assistente/NeonSmokeView;->animator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 9
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    const-string v0, "canvas"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 47
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 48
    iget-boolean v0, p0, Lbr/com/thomas/assistente/NeonSmokeView;->enabled:Z

    if-nez v0, :cond_0

    return-void

    .line 49
    :cond_0
    invoke-virtual {p0}, Lbr/com/thomas/assistente/NeonSmokeView;->getWidth()I

    move-result v0

    const/16 v1, 0x1a4

    if-ge v0, v1, :cond_1

    const/4 v0, 0x4

    goto :goto_0

    :cond_1
    const/4 v0, 0x5

    .line 50
    .local v0, "count":I
    :goto_0
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1
    if-ge v1, v0, :cond_2

    .line 51
    iget v2, p0, Lbr/com/thomas/assistente/NeonSmokeView;->phase:F

    int-to-float v3, v1

    const v4, 0x40133333    # 2.3f

    mul-float/2addr v3, v4

    const/high16 v4, 0x41400000    # 12.0f

    add-float/2addr v3, v4

    mul-float/2addr v2, v3

    .line 52
    .local v2, "wave":F
    invoke-virtual {p0}, Lbr/com/thomas/assistente/NeonSmokeView;->getWidth()I

    move-result v3

    int-to-float v3, v3

    iget-object v4, p0, Lbr/com/thomas/assistente/NeonSmokeView;->centers:[Ljava/lang/Float;

    aget-object v4, v4, v1

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    iget-object v5, p0, Lbr/com/thomas/assistente/NeonSmokeView;->phases:[F

    aget v5, v5, v1

    add-float/2addr v5, v2

    float-to-double v5, v5

    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    double-to-float v5, v5

    const v6, 0x3d6147ae    # 0.055f

    mul-float/2addr v5, v6

    add-float/2addr v4, v5

    mul-float/2addr v3, v4

    .line 53
    .local v3, "x":F
    invoke-virtual {p0}, Lbr/com/thomas/assistente/NeonSmokeView;->getHeight()I

    move-result v4

    int-to-float v4, v4

    rem-int/lit8 v5, v1, 0x3

    int-to-float v5, v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    const/high16 v6, 0x3f000000    # 0.5f

    mul-float/2addr v5, v6

    const/high16 v6, 0x3e800000    # 0.25f

    add-float/2addr v5, v6

    const v6, 0x3f333333    # 0.7f

    mul-float/2addr v6, v2

    float-to-double v6, v6

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v6, v6

    const v7, 0x3d8f5c29    # 0.07f

    mul-float/2addr v6, v7

    add-float/2addr v5, v6

    mul-float/2addr v4, v5

    .line 54
    .local v4, "y":F
    invoke-virtual {p0}, Lbr/com/thomas/assistente/NeonSmokeView;->getWidth()I

    move-result v5

    int-to-float v5, v5

    const v6, 0x3ecccccd    # 0.4f

    mul-float v7, v2, v6

    float-to-double v7, v7

    invoke-static {v7, v8}, Ljava/lang/Math;->sin(D)D

    move-result-wide v7

    double-to-float v7, v7

    const v8, 0x3d4ccccd    # 0.05f

    mul-float/2addr v7, v8

    const v8, 0x3eae147b    # 0.34f

    add-float/2addr v7, v8

    mul-float/2addr v5, v7

    .line 55
    .local v5, "radius":F
    iget-object v7, p0, Lbr/com/thomas/assistente/NeonSmokeView;->paint:Landroid/graphics/Paint;

    iget-object v8, p0, Lbr/com/thomas/assistente/NeonSmokeView;->gradients:[Landroid/graphics/RadialGradient;

    aget-object v8, v8, v1

    check-cast v8, Landroid/graphics/Shader;

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 56
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 57
    invoke-virtual {p1, v3, v4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 58
    invoke-virtual {p0}, Lbr/com/thomas/assistente/NeonSmokeView;->getWidth()I

    move-result v7

    int-to-float v7, v7

    mul-float/2addr v7, v6

    div-float v7, v5, v7

    invoke-virtual {p0}, Lbr/com/thomas/assistente/NeonSmokeView;->getWidth()I

    move-result v8

    int-to-float v8, v8

    mul-float/2addr v8, v6

    div-float v8, v5, v8

    invoke-virtual {p1, v7, v8}, Landroid/graphics/Canvas;->scale(FF)V

    .line 59
    invoke-virtual {p0}, Lbr/com/thomas/assistente/NeonSmokeView;->getWidth()I

    move-result v7

    int-to-float v7, v7

    mul-float/2addr v7, v6

    iget-object v6, p0, Lbr/com/thomas/assistente/NeonSmokeView;->paint:Landroid/graphics/Paint;

    const/4 v8, 0x0

    invoke-virtual {p1, v8, v8, v7, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 60
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 50
    .end local v2    # "wave":F
    .end local v3    # "x":F
    .end local v4    # "y":F
    .end local v5    # "radius":F
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_1

    .line 62
    .end local v1    # "i":I
    :cond_2
    iget-object v1, p0, Lbr/com/thomas/assistente/NeonSmokeView;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 63
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 12
    .param p1, "w"    # I
    .param p2, "h"    # I
    .param p3, "oldw"    # I
    .param p4, "oldh"    # I

    .line 33
    int-to-float v0, p1

    const v1, 0x3ecccccd    # 0.4f

    mul-float v5, v0, v1

    .line 34
    .local v5, "radius":F
    const/4 v0, 0x0

    .local v0, "i":I
    iget-object v1, p0, Lbr/com/thomas/assistente/NeonSmokeView;->gradients:[Landroid/graphics/RadialGradient;

    array-length v1, v1

    :goto_0
    if-ge v0, v1, :cond_1

    .line 35
    rem-int/lit8 v2, v0, 0x2

    if-nez v2, :cond_0

    sget-object v2, Lbr/com/thomas/assistente/AppTheme;->INSTANCE:Lbr/com/thomas/assistente/AppTheme;

    invoke-virtual {p0}, Lbr/com/thomas/assistente/NeonSmokeView;->getContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "getContext(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Lbr/com/thomas/assistente/AppTheme;->accent(Landroid/content/Context;)I

    move-result v2

    goto :goto_1

    :cond_0
    const v2, -0xdd1958

    :goto_1
    move v9, v2

    .line 36
    .local v9, "base":I
    const/high16 v2, 0x50000000

    const v3, 0xffffff

    and-int v4, v9, v3

    or-int v10, v4, v2

    .line 37
    .local v10, "color":I
    iget-object v11, p0, Lbr/com/thomas/assistente/NeonSmokeView;->gradients:[Landroid/graphics/RadialGradient;

    new-instance v2, Landroid/graphics/RadialGradient;

    and-int/2addr v3, v10

    const/4 v4, 0x0

    filled-new-array {v10, v3, v4}, [I

    move-result-object v6

    const/4 v3, 0x3

    new-array v7, v3, [F

    fill-array-data v7, :array_0

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct/range {v2 .. v8}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    aput-object v2, v11, v0

    .line 34
    .end local v9    # "base":I
    .end local v10    # "color":I
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 39
    .end local v0    # "i":I
    :cond_1
    return-void

    :array_0
    .array-data 4
        0x0
        0x3ed70a3d    # 0.42f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public final setState(ZZ)V
    .locals 1
    .param p1, "isPlaying"    # Z
    .param p2, "active"    # Z

    .line 41
    iput-boolean p1, p0, Lbr/com/thomas/assistente/NeonSmokeView;->playing:Z

    .line 42
    iput-boolean p2, p0, Lbr/com/thomas/assistente/NeonSmokeView;->enabled:Z

    .line 43
    if-eqz p2, :cond_0

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lbr/com/thomas/assistente/NeonSmokeView;->getWindowVisibility()I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lbr/com/thomas/assistente/NeonSmokeView;->animator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lbr/com/thomas/assistente/NeonSmokeView;->animator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 44
    :goto_0
    invoke-virtual {p0}, Lbr/com/thomas/assistente/NeonSmokeView;->invalidate()V

    .line 45
    return-void
.end method
