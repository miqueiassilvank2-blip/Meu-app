.class public final Lbr/com/thomas/assistente/YouTubeSearch;
.super Ljava/lang/Object;
.source "YouTubeSearch.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lbr/com/thomas/assistente/YouTubeSearch$Filter;,
        Lbr/com/thomas/assistente/YouTubeSearch$Item;,
        Lbr/com/thomas/assistente/YouTubeSearch$PageResult;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nYouTubeSearch.kt\nKotlin\n*S Kotlin\n*F\n+ 1 YouTubeSearch.kt\nbr/com/thomas/assistente/YouTubeSearch\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,112:1\n2746#2,3:113\n1761#2,3:116\n1617#2,9:119\n1869#2:128\n1870#2:130\n1626#2:131\n295#2,2:132\n1617#2,9:134\n1869#2:143\n1870#2:145\n1626#2:146\n1617#2,9:147\n1869#2:156\n1870#2:158\n1626#2:159\n1999#2,14:160\n1999#2,14:174\n1#3:129\n1#3:144\n1#3:157\n1#3:188\n*S KotlinDebug\n*F\n+ 1 YouTubeSearch.kt\nbr/com/thomas/assistente/YouTubeSearch\n*L\n46#1:113,3\n51#1:116,3\n56#1:119,9\n56#1:128\n56#1:130\n56#1:131\n66#1:132,2\n71#1:134,9\n71#1:143\n71#1:145\n71#1:146\n79#1:147,9\n79#1:156\n79#1:158\n79#1:159\n88#1:160,14\n97#1:174,14\n56#1:129\n71#1:144\n79#1:157\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000F\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0007\u0008\u00c6\u0002\u0018\u00002\u00020\u0001:\u0003\u001a\u001b\u001cB\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0016\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\tJ\u001c\u0010\n\u001a\u0008\u0012\u0004\u0012\u00020\u000c0\u000b2\u0006\u0010\u0006\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000fJ\u000e\u0010\u0010\u001a\u00020\u00052\u0006\u0010\u0011\u001a\u00020\u0007J\u001c\u0010\n\u001a\u0008\u0012\u0004\u0012\u00020\u000c0\u000b2\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u000e\u001a\u00020\u000fJ\u001a\u0010\u0014\u001a\u0008\u0012\u0004\u0012\u00020\u00160\u00152\u000c\u0010\u000e\u001a\u0008\u0012\u0004\u0012\u00020\u000c0\u000bJ\u0012\u0010\u0017\u001a\u0004\u0018\u00010\u00162\u0006\u0010\u0018\u001a\u00020\u000cH\u0002J\u0010\u0010\u0019\u001a\u00020\u00072\u0006\u0010\u0011\u001a\u00020\u0007H\u0002\u00a8\u0006\u001d"
    }
    d2 = {
        "Lbr/com/thomas/assistente/YouTubeSearch;",
        "",
        "<init>",
        "()V",
        "first",
        "Lbr/com/thomas/assistente/YouTubeSearch$PageResult;",
        "query",
        "",
        "filter",
        "Lbr/com/thomas/assistente/YouTubeSearch$Filter;",
        "more",
        "Lorg/schabi/newpipe/extractor/ListExtractor$InfoItemsPage;",
        "Lorg/schabi/newpipe/extractor/InfoItem;",
        "Lorg/schabi/newpipe/extractor/linkhandler/SearchQueryHandler;",
        "page",
        "Lorg/schabi/newpipe/extractor/Page;",
        "artist",
        "url",
        "tab",
        "Lorg/schabi/newpipe/extractor/linkhandler/ListLinkHandler;",
        "mapItems",
        "",
        "Lbr/com/thomas/assistente/YouTubeSearch$Item;",
        "mapItem",
        "item",
        "videoId",
        "Filter",
        "Item",
        "PageResult",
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


# static fields
.field public static final INSTANCE:Lbr/com/thomas/assistente/YouTubeSearch;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lbr/com/thomas/assistente/YouTubeSearch;

    invoke-direct {v0}, Lbr/com/thomas/assistente/YouTubeSearch;-><init>()V

    sput-object v0, Lbr/com/thomas/assistente/YouTubeSearch;->INSTANCE:Lbr/com/thomas/assistente/YouTubeSearch;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final mapItem(Lorg/schabi/newpipe/extractor/InfoItem;)Lbr/com/thomas/assistente/YouTubeSearch$Item;
    .locals 18
    .param p1, "item"    # Lorg/schabi/newpipe/extractor/InfoItem;

    .line 81
    move-object/from16 v0, p1

    .line 82
    instance-of v1, v0, Lorg/schabi/newpipe/extractor/stream/StreamInfoItem;

    const-string v2, "getThumbnails(...)"

    const-string v3, "getName(...)"

    const-string v4, "getUrl(...)"

    if-eqz v1, :cond_5

    .line 83
    move-object v1, v0

    check-cast v1, Lorg/schabi/newpipe/extractor/stream/StreamInfoItem;

    invoke-virtual {v1}, Lorg/schabi/newpipe/extractor/stream/StreamInfoItem;->getUrl()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v6, p0

    invoke-direct {v6, v1}, Lbr/com/thomas/assistente/YouTubeSearch;->videoId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 84
    move-object v1, v0

    check-cast v1, Lorg/schabi/newpipe/extractor/stream/StreamInfoItem;

    invoke-virtual {v1}, Lorg/schabi/newpipe/extractor/stream/StreamInfoItem;->getUrl()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 85
    move-object v1, v0

    check-cast v1, Lorg/schabi/newpipe/extractor/stream/StreamInfoItem;

    invoke-virtual {v1}, Lorg/schabi/newpipe/extractor/stream/StreamInfoItem;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 86
    move-object v1, v0

    check-cast v1, Lorg/schabi/newpipe/extractor/stream/StreamInfoItem;

    invoke-virtual {v1}, Lorg/schabi/newpipe/extractor/stream/StreamInfoItem;->getUploaderName()Ljava/lang/String;

    move-result-object v11

    const-string v1, "getUploaderName(...)"

    invoke-static {v11, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 87
    move-object v1, v0

    check-cast v1, Lorg/schabi/newpipe/extractor/stream/StreamInfoItem;

    invoke-virtual {v1}, Lorg/schabi/newpipe/extractor/stream/StreamInfoItem;->getDuration()J

    move-result-wide v12

    .line 88
    move-object v1, v0

    check-cast v1, Lorg/schabi/newpipe/extractor/stream/StreamInfoItem;

    invoke-virtual {v1}, Lorg/schabi/newpipe/extractor/stream/StreamInfoItem;->getThumbnails()Ljava/util/List;

    move-result-object v1

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$maxByOrNull\\1":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 160
    .local v7, "$i$f$maxByOrNull\\1\\88":I
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v14

    .line 161
    .local v14, "iterator\\1":Ljava/util/Iterator;
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_0

    const/4 v2, 0x0

    goto :goto_2

    .line 162
    :cond_0
    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 163
    .local v2, "maxElem\\1":Ljava/lang/Object;
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_1

    goto :goto_2

    .line 164
    :cond_1
    move-object v3, v2

    check-cast v3, Lorg/schabi/newpipe/extractor/Image;

    .local v3, "it\\2":Lorg/schabi/newpipe/extractor/Image;
    const/4 v4, 0x0

    .line 88
    .local v4, "$i$a$-maxByOrNull-YouTubeSearch$mapItem$1\\2\\164\\0":I
    invoke-virtual {v3}, Lorg/schabi/newpipe/extractor/Image;->getWidth()I

    move-result v15

    invoke-virtual {v3}, Lorg/schabi/newpipe/extractor/Image;->getHeight()I

    move-result v5

    invoke-static {v15, v5}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v3

    .line 164
    .end local v3    # "it\\2":Lorg/schabi/newpipe/extractor/Image;
    .end local v4    # "$i$a$-maxByOrNull-YouTubeSearch$mapItem$1\\2\\164\\0":I
    nop

    .line 166
    .local v3, "maxValue\\1":I
    :goto_0
    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 167
    .local v4, "e\\1":Ljava/lang/Object;
    move-object v5, v4

    check-cast v5, Lorg/schabi/newpipe/extractor/Image;

    .local v5, "it\\3":Lorg/schabi/newpipe/extractor/Image;
    const/4 v15, 0x0

    .line 88
    .local v15, "$i$a$-maxByOrNull-YouTubeSearch$mapItem$1\\3\\167\\0":I
    move-object/from16 v16, v1

    .end local v1    # "$this$maxByOrNull\\1":Ljava/lang/Iterable;
    .local v16, "$this$maxByOrNull\\1":Ljava/lang/Iterable;
    invoke-virtual {v5}, Lorg/schabi/newpipe/extractor/Image;->getWidth()I

    move-result v1

    move-object/from16 v17, v2

    .end local v2    # "maxElem\\1":Ljava/lang/Object;
    .local v17, "maxElem\\1":Ljava/lang/Object;
    invoke-virtual {v5}, Lorg/schabi/newpipe/extractor/Image;->getHeight()I

    move-result v2

    invoke-static {v1, v2}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v1

    .line 167
    .end local v5    # "it\\3":Lorg/schabi/newpipe/extractor/Image;
    .end local v15    # "$i$a$-maxByOrNull-YouTubeSearch$mapItem$1\\3\\167\\0":I
    nop

    .line 168
    .local v1, "v\\1":I
    if-ge v3, v1, :cond_2

    .line 169
    move-object v2, v4

    .line 170
    .end local v17    # "maxElem\\1":Ljava/lang/Object;
    .restart local v2    # "maxElem\\1":Ljava/lang/Object;
    move v3, v1

    goto :goto_1

    .line 168
    .end local v2    # "maxElem\\1":Ljava/lang/Object;
    .restart local v17    # "maxElem\\1":Ljava/lang/Object;
    :cond_2
    move-object/from16 v2, v17

    .line 172
    .end local v1    # "v\\1":I
    .end local v4    # "e\\1":Ljava/lang/Object;
    .end local v17    # "maxElem\\1":Ljava/lang/Object;
    .restart local v2    # "maxElem\\1":Ljava/lang/Object;
    :goto_1
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_4

    .line 173
    nop

    .line 88
    .end local v2    # "maxElem\\1":Ljava/lang/Object;
    .end local v3    # "maxValue\\1":I
    .end local v7    # "$i$f$maxByOrNull\\1\\88":I
    .end local v14    # "iterator\\1":Ljava/util/Iterator;
    .end local v16    # "$this$maxByOrNull\\1":Ljava/lang/Iterable;
    :goto_2
    check-cast v2, Lorg/schabi/newpipe/extractor/Image;

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Lorg/schabi/newpipe/extractor/Image;->getUrl()Ljava/lang/String;

    move-result-object v5

    move-object v14, v5

    goto :goto_3

    :cond_3
    const/4 v14, 0x0

    .line 89
    :goto_3
    nop

    .line 82
    new-instance v7, Lbr/com/thomas/assistente/YouTubeSearch$Item;

    const/4 v15, 0x0

    invoke-direct/range {v7 .. v15}, Lbr/com/thomas/assistente/YouTubeSearch$Item;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Z)V

    move-object v5, v7

    goto/16 :goto_6

    .line 172
    .restart local v2    # "maxElem\\1":Ljava/lang/Object;
    .restart local v3    # "maxValue\\1":I
    .restart local v7    # "$i$f$maxByOrNull\\1\\88":I
    .restart local v14    # "iterator\\1":Ljava/util/Iterator;
    .restart local v16    # "$this$maxByOrNull\\1":Ljava/lang/Iterable;
    :cond_4
    move-object/from16 v1, v16

    goto :goto_0

    .line 91
    .end local v2    # "maxElem\\1":Ljava/lang/Object;
    .end local v3    # "maxValue\\1":I
    .end local v7    # "$i$f$maxByOrNull\\1\\88":I
    .end local v14    # "iterator\\1":Ljava/util/Iterator;
    .end local v16    # "$this$maxByOrNull\\1":Ljava/lang/Iterable;
    :cond_5
    move-object/from16 v6, p0

    instance-of v1, v0, Lorg/schabi/newpipe/extractor/channel/ChannelInfoItem;

    if-eqz v1, :cond_b

    .line 92
    move-object v1, v0

    check-cast v1, Lorg/schabi/newpipe/extractor/channel/ChannelInfoItem;

    invoke-virtual {v1}, Lorg/schabi/newpipe/extractor/channel/ChannelInfoItem;->getUrl()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 93
    move-object v1, v0

    check-cast v1, Lorg/schabi/newpipe/extractor/channel/ChannelInfoItem;

    invoke-virtual {v1}, Lorg/schabi/newpipe/extractor/channel/ChannelInfoItem;->getUrl()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 94
    move-object v1, v0

    check-cast v1, Lorg/schabi/newpipe/extractor/channel/ChannelInfoItem;

    invoke-virtual {v1}, Lorg/schabi/newpipe/extractor/channel/ChannelInfoItem;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 95
    move-object v1, v0

    check-cast v1, Lorg/schabi/newpipe/extractor/channel/ChannelInfoItem;

    invoke-virtual {v1}, Lorg/schabi/newpipe/extractor/channel/ChannelInfoItem;->getName()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 96
    nop

    .line 97
    move-object v1, v0

    check-cast v1, Lorg/schabi/newpipe/extractor/channel/ChannelInfoItem;

    invoke-virtual {v1}, Lorg/schabi/newpipe/extractor/channel/ChannelInfoItem;->getThumbnails()Ljava/util/List;

    move-result-object v1

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$maxByOrNull\\4":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 174
    .local v2, "$i$f$maxByOrNull\\4\\97":I
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    .line 175
    .local v3, "iterator\\4":Ljava/util/Iterator;
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_6

    const/4 v4, 0x0

    goto :goto_4

    .line 176
    :cond_6
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 177
    .local v4, "maxElem\\4":Ljava/lang/Object;
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_7

    goto :goto_4

    .line 178
    :cond_7
    move-object v5, v4

    check-cast v5, Lorg/schabi/newpipe/extractor/Image;

    .local v5, "it\\5":Lorg/schabi/newpipe/extractor/Image;
    const/4 v7, 0x0

    .line 97
    .local v7, "$i$a$-maxByOrNull-YouTubeSearch$mapItem$2\\5\\178\\0":I
    invoke-virtual {v5}, Lorg/schabi/newpipe/extractor/Image;->getWidth()I

    move-result v12

    invoke-virtual {v5}, Lorg/schabi/newpipe/extractor/Image;->getHeight()I

    move-result v13

    invoke-static {v12, v13}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v5

    .line 178
    .end local v5    # "it\\5":Lorg/schabi/newpipe/extractor/Image;
    .end local v7    # "$i$a$-maxByOrNull-YouTubeSearch$mapItem$2\\5\\178\\0":I
    nop

    .line 180
    .local v5, "maxValue\\4":I
    :cond_8
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 181
    .local v7, "e\\4":Ljava/lang/Object;
    move-object v12, v7

    check-cast v12, Lorg/schabi/newpipe/extractor/Image;

    .local v12, "it\\6":Lorg/schabi/newpipe/extractor/Image;
    const/4 v13, 0x0

    .line 97
    .local v13, "$i$a$-maxByOrNull-YouTubeSearch$mapItem$2\\6\\181\\0":I
    invoke-virtual {v12}, Lorg/schabi/newpipe/extractor/Image;->getWidth()I

    move-result v14

    invoke-virtual {v12}, Lorg/schabi/newpipe/extractor/Image;->getHeight()I

    move-result v15

    invoke-static {v14, v15}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v12

    .line 181
    .end local v12    # "it\\6":Lorg/schabi/newpipe/extractor/Image;
    .end local v13    # "$i$a$-maxByOrNull-YouTubeSearch$mapItem$2\\6\\181\\0":I
    nop

    .line 182
    .local v12, "v\\4":I
    if-ge v5, v12, :cond_9

    .line 183
    move-object v4, v7

    .line 184
    move v5, v12

    .line 186
    .end local v7    # "e\\4":Ljava/lang/Object;
    .end local v12    # "v\\4":I
    :cond_9
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-nez v7, :cond_8

    .line 187
    nop

    .line 97
    .end local v1    # "$this$maxByOrNull\\4":Ljava/lang/Iterable;
    .end local v2    # "$i$f$maxByOrNull\\4\\97":I
    .end local v3    # "iterator\\4":Ljava/util/Iterator;
    .end local v4    # "maxElem\\4":Ljava/lang/Object;
    .end local v5    # "maxValue\\4":I
    :goto_4
    check-cast v4, Lorg/schabi/newpipe/extractor/Image;

    if-eqz v4, :cond_a

    invoke-virtual {v4}, Lorg/schabi/newpipe/extractor/Image;->getUrl()Ljava/lang/String;

    move-result-object v5

    move-object v14, v5

    goto :goto_5

    :cond_a
    const/4 v14, 0x0

    .line 98
    :goto_5
    nop

    .line 91
    new-instance v7, Lbr/com/thomas/assistente/YouTubeSearch$Item;

    const-wide/16 v12, 0x0

    const/4 v15, 0x1

    invoke-direct/range {v7 .. v15}, Lbr/com/thomas/assistente/YouTubeSearch$Item;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Z)V

    move-object v5, v7

    goto :goto_6

    .line 100
    :cond_b
    const/4 v5, 0x0

    .line 101
    :goto_6
    return-object v5
.end method

.method private final videoId(Ljava/lang/String;)Ljava/lang/String;
    .locals 13
    .param p1, "url"    # Ljava/lang/String;

    .line 103
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lbr/com/thomas/assistente/YouTubeSearch;

    .local v0, "$this$videoId_u24lambda_u2410\\1":Lbr/com/thomas/assistente/YouTubeSearch;
    const/4 v1, 0x0

    .line 104
    .local v1, "$i$a$-runCatching-YouTubeSearch$videoId$1\\1\\103\\0":I
    new-instance v2, Ljava/net/URI;

    invoke-direct {v2, p1}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    .line 105
    .local v2, "uri\\1":Ljava/net/URI;
    invoke-virtual {v2}, Ljava/net/URI;->getRawQuery()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_0

    const-string v3, ""

    :cond_0
    move-object v4, v3

    check-cast v4, Ljava/lang/CharSequence;

    const/4 v3, 0x1

    new-array v5, v3, [C

    const/4 v10, 0x0

    const/16 v6, 0x26

    aput-char v6, v5, v10

    const/4 v8, 0x6

    const/4 v9, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v4 .. v9}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[CZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x2

    const/4 v7, 0x0

    if-eqz v5, :cond_4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .local v5, "part\\2":Ljava/lang/String;
    const/4 v8, 0x0

    .line 106
    .local v8, "$i$a$-firstNotNullOfOrNull-YouTubeSearch$videoId$1$queryId$1\\2\\105\\1":I
    move-object v9, v5

    .line 188
    .local v9, "it\\3":Ljava/lang/String;
    const/4 v11, 0x0

    .line 106
    .local v11, "$i$a$-takeIf-YouTubeSearch$videoId$1$queryId$1$1\\3\\106\\2":I
    const-string v12, "v="

    invoke-static {v9, v12, v10, v6, v7}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v12

    .end local v9    # "it\\3":Ljava/lang/String;
    .end local v11    # "$i$a$-takeIf-YouTubeSearch$videoId$1$queryId$1$1\\3\\106\\2":I
    if-eqz v12, :cond_2

    move-object v9, v5

    goto :goto_0

    :cond_2
    move-object v9, v7

    :goto_0
    if-eqz v9, :cond_3

    const/16 v11, 0x3d

    invoke-static {v9, v11, v7, v6, v7}, Lkotlin/text/StringsKt;->substringAfter$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    goto :goto_1

    :cond_3
    move-object v9, v7

    .line 105
    .end local v5    # "part\\2":Ljava/lang/String;
    .end local v8    # "$i$a$-firstNotNullOfOrNull-YouTubeSearch$videoId$1$queryId$1\\2\\105\\1":I
    :goto_1
    if-eqz v9, :cond_1

    goto :goto_2

    :cond_4
    move-object v9, v7

    .line 108
    .local v9, "queryId\\1":Ljava/lang/String;
    :goto_2
    if-nez v9, :cond_8

    invoke-virtual {v2}, Ljava/net/URI;->getPath()Ljava/lang/String;

    move-result-object v4

    const-string v5, "getPath(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v5, 0x2f

    invoke-static {v4, v5, v7, v6, v7}, Lkotlin/text/StringsKt;->substringAfterLast$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    move-object v5, v4

    .line 188
    .local v5, "it\\4":Ljava/lang/String;
    const/4 v8, 0x0

    .line 108
    .local v8, "$i$a$-takeIf-YouTubeSearch$videoId$1$1\\4\\108\\1":I
    invoke-virtual {v2}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_5

    const-string v12, "youtu.be"

    invoke-static {v11, v12, v10, v6, v7}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v6

    if-ne v6, v3, :cond_5

    goto :goto_3

    :cond_5
    move v3, v10

    .end local v5    # "it\\4":Ljava/lang/String;
    .end local v8    # "$i$a$-takeIf-YouTubeSearch$videoId$1$1\\4\\108\\1":I
    :goto_3
    if-eqz v3, :cond_6

    move-object v7, v4

    :cond_6
    if-nez v7, :cond_7

    .line 109
    move-object v9, p1

    goto :goto_4

    .line 108
    :cond_7
    move-object v9, v7

    .line 103
    .end local v0    # "$this$videoId_u24lambda_u2410\\1":Lbr/com/thomas/assistente/YouTubeSearch;
    .end local v1    # "$i$a$-runCatching-YouTubeSearch$videoId$1\\1\\103\\0":I
    .end local v2    # "uri\\1":Ljava/net/URI;
    .end local v9    # "queryId\\1":Ljava/lang/String;
    :cond_8
    :goto_4
    invoke-static {v9}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_5

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 110
    :goto_5
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    move-object v0, p1

    :cond_9
    check-cast v0, Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public final artist(Ljava/lang/String;)Lbr/com/thomas/assistente/YouTubeSearch$PageResult;
    .locals 18
    .param p1, "url"    # Ljava/lang/String;

    move-object/from16 v0, p1

    const-string v1, "url"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 64
    sget-object v1, Lorg/schabi/newpipe/extractor/ServiceList;->YouTube:Lorg/schabi/newpipe/extractor/services/youtube/YoutubeService;

    .line 65
    .local v1, "service":Lorg/schabi/newpipe/extractor/services/youtube/YoutubeService;
    move-object v2, v1

    check-cast v2, Lorg/schabi/newpipe/extractor/StreamingService;

    invoke-static {v2, v0}, Lorg/schabi/newpipe/extractor/channel/ChannelInfo;->getInfo(Lorg/schabi/newpipe/extractor/StreamingService;Ljava/lang/String;)Lorg/schabi/newpipe/extractor/channel/ChannelInfo;

    move-result-object v2

    .line 66
    .local v2, "channel":Lorg/schabi/newpipe/extractor/channel/ChannelInfo;
    invoke-virtual {v2}, Lorg/schabi/newpipe/extractor/channel/ChannelInfo;->getTabs()Ljava/util/List;

    move-result-object v3

    const-string v4, "getTabs(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$firstOrNull\\1":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 132
    .local v5, "$i$f$firstOrNull\\1\\66":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .local v7, "element\\1":Ljava/lang/Object;
    move-object v9, v7

    check-cast v9, Lorg/schabi/newpipe/extractor/linkhandler/ListLinkHandler;

    .local v9, "it\\2":Lorg/schabi/newpipe/extractor/linkhandler/ListLinkHandler;
    const/4 v10, 0x0

    .line 67
    .local v10, "$i$a$-firstOrNull-YouTubeSearch$artist$videos$1\\2\\132\\0":I
    invoke-virtual {v9}, Lorg/schabi/newpipe/extractor/linkhandler/ListLinkHandler;->getContentFilters()Ljava/util/List;

    move-result-object v11

    const-string v12, "videos"

    invoke-interface {v11, v12}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v9

    .line 132
    .end local v9    # "it\\2":Lorg/schabi/newpipe/extractor/linkhandler/ListLinkHandler;
    .end local v10    # "$i$a$-firstOrNull-YouTubeSearch$artist$videos$1\\2\\132\\0":I
    if-eqz v9, :cond_0

    goto :goto_0

    .line 133
    .end local v7    # "element\\1":Ljava/lang/Object;
    :cond_1
    const/4 v7, 0x0

    .line 66
    .end local v3    # "$this$firstOrNull\\1":Ljava/lang/Iterable;
    .end local v5    # "$i$f$firstOrNull\\1\\66":I
    :goto_0
    check-cast v7, Lorg/schabi/newpipe/extractor/linkhandler/ListLinkHandler;

    if-nez v7, :cond_3

    .line 68
    invoke-virtual {v2}, Lorg/schabi/newpipe/extractor/channel/ChannelInfo;->getTabs()Ljava/util/List;

    move-result-object v3

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v3

    move-object v7, v3

    check-cast v7, Lorg/schabi/newpipe/extractor/linkhandler/ListLinkHandler;

    .line 66
    if-eqz v7, :cond_2

    goto :goto_1

    .line 69
    :cond_2
    new-instance v3, Ljava/lang/IllegalStateException;

    const-string v4, "Canal sem aba de v\u00eddeos"

    invoke-direct {v3, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 70
    .local v7, "videos":Lorg/schabi/newpipe/extractor/linkhandler/ListLinkHandler;
    :cond_3
    :goto_1
    move-object v3, v1

    check-cast v3, Lorg/schabi/newpipe/extractor/StreamingService;

    invoke-static {v3, v7}, Lorg/schabi/newpipe/extractor/channel/tabs/ChannelTabInfo;->getInfo(Lorg/schabi/newpipe/extractor/StreamingService;Lorg/schabi/newpipe/extractor/linkhandler/ListLinkHandler;)Lorg/schabi/newpipe/extractor/channel/tabs/ChannelTabInfo;

    move-result-object v3

    const-string v4, "getInfo(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 71
    .local v3, "info":Lorg/schabi/newpipe/extractor/channel/tabs/ChannelTabInfo;
    invoke-virtual {v3}, Lorg/schabi/newpipe/extractor/channel/tabs/ChannelTabInfo;->getRelatedItems()Ljava/util/List;

    move-result-object v4

    if-nez v4, :cond_4

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4

    :cond_4
    check-cast v4, Ljava/lang/Iterable;

    .local v4, "$this$mapNotNull\\3":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 134
    .local v5, "$i$f$mapNotNull\\3\\71":I
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    check-cast v6, Ljava/util/Collection;

    .local v6, "destination\\4":Ljava/util/Collection;
    move-object v9, v4

    .local v9, "$this$mapNotNullTo\\4":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 142
    .local v10, "$i$f$mapNotNullTo\\4\\134":I
    move-object v11, v9

    .local v11, "$this$forEach\\5":Ljava/lang/Iterable;
    const/4 v12, 0x0

    .line 143
    .local v12, "$i$f$forEach\\5\\142":I
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_2
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_6

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    .local v14, "element\\5":Ljava/lang/Object;
    move-object v15, v14

    .local v15, "element\\6":Ljava/lang/Object;
    const/16 v16, 0x0

    .line 142
    .local v16, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1\\6\\143\\4":I
    move-object v8, v15

    check-cast v8, Lorg/schabi/newpipe/extractor/InfoItem;

    .local v8, "p0\\8":Lorg/schabi/newpipe/extractor/InfoItem;
    const/16 v17, 0x0

    .line 71
    .local v17, "$i$a$-mapNotNull-YouTubeSearch$artist$1\\8\\142\\0":I
    move-object/from16 v0, p0

    invoke-direct {v0, v8}, Lbr/com/thomas/assistente/YouTubeSearch;->mapItem(Lorg/schabi/newpipe/extractor/InfoItem;)Lbr/com/thomas/assistente/YouTubeSearch$Item;

    move-result-object v8

    .line 142
    .end local v8    # "p0\\8":Lorg/schabi/newpipe/extractor/InfoItem;
    .end local v17    # "$i$a$-mapNotNull-YouTubeSearch$artist$1\\8\\142\\0":I
    if-eqz v8, :cond_5

    .line 144
    .local v8, "it\\6":Ljava/lang/Object;
    const/16 v17, 0x0

    .line 142
    .local v17, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1\\7\\144\\6":I
    invoke-interface {v6, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 143
    .end local v8    # "it\\6":Ljava/lang/Object;
    .end local v15    # "element\\6":Ljava/lang/Object;
    .end local v16    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1\\6\\143\\4":I
    .end local v17    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1\\7\\144\\6":I
    :cond_5
    move-object/from16 v0, p1

    .end local v14    # "element\\5":Ljava/lang/Object;
    goto :goto_2

    .line 145
    :cond_6
    move-object/from16 v0, p0

    .line 146
    .end local v11    # "$this$forEach\\5":Ljava/lang/Iterable;
    .end local v12    # "$i$f$forEach\\5\\142":I
    nop

    .end local v6    # "destination\\4":Ljava/util/Collection;
    .end local v9    # "$this$mapNotNullTo\\4":Ljava/lang/Iterable;
    .end local v10    # "$i$f$mapNotNullTo\\4\\134":I
    check-cast v6, Ljava/util/List;

    .line 134
    nop

    .line 72
    .end local v4    # "$this$mapNotNull\\3":Ljava/lang/Iterable;
    .end local v5    # "$i$f$mapNotNull\\3\\71":I
    invoke-virtual {v3}, Lorg/schabi/newpipe/extractor/channel/tabs/ChannelTabInfo;->getNextPage()Lorg/schabi/newpipe/extractor/Page;

    move-result-object v4

    .line 71
    new-instance v5, Lbr/com/thomas/assistente/YouTubeSearch$PageResult;

    const/4 v8, 0x0

    invoke-direct {v5, v6, v4, v8, v7}, Lbr/com/thomas/assistente/YouTubeSearch$PageResult;-><init>(Ljava/util/List;Lorg/schabi/newpipe/extractor/Page;Lorg/schabi/newpipe/extractor/linkhandler/SearchQueryHandler;Lorg/schabi/newpipe/extractor/linkhandler/ListLinkHandler;)V

    return-object v5
.end method

.method public final first(Ljava/lang/String;Lbr/com/thomas/assistente/YouTubeSearch$Filter;)Lbr/com/thomas/assistente/YouTubeSearch$PageResult;
    .locals 19
    .param p1, "query"    # Ljava/lang/String;
    .param p2, "filter"    # Lbr/com/thomas/assistente/YouTubeSearch$Filter;

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    const-string v2, "query"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "filter"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 42
    sget-object v2, Lorg/schabi/newpipe/extractor/ServiceList;->YouTube:Lorg/schabi/newpipe/extractor/services/youtube/YoutubeService;

    .line 43
    .local v2, "service":Lorg/schabi/newpipe/extractor/services/youtube/YoutubeService;
    invoke-virtual {v2}, Lorg/schabi/newpipe/extractor/services/youtube/YoutubeService;->getSearchQHFactory()Lorg/schabi/newpipe/extractor/linkhandler/SearchQueryHandlerFactory;

    move-result-object v3

    invoke-virtual {v1}, Lbr/com/thomas/assistente/YouTubeSearch$Filter;->getValues()Ljava/util/List;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v3, v0, v4, v5}, Lorg/schabi/newpipe/extractor/linkhandler/SearchQueryHandlerFactory;->fromQuery(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)Lorg/schabi/newpipe/extractor/linkhandler/SearchQueryHandler;

    move-result-object v3

    .line 44
    .local v3, "handler":Lorg/schabi/newpipe/extractor/linkhandler/SearchQueryHandler;
    move-object v4, v2

    check-cast v4, Lorg/schabi/newpipe/extractor/StreamingService;

    invoke-static {v4, v3}, Lorg/schabi/newpipe/extractor/search/SearchInfo;->getInfo(Lorg/schabi/newpipe/extractor/StreamingService;Lorg/schabi/newpipe/extractor/linkhandler/SearchQueryHandler;)Lorg/schabi/newpipe/extractor/search/SearchInfo;

    move-result-object v4

    .line 45
    .local v4, "info":Lorg/schabi/newpipe/extractor/search/SearchInfo;
    move-object v6, v3

    .line 46
    .local v6, "selectedHandler":Lorg/schabi/newpipe/extractor/linkhandler/SearchQueryHandler;
    sget-object v7, Lbr/com/thomas/assistente/YouTubeSearch$Filter;->ARTISTS:Lbr/com/thomas/assistente/YouTubeSearch$Filter;

    if-ne v1, v7, :cond_8

    invoke-virtual {v4}, Lorg/schabi/newpipe/extractor/search/SearchInfo;->getRelatedItems()Ljava/util/List;

    move-result-object v7

    if-nez v7, :cond_0

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v7

    :cond_0
    check-cast v7, Ljava/lang/Iterable;

    .local v7, "$this$none\\1":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 113
    .local v8, "$i$f$none\\1\\46":I
    instance-of v9, v7, Ljava/util/Collection;

    const/4 v10, 0x0

    const/4 v11, 0x1

    if-eqz v9, :cond_1

    move-object v9, v7

    check-cast v9, Ljava/util/Collection;

    invoke-interface {v9}, Ljava/util/Collection;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_1

    move v7, v11

    goto :goto_0

    .line 114
    :cond_1
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_2
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_3

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .local v12, "element\\1":Ljava/lang/Object;
    move-object v13, v12

    check-cast v13, Lorg/schabi/newpipe/extractor/InfoItem;

    .local v13, "it\\2":Lorg/schabi/newpipe/extractor/InfoItem;
    const/4 v14, 0x0

    .line 46
    .local v14, "$i$a$-none-YouTubeSearch$first$1\\2\\114\\0":I
    instance-of v13, v13, Lorg/schabi/newpipe/extractor/channel/ChannelInfoItem;

    .line 114
    .end local v13    # "it\\2":Lorg/schabi/newpipe/extractor/InfoItem;
    .end local v14    # "$i$a$-none-YouTubeSearch$first$1\\2\\114\\0":I
    if-eqz v13, :cond_2

    move v7, v10

    goto :goto_0

    .line 115
    .end local v12    # "element\\1":Ljava/lang/Object;
    :cond_3
    move v7, v11

    .line 46
    .end local v7    # "$this$none\\1":Ljava/lang/Iterable;
    .end local v8    # "$i$f$none\\1\\46":I
    :goto_0
    if-eqz v7, :cond_8

    .line 47
    invoke-virtual {v2}, Lorg/schabi/newpipe/extractor/services/youtube/YoutubeService;->getSearchQHFactory()Lorg/schabi/newpipe/extractor/linkhandler/SearchQueryHandlerFactory;

    move-result-object v7

    .line 48
    const-string v8, "channels"

    invoke-static {v8}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v8

    .line 47
    invoke-virtual {v7, v0, v8, v5}, Lorg/schabi/newpipe/extractor/linkhandler/SearchQueryHandlerFactory;->fromQuery(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)Lorg/schabi/newpipe/extractor/linkhandler/SearchQueryHandler;

    move-result-object v5

    .line 50
    .local v5, "channelHandler":Lorg/schabi/newpipe/extractor/linkhandler/SearchQueryHandler;
    move-object v7, v2

    check-cast v7, Lorg/schabi/newpipe/extractor/StreamingService;

    invoke-static {v7, v5}, Lorg/schabi/newpipe/extractor/search/SearchInfo;->getInfo(Lorg/schabi/newpipe/extractor/StreamingService;Lorg/schabi/newpipe/extractor/linkhandler/SearchQueryHandler;)Lorg/schabi/newpipe/extractor/search/SearchInfo;

    move-result-object v7

    .line 51
    .local v7, "channelInfo":Lorg/schabi/newpipe/extractor/search/SearchInfo;
    invoke-virtual {v7}, Lorg/schabi/newpipe/extractor/search/SearchInfo;->getRelatedItems()Ljava/util/List;

    move-result-object v8

    if-nez v8, :cond_4

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v8

    :cond_4
    check-cast v8, Ljava/lang/Iterable;

    .local v8, "$this$any\\3":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 116
    .local v9, "$i$f$any\\3\\51":I
    instance-of v12, v8, Ljava/util/Collection;

    if-eqz v12, :cond_5

    move-object v12, v8

    check-cast v12, Ljava/util/Collection;

    invoke-interface {v12}, Ljava/util/Collection;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_5

    goto :goto_1

    .line 117
    :cond_5
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :cond_6
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_7

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    .local v13, "element\\3":Ljava/lang/Object;
    move-object v14, v13

    check-cast v14, Lorg/schabi/newpipe/extractor/InfoItem;

    .local v14, "it\\4":Lorg/schabi/newpipe/extractor/InfoItem;
    const/4 v15, 0x0

    .line 51
    .local v15, "$i$a$-any-YouTubeSearch$first$2\\4\\117\\0":I
    instance-of v14, v14, Lorg/schabi/newpipe/extractor/channel/ChannelInfoItem;

    .line 117
    .end local v14    # "it\\4":Lorg/schabi/newpipe/extractor/InfoItem;
    .end local v15    # "$i$a$-any-YouTubeSearch$first$2\\4\\117\\0":I
    if-eqz v14, :cond_6

    move v10, v11

    goto :goto_1

    .line 118
    .end local v13    # "element\\3":Ljava/lang/Object;
    :cond_7
    nop

    .line 51
    .end local v8    # "$this$any\\3":Ljava/lang/Iterable;
    .end local v9    # "$i$f$any\\3\\51":I
    :goto_1
    if-eqz v10, :cond_8

    .line 52
    move-object v4, v7

    .line 53
    move-object v6, v5

    move-object v8, v6

    goto :goto_2

    .line 56
    .end local v5    # "channelHandler":Lorg/schabi/newpipe/extractor/linkhandler/SearchQueryHandler;
    .end local v7    # "channelInfo":Lorg/schabi/newpipe/extractor/search/SearchInfo;
    :cond_8
    move-object v8, v6

    .end local v6    # "selectedHandler":Lorg/schabi/newpipe/extractor/linkhandler/SearchQueryHandler;
    .local v8, "selectedHandler":Lorg/schabi/newpipe/extractor/linkhandler/SearchQueryHandler;
    :goto_2
    invoke-virtual {v4}, Lorg/schabi/newpipe/extractor/search/SearchInfo;->getRelatedItems()Ljava/util/List;

    move-result-object v5

    if-nez v5, :cond_9

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v5

    :cond_9
    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$mapNotNull\\5":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 119
    .local v6, "$i$f$mapNotNull\\5\\56":I
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    check-cast v7, Ljava/util/Collection;

    .local v7, "destination\\6":Ljava/util/Collection;
    move-object v9, v5

    .local v9, "$this$mapNotNullTo\\6":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 127
    .local v10, "$i$f$mapNotNullTo\\6\\119":I
    move-object v11, v9

    .local v11, "$this$forEach\\7":Ljava/lang/Iterable;
    const/4 v12, 0x0

    .line 128
    .local v12, "$i$f$forEach\\7\\127":I
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_3
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_b

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    .local v14, "element\\7":Ljava/lang/Object;
    move-object v15, v14

    .local v15, "element\\8":Ljava/lang/Object;
    const/16 v16, 0x0

    .line 127
    .local v16, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1\\8\\128\\6":I
    move-object v0, v15

    check-cast v0, Lorg/schabi/newpipe/extractor/InfoItem;

    .local v0, "p0\\10":Lorg/schabi/newpipe/extractor/InfoItem;
    const/16 v17, 0x0

    .line 56
    .local v17, "$i$a$-mapNotNull-YouTubeSearch$first$3\\10\\127\\0":I
    move-object/from16 v18, v9

    move-object/from16 v9, p0

    .end local v9    # "$this$mapNotNullTo\\6":Ljava/lang/Iterable;
    .local v18, "$this$mapNotNullTo\\6":Ljava/lang/Iterable;
    invoke-direct {v9, v0}, Lbr/com/thomas/assistente/YouTubeSearch;->mapItem(Lorg/schabi/newpipe/extractor/InfoItem;)Lbr/com/thomas/assistente/YouTubeSearch$Item;

    move-result-object v0

    .line 127
    .end local v0    # "p0\\10":Lorg/schabi/newpipe/extractor/InfoItem;
    .end local v17    # "$i$a$-mapNotNull-YouTubeSearch$first$3\\10\\127\\0":I
    if-eqz v0, :cond_a

    .line 129
    .local v0, "it\\8":Ljava/lang/Object;
    const/16 v17, 0x0

    .line 127
    .local v17, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1\\9\\129\\8":I
    invoke-interface {v7, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 128
    .end local v0    # "it\\8":Ljava/lang/Object;
    .end local v15    # "element\\8":Ljava/lang/Object;
    .end local v16    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1\\8\\128\\6":I
    .end local v17    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1\\9\\129\\8":I
    :cond_a
    move-object/from16 v0, p1

    move-object/from16 v9, v18

    .end local v14    # "element\\7":Ljava/lang/Object;
    goto :goto_3

    .line 130
    .end local v18    # "$this$mapNotNullTo\\6":Ljava/lang/Iterable;
    .restart local v9    # "$this$mapNotNullTo\\6":Ljava/lang/Iterable;
    :cond_b
    move-object/from16 v18, v9

    .line 131
    .end local v9    # "$this$mapNotNullTo\\6":Ljava/lang/Iterable;
    .end local v11    # "$this$forEach\\7":Ljava/lang/Iterable;
    .end local v12    # "$i$f$forEach\\7\\127":I
    .restart local v18    # "$this$mapNotNullTo\\6":Ljava/lang/Iterable;
    nop

    .end local v7    # "destination\\6":Ljava/util/Collection;
    .end local v10    # "$i$f$mapNotNullTo\\6\\119":I
    .end local v18    # "$this$mapNotNullTo\\6":Ljava/lang/Iterable;
    move-object v0, v7

    check-cast v0, Ljava/util/List;

    .line 119
    nop

    .line 57
    .end local v5    # "$this$mapNotNull\\5":Ljava/lang/Iterable;
    .end local v6    # "$i$f$mapNotNull\\5\\56":I
    invoke-virtual {v4}, Lorg/schabi/newpipe/extractor/search/SearchInfo;->getNextPage()Lorg/schabi/newpipe/extractor/Page;

    move-result-object v7

    .line 56
    new-instance v5, Lbr/com/thomas/assistente/YouTubeSearch$PageResult;

    const/4 v9, 0x0

    const/16 v10, 0x8

    const/4 v11, 0x0

    move-object v6, v0

    invoke-direct/range {v5 .. v11}, Lbr/com/thomas/assistente/YouTubeSearch$PageResult;-><init>(Ljava/util/List;Lorg/schabi/newpipe/extractor/Page;Lorg/schabi/newpipe/extractor/linkhandler/SearchQueryHandler;Lorg/schabi/newpipe/extractor/linkhandler/ListLinkHandler;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v5
.end method

.method public final mapItems(Lorg/schabi/newpipe/extractor/ListExtractor$InfoItemsPage;)Ljava/util/List;
    .locals 13
    .param p1, "page"    # Lorg/schabi/newpipe/extractor/ListExtractor$InfoItemsPage;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/schabi/newpipe/extractor/ListExtractor$InfoItemsPage<",
            "Lorg/schabi/newpipe/extractor/InfoItem;",
            ">;)",
            "Ljava/util/List<",
            "Lbr/com/thomas/assistente/YouTubeSearch$Item;",
            ">;"
        }
    .end annotation

    const-string v0, "page"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 79
    invoke-virtual {p1}, Lorg/schabi/newpipe/extractor/ListExtractor$InfoItemsPage;->getItems()Ljava/util/List;

    move-result-object v0

    const-string v1, "getItems(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$mapNotNull\\1":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 147
    .local v1, "$i$f$mapNotNull\\1\\79":I
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .local v2, "destination\\2":Ljava/util/Collection;
    move-object v3, v0

    .local v3, "$this$mapNotNullTo\\2":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 155
    .local v4, "$i$f$mapNotNullTo\\2\\147":I
    move-object v5, v3

    .local v5, "$this$forEach\\3":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 156
    .local v6, "$i$f$forEach\\3\\155":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_1

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .local v8, "element\\3":Ljava/lang/Object;
    move-object v9, v8

    .local v9, "element\\4":Ljava/lang/Object;
    const/4 v10, 0x0

    .line 155
    .local v10, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1\\4\\156\\2":I
    move-object v11, v9

    check-cast v11, Lorg/schabi/newpipe/extractor/InfoItem;

    .local v11, "p0\\6":Lorg/schabi/newpipe/extractor/InfoItem;
    const/4 v12, 0x0

    .line 79
    .local v12, "$i$a$-mapNotNull-YouTubeSearch$mapItems$1\\6\\155\\0":I
    invoke-direct {p0, v11}, Lbr/com/thomas/assistente/YouTubeSearch;->mapItem(Lorg/schabi/newpipe/extractor/InfoItem;)Lbr/com/thomas/assistente/YouTubeSearch$Item;

    move-result-object v11

    .line 155
    .end local v11    # "p0\\6":Lorg/schabi/newpipe/extractor/InfoItem;
    .end local v12    # "$i$a$-mapNotNull-YouTubeSearch$mapItems$1\\6\\155\\0":I
    if-eqz v11, :cond_0

    .line 157
    .local v11, "it\\4":Ljava/lang/Object;
    const/4 v12, 0x0

    .line 155
    .local v12, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1\\5\\157\\4":I
    invoke-interface {v2, v11}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 156
    .end local v9    # "element\\4":Ljava/lang/Object;
    .end local v10    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1\\4\\156\\2":I
    .end local v11    # "it\\4":Ljava/lang/Object;
    .end local v12    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1\\5\\157\\4":I
    :cond_0
    nop

    .end local v8    # "element\\3":Ljava/lang/Object;
    goto :goto_0

    .line 158
    :cond_1
    nop

    .line 159
    .end local v5    # "$this$forEach\\3":Ljava/lang/Iterable;
    .end local v6    # "$i$f$forEach\\3\\155":I
    nop

    .end local v2    # "destination\\2":Ljava/util/Collection;
    .end local v3    # "$this$mapNotNullTo\\2":Ljava/lang/Iterable;
    .end local v4    # "$i$f$mapNotNullTo\\2\\147":I
    check-cast v2, Ljava/util/List;

    .line 147
    nop

    .line 79
    .end local v0    # "$this$mapNotNull\\1":Ljava/lang/Iterable;
    .end local v1    # "$i$f$mapNotNull\\1\\79":I
    return-object v2
.end method

.method public final more(Lorg/schabi/newpipe/extractor/linkhandler/ListLinkHandler;Lorg/schabi/newpipe/extractor/Page;)Lorg/schabi/newpipe/extractor/ListExtractor$InfoItemsPage;
    .locals 2
    .param p1, "tab"    # Lorg/schabi/newpipe/extractor/linkhandler/ListLinkHandler;
    .param p2, "page"    # Lorg/schabi/newpipe/extractor/Page;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/schabi/newpipe/extractor/linkhandler/ListLinkHandler;",
            "Lorg/schabi/newpipe/extractor/Page;",
            ")",
            "Lorg/schabi/newpipe/extractor/ListExtractor$InfoItemsPage<",
            "Lorg/schabi/newpipe/extractor/InfoItem;",
            ">;"
        }
    .end annotation

    const-string v0, "tab"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "page"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 76
    sget-object v0, Lorg/schabi/newpipe/extractor/ServiceList;->YouTube:Lorg/schabi/newpipe/extractor/services/youtube/YoutubeService;

    check-cast v0, Lorg/schabi/newpipe/extractor/StreamingService;

    invoke-static {v0, p1, p2}, Lorg/schabi/newpipe/extractor/channel/tabs/ChannelTabInfo;->getMoreItems(Lorg/schabi/newpipe/extractor/StreamingService;Lorg/schabi/newpipe/extractor/linkhandler/ListLinkHandler;Lorg/schabi/newpipe/extractor/Page;)Lorg/schabi/newpipe/extractor/ListExtractor$InfoItemsPage;

    move-result-object v0

    const-string v1, "getMoreItems(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method

.method public final more(Lorg/schabi/newpipe/extractor/linkhandler/SearchQueryHandler;Lorg/schabi/newpipe/extractor/Page;)Lorg/schabi/newpipe/extractor/ListExtractor$InfoItemsPage;
    .locals 2
    .param p1, "query"    # Lorg/schabi/newpipe/extractor/linkhandler/SearchQueryHandler;
    .param p2, "page"    # Lorg/schabi/newpipe/extractor/Page;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/schabi/newpipe/extractor/linkhandler/SearchQueryHandler;",
            "Lorg/schabi/newpipe/extractor/Page;",
            ")",
            "Lorg/schabi/newpipe/extractor/ListExtractor$InfoItemsPage<",
            "Lorg/schabi/newpipe/extractor/InfoItem;",
            ">;"
        }
    .end annotation

    const-string v0, "query"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "page"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 61
    sget-object v0, Lorg/schabi/newpipe/extractor/ServiceList;->YouTube:Lorg/schabi/newpipe/extractor/services/youtube/YoutubeService;

    check-cast v0, Lorg/schabi/newpipe/extractor/StreamingService;

    invoke-static {v0, p1, p2}, Lorg/schabi/newpipe/extractor/search/SearchInfo;->getMoreItems(Lorg/schabi/newpipe/extractor/StreamingService;Lorg/schabi/newpipe/extractor/linkhandler/SearchQueryHandler;Lorg/schabi/newpipe/extractor/Page;)Lorg/schabi/newpipe/extractor/ListExtractor$InfoItemsPage;

    move-result-object v0

    const-string v1, "getMoreItems(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method
