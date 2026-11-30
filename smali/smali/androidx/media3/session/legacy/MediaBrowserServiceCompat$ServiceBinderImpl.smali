.class Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceBinderImpl;
.super Ljava/lang/Object;
.source "MediaBrowserServiceCompat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/session/legacy/MediaBrowserServiceCompat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ServiceBinderImpl"
.end annotation


# instance fields
.field final synthetic this$0:Landroidx/media3/session/legacy/MediaBrowserServiceCompat;


# direct methods
.method constructor <init>(Landroidx/media3/session/legacy/MediaBrowserServiceCompat;)V
    .locals 0

    .line 929
    iput-object p1, p0, Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceBinderImpl;->this$0:Landroidx/media3/session/legacy/MediaBrowserServiceCompat;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public addSubscription(Ljava/lang/String;Landroid/os/IBinder;Landroid/os/Bundle;Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceCallbacks;)V
    .locals 7
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "token"    # Landroid/os/IBinder;
    .param p3, "options"    # Landroid/os/Bundle;
    .param p4, "callbacks"    # Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceCallbacks;

    .line 1004
    iget-object v0, p0, Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceBinderImpl;->this$0:Landroidx/media3/session/legacy/MediaBrowserServiceCompat;

    iget-object v0, v0, Landroidx/media3/session/legacy/MediaBrowserServiceCompat;->mHandler:Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceHandler;

    new-instance v1, Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceBinderImpl$3;

    move-object v2, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move-object v3, p4

    .end local p1    # "id":Ljava/lang/String;
    .end local p2    # "token":Landroid/os/IBinder;
    .end local p3    # "options":Landroid/os/Bundle;
    .end local p4    # "callbacks":Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceCallbacks;
    .local v3, "callbacks":Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceCallbacks;
    .local v4, "id":Ljava/lang/String;
    .local v5, "token":Landroid/os/IBinder;
    .local v6, "options":Landroid/os/Bundle;
    invoke-direct/range {v1 .. v6}, Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceBinderImpl$3;-><init>(Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceBinderImpl;Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceCallbacks;Ljava/lang/String;Landroid/os/IBinder;Landroid/os/Bundle;)V

    invoke-virtual {v0, v1}, Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceHandler;->postOrRun(Ljava/lang/Runnable;)V

    .line 1020
    return-void
.end method

.method public connect(Ljava/lang/String;IILandroid/os/Bundle;Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceCallbacks;)V
    .locals 8
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "pid"    # I
    .param p3, "uid"    # I
    .param p4, "rootHints"    # Landroid/os/Bundle;
    .param p5, "callbacks"    # Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceCallbacks;

    .line 938
    iget-object v0, p0, Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceBinderImpl;->this$0:Landroidx/media3/session/legacy/MediaBrowserServiceCompat;

    invoke-virtual {v0, p1, p3}, Landroidx/media3/session/legacy/MediaBrowserServiceCompat;->isValidPackage(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 942
    iget-object v0, p0, Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceBinderImpl;->this$0:Landroidx/media3/session/legacy/MediaBrowserServiceCompat;

    iget-object v0, v0, Landroidx/media3/session/legacy/MediaBrowserServiceCompat;->mHandler:Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceHandler;

    new-instance v1, Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceBinderImpl$1;

    move-object v2, p0

    move-object v4, p1

    move v5, p2

    move v6, p3

    move-object v7, p4

    move-object v3, p5

    .end local p1    # "pkg":Ljava/lang/String;
    .end local p2    # "pid":I
    .end local p3    # "uid":I
    .end local p4    # "rootHints":Landroid/os/Bundle;
    .end local p5    # "callbacks":Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceCallbacks;
    .local v3, "callbacks":Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceCallbacks;
    .local v4, "pkg":Ljava/lang/String;
    .local v5, "pid":I
    .local v6, "uid":I
    .local v7, "rootHints":Landroid/os/Bundle;
    invoke-direct/range {v1 .. v7}, Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceBinderImpl$1;-><init>(Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceBinderImpl;Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceCallbacks;Ljava/lang/String;IILandroid/os/Bundle;)V

    invoke-virtual {v0, v1}, Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceHandler;->postOrRun(Ljava/lang/Runnable;)V

    .line 980
    return-void

    .line 939
    .end local v3    # "callbacks":Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceCallbacks;
    .end local v4    # "pkg":Ljava/lang/String;
    .end local v5    # "pid":I
    .end local v6    # "uid":I
    .end local v7    # "rootHints":Landroid/os/Bundle;
    .restart local p1    # "pkg":Ljava/lang/String;
    .restart local p2    # "pid":I
    .restart local p3    # "uid":I
    .restart local p4    # "rootHints":Landroid/os/Bundle;
    .restart local p5    # "callbacks":Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceCallbacks;
    :cond_0
    move-object v4, p1

    move v5, p2

    move v6, p3

    .end local p1    # "pkg":Ljava/lang/String;
    .end local p2    # "pid":I
    .end local p3    # "uid":I
    .restart local v4    # "pkg":Ljava/lang/String;
    .restart local v5    # "pid":I
    .restart local v6    # "uid":I
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Package/uid mismatch: uid="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " package="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public disconnect(Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceCallbacks;)V
    .locals 2
    .param p1, "callbacks"    # Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceCallbacks;

    .line 983
    iget-object v0, p0, Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceBinderImpl;->this$0:Landroidx/media3/session/legacy/MediaBrowserServiceCompat;

    iget-object v0, v0, Landroidx/media3/session/legacy/MediaBrowserServiceCompat;->mHandler:Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceHandler;

    new-instance v1, Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceBinderImpl$2;

    invoke-direct {v1, p0, p1}, Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceBinderImpl$2;-><init>(Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceBinderImpl;Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceCallbacks;)V

    invoke-virtual {v0, v1}, Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceHandler;->postOrRun(Ljava/lang/Runnable;)V

    .line 997
    return-void
.end method

.method public getMediaItem(Ljava/lang/String;Landroid/support/v4/os/ResultReceiver;Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceCallbacks;)V
    .locals 2
    .param p1, "mediaId"    # Ljava/lang/String;
    .param p2, "receiver"    # Landroid/support/v4/os/ResultReceiver;
    .param p3, "callbacks"    # Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceCallbacks;

    .line 1046
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    .line 1050
    :cond_0
    iget-object v0, p0, Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceBinderImpl;->this$0:Landroidx/media3/session/legacy/MediaBrowserServiceCompat;

    iget-object v0, v0, Landroidx/media3/session/legacy/MediaBrowserServiceCompat;->mHandler:Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceHandler;

    new-instance v1, Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceBinderImpl$5;

    invoke-direct {v1, p0, p3, p1, p2}, Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceBinderImpl$5;-><init>(Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceBinderImpl;Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceCallbacks;Ljava/lang/String;Landroid/support/v4/os/ResultReceiver;)V

    invoke-virtual {v0, v1}, Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceHandler;->postOrRun(Ljava/lang/Runnable;)V

    .line 1064
    return-void

    .line 1047
    :cond_1
    :goto_0
    return-void
.end method

.method public registerCallbacks(Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceCallbacks;Ljava/lang/String;IILandroid/os/Bundle;)V
    .locals 8
    .param p1, "callbacks"    # Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceCallbacks;
    .param p2, "pkg"    # Ljava/lang/String;
    .param p3, "pid"    # I
    .param p4, "uid"    # I
    .param p5, "rootHints"    # Landroid/os/Bundle;

    .line 1073
    iget-object v0, p0, Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceBinderImpl;->this$0:Landroidx/media3/session/legacy/MediaBrowserServiceCompat;

    iget-object v0, v0, Landroidx/media3/session/legacy/MediaBrowserServiceCompat;->mHandler:Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceHandler;

    new-instance v1, Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceBinderImpl$6;

    move-object v2, p0

    move-object v3, p1

    move-object v5, p2

    move v6, p3

    move v4, p4

    move-object v7, p5

    .end local p1    # "callbacks":Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceCallbacks;
    .end local p2    # "pkg":Ljava/lang/String;
    .end local p3    # "pid":I
    .end local p4    # "uid":I
    .end local p5    # "rootHints":Landroid/os/Bundle;
    .local v3, "callbacks":Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceCallbacks;
    .local v4, "uid":I
    .local v5, "pkg":Ljava/lang/String;
    .local v6, "pid":I
    .local v7, "rootHints":Landroid/os/Bundle;
    invoke-direct/range {v1 .. v7}, Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceBinderImpl$6;-><init>(Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceBinderImpl;Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceCallbacks;ILjava/lang/String;ILandroid/os/Bundle;)V

    invoke-virtual {v0, v1}, Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceHandler;->postOrRun(Ljava/lang/Runnable;)V

    .line 1115
    return-void
.end method

.method public removeSubscription(Ljava/lang/String;Landroid/os/IBinder;Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceCallbacks;)V
    .locals 2
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "token"    # Landroid/os/IBinder;
    .param p3, "callbacks"    # Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceCallbacks;

    .line 1024
    iget-object v0, p0, Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceBinderImpl;->this$0:Landroidx/media3/session/legacy/MediaBrowserServiceCompat;

    iget-object v0, v0, Landroidx/media3/session/legacy/MediaBrowserServiceCompat;->mHandler:Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceHandler;

    new-instance v1, Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceBinderImpl$4;

    invoke-direct {v1, p0, p3, p1, p2}, Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceBinderImpl$4;-><init>(Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceBinderImpl;Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceCallbacks;Ljava/lang/String;Landroid/os/IBinder;)V

    invoke-virtual {v0, v1}, Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceHandler;->postOrRun(Ljava/lang/Runnable;)V

    .line 1040
    return-void
.end method

.method public search(Ljava/lang/String;Landroid/os/Bundle;Landroid/support/v4/os/ResultReceiver;Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceCallbacks;)V
    .locals 7
    .param p1, "query"    # Ljava/lang/String;
    .param p2, "extras"    # Landroid/os/Bundle;
    .param p3, "receiver"    # Landroid/support/v4/os/ResultReceiver;
    .param p4, "callbacks"    # Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceCallbacks;

    .line 1137
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    if-nez p3, :cond_0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move-object v3, p4

    goto :goto_0

    .line 1141
    :cond_0
    iget-object v0, p0, Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceBinderImpl;->this$0:Landroidx/media3/session/legacy/MediaBrowserServiceCompat;

    iget-object v0, v0, Landroidx/media3/session/legacy/MediaBrowserServiceCompat;->mHandler:Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceHandler;

    new-instance v1, Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceBinderImpl$8;

    move-object v2, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move-object v3, p4

    .end local p1    # "query":Ljava/lang/String;
    .end local p2    # "extras":Landroid/os/Bundle;
    .end local p3    # "receiver":Landroid/support/v4/os/ResultReceiver;
    .end local p4    # "callbacks":Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceCallbacks;
    .local v3, "callbacks":Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceCallbacks;
    .local v4, "query":Ljava/lang/String;
    .local v5, "extras":Landroid/os/Bundle;
    .local v6, "receiver":Landroid/support/v4/os/ResultReceiver;
    invoke-direct/range {v1 .. v6}, Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceBinderImpl$8;-><init>(Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceBinderImpl;Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceCallbacks;Ljava/lang/String;Landroid/os/Bundle;Landroid/support/v4/os/ResultReceiver;)V

    invoke-virtual {v0, v1}, Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceHandler;->postOrRun(Ljava/lang/Runnable;)V

    .line 1155
    return-void

    .line 1137
    .end local v3    # "callbacks":Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceCallbacks;
    .end local v4    # "query":Ljava/lang/String;
    .end local v5    # "extras":Landroid/os/Bundle;
    .end local v6    # "receiver":Landroid/support/v4/os/ResultReceiver;
    .restart local p1    # "query":Ljava/lang/String;
    .restart local p2    # "extras":Landroid/os/Bundle;
    .restart local p3    # "receiver":Landroid/support/v4/os/ResultReceiver;
    .restart local p4    # "callbacks":Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceCallbacks;
    :cond_1
    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move-object v3, p4

    .line 1138
    .end local p1    # "query":Ljava/lang/String;
    .end local p2    # "extras":Landroid/os/Bundle;
    .end local p3    # "receiver":Landroid/support/v4/os/ResultReceiver;
    .end local p4    # "callbacks":Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceCallbacks;
    .restart local v3    # "callbacks":Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceCallbacks;
    .restart local v4    # "query":Ljava/lang/String;
    .restart local v5    # "extras":Landroid/os/Bundle;
    .restart local v6    # "receiver":Landroid/support/v4/os/ResultReceiver;
    :goto_0
    return-void
.end method

.method public sendCustomAction(Ljava/lang/String;Landroid/os/Bundle;Landroid/support/v4/os/ResultReceiver;Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceCallbacks;)V
    .locals 7
    .param p1, "action"    # Ljava/lang/String;
    .param p2, "extras"    # Landroid/os/Bundle;
    .param p3, "receiver"    # Landroid/support/v4/os/ResultReceiver;
    .param p4, "callbacks"    # Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceCallbacks;

    .line 1162
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    if-nez p3, :cond_0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move-object v3, p4

    goto :goto_0

    .line 1166
    :cond_0
    iget-object v0, p0, Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceBinderImpl;->this$0:Landroidx/media3/session/legacy/MediaBrowserServiceCompat;

    iget-object v0, v0, Landroidx/media3/session/legacy/MediaBrowserServiceCompat;->mHandler:Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceHandler;

    new-instance v1, Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceBinderImpl$9;

    move-object v2, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move-object v3, p4

    .end local p1    # "action":Ljava/lang/String;
    .end local p2    # "extras":Landroid/os/Bundle;
    .end local p3    # "receiver":Landroid/support/v4/os/ResultReceiver;
    .end local p4    # "callbacks":Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceCallbacks;
    .local v3, "callbacks":Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceCallbacks;
    .local v4, "action":Ljava/lang/String;
    .local v5, "extras":Landroid/os/Bundle;
    .local v6, "receiver":Landroid/support/v4/os/ResultReceiver;
    invoke-direct/range {v1 .. v6}, Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceBinderImpl$9;-><init>(Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceBinderImpl;Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceCallbacks;Ljava/lang/String;Landroid/os/Bundle;Landroid/support/v4/os/ResultReceiver;)V

    invoke-virtual {v0, v1}, Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceHandler;->postOrRun(Ljava/lang/Runnable;)V

    .line 1185
    return-void

    .line 1162
    .end local v3    # "callbacks":Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceCallbacks;
    .end local v4    # "action":Ljava/lang/String;
    .end local v5    # "extras":Landroid/os/Bundle;
    .end local v6    # "receiver":Landroid/support/v4/os/ResultReceiver;
    .restart local p1    # "action":Ljava/lang/String;
    .restart local p2    # "extras":Landroid/os/Bundle;
    .restart local p3    # "receiver":Landroid/support/v4/os/ResultReceiver;
    .restart local p4    # "callbacks":Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceCallbacks;
    :cond_1
    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move-object v3, p4

    .line 1163
    .end local p1    # "action":Ljava/lang/String;
    .end local p2    # "extras":Landroid/os/Bundle;
    .end local p3    # "receiver":Landroid/support/v4/os/ResultReceiver;
    .end local p4    # "callbacks":Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceCallbacks;
    .restart local v3    # "callbacks":Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceCallbacks;
    .restart local v4    # "action":Ljava/lang/String;
    .restart local v5    # "extras":Landroid/os/Bundle;
    .restart local v6    # "receiver":Landroid/support/v4/os/ResultReceiver;
    :goto_0
    return-void
.end method

.method public unregisterCallbacks(Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceCallbacks;)V
    .locals 2
    .param p1, "callbacks"    # Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceCallbacks;

    .line 1119
    iget-object v0, p0, Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceBinderImpl;->this$0:Landroidx/media3/session/legacy/MediaBrowserServiceCompat;

    iget-object v0, v0, Landroidx/media3/session/legacy/MediaBrowserServiceCompat;->mHandler:Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceHandler;

    new-instance v1, Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceBinderImpl$7;

    invoke-direct {v1, p0, p1}, Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceBinderImpl$7;-><init>(Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceBinderImpl;Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceCallbacks;)V

    invoke-virtual {v0, v1}, Landroidx/media3/session/legacy/MediaBrowserServiceCompat$ServiceHandler;->postOrRun(Ljava/lang/Runnable;)V

    .line 1130
    return-void
.end method
