.class public final Lbr/com/thomas/assistente/YouTubeSearch$PageResult;
.super Ljava/lang/Object;
.source "YouTubeSearch.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lbr/com/thomas/assistente/YouTubeSearch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "PageResult"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000<\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0010\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001B5\u0012\u000c\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u0012\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u0012\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0008\u0012\n\u0008\u0002\u0010\t\u001a\u0004\u0018\u00010\n\u00a2\u0006\u0004\u0008\u000b\u0010\u000cJ\u000f\u0010\u0015\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003H\u00c6\u0003J\u000b\u0010\u0016\u001a\u0004\u0018\u00010\u0006H\u00c6\u0003J\u000b\u0010\u0017\u001a\u0004\u0018\u00010\u0008H\u00c6\u0003J\u000b\u0010\u0018\u001a\u0004\u0018\u00010\nH\u00c6\u0003J=\u0010\u0019\u001a\u00020\u00002\u000e\u0008\u0002\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u00032\n\u0008\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00062\n\u0008\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00082\n\u0008\u0002\u0010\t\u001a\u0004\u0018\u00010\nH\u00c6\u0001J\u0013\u0010\u001a\u001a\u00020\u001b2\u0008\u0010\u001c\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001d\u001a\u00020\u001eH\u00d6\u0001J\t\u0010\u001f\u001a\u00020 H\u00d6\u0001R\u0017\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012R\u0013\u0010\t\u001a\u0004\u0018\u00010\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0014\u00a8\u0006!"
    }
    d2 = {
        "Lbr/com/thomas/assistente/YouTubeSearch$PageResult;",
        "",
        "items",
        "",
        "Lbr/com/thomas/assistente/YouTubeSearch$Item;",
        "next",
        "Lorg/schabi/newpipe/extractor/Page;",
        "query",
        "Lorg/schabi/newpipe/extractor/linkhandler/SearchQueryHandler;",
        "channelTab",
        "Lorg/schabi/newpipe/extractor/linkhandler/ListLinkHandler;",
        "<init>",
        "(Ljava/util/List;Lorg/schabi/newpipe/extractor/Page;Lorg/schabi/newpipe/extractor/linkhandler/SearchQueryHandler;Lorg/schabi/newpipe/extractor/linkhandler/ListLinkHandler;)V",
        "getItems",
        "()Ljava/util/List;",
        "getNext",
        "()Lorg/schabi/newpipe/extractor/Page;",
        "getQuery",
        "()Lorg/schabi/newpipe/extractor/linkhandler/SearchQueryHandler;",
        "getChannelTab",
        "()Lorg/schabi/newpipe/extractor/linkhandler/ListLinkHandler;",
        "component1",
        "component2",
        "component3",
        "component4",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "",
        "toString",
        "",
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


# instance fields
.field private final channelTab:Lorg/schabi/newpipe/extractor/linkhandler/ListLinkHandler;

.field private final items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lbr/com/thomas/assistente/YouTubeSearch$Item;",
            ">;"
        }
    .end annotation
.end field

.field private final next:Lorg/schabi/newpipe/extractor/Page;

.field private final query:Lorg/schabi/newpipe/extractor/linkhandler/SearchQueryHandler;


# direct methods
.method public constructor <init>(Ljava/util/List;Lorg/schabi/newpipe/extractor/Page;Lorg/schabi/newpipe/extractor/linkhandler/SearchQueryHandler;Lorg/schabi/newpipe/extractor/linkhandler/ListLinkHandler;)V
    .locals 1
    .param p1, "items"    # Ljava/util/List;
    .param p2, "next"    # Lorg/schabi/newpipe/extractor/Page;
    .param p3, "query"    # Lorg/schabi/newpipe/extractor/linkhandler/SearchQueryHandler;
    .param p4, "channelTab"    # Lorg/schabi/newpipe/extractor/linkhandler/ListLinkHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lbr/com/thomas/assistente/YouTubeSearch$Item;",
            ">;",
            "Lorg/schabi/newpipe/extractor/Page;",
            "Lorg/schabi/newpipe/extractor/linkhandler/SearchQueryHandler;",
            "Lorg/schabi/newpipe/extractor/linkhandler/ListLinkHandler;",
            ")V"
        }
    .end annotation

    const-string v0, "items"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p1, p0, Lbr/com/thomas/assistente/YouTubeSearch$PageResult;->items:Ljava/util/List;

    .line 36
    iput-object p2, p0, Lbr/com/thomas/assistente/YouTubeSearch$PageResult;->next:Lorg/schabi/newpipe/extractor/Page;

    .line 37
    iput-object p3, p0, Lbr/com/thomas/assistente/YouTubeSearch$PageResult;->query:Lorg/schabi/newpipe/extractor/linkhandler/SearchQueryHandler;

    .line 38
    iput-object p4, p0, Lbr/com/thomas/assistente/YouTubeSearch$PageResult;->channelTab:Lorg/schabi/newpipe/extractor/linkhandler/ListLinkHandler;

    .line 34
    return-void
.end method

.method public synthetic constructor <init>(Ljava/util/List;Lorg/schabi/newpipe/extractor/Page;Lorg/schabi/newpipe/extractor/linkhandler/SearchQueryHandler;Lorg/schabi/newpipe/extractor/linkhandler/ListLinkHandler;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    .line 34
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_0

    .line 38
    const/4 p4, 0x0

    .line 34
    :cond_0
    invoke-direct {p0, p1, p2, p3, p4}, Lbr/com/thomas/assistente/YouTubeSearch$PageResult;-><init>(Ljava/util/List;Lorg/schabi/newpipe/extractor/Page;Lorg/schabi/newpipe/extractor/linkhandler/SearchQueryHandler;Lorg/schabi/newpipe/extractor/linkhandler/ListLinkHandler;)V

    .line 39
    return-void
.end method

.method public static synthetic copy$default(Lbr/com/thomas/assistente/YouTubeSearch$PageResult;Ljava/util/List;Lorg/schabi/newpipe/extractor/Page;Lorg/schabi/newpipe/extractor/linkhandler/SearchQueryHandler;Lorg/schabi/newpipe/extractor/linkhandler/ListLinkHandler;ILjava/lang/Object;)Lbr/com/thomas/assistente/YouTubeSearch$PageResult;
    .locals 0

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    iget-object p1, p0, Lbr/com/thomas/assistente/YouTubeSearch$PageResult;->items:Ljava/util/List;

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    iget-object p2, p0, Lbr/com/thomas/assistente/YouTubeSearch$PageResult;->next:Lorg/schabi/newpipe/extractor/Page;

    :cond_1
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_2

    iget-object p3, p0, Lbr/com/thomas/assistente/YouTubeSearch$PageResult;->query:Lorg/schabi/newpipe/extractor/linkhandler/SearchQueryHandler;

    :cond_2
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_3

    iget-object p4, p0, Lbr/com/thomas/assistente/YouTubeSearch$PageResult;->channelTab:Lorg/schabi/newpipe/extractor/linkhandler/ListLinkHandler;

    :cond_3
    invoke-virtual {p0, p1, p2, p3, p4}, Lbr/com/thomas/assistente/YouTubeSearch$PageResult;->copy(Ljava/util/List;Lorg/schabi/newpipe/extractor/Page;Lorg/schabi/newpipe/extractor/linkhandler/SearchQueryHandler;Lorg/schabi/newpipe/extractor/linkhandler/ListLinkHandler;)Lbr/com/thomas/assistente/YouTubeSearch$PageResult;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lbr/com/thomas/assistente/YouTubeSearch$Item;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lbr/com/thomas/assistente/YouTubeSearch$PageResult;->items:Ljava/util/List;

    return-object v0
.end method

.method public final component2()Lorg/schabi/newpipe/extractor/Page;
    .locals 1

    iget-object v0, p0, Lbr/com/thomas/assistente/YouTubeSearch$PageResult;->next:Lorg/schabi/newpipe/extractor/Page;

    return-object v0
.end method

.method public final component3()Lorg/schabi/newpipe/extractor/linkhandler/SearchQueryHandler;
    .locals 1

    iget-object v0, p0, Lbr/com/thomas/assistente/YouTubeSearch$PageResult;->query:Lorg/schabi/newpipe/extractor/linkhandler/SearchQueryHandler;

    return-object v0
.end method

.method public final component4()Lorg/schabi/newpipe/extractor/linkhandler/ListLinkHandler;
    .locals 1

    iget-object v0, p0, Lbr/com/thomas/assistente/YouTubeSearch$PageResult;->channelTab:Lorg/schabi/newpipe/extractor/linkhandler/ListLinkHandler;

    return-object v0
.end method

.method public final copy(Ljava/util/List;Lorg/schabi/newpipe/extractor/Page;Lorg/schabi/newpipe/extractor/linkhandler/SearchQueryHandler;Lorg/schabi/newpipe/extractor/linkhandler/ListLinkHandler;)Lbr/com/thomas/assistente/YouTubeSearch$PageResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lbr/com/thomas/assistente/YouTubeSearch$Item;",
            ">;",
            "Lorg/schabi/newpipe/extractor/Page;",
            "Lorg/schabi/newpipe/extractor/linkhandler/SearchQueryHandler;",
            "Lorg/schabi/newpipe/extractor/linkhandler/ListLinkHandler;",
            ")",
            "Lbr/com/thomas/assistente/YouTubeSearch$PageResult;"
        }
    .end annotation

    const-string v0, "items"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lbr/com/thomas/assistente/YouTubeSearch$PageResult;

    invoke-direct {v0, p1, p2, p3, p4}, Lbr/com/thomas/assistente/YouTubeSearch$PageResult;-><init>(Ljava/util/List;Lorg/schabi/newpipe/extractor/Page;Lorg/schabi/newpipe/extractor/linkhandler/SearchQueryHandler;Lorg/schabi/newpipe/extractor/linkhandler/ListLinkHandler;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lbr/com/thomas/assistente/YouTubeSearch$PageResult;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lbr/com/thomas/assistente/YouTubeSearch$PageResult;

    iget-object v3, p0, Lbr/com/thomas/assistente/YouTubeSearch$PageResult;->items:Ljava/util/List;

    iget-object v4, v1, Lbr/com/thomas/assistente/YouTubeSearch$PageResult;->items:Ljava/util/List;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    return v2

    :cond_2
    iget-object v3, p0, Lbr/com/thomas/assistente/YouTubeSearch$PageResult;->next:Lorg/schabi/newpipe/extractor/Page;

    iget-object v4, v1, Lbr/com/thomas/assistente/YouTubeSearch$PageResult;->next:Lorg/schabi/newpipe/extractor/Page;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    return v2

    :cond_3
    iget-object v3, p0, Lbr/com/thomas/assistente/YouTubeSearch$PageResult;->query:Lorg/schabi/newpipe/extractor/linkhandler/SearchQueryHandler;

    iget-object v4, v1, Lbr/com/thomas/assistente/YouTubeSearch$PageResult;->query:Lorg/schabi/newpipe/extractor/linkhandler/SearchQueryHandler;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    return v2

    :cond_4
    iget-object v3, p0, Lbr/com/thomas/assistente/YouTubeSearch$PageResult;->channelTab:Lorg/schabi/newpipe/extractor/linkhandler/ListLinkHandler;

    iget-object v1, v1, Lbr/com/thomas/assistente/YouTubeSearch$PageResult;->channelTab:Lorg/schabi/newpipe/extractor/linkhandler/ListLinkHandler;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getChannelTab()Lorg/schabi/newpipe/extractor/linkhandler/ListLinkHandler;
    .locals 1

    .line 38
    iget-object v0, p0, Lbr/com/thomas/assistente/YouTubeSearch$PageResult;->channelTab:Lorg/schabi/newpipe/extractor/linkhandler/ListLinkHandler;

    return-object v0
.end method

.method public final getItems()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lbr/com/thomas/assistente/YouTubeSearch$Item;",
            ">;"
        }
    .end annotation

    .line 35
    iget-object v0, p0, Lbr/com/thomas/assistente/YouTubeSearch$PageResult;->items:Ljava/util/List;

    return-object v0
.end method

.method public final getNext()Lorg/schabi/newpipe/extractor/Page;
    .locals 1

    .line 36
    iget-object v0, p0, Lbr/com/thomas/assistente/YouTubeSearch$PageResult;->next:Lorg/schabi/newpipe/extractor/Page;

    return-object v0
.end method

.method public final getQuery()Lorg/schabi/newpipe/extractor/linkhandler/SearchQueryHandler;
    .locals 1

    .line 37
    iget-object v0, p0, Lbr/com/thomas/assistente/YouTubeSearch$PageResult;->query:Lorg/schabi/newpipe/extractor/linkhandler/SearchQueryHandler;

    return-object v0
.end method

.method public hashCode()I
    .locals 4

    iget-object v0, p0, Lbr/com/thomas/assistente/YouTubeSearch$PageResult;->items:Ljava/util/List;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lbr/com/thomas/assistente/YouTubeSearch$PageResult;->next:Lorg/schabi/newpipe/extractor/Page;

    const/4 v3, 0x0

    if-nez v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lbr/com/thomas/assistente/YouTubeSearch$PageResult;->next:Lorg/schabi/newpipe/extractor/Page;

    invoke-virtual {v2}, Lorg/schabi/newpipe/extractor/Page;->hashCode()I

    move-result v2

    :goto_0
    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lbr/com/thomas/assistente/YouTubeSearch$PageResult;->query:Lorg/schabi/newpipe/extractor/linkhandler/SearchQueryHandler;

    if-nez v2, :cond_1

    move v2, v3

    goto :goto_1

    :cond_1
    iget-object v2, p0, Lbr/com/thomas/assistente/YouTubeSearch$PageResult;->query:Lorg/schabi/newpipe/extractor/linkhandler/SearchQueryHandler;

    invoke-virtual {v2}, Lorg/schabi/newpipe/extractor/linkhandler/SearchQueryHandler;->hashCode()I

    move-result v2

    :goto_1
    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lbr/com/thomas/assistente/YouTubeSearch$PageResult;->channelTab:Lorg/schabi/newpipe/extractor/linkhandler/ListLinkHandler;

    if-nez v2, :cond_2

    goto :goto_2

    :cond_2
    iget-object v2, p0, Lbr/com/thomas/assistente/YouTubeSearch$PageResult;->channelTab:Lorg/schabi/newpipe/extractor/linkhandler/ListLinkHandler;

    invoke-virtual {v2}, Lorg/schabi/newpipe/extractor/linkhandler/ListLinkHandler;->hashCode()I

    move-result v3

    :goto_2
    add-int/2addr v1, v3

    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    iget-object v0, p0, Lbr/com/thomas/assistente/YouTubeSearch$PageResult;->items:Ljava/util/List;

    iget-object v1, p0, Lbr/com/thomas/assistente/YouTubeSearch$PageResult;->next:Lorg/schabi/newpipe/extractor/Page;

    iget-object v2, p0, Lbr/com/thomas/assistente/YouTubeSearch$PageResult;->query:Lorg/schabi/newpipe/extractor/linkhandler/SearchQueryHandler;

    iget-object v3, p0, Lbr/com/thomas/assistente/YouTubeSearch$PageResult;->channelTab:Lorg/schabi/newpipe/extractor/linkhandler/ListLinkHandler;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "PageResult(items="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ", next="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", query="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", channelTab="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
