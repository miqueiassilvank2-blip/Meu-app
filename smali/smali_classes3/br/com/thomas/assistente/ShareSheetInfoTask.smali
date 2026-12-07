.class public Lbr/com/thomas/assistente/ShareSheetInfoTask;
.super Ljava/lang/Thread;
.source "ShareSheetInfoTask.java"

.field private final activity:Lbr/com/thomas/assistente/ShareSheetActivity;
.field private final url:Ljava/lang/String;

.method public constructor <init>(Lbr/com/thomas/assistente/ShareSheetActivity;Ljava/lang/String;)V
    .locals 12
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V
    iput-object p1, p0, Lbr/com/thomas/assistente/ShareSheetInfoTask;->activity:Lbr/com/thomas/assistente/ShareSheetActivity;
    iput-object p2, p0, Lbr/com/thomas/assistente/ShareSheetInfoTask;->url:Ljava/lang/String;
    return-void
.end method

.method public run()V
    .locals 12
    :try_start_0
    iget-object v0, p0, Lbr/com/thomas/assistente/ShareSheetInfoTask;->url:Ljava/lang/String;
    const-string v1, "UTF-8"
    invoke-static {v0, v1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "https://www.youtube.com/oembed?url="
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "&format=json"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    new-instance v1, Ljava/net/URL;
    invoke-direct {v1, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V
    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;
    move-result-object v1
    check-cast v1, Ljava/net/HttpURLConnection;
    const/16 v2, 0x1f40
    invoke-virtual {v1, v2}, Ljava/net/URLConnection;->setConnectTimeout(I)V
    invoke-virtual {v1, v2}, Ljava/net/URLConnection;->setReadTimeout(I)V
    invoke-virtual {v1}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;
    move-result-object v2
    new-instance v3, Ljava/io/ByteArrayOutputStream;
    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V
    const/16 v4, 0x400
    new-array v4, v4, [B
    :read_loop_0
    invoke-virtual {v2, v4}, Ljava/io/InputStream;->read([B)I
    move-result v5
    if-lez v5, :read_done_0
    const/4 v6, 0x0
    invoke-virtual {v3, v4, v6, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    goto :read_loop_0
    :read_done_0
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V
    new-instance v2, Ljava/lang/String;
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B
    move-result-object v3
    const-string v4, "UTF-8"
    invoke-direct {v2, v3, v4}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    new-instance v3, Lorg/json/JSONObject;
    invoke-direct {v3, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    const-string v2, "title"
    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
    const-string v2, "author_name"
    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v5
    iget-object v2, p0, Lbr/com/thomas/assistente/ShareSheetInfoTask;->activity:Lbr/com/thomas/assistente/ShareSheetActivity;
    iput-object v4, v2, Lbr/com/thomas/assistente/ShareSheetActivity;->videoTitle:Ljava/lang/String;
    iput-object v5, v2, Lbr/com/thomas/assistente/ShareSheetActivity;->videoChannel:Ljava/lang/String;
    new-instance v3, Lbr/com/thomas/assistente/ShareSheetInfoApply;
    invoke-direct {v3, v2, v4}, Lbr/com/thomas/assistente/ShareSheetInfoApply;-><init>(Lbr/com/thomas/assistente/ShareSheetActivity;Ljava/lang/String;)V
    invoke-virtual {v2, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    return-void
    :catch_0
    move-exception v0
    return-void
.end method
