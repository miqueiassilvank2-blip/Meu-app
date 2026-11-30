.class public final Lbr/com/thomas/assistente/MainActivity$showCustomization$bodyScroll$1;
.super Landroid/widget/ScrollView;
.source "MainActivity.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lbr/com/thomas/assistente/MainActivity;->showCustomization()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0019\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0005H\u0014\u00a8\u0006\u0007"
    }
    d2 = {
        "br/com/thomas/assistente/MainActivity$showCustomization$bodyScroll$1",
        "Landroid/widget/ScrollView;",
        "onMeasure",
        "",
        "widthMeasureSpec",
        "",
        "heightMeasureSpec",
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
.field final synthetic this$0:Lbr/com/thomas/assistente/MainActivity;


# direct methods
.method constructor <init>(Lbr/com/thomas/assistente/MainActivity;)V
    .locals 1
    .param p1, "$receiver"    # Lbr/com/thomas/assistente/MainActivity;

    iput-object p1, p0, Lbr/com/thomas/assistente/MainActivity$showCustomization$bodyScroll$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    .line 1113
    move-object v0, p1

    check-cast v0, Landroid/content/Context;

    invoke-direct {p0, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected onMeasure(II)V
    .locals 5
    .param p1, "widthMeasureSpec"    # I
    .param p2, "heightMeasureSpec"    # I

    .line 1115
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$showCustomization$bodyScroll$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0}, Lbr/com/thomas/assistente/MainActivity;->access$getScreenHeight(Lbr/com/thomas/assistente/MainActivity;)I

    move-result v0

    int-to-float v0, v0

    const v1, 0x3f6147ae    # 0.88f

    mul-float/2addr v0, v1

    float-to-int v0, v0

    .line 1116
    .local v0, "maxDialogHeight":I
    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$showCustomization$bodyScroll$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    const/16 v2, 0x190

    invoke-static {v1, v2}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v1

    .line 1117
    .local v1, "fixedContentEstimate":I
    sub-int v2, v0, v1

    iget-object v3, p0, Lbr/com/thomas/assistente/MainActivity$showCustomization$bodyScroll$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    const/16 v4, 0x78

    invoke-static {v3, v4}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v3

    invoke-static {v2, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v2

    .line 1118
    .local v2, "availableHeight":I
    iget-object v3, p0, Lbr/com/thomas/assistente/MainActivity$showCustomization$bodyScroll$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v3}, Lbr/com/thomas/assistente/MainActivity;->access$getScreenHeight(Lbr/com/thomas/assistente/MainActivity;)I

    move-result v3

    int-to-float v3, v3

    const v4, 0x3eb851ec    # 0.36f

    mul-float/2addr v3, v4

    float-to-int v3, v3

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 1119
    .local v3, "maxScrollHeight":I
    const/high16 v4, -0x80000000

    invoke-static {v3, v4}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v4

    invoke-super {p0, p1, v4}, Landroid/widget/ScrollView;->onMeasure(II)V

    .line 1120
    return-void
.end method
