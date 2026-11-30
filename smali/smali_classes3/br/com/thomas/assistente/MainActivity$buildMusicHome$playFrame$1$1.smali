.class public final Lbr/com/thomas/assistente/MainActivity$buildMusicHome$playFrame$1$1;
.super Landroid/view/View;
.source "MainActivity.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lbr/com/thomas/assistente/MainActivity;->buildMusicHome()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMainActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainActivity.kt\nbr/com/thomas/assistente/MainActivity$buildMusicHome$playFrame$1$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,6841:1\n1#2:6842\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001d\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0014R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0008"
    }
    d2 = {
        "br/com/thomas/assistente/MainActivity$buildMusicHome$playFrame$1$1",
        "Landroid/view/View;",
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

.field final synthetic this$0:Lbr/com/thomas/assistente/MainActivity;


# direct methods
.method constructor <init>(Lbr/com/thomas/assistente/MainActivity;)V
    .locals 4
    .param p1, "$receiver"    # Lbr/com/thomas/assistente/MainActivity;

    iput-object p1, p0, Lbr/com/thomas/assistente/MainActivity$buildMusicHome$playFrame$1$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    .line 646
    move-object v0, p1

    check-cast v0, Landroid/content/Context;

    invoke-direct {p0, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    .line 6842
    move-object v1, v0

    .local v1, "$this$paint_u24lambda_u240\\1":Landroid/graphics/Paint;
    const/4 v2, 0x0

    .line 646
    .local v2, "$i$a$-apply-MainActivity$buildMusicHome$playFrame$1$1$paint$1\\1\\646\\0":I
    const/4 v3, -0x1

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 v3, 0x2

    invoke-static {p1, v3}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    sget-object v3, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .end local v1    # "$this$paint_u24lambda_u240\\1":Landroid/graphics/Paint;
    .end local v2    # "$i$a$-apply-MainActivity$buildMusicHome$playFrame$1$1$paint$1\\1\\646\\0":I
    iput-object v0, p0, Lbr/com/thomas/assistente/MainActivity$buildMusicHome$playFrame$1$1;->paint:Landroid/graphics/Paint;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 10
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    const-string v0, "canvas"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 646
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$buildMusicHome$playFrame$1$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    const/4 v1, 0x3

    invoke-static {v0, v1}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v0

    int-to-float v2, v0

    .local v2, "inset":F
    invoke-virtual {p0}, Lbr/com/thomas/assistente/MainActivity$buildMusicHome$playFrame$1$1;->getWidth()I

    move-result v0

    int-to-float v0, v0

    sub-float v4, v0, v2

    invoke-virtual {p0}, Lbr/com/thomas/assistente/MainActivity$buildMusicHome$playFrame$1$1;->getHeight()I

    move-result v0

    int-to-float v0, v0

    sub-float v5, v0, v2

    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$buildMusicHome$playFrame$1$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0}, Lbr/com/thomas/assistente/MainActivity;->access$getMiniProgressFraction$p(Lbr/com/thomas/assistente/MainActivity;)F

    move-result v0

    const/high16 v1, 0x43b40000    # 360.0f

    mul-float v7, v0, v1

    const/4 v8, 0x0

    iget-object v9, p0, Lbr/com/thomas/assistente/MainActivity$buildMusicHome$playFrame$1$1;->paint:Landroid/graphics/Paint;

    const/high16 v6, -0x3d4c0000    # -90.0f

    move v3, v2

    move-object v1, p1

    .end local p1    # "canvas":Landroid/graphics/Canvas;
    .local v1, "canvas":Landroid/graphics/Canvas;
    invoke-virtual/range {v1 .. v9}, Landroid/graphics/Canvas;->drawArc(FFFFFFZLandroid/graphics/Paint;)V

    return-void
.end method
