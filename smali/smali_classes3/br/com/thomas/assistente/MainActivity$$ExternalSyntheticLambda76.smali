.class public final synthetic Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda76;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lbr/com/thomas/assistente/MainActivity;

.field public final synthetic f$1:Lbr/com/thomas/assistente/PlaylistEntity;

.field public final synthetic f$2:Z

.field public final synthetic f$3:Ljava/lang/Long;


# direct methods
.method public synthetic constructor <init>(Lbr/com/thomas/assistente/MainActivity;Lbr/com/thomas/assistente/PlaylistEntity;ZLjava/lang/Long;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda76;->f$0:Lbr/com/thomas/assistente/MainActivity;

    iput-object p2, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda76;->f$1:Lbr/com/thomas/assistente/PlaylistEntity;

    iput-boolean p3, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda76;->f$2:Z

    iput-object p4, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda76;->f$3:Ljava/lang/Long;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda76;->f$0:Lbr/com/thomas/assistente/MainActivity;

    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda76;->f$1:Lbr/com/thomas/assistente/PlaylistEntity;

    iget-boolean v2, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda76;->f$2:Z

    iget-object v3, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda76;->f$3:Ljava/lang/Long;

    invoke-static {v0, v1, v2, v3}, Lbr/com/thomas/assistente/MainActivity;->$r8$lambda$lYMcryQ81wE0TV1H1z367ssKD2Q(Lbr/com/thomas/assistente/MainActivity;Lbr/com/thomas/assistente/PlaylistEntity;ZLjava/lang/Long;)V

    return-void
.end method
