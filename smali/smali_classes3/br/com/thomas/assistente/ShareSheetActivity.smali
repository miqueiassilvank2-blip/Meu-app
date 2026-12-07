.class public Lbr/com/thomas/assistente/ShareSheetActivity;
.super Landroid/app/Activity;
.implements Landroid/view/View$OnClickListener;
.source "ShareSheetActivity.java"

.field url:Ljava/lang/String;
.field title:Ljava/lang/String;
.field videoId:Ljava/lang/String;
.field thumbnailView:Landroid/widget/ImageView;
.field volatile videoTitle:Ljava/lang/String;
.field volatile videoChannel:Ljava/lang/String;
.field cardTitleView:Landroid/widget/TextView;

.method public constructor <init>()V
    .locals 12
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V
    :try_start_0
    const-string v0, ""
    iput-object v0, p0, Lbr/com/thomas/assistente/ShareSheetActivity;->url:Ljava/lang/String;
    iput-object v0, p0, Lbr/com/thomas/assistente/ShareSheetActivity;->title:Ljava/lang/String;
    iput-object v0, p0, Lbr/com/thomas/assistente/ShareSheetActivity;->videoId:Ljava/lang/String;
    iput-object v0, p0, Lbr/com/thomas/assistente/ShareSheetActivity;->videoTitle:Ljava/lang/String;
    iput-object v0, p0, Lbr/com/thomas/assistente/ShareSheetActivity;->videoChannel:Ljava/lang/String;
    const/4 v0, 0x0
    iput-object v0, p0, Lbr/com/thomas/assistente/ShareSheetActivity;->thumbnailView:Landroid/widget/ImageView;
    iput-object v0, p0, Lbr/com/thomas/assistente/ShareSheetActivity;->cardTitleView:Landroid/widget/TextView;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    return-void
    :catch_0
    move-exception v0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 12
    .param p1, "state"    # Landroid/os/Bundle;
    :try_start_0
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V
    invoke-virtual {p0}, Lbr/com/thomas/assistente/ShareSheetActivity;->getWindow()Landroid/view/Window;
    move-result-object v0
    const/4 v1, -0x1
    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setLayout(II)V
    invoke-direct {p0}, Lbr/com/thomas/assistente/ShareSheetActivity;->parseIncoming()Z
    move-result v0
    if-nez v0, :valid_0
    const-string v0, "Link n\u00e3o suportado"
    const/4 v1, 0x0
    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v0
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    invoke-virtual {p0}, Lbr/com/thomas/assistente/ShareSheetActivity;->finish()V
    goto :try_done_0
    :valid_0
    invoke-direct {p0}, Lbr/com/thomas/assistente/ShareSheetActivity;->buildSheet()V
    :try_done_0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    return-void
    :catch_0
    move-exception v0
    return-void
.end method

.method private parseIncoming()Z
    .locals 12
    :try_start_0
    invoke-virtual {p0}, Lbr/com/thomas/assistente/ShareSheetActivity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v1, "android.intent.extra.TEXT"
    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :bad_0
    const-string v1, "http"
    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I
    move-result v2
    if-ltz v2, :bad_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I
    move-result v3
    const-string v4, " "
    invoke-virtual {v0, v4, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I
    move-result v4
    if-ltz v4, :end_ready_0
    move v3, v4
    :end_ready_0
    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v4
    const/4 v5, 0x0
    invoke-virtual {v0, v5, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v6
    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v6
    iput-object v6, p0, Lbr/com/thomas/assistente/ShareSheetActivity;->title:Ljava/lang/String;
    const-string v6, "&list="
    invoke-virtual {v4, v6}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I
    move-result v7
    if-ltz v7, :url_ready_0
    invoke-virtual {v4, v5, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v4
    :url_ready_0
    iput-object v4, p0, Lbr/com/thomas/assistente/ShareSheetActivity;->url:Ljava/lang/String;
    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v6
    invoke-virtual {v6}, Landroid/net/Uri;->getHost()Ljava/lang/String;
    move-result-object v6
    if-eqz v6, :bad_0
    const-string v7, "youtube.com"
    invoke-virtual {v7, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v7
    if-nez v7, :host_ok_0
    const-string v7, "www.youtube.com"
    invoke-virtual {v7, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v7
    if-nez v7, :host_ok_0
    const-string v7, "m.youtube.com"
    invoke-virtual {v7, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v7
    if-nez v7, :host_ok_0
    const-string v7, "music.youtube.com"
    invoke-virtual {v7, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v7
    if-nez v7, :host_ok_0
    const-string v7, "youtu.be"
    invoke-virtual {v7, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v7
    if-eqz v7, :bad_0
    :host_ok_0
    invoke-direct {p0, v4}, Lbr/com/thomas/assistente/ShareSheetActivity;->extractVideoId(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v7
    iput-object v7, p0, Lbr/com/thomas/assistente/ShareSheetActivity;->videoId:Ljava/lang/String;
    const/4 v0, 0x1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    return v0
    :bad_0
    const/4 v0, 0x0
    return v0
    :catch_0
    move-exception v0
    const/4 v0, 0x0
    return v0
.end method

.method private extractVideoId(Ljava/lang/String;)Ljava/lang/String;
    .locals 12
    .param p1, "url"    # Ljava/lang/String;
    :try_start_0
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v0
    const-string v1, "v"
    invoke-virtual {v0, v1}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :path_id_0
    return-object v1
    :path_id_0
    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :empty_id_0
    const-string v2, "/shorts/"
    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I
    move-result v3
    const/16 v4, 0x8
    if-ltz v3, :short_url_0
    add-int/2addr v3, v4
    invoke-virtual {v1}, Ljava/lang/String;->length()I
    move-result v5
    const-string v6, "/"
    invoke-virtual {v1, v6, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I
    move-result v6
    if-ltz v6, :short_end_0
    move v5, v6
    :short_end_0
    invoke-virtual {v1, v3, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v0
    return-object v0
    :short_url_0
    invoke-virtual {v0}, Landroid/net/Uri;->getHost()Ljava/lang/String;
    move-result-object v2
    const-string v3, "youtu.be"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :regular_id_0
    const/4 v2, 0x1
    invoke-virtual {v1}, Ljava/lang/String;->length()I
    move-result v3
    const-string v4, "/"
    invoke-virtual {v1, v4, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I
    move-result v4
    if-ltz v4, :short_path_end_0
    move v3, v4
    :short_path_end_0
    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v0
    return-object v0
    :regular_id_0
    const-string v2, "/embed/"
    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I
    move-result v3
    const/4 v4, 0x7
    if-gez v3, :embed_pos_0
    const-string v2, "/v/"
    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I
    move-result v3
    const/4 v4, 0x3
    :embed_pos_0
    if-ltz v3, :empty_id_0
    add-int/2addr v3, v4
    invoke-virtual {v1}, Ljava/lang/String;->length()I
    move-result v5
    const-string v6, "/"
    invoke-virtual {v1, v6, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I
    move-result v6
    if-ltz v6, :reg_end_0
    move v5, v6
    :reg_end_0
    invoke-virtual {v1, v3, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v0
    return-object v0
    :empty_id_0
    const-string v0, ""
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    return-object v0
    :catch_0
    move-exception v0
    const-string v0, ""
    return-object v0
.end method

.method private dp(I)I
    .locals 12
    .param p1, "value"    # I
    :try_start_0
    invoke-virtual {p0}, Lbr/com/thomas/assistente/ShareSheetActivity;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    int-to-float v1, p1
    iget v2, v0, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr v1, v2
    const/high16 v2, 0x3f000000    # 0.5f
    add-float/2addr v1, v2
    float-to-int v0, v1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    return v0
    :catch_0
    move-exception v0
    move v0, p1
    return v0
.end method

.method private buildSheet()V
    .locals 12
    :try_start_0
    new-instance v0, Landroid/widget/FrameLayout;
    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
    const v1, 0x99000000
    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V
    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    new-instance v1, Landroid/widget/LinearLayout;
    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v2, 0x1
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V
    invoke-virtual {v1, v2}, Landroid/view/View;->setClickable(Z)V
    const/16 v2, 0x14
    invoke-direct {p0, v2}, Lbr/com/thomas/assistente/ShareSheetActivity;->dp(I)I
    move-result v2
    const/16 v3, 0x14
    invoke-direct {p0, v3}, Lbr/com/thomas/assistente/ShareSheetActivity;->dp(I)I
    move-result v3
    const/16 v4, 0x30
    invoke-direct {p0, v4}, Lbr/com/thomas/assistente/ShareSheetActivity;->dp(I)I
    move-result v4
    add-int/2addr v4, v3
    invoke-virtual {v1, v2, v3, v2, v4}, Landroid/view/View;->setPadding(IIII)V
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    const v5, 0xff0b1224
    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    const/16 v5, 0x8
    new-array v5, v5, [F
    const/16 v6, 0x1c
    invoke-direct {p0, v6}, Lbr/com/thomas/assistente/ShareSheetActivity;->dp(I)I
    move-result v6
    int-to-float v6, v6
    const/4 v7, 0x0
    aput v6, v5, v7
    const/4 v7, 0x1
    aput v6, v5, v7
    const/4 v7, 0x2
    aput v6, v5, v7
    const/4 v7, 0x3
    aput v6, v5, v7
    const/4 v7, 0x4
    const/4 v8, 0x0
    aput v8, v5, v7
    const/4 v7, 0x5
    aput v8, v5, v7
    const/4 v7, 0x6
    aput v8, v5, v7
    const/4 v7, 0x7
    aput v8, v5, v7
    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V
    invoke-virtual {v1, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
    invoke-direct {p0, v1}, Lbr/com/thomas/assistente/ShareSheetActivity;->buildCardTop(Landroid/widget/LinearLayout;)V
    invoke-direct {p0, v1}, Lbr/com/thomas/assistente/ShareSheetActivity;->buildButtons(Landroid/widget/LinearLayout;)V
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v5, -0x1
    const/4 v6, -0x2
    const/16 v7, 0x50
    invoke-direct {v4, v5, v6, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
    invoke-virtual {v0, v1, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    invoke-virtual {p0, v0}, Lbr/com/thomas/assistente/ShareSheetActivity;->setContentView(Landroid/view/View;)V
    invoke-virtual {p0}, Lbr/com/thomas/assistente/ShareSheetActivity;->getWindow()Landroid/view/Window;
    move-result-object v4
    const/4 v5, -0x1
    invoke-virtual {v4, v5, v5}, Landroid/view/Window;->setLayout(II)V
    new-instance v4, Lbr/com/thomas/assistente/ShareSheetThumbnailTask;
    iget-object v5, p0, Lbr/com/thomas/assistente/ShareSheetActivity;->thumbnailView:Landroid/widget/ImageView;
    iget-object v6, p0, Lbr/com/thomas/assistente/ShareSheetActivity;->videoId:Ljava/lang/String;
    invoke-direct {v4, v5, v6}, Lbr/com/thomas/assistente/ShareSheetThumbnailTask;-><init>(Landroid/widget/ImageView;Ljava/lang/String;)V
    invoke-virtual {v4}, Ljava/lang/Thread;->start()V
    new-instance v4, Lbr/com/thomas/assistente/ShareSheetInfoTask;
    iget-object v5, p0, Lbr/com/thomas/assistente/ShareSheetActivity;->url:Ljava/lang/String;
    invoke-direct {v4, p0, v5}, Lbr/com/thomas/assistente/ShareSheetInfoTask;-><init>(Lbr/com/thomas/assistente/ShareSheetActivity;Ljava/lang/String;)V
    invoke-virtual {v4}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    return-void
    :catch_0
    move-exception v0
    invoke-direct {p0, v0}, Lbr/com/thomas/assistente/ShareSheetActivity;->showBuildError(Ljava/lang/Throwable;)V
    return-void
.end method

.method private buildCardTop(Landroid/widget/LinearLayout;)V
    .locals 12
    .param p1, "card"    # Landroid/widget/LinearLayout;
    :try_start_0
    invoke-direct {p0, p1}, Lbr/com/thomas/assistente/ShareSheetActivity;->buildHeader(Landroid/widget/LinearLayout;)V
    invoke-direct {p0, p1}, Lbr/com/thomas/assistente/ShareSheetActivity;->buildInfo(Landroid/widget/LinearLayout;)V
    invoke-direct {p0, p1}, Lbr/com/thomas/assistente/ShareSheetActivity;->buildFormatRow(Landroid/widget/LinearLayout;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    return-void
    :catch_0
    move-exception v0
    invoke-direct {p0, v0}, Lbr/com/thomas/assistente/ShareSheetActivity;->showBuildError(Ljava/lang/Throwable;)V
    return-void
.end method

.method private buildHeader(Landroid/widget/LinearLayout;)V
    .locals 12
    .param p1, "card"    # Landroid/widget/LinearLayout;
    :try_start_0
    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/16 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V
    new-instance v2, Landroid/view/View;
    invoke-direct {v2, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    const v4, 0xff2a3656
    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    const/4 v4, 0x2
    invoke-direct {p0, v4}, Lbr/com/thomas/assistente/ShareSheetActivity;->dp(I)I
    move-result v4
    int-to-float v4, v4
    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    invoke-virtual {v2, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    const/16 v4, 0x28
    invoke-direct {p0, v4}, Lbr/com/thomas/assistente/ShareSheetActivity;->dp(I)I
    move-result v4
    const/4 v5, 0x4
    invoke-direct {p0, v5}, Lbr/com/thomas/assistente/ShareSheetActivity;->dp(I)I
    move-result v5
    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/4 v4, 0x0
    const/16 v5, 0xc
    invoke-direct {p0, v5}, Lbr/com/thomas/assistente/ShareSheetActivity;->dp(I)I
    move-result v5
    invoke-virtual {v3, v4, v4, v4, v5}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V
    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    new-instance v2, Landroid/widget/LinearLayout;
    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v3, 0x0
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/16 v3, 0x10
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v4, -0x1
    const/4 v5, -0x2
    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    new-instance v3, Landroid/widget/LinearLayout;
    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v4, 0x0
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/16 v4, 0x11
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V
    new-instance v4, Landroid/widget/FrameLayout;
    invoke-direct {v4, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    const v6, 0xff2ee6a6
    invoke-virtual {v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    const/16 v6, 0xc
    invoke-direct {p0, v6}, Lbr/com/thomas/assistente/ShareSheetActivity;->dp(I)I
    move-result v6
    int-to-float v6, v6
    invoke-virtual {v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    invoke-virtual {v4, v5}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
    const/4 v5, 0x1
    invoke-virtual {v4, v5}, Landroid/view/View;->setClipToOutline(Z)V
    sget-object v5, Landroid/view/ViewOutlineProvider;->BACKGROUND:Landroid/view/ViewOutlineProvider;
    invoke-virtual {v4, v5}, Landroid/view/View;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V
    new-instance v5, Lbr/com/thomas/assistente/DownloadIconView;
    invoke-direct {v5, p0}, Lbr/com/thomas/assistente/DownloadIconView;-><init>(Landroid/content/Context;)V
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v7, -0x1
    const/4 v8, -0x1
    invoke-direct {v6, v7, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v4, v5, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;
    const/16 v6, 0x2c
    invoke-direct {p0, v6}, Lbr/com/thomas/assistente/ShareSheetActivity;->dp(I)I
    move-result v6
    invoke-direct {v5, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;
    const/16 v5, 0x2c
    invoke-direct {p0, v5}, Lbr/com/thomas/assistente/ShareSheetActivity;->dp(I)I
    move-result v5
    invoke-direct {v4, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    const-string v3, "Baixar música"
    const v4, -0x1
    const/high16 v5, 0x41a00000    # 20.0f
    invoke-direct {p0, v3, v4, v5}, Lbr/com/thomas/assistente/ShareSheetActivity;->makeLabel(Ljava/lang/String;IF)Landroid/widget/TextView;
    move-result-object v3
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;
    const/4 v5, 0x1
    invoke-virtual {v3, v4, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v5, 0x0
    const/4 v6, -0x2
    const/high16 v7, 0x3f800000    # 1.0f
    invoke-direct {v4, v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    const/16 v5, 0xc
    invoke-direct {p0, v5}, Lbr/com/thomas/assistente/ShareSheetActivity;->dp(I)I
    move-result v5
    const/4 v6, 0x0
    invoke-virtual {v4, v5, v6, v6, v6}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V
    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    const-string v3, "✕"
    const v4, 0xff9aa7c0
    const/high16 v5, 0x41b00000    # 22.0f
    invoke-direct {p0, v3, v4, v5}, Lbr/com/thomas/assistente/ShareSheetActivity;->makeLabel(Ljava/lang/String;IF)Landroid/widget/TextView;
    move-result-object v3
    const/16 v4, 0x11
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;
    const/16 v5, 0x30
    invoke-direct {p0, v5}, Lbr/com/thomas/assistente/ShareSheetActivity;->dp(I)I
    move-result v5
    invoke-direct {v4, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    invoke-virtual {v3, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v3, -0x1
    const/4 v4, -0x2
    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {p1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    return-void
    :catch_0
    move-exception v0
    invoke-direct {p0, v0}, Lbr/com/thomas/assistente/ShareSheetActivity;->showBuildError(Ljava/lang/Throwable;)V
    return-void
.end method

.method private buildInfo(Landroid/widget/LinearLayout;)V
    .locals 12
    .param p1, "card"    # Landroid/widget/LinearLayout;
    :try_start_0
    new-instance v0, Landroid/widget/ImageView;
    invoke-direct {v0, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lbr/com/thomas/assistente/ShareSheetActivity;->thumbnailView:Landroid/widget/ImageView;
    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    const v2, 0xff1f2a44
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    const/16 v2, 0x10
    invoke-direct {p0, v2}, Lbr/com/thomas/assistente/ShareSheetActivity;->dp(I)I
    move-result v2
    int-to-float v2, v2
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/view/View;->setClipToOutline(Z)V
    const/16 v1, 0xb4
    invoke-direct {p0, v1}, Lbr/com/thomas/assistente/ShareSheetActivity;->dp(I)I
    move-result v1
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v3, -0x1
    invoke-direct {v2, v3, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/16 v3, 0x10
    invoke-direct {p0, v3}, Lbr/com/thomas/assistente/ShareSheetActivity;->dp(I)I
    move-result v3
    const/4 v4, 0x0
    invoke-virtual {v2, v4, v3, v4, v4}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V
    invoke-virtual {p1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    iget-object v0, p0, Lbr/com/thomas/assistente/ShareSheetActivity;->title:Ljava/lang/String;
    if-eqz v0, :fallback_title_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I
    move-result v1
    if-nez v1, :title_ready_0
    :fallback_title_0
    const-string v0, "Vídeo do YouTube"
    :title_ready_0
    const v1, -0x1
    const/high16 v2, 0x41a00000    # 20.0f
    invoke-direct {p0, v0, v1, v2}, Lbr/com/thomas/assistente/ShareSheetActivity;->makeLabel(Ljava/lang/String;IF)Landroid/widget/TextView;
    move-result-object v0
    iput-object v0, p0, Lbr/com/thomas/assistente/ShareSheetActivity;->cardTitleView:Landroid/widget/TextView;
    const/4 v1, 0x2
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMaxLines(I)V
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;
    const/4 v2, 0x1
    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V
    const/16 v1, 0x10
    invoke-direct {p0, v1}, Lbr/com/thomas/assistente/ShareSheetActivity;->dp(I)I
    move-result v1
    const/4 v2, 0x0
    const/4 v3, 0x0
    invoke-virtual {v0, v3, v1, v3, v2}, Landroid/view/View;->setPadding(IIII)V
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v2, -0x1
    const/4 v3, -0x2
    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    const-string v0, "Vídeo do YouTube · Escolha baixar o áudio"
    const v1, 0xff8e9bb5
    const/high16 v2, 0x41600000    # 14.0f
    invoke-direct {p0, v0, v1, v2}, Lbr/com/thomas/assistente/ShareSheetActivity;->makeLabel(Ljava/lang/String;IF)Landroid/widget/TextView;
    move-result-object v0
    const/16 v1, 0x6
    invoke-direct {p0, v1}, Lbr/com/thomas/assistente/ShareSheetActivity;->dp(I)I
    move-result v1
    const/4 v2, 0x0
    invoke-virtual {v0, v2, v1, v2, v2}, Landroid/view/View;->setPadding(IIII)V
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v2, -0x1
    const/4 v3, -0x2
    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    new-instance v0, Landroid/view/View;
    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V
    const v1, 0xff1f2a44
    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v2, -0x1
    const/4 v3, 0x1
    invoke-direct {p0, v3}, Lbr/com/thomas/assistente/ShareSheetActivity;->dp(I)I
    move-result v3
    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/16 v2, 0x10
    invoke-direct {p0, v2}, Lbr/com/thomas/assistente/ShareSheetActivity;->dp(I)I
    move-result v2
    const/4 v3, 0x0
    invoke-virtual {v1, v3, v2, v3, v2}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    return-void
    :catch_0
    move-exception v0
    invoke-direct {p0, v0}, Lbr/com/thomas/assistente/ShareSheetActivity;->showBuildError(Ljava/lang/Throwable;)V
    return-void
.end method

.method private buildFormatRow(Landroid/widget/LinearLayout;)V
    .locals 12
    .param p1, "card"    # Landroid/widget/LinearLayout;
    :try_start_0
    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/16 v1, 0x10
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V
    const-string v1, "♪"
    const v2, 0xff2ee6a6
    const/high16 v3, 0x41900000    # 18.0f
    invoke-direct {p0, v1, v2, v3}, Lbr/com/thomas/assistente/ShareSheetActivity;->makeLabel(Ljava/lang/String;IF)Landroid/widget/TextView;
    move-result-object v1
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v3, -0x2
    const/4 v4, -0x2
    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    const-string v1, "Áudio em alta qualidade"
    const v2, -0x1
    const/high16 v3, 0x41800000    # 16.0f
    invoke-direct {p0, v1, v2, v3}, Lbr/com/thomas/assistente/ShareSheetActivity;->makeLabel(Ljava/lang/String;IF)Landroid/widget/TextView;
    move-result-object v1
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v3, 0x0
    const/4 v4, -0x2
    const/high16 v5, 0x3f800000    # 1.0f
    invoke-direct {v2, v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    const/16 v3, 0xc
    invoke-direct {p0, v3}, Lbr/com/thomas/assistente/ShareSheetActivity;->dp(I)I
    move-result v3
    invoke-virtual {v2, v3, v3, v3, v3}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    new-instance v1, Landroid/widget/TextView;
    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    const-string v2, "M4A"
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const v2, 0xff2ee6a6
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V
    const/high16 v2, 0x41500000    # 13.0f
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;
    const/4 v3, 0x1
    invoke-virtual {v1, v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V
    const/16 v2, 0xa
    invoke-direct {p0, v2}, Lbr/com/thomas/assistente/ShareSheetActivity;->dp(I)I
    move-result v2
    const/4 v3, 0x4
    invoke-direct {p0, v3}, Lbr/com/thomas/assistente/ShareSheetActivity;->dp(I)I
    move-result v3
    invoke-virtual {v1, v2, v3, v2, v3}, Landroid/view/View;->setPadding(IIII)V
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    const v3, 0xff0f3d33
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    const/16 v3, 0xc
    invoke-direct {p0, v3}, Lbr/com/thomas/assistente/ShareSheetActivity;->dp(I)I
    move-result v3
    int-to-float v3, v3
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v3, -0x2
    const/4 v4, -0x2
    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v2, -0x1
    const/4 v3, -0x2
    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    return-void
    :catch_0
    move-exception v0
    invoke-direct {p0, v0}, Lbr/com/thomas/assistente/ShareSheetActivity;->showBuildError(Ljava/lang/Throwable;)V
    return-void
.end method

.method private buildButtons(Landroid/widget/LinearLayout;)V
    .locals 12
    .param p1, "card"    # Landroid/widget/LinearLayout;
    :try_start_0
    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const-string v1, "Cancelar"
    const v2, 0xffd5dceb
    const/high16 v3, 0x41900000    # 18.0f
    invoke-direct {p0, v1, v2, v3}, Lbr/com/thomas/assistente/ShareSheetActivity;->makeLabel(Ljava/lang/String;IF)Landroid/widget/TextView;
    move-result-object v1
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;
    const/4 v3, 0x1
    invoke-virtual {v1, v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V
    const/16 v2, 0x11
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    const v3, 0xff0b1224
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    const/16 v3, 0x14
    invoke-direct {p0, v3}, Lbr/com/thomas/assistente/ShareSheetActivity;->dp(I)I
    move-result v3
    int-to-float v3, v3
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    const/4 v3, 0x2
    invoke-direct {p0, v3}, Lbr/com/thomas/assistente/ShareSheetActivity;->dp(I)I
    move-result v3
    const v4, 0xff2a3656
    invoke-virtual {v2, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V
    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
    invoke-virtual {v1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v3, 0x0
    const/16 v4, 0x38
    invoke-direct {p0, v4}, Lbr/com/thomas/assistente/ShareSheetActivity;->dp(I)I
    move-result v4
    const/high16 v5, 0x3f800000    # 1.0f
    invoke-direct {v2, v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    const-string v1, "⬇  Baixar agora"
    const v2, 0xff06231c
    const/high16 v3, 0x41900000    # 18.0f
    invoke-direct {p0, v1, v2, v3}, Lbr/com/thomas/assistente/ShareSheetActivity;->makeLabel(Ljava/lang/String;IF)Landroid/widget/TextView;
    move-result-object v1
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;
    const/4 v3, 0x1
    invoke-virtual {v1, v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V
    const/16 v2, 0x11
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    const v3, 0xff2ee6a6
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    const/16 v3, 0x14
    invoke-direct {p0, v3}, Lbr/com/thomas/assistente/ShareSheetActivity;->dp(I)I
    move-result v3
    int-to-float v3, v3
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
    const/16 v2, 0x18
    invoke-direct {p0, v2}, Lbr/com/thomas/assistente/ShareSheetActivity;->dp(I)I
    move-result v2
    const/16 v3, 0xe
    invoke-direct {p0, v3}, Lbr/com/thomas/assistente/ShareSheetActivity;->dp(I)I
    move-result v3
    invoke-virtual {v1, v2, v3, v2, v3}, Landroid/view/View;->setPadding(IIII)V
    new-instance v2, Lbr/com/thomas/assistente/ShareSheetDownloadListener;
    iget-object v3, p0, Lbr/com/thomas/assistente/ShareSheetActivity;->url:Ljava/lang/String;
    iget-object v4, p0, Lbr/com/thomas/assistente/ShareSheetActivity;->title:Ljava/lang/String;
    iget-object v5, p0, Lbr/com/thomas/assistente/ShareSheetActivity;->videoId:Ljava/lang/String;
    invoke-direct {v2, p0, v3, v4, v5}, Lbr/com/thomas/assistente/ShareSheetDownloadListener;-><init>(Lbr/com/thomas/assistente/ShareSheetActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v3, 0x0
    const/16 v4, 0x38
    invoke-direct {p0, v4}, Lbr/com/thomas/assistente/ShareSheetActivity;->dp(I)I
    move-result v4
    const v5, 0x3f99999a
    invoke-direct {v2, v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    const/16 v3, 0xc
    invoke-direct {p0, v3}, Lbr/com/thomas/assistente/ShareSheetActivity;->dp(I)I
    move-result v3
    const/4 v4, 0x0
    invoke-virtual {v2, v3, v4, v4, v4}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v2, -0x1
    const/4 v3, -0x2
    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/16 v2, 0x10
    invoke-direct {p0, v2}, Lbr/com/thomas/assistente/ShareSheetActivity;->dp(I)I
    move-result v2
    const/4 v3, 0x0
    invoke-virtual {v1, v3, v2, v3, v3}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    return-void
    :catch_0
    move-exception v0
    invoke-direct {p0, v0}, Lbr/com/thomas/assistente/ShareSheetActivity;->showBuildError(Ljava/lang/Throwable;)V
    return-void
.end method

.method private showBuildError(Ljava/lang/Throwable;)V
    .locals 12
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;
    move-result-object v0
    const/4 v1, 0x1
    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v0
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    return-void
    :catch_0
    move-exception v0
    return-void
.end method

.method private makeLabel(Ljava/lang/String;IF)Landroid/widget/TextView;
    .locals 12
    .param p1, "text"    # Ljava/lang/String;
    .param p2, "color"    # I
    .param p3, "size"    # F
    :try_start_0
    new-instance v0, Landroid/widget/TextView;
    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextSize(F)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    return-object v0
    :catch_0
    move-exception v0
    const/4 v0, 0x0
    return-object v0
.end method

.method public onClick(Landroid/view/View;)V
    .locals 12
    .param p1, "view"    # Landroid/view/View;
    :try_start_0
    invoke-virtual {p0}, Lbr/com/thomas/assistente/ShareSheetActivity;->finish()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    return-void
    :catch_0
    move-exception v0
    return-void
.end method
