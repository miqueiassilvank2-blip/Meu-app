.class public final Lbr/com/thomas/assistente/SelectionBarStyler;
.super Ljava/lang/Object;

.method public static apply(Landroid/view/ViewGroup;)V
    .locals 12
    if-eqz p0, :apply_done
    const/4 v0, 0x0
    const/4 v1, 0x0
    const/4 v2, 0x0
    const/4 v3, 0x0
    :scan
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I
    move-result v4
    if-ge v0, v4, :adjust
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v5
    instance-of v6, v5, Landroid/widget/TextView;
    if-eqz v6, :scan_image
    move-object v6, v5
    check-cast v6, Landroid/widget/TextView;
    invoke-virtual {v6}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;
    move-result-object v7
    invoke-interface {v7}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;
    move-result-object v7
    const-string v8, "selecionada"
    invoke-virtual {v7, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v8
    if-eqz v8, :scan_baricon
    move-object v1, v6
    goto :scan_next
    :scan_baricon
    instance-of v8, v6, Lbr/com/thomas/assistente/BarIconView;
    if-eqz v8, :scan_next
    move-object v2, v6
    goto :scan_next
    :scan_image
    instance-of v6, v5, Landroid/widget/ImageView;
    if-eqz v6, :scan_next
    move-object v6, v5
    check-cast v6, Landroid/widget/ImageView;
    invoke-virtual {v6}, Landroid/widget/ImageView;->getContentDescription()Ljava/lang/CharSequence;
    move-result-object v7
    if-eqz v7, :scan_next
    invoke-interface {v7}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;
    move-result-object v7
    const-string v8, "Ocultar"
    invoke-virtual {v7, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v8
    if-eqz v8, :scan_next
    move-object v3, v6
    :scan_next
    add-int/lit8 v0, v0, 0x1
    goto :scan
    :adjust
    if-eqz v2, :apply_done
    :try_start_all_lp
    invoke-virtual {v2}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v4
    instance-of v5, v4, Landroid/widget/LinearLayout$LayoutParams;
    if-eqz v5, :try_end_all_lp
    move-object v5, v4
    check-cast v5, Landroid/widget/LinearLayout$LayoutParams;
    invoke-virtual {v2}, Landroid/widget/TextView;->getContext()Landroid/content/Context;
    move-result-object v6
    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v6
    invoke-virtual {v6}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v6
    iget v6, v6, Landroid/util/DisplayMetrics;->density:F
    const/high16 v7, 0x42600000    # 56.0f
    mul-float/2addr v6, v7
    float-to-int v6, v6
    iput v6, v5, Landroid/view/ViewGroup$LayoutParams;->height:I
    const/4 v6, 0x0
    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I
    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I
    const/16 v6, 0x10
    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->gravity:I
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_all_lp
    .catch Ljava/lang/Throwable; {:try_start_all_lp .. :try_end_all_lp} :catch_all_lp
    goto :try_start_all_gravity
    :catch_all_lp
    move-exception v4
    :try_start_all_gravity
    const/16 v4, 0x11
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setGravity(I)V
    :try_end_all_gravity
    .catch Ljava/lang/Throwable; {:try_start_all_gravity .. :try_end_all_gravity} :catch_all_gravity
    goto :try_start_all_transform
    :catch_all_gravity
    move-exception v4
    :try_start_all_transform
    const/4 v4, 0x0
    invoke-virtual {v2, v4}, Landroid/view/View;->setTranslationY(F)V
    const v4, 0x3f4ccccd    # 0.8f
    invoke-virtual {v2, v4}, Landroid/view/View;->setScaleX(F)V
    invoke-virtual {v2, v4}, Landroid/view/View;->setScaleY(F)V
    :try_end_all_transform
    .catch Ljava/lang/Throwable; {:try_start_all_transform .. :try_end_all_transform} :catch_all_transform
    :catch_all_transform
    move-exception v4
    :apply_done
    return-void
.end method
