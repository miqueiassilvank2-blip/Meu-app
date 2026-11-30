.class public final synthetic Lorg/schabi/newpipe/extractor/services/youtube/extractors/YoutubeSubscriptionExtractor$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lorg/schabi/newpipe/extractor/services/youtube/extractors/YoutubeSubscriptionExtractor;


# direct methods
.method public synthetic constructor <init>(Lorg/schabi/newpipe/extractor/services/youtube/extractors/YoutubeSubscriptionExtractor;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/schabi/newpipe/extractor/services/youtube/extractors/YoutubeSubscriptionExtractor$$ExternalSyntheticLambda2;->f$0:Lorg/schabi/newpipe/extractor/services/youtube/extractors/YoutubeSubscriptionExtractor;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/schabi/newpipe/extractor/services/youtube/extractors/YoutubeSubscriptionExtractor$$ExternalSyntheticLambda2;->f$0:Lorg/schabi/newpipe/extractor/services/youtube/extractors/YoutubeSubscriptionExtractor;

    check-cast p1, [Ljava/lang/String;

    invoke-virtual {v0, p1}, Lorg/schabi/newpipe/extractor/services/youtube/extractors/YoutubeSubscriptionExtractor;->lambda$fromCsvInputStream$2$org-schabi-newpipe-extractor-services-youtube-extractors-YoutubeSubscriptionExtractor([Ljava/lang/String;)Lorg/schabi/newpipe/extractor/subscription/SubscriptionItem;

    move-result-object p1

    return-object p1
.end method
