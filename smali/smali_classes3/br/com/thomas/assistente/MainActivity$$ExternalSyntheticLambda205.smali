.class public final synthetic Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda205;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# instance fields
.field public final synthetic f$0:Landroid/content/SharedPreferences;

.field public final synthetic f$1:I

.field public final synthetic f$2:Lbr/com/thomas/assistente/MainActivity;


# direct methods
.method public synthetic constructor <init>(Landroid/content/SharedPreferences;ILbr/com/thomas/assistente/MainActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda205;->f$0:Landroid/content/SharedPreferences;

    iput p2, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda205;->f$1:I

    iput-object p3, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda205;->f$2:Lbr/com/thomas/assistente/MainActivity;

    return-void
.end method


# virtual methods
.method public final onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 3

    .line 0
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda205;->f$0:Landroid/content/SharedPreferences;

    iget v1, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda205;->f$1:I

    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda205;->f$2:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0, v1, v2, p1, p2}, Lbr/com/thomas/assistente/MainActivity;->$r8$lambda$vX2CLREYTUyE_RTIzL3EZ_9ettk(Landroid/content/SharedPreferences;ILbr/com/thomas/assistente/MainActivity;Landroid/widget/CompoundButton;Z)V

    return-void
.end method
