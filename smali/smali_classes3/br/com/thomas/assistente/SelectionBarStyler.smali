.class public final Lbr/com/thomas/assistente/SelectionBarStyler;
.super Ljava/lang/Object;

.method public static apply(Landroid/view/ViewGroup;)V
    .locals 12
    if-eqz p0, :apply_done
    const/4 v0, 0x0
    :scan_children
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I
    move-result v1
    if-ge v0, v1, :apply_done
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v2
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v3
    instance-of v4, v3, Landroid/widget/LinearLayout$LayoutParams;
    if-eqz v4, :style_view
    move-object v4, v3
    check-cast v4, Landroid/widget/LinearLayout$LayoutParams;
    const/16 v5, 0x10
    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->gravity:I
    invoke-virtual {v2, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    :style_view
    instance-of v4, v2, Landroid/widget/TextView;
    if-eqz v4, :style_image
    move-object v4, v2
    check-cast v4, Landroid/widget/TextView;
    invoke-virtual {v4}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;
    move-result-object v5
    if-eqz v5, :next_child
    invoke-interface {v5}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;
    move-result-object v5
    const-string v6, "selecionada"
    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v6
    if-eqz v6, :check_select_all
    const/4 v6, 0x0
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setSingleLine(Z)V
    const/4 v6, 0x2
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setMaxLines(I)V
    const/16 v6, 0x11
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setGravity(I)V
    const/high16 v6, 0x41300000    # 11.0f
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextSize(F)V
    goto :next_child
    :check_select_all
    instance-of v6, v4, Lbr/com/thomas/assistente/BarIconView;
    if-eqz v6, :next_child
    const/4 v6, 0x1
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setSingleLine(Z)V
    const/16 v6, 0x11
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setGravity(I)V
    const/high16 v6, 0x41300000    # 11.0f
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextSize(F)V
    goto :next_child
    :style_image
    instance-of v4, v2, Landroid/widget/ImageView;
    if-eqz v4, :next_child
    move-object v4, v2
    check-cast v4, Landroid/widget/ImageView;
    invoke-virtual {v4}, Landroid/widget/ImageView;->getContentDescription()Ljava/lang/CharSequence;
    move-result-object v5
    if-eqz v5, :next_child
    invoke-interface {v5}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;
    move-result-object v5
    const-string v6, "Ocultar"
    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v5
    if-eqz v5, :next_child
    sget-object v5, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;
    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
    invoke-virtual {v4}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;
    move-result-object v5
    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v5
    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v5
    iget v5, v5, Landroid/util/DisplayMetrics;->density:F
    const/high16 v6, 0x41800000    # 16.0f
    mul-float/2addr v5, v6
    float-to-int v5, v5
    invoke-virtual {v4, v5, v5, v5, v5}, Landroid/widget/ImageView;->setPadding(IIII)V
    :next_child
    add-int/lit8 v0, v0, 0x1
    goto :scan_children
    :apply_done
    return-void
.end method
