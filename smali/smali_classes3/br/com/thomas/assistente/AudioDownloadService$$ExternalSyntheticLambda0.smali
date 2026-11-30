.class public final synthetic Lbr/com/thomas/assistente/AudioDownloadService$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lbr/com/thomas/assistente/AudioDownloadService;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lbr/com/thomas/assistente/AudioDownloadService;Ljava/io/File;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbr/com/thomas/assistente/AudioDownloadService$$ExternalSyntheticLambda0;->f$0:Lbr/com/thomas/assistente/AudioDownloadService;

    iput-object p2, p0, Lbr/com/thomas/assistente/AudioDownloadService$$ExternalSyntheticLambda0;->f$1:Ljava/io/File;

    iput-object p3, p0, Lbr/com/thomas/assistente/AudioDownloadService$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    .line 0
    iget-object v0, p0, Lbr/com/thomas/assistente/AudioDownloadService$$ExternalSyntheticLambda0;->f$0:Lbr/com/thomas/assistente/AudioDownloadService;

    iget-object v1, p0, Lbr/com/thomas/assistente/AudioDownloadService$$ExternalSyntheticLambda0;->f$1:Ljava/io/File;

    iget-object v2, p0, Lbr/com/thomas/assistente/AudioDownloadService$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    check-cast p1, Landroid/net/Uri;

    invoke-static {v0, v1, v2, p1}, Lbr/com/thomas/assistente/AudioDownloadService;->$r8$lambda$8GK3m6rpN2cHsUd-KXKAYyWS-lo(Lbr/com/thomas/assistente/AudioDownloadService;Ljava/io/File;Ljava/lang/String;Landroid/net/Uri;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
