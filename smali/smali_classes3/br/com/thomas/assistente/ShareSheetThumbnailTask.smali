.class public Lbr/com/thomas/assistente/ShareSheetThumbnailTask;
.super Ljava/lang/Thread;
.source "ShareSheetThumbnailTask.java"

.field private final image:Landroid/widget/ImageView;
.field private final videoId:Ljava/lang/String;

.method public constructor <init>(Landroid/widget/ImageView;Ljava/lang/String;)V
    .locals 12
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V
    :try_start_0
    iput-object p1, p0, Lbr/com/thomas/assistente/ShareSheetThumbnailTask;->image:Landroid/widget/ImageView;
    iput-object p2, p0, Lbr/com/thomas/assistente/ShareSheetThumbnailTask;->videoId:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    return-void
    :catch_0
    move-exception v0
    return-void
.end method

.method public run()V
    .locals 12
    const/4 v0, 0x0
    :try_start_0
    iget-object v1, p0, Lbr/com/thomas/assistente/ShareSheetThumbnailTask;->videoId:Ljava/lang/String;
    if-eqz v1, :done_0
    invoke-virtual {v1}, Ljava/lang/String;->length()I
    move-result v2
    if-lez v2, :done_0
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "https://i.ytimg.com/vi/"
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, "/hqdefault.jpg"
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    new-instance v2, Ljava/net/URL;
    invoke-direct {v2, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V
    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;
    move-result-object v2
    check-cast v2, Ljava/net/HttpURLConnection;
    const/16 v3, 0x2710
    invoke-virtual {v2, v3}, Ljava/net/URLConnection;->setConnectTimeout(I)V
    invoke-virtual {v2, v3}, Ljava/net/URLConnection;->setReadTimeout(I)V
    invoke-virtual {v2}, Ljava/net/URLConnection;->connect()V
    invoke-virtual {v2}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;
    move-result-object v3
    invoke-static {v3}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;
    move-result-object v4
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V
    if-eqz v4, :done_0
    iget-object v1, p0, Lbr/com/thomas/assistente/ShareSheetThumbnailTask;->image:Landroid/widget/ImageView;
    new-instance v2, Lbr/com/thomas/assistente/ShareSheetThumbnailApply;
    invoke-direct {v2, v1, v4}, Lbr/com/thomas/assistente/ShareSheetThumbnailApply;-><init>(Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V
    invoke-virtual {v1, v2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    :done_0
    return-void
    :catch_0
    move-exception v1
    return-void
.end method
