.class public final Lbr/com/thomas/assistente/MainActivity$showEqualizerScreen$effectCard$3;
.super Ljava/lang/Object;
.source "MainActivity.kt"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lbr/com/thomas/assistente/MainActivity;->showEqualizerScreen$effectCard(Landroid/content/SharedPreferences;Lbr/com/thomas/assistente/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000%\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\"\u0010\u0002\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\tH\u0016J\u0012\u0010\n\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005H\u0016J\u0012\u0010\u000b\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005H\u0016\u00a8\u0006\u000c"
    }
    d2 = {
        "br/com/thomas/assistente/MainActivity$showEqualizerScreen$effectCard$3",
        "Landroid/widget/SeekBar$OnSeekBarChangeListener;",
        "onProgressChanged",
        "",
        "bar",
        "Landroid/widget/SeekBar;",
        "progress",
        "",
        "fromUser",
        "",
        "onStartTrackingTouch",
        "onStopTrackingTouch",
        "app_debug"
    }
    k = 0x1
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $amount:Landroid/widget/TextView;

.field final synthetic $key:Ljava/lang/String;

.field final synthetic $prefs:Landroid/content/SharedPreferences;

.field final synthetic $toggle:Landroid/widget/Switch;

.field final synthetic this$0:Lbr/com/thomas/assistente/MainActivity;


# direct methods
.method constructor <init>(Landroid/content/SharedPreferences;Ljava/lang/String;Landroid/widget/Switch;Landroid/widget/TextView;Lbr/com/thomas/assistente/MainActivity;)V
    .locals 0
    .param p1, "$prefs"    # Landroid/content/SharedPreferences;
    .param p2, "$key"    # Ljava/lang/String;
    .param p3, "$toggle"    # Landroid/widget/Switch;
    .param p4, "$amount"    # Landroid/widget/TextView;
    .param p5, "$receiver"    # Lbr/com/thomas/assistente/MainActivity;

    iput-object p1, p0, Lbr/com/thomas/assistente/MainActivity$showEqualizerScreen$effectCard$3;->$prefs:Landroid/content/SharedPreferences;

    iput-object p2, p0, Lbr/com/thomas/assistente/MainActivity$showEqualizerScreen$effectCard$3;->$key:Ljava/lang/String;

    iput-object p3, p0, Lbr/com/thomas/assistente/MainActivity$showEqualizerScreen$effectCard$3;->$toggle:Landroid/widget/Switch;

    iput-object p4, p0, Lbr/com/thomas/assistente/MainActivity$showEqualizerScreen$effectCard$3;->$amount:Landroid/widget/TextView;

    iput-object p5, p0, Lbr/com/thomas/assistente/MainActivity$showEqualizerScreen$effectCard$3;->this$0:Lbr/com/thomas/assistente/MainActivity;

    .line 6518
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 4
    .param p1, "bar"    # Landroid/widget/SeekBar;
    .param p2, "progress"    # I
    .param p3, "fromUser"    # Z

    .line 6520
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$showEqualizerScreen$effectCard$3;->$amount:Landroid/widget/TextView;

    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$showEqualizerScreen$effectCard$3;->$key:Ljava/lang/String;

    invoke-static {v0, v1, p2}, Lbr/com/thomas/assistente/MainActivity;->access$showEqualizerScreen$effectCard$updateAmount(Landroid/widget/TextView;Ljava/lang/String;I)V

    .line 6521
    if-eqz p3, :cond_2

    .line 6522
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$showEqualizerScreen$effectCard$3;->$prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$showEqualizerScreen$effectCard$3;->$key:Ljava/lang/String;

    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$showEqualizerScreen$effectCard$3;->$key:Ljava/lang/String;

    const-string v3, "extra"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    const/16 v2, 0xa

    :goto_0
    mul-int/2addr v2, p2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 6523
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$showEqualizerScreen$effectCard$3;->$toggle:Landroid/widget/Switch;

    if-lez p2, :cond_1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    invoke-virtual {v0, v3}, Landroid/widget/Switch;->setChecked(Z)V

    .line 6524
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$showEqualizerScreen$effectCard$3;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0}, Lbr/com/thomas/assistente/MainActivity;->access$showEqualizerScreen$sendUpdate(Lbr/com/thomas/assistente/MainActivity;)V

    .line 6526
    :cond_2
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0
    .param p1, "bar"    # Landroid/widget/SeekBar;

    .line 6527
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0
    .param p1, "bar"    # Landroid/widget/SeekBar;

    .line 6528
    return-void
.end method
