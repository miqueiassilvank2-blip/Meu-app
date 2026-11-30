.class public final synthetic Lbr/com/thomas/assistente/DownloadSearchAdapter$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic f$0:Lbr/com/thomas/assistente/DownloadSearchAdapter;

.field public final synthetic f$1:Lbr/com/thomas/assistente/YouTubeSearch$Item;


# direct methods
.method public synthetic constructor <init>(Lbr/com/thomas/assistente/DownloadSearchAdapter;Lbr/com/thomas/assistente/YouTubeSearch$Item;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbr/com/thomas/assistente/DownloadSearchAdapter$$ExternalSyntheticLambda4;->f$0:Lbr/com/thomas/assistente/DownloadSearchAdapter;

    iput-object p2, p0, Lbr/com/thomas/assistente/DownloadSearchAdapter$$ExternalSyntheticLambda4;->f$1:Lbr/com/thomas/assistente/YouTubeSearch$Item;

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .locals 2

    .line 0
    iget-object v0, p0, Lbr/com/thomas/assistente/DownloadSearchAdapter$$ExternalSyntheticLambda4;->f$0:Lbr/com/thomas/assistente/DownloadSearchAdapter;

    iget-object v1, p0, Lbr/com/thomas/assistente/DownloadSearchAdapter$$ExternalSyntheticLambda4;->f$1:Lbr/com/thomas/assistente/YouTubeSearch$Item;

    invoke-static {v0, v1, p1}, Lbr/com/thomas/assistente/DownloadSearchAdapter;->$r8$lambda$c2e4kIFNDMxkqMQpR7Hwj1QT4mg(Lbr/com/thomas/assistente/DownloadSearchAdapter;Lbr/com/thomas/assistente/YouTubeSearch$Item;Landroid/view/View;)Z

    move-result p1

    return p1
.end method
