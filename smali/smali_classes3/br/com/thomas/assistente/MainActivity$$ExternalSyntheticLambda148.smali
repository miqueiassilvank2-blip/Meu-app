.class public final synthetic Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda148;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# instance fields
.field public final synthetic f$0:Landroid/widget/SeekBar;

.field public final synthetic f$1:I

.field public final synthetic f$2:Landroid/content/SharedPreferences;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Lbr/com/thomas/assistente/MainActivity;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/SeekBar;ILandroid/content/SharedPreferences;Ljava/lang/String;Lbr/com/thomas/assistente/MainActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda148;->f$0:Landroid/widget/SeekBar;

    iput p2, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda148;->f$1:I

    iput-object p3, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda148;->f$2:Landroid/content/SharedPreferences;

    iput-object p4, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda148;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda148;->f$4:Lbr/com/thomas/assistente/MainActivity;

    return-void
.end method


# virtual methods
.method public final onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 7

    .line 0
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda148;->f$0:Landroid/widget/SeekBar;

    iget v1, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda148;->f$1:I

    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda148;->f$2:Landroid/content/SharedPreferences;

    iget-object v3, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda148;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda148;->f$4:Lbr/com/thomas/assistente/MainActivity;

    move-object v5, p1

    move v6, p2

    invoke-static/range {v0 .. v6}, Lbr/com/thomas/assistente/MainActivity;->$r8$lambda$2POrOOqx2VkkRjS7pjsw7wWkJqE(Landroid/widget/SeekBar;ILandroid/content/SharedPreferences;Ljava/lang/String;Lbr/com/thomas/assistente/MainActivity;Landroid/widget/CompoundButton;Z)V

    return-void
.end method
