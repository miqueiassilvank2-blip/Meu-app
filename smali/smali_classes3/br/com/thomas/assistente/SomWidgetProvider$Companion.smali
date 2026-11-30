.class public final Lbr/com/thomas/assistente/SomWidgetProvider$Companion;
.super Ljava/lang/Object;
.source "SomWidgetProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lbr/com/thomas/assistente/SomWidgetProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nSomWidgetProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SomWidgetProvider.kt\nbr/com/thomas/assistente/SomWidgetProvider$Companion\n+ 2 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,85:1\n13826#2,2:86\n1#3:88\n*S KotlinDebug\n*F\n+ 1 SomWidgetProvider.kt\nbr/com/thomas/assistente/SomWidgetProvider$Companion\n*L\n30#1:86,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000>\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u000e\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000bJ \u0010\u000c\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u0010H\u0002J \u0010\u0011\u001a\u00020\u00122\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u0013\u001a\u00020\u00052\u0006\u0010\u0014\u001a\u00020\u0010H\u0002J\u0018\u0010\u0015\u001a\u00020\u00162\u0006\u0010\u0017\u001a\u00020\u00162\u0006\u0010\n\u001a\u00020\u000bH\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0018"
    }
    d2 = {
        "Lbr/com/thomas/assistente/SomWidgetProvider$Companion;",
        "",
        "<init>",
        "()V",
        "ACTION_PREVIOUS",
        "",
        "ACTION_TOGGLE",
        "ACTION_NEXT",
        "refresh",
        "",
        "context",
        "Landroid/content/Context;",
        "update",
        "manager",
        "Landroid/appwidget/AppWidgetManager;",
        "id",
        "",
        "serviceIntent",
        "Landroid/app/PendingIntent;",
        "action",
        "request",
        "rounded",
        "Landroid/graphics/Bitmap;",
        "source",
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


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lbr/com/thomas/assistente/SomWidgetProvider$Companion;-><init>()V

    return-void
.end method

.method public static final synthetic access$update(Lbr/com/thomas/assistente/SomWidgetProvider$Companion;Landroid/content/Context;Landroid/appwidget/AppWidgetManager;I)V
    .locals 0
    .param p0, "$this"    # Lbr/com/thomas/assistente/SomWidgetProvider$Companion;
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "manager"    # Landroid/appwidget/AppWidgetManager;
    .param p3, "id"    # I

    .line 22
    invoke-direct {p0, p1, p2, p3}, Lbr/com/thomas/assistente/SomWidgetProvider$Companion;->update(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;I)V

    return-void
.end method

.method private final rounded(Landroid/graphics/Bitmap;Landroid/content/Context;)Landroid/graphics/Bitmap;
    .locals 11
    .param p1, "source"    # Landroid/graphics/Bitmap;
    .param p2, "context"    # Landroid/content/Context;

    .line 69
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    const/16 v2, 0x100

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 70
    .local v0, "side":I
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    sub-int/2addr v1, v0

    div-int/lit8 v1, v1, 0x2

    .line 71
    .local v1, "left":I
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    sub-int/2addr v3, v0

    div-int/lit8 v3, v3, 0x2

    .line 72
    .local v3, "top":I
    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v2, v2, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    const-string v4, "createBitmap(...)"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 73
    .local v2, "result":Landroid/graphics/Bitmap;
    new-instance v4, Landroid/graphics/Canvas;

    invoke-direct {v4, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 74
    .local v4, "canvas":Landroid/graphics/Canvas;
    new-instance v5, Landroid/graphics/Paint;

    const/4 v6, 0x3

    invoke-direct {v5, v6}, Landroid/graphics/Paint;-><init>(I)V

    .line 75
    .local v5, "paint":Landroid/graphics/Paint;
    new-instance v6, Landroid/graphics/RectF;

    const/4 v7, 0x0

    const/high16 v8, 0x43800000    # 256.0f

    invoke-direct {v6, v7, v7, v8, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 76
    .local v6, "rect":Landroid/graphics/RectF;
    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v7

    iget v7, v7, Landroid/util/DisplayMetrics;->density:F

    const/high16 v8, 0x41a00000    # 20.0f

    mul-float/2addr v7, v8

    .line 77
    .local v7, "radius":F
    invoke-virtual {v4, v6, v7, v7, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 78
    new-instance v8, Landroid/graphics/PorterDuffXfermode;

    sget-object v9, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v8, v9}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    check-cast v8, Landroid/graphics/Xfermode;

    invoke-virtual {v5, v8}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 79
    new-instance v8, Landroid/graphics/Rect;

    add-int v9, v1, v0

    add-int v10, v3, v0

    invoke-direct {v8, v1, v3, v9, v10}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 80
    .local v8, "sourceRect":Landroid/graphics/Rect;
    invoke-virtual {v4, p1, v8, v6, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 81
    return-object v2
.end method

.method private final serviceIntent(Landroid/content/Context;Ljava/lang/String;I)Landroid/app/PendingIntent;
    .locals 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "action"    # Ljava/lang/String;
    .param p3, "request"    # I

    .line 63
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lbr/com/thomas/assistente/MusicService;

    invoke-direct {v0, p1, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, p2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "setAction(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 64
    .local v0, "intent":Landroid/content/Intent;
    nop

    .line 65
    nop

    .line 64
    const/high16 v1, 0xc000000

    invoke-static {p1, p3, v0, v1}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    const-string v2, "getService(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v1
.end method

.method private final update(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;I)V
    .locals 9
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "manager"    # Landroid/appwidget/AppWidgetManager;
    .param p3, "id"    # I

    .line 34
    new-instance v0, Landroid/widget/RemoteViews;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    sget v2, Lbr/com/thomas/assistente/R$layout;->som_widget:I

    invoke-direct {v0, v1, v2}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    .line 35
    .local v0, "views":Landroid/widget/RemoteViews;
    const-string v1, "widget_state"

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 36
    .local v1, "prefs":Landroid/content/SharedPreferences;
    sget v3, Lbr/com/thomas/assistente/R$id;->widget_title:I

    const-string v4, "title"

    const-string v5, "Toque numa m\u00fasica"

    invoke-interface {v1, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v0, v3, v4}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 37
    sget v3, Lbr/com/thomas/assistente/R$id;->widget_artist:I

    const-string v4, "artist"

    const-string v5, ""

    invoke-interface {v1, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v0, v3, v4}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 38
    sget v3, Lbr/com/thomas/assistente/R$id;->widget_title:I

    sget-object v4, Lbr/com/thomas/assistente/AppTheme;->INSTANCE:Lbr/com/thomas/assistente/AppTheme;

    invoke-virtual {v4, p1}, Lbr/com/thomas/assistente/AppTheme;->textPrimary(Landroid/content/Context;)I

    move-result v4

    invoke-virtual {v0, v3, v4}, Landroid/widget/RemoteViews;->setTextColor(II)V

    .line 39
    sget v3, Lbr/com/thomas/assistente/R$id;->widget_artist:I

    sget-object v4, Lbr/com/thomas/assistente/AppTheme;->INSTANCE:Lbr/com/thomas/assistente/AppTheme;

    invoke-virtual {v4, p1}, Lbr/com/thomas/assistente/AppTheme;->textSecondary(Landroid/content/Context;)I

    move-result v4

    invoke-virtual {v0, v3, v4}, Landroid/widget/RemoteViews;->setTextColor(II)V

    .line 40
    sget v3, Lbr/com/thomas/assistente/R$id;->widget_previous:I

    sget-object v4, Lbr/com/thomas/assistente/AppTheme;->INSTANCE:Lbr/com/thomas/assistente/AppTheme;

    invoke-virtual {v4, p1}, Lbr/com/thomas/assistente/AppTheme;->accent(Landroid/content/Context;)I

    move-result v4

    const-string v5, "setColorFilter"

    invoke-virtual {v0, v3, v5, v4}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    .line 41
    sget v3, Lbr/com/thomas/assistente/R$id;->widget_play:I

    sget-object v4, Lbr/com/thomas/assistente/AppTheme;->INSTANCE:Lbr/com/thomas/assistente/AppTheme;

    invoke-virtual {v4, p1}, Lbr/com/thomas/assistente/AppTheme;->accent(Landroid/content/Context;)I

    move-result v4

    invoke-virtual {v0, v3, v5, v4}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    .line 42
    sget v3, Lbr/com/thomas/assistente/R$id;->widget_next:I

    sget-object v4, Lbr/com/thomas/assistente/AppTheme;->INSTANCE:Lbr/com/thomas/assistente/AppTheme;

    invoke-virtual {v4, p1}, Lbr/com/thomas/assistente/AppTheme;->accent(Landroid/content/Context;)I

    move-result v4

    invoke-virtual {v0, v3, v5, v4}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    .line 43
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1f

    if-lt v3, v4, :cond_0

    .line 44
    sget v3, Lbr/com/thomas/assistente/R$id;->widget_root:I

    .line 45
    sget-object v4, Lbr/com/thomas/assistente/AppTheme;->INSTANCE:Lbr/com/thomas/assistente/AppTheme;

    invoke-virtual {v4, p1}, Lbr/com/thomas/assistente/AppTheme;->bg(Landroid/content/Context;)I

    move-result v4

    invoke-static {v4}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v4

    .line 44
    const-string v5, "setBackgroundTintList"

    invoke-virtual {v0, v3, v5, v4}, Landroid/widget/RemoteViews;->setColorStateList(ILjava/lang/String;Landroid/content/res/ColorStateList;)V

    .line 47
    :cond_0
    sget v3, Lbr/com/thomas/assistente/R$id;->widget_play:I

    const-string v4, "playing"

    invoke-interface {v1, v4, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_1

    sget v2, Lbr/com/thomas/assistente/R$drawable;->ic_player_pause:I

    goto :goto_0

    :cond_1
    sget v2, Lbr/com/thomas/assistente/R$drawable;->ic_player_play:I

    :goto_0
    invoke-virtual {v0, v3, v2}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    .line 48
    const-string v2, "cover"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 49
    .local v2, "path":Ljava/lang/String;
    if-eqz v2, :cond_3

    move-object v4, v2

    .line 88
    .local v4, "it\\1":Ljava/lang/String;
    const/4 v5, 0x0

    .line 49
    .local v5, "$i$a$-let-SomWidgetProvider$Companion$update$bitmap$1\\1\\49\\0":I
    sget-object v6, Lbr/com/thomas/assistente/SomWidgetProvider;->Companion:Lbr/com/thomas/assistente/SomWidgetProvider$Companion;

    :try_start_0
    sget-object v7, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 88
    .local v6, "$this$update_u24lambda_u242_u24lambda_u241\\2":Lbr/com/thomas/assistente/SomWidgetProvider$Companion;
    const/4 v7, 0x0

    .line 49
    .local v7, "$i$a$-runCatching-SomWidgetProvider$Companion$update$bitmap$1$1\\2\\49\\1":I
    invoke-static {v4}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v8

    .end local v6    # "$this$update_u24lambda_u242_u24lambda_u241\\2":Lbr/com/thomas/assistente/SomWidgetProvider$Companion;
    .end local v7    # "$i$a$-runCatching-SomWidgetProvider$Companion$update$bitmap$1$1\\2\\49\\1":I
    invoke-static {v8}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v6

    sget-object v7, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v6}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    :goto_1
    invoke-static {v6}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    goto :goto_2

    :cond_2
    move-object v3, v6

    :goto_2
    check-cast v3, Landroid/graphics/Bitmap;

    .line 50
    .end local v4    # "it\\1":Ljava/lang/String;
    .end local v5    # "$i$a$-let-SomWidgetProvider$Companion$update$bitmap$1\\1\\49\\0":I
    .local v3, "bitmap":Landroid/graphics/Bitmap;
    :cond_3
    if-eqz v3, :cond_4

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v4

    if-nez v4, :cond_4

    sget v4, Lbr/com/thomas/assistente/R$id;->widget_cover:I

    invoke-direct {p0, v3, p1}, Lbr/com/thomas/assistente/SomWidgetProvider$Companion;->rounded(Landroid/graphics/Bitmap;Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    goto :goto_3

    .line 51
    :cond_4
    sget v4, Lbr/com/thomas/assistente/R$id;->widget_cover:I

    sget v5, Lbr/com/thomas/assistente/R$drawable;->ic_player_note:I

    invoke-virtual {v0, v4, v5}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    .line 52
    :goto_3
    sget v4, Lbr/com/thomas/assistente/R$id;->widget_previous:I

    const-string v5, "br.com.thomas.assistente.widget.ANTERIOR"

    const/4 v6, 0x1

    invoke-direct {p0, p1, v5, v6}, Lbr/com/thomas/assistente/SomWidgetProvider$Companion;->serviceIntent(Landroid/content/Context;Ljava/lang/String;I)Landroid/app/PendingIntent;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 53
    sget v4, Lbr/com/thomas/assistente/R$id;->widget_play:I

    const-string v5, "br.com.thomas.assistente.widget.PLAY_PAUSE"

    const/4 v6, 0x2

    invoke-direct {p0, p1, v5, v6}, Lbr/com/thomas/assistente/SomWidgetProvider$Companion;->serviceIntent(Landroid/content/Context;Ljava/lang/String;I)Landroid/app/PendingIntent;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 54
    sget v4, Lbr/com/thomas/assistente/R$id;->widget_next:I

    const-string v5, "br.com.thomas.assistente.widget.PROXIMA"

    const/4 v6, 0x3

    invoke-direct {p0, p1, v5, v6}, Lbr/com/thomas/assistente/SomWidgetProvider$Companion;->serviceIntent(Landroid/content/Context;Ljava/lang/String;I)Landroid/app/PendingIntent;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 55
    new-instance v4, Landroid/content/Intent;

    const-class v5, Lbr/com/thomas/assistente/MainActivity;

    invoke-direct {v4, p1, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 56
    nop

    .line 55
    const/4 v5, 0x4

    const/high16 v6, 0xc000000

    invoke-static {p1, v5, v4, v6}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v4

    .line 57
    .local v4, "open":Landroid/app/PendingIntent;
    sget v5, Lbr/com/thomas/assistente/R$id;->widget_cover:I

    invoke-virtual {v0, v5, v4}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 58
    sget v5, Lbr/com/thomas/assistente/R$id;->widget_title:I

    invoke-virtual {v0, v5, v4}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 59
    invoke-virtual {p2, p3, v0}, Landroid/appwidget/AppWidgetManager;->updateAppWidget(ILandroid/widget/RemoteViews;)V

    .line 60
    return-void
.end method


# virtual methods
.method public final refresh(Landroid/content/Context;)V
    .locals 10
    .param p1, "context"    # Landroid/content/Context;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 28
    invoke-static {p1}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v0

    .line 29
    .local v0, "manager":Landroid/appwidget/AppWidgetManager;
    new-instance v1, Landroid/content/ComponentName;

    const-class v2, Lbr/com/thomas/assistente/SomWidgetProvider;

    invoke-direct {v1, p1, v2}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroid/appwidget/AppWidgetManager;->getAppWidgetIds(Landroid/content/ComponentName;)[I

    move-result-object v1

    .line 30
    .local v1, "ids":[I
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v2, v1

    .local v2, "$this$forEach\\1":[I
    const/4 v3, 0x0

    .line 86
    .local v3, "$i$f$forEach\\1\\30":I
    array-length v4, v2

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v4, :cond_0

    aget v6, v2, v5

    .local v6, "element\\1":I
    move v7, v6

    .local v7, "it\\2":I
    const/4 v8, 0x0

    .line 30
    .local v8, "$i$a$-forEach-SomWidgetProvider$Companion$refresh$1\\2\\86\\0":I
    sget-object v9, Lbr/com/thomas/assistente/SomWidgetProvider;->Companion:Lbr/com/thomas/assistente/SomWidgetProvider$Companion;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {v9, p1, v0, v7}, Lbr/com/thomas/assistente/SomWidgetProvider$Companion;->update(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;I)V

    .line 86
    .end local v7    # "it\\2":I
    .end local v8    # "$i$a$-forEach-SomWidgetProvider$Companion$refresh$1\\2\\86\\0":I
    nop

    .end local v6    # "element\\1":I
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 87
    :cond_0
    nop

    .line 31
    .end local v2    # "$this$forEach\\1":[I
    .end local v3    # "$i$f$forEach\\1\\30":I
    return-void
.end method
