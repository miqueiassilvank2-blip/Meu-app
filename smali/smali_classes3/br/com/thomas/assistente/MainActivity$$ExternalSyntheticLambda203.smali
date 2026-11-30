.class public final synthetic Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda203;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# instance fields
.field public final synthetic f$0:Ljava/util/Set;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Landroid/content/SharedPreferences;

.field public final synthetic f$3:Lbr/com/thomas/assistente/MainActivity;


# direct methods
.method public synthetic constructor <init>(Ljava/util/Set;Ljava/lang/String;Landroid/content/SharedPreferences;Lbr/com/thomas/assistente/MainActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda203;->f$0:Ljava/util/Set;

    iput-object p2, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda203;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda203;->f$2:Landroid/content/SharedPreferences;

    iput-object p4, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda203;->f$3:Lbr/com/thomas/assistente/MainActivity;

    return-void
.end method


# virtual methods
.method public final onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 6

    .line 0
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda203;->f$0:Ljava/util/Set;

    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda203;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda203;->f$2:Landroid/content/SharedPreferences;

    iget-object v3, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda203;->f$3:Lbr/com/thomas/assistente/MainActivity;

    move-object v4, p1

    move v5, p2

    invoke-static/range {v0 .. v5}, Lbr/com/thomas/assistente/MainActivity;->$r8$lambda$nzSU-sFPCgAzvBhpZYHm10gtNPQ(Ljava/util/Set;Ljava/lang/String;Landroid/content/SharedPreferences;Lbr/com/thomas/assistente/MainActivity;Landroid/widget/CompoundButton;Z)V

    return-void
.end method
