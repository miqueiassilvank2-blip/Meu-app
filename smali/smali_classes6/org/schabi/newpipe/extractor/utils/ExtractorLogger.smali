.class public final Lorg/schabi/newpipe/extractor/utils/ExtractorLogger;
.super Ljava/lang/Object;
.source "ExtractorLogger.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$ConsoleLogger;,
        Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$EmptyLogger;,
        Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;
    }
.end annotation


# static fields
.field private static final EMPTY_LOGGER:Lorg/schabi/newpipe/extractor/utils/Logger;

.field private static volatile logger:Lorg/schabi/newpipe/extractor/utils/Logger;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 15
    new-instance v0, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$EmptyLogger;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$EmptyLogger;-><init>(Lorg/schabi/newpipe/extractor/utils/ExtractorLogger-IA;)V

    sput-object v0, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger;->EMPTY_LOGGER:Lorg/schabi/newpipe/extractor/utils/Logger;

    .line 16
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger;->EMPTY_LOGGER:Lorg/schabi/newpipe/extractor/utils/Logger;

    sput-object v0, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger;->logger:Lorg/schabi/newpipe/extractor/utils/Logger;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static d(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p0, "tag"    # Ljava/lang/String;
    .param p1, "msg"    # Ljava/lang/String;

    .line 81
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;->DEBUG:Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;

    const/4 v1, 0x0

    invoke-static {v0, p0, p1, v1}, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger;->log(Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 82
    return-void
.end method

.method public static d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 1
    .param p0, "tag"    # Ljava/lang/String;
    .param p1, "msg"    # Ljava/lang/String;
    .param p2, "t"    # Ljava/lang/Throwable;

    .line 85
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;->DEBUG:Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;

    invoke-static {v0, p0, p1, p2}, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger;->log(Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 86
    return-void
.end method

.method public static varargs d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 2
    .param p0, "tag"    # Ljava/lang/String;
    .param p1, "template"    # Ljava/lang/String;
    .param p2, "args"    # [Ljava/lang/Object;

    .line 89
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;->DEBUG:Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;

    const/4 v1, 0x0

    invoke-static {v0, p0, v1, p1, p2}, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger;->logFormat(Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 90
    return-void
.end method

.method public static varargs d(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 1
    .param p0, "tag"    # Ljava/lang/String;
    .param p1, "t"    # Ljava/lang/Throwable;
    .param p2, "template"    # Ljava/lang/String;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 96
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;->DEBUG:Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;

    invoke-static {v0, p0, p1, p2, p3}, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger;->logFormat(Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 97
    return-void
.end method

.method public static e(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p0, "tag"    # Ljava/lang/String;
    .param p1, "msg"    # Ljava/lang/String;

    .line 121
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;->ERROR:Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;

    const/4 v1, 0x0

    invoke-static {v0, p0, p1, v1}, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger;->log(Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 122
    return-void
.end method

.method public static e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 1
    .param p0, "tag"    # Ljava/lang/String;
    .param p1, "msg"    # Ljava/lang/String;
    .param p2, "t"    # Ljava/lang/Throwable;

    .line 125
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;->ERROR:Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;

    invoke-static {v0, p0, p1, p2}, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger;->log(Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 126
    return-void
.end method

.method public static varargs e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 2
    .param p0, "tag"    # Ljava/lang/String;
    .param p1, "template"    # Ljava/lang/String;
    .param p2, "args"    # [Ljava/lang/Object;

    .line 129
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;->ERROR:Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;

    const/4 v1, 0x0

    invoke-static {v0, p0, v1, p1, p2}, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger;->logFormat(Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 130
    return-void
.end method

.method public static varargs e(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 1
    .param p0, "tag"    # Ljava/lang/String;
    .param p1, "t"    # Ljava/lang/Throwable;
    .param p2, "template"    # Ljava/lang/String;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 136
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;->ERROR:Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;

    invoke-static {v0, p0, p1, p2, p3}, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger;->logFormat(Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 137
    return-void
.end method

.method private static varargs format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .locals 8
    .param p0, "template"    # Ljava/lang/String;
    .param p1, "args"    # [Ljava/lang/Object;

    .line 150
    if-eqz p0, :cond_7

    if-eqz p1, :cond_7

    array-length v0, p1

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 153
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    array-length v2, p1

    mul-int/lit8 v2, v2, 0x10

    const/16 v3, 0x20

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    add-int/2addr v1, v2

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 154
    .local v0, "result":Ljava/lang/StringBuilder;
    const/4 v1, 0x0

    .line 155
    .local v1, "cursorIndex":I
    const/4 v2, 0x0

    .line 156
    .local v2, "argIndex":I
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    .line 157
    .local v3, "n":I
    :goto_0
    if-ge v1, v3, :cond_6

    .line 158
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v4

    .line 162
    .local v4, "ch":C
    const/16 v5, 0x7b

    if-ne v4, v5, :cond_1

    add-int/lit8 v6, v1, 0x1

    if-ge v6, v3, :cond_1

    add-int/lit8 v6, v1, 0x1

    invoke-virtual {p0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-ne v6, v5, :cond_1

    .line 163
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 164
    add-int/lit8 v1, v1, 0x2

    .line 165
    goto :goto_0

    .line 169
    :cond_1
    const/16 v6, 0x7d

    if-ne v4, v6, :cond_2

    add-int/lit8 v7, v1, 0x1

    if-ge v7, v3, :cond_2

    add-int/lit8 v7, v1, 0x1

    invoke-virtual {p0, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    if-ne v7, v6, :cond_2

    .line 170
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 171
    add-int/lit8 v1, v1, 0x2

    .line 172
    goto :goto_0

    .line 176
    :cond_2
    if-ne v4, v5, :cond_5

    .line 178
    add-int/lit8 v5, v1, 0x1

    invoke-virtual {p0, v6, v5}, Ljava/lang/String;->indexOf(II)I

    move-result v5

    .line 179
    .local v5, "closeBraceIndex":I
    if-gez v5, :cond_3

    .line 182
    invoke-virtual {v0, p0, v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 183
    goto :goto_2

    .line 187
    :cond_3
    array-length v6, p1

    if-ge v2, v6, :cond_4

    .line 189
    add-int/lit8 v6, v2, 0x1

    .end local v2    # "argIndex":I
    .local v6, "argIndex":I
    aget-object v2, p1, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move v2, v6

    goto :goto_1

    .line 192
    .end local v6    # "argIndex":I
    .restart local v2    # "argIndex":I
    :cond_4
    add-int/lit8 v6, v5, 0x1

    invoke-virtual {v0, p0, v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 194
    :goto_1
    add-int/lit8 v1, v5, 0x1

    .line 195
    goto :goto_0

    .line 198
    .end local v5    # "closeBraceIndex":I
    :cond_5
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 199
    nop

    .end local v4    # "ch":C
    add-int/lit8 v1, v1, 0x1

    .line 200
    goto :goto_0

    .line 201
    :cond_6
    :goto_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    return-object v4

    .line 151
    .end local v0    # "result":Ljava/lang/StringBuilder;
    .end local v1    # "cursorIndex":I
    .end local v2    # "argIndex":I
    .end local v3    # "n":I
    :cond_7
    :goto_3
    return-object p0
.end method

.method private static log(Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 2
    .param p0, "level"    # Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;
    .param p1, "tag"    # Ljava/lang/String;
    .param p2, "message"    # Ljava/lang/String;
    .param p3, "t"    # Ljava/lang/Throwable;

    .line 40
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger;->logger:Lorg/schabi/newpipe/extractor/utils/Logger;

    sget-object v1, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger;->EMPTY_LOGGER:Lorg/schabi/newpipe/extractor/utils/Logger;

    if-ne v0, v1, :cond_0

    return-void

    .line 41
    :cond_0
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$1;->$SwitchMap$org$schabi$newpipe$extractor$utils$ExtractorLogger$Level:[I

    invoke-virtual {p0}, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 57
    :pswitch_0
    if-nez p3, :cond_1

    .line 58
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger;->logger:Lorg/schabi/newpipe/extractor/utils/Logger;

    invoke-interface {v0, p1, p2}, Lorg/schabi/newpipe/extractor/utils/Logger;->error(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 60
    :cond_1
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger;->logger:Lorg/schabi/newpipe/extractor/utils/Logger;

    invoke-interface {v0, p1, p2, p3}, Lorg/schabi/newpipe/extractor/utils/Logger;->error(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0

    .line 50
    :pswitch_1
    if-nez p3, :cond_2

    .line 51
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger;->logger:Lorg/schabi/newpipe/extractor/utils/Logger;

    invoke-interface {v0, p1, p2}, Lorg/schabi/newpipe/extractor/utils/Logger;->warn(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 53
    :cond_2
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger;->logger:Lorg/schabi/newpipe/extractor/utils/Logger;

    invoke-interface {v0, p1, p2, p3}, Lorg/schabi/newpipe/extractor/utils/Logger;->warn(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 55
    goto :goto_0

    .line 43
    :pswitch_2
    if-nez p3, :cond_3

    .line 44
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger;->logger:Lorg/schabi/newpipe/extractor/utils/Logger;

    invoke-interface {v0, p1, p2}, Lorg/schabi/newpipe/extractor/utils/Logger;->debug(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 46
    :cond_3
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger;->logger:Lorg/schabi/newpipe/extractor/utils/Logger;

    invoke-interface {v0, p1, p2, p3}, Lorg/schabi/newpipe/extractor/utils/Logger;->debug(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 48
    nop

    .line 64
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static varargs logFormat(Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 2
    .param p0, "level"    # Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;
    .param p1, "tag"    # Ljava/lang/String;
    .param p2, "t"    # Ljava/lang/Throwable;
    .param p3, "template"    # Ljava/lang/String;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 75
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger;->logger:Lorg/schabi/newpipe/extractor/utils/Logger;

    sget-object v1, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger;->EMPTY_LOGGER:Lorg/schabi/newpipe/extractor/utils/Logger;

    if-ne v0, v1, :cond_0

    return-void

    .line 76
    :cond_0
    invoke-static {p3, p4}, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, p1, v0, p2}, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger;->log(Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 77
    return-void
.end method

.method public static setLogger(Lorg/schabi/newpipe/extractor/utils/Logger;)V
    .locals 1
    .param p0, "customLogger"    # Lorg/schabi/newpipe/extractor/utils/Logger;

    .line 30
    if-eqz p0, :cond_0

    move-object v0, p0

    goto :goto_0

    :cond_0
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger;->EMPTY_LOGGER:Lorg/schabi/newpipe/extractor/utils/Logger;

    :goto_0
    sput-object v0, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger;->logger:Lorg/schabi/newpipe/extractor/utils/Logger;

    .line 31
    return-void
.end method

.method public static w(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p0, "tag"    # Ljava/lang/String;
    .param p1, "msg"    # Ljava/lang/String;

    .line 101
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;->WARN:Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;

    const/4 v1, 0x0

    invoke-static {v0, p0, p1, v1}, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger;->log(Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 102
    return-void
.end method

.method public static w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 1
    .param p0, "tag"    # Ljava/lang/String;
    .param p1, "msg"    # Ljava/lang/String;
    .param p2, "t"    # Ljava/lang/Throwable;

    .line 105
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;->WARN:Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;

    invoke-static {v0, p0, p1, p2}, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger;->log(Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 106
    return-void
.end method

.method public static varargs w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 2
    .param p0, "tag"    # Ljava/lang/String;
    .param p1, "template"    # Ljava/lang/String;
    .param p2, "args"    # [Ljava/lang/Object;

    .line 109
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;->WARN:Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;

    const/4 v1, 0x0

    invoke-static {v0, p0, v1, p1, p2}, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger;->logFormat(Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 110
    return-void
.end method

.method public static varargs w(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 1
    .param p0, "tag"    # Ljava/lang/String;
    .param p1, "t"    # Ljava/lang/Throwable;
    .param p2, "template"    # Ljava/lang/String;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 116
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;->WARN:Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;

    invoke-static {v0, p0, p1, p2, p3}, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger;->logFormat(Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 117
    return-void
.end method
