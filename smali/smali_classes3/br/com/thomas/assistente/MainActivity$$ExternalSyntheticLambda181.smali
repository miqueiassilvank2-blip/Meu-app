.class public final synthetic Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda181;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Lcom/yausername/youtubedl_android/YoutubeDLRequest;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lcom/yausername/youtubedl_android/YoutubeDLRequest;Ljava/lang/String;Ljava/util/List;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda181;->f$0:Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    iput-object p2, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda181;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda181;->f$2:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 3

    .line 0
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda181;->f$0:Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda181;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda181;->f$2:Ljava/util/List;

    invoke-static {v0, v1, v2}, Lbr/com/thomas/assistente/MainActivity;->$r8$lambda$vb7mFwHJdGNjOou379LVV_MqhvE(Lcom/yausername/youtubedl_android/YoutubeDLRequest;Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
