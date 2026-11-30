.class public final synthetic Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda38;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/content/SharedPreferences;

.field public final synthetic f$1:Landroid/widget/CheckBox;

.field public final synthetic f$2:Lbr/com/thomas/assistente/MainActivity;

.field public final synthetic f$3:Lbr/com/thomas/assistente/YouTubeSearch$Item;


# direct methods
.method public synthetic constructor <init>(Landroid/content/SharedPreferences;Landroid/widget/CheckBox;Lbr/com/thomas/assistente/MainActivity;Lbr/com/thomas/assistente/YouTubeSearch$Item;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda38;->f$0:Landroid/content/SharedPreferences;

    iput-object p2, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda38;->f$1:Landroid/widget/CheckBox;

    iput-object p3, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda38;->f$2:Lbr/com/thomas/assistente/MainActivity;

    iput-object p4, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda38;->f$3:Lbr/com/thomas/assistente/YouTubeSearch$Item;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 6

    .line 0
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda38;->f$0:Landroid/content/SharedPreferences;

    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda38;->f$1:Landroid/widget/CheckBox;

    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda38;->f$2:Lbr/com/thomas/assistente/MainActivity;

    iget-object v3, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda38;->f$3:Lbr/com/thomas/assistente/YouTubeSearch$Item;

    move-object v4, p1

    move v5, p2

    invoke-static/range {v0 .. v5}, Lbr/com/thomas/assistente/MainActivity;->$r8$lambda$RKdWAAYmx2xepu9mttD3KtUlZZM(Landroid/content/SharedPreferences;Landroid/widget/CheckBox;Lbr/com/thomas/assistente/MainActivity;Lbr/com/thomas/assistente/YouTubeSearch$Item;Landroid/content/DialogInterface;I)V

    return-void
.end method
