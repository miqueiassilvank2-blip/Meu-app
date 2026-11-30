.class Lorg/jsoup/helper/RequestDispatch;
.super Ljava/lang/Object;
.source "RequestDispatch.java"


# static fields
.field static clientConstructor:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "Lorg/jsoup/helper/RequestExecutor;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 25
    :try_start_0
    const-string v0, "org.jsoup.helper.HttpClientExecutor"

    .line 26
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 27
    .local v0, "httpClass":Ljava/lang/Class;, "Ljava/lang/Class<Lorg/jsoup/helper/RequestExecutor;>;"
    const-class v1, Lorg/jsoup/helper/HttpConnection$Request;

    const-class v2, Lorg/jsoup/helper/HttpConnection$Response;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    sput-object v1, Lorg/jsoup/helper/RequestDispatch;->clientConstructor:Ljava/lang/reflect/Constructor;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 30
    .end local v0    # "httpClass":Ljava/lang/Class;, "Ljava/lang/Class<Lorg/jsoup/helper/RequestExecutor;>;"
    goto :goto_0

    .line 28
    :catch_0
    move-exception v0

    .line 32
    :goto_0
    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static get(Lorg/jsoup/helper/HttpConnection$Request;Lorg/jsoup/helper/HttpConnection$Response;)Lorg/jsoup/helper/RequestExecutor;
    .locals 4
    .param p0, "request"    # Lorg/jsoup/helper/HttpConnection$Request;
    .param p1, "previousResponse"    # Lorg/jsoup/helper/HttpConnection$Response;

    .line 35
    const-string v0, "jsoup.useHttpClient"

    const-string v1, "true"

    invoke-static {v0, v1}, Ljava/lang/System;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v0

    .line 37
    .local v0, "useHttpClient":Z
    invoke-virtual {p0}, Lorg/jsoup/helper/HttpConnection$Request;->sslSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 38
    const/4 v0, 0x0

    .line 39
    :cond_0
    invoke-virtual {p0}, Lorg/jsoup/helper/HttpConnection$Request;->proxy()Ljava/net/Proxy;

    move-result-object v1

    .line 40
    .local v1, "proxy":Ljava/net/Proxy;
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/net/Proxy;->type()Ljava/net/Proxy$Type;

    move-result-object v2

    sget-object v3, Ljava/net/Proxy$Type;->SOCKS:Ljava/net/Proxy$Type;

    if-ne v2, v3, :cond_1

    .line 41
    const/4 v0, 0x0

    .line 43
    :cond_1
    if-eqz v0, :cond_2

    sget-object v2, Lorg/jsoup/helper/RequestDispatch;->clientConstructor:Ljava/lang/reflect/Constructor;

    if-eqz v2, :cond_2

    .line 45
    :try_start_0
    sget-object v2, Lorg/jsoup/helper/RequestDispatch;->clientConstructor:Ljava/lang/reflect/Constructor;

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jsoup/helper/RequestExecutor;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v2

    .line 46
    :catch_0
    move-exception v2

    .line 47
    .local v2, "e":Ljava/lang/Exception;
    new-instance v3, Lorg/jsoup/helper/UrlConnectionExecutor;

    invoke-direct {v3, p0, p1}, Lorg/jsoup/helper/UrlConnectionExecutor;-><init>(Lorg/jsoup/helper/HttpConnection$Request;Lorg/jsoup/helper/HttpConnection$Response;)V

    return-object v3

    .line 50
    .end local v2    # "e":Ljava/lang/Exception;
    :cond_2
    new-instance v2, Lorg/jsoup/helper/UrlConnectionExecutor;

    invoke-direct {v2, p0, p1}, Lorg/jsoup/helper/UrlConnectionExecutor;-><init>(Lorg/jsoup/helper/HttpConnection$Request;Lorg/jsoup/helper/HttpConnection$Response;)V

    return-object v2
.end method
