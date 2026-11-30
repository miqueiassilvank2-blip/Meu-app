.class public final synthetic Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda265;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Lbr/com/thomas/assistente/YouTubeSearch$Item;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lbr/com/thomas/assistente/YouTubeSearch$Item;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda265;->f$0:Lbr/com/thomas/assistente/YouTubeSearch$Item;

    iput-boolean p2, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda265;->f$1:Z

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda265;->f$0:Lbr/com/thomas/assistente/YouTubeSearch$Item;

    iget-boolean v1, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda265;->f$1:Z

    invoke-static {v0, v1}, Lbr/com/thomas/assistente/MainActivity;->$r8$lambda$cR7gZ21NuKAishfpT2zFxT7viyE(Lbr/com/thomas/assistente/YouTubeSearch$Item;Z)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
