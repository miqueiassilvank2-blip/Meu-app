.class public final synthetic Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda113;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# instance fields
.field public final synthetic f$0:Ljava/util/LinkedHashSet;

.field public final synthetic f$1:Lbr/com/thomas/assistente/Track;


# direct methods
.method public synthetic constructor <init>(Ljava/util/LinkedHashSet;Lbr/com/thomas/assistente/Track;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda113;->f$0:Ljava/util/LinkedHashSet;

    iput-object p2, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda113;->f$1:Lbr/com/thomas/assistente/Track;

    return-void
.end method


# virtual methods
.method public final onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 2

    .line 0
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda113;->f$0:Ljava/util/LinkedHashSet;

    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda113;->f$1:Lbr/com/thomas/assistente/Track;

    invoke-static {v0, v1, p1, p2}, Lbr/com/thomas/assistente/MainActivity;->$r8$lambda$0Mmcvw6GoqBX1oIkyZKF3f8BGRA(Ljava/util/LinkedHashSet;Lbr/com/thomas/assistente/Track;Landroid/widget/CompoundButton;Z)V

    return-void
.end method
