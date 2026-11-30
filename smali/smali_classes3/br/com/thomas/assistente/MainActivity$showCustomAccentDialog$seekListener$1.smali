.class public final Lbr/com/thomas/assistente/MainActivity$showCustomAccentDialog$seekListener$1;
.super Ljava/lang/Object;
.source "MainActivity.kt"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lbr/com/thomas/assistente/MainActivity;->showCustomAccentDialog(Lkotlin/jvm/functions/Function1;)V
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
        "br/com/thomas/assistente/MainActivity$showCustomAccentDialog$seekListener$1",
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
.field final synthetic $hex:Landroid/widget/EditText;

.field final synthetic $hue:Landroid/widget/SeekBar;

.field final synthetic $saturation:Landroid/widget/SeekBar;

.field final synthetic $value:Landroid/widget/SeekBar;

.field final synthetic $watcher:Lbr/com/thomas/assistente/MainActivity$showCustomAccentDialog$watcher$1;


# direct methods
.method constructor <init>(Landroid/widget/EditText;Lbr/com/thomas/assistente/MainActivity$showCustomAccentDialog$watcher$1;Landroid/widget/SeekBar;Landroid/widget/SeekBar;Landroid/widget/SeekBar;)V
    .locals 0
    .param p1, "$hex"    # Landroid/widget/EditText;
    .param p2, "$watcher"    # Lbr/com/thomas/assistente/MainActivity$showCustomAccentDialog$watcher$1;
    .param p3, "$hue"    # Landroid/widget/SeekBar;
    .param p4, "$saturation"    # Landroid/widget/SeekBar;
    .param p5, "$value"    # Landroid/widget/SeekBar;

    iput-object p1, p0, Lbr/com/thomas/assistente/MainActivity$showCustomAccentDialog$seekListener$1;->$hex:Landroid/widget/EditText;

    iput-object p2, p0, Lbr/com/thomas/assistente/MainActivity$showCustomAccentDialog$seekListener$1;->$watcher:Lbr/com/thomas/assistente/MainActivity$showCustomAccentDialog$watcher$1;

    iput-object p3, p0, Lbr/com/thomas/assistente/MainActivity$showCustomAccentDialog$seekListener$1;->$hue:Landroid/widget/SeekBar;

    iput-object p4, p0, Lbr/com/thomas/assistente/MainActivity$showCustomAccentDialog$seekListener$1;->$saturation:Landroid/widget/SeekBar;

    iput-object p5, p0, Lbr/com/thomas/assistente/MainActivity$showCustomAccentDialog$seekListener$1;->$value:Landroid/widget/SeekBar;

    .line 1738
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 4
    .param p1, "bar"    # Landroid/widget/SeekBar;
    .param p2, "progress"    # I
    .param p3, "fromUser"    # Z

    .line 1738
    if-eqz p3, :cond_0

    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$showCustomAccentDialog$seekListener$1;->$hex:Landroid/widget/EditText;

    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$showCustomAccentDialog$seekListener$1;->$watcher:Lbr/com/thomas/assistente/MainActivity$showCustomAccentDialog$watcher$1;

    check-cast v1, Landroid/text/TextWatcher;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->removeTextChangedListener(Landroid/text/TextWatcher;)V

    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$showCustomAccentDialog$seekListener$1;->$hex:Landroid/widget/EditText;

    sget-object v1, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$showCustomAccentDialog$seekListener$1;->$hue:Landroid/widget/SeekBar;

    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$showCustomAccentDialog$seekListener$1;->$saturation:Landroid/widget/SeekBar;

    iget-object v3, p0, Lbr/com/thomas/assistente/MainActivity$showCustomAccentDialog$seekListener$1;->$value:Landroid/widget/SeekBar;

    invoke-static {v1, v2, v3}, Lbr/com/thomas/assistente/MainActivity;->access$showCustomAccentDialog$currentColor(Landroid/widget/SeekBar;Landroid/widget/SeekBar;Landroid/widget/SeekBar;)I

    move-result v1

    const v2, 0xffffff

    and-int/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v1, v2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    const-string v2, "#%06X"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "format(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$showCustomAccentDialog$seekListener$1;->$hex:Landroid/widget/EditText;

    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$showCustomAccentDialog$seekListener$1;->$hex:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-interface {v1}, Landroid/text/Editable;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSelection(I)V

    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$showCustomAccentDialog$seekListener$1;->$hex:Landroid/widget/EditText;

    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$showCustomAccentDialog$seekListener$1;->$watcher:Lbr/com/thomas/assistente/MainActivity$showCustomAccentDialog$watcher$1;

    check-cast v1, Landroid/text/TextWatcher;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    :cond_0
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0
    .param p1, "bar"    # Landroid/widget/SeekBar;

    .line 1738
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0
    .param p1, "bar"    # Landroid/widget/SeekBar;

    .line 1738
    return-void
.end method
