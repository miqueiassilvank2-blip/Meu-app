.class public Lorg/schabi/newpipe/extractor/localization/TimeAgoParser;
.super Ljava/lang/Object;
.source "TimeAgoParser.java"


# instance fields
.field private final now:Ljava/time/LocalDateTime;

.field private final patternsHolder:Lorg/schabi/newpipe/extractor/timeago/PatternsHolder;


# direct methods
.method public constructor <init>(Lorg/schabi/newpipe/extractor/timeago/PatternsHolder;Ljava/time/LocalDateTime;)V
    .locals 0
    .param p1, "patternsHolder"    # Lorg/schabi/newpipe/extractor/timeago/PatternsHolder;
    .param p2, "now"    # Ljava/time/LocalDateTime;

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-object p1, p0, Lorg/schabi/newpipe/extractor/localization/TimeAgoParser;->patternsHolder:Lorg/schabi/newpipe/extractor/timeago/PatternsHolder;

    .line 32
    iput-object p2, p0, Lorg/schabi/newpipe/extractor/localization/TimeAgoParser;->now:Ljava/time/LocalDateTime;

    .line 33
    return-void
.end method

.method private getResultFor(ILjava/time/temporal/ChronoUnit;)Lorg/schabi/newpipe/extractor/localization/DateWrapper;
    .locals 4
    .param p1, "timeAgoAmount"    # I
    .param p2, "chronoUnit"    # Ljava/time/temporal/ChronoUnit;

    .line 107
    sget-object v0, Ljava/time/temporal/ChronoUnit;->YEARS:Ljava/time/temporal/ChronoUnit;

    if-ne p2, v0, :cond_0

    .line 109
    iget-object v0, p0, Lorg/schabi/newpipe/extractor/localization/TimeAgoParser;->now:Ljava/time/LocalDateTime;

    int-to-long v1, p1

    invoke-virtual {v0, v1, v2}, Ljava/time/LocalDateTime;->minusYears(J)Ljava/time/LocalDateTime;

    move-result-object v0

    const-wide/16 v1, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/time/LocalDateTime;->minusDays(J)Ljava/time/LocalDateTime;

    move-result-object v0

    goto :goto_0

    .line 110
    :cond_0
    iget-object v0, p0, Lorg/schabi/newpipe/extractor/localization/TimeAgoParser;->now:Ljava/time/LocalDateTime;

    int-to-long v1, p1

    invoke-virtual {v0, v1, v2, p2}, Ljava/time/LocalDateTime;->minus(JLjava/time/temporal/TemporalUnit;)Ljava/time/LocalDateTime;

    move-result-object v0

    :goto_0
    nop

    .line 111
    .local v0, "localDateTime":Ljava/time/LocalDateTime;
    invoke-virtual {p2}, Ljava/time/temporal/ChronoUnit;->isDateBased()Z

    move-result v1

    .line 113
    .local v1, "isApproximate":Z
    if-eqz v1, :cond_1

    sget-object v2, Ljava/time/temporal/ChronoUnit;->DAYS:Ljava/time/temporal/ChronoUnit;

    invoke-virtual {v0, v2}, Ljava/time/LocalDateTime;->truncatedTo(Ljava/time/temporal/TemporalUnit;)Ljava/time/LocalDateTime;

    move-result-object v2

    goto :goto_1

    :cond_1
    move-object v2, v0

    .line 114
    .local v2, "resolvedDateTime":Ljava/time/LocalDateTime;
    :goto_1
    new-instance v3, Lorg/schabi/newpipe/extractor/localization/DateWrapper;

    invoke-direct {v3, v2, v1}, Lorg/schabi/newpipe/extractor/localization/DateWrapper;-><init>(Ljava/time/LocalDateTime;Z)V

    return-object v3
.end method

.method static synthetic lambda$parseChronoUnit$2(Ljava/lang/String;)Lorg/schabi/newpipe/extractor/exceptions/ParsingException;
    .locals 3
    .param p0, "textualDate"    # Ljava/lang/String;

    .line 78
    new-instance v0, Lorg/schabi/newpipe/extractor/exceptions/ParsingException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unable to parse the date: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/schabi/newpipe/extractor/exceptions/ParsingException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private parseChronoUnit(Ljava/lang/String;)Ljava/time/temporal/ChronoUnit;
    .locals 2
    .param p1, "textualDate"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/schabi/newpipe/extractor/exceptions/ParsingException;
        }
    .end annotation

    .line 72
    iget-object v0, p0, Lorg/schabi/newpipe/extractor/localization/TimeAgoParser;->patternsHolder:Lorg/schabi/newpipe/extractor/timeago/PatternsHolder;

    invoke-virtual {v0}, Lorg/schabi/newpipe/extractor/timeago/PatternsHolder;->asMap()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lorg/schabi/newpipe/extractor/localization/TimeAgoParser$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lorg/schabi/newpipe/extractor/localization/TimeAgoParser$$ExternalSyntheticLambda1;-><init>(Lorg/schabi/newpipe/extractor/localization/TimeAgoParser;Ljava/lang/String;)V

    .line 73
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lorg/schabi/newpipe/extractor/localization/TimeAgoParser$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Lorg/schabi/newpipe/extractor/localization/TimeAgoParser$$ExternalSyntheticLambda2;-><init>()V

    .line 75
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 76
    invoke-interface {v0}, Ljava/util/stream/Stream;->findFirst()Ljava/util/Optional;

    move-result-object v0

    new-instance v1, Lorg/schabi/newpipe/extractor/localization/TimeAgoParser$$ExternalSyntheticLambda3;

    invoke-direct {v1, p1}, Lorg/schabi/newpipe/extractor/localization/TimeAgoParser$$ExternalSyntheticLambda3;-><init>(Ljava/lang/String;)V

    .line 77
    invoke-virtual {v0, v1}, Ljava/util/Optional;->orElseThrow(Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/time/temporal/ChronoUnit;

    .line 72
    return-object v0
.end method

.method private parseTimeAgoAmount(Ljava/lang/String;)I
    .locals 2
    .param p1, "textualDate"    # Ljava/lang/String;

    .line 63
    :try_start_0
    const-string v0, "\\D+"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 64
    :catch_0
    move-exception v0

    .line 67
    .local v0, "ignored":Ljava/lang/NumberFormatException;
    const/4 v1, 0x1

    return v1
.end method

.method private textualDateMatches(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 5
    .param p1, "textualDate"    # Ljava/lang/String;
    .param p2, "agoPhrase"    # Ljava/lang/String;

    .line 82
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 83
    const/4 v0, 0x1

    return v0

    .line 86
    :cond_0
    iget-object v0, p0, Lorg/schabi/newpipe/extractor/localization/TimeAgoParser;->patternsHolder:Lorg/schabi/newpipe/extractor/timeago/PatternsHolder;

    invoke-virtual {v0}, Lorg/schabi/newpipe/extractor/timeago/PatternsHolder;->wordSeparator()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 87
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    return v0

    .line 90
    :cond_1
    invoke-virtual {p2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/regex/Pattern;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 91
    .local v0, "escapedPhrase":Ljava/lang/String;
    iget-object v1, p0, Lorg/schabi/newpipe/extractor/localization/TimeAgoParser;->patternsHolder:Lorg/schabi/newpipe/extractor/timeago/PatternsHolder;

    invoke-virtual {v1}, Lorg/schabi/newpipe/extractor/timeago/PatternsHolder;->wordSeparator()Ljava/lang/String;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 95
    const-string v1, "[ \\t\\xA0\\u1680\\u180e\\u2000-\\u200a\\u202f\\u205f\\u3000\\d]"

    goto :goto_0

    .line 96
    :cond_2
    iget-object v1, p0, Lorg/schabi/newpipe/extractor/localization/TimeAgoParser;->patternsHolder:Lorg/schabi/newpipe/extractor/timeago/PatternsHolder;

    invoke-virtual {v1}, Lorg/schabi/newpipe/extractor/timeago/PatternsHolder;->wordSeparator()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/regex/Pattern;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_0
    nop

    .line 100
    .local v1, "escapedSeparator":Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "(^|"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "($|"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 103
    .local v2, "pattern":Ljava/lang/String;
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lorg/schabi/newpipe/extractor/utils/Parser;->isMatch(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    return v3
.end method


# virtual methods
.method synthetic lambda$parseChronoUnit$0$org-schabi-newpipe-extractor-localization-TimeAgoParser(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1
    .param p1, "textualDate"    # Ljava/lang/String;
    .param p2, "agoPhrase"    # Ljava/lang/String;

    .line 74
    invoke-direct {p0, p1, p2}, Lorg/schabi/newpipe/extractor/localization/TimeAgoParser;->textualDateMatches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method synthetic lambda$parseChronoUnit$1$org-schabi-newpipe-extractor-localization-TimeAgoParser(Ljava/lang/String;Ljava/util/Map$Entry;)Z
    .locals 2
    .param p1, "textualDate"    # Ljava/lang/String;
    .param p2, "e"    # Ljava/util/Map$Entry;

    .line 73
    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lorg/schabi/newpipe/extractor/localization/TimeAgoParser$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lorg/schabi/newpipe/extractor/localization/TimeAgoParser$$ExternalSyntheticLambda0;-><init>(Lorg/schabi/newpipe/extractor/localization/TimeAgoParser;Ljava/lang/String;)V

    .line 74
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result v0

    .line 73
    return v0
.end method

.method public parse(Ljava/lang/String;)Lorg/schabi/newpipe/extractor/localization/DateWrapper;
    .locals 8
    .param p1, "textualDate"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/schabi/newpipe/extractor/exceptions/ParsingException;
        }
    .end annotation

    .line 46
    iget-object v0, p0, Lorg/schabi/newpipe/extractor/localization/TimeAgoParser;->patternsHolder:Lorg/schabi/newpipe/extractor/timeago/PatternsHolder;

    invoke-virtual {v0}, Lorg/schabi/newpipe/extractor/timeago/PatternsHolder;->specialCases()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 47
    .local v1, "caseUnitEntry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/time/temporal/ChronoUnit;Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;>;"
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/time/temporal/ChronoUnit;

    .line 48
    .local v2, "chronoUnit":Ljava/time/temporal/ChronoUnit;
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 49
    .local v4, "caseMapToAmountEntry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Integer;>;"
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 50
    .local v5, "caseText":Ljava/lang/String;
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    .line 52
    .local v6, "caseAmount":I
    invoke-direct {p0, p1, v5}, Lorg/schabi/newpipe/extractor/localization/TimeAgoParser;->textualDateMatches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_0

    .line 53
    invoke-direct {p0, v6, v2}, Lorg/schabi/newpipe/extractor/localization/TimeAgoParser;->getResultFor(ILjava/time/temporal/ChronoUnit;)Lorg/schabi/newpipe/extractor/localization/DateWrapper;

    move-result-object v0

    return-object v0

    .line 55
    .end local v4    # "caseMapToAmountEntry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Integer;>;"
    .end local v5    # "caseText":Ljava/lang/String;
    .end local v6    # "caseAmount":I
    :cond_0
    goto :goto_1

    .line 56
    .end local v1    # "caseUnitEntry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/time/temporal/ChronoUnit;Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;>;"
    .end local v2    # "chronoUnit":Ljava/time/temporal/ChronoUnit;
    :cond_1
    goto :goto_0

    .line 58
    :cond_2
    invoke-direct {p0, p1}, Lorg/schabi/newpipe/extractor/localization/TimeAgoParser;->parseTimeAgoAmount(Ljava/lang/String;)I

    move-result v0

    invoke-direct {p0, p1}, Lorg/schabi/newpipe/extractor/localization/TimeAgoParser;->parseChronoUnit(Ljava/lang/String;)Ljava/time/temporal/ChronoUnit;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lorg/schabi/newpipe/extractor/localization/TimeAgoParser;->getResultFor(ILjava/time/temporal/ChronoUnit;)Lorg/schabi/newpipe/extractor/localization/DateWrapper;

    move-result-object v0

    return-object v0
.end method
