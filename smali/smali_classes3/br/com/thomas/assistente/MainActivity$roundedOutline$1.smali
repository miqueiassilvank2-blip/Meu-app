.class public final Lbr/com/thomas/assistente/MainActivity$roundedOutline$1;
.super Landroid/view/ViewOutlineProvider;
.source "MainActivity.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lbr/com/thomas/assistente/MainActivity;->roundedOutline(I)Lbr/com/thomas/assistente/MainActivity$roundedOutline$1;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001d\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016\u00a8\u0006\u0008"
    }
    d2 = {
        "br/com/thomas/assistente/MainActivity$roundedOutline$1",
        "Landroid/view/ViewOutlineProvider;",
        "getOutline",
        "",
        "view",
        "Landroid/view/View;",
        "outline",
        "Landroid/graphics/Outline;",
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
.field final synthetic $radius:I

.field final synthetic this$0:Lbr/com/thomas/assistente/MainActivity;


# direct methods
.method constructor <init>(ILbr/com/thomas/assistente/MainActivity;)V
    .locals 0
    .param p1, "$radius"    # I
    .param p2, "$receiver"    # Lbr/com/thomas/assistente/MainActivity;

    iput p1, p0, Lbr/com/thomas/assistente/MainActivity$roundedOutline$1;->$radius:I

    iput-object p2, p0, Lbr/com/thomas/assistente/MainActivity$roundedOutline$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    .line 1752
    invoke-direct {p0}, Landroid/view/ViewOutlineProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public getOutline(Landroid/view/View;Landroid/graphics/Outline;)V
    .locals 9
    .param p1, "view"    # Landroid/view/View;
    .param p2, "outline"    # Landroid/graphics/Outline;

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "outline"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1753
    iget v0, p0, Lbr/com/thomas/assistente/MainActivity$roundedOutline$1;->$radius:I

    if-gez v0, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p2, v2, v2, v0, v1}, Landroid/graphics/Outline;->setOval(IIII)V

    move-object v3, p2

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v6

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v7

    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$roundedOutline$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    iget v1, p0, Lbr/com/thomas/assistente/MainActivity$roundedOutline$1;->$radius:I

    invoke-static {v0, v1}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v0

    int-to-float v8, v0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v3, p2

    .end local p2    # "outline":Landroid/graphics/Outline;
    .local v3, "outline":Landroid/graphics/Outline;
    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Outline;->setRoundRect(IIIIF)V

    :goto_0
    return-void
.end method
