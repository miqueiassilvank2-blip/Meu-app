.class public final Lbr/com/thomas/assistente/DownloadSearchAdapter$ResultHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "DownloadSearchAdapter.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lbr/com/thomas/assistente/DownloadSearchAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ResultHolder"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0013\u0018\u00002\u00020\u0001BO\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\u0008\u001a\u00020\t\u0012\u0006\u0010\n\u001a\u00020\t\u0012\u0006\u0010\u000b\u001a\u00020\t\u0012\u0006\u0010\u000c\u001a\u00020\r\u0012\u0006\u0010\u000e\u001a\u00020\u000f\u0012\u0006\u0010\u0010\u001a\u00020\r\u00a2\u0006\u0004\u0008\u0011\u0010\u0012R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0014R\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0015\u0010\u0016R\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0017\u0010\u0018R\u0011\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0019\u0010\u001aR\u0011\u0010\n\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001b\u0010\u001aR\u0011\u0010\u000b\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001c\u0010\u001aR\u0011\u0010\u000c\u001a\u00020\r\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001d\u0010\u001eR\u0011\u0010\u000e\u001a\u00020\u000f\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001f\u0010 R\u0011\u0010\u0010\u001a\u00020\r\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008!\u0010\u001e\u00a8\u0006\""
    }
    d2 = {
        "Lbr/com/thomas/assistente/DownloadSearchAdapter$ResultHolder;",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        "row",
        "Landroid/view/View;",
        "image",
        "Lbr/com/thomas/assistente/SafeImageView;",
        "check",
        "Landroid/widget/CheckBox;",
        "title",
        "Landroid/widget/TextView;",
        "detail",
        "action",
        "spinner",
        "Landroid/widget/ProgressBar;",
        "previewMark",
        "Lbr/com/thomas/assistente/DownloadSearchAdapter$SoundBarsView;",
        "loading",
        "<init>",
        "(Landroid/view/View;Lbr/com/thomas/assistente/SafeImageView;Landroid/widget/CheckBox;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ProgressBar;Lbr/com/thomas/assistente/DownloadSearchAdapter$SoundBarsView;Landroid/widget/ProgressBar;)V",
        "getRow",
        "()Landroid/view/View;",
        "getImage",
        "()Lbr/com/thomas/assistente/SafeImageView;",
        "getCheck",
        "()Landroid/widget/CheckBox;",
        "getTitle",
        "()Landroid/widget/TextView;",
        "getDetail",
        "getAction",
        "getSpinner",
        "()Landroid/widget/ProgressBar;",
        "getPreviewMark",
        "()Lbr/com/thomas/assistente/DownloadSearchAdapter$SoundBarsView;",
        "getLoading",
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
.field private final action:Landroid/widget/TextView;

.field private final check:Landroid/widget/CheckBox;

.field private final detail:Landroid/widget/TextView;

.field private final image:Lbr/com/thomas/assistente/SafeImageView;

.field private final loading:Landroid/widget/ProgressBar;

.field private final previewMark:Lbr/com/thomas/assistente/DownloadSearchAdapter$SoundBarsView;

.field private final row:Landroid/view/View;

.field private final spinner:Landroid/widget/ProgressBar;

.field private final title:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/view/View;Lbr/com/thomas/assistente/SafeImageView;Landroid/widget/CheckBox;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ProgressBar;Lbr/com/thomas/assistente/DownloadSearchAdapter$SoundBarsView;Landroid/widget/ProgressBar;)V
    .locals 1
    .param p1, "row"    # Landroid/view/View;
    .param p2, "image"    # Lbr/com/thomas/assistente/SafeImageView;
    .param p3, "check"    # Landroid/widget/CheckBox;
    .param p4, "title"    # Landroid/widget/TextView;
    .param p5, "detail"    # Landroid/widget/TextView;
    .param p6, "action"    # Landroid/widget/TextView;
    .param p7, "spinner"    # Landroid/widget/ProgressBar;
    .param p8, "previewMark"    # Lbr/com/thomas/assistente/DownloadSearchAdapter$SoundBarsView;
    .param p9, "loading"    # Landroid/widget/ProgressBar;

    const-string v0, "row"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "image"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "check"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "title"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "detail"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "action"

    invoke-static {p6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "spinner"

    invoke-static {p7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "previewMark"

    invoke-static {p8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "loading"

    invoke-static {p9, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 34
    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 31
    iput-object p1, p0, Lbr/com/thomas/assistente/DownloadSearchAdapter$ResultHolder;->row:Landroid/view/View;

    iput-object p2, p0, Lbr/com/thomas/assistente/DownloadSearchAdapter$ResultHolder;->image:Lbr/com/thomas/assistente/SafeImageView;

    iput-object p3, p0, Lbr/com/thomas/assistente/DownloadSearchAdapter$ResultHolder;->check:Landroid/widget/CheckBox;

    .line 32
    iput-object p4, p0, Lbr/com/thomas/assistente/DownloadSearchAdapter$ResultHolder;->title:Landroid/widget/TextView;

    iput-object p5, p0, Lbr/com/thomas/assistente/DownloadSearchAdapter$ResultHolder;->detail:Landroid/widget/TextView;

    iput-object p6, p0, Lbr/com/thomas/assistente/DownloadSearchAdapter$ResultHolder;->action:Landroid/widget/TextView;

    .line 33
    iput-object p7, p0, Lbr/com/thomas/assistente/DownloadSearchAdapter$ResultHolder;->spinner:Landroid/widget/ProgressBar;

    iput-object p8, p0, Lbr/com/thomas/assistente/DownloadSearchAdapter$ResultHolder;->previewMark:Lbr/com/thomas/assistente/DownloadSearchAdapter$SoundBarsView;

    .line 34
    iput-object p9, p0, Lbr/com/thomas/assistente/DownloadSearchAdapter$ResultHolder;->loading:Landroid/widget/ProgressBar;

    .line 31
    return-void
.end method


# virtual methods
.method public final getAction()Landroid/widget/TextView;
    .locals 1

    .line 32
    iget-object v0, p0, Lbr/com/thomas/assistente/DownloadSearchAdapter$ResultHolder;->action:Landroid/widget/TextView;

    return-object v0
.end method

.method public final getCheck()Landroid/widget/CheckBox;
    .locals 1

    .line 31
    iget-object v0, p0, Lbr/com/thomas/assistente/DownloadSearchAdapter$ResultHolder;->check:Landroid/widget/CheckBox;

    return-object v0
.end method

.method public final getDetail()Landroid/widget/TextView;
    .locals 1

    .line 32
    iget-object v0, p0, Lbr/com/thomas/assistente/DownloadSearchAdapter$ResultHolder;->detail:Landroid/widget/TextView;

    return-object v0
.end method

.method public final getImage()Lbr/com/thomas/assistente/SafeImageView;
    .locals 1

    .line 31
    iget-object v0, p0, Lbr/com/thomas/assistente/DownloadSearchAdapter$ResultHolder;->image:Lbr/com/thomas/assistente/SafeImageView;

    return-object v0
.end method

.method public final getLoading()Landroid/widget/ProgressBar;
    .locals 1

    .line 34
    iget-object v0, p0, Lbr/com/thomas/assistente/DownloadSearchAdapter$ResultHolder;->loading:Landroid/widget/ProgressBar;

    return-object v0
.end method

.method public final getPreviewMark()Lbr/com/thomas/assistente/DownloadSearchAdapter$SoundBarsView;
    .locals 1

    .line 33
    iget-object v0, p0, Lbr/com/thomas/assistente/DownloadSearchAdapter$ResultHolder;->previewMark:Lbr/com/thomas/assistente/DownloadSearchAdapter$SoundBarsView;

    return-object v0
.end method

.method public final getRow()Landroid/view/View;
    .locals 1

    .line 31
    iget-object v0, p0, Lbr/com/thomas/assistente/DownloadSearchAdapter$ResultHolder;->row:Landroid/view/View;

    return-object v0
.end method

.method public final getSpinner()Landroid/widget/ProgressBar;
    .locals 1

    .line 33
    iget-object v0, p0, Lbr/com/thomas/assistente/DownloadSearchAdapter$ResultHolder;->spinner:Landroid/widget/ProgressBar;

    return-object v0
.end method

.method public final getTitle()Landroid/widget/TextView;
    .locals 1

    .line 32
    iget-object v0, p0, Lbr/com/thomas/assistente/DownloadSearchAdapter$ResultHolder;->title:Landroid/widget/TextView;

    return-object v0
.end method
