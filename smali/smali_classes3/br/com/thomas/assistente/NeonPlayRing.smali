.class public final Lbr/com/thomas/assistente/NeonPlayRing;
.super Landroid/view/View;
.source "NeonPlayerViews.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000P\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0007\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J(\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u00172\u0006\u0010\u0019\u001a\u00020\u00172\u0006\u0010\u001a\u001a\u00020\u0017H\u0014J\u0016\u0010\u001b\u001a\u00020\u00152\u0006\u0010\u001c\u001a\u00020\u000b2\u0006\u0010\u001d\u001a\u00020\u000bJ\u0010\u0010\u001e\u001a\u00020\u00152\u0006\u0010\u001f\u001a\u00020 H\u0014J\u0008\u0010!\u001a\u00020\u0015H\u0014R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000f\u001a\u0004\u0018\u00010\u0010X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0016\u0010\u0011\u001a\n \u0013*\u0004\u0018\u00010\u00120\u0012X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\""
    }
    d2 = {
        "Lbr/com/thomas/assistente/NeonPlayRing;",
        "Landroid/view/View;",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "paint",
        "Landroid/graphics/Paint;",
        "bounds",
        "Landroid/graphics/RectF;",
        "active",
        "",
        "enabled",
        "rotation",
        "",
        "gradient",
        "Landroid/graphics/SweepGradient;",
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
        "effects",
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
.field private active:Z

.field private final animator:Landroid/animation/ValueAnimator;

.field private final bounds:Landroid/graphics/RectF;

.field private enabled:Z

.field private gradient:Landroid/graphics/SweepGradient;

.field private final paint:Landroid/graphics/Paint;

.field private rotation:F


# direct methods
.method public static synthetic $r8$lambda$rgi-M69PGd-QpkjwEtMLKPM4rKk(Lbr/com/thomas/assistente/NeonPlayRing;Landroid/animation/ValueAnimator;)V
    .locals 0

    invoke-static {p0, p1}, Lbr/com/thomas/assistente/NeonPlayRing;->animator$lambda$1$lambda$0(Lbr/com/thomas/assistente/NeonPlayRing;Landroid/animation/ValueAnimator;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 6
    .param p1, "context"    # Landroid/content/Context;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 136
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 137
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lbr/com/thomas/assistente/NeonPlayRing;->paint:Landroid/graphics/Paint;

    .line 138
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lbr/com/thomas/assistente/NeonPlayRing;->bounds:Landroid/graphics/RectF;

    .line 140
    iput-boolean v1, p0, Lbr/com/thomas/assistente/NeonPlayRing;->enabled:Z

    .line 143
    const/4 v0, 0x2

    new-array v1, v0, [F

    fill-array-data v1, :array_0

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v1

    move-object v2, v1

    .local v2, "$this$animator_u24lambda_u241\\1":Landroid/animation/ValueAnimator;
    const/4 v3, 0x0

    .line 144
    .local v3, "$i$a$-apply-NeonPlayRing$animator$1\\1\\143\\0":I
    const-wide/16 v4, 0x1f40

    invoke-virtual {v2, v4, v5}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 145
    const/4 v4, -0x1

    invoke-virtual {v2, v4}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 146
    new-instance v4, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v4}, Landroid/view/animation/LinearInterpolator;-><init>()V

    check-cast v4, Landroid/animation/TimeInterpolator;

    invoke-virtual {v2, v4}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 147
    new-instance v4, Lbr/com/thomas/assistente/NeonPlayRing$$ExternalSyntheticLambda0;

    invoke-direct {v4, p0}, Lbr/com/thomas/assistente/NeonPlayRing$$ExternalSyntheticLambda0;-><init>(Lbr/com/thomas/assistente/NeonPlayRing;)V

    invoke-virtual {v2, v4}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 148
    nop

    .line 143
    .end local v2    # "$this$animator_u24lambda_u241\\1":Landroid/animation/ValueAnimator;
    .end local v3    # "$i$a$-apply-NeonPlayRing$animator$1\\1\\143\\0":I
    iput-object v1, p0, Lbr/com/thomas/assistente/NeonPlayRing;->animator:Landroid/animation/ValueAnimator;

    .line 149
    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lbr/com/thomas/assistente/NeonPlayRing;->setLayerType(ILandroid/graphics/Paint;)V

    .line 136
    return-void

    :array_0
    .array-data 4
        0x0
        0x43b40000    # 360.0f
    .end array-data
.end method

.method private static final animator$lambda$1$lambda$0(Lbr/com/thomas/assistente/NeonPlayRing;Landroid/animation/ValueAnimator;)V
    .locals 2
    .param p0, "this$0"    # Lbr/com/thomas/assistente/NeonPlayRing;
    .param p1, "it"    # Landroid/animation/ValueAnimator;

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 147
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type kotlin.Float"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    iput v0, p0, Lbr/com/thomas/assistente/NeonPlayRing;->rotation:F

    invoke-virtual {p0}, Lbr/com/thomas/assistente/NeonPlayRing;->invalidate()V

    return-void
.end method


# virtual methods
.method protected onDetachedFromWindow()V
    .locals 1

    .line 175
    iget-object v0, p0, Lbr/com/thomas/assistente/NeonPlayRing;->animator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 12
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    const-string v0, "canvas"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 160
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 161
    iget-boolean v0, p0, Lbr/com/thomas/assistente/NeonPlayRing;->enabled:Z

    if-nez v0, :cond_0

    return-void

    .line 162
    :cond_0
    invoke-virtual {p0}, Lbr/com/thomas/assistente/NeonPlayRing;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 163
    .local v0, "d":F
    const/high16 v1, 0x42180000    # 38.0f

    mul-float/2addr v1, v0

    .line 164
    .local v1, "radius":F
    iget-object v2, p0, Lbr/com/thomas/assistente/NeonPlayRing;->bounds:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lbr/com/thomas/assistente/NeonPlayRing;->getWidth()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    sub-float/2addr v3, v1

    invoke-virtual {p0}, Lbr/com/thomas/assistente/NeonPlayRing;->getHeight()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v4

    sub-float/2addr v5, v1

    invoke-virtual {p0}, Lbr/com/thomas/assistente/NeonPlayRing;->getWidth()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v6, v4

    add-float/2addr v6, v1

    invoke-virtual {p0}, Lbr/com/thomas/assistente/NeonPlayRing;->getHeight()I

    move-result v7

    int-to-float v7, v7

    div-float/2addr v7, v4

    add-float/2addr v7, v1

    invoke-virtual {v2, v3, v5, v6, v7}, Landroid/graphics/RectF;->set(FFFF)V

    .line 165
    iget-object v2, p0, Lbr/com/thomas/assistente/NeonPlayRing;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 166
    iget-object v2, p0, Lbr/com/thomas/assistente/NeonPlayRing;->paint:Landroid/graphics/Paint;

    const/high16 v3, 0x40800000    # 4.0f

    mul-float/2addr v3, v0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 167
    iget-object v2, p0, Lbr/com/thomas/assistente/NeonPlayRing;->paint:Landroid/graphics/Paint;

    iget-object v3, p0, Lbr/com/thomas/assistente/NeonPlayRing;->gradient:Landroid/graphics/SweepGradient;

    check-cast v3, Landroid/graphics/Shader;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 168
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 169
    iget v2, p0, Lbr/com/thomas/assistente/NeonPlayRing;->rotation:F

    invoke-virtual {p0}, Lbr/com/thomas/assistente/NeonPlayRing;->getWidth()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v4

    invoke-virtual {p0}, Lbr/com/thomas/assistente/NeonPlayRing;->getHeight()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v4

    invoke-virtual {p1, v2, v3, v5}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 170
    iget-object v7, p0, Lbr/com/thomas/assistente/NeonPlayRing;->bounds:Landroid/graphics/RectF;

    const/4 v10, 0x0

    iget-object v11, p0, Lbr/com/thomas/assistente/NeonPlayRing;->paint:Landroid/graphics/Paint;

    const/4 v8, 0x0

    const/high16 v9, 0x43b40000    # 360.0f

    move-object v6, p1

    .end local p1    # "canvas":Landroid/graphics/Canvas;
    .local v6, "canvas":Landroid/graphics/Canvas;
    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 171
    invoke-virtual {v6}, Landroid/graphics/Canvas;->restore()V

    .line 172
    iget-object p1, p0, Lbr/com/thomas/assistente/NeonPlayRing;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 173
    iget-object p1, p0, Lbr/com/thomas/assistente/NeonPlayRing;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 174
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 7
    .param p1, "w"    # I
    .param p2, "h"    # I
    .param p3, "oldw"    # I
    .param p4, "oldh"    # I

    .line 151
    new-instance v0, Landroid/graphics/SweepGradient;

    int-to-float v1, p1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    int-to-float v3, p2

    div-float/2addr v3, v2

    sget-object v2, Lbr/com/thomas/assistente/AppTheme;->INSTANCE:Lbr/com/thomas/assistente/AppTheme;

    invoke-virtual {p0}, Lbr/com/thomas/assistente/NeonPlayRing;->getContext()Landroid/content/Context;

    move-result-object v4

    const-string v5, "getContext(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Lbr/com/thomas/assistente/AppTheme;->accent(Landroid/content/Context;)I

    move-result v2

    sget-object v4, Lbr/com/thomas/assistente/AppTheme;->INSTANCE:Lbr/com/thomas/assistente/AppTheme;

    invoke-virtual {p0}, Lbr/com/thomas/assistente/NeonPlayRing;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4, v6}, Lbr/com/thomas/assistente/AppTheme;->accent(Landroid/content/Context;)I

    move-result v4

    const v5, -0xdf2601

    const v6, -0xdd1958

    filled-new-array {v2, v5, v6, v4}, [I

    move-result-object v2

    const/4 v4, 0x0

    invoke-direct {v0, v1, v3, v2, v4}, Landroid/graphics/SweepGradient;-><init>(FF[I[F)V

    iput-object v0, p0, Lbr/com/thomas/assistente/NeonPlayRing;->gradient:Landroid/graphics/SweepGradient;

    .line 152
    return-void
.end method

.method public final setState(ZZ)V
    .locals 1
    .param p1, "isPlaying"    # Z
    .param p2, "effects"    # Z

    .line 154
    iput-boolean p1, p0, Lbr/com/thomas/assistente/NeonPlayRing;->active:Z

    .line 155
    iput-boolean p2, p0, Lbr/com/thomas/assistente/NeonPlayRing;->enabled:Z

    .line 156
    iget-boolean v0, p0, Lbr/com/thomas/assistente/NeonPlayRing;->active:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lbr/com/thomas/assistente/NeonPlayRing;->enabled:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lbr/com/thomas/assistente/NeonPlayRing;->getWindowVisibility()I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lbr/com/thomas/assistente/NeonPlayRing;->animator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lbr/com/thomas/assistente/NeonPlayRing;->animator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 157
    :goto_0
    invoke-virtual {p0}, Lbr/com/thomas/assistente/NeonPlayRing;->invalidate()V

    .line 158
    return-void
.end method
