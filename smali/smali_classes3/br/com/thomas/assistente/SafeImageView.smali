.class public final Lbr/com/thomas/assistente/SafeImageView;
.super Landroid/widget/ImageView;
.source "SafeImageView.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0010\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\tH\u0014\u00a8\u0006\n"
    }
    d2 = {
        "Lbr/com/thomas/assistente/SafeImageView;",
        "Landroid/widget/ImageView;",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "onDraw",
        "",
        "canvas",
        "Landroid/graphics/Canvas;",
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
.method public static synthetic $r8$lambda$xOivK5d5XaR1bNaNZo8jhIa_FW8(Lbr/com/thomas/assistente/SafeImageView;)V
    .locals 0

    invoke-static {p0}, Lbr/com/thomas/assistente/SafeImageView;->onDraw$lambda$0(Lbr/com/thomas/assistente/SafeImageView;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 12
    invoke-direct {p0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method private static final onDraw$lambda$0(Lbr/com/thomas/assistente/SafeImageView;)V
    .locals 1
    .param p0, "this$0"    # Lbr/com/thomas/assistente/SafeImageView;

    .line 21
    sget v0, Lbr/com/thomas/assistente/R$drawable;->ic_player_note:I

    invoke-virtual {p0, v0}, Lbr/com/thomas/assistente/SafeImageView;->setImageResource(I)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 8
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    const-string v0, "canvas"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 14
    nop

    .line 15
    :try_start_0
    invoke-super {p0, p1}, Landroid/widget/ImageView;->onDraw(Landroid/graphics/Canvas;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_0

    .line 16
    :catch_0
    move-exception v0

    .line 17
    .local v0, "e":Ljava/lang/RuntimeException;
    invoke-virtual {v0}, Ljava/lang/RuntimeException;->getMessage()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    check-cast v1, Ljava/lang/CharSequence;

    const-string v3, "recycled"

    check-cast v3, Ljava/lang/CharSequence;

    const/4 v4, 0x1

    invoke-static {v1, v3, v4}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v1

    if-ne v1, v4, :cond_0

    move v2, v4

    :cond_0
    if-eqz v2, :cond_1

    .line 20
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lbr/com/thomas/assistente/SafeImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 21
    new-instance v2, Lbr/com/thomas/assistente/SafeImageView$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lbr/com/thomas/assistente/SafeImageView$$ExternalSyntheticLambda0;-><init>(Lbr/com/thomas/assistente/SafeImageView;)V

    invoke-virtual {p0, v2}, Lbr/com/thomas/assistente/SafeImageView;->post(Ljava/lang/Runnable;)Z

    .line 22
    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "yyyy-MM-dd HH:mm:ss"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 23
    new-instance v3, Ljava/util/Date;

    invoke-direct {v3}, Ljava/util/Date;-><init>()V

    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    .line 22
    nop

    .line 24
    .local v2, "date":Ljava/lang/String;
    :try_start_1
    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v3, p0

    .local v3, "$this$onDraw_u24lambda_u241\\1":Lbr/com/thomas/assistente/SafeImageView;
    const/4 v4, 0x0

    .line 25
    .local v4, "$i$a$-runCatching-SafeImageView$onDraw$2\\1\\24\\0":I
    new-instance v5, Ljava/io/File;

    invoke-virtual {v3}, Lbr/com/thomas/assistente/SafeImageView;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v6

    const-string v7, "avisos.txt"

    invoke-direct {v5, v6, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 26
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " bitmap reciclado em SafeImageView\n"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 25
    const/4 v7, 0x2

    invoke-static {v5, v6, v1, v7, v1}, Lkotlin/io/FilesKt;->appendText$default(Ljava/io/File;Ljava/lang/String;Ljava/nio/charset/Charset;ILjava/lang/Object;)V

    .line 28
    nop

    .end local v3    # "$this$onDraw_u24lambda_u241\\1":Lbr/com/thomas/assistente/SafeImageView;
    .end local v4    # "$i$a$-runCatching-SafeImageView$onDraw$2\\1\\24\\0":I
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 24
    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 30
    .end local v0    # "e":Ljava/lang/RuntimeException;
    .end local v2    # "date":Ljava/lang/String;
    :goto_0
    return-void

    .line 18
    .restart local v0    # "e":Ljava/lang/RuntimeException;
    :cond_1
    throw v0
.end method
