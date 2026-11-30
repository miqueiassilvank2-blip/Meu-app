.class public final synthetic Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda146;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Z

.field public final synthetic f$1:Lbr/com/thomas/assistente/MainActivity;

.field public final synthetic f$2:Lbr/com/thomas/assistente/RecentDownload;


# direct methods
.method public synthetic constructor <init>(ZLbr/com/thomas/assistente/MainActivity;Lbr/com/thomas/assistente/RecentDownload;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda146;->f$0:Z

    iput-object p2, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda146;->f$1:Lbr/com/thomas/assistente/MainActivity;

    iput-object p3, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda146;->f$2:Lbr/com/thomas/assistente/RecentDownload;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-boolean v0, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda146;->f$0:Z

    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda146;->f$1:Lbr/com/thomas/assistente/MainActivity;

    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda146;->f$2:Lbr/com/thomas/assistente/RecentDownload;

    invoke-static {v0, v1, v2}, Lbr/com/thomas/assistente/MainActivity;->$r8$lambda$w0YrWSLFAjt5DQ-S_6aMw33Hw3w(ZLbr/com/thomas/assistente/MainActivity;Lbr/com/thomas/assistente/RecentDownload;)V

    return-void
.end method
