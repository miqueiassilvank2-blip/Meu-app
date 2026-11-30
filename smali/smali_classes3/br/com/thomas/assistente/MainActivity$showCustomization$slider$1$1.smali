.class public final Lbr/com/thomas/assistente/MainActivity$showCustomization$slider$1$1;
.super Ljava/lang/Object;
.source "MainActivity.kt"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lbr/com/thomas/assistente/MainActivity;->showCustomization$slider(Lbr/com/thomas/assistente/MainActivity;Ljava/util/Map;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Ljava/util/List;Ljava/util/List;Landroid/widget/TextView;Landroid/widget/TextView;Ljava/util/Map;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000%\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J \u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\tH\u0016J\u0010\u0010\n\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u000b\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016\u00a8\u0006\u000c"
    }
    d2 = {
        "br/com/thomas/assistente/MainActivity$showCustomization$slider$1$1",
        "Landroid/widget/SeekBar$OnSeekBarChangeListener;",
        "onProgressChanged",
        "",
        "seekBar",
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
.field final synthetic $applyThemeToDialog:Lkotlin/jvm/internal/Ref$ObjectRef;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $history:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $key:Ljava/lang/String;

.field final synthetic $liveValues:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $min:I

.field final synthetic $redo:Landroid/widget/TextView;

.field final synthetic $redoStack:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $sectionRefreshers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;>;>;"
        }
    .end annotation
.end field

.field final synthetic $undo:Landroid/widget/TextView;

.field final synthetic $unit:Ljava/lang/String;

.field final synthetic $updatePreview:Lkotlin/jvm/internal/Ref$ObjectRef;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $value:Landroid/widget/TextView;

.field final synthetic this$0:Lbr/com/thomas/assistente/MainActivity;


# direct methods
.method public static synthetic $r8$lambda$38EnO48lqYnAu56fBFh4OD0hLOE(Lbr/com/thomas/assistente/MainActivity;Ljava/lang/String;Landroid/widget/SeekBar;I)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lbr/com/thomas/assistente/MainActivity$showCustomization$slider$1$1;->onStopTrackingTouch$lambda$0(Lbr/com/thomas/assistente/MainActivity;Ljava/lang/String;Landroid/widget/SeekBar;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Landroid/widget/TextView;ILjava/lang/String;Ljava/util/Map;Ljava/lang/String;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lbr/com/thomas/assistente/MainActivity;Ljava/util/List;Ljava/util/List;Landroid/widget/TextView;Landroid/widget/TextView;Ljava/util/Map;)V
    .locals 0
    .param p1, "$value"    # Landroid/widget/TextView;
    .param p2, "$min"    # I
    .param p3, "$unit"    # Ljava/lang/String;
    .param p4, "$liveValues"    # Ljava/util/Map;
    .param p5, "$key"    # Ljava/lang/String;
    .param p6, "$applyThemeToDialog"    # Lkotlin/jvm/internal/Ref$ObjectRef;
    .param p7, "$updatePreview"    # Lkotlin/jvm/internal/Ref$ObjectRef;
    .param p8, "$receiver"    # Lbr/com/thomas/assistente/MainActivity;
    .param p9, "$history"    # Ljava/util/List;
    .param p10, "$redoStack"    # Ljava/util/List;
    .param p11, "$undo"    # Landroid/widget/TextView;
    .param p12, "$redo"    # Landroid/widget/TextView;
    .param p13, "$sectionRefreshers"    # Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/TextView;",
            "I",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/lang/String;",
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;>;",
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;>;",
            "Lbr/com/thomas/assistente/MainActivity;",
            "Ljava/util/List<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;>;",
            "Ljava/util/List<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;>;",
            "Landroid/widget/TextView;",
            "Landroid/widget/TextView;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;>;>;)V"
        }
    .end annotation

    iput-object p1, p0, Lbr/com/thomas/assistente/MainActivity$showCustomization$slider$1$1;->$value:Landroid/widget/TextView;

    iput p2, p0, Lbr/com/thomas/assistente/MainActivity$showCustomization$slider$1$1;->$min:I

    iput-object p3, p0, Lbr/com/thomas/assistente/MainActivity$showCustomization$slider$1$1;->$unit:Ljava/lang/String;

    iput-object p4, p0, Lbr/com/thomas/assistente/MainActivity$showCustomization$slider$1$1;->$liveValues:Ljava/util/Map;

    iput-object p5, p0, Lbr/com/thomas/assistente/MainActivity$showCustomization$slider$1$1;->$key:Ljava/lang/String;

    iput-object p6, p0, Lbr/com/thomas/assistente/MainActivity$showCustomization$slider$1$1;->$applyThemeToDialog:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object p7, p0, Lbr/com/thomas/assistente/MainActivity$showCustomization$slider$1$1;->$updatePreview:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object p8, p0, Lbr/com/thomas/assistente/MainActivity$showCustomization$slider$1$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    iput-object p9, p0, Lbr/com/thomas/assistente/MainActivity$showCustomization$slider$1$1;->$history:Ljava/util/List;

    iput-object p10, p0, Lbr/com/thomas/assistente/MainActivity$showCustomization$slider$1$1;->$redoStack:Ljava/util/List;

    iput-object p11, p0, Lbr/com/thomas/assistente/MainActivity$showCustomization$slider$1$1;->$undo:Landroid/widget/TextView;

    iput-object p12, p0, Lbr/com/thomas/assistente/MainActivity$showCustomization$slider$1$1;->$redo:Landroid/widget/TextView;

    iput-object p13, p0, Lbr/com/thomas/assistente/MainActivity$showCustomization$slider$1$1;->$sectionRefreshers:Ljava/util/Map;

    .line 1363
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final onStopTrackingTouch$lambda$0(Lbr/com/thomas/assistente/MainActivity;Ljava/lang/String;Landroid/widget/SeekBar;I)Lkotlin/Unit;
    .locals 2
    .param p0, "this$0"    # Lbr/com/thomas/assistente/MainActivity;
    .param p1, "$key"    # Ljava/lang/String;
    .param p2, "$seekBar"    # Landroid/widget/SeekBar;
    .param p3, "$min"    # I

    .line 1377
    sget-object v0, Lbr/com/thomas/assistente/AppTheme;->INSTANCE:Lbr/com/thomas/assistente/AppTheme;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lbr/com/thomas/assistente/AppTheme;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 1378
    invoke-virtual {p2}, Landroid/widget/SeekBar;->getProgress()I

    move-result v1

    add-int/2addr v1, p3

    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1379
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 4
    .param p1, "seekBar"    # Landroid/widget/SeekBar;
    .param p2, "progress"    # I
    .param p3, "fromUser"    # Z

    const-string v0, "seekBar"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1365
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$showCustomization$slider$1$1;->$value:Landroid/widget/TextView;

    iget v1, p0, Lbr/com/thomas/assistente/MainActivity$showCustomization$slider$1$1;->$min:I

    add-int/2addr v1, p2

    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$showCustomization$slider$1$1;->$unit:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1366
    if-eqz p3, :cond_0

    .line 1367
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$showCustomization$slider$1$1;->$liveValues:Ljava/util/Map;

    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$showCustomization$slider$1$1;->$key:Ljava/lang/String;

    iget v2, p0, Lbr/com/thomas/assistente/MainActivity$showCustomization$slider$1$1;->$min:I

    add-int/2addr v2, p2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1368
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$showCustomization$slider$1$1;->$applyThemeToDialog:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v0, v0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/functions/Function0;

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    .line 1369
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$showCustomization$slider$1$1;->$updatePreview:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v0, v0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/functions/Function0;

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    .line 1371
    :cond_0
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 1
    .param p1, "seekBar"    # Landroid/widget/SeekBar;

    const-string v0, "seekBar"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1373
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 12
    .param p1, "seekBar"    # Landroid/widget/SeekBar;

    const-string v0, "seekBar"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1376
    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$showCustomization$slider$1$1;->$history:Ljava/util/List;

    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$showCustomization$slider$1$1;->$redoStack:Ljava/util/List;

    iget-object v3, p0, Lbr/com/thomas/assistente/MainActivity$showCustomization$slider$1$1;->$applyThemeToDialog:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v4, p0, Lbr/com/thomas/assistente/MainActivity$showCustomization$slider$1$1;->$updatePreview:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v5, p0, Lbr/com/thomas/assistente/MainActivity$showCustomization$slider$1$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    iget-object v6, p0, Lbr/com/thomas/assistente/MainActivity$showCustomization$slider$1$1;->$undo:Landroid/widget/TextView;

    iget-object v7, p0, Lbr/com/thomas/assistente/MainActivity$showCustomization$slider$1$1;->$redo:Landroid/widget/TextView;

    iget-object v8, p0, Lbr/com/thomas/assistente/MainActivity$showCustomization$slider$1$1;->$sectionRefreshers:Ljava/util/Map;

    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$showCustomization$slider$1$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    iget-object v9, p0, Lbr/com/thomas/assistente/MainActivity$showCustomization$slider$1$1;->$key:Ljava/lang/String;

    iget v10, p0, Lbr/com/thomas/assistente/MainActivity$showCustomization$slider$1$1;->$min:I

    move-object v11, v9

    new-instance v9, Lbr/com/thomas/assistente/MainActivity$showCustomization$slider$1$1$$ExternalSyntheticLambda0;

    invoke-direct {v9, v0, v11, p1, v10}, Lbr/com/thomas/assistente/MainActivity$showCustomization$slider$1$1$$ExternalSyntheticLambda0;-><init>(Lbr/com/thomas/assistente/MainActivity;Ljava/lang/String;Landroid/widget/SeekBar;I)V

    invoke-static/range {v1 .. v9}, Lbr/com/thomas/assistente/MainActivity;->access$showCustomization$change(Ljava/util/List;Ljava/util/List;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lbr/com/thomas/assistente/MainActivity;Landroid/widget/TextView;Landroid/widget/TextView;Ljava/util/Map;Lkotlin/jvm/functions/Function0;)V

    .line 1380
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$showCustomization$slider$1$1;->$liveValues:Ljava/util/Map;

    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$showCustomization$slider$1$1;->$key:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1381
    return-void
.end method
