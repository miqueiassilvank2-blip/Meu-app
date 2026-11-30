.class final Lbr/com/thomas/assistente/MainActivity$CollectionHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "MainActivity.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lbr/com/thomas/assistente/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CollectionHolder"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u000c\u0008\u0002\u0018\u00002\u00020\u0001B/\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0008\u0012\u0006\u0010\t\u001a\u00020\u0008\u00a2\u0006\u0004\u0008\n\u0010\u000bR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u0011\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\rR\u0011\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012R\u0011\u0010\t\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0012\u00a8\u0006\u0014"
    }
    d2 = {
        "Lbr/com/thomas/assistente/MainActivity$CollectionHolder;",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        "row",
        "Landroid/widget/LinearLayout;",
        "cover",
        "Landroid/widget/ImageView;",
        "labels",
        "title",
        "Landroid/widget/TextView;",
        "subtitle",
        "<init>",
        "(Landroid/widget/LinearLayout;Landroid/widget/ImageView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;)V",
        "getRow",
        "()Landroid/widget/LinearLayout;",
        "getCover",
        "()Landroid/widget/ImageView;",
        "getLabels",
        "getTitle",
        "()Landroid/widget/TextView;",
        "getSubtitle",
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
.field private final cover:Landroid/widget/ImageView;

.field private final labels:Landroid/widget/LinearLayout;

.field private final row:Landroid/widget/LinearLayout;

.field private final subtitle:Landroid/widget/TextView;

.field private final title:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/widget/LinearLayout;Landroid/widget/ImageView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 1
    .param p1, "row"    # Landroid/widget/LinearLayout;
    .param p2, "cover"    # Landroid/widget/ImageView;
    .param p3, "labels"    # Landroid/widget/LinearLayout;
    .param p4, "title"    # Landroid/widget/TextView;
    .param p5, "subtitle"    # Landroid/widget/TextView;

    const-string v0, "row"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "cover"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "labels"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "title"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "subtitle"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2344
    move-object v0, p1

    check-cast v0, Landroid/view/View;

    invoke-direct {p0, v0}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    iput-object p1, p0, Lbr/com/thomas/assistente/MainActivity$CollectionHolder;->row:Landroid/widget/LinearLayout;

    iput-object p2, p0, Lbr/com/thomas/assistente/MainActivity$CollectionHolder;->cover:Landroid/widget/ImageView;

    iput-object p3, p0, Lbr/com/thomas/assistente/MainActivity$CollectionHolder;->labels:Landroid/widget/LinearLayout;

    iput-object p4, p0, Lbr/com/thomas/assistente/MainActivity$CollectionHolder;->title:Landroid/widget/TextView;

    iput-object p5, p0, Lbr/com/thomas/assistente/MainActivity$CollectionHolder;->subtitle:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final getCover()Landroid/widget/ImageView;
    .locals 1

    .line 2344
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$CollectionHolder;->cover:Landroid/widget/ImageView;

    return-object v0
.end method

.method public final getLabels()Landroid/widget/LinearLayout;
    .locals 1

    .line 2344
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$CollectionHolder;->labels:Landroid/widget/LinearLayout;

    return-object v0
.end method

.method public final getRow()Landroid/widget/LinearLayout;
    .locals 1

    .line 2344
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$CollectionHolder;->row:Landroid/widget/LinearLayout;

    return-object v0
.end method

.method public final getSubtitle()Landroid/widget/TextView;
    .locals 1

    .line 2344
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$CollectionHolder;->subtitle:Landroid/widget/TextView;

    return-object v0
.end method

.method public final getTitle()Landroid/widget/TextView;
    .locals 1

    .line 2344
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$CollectionHolder;->title:Landroid/widget/TextView;

    return-object v0
.end method
