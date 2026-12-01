.class public final Lbr/com/thomas/assistente/HideTracksClickListener;
.super Ljava/lang/Object;
.source "HideTracksClickListener.kt"

# interfaces
.implements Landroid/view/View$OnClickListener;

# instance fields
.field private final activity:Lbr/com/thomas/assistente/MainActivity;

# direct methods
.method public constructor <init>(Lbr/com/thomas/assistente/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lbr/com/thomas/assistente/HideTracksClickListener;->activity:Lbr/com/thomas/assistente/MainActivity;
    return-void
.end method

# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object v0, p0, Lbr/com/thomas/assistente/HideTracksClickListener;->activity:Lbr/com/thomas/assistente/MainActivity;
    if-eqz v0, :done
    invoke-virtual {v0}, Lbr/com/thomas/assistente/MainActivity;->hideSelectedTracks()V
    :done
    return-void
.end method
