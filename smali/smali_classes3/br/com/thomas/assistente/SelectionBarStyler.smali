.class public final Lbr/com/thomas/assistente/SelectionBarStyler;
.super Ljava/lang/Object;

.method public static apply(Landroid/view/ViewGroup;)V
    .locals 12

    :try_start_style
    if-eqz p0, :style_done
    const/4 v0, 0x0
    const/4 v1, 0x0
    const/4 v2, 0x0
    const/4 v3, 0x0
    const/4 v10, 0x0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I
    move-result v4
    :style_loop
    if-ge v0, v4, :style_apply_hide
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v5
    instance-of v6, v5, Landroid/widget/TextView;
    if-eqz v6, :style_check_image
    move-object v6, v5
    check-cast v6, Landroid/widget/TextView;
    invoke-virtual {v6}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;
    move-result-object v7
    invoke-interface {v7}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;
    move-result-object v7
    const-string v8, "selecionada"
    invoke-virtual {v7, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v8
    if-eqz v8, :style_check_all
    move-object v1, v6
    goto :style_next
    :style_check_all
    const-string v8, "Selecionar todas"
    invoke-virtual {v7, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v8
    if-nez v8, :style_mark_all
    instance-of v8, v6, Lbr/com/thomas/assistente/BarIconView;
    if-eqz v8, :style_next
    :style_mark_all
    move-object v2, v6
    goto :style_next
    :style_check_image
    instance-of v6, v5, Landroid/widget/ImageView;
    if-eqz v6, :style_next
    move-object v6, v5
    check-cast v6, Landroid/widget/ImageView;
    invoke-virtual {v6}, Landroid/widget/ImageView;->getContentDescription()Ljava/lang/CharSequence;
    move-result-object v7
    if-eqz v7, :style_next
    invoke-interface {v7}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;
    move-result-object v7
    const-string v8, "Ocultar"
    invoke-virtual {v7, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v8
    if-eqz v8, :style_check_trash
    move-object v3, v6
    goto :style_next
    :style_check_trash
    const-string v8, "Apagar selecionadas"
    invoke-virtual {v7, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v8
    if-eqz v8, :style_next
    move-object v10, v6
    :style_next
    add-int/lit8 v0, v0, 0x1
    goto :style_loop
    :style_apply_hide
    if-eqz v1, :style_apply_all
    const/4 v5, 0x1
    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setSingleLine(Z)V
    const/high16 v5, 0x41500000    # 13.0f
    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setTextSize(F)V
    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;
    move-result-object v5
    invoke-interface {v5}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;
    move-result-object v5
    const/16 v6, 0x20
    invoke-virtual {v5, v6}, Ljava/lang/String;->indexOf(I)I
    move-result v6
    if-lez v6, :style_apply_all
    const/4 v7, 0x0
    invoke-virtual {v5, v7, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v7
    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v7
    const/16 v8, 0xa
    if-lt v7, v8, :style_long_count
    new-instance v8, Ljava/lang/StringBuilder;
    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v8
    const-string v9, " sel."
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v8
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v8
    goto :style_set_count
    :style_long_count
    new-instance v8, Ljava/lang/StringBuilder;
    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v8
    const-string v9, " selecionada(s)"
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v8
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v8
    :style_set_count
    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :style_apply_all
    if-eqz v2, :style_done
    const/high16 v5, 0x41300000    # 11.0f
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextSize(F)V
    const/4 v5, 0x1
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setSingleLine(Z)V
    const/16 v5, 0x11
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setGravity(I)V
    const v5, -0xe30095
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V
    if-eqz v3, :style_done
    if-eqz v10, :style_done
    invoke-virtual {v10}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v5
    if-eqz v5, :style_done
    iget v6, v5, Landroid/view/ViewGroup$LayoutParams;->height:I
    iget v7, v5, Landroid/view/ViewGroup$LayoutParams;->width:I
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v9, 0x3f800000    # 1.0f
    invoke-direct {v8, v7, v6, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    const/4 v7, 0x0
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setTranslationY(F)V
    const v7, 0x3f4ccccd    # 0.8f
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setScaleX(F)V
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setScaleY(F)V
    invoke-virtual {v10}, Landroid/widget/ImageView;->getPaddingLeft()I
    move-result v8
    invoke-virtual {v10}, Landroid/widget/ImageView;->getPaddingTop()I
    move-result v9
    invoke-virtual {v10}, Landroid/widget/ImageView;->getPaddingRight()I
    move-result v11
    invoke-virtual {v10}, Landroid/widget/ImageView;->getPaddingBottom()I
    move-result v6
    invoke-virtual {v2, v8, v9, v11, v6}, Landroid/widget/TextView;->setPadding(IIII)V
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v8, 0x0
    const/high16 v9, 0x3f800000    # 1.0f
    invoke-direct {v7, v8, v6, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual {v3, v8, v9, v11, v6}, Landroid/widget/ImageView;->setPadding(IIII)V
    invoke-virtual {v3, v7}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    :style_done
    :try_end_style
    .catch Ljava/lang/Throwable; {:try_start_style .. :try_end_style} :style_catch
    return-void
    :style_catch
    move-exception v0
    return-void
.end method
