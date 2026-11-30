.class public final synthetic Lbr/com/thomas/assistente/AudioDownloadService$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# instance fields
.field public final synthetic f$0:Ljava/util/ArrayDeque;

.field public final synthetic f$1:Lbr/com/thomas/assistente/AudioDownloadService;


# direct methods
.method public synthetic constructor <init>(Ljava/util/ArrayDeque;Lbr/com/thomas/assistente/AudioDownloadService;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbr/com/thomas/assistente/AudioDownloadService$$ExternalSyntheticLambda5;->f$0:Ljava/util/ArrayDeque;

    iput-object p2, p0, Lbr/com/thomas/assistente/AudioDownloadService$$ExternalSyntheticLambda5;->f$1:Lbr/com/thomas/assistente/AudioDownloadService;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    .line 0
    iget-object v0, p0, Lbr/com/thomas/assistente/AudioDownloadService$$ExternalSyntheticLambda5;->f$0:Ljava/util/ArrayDeque;

    iget-object v1, p0, Lbr/com/thomas/assistente/AudioDownloadService$$ExternalSyntheticLambda5;->f$1:Lbr/com/thomas/assistente/AudioDownloadService;

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result v2

    check-cast p2, Ljava/lang/Long;

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    move-object v5, p3

    check-cast v5, Ljava/lang/String;

    invoke-static/range {v0 .. v5}, Lbr/com/thomas/assistente/AudioDownloadService;->$r8$lambda$6jzSwPtLDj0vTISKcbrbXckoWig(Ljava/util/ArrayDeque;Lbr/com/thomas/assistente/AudioDownloadService;FJLjava/lang/String;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
