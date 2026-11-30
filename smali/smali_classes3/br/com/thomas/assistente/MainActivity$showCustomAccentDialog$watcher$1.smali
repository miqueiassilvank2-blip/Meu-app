.class public final Lbr/com/thomas/assistente/MainActivity$showCustomAccentDialog$watcher$1;
.super Ljava/lang/Object;
.source "MainActivity.kt"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lbr/com/thomas/assistente/MainActivity;->showCustomAccentDialog(Lkotlin/jvm/functions/Function1;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMainActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainActivity.kt\nbr/com/thomas/assistente/MainActivity$showCustomAccentDialog$watcher$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,6841:1\n1#2:6842\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000%\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\r\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J*\u0010\u0002\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\u00072\u0006\u0010\t\u001a\u00020\u0007H\u0016J*\u0010\n\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u000b\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\u0007H\u0016J\u0012\u0010\u000c\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\rH\u0016\u00a8\u0006\u000e"
    }
    d2 = {
        "br/com/thomas/assistente/MainActivity$showCustomAccentDialog$watcher$1",
        "Landroid/text/TextWatcher;",
        "beforeTextChanged",
        "",
        "s",
        "",
        "start",
        "",
        "count",
        "after",
        "onTextChanged",
        "before",
        "afterTextChanged",
        "Landroid/text/Editable;",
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
.field final synthetic $hue:Landroid/widget/SeekBar;

.field final synthetic $saturation:Landroid/widget/SeekBar;

.field final synthetic $value:Landroid/widget/SeekBar;


# direct methods
.method constructor <init>(Landroid/widget/SeekBar;Landroid/widget/SeekBar;Landroid/widget/SeekBar;)V
    .locals 0
    .param p1, "$hue"    # Landroid/widget/SeekBar;
    .param p2, "$saturation"    # Landroid/widget/SeekBar;
    .param p3, "$value"    # Landroid/widget/SeekBar;

    iput-object p1, p0, Lbr/com/thomas/assistente/MainActivity$showCustomAccentDialog$watcher$1;->$hue:Landroid/widget/SeekBar;

    iput-object p2, p0, Lbr/com/thomas/assistente/MainActivity$showCustomAccentDialog$watcher$1;->$saturation:Landroid/widget/SeekBar;

    iput-object p3, p0, Lbr/com/thomas/assistente/MainActivity$showCustomAccentDialog$watcher$1;->$value:Landroid/widget/SeekBar;

    .line 1736
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0
    .param p1, "s"    # Landroid/text/Editable;

    .line 1736
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "start"    # I
    .param p3, "count"    # I
    .param p4, "after"    # I

    .line 1736
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 8
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "start"    # I
    .param p3, "before"    # I
    .param p4, "count"    # I

    .line 1736
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$showCustomAccentDialog$watcher$1;->$hue:Landroid/widget/SeekBar;

    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$showCustomAccentDialog$watcher$1;->$saturation:Landroid/widget/SeekBar;

    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$showCustomAccentDialog$watcher$1;->$value:Landroid/widget/SeekBar;

    :try_start_0
    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v3, p0

    check-cast v3, Lbr/com/thomas/assistente/MainActivity$showCustomAccentDialog$watcher$1;

    .line 6842
    .local v3, "$this$onTextChanged_u24lambda_u240\\1":Lbr/com/thomas/assistente/MainActivity$showCustomAccentDialog$watcher$1;
    const/4 v4, 0x0

    .line 1736
    .local v4, "$i$a$-runCatching-MainActivity$showCustomAccentDialog$watcher$1$onTextChanged$1\\1\\1736\\0":I
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    .local v5, "c\\1":I
    const/4 v6, 0x3

    new-array v6, v6, [F

    .local v6, "hsv\\1":[F
    invoke-static {v5, v6}, Landroid/graphics/Color;->colorToHSV(I[F)V

    const/4 v7, 0x0

    aget v7, v6, v7

    float-to-int v7, v7

    invoke-virtual {v0, v7}, Landroid/widget/SeekBar;->setProgress(I)V

    const/4 v0, 0x1

    aget v0, v6, v0

    const/16 v7, 0x64

    int-to-float v7, v7

    mul-float/2addr v0, v7

    float-to-int v0, v0

    invoke-virtual {v1, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    const/4 v0, 0x2

    aget v0, v6, v0

    mul-float/2addr v0, v7

    float-to-int v0, v0

    invoke-virtual {v2, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    .end local v3    # "$this$onTextChanged_u24lambda_u240\\1":Lbr/com/thomas/assistente/MainActivity$showCustomAccentDialog$watcher$1;
    .end local v4    # "$i$a$-runCatching-MainActivity$showCustomAccentDialog$watcher$1$onTextChanged$1\\1\\1736\\0":I
    .end local v5    # "c\\1":I
    .end local v6    # "hsv\\1":[F
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    return-void
.end method
