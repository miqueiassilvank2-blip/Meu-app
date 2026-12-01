.class public final Lbr/com/thomas/assistente/HiddenTrackMenuClickListener;
.super Ljava/lang/Object;
.source "HiddenTrackMenuClickListener.kt"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/widget/PopupMenu$OnMenuItemClickListener;

.field private final activity:Lbr/com/thomas/assistente/MainActivity;
.field private final trackId:Ljava/lang/String;

.method public constructor <init>(Lbr/com/thomas/assistente/MainActivity;Ljava/lang/String;)V
    .locals 1
    :try_start_menu_ctor
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lbr/com/thomas/assistente/HiddenTrackMenuClickListener;->activity:Lbr/com/thomas/assistente/MainActivity;
    iput-object p2, p0, Lbr/com/thomas/assistente/HiddenTrackMenuClickListener;->trackId:Ljava/lang/String;
    :try_end_menu_ctor
    .catch Ljava/lang/Throwable; {:try_start_menu_ctor .. :try_end_menu_ctor} :menu_ctor_catch
    return-void
    :menu_ctor_catch
    move-exception v0
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 4
    :try_start_menu_click
    if-eqz p1, :menu_click_done
    new-instance v0, Landroid/widget/PopupMenu;
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-direct {v0, v1, p1}, Landroid/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;
    move-result-object v1
    const-string v2, "Desocultar"
    invoke-interface {v1, v2}, Landroid/view/Menu;->add(Ljava/lang/CharSequence;)Landroid/view/MenuItem;
    invoke-virtual {v0, p0}, Landroid/widget/PopupMenu;->setOnMenuItemClickListener(Landroid/widget/PopupMenu$OnMenuItemClickListener;)V
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->show()V
    :menu_click_done
    :try_end_menu_click
    .catch Ljava/lang/Throwable; {:try_start_menu_click .. :try_end_menu_click} :menu_click_catch
    return-void
    :menu_click_catch
    move-exception v0
    return-void
.end method

.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 3
    :try_start_menu_select
    iget-object v0, p0, Lbr/com/thomas/assistente/HiddenTrackMenuClickListener;->activity:Lbr/com/thomas/assistente/MainActivity;
    if-eqz v0, :menu_select_false
    iget-object v1, p0, Lbr/com/thomas/assistente/HiddenTrackMenuClickListener;->trackId:Ljava/lang/String;
    invoke-virtual {v0, v1}, Lbr/com/thomas/assistente/MainActivity;->unhideTrack(Ljava/lang/String;)V
    const/4 v0, 0x1
    goto :menu_select_return
    :menu_select_false
    const/4 v0, 0x0
    :menu_select_return
    :try_end_menu_select
    .catch Ljava/lang/Throwable; {:try_start_menu_select .. :try_end_menu_select} :menu_select_catch
    return v0
    :menu_select_catch
    move-exception v1
    const/4 v0, 0x0
    return v0
.end method
