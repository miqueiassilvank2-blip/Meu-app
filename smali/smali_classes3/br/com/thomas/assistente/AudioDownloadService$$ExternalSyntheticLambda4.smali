.class public final synthetic Lbr/com/thomas/assistente/AudioDownloadService$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:I

.field public final synthetic f$1:J

.field public final synthetic f$2:Lbr/com/thomas/assistente/AudioDownloadService;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Ljava/nio/channels/FileChannel;

.field public final synthetic f$5:Ljava/util/concurrent/atomic/AtomicLong;

.field public final synthetic f$6:J


# direct methods
.method public synthetic constructor <init>(IJLbr/com/thomas/assistente/AudioDownloadService;Ljava/lang/String;Ljava/nio/channels/FileChannel;Ljava/util/concurrent/atomic/AtomicLong;J)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lbr/com/thomas/assistente/AudioDownloadService$$ExternalSyntheticLambda4;->f$0:I

    iput-wide p2, p0, Lbr/com/thomas/assistente/AudioDownloadService$$ExternalSyntheticLambda4;->f$1:J

    iput-object p4, p0, Lbr/com/thomas/assistente/AudioDownloadService$$ExternalSyntheticLambda4;->f$2:Lbr/com/thomas/assistente/AudioDownloadService;

    iput-object p5, p0, Lbr/com/thomas/assistente/AudioDownloadService$$ExternalSyntheticLambda4;->f$3:Ljava/lang/String;

    iput-object p6, p0, Lbr/com/thomas/assistente/AudioDownloadService$$ExternalSyntheticLambda4;->f$4:Ljava/nio/channels/FileChannel;

    iput-object p7, p0, Lbr/com/thomas/assistente/AudioDownloadService$$ExternalSyntheticLambda4;->f$5:Ljava/util/concurrent/atomic/AtomicLong;

    iput-wide p8, p0, Lbr/com/thomas/assistente/AudioDownloadService$$ExternalSyntheticLambda4;->f$6:J

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 9

    .line 0
    iget v0, p0, Lbr/com/thomas/assistente/AudioDownloadService$$ExternalSyntheticLambda4;->f$0:I

    iget-wide v1, p0, Lbr/com/thomas/assistente/AudioDownloadService$$ExternalSyntheticLambda4;->f$1:J

    iget-object v3, p0, Lbr/com/thomas/assistente/AudioDownloadService$$ExternalSyntheticLambda4;->f$2:Lbr/com/thomas/assistente/AudioDownloadService;

    iget-object v4, p0, Lbr/com/thomas/assistente/AudioDownloadService$$ExternalSyntheticLambda4;->f$3:Ljava/lang/String;

    iget-object v5, p0, Lbr/com/thomas/assistente/AudioDownloadService$$ExternalSyntheticLambda4;->f$4:Ljava/nio/channels/FileChannel;

    iget-object v6, p0, Lbr/com/thomas/assistente/AudioDownloadService$$ExternalSyntheticLambda4;->f$5:Ljava/util/concurrent/atomic/AtomicLong;

    iget-wide v7, p0, Lbr/com/thomas/assistente/AudioDownloadService$$ExternalSyntheticLambda4;->f$6:J

    invoke-static/range {v0 .. v8}, Lbr/com/thomas/assistente/AudioDownloadService;->$r8$lambda$ingVwWWEAegEptFN2AqpPrvEfFQ(IJLbr/com/thomas/assistente/AudioDownloadService;Ljava/lang/String;Ljava/nio/channels/FileChannel;Ljava/util/concurrent/atomic/AtomicLong;J)V

    return-void
.end method
