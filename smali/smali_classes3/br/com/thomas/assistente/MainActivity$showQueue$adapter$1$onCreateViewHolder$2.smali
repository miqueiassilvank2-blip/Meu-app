.class public final Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1$onCreateViewHolder$2;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "MainActivity.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1;->onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\t*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0004\u0010\u0005R\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\n\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u0005R\u0011\u0010\u000c\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u0005R\u0011\u0010\u000e\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0005\u00a8\u0006\u0010"
    }
    d2 = {
        "br/com/thomas/assistente/MainActivity$showQueue$adapter$1$onCreateViewHolder$2",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        "grip",
        "Landroid/widget/TextView;",
        "getGrip",
        "()Landroid/widget/TextView;",
        "cover",
        "Lbr/com/thomas/assistente/SafeImageView;",
        "getCover",
        "()Lbr/com/thomas/assistente/SafeImageView;",
        "name",
        "getName",
        "by",
        "getBy",
        "del",
        "getDel",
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
.field private final by:Landroid/widget/TextView;

.field private final cover:Lbr/com/thomas/assistente/SafeImageView;

.field private final del:Landroid/widget/TextView;

.field private final grip:Landroid/widget/TextView;

.field private final name:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/widget/TextView;Lbr/com/thomas/assistente/SafeImageView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/LinearLayout;)V
    .locals 1
    .param p1, "$handle"    # Landroid/widget/TextView;
    .param p2, "$art"    # Lbr/com/thomas/assistente/SafeImageView;
    .param p3, "$title"    # Landroid/widget/TextView;
    .param p4, "$artist"    # Landroid/widget/TextView;
    .param p5, "$remove"    # Landroid/widget/TextView;
    .param p6, "$row"    # Landroid/widget/LinearLayout;

    .line 5788
    move-object v0, p6

    check-cast v0, Landroid/view/View;

    invoke-direct {p0, v0}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    iput-object p1, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1$onCreateViewHolder$2;->grip:Landroid/widget/TextView;

    iput-object p2, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1$onCreateViewHolder$2;->cover:Lbr/com/thomas/assistente/SafeImageView;

    iput-object p3, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1$onCreateViewHolder$2;->name:Landroid/widget/TextView;

    iput-object p4, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1$onCreateViewHolder$2;->by:Landroid/widget/TextView;

    iput-object p5, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1$onCreateViewHolder$2;->del:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final getBy()Landroid/widget/TextView;
    .locals 1

    .line 5788
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1$onCreateViewHolder$2;->by:Landroid/widget/TextView;

    return-object v0
.end method

.method public final getCover()Lbr/com/thomas/assistente/SafeImageView;
    .locals 1

    .line 5788
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1$onCreateViewHolder$2;->cover:Lbr/com/thomas/assistente/SafeImageView;

    return-object v0
.end method

.method public final getDel()Landroid/widget/TextView;
    .locals 1

    .line 5788
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1$onCreateViewHolder$2;->del:Landroid/widget/TextView;

    return-object v0
.end method

.method public final getGrip()Landroid/widget/TextView;
    .locals 1

    .line 5788
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1$onCreateViewHolder$2;->grip:Landroid/widget/TextView;

    return-object v0
.end method

.method public final getName()Landroid/widget/TextView;
    .locals 1

    .line 5788
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1$onCreateViewHolder$2;->name:Landroid/widget/TextView;

    return-object v0
.end method
