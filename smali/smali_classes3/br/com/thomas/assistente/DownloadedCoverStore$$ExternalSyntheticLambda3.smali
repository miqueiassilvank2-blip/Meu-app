.class public final synthetic Lbr/com/thomas/assistente/DownloadedCoverStore$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/content/SharedPreferences;

.field public final synthetic f$1:Landroid/content/Context;

.field public final synthetic f$2:Lkotlin/jvm/functions/Function4;


# direct methods
.method public synthetic constructor <init>(Landroid/content/SharedPreferences;Landroid/content/Context;Lkotlin/jvm/functions/Function4;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbr/com/thomas/assistente/DownloadedCoverStore$$ExternalSyntheticLambda3;->f$0:Landroid/content/SharedPreferences;

    iput-object p2, p0, Lbr/com/thomas/assistente/DownloadedCoverStore$$ExternalSyntheticLambda3;->f$1:Landroid/content/Context;

    iput-object p3, p0, Lbr/com/thomas/assistente/DownloadedCoverStore$$ExternalSyntheticLambda3;->f$2:Lkotlin/jvm/functions/Function4;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lbr/com/thomas/assistente/DownloadedCoverStore$$ExternalSyntheticLambda3;->f$0:Landroid/content/SharedPreferences;

    iget-object v1, p0, Lbr/com/thomas/assistente/DownloadedCoverStore$$ExternalSyntheticLambda3;->f$1:Landroid/content/Context;

    iget-object v2, p0, Lbr/com/thomas/assistente/DownloadedCoverStore$$ExternalSyntheticLambda3;->f$2:Lkotlin/jvm/functions/Function4;

    invoke-static {v0, v1, v2}, Lbr/com/thomas/assistente/DownloadedCoverStore;->$r8$lambda$OKR7gOaG6DzOKjlZFPkHjqm6KEk(Landroid/content/SharedPreferences;Landroid/content/Context;Lkotlin/jvm/functions/Function4;)V

    return-void
.end method
