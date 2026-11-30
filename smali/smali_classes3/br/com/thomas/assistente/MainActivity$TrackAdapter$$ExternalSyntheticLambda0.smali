.class public final synthetic Lbr/com/thomas/assistente/MainActivity$TrackAdapter$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lbr/com/thomas/assistente/MainActivity$TrackHolder;

.field public final synthetic f$1:Lbr/com/thomas/assistente/MainActivity$TrackAdapter;

.field public final synthetic f$2:Lbr/com/thomas/assistente/Track;


# direct methods
.method public synthetic constructor <init>(Lbr/com/thomas/assistente/MainActivity$TrackHolder;Lbr/com/thomas/assistente/MainActivity$TrackAdapter;Lbr/com/thomas/assistente/Track;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbr/com/thomas/assistente/MainActivity$TrackAdapter$$ExternalSyntheticLambda0;->f$0:Lbr/com/thomas/assistente/MainActivity$TrackHolder;

    iput-object p2, p0, Lbr/com/thomas/assistente/MainActivity$TrackAdapter$$ExternalSyntheticLambda0;->f$1:Lbr/com/thomas/assistente/MainActivity$TrackAdapter;

    iput-object p3, p0, Lbr/com/thomas/assistente/MainActivity$TrackAdapter$$ExternalSyntheticLambda0;->f$2:Lbr/com/thomas/assistente/Track;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$TrackAdapter$$ExternalSyntheticLambda0;->f$0:Lbr/com/thomas/assistente/MainActivity$TrackHolder;

    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$TrackAdapter$$ExternalSyntheticLambda0;->f$1:Lbr/com/thomas/assistente/MainActivity$TrackAdapter;

    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$TrackAdapter$$ExternalSyntheticLambda0;->f$2:Lbr/com/thomas/assistente/Track;

    invoke-static {v0, v1, v2}, Lbr/com/thomas/assistente/MainActivity$TrackAdapter;->$r8$lambda$XP4BcoKUgNwbUsGQT6asHoL9WKw(Lbr/com/thomas/assistente/MainActivity$TrackHolder;Lbr/com/thomas/assistente/MainActivity$TrackAdapter;Lbr/com/thomas/assistente/Track;)V

    return-void
.end method
