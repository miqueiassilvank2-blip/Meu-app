.class Lorg/mozilla/javascript/TokenStream;
.super Ljava/lang/Object;
.source "TokenStream.java"

# interfaces
.implements Lorg/mozilla/javascript/Parser$CurrentPositionReporter;


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field private static final BYTE_ORDER_MARK:C = '\ufeff'

.field private static final EOF_CHAR:I = -0x1

.field private static final NUMERIC_SEPARATOR:C = '_'

.field private static final REPORT_NUMBER_FORMAT_ERROR:I = -0x2


# instance fields
.field private final allStrings:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private bigInt:Ljava/math/BigInteger;

.field private commentCursor:I

.field private commentPrefix:Ljava/lang/String;

.field commentType:Lorg/mozilla/javascript/Token$CommentType;

.field cursor:I

.field private dirtyLine:Z

.field private hitEOF:Z

.field private isBinary:Z

.field private isHex:Z

.field private isOctal:Z

.field private isOldOctal:Z

.field private lastLineEnd:I

.field private lineEndChar:I

.field private lineStart:I

.field lineno:I

.field private number:D

.field private parser:Lorg/mozilla/javascript/Parser;

.field private quoteChar:I

.field private rawString:Ljava/lang/StringBuilder;

.field regExpFlags:Ljava/lang/String;

.field private sourceBuffer:[C

.field sourceCursor:I

.field private sourceEnd:I

.field private sourceReader:Ljava/io/Reader;

.field private sourceString:Ljava/lang/String;

.field private string:Ljava/lang/String;

.field private stringBuffer:[C

.field private stringBufferTop:I

.field tokenBeg:I

.field tokenEnd:I

.field private tokenStartLastLineEnd:I

.field private tokenStartLineno:I

.field private final ungetBuffer:[I

.field private ungetCursor:I

.field private xmlIsAttribute:Z

.field private xmlIsTagContent:Z

.field private xmlOpenTagsCount:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 23
    return-void
.end method

.method constructor <init>(Lorg/mozilla/javascript/Parser;Ljava/io/Reader;Ljava/lang/String;I)V
    .locals 3
    .param p1, "parser"    # Lorg/mozilla/javascript/Parser;
    .param p2, "sourceReader"    # Ljava/io/Reader;
    .param p3, "sourceString"    # Ljava/lang/String;
    .param p4, "lineno"    # I

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1577
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lorg/mozilla/javascript/TokenStream;->rawString:Ljava/lang/StringBuilder;

    .line 2474
    const-string v0, ""

    iput-object v0, p0, Lorg/mozilla/javascript/TokenStream;->string:Ljava/lang/String;

    .line 2485
    const/16 v1, 0x80

    new-array v1, v1, [C

    iput-object v1, p0, Lorg/mozilla/javascript/TokenStream;->stringBuffer:[C

    .line 2487
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lorg/mozilla/javascript/TokenStream;->allStrings:Ljava/util/HashMap;

    .line 2490
    const/4 v1, 0x3

    new-array v1, v1, [I

    iput-object v1, p0, Lorg/mozilla/javascript/TokenStream;->ungetBuffer:[I

    .line 2493
    const/4 v1, 0x0

    iput-boolean v1, p0, Lorg/mozilla/javascript/TokenStream;->hitEOF:Z

    .line 2495
    iput v1, p0, Lorg/mozilla/javascript/TokenStream;->lineStart:I

    .line 2496
    const/4 v2, -0x1

    iput v2, p0, Lorg/mozilla/javascript/TokenStream;->lineEndChar:I

    .line 2531
    iput-object v0, p0, Lorg/mozilla/javascript/TokenStream;->commentPrefix:Ljava/lang/String;

    .line 2532
    iput v2, p0, Lorg/mozilla/javascript/TokenStream;->commentCursor:I

    .line 41
    iput-object p1, p0, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    .line 42
    iput p4, p0, Lorg/mozilla/javascript/TokenStream;->lineno:I

    .line 43
    if-eqz p2, :cond_1

    .line 44
    if-eqz p3, :cond_0

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 45
    :cond_0
    iput-object p2, p0, Lorg/mozilla/javascript/TokenStream;->sourceReader:Ljava/io/Reader;

    .line 46
    const/16 v0, 0x200

    new-array v0, v0, [C

    iput-object v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceBuffer:[C

    .line 47
    iput v1, p0, Lorg/mozilla/javascript/TokenStream;->sourceEnd:I

    goto :goto_0

    .line 49
    :cond_1
    if-nez p3, :cond_2

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 50
    :cond_2
    iput-object p3, p0, Lorg/mozilla/javascript/TokenStream;->sourceString:Ljava/lang/String;

    .line 51
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v0

    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceEnd:I

    .line 53
    :goto_0
    iput v1, p0, Lorg/mozilla/javascript/TokenStream;->cursor:I

    iput v1, p0, Lorg/mozilla/javascript/TokenStream;->sourceCursor:I

    .line 54
    return-void
.end method

.method private addToString(I)V
    .locals 5
    .param p1, "c"    # I

    .line 2123
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    .line 2124
    .local v0, "N":I
    invoke-static {p1}, Ljava/lang/Character;->charCount(I)I

    move-result v1

    .line 2125
    .local v1, "codePointLen":I
    add-int v2, v0, v1

    iget-object v3, p0, Lorg/mozilla/javascript/TokenStream;->stringBuffer:[C

    array-length v3, v3

    if-lt v2, v3, :cond_0

    .line 2126
    iget-object v2, p0, Lorg/mozilla/javascript/TokenStream;->stringBuffer:[C

    array-length v2, v2

    mul-int/lit8 v2, v2, 0x2

    new-array v2, v2, [C

    .line 2127
    .local v2, "tmp":[C
    iget-object v3, p0, Lorg/mozilla/javascript/TokenStream;->stringBuffer:[C

    const/4 v4, 0x0

    invoke-static {v3, v4, v2, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2128
    iput-object v2, p0, Lorg/mozilla/javascript/TokenStream;->stringBuffer:[C

    .line 2130
    .end local v2    # "tmp":[C
    :cond_0
    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    .line 2131
    iget-object v2, p0, Lorg/mozilla/javascript/TokenStream;->stringBuffer:[C

    int-to-char v3, p1

    aput-char v3, v2, v0

    goto :goto_0

    .line 2133
    :cond_1
    iget-object v2, p0, Lorg/mozilla/javascript/TokenStream;->stringBuffer:[C

    invoke-static {p1}, Ljava/lang/Character;->highSurrogate(I)C

    move-result v3

    aput-char v3, v2, v0

    .line 2134
    iget-object v2, p0, Lorg/mozilla/javascript/TokenStream;->stringBuffer:[C

    add-int/lit8 v3, v0, 0x1

    invoke-static {p1}, Ljava/lang/Character;->lowSurrogate(I)C

    move-result v4

    aput-char v4, v2, v3

    .line 2136
    :goto_0
    add-int v2, v0, v1

    iput v2, p0, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    .line 2137
    return-void
.end method

.method private canUngetChar()Z
    .locals 3

    .line 2140
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->ungetCursor:I

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->ungetBuffer:[I

    iget v2, p0, Lorg/mozilla/javascript/TokenStream;->ungetCursor:I

    sub-int/2addr v2, v1

    aget v0, v0, v2

    const/16 v2, 0xa

    if-eq v0, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :cond_1
    :goto_0
    return v1
.end method

.method private final charAt(I)I
    .locals 3
    .param p1, "index"    # I

    .line 2263
    const/4 v0, -0x1

    if-gez p1, :cond_0

    .line 2264
    return v0

    .line 2266
    :cond_0
    iget-object v1, p0, Lorg/mozilla/javascript/TokenStream;->sourceString:Ljava/lang/String;

    if-eqz v1, :cond_2

    .line 2267
    iget v1, p0, Lorg/mozilla/javascript/TokenStream;->sourceEnd:I

    if-lt p1, v1, :cond_1

    .line 2268
    return v0

    .line 2270
    :cond_1
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceString:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    return v0

    .line 2272
    :cond_2
    iget v1, p0, Lorg/mozilla/javascript/TokenStream;->sourceEnd:I

    if-lt p1, v1, :cond_4

    .line 2273
    iget v1, p0, Lorg/mozilla/javascript/TokenStream;->sourceCursor:I

    .line 2275
    .local v1, "oldSourceCursor":I
    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->fillSourceBuffer()Z

    move-result v2
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v2, :cond_3

    .line 2276
    return v0

    .line 2281
    :cond_3
    nop

    .line 2284
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceCursor:I

    sub-int v0, v1, v0

    sub-int/2addr p1, v0

    goto :goto_0

    .line 2278
    :catch_0
    move-exception v2

    .line 2280
    .local v2, "ioe":Ljava/io/IOException;
    return v0

    .line 2286
    .end local v1    # "oldSourceCursor":I
    .end local v2    # "ioe":Ljava/io/IOException;
    :cond_4
    :goto_0
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceBuffer:[C

    aget-char v0, v0, p1

    return v0
.end method

.method private static convertLastCharToHex(Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .param p0, "str"    # Ljava/lang/String;

    .line 2440
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .line 2441
    .local v0, "lastIndex":I
    new-instance v1, Ljava/lang/StringBuilder;

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 2442
    .local v1, "buf":Ljava/lang/StringBuilder;
    const-string v2, "\\u"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2443
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    .line 2444
    .local v2, "hexCode":Ljava/lang/String;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    rsub-int/lit8 v4, v4, 0x4

    if-ge v3, v4, :cond_0

    .line 2445
    const/16 v4, 0x30

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2444
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 2447
    .end local v3    # "i":I
    :cond_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2448
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    return-object v3
.end method

.method private fillSourceBuffer()Z
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2362
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceString:Ljava/lang/String;

    if-eqz v0, :cond_0

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 2363
    :cond_0
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceEnd:I

    iget-object v1, p0, Lorg/mozilla/javascript/TokenStream;->sourceBuffer:[C

    array-length v1, v1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_2

    .line 2364
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->lineStart:I

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->isMarkingComment()Z

    move-result v0

    if-nez v0, :cond_1

    .line 2365
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceBuffer:[C

    iget v1, p0, Lorg/mozilla/javascript/TokenStream;->lineStart:I

    iget-object v3, p0, Lorg/mozilla/javascript/TokenStream;->sourceBuffer:[C

    iget v4, p0, Lorg/mozilla/javascript/TokenStream;->sourceEnd:I

    iget v5, p0, Lorg/mozilla/javascript/TokenStream;->lineStart:I

    sub-int/2addr v4, v5

    invoke-static {v0, v1, v3, v2, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2366
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceEnd:I

    iget v1, p0, Lorg/mozilla/javascript/TokenStream;->lineStart:I

    sub-int/2addr v0, v1

    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceEnd:I

    .line 2367
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceCursor:I

    iget v1, p0, Lorg/mozilla/javascript/TokenStream;->lineStart:I

    sub-int/2addr v0, v1

    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceCursor:I

    .line 2368
    iput v2, p0, Lorg/mozilla/javascript/TokenStream;->lineStart:I

    goto :goto_0

    .line 2370
    :cond_1
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceBuffer:[C

    array-length v0, v0

    mul-int/lit8 v0, v0, 0x2

    new-array v0, v0, [C

    .line 2371
    .local v0, "tmp":[C
    iget-object v1, p0, Lorg/mozilla/javascript/TokenStream;->sourceBuffer:[C

    iget v3, p0, Lorg/mozilla/javascript/TokenStream;->sourceEnd:I

    invoke-static {v1, v2, v0, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2372
    iput-object v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceBuffer:[C

    .line 2375
    .end local v0    # "tmp":[C
    :cond_2
    :goto_0
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceReader:Ljava/io/Reader;

    iget-object v1, p0, Lorg/mozilla/javascript/TokenStream;->sourceBuffer:[C

    iget v3, p0, Lorg/mozilla/javascript/TokenStream;->sourceEnd:I

    iget-object v4, p0, Lorg/mozilla/javascript/TokenStream;->sourceBuffer:[C

    array-length v4, v4

    iget v5, p0, Lorg/mozilla/javascript/TokenStream;->sourceEnd:I

    sub-int/2addr v4, v5

    invoke-virtual {v0, v1, v3, v4}, Ljava/io/Reader;->read([CII)I

    move-result v0

    .line 2376
    .local v0, "n":I
    if-gez v0, :cond_3

    .line 2377
    return v2

    .line 2379
    :cond_3
    iget v1, p0, Lorg/mozilla/javascript/TokenStream;->sourceEnd:I

    add-int/2addr v1, v0

    iput v1, p0, Lorg/mozilla/javascript/TokenStream;->sourceEnd:I

    .line 2380
    const/4 v1, 0x1

    return v1
.end method

.method private getChar()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2167
    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lorg/mozilla/javascript/TokenStream;->getChar(ZZ)I

    move-result v0

    return v0
.end method

.method private getChar(Z)I
    .locals 1
    .param p1, "skipFormattingChars"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2171
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/mozilla/javascript/TokenStream;->getChar(ZZ)I

    move-result v0

    return v0
.end method

.method private getChar(ZZ)I
    .locals 6
    .param p1, "skipFormattingChars"    # Z
    .param p2, "ignoreLineEnd"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2175
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->ungetCursor:I

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 2176
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->cursor:I

    add-int/2addr v0, v1

    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->cursor:I

    .line 2177
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->ungetBuffer:[I

    iget v2, p0, Lorg/mozilla/javascript/TokenStream;->ungetCursor:I

    sub-int/2addr v2, v1

    iput v2, p0, Lorg/mozilla/javascript/TokenStream;->ungetCursor:I

    aget v0, v0, v2

    return v0

    .line 2182
    :cond_0
    :goto_0
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceString:Ljava/lang/String;

    const/4 v2, -0x1

    if-eqz v0, :cond_2

    .line 2183
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceCursor:I

    iget v3, p0, Lorg/mozilla/javascript/TokenStream;->sourceEnd:I

    if-ne v0, v3, :cond_1

    .line 2184
    iput-boolean v1, p0, Lorg/mozilla/javascript/TokenStream;->hitEOF:Z

    .line 2185
    return v2

    .line 2187
    :cond_1
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->cursor:I

    add-int/2addr v0, v1

    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->cursor:I

    .line 2188
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceString:Ljava/lang/String;

    iget v3, p0, Lorg/mozilla/javascript/TokenStream;->sourceCursor:I

    invoke-virtual {v0, v3}, Ljava/lang/String;->codePointAt(I)I

    move-result v0

    .line 2189
    .local v0, "c":I
    iget v3, p0, Lorg/mozilla/javascript/TokenStream;->sourceCursor:I

    invoke-static {v0}, Ljava/lang/Character;->charCount(I)I

    move-result v4

    add-int/2addr v3, v4

    iput v3, p0, Lorg/mozilla/javascript/TokenStream;->sourceCursor:I

    goto :goto_1

    .line 2191
    .end local v0    # "c":I
    :cond_2
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceCursor:I

    iget v3, p0, Lorg/mozilla/javascript/TokenStream;->sourceEnd:I

    if-ne v0, v3, :cond_3

    .line 2192
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->fillSourceBuffer()Z

    move-result v0

    if-nez v0, :cond_3

    .line 2193
    iput-boolean v1, p0, Lorg/mozilla/javascript/TokenStream;->hitEOF:Z

    .line 2194
    return v2

    .line 2197
    :cond_3
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->cursor:I

    add-int/2addr v0, v1

    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->cursor:I

    .line 2198
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceBuffer:[C

    iget v3, p0, Lorg/mozilla/javascript/TokenStream;->sourceCursor:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lorg/mozilla/javascript/TokenStream;->sourceCursor:I

    aget-char v0, v0, v3

    .line 2201
    .restart local v0    # "c":I
    :goto_1
    const/16 v3, 0xd

    const/16 v4, 0xa

    if-nez p2, :cond_5

    iget v5, p0, Lorg/mozilla/javascript/TokenStream;->lineEndChar:I

    if-ltz v5, :cond_5

    .line 2202
    iget v5, p0, Lorg/mozilla/javascript/TokenStream;->lineEndChar:I

    if-ne v5, v3, :cond_4

    if-ne v0, v4, :cond_4

    .line 2203
    iput v4, p0, Lorg/mozilla/javascript/TokenStream;->lineEndChar:I

    .line 2204
    goto :goto_0

    .line 2206
    :cond_4
    iput v2, p0, Lorg/mozilla/javascript/TokenStream;->lineEndChar:I

    .line 2207
    iget v2, p0, Lorg/mozilla/javascript/TokenStream;->sourceCursor:I

    sub-int/2addr v2, v1

    iput v2, p0, Lorg/mozilla/javascript/TokenStream;->lineStart:I

    .line 2208
    iget v2, p0, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    iput v2, p0, Lorg/mozilla/javascript/TokenStream;->lastLineEnd:I

    .line 2209
    iget v2, p0, Lorg/mozilla/javascript/TokenStream;->lineno:I

    add-int/2addr v2, v1

    iput v2, p0, Lorg/mozilla/javascript/TokenStream;->lineno:I

    .line 2212
    :cond_5
    const/16 v2, 0x7f

    if-gt v0, v2, :cond_7

    .line 2213
    if-eq v0, v4, :cond_6

    if-ne v0, v3, :cond_a

    .line 2214
    :cond_6
    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->lineEndChar:I

    .line 2215
    const/16 v0, 0xa

    goto :goto_2

    .line 2218
    :cond_7
    const v2, 0xfeff

    if-ne v0, v2, :cond_8

    return v0

    .line 2219
    :cond_8
    if-eqz p1, :cond_9

    invoke-static {v0}, Lorg/mozilla/javascript/TokenStream;->isJSFormatChar(I)Z

    move-result v2

    if-eqz v2, :cond_9

    .line 2220
    goto/16 :goto_0

    .line 2222
    :cond_9
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->isJSLineTerminator(I)Z

    move-result v1

    if-eqz v1, :cond_a

    .line 2223
    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->lineEndChar:I

    .line 2224
    const/16 v0, 0xa

    .line 2227
    :cond_a
    :goto_2
    return v0
.end method

.method private getCharIgnoreLineEnd()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2232
    const/4 v0, 0x1

    invoke-direct {p0, v0, v0}, Lorg/mozilla/javascript/TokenStream;->getChar(ZZ)I

    move-result v0

    return v0
.end method

.method private getCharIgnoreLineEnd(Z)I
    .locals 1
    .param p1, "skipFormattingChars"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2236
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lorg/mozilla/javascript/TokenStream;->getChar(ZZ)I

    move-result v0

    return v0
.end method

.method private getStringFromBuffer()Ljava/lang/String;
    .locals 4

    .line 2118
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->cursor:I

    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 2119
    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Lorg/mozilla/javascript/TokenStream;->stringBuffer:[C

    const/4 v2, 0x0

    iget v3, p0, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    invoke-direct {v0, v1, v2, v3}, Ljava/lang/String;-><init>([CII)V

    return-object v0
.end method

.method private getTemplateLiteralChar()I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1592
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/TokenStream;->getCharIgnoreLineEnd(Z)I

    move-result v1

    .line 1594
    .local v1, "c":I
    const/16 v2, 0xa

    if-ne v1, v2, :cond_1

    .line 1595
    iget v3, p0, Lorg/mozilla/javascript/TokenStream;->lineEndChar:I

    sparse-switch v3, :sswitch_data_0

    goto :goto_0

    .line 1606
    :sswitch_0
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->lineEndChar:I

    .line 1607
    .end local v1    # "c":I
    .local v0, "c":I
    move v1, v0

    goto :goto_0

    .line 1598
    .end local v0    # "c":I
    .restart local v1    # "c":I
    :sswitch_1
    iget v3, p0, Lorg/mozilla/javascript/TokenStream;->cursor:I

    invoke-direct {p0, v3}, Lorg/mozilla/javascript/TokenStream;->charAt(I)I

    move-result v3

    if-ne v3, v2, :cond_0

    .line 1600
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/TokenStream;->getCharIgnoreLineEnd(Z)I

    .line 1614
    :cond_0
    :goto_0
    const/4 v0, -0x1

    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->lineEndChar:I

    .line 1615
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceCursor:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->lineStart:I

    .line 1616
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->lineno:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->lineno:I

    .line 1619
    :cond_1
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->rawString:Ljava/lang/StringBuilder;

    int-to-char v2, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1620
    return v1

    :sswitch_data_0
    .sparse-switch
        0xd -> :sswitch_1
        0x2028 -> :sswitch_0
        0x2029 -> :sswitch_0
    .end sparse-switch
.end method

.method private internString(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p1, "s"    # Ljava/lang/String;

    .line 1450
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->allStrings:Ljava/util/HashMap;

    invoke-virtual {v0, p1, p1}, Ljava/util/HashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 1451
    .local v0, "existing":Ljava/lang/String;
    if-nez v0, :cond_0

    .line 1453
    return-object p1

    .line 1455
    :cond_0
    return-object v0
.end method

.method private static isAlpha(I)Z
    .locals 3
    .param p0, "c"    # I

    .line 1460
    const/16 v0, 0x5a

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-gt p0, v0, :cond_1

    .line 1461
    const/16 v0, 0x41

    if-gt v0, p0, :cond_0

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    return v1

    .line 1463
    :cond_1
    const/16 v0, 0x61

    if-gt v0, p0, :cond_2

    const/16 v0, 0x7a

    if-gt p0, v0, :cond_2

    goto :goto_1

    :cond_2
    move v1, v2

    :goto_1
    return v1
.end method

.method private static isDigit(I)Z
    .locals 1
    .param p0, "c"    # I

    .line 1482
    const/16 v0, 0x30

    if-gt v0, p0, :cond_0

    const/16 v0, 0x39

    if-gt p0, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static isDigit(II)Z
    .locals 1
    .param p0, "base"    # I
    .param p1, "c"    # I

    .line 1467
    const/16 v0, 0xa

    if-ne p0, v0, :cond_0

    invoke-static {p1}, Lorg/mozilla/javascript/TokenStream;->isDigit(I)Z

    move-result v0

    if-nez v0, :cond_3

    :cond_0
    const/16 v0, 0x10

    if-ne p0, v0, :cond_1

    .line 1468
    invoke-static {p1}, Lorg/mozilla/javascript/TokenStream;->isHexDigit(I)Z

    move-result v0

    if-nez v0, :cond_3

    :cond_1
    const/16 v0, 0x8

    if-ne p0, v0, :cond_2

    .line 1469
    invoke-static {p1}, Lorg/mozilla/javascript/TokenStream;->isOctalDigit(I)Z

    move-result v0

    if-nez v0, :cond_3

    :cond_2
    const/4 v0, 0x2

    if-ne p0, v0, :cond_4

    .line 1470
    invoke-static {p1}, Lorg/mozilla/javascript/TokenStream;->isDualDigit(I)Z

    move-result v0

    if-eqz v0, :cond_4

    :cond_3
    const/4 v0, 0x1

    goto :goto_0

    :cond_4
    const/4 v0, 0x0

    .line 1467
    :goto_0
    return v0
.end method

.method private static isDualDigit(I)Z
    .locals 1
    .param p0, "c"    # I

    .line 1474
    const/16 v0, 0x30

    if-eq v0, p0, :cond_1

    const/16 v0, 0x31

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method private static isHexDigit(I)Z
    .locals 1
    .param p0, "c"    # I

    .line 1486
    const/16 v0, 0x30

    if-gt v0, p0, :cond_0

    const/16 v0, 0x39

    if-le p0, v0, :cond_2

    :cond_0
    const/16 v0, 0x61

    if-gt v0, p0, :cond_1

    const/16 v0, 0x66

    if-le p0, v0, :cond_2

    :cond_1
    const/16 v0, 0x41

    if-gt v0, p0, :cond_3

    const/16 v0, 0x46

    if-gt p0, v0, :cond_3

    :cond_2
    const/4 v0, 0x1

    goto :goto_0

    :cond_3
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static isJSFormatChar(I)Z
    .locals 2
    .param p0, "c"    # I

    .line 1503
    const/16 v0, 0x7f

    if-le p0, v0, :cond_0

    int-to-char v0, p0

    invoke-static {v0}, Ljava/lang/Character;->getType(C)I

    move-result v0

    const/16 v1, 0x10

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static isJSSpace(I)Z
    .locals 4
    .param p0, "c"    # I

    .line 1494
    const/16 v0, 0x7f

    const/4 v1, 0x0

    const/16 v2, 0xc

    const/4 v3, 0x1

    if-gt p0, v0, :cond_2

    .line 1495
    const/16 v0, 0x20

    if-eq p0, v0, :cond_0

    const/16 v0, 0x9

    if-eq p0, v0, :cond_0

    if-eq p0, v2, :cond_0

    const/16 v0, 0xb

    if-ne p0, v0, :cond_1

    :cond_0
    move v1, v3

    :cond_1
    return v1

    .line 1497
    :cond_2
    const/16 v0, 0xa0

    if-eq p0, v0, :cond_3

    const v0, 0xfeff

    if-eq p0, v0, :cond_3

    int-to-char v0, p0

    .line 1499
    invoke-static {v0}, Ljava/lang/Character;->getType(C)I

    move-result v0

    if-ne v0, v2, :cond_4

    :cond_3
    move v1, v3

    .line 1497
    :cond_4
    return v1
.end method

.method static isKeyword(Ljava/lang/String;IZ)Z
    .locals 1
    .param p0, "s"    # Ljava/lang/String;
    .param p1, "version"    # I
    .param p2, "isStrict"    # Z

    .line 83
    invoke-static {p0, p1, p2}, Lorg/mozilla/javascript/TokenStream;->stringToKeyword(Ljava/lang/String;IZ)I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private isMarkingComment()Z
    .locals 2

    .line 2424
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->commentCursor:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static isOctalDigit(I)Z
    .locals 1
    .param p0, "c"    # I

    .line 1478
    const/16 v0, 0x30

    if-gt v0, p0, :cond_0

    const/16 v0, 0x37

    if-gt p0, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static isValidIdentifierName(Ljava/lang/String;)Z
    .locals 8
    .param p0, "str"    # Ljava/lang/String;

    .line 582
    const/4 v0, 0x0

    .line 583
    .local v0, "i":I
    invoke-virtual {p0}, Ljava/lang/String;->codePoints()Ljava/util/stream/IntStream;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/stream/IntStream;->toArray()[I

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_2

    aget v5, v1, v4

    .line 584
    .local v5, "c":I
    add-int/lit8 v6, v0, 0x1

    .end local v0    # "i":I
    .local v6, "i":I
    const/16 v7, 0x24

    if-nez v0, :cond_0

    .line 585
    if-eq v5, v7, :cond_1

    const/16 v0, 0x5f

    if-eq v5, v0, :cond_1

    invoke-static {v5}, Ljava/lang/Character;->isUnicodeIdentifierStart(I)Z

    move-result v0

    if-nez v0, :cond_1

    .line 586
    return v3

    .line 589
    :cond_0
    if-eq v5, v7, :cond_1

    const/16 v0, 0x200c

    if-eq v5, v0, :cond_1

    const/16 v0, 0x200d

    if-eq v5, v0, :cond_1

    .line 592
    invoke-static {v5}, Ljava/lang/Character;->isUnicodeIdentifierPart(I)Z

    move-result v0

    if-nez v0, :cond_1

    .line 593
    return v3

    .line 583
    .end local v5    # "c":I
    :cond_1
    add-int/lit8 v4, v4, 0x1

    move v0, v6

    goto :goto_0

    .line 597
    .end local v6    # "i":I
    .restart local v0    # "i":I
    :cond_2
    const/4 v1, 0x1

    return v1
.end method

.method private markCommentStart()V
    .locals 1

    .line 2413
    const-string v0, ""

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/TokenStream;->markCommentStart(Ljava/lang/String;)V

    .line 2414
    return-void
.end method

.method private markCommentStart(Ljava/lang/String;)V
    .locals 1
    .param p1, "prefix"    # Ljava/lang/String;

    .line 2417
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    iget-object v0, v0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v0}, Lorg/mozilla/javascript/CompilerEnvirons;->isRecordingComments()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceReader:Ljava/io/Reader;

    if-eqz v0, :cond_0

    .line 2418
    iput-object p1, p0, Lorg/mozilla/javascript/TokenStream;->commentPrefix:Ljava/lang/String;

    .line 2419
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceCursor:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->commentCursor:I

    .line 2421
    :cond_0
    return-void
.end method

.method private matchChar(I)Z
    .locals 2
    .param p1, "test"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2151
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getCharIgnoreLineEnd()I

    move-result v0

    .line 2152
    .local v0, "c":I
    if-ne v0, p1, :cond_0

    .line 2153
    iget v1, p0, Lorg/mozilla/javascript/TokenStream;->cursor:I

    iput v1, p0, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 2154
    const/4 v1, 0x1

    return v1

    .line 2156
    :cond_0
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/TokenStream;->ungetCharIgnoreLineEnd(I)V

    .line 2157
    const/4 v1, 0x0

    return v1
.end method

.method private matchTemplateLiteralChar(I)Z
    .locals 2
    .param p1, "test"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1629
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getTemplateLiteralChar()I

    move-result v0

    .line 1630
    .local v0, "c":I
    if-ne v0, p1, :cond_0

    .line 1631
    const/4 v1, 0x1

    return v1

    .line 1633
    :cond_0
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/TokenStream;->ungetTemplateLiteralChar(I)V

    .line 1634
    const/4 v1, 0x0

    return v1
.end method

.method private peekChar()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2161
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .line 2162
    .local v0, "c":I
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/TokenStream;->ungetChar(I)V

    .line 2163
    return v0
.end method

.method private peekTemplateLiteralChar()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1638
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getTemplateLiteralChar()I

    move-result v0

    .line 1639
    .local v0, "c":I
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/TokenStream;->ungetTemplateLiteralChar(I)V

    .line 1640
    return v0
.end method

.method private readCDATA()Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2057
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .local v0, "c":I
    :cond_0
    :goto_0
    const/4 v1, -0x1

    if-eq v0, v1, :cond_2

    .line 2058
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 2059
    const/16 v1, 0x5d

    if-ne v0, v1, :cond_1

    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->peekChar()I

    move-result v2

    if-ne v2, v1, :cond_1

    .line 2060
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .line 2061
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 2062
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->peekChar()I

    move-result v1

    const/16 v2, 0x3e

    if-ne v1, v2, :cond_0

    .line 2063
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .line 2064
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 2065
    const/4 v1, 0x1

    return v1

    .line 2069
    :cond_1
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    goto :goto_0

    .line 2072
    .end local v0    # "c":I
    :cond_2
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    .line 2073
    const/4 v1, 0x0

    iput-object v1, p0, Lorg/mozilla/javascript/TokenStream;->string:Ljava/lang/String;

    .line 2074
    iget-object v1, p0, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    const-string v2, "msg.XML.bad.form"

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;)V

    .line 2075
    return v0
.end method

.method private readDigits(II)I
    .locals 3
    .param p1, "base"    # I
    .param p2, "c"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1405
    invoke-static {p1, p2}, Lorg/mozilla/javascript/TokenStream;->isDigit(II)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 1406
    invoke-direct {p0, p2}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1408
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result p2

    .line 1409
    const/4 v0, -0x1

    if-ne p2, v0, :cond_0

    .line 1410
    return v0

    .line 1414
    :cond_0
    :goto_0
    const/16 v1, 0x5f

    if-ne p2, v1, :cond_4

    .line 1417
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result p2

    .line 1420
    const/16 v2, 0xa

    if-eq p2, v2, :cond_3

    if-ne p2, v0, :cond_1

    goto :goto_1

    .line 1424
    :cond_1
    invoke-static {p1, p2}, Lorg/mozilla/javascript/TokenStream;->isDigit(II)Z

    move-result v2

    if-nez v2, :cond_2

    .line 1426
    invoke-direct {p0, p2}, Lorg/mozilla/javascript/TokenStream;->ungetChar(I)V

    .line 1427
    return v1

    .line 1429
    :cond_2
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    goto :goto_0

    .line 1421
    :cond_3
    :goto_1
    const/4 v0, -0x2

    return v0

    .line 1430
    :cond_4
    invoke-static {p1, p2}, Lorg/mozilla/javascript/TokenStream;->isDigit(II)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 1431
    invoke-direct {p0, p2}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1432
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result p2

    .line 1433
    if-ne p2, v0, :cond_0

    .line 1434
    return v0

    .line 1437
    :cond_5
    return p2

    .line 1441
    :cond_6
    return p2
.end method

.method private readEntity()Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2080
    const/4 v0, 0x1

    .line 2081
    .local v0, "declTags":I
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v1

    .local v1, "c":I
    :goto_0
    const/4 v2, -0x1

    if-eq v1, v2, :cond_1

    .line 2082
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 2083
    packed-switch v1, :pswitch_data_0

    :pswitch_0
    goto :goto_1

    .line 2088
    :pswitch_1
    add-int/lit8 v0, v0, -0x1

    .line 2089
    if-nez v0, :cond_0

    const/4 v2, 0x1

    return v2

    .line 2085
    :pswitch_2
    add-int/lit8 v0, v0, 0x1

    .line 2086
    nop

    .line 2081
    :cond_0
    :goto_1
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v1

    goto :goto_0

    .line 2094
    .end local v1    # "c":I
    :cond_1
    const/4 v1, 0x0

    iput v1, p0, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    .line 2095
    const/4 v2, 0x0

    iput-object v2, p0, Lorg/mozilla/javascript/TokenStream;->string:Ljava/lang/String;

    .line 2096
    iget-object v2, p0, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    const-string v3, "msg.XML.bad.form"

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;)V

    .line 2097
    return v1

    nop

    :pswitch_data_0
    .packed-switch 0x3c
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method private readPI()Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2102
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .local v0, "c":I
    :goto_0
    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    .line 2103
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 2104
    const/16 v1, 0x3f

    if-ne v0, v1, :cond_0

    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->peekChar()I

    move-result v1

    const/16 v2, 0x3e

    if-ne v1, v2, :cond_0

    .line 2105
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .line 2106
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 2107
    const/4 v1, 0x1

    return v1

    .line 2102
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    goto :goto_0

    .line 2111
    .end local v0    # "c":I
    :cond_1
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    .line 2112
    const/4 v1, 0x0

    iput-object v1, p0, Lorg/mozilla/javascript/TokenStream;->string:Ljava/lang/String;

    .line 2113
    iget-object v1, p0, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    const-string v2, "msg.XML.bad.form"

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;)V

    .line 2114
    return v0
.end method

.method private readQuotedString(I)Z
    .locals 3
    .param p1, "quote"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2021
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .local v0, "c":I
    :goto_0
    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    .line 2022
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 2023
    if-ne v0, p1, :cond_0

    const/4 v1, 0x1

    return v1

    .line 2021
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    goto :goto_0

    .line 2026
    .end local v0    # "c":I
    :cond_1
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    .line 2027
    const/4 v1, 0x0

    iput-object v1, p0, Lorg/mozilla/javascript/TokenStream;->string:Ljava/lang/String;

    .line 2028
    iget-object v1, p0, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    const-string v2, "msg.XML.bad.form"

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;)V

    .line 2029
    return v0
.end method

.method private readXmlComment()Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2034
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .local v0, "c":I
    :cond_0
    :goto_0
    const/4 v1, -0x1

    if-eq v0, v1, :cond_2

    .line 2035
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 2036
    const/16 v1, 0x2d

    if-ne v0, v1, :cond_1

    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->peekChar()I

    move-result v2

    if-ne v2, v1, :cond_1

    .line 2037
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .line 2038
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 2039
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->peekChar()I

    move-result v1

    const/16 v2, 0x3e

    if-ne v1, v2, :cond_0

    .line 2040
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .line 2041
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 2042
    const/4 v1, 0x1

    return v1

    .line 2046
    :cond_1
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    goto :goto_0

    .line 2049
    .end local v0    # "c":I
    :cond_2
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    .line 2050
    const/4 v1, 0x0

    iput-object v1, p0, Lorg/mozilla/javascript/TokenStream;->string:Ljava/lang/String;

    .line 2051
    iget-object v1, p0, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    const-string v2, "msg.XML.bad.form"

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;)V

    .line 2052
    return v0
.end method

.method private skipLine()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2247
    nop

    :goto_0
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    move v1, v0

    .local v1, "c":I
    const/4 v2, -0x1

    if-eq v0, v2, :cond_0

    const/16 v0, 0xa

    if-eq v1, v0, :cond_0

    goto :goto_0

    .line 2248
    :cond_0
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/TokenStream;->ungetChar(I)V

    .line 2249
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->cursor:I

    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 2250
    return-void
.end method

.method private static stringToKeyword(Ljava/lang/String;IZ)I
    .locals 1
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "version"    # I
    .param p2, "isStrict"    # Z

    .line 87
    const/16 v0, 0xc8

    if-ge p1, v0, :cond_0

    .line 88
    invoke-static {p0}, Lorg/mozilla/javascript/TokenStream;->stringToKeywordForJS(Ljava/lang/String;)I

    move-result v0

    return v0

    .line 90
    :cond_0
    invoke-static {p0, p2}, Lorg/mozilla/javascript/TokenStream;->stringToKeywordForES(Ljava/lang/String;Z)I

    move-result v0

    return v0
.end method

.method private static stringToKeywordForES(Ljava/lang/String;Z)I
    .locals 50
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "isStrict"    # Z

    .line 360
    move-object/from16 v0, p0

    const/16 v1, 0x85

    .line 361
    .local v1, "Id_break":I
    const/16 v2, 0x80

    .line 362
    .local v2, "Id_case":I
    const/16 v3, 0x89

    .line 363
    .local v3, "Id_catch":I
    const/16 v4, 0x8c

    .line 364
    .local v4, "Id_class":I
    const/16 v5, 0xa8

    .line 365
    .local v5, "Id_const":I
    const/16 v6, 0x86

    .line 366
    .local v6, "Id_continue":I
    const/16 v7, 0xae

    .line 367
    .local v7, "Id_debugger":I
    const/16 v8, 0x81

    .line 368
    .local v8, "Id_default":I
    const/16 v9, 0x1f

    .line 369
    .local v9, "Id_delete":I
    const/16 v10, 0x83

    .line 370
    .local v10, "Id_do":I
    const/16 v11, 0x7e

    .line 371
    .local v11, "Id_else":I
    const/16 v12, 0x8c

    .line 372
    .local v12, "Id_export":I
    const/16 v13, 0x8c

    .line 373
    .local v13, "Id_extends":I
    const/16 v14, 0x8a

    .line 374
    .local v14, "Id_finally":I
    const/16 v15, 0x84

    .line 375
    .local v15, "Id_for":I
    const/16 v16, 0x7a

    .line 376
    .local v16, "Id_function":I
    const/16 v17, 0x7d

    .line 377
    .local v17, "Id_if":I
    const/16 v18, 0x8c

    .line 378
    .local v18, "Id_import":I
    const/16 v19, 0x39

    .line 379
    .local v19, "Id_in":I
    const/16 v20, 0x3a

    .line 380
    .local v20, "Id_instanceof":I
    const/16 v21, 0x1e

    .line 381
    .local v21, "Id_new":I
    const/16 v22, 0x4

    .line 382
    .local v22, "Id_return":I
    const/16 v23, 0x4f

    .line 383
    .local v23, "Id_super":I
    const/16 v24, 0x7f

    .line 384
    .local v24, "Id_switch":I
    const/16 v25, 0x30

    .line 385
    .local v25, "Id_this":I
    const/16 v26, 0x37

    .line 386
    .local v26, "Id_throw":I
    const/16 v27, 0x5a

    .line 387
    .local v27, "Id_try":I
    const/16 v28, 0x20

    .line 388
    .local v28, "Id_typeof":I
    const/16 v29, 0x87

    .line 389
    .local v29, "Id_var":I
    const/16 v30, 0x8b

    .line 390
    .local v30, "Id_void":I
    const/16 v31, 0x82

    .line 391
    .local v31, "Id_while":I
    const/16 v32, 0x88

    .line 392
    .local v32, "Id_with":I
    const/16 v33, 0x4e

    .line 395
    .local v33, "Id_yield":I
    const/16 v34, 0x8c

    .line 396
    .local v34, "Id_await":I
    const/16 v35, 0x8c

    .line 399
    .local v35, "Id_enum":I
    const/16 v36, 0x8c

    .line 400
    .local v36, "Id_implements":I
    const/16 v37, 0x8c

    .line 401
    .local v37, "Id_interface":I
    const/16 v38, 0x8c

    .line 402
    .local v38, "Id_package":I
    const/16 v39, 0x8c

    .line 403
    .local v39, "Id_private":I
    const/16 v40, 0x8c

    .line 404
    .local v40, "Id_protected":I
    const/16 v41, 0x8c

    .line 407
    .local v41, "Id_public":I
    const/16 v42, 0x31

    .line 408
    .local v42, "Id_false":I
    const/16 v43, 0x2f

    .line 409
    .local v43, "Id_null":I
    const/16 v44, 0x32

    .line 413
    .local v44, "Id_true":I
    const/16 v45, 0xa7

    .line 414
    .local v45, "Id_let":I
    const/16 v46, 0x8c

    .line 416
    .local v46, "Id_static":I
    const/16 v47, 0x0

    .line 417
    .local v47, "id":I
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v48

    const/16 v49, 0x0

    sparse-switch v48, :sswitch_data_0

    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .local v48, "Id_break":I
    goto/16 :goto_0

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_0
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "default"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x7

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_1
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "function"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0xf

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_2
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "instanceof"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x13

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_3
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "debugger"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x6

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_4
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "interface"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x24

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_5
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string/jumbo v1, "yield"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x20

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_6
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string/jumbo v1, "while"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x1e

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_7
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string/jumbo v1, "throw"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x19

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_8
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string/jumbo v1, "super"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x16

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_9
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "false"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x29

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_a
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "const"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x4

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_b
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "class"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x3

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_c
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "catch"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x2

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_d
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "break"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    move/from16 v1, v49

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_e
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "await"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x21

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_f
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string/jumbo v1, "with"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x1f

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_10
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string/jumbo v1, "void"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x1d

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_11
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string/jumbo v1, "true"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x2b

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_12
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string/jumbo v1, "this"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x18

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_13
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "null"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x2a

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_14
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "enum"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x22

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_15
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "else"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0xa

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_16
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "case"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_17
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string/jumbo v1, "var"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x1c

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_18
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string/jumbo v1, "try"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x1a

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_19
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "new"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x14

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_1a
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "let"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x2c

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_1b
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "for"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0xe

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_1c
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "in"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x12

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_1d
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "if"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x10

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_1e
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "do"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x9

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_1f
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string/jumbo v1, "private"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x26

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_20
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "continue"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x5

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_21
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string/jumbo v1, "protected"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x27

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_22
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "package"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x25

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_23
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "finally"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0xd

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_24
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string/jumbo v1, "typeof"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x1b

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_25
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string/jumbo v1, "switch"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x17

    goto/16 :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_26
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string/jumbo v1, "static"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x2d

    goto :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_27
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "implements"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x23

    goto :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_28
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string/jumbo v1, "return"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x15

    goto :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_29
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string/jumbo v1, "public"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x28

    goto :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_2a
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "import"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x11

    goto :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_2b
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "export"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0xb

    goto :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_2c
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "extends"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0xc

    goto :goto_1

    .end local v48    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_2d
    move/from16 v48, v1

    .end local v1    # "Id_break":I
    .restart local v48    # "Id_break":I
    const-string v1, "delete"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x8

    goto :goto_1

    :cond_0
    :goto_0
    const/4 v1, -0x1

    :goto_1
    packed-switch v1, :pswitch_data_0

    .line 571
    const/16 v47, 0x0

    move/from16 v1, v47

    goto/16 :goto_2

    .line 566
    :pswitch_0
    if-eqz p1, :cond_1

    .line 567
    const/16 v47, 0x8c

    move/from16 v1, v47

    goto/16 :goto_2

    .line 563
    :pswitch_1
    const/16 v47, 0xa7

    .line 564
    move/from16 v1, v47

    goto/16 :goto_2

    .line 560
    :pswitch_2
    const/16 v47, 0x32

    .line 561
    move/from16 v1, v47

    goto/16 :goto_2

    .line 557
    :pswitch_3
    const/16 v47, 0x2f

    .line 558
    move/from16 v1, v47

    goto/16 :goto_2

    .line 554
    :pswitch_4
    const/16 v47, 0x31

    .line 555
    move/from16 v1, v47

    goto/16 :goto_2

    .line 549
    :pswitch_5
    if-eqz p1, :cond_1

    .line 550
    const/16 v47, 0x8c

    move/from16 v1, v47

    goto/16 :goto_2

    .line 544
    :pswitch_6
    if-eqz p1, :cond_1

    .line 545
    const/16 v47, 0x8c

    move/from16 v1, v47

    goto/16 :goto_2

    .line 539
    :pswitch_7
    if-eqz p1, :cond_1

    .line 540
    const/16 v47, 0x8c

    move/from16 v1, v47

    goto/16 :goto_2

    .line 534
    :pswitch_8
    if-eqz p1, :cond_1

    .line 535
    const/16 v47, 0x8c

    move/from16 v1, v47

    goto/16 :goto_2

    .line 529
    :pswitch_9
    if-eqz p1, :cond_1

    .line 530
    const/16 v47, 0x8c

    move/from16 v1, v47

    goto/16 :goto_2

    .line 524
    :pswitch_a
    if-eqz p1, :cond_1

    .line 525
    const/16 v47, 0x8c

    move/from16 v1, v47

    goto/16 :goto_2

    .line 574
    :cond_1
    move/from16 v1, v47

    goto/16 :goto_2

    .line 521
    :pswitch_b
    const/16 v47, 0x8c

    .line 522
    move/from16 v1, v47

    goto/16 :goto_2

    .line 518
    :pswitch_c
    const/16 v47, 0x8c

    .line 519
    move/from16 v1, v47

    goto/16 :goto_2

    .line 515
    :pswitch_d
    const/16 v47, 0x4e

    .line 516
    move/from16 v1, v47

    goto/16 :goto_2

    .line 512
    :pswitch_e
    const/16 v47, 0x88

    .line 513
    move/from16 v1, v47

    goto/16 :goto_2

    .line 509
    :pswitch_f
    const/16 v47, 0x82

    .line 510
    move/from16 v1, v47

    goto/16 :goto_2

    .line 506
    :pswitch_10
    const/16 v47, 0x8b

    .line 507
    move/from16 v1, v47

    goto/16 :goto_2

    .line 503
    :pswitch_11
    const/16 v47, 0x87

    .line 504
    move/from16 v1, v47

    goto/16 :goto_2

    .line 500
    :pswitch_12
    const/16 v47, 0x20

    .line 501
    move/from16 v1, v47

    goto/16 :goto_2

    .line 497
    :pswitch_13
    const/16 v47, 0x5a

    .line 498
    move/from16 v1, v47

    goto/16 :goto_2

    .line 494
    :pswitch_14
    const/16 v47, 0x37

    .line 495
    move/from16 v1, v47

    goto/16 :goto_2

    .line 491
    :pswitch_15
    const/16 v47, 0x30

    .line 492
    move/from16 v1, v47

    goto/16 :goto_2

    .line 488
    :pswitch_16
    const/16 v47, 0x7f

    .line 489
    move/from16 v1, v47

    goto/16 :goto_2

    .line 485
    :pswitch_17
    const/16 v47, 0x4f

    .line 486
    move/from16 v1, v47

    goto/16 :goto_2

    .line 482
    :pswitch_18
    const/16 v47, 0x4

    .line 483
    move/from16 v1, v47

    goto/16 :goto_2

    .line 479
    :pswitch_19
    const/16 v47, 0x1e

    .line 480
    move/from16 v1, v47

    goto/16 :goto_2

    .line 476
    :pswitch_1a
    const/16 v47, 0x3a

    .line 477
    move/from16 v1, v47

    goto/16 :goto_2

    .line 473
    :pswitch_1b
    const/16 v47, 0x39

    .line 474
    move/from16 v1, v47

    goto/16 :goto_2

    .line 470
    :pswitch_1c
    const/16 v47, 0x8c

    .line 471
    move/from16 v1, v47

    goto/16 :goto_2

    .line 467
    :pswitch_1d
    const/16 v47, 0x7d

    .line 468
    move/from16 v1, v47

    goto/16 :goto_2

    .line 464
    :pswitch_1e
    const/16 v47, 0x7a

    .line 465
    move/from16 v1, v47

    goto :goto_2

    .line 461
    :pswitch_1f
    const/16 v47, 0x84

    .line 462
    move/from16 v1, v47

    goto :goto_2

    .line 458
    :pswitch_20
    const/16 v47, 0x8a

    .line 459
    move/from16 v1, v47

    goto :goto_2

    .line 455
    :pswitch_21
    const/16 v47, 0x8c

    .line 456
    move/from16 v1, v47

    goto :goto_2

    .line 452
    :pswitch_22
    const/16 v47, 0x8c

    .line 453
    move/from16 v1, v47

    goto :goto_2

    .line 449
    :pswitch_23
    const/16 v47, 0x7e

    .line 450
    move/from16 v1, v47

    goto :goto_2

    .line 446
    :pswitch_24
    const/16 v47, 0x83

    .line 447
    move/from16 v1, v47

    goto :goto_2

    .line 443
    :pswitch_25
    const/16 v47, 0x1f

    .line 444
    move/from16 v1, v47

    goto :goto_2

    .line 440
    :pswitch_26
    const/16 v47, 0x81

    .line 441
    move/from16 v1, v47

    goto :goto_2

    .line 437
    :pswitch_27
    const/16 v47, 0xae

    .line 438
    move/from16 v1, v47

    goto :goto_2

    .line 434
    :pswitch_28
    const/16 v47, 0x86

    .line 435
    move/from16 v1, v47

    goto :goto_2

    .line 431
    :pswitch_29
    const/16 v47, 0xa8

    .line 432
    move/from16 v1, v47

    goto :goto_2

    .line 428
    :pswitch_2a
    const/16 v47, 0x8c

    .line 429
    move/from16 v1, v47

    goto :goto_2

    .line 425
    :pswitch_2b
    const/16 v47, 0x89

    .line 426
    move/from16 v1, v47

    goto :goto_2

    .line 422
    :pswitch_2c
    const/16 v47, 0x80

    .line 423
    move/from16 v1, v47

    goto :goto_2

    .line 419
    :pswitch_2d
    const/16 v47, 0x85

    .line 420
    move/from16 v1, v47

    .line 574
    .end local v47    # "id":I
    .local v1, "id":I
    :goto_2
    if-nez v1, :cond_2

    .line 575
    return v49

    .line 577
    :cond_2
    and-int/lit16 v0, v1, 0xff

    return v0

    :sswitch_data_0
    .sparse-switch
        -0x4f997a55 -> :sswitch_2d
        -0x4dd2db67 -> :sswitch_2c
        -0x4cd6ec4c -> :sswitch_2b
        -0x469e8c5b -> :sswitch_2a
        -0x3a424d97 -> :sswitch_29
        -0x37b1c2d0 -> :sswitch_28
        -0x368fa850 -> :sswitch_27
        -0x35323192 -> :sswitch_26
        -0x350448cc -> :sswitch_25
        -0x3330496f -> :sswitch_24
        -0x32dbb67d -> :sswitch_23
        -0x301acbba -> :sswitch_22
        -0x24459452 -> :sswitch_21
        -0x21ced359 -> :sswitch_20
        -0x12beda7d -> :sswitch_1f
        0xc8b -> :sswitch_1e
        0xd1d -> :sswitch_1d
        0xd25 -> :sswitch_1c
        0x18cc9 -> :sswitch_1b
        0x1a21b -> :sswitch_1a
        0x1a9a0 -> :sswitch_19
        0x1c1bb -> :sswitch_18
        0x1c727 -> :sswitch_17
        0x2e7b30 -> :sswitch_16
        0x2f8d39 -> :sswitch_15
        0x2f9501 -> :sswitch_14
        0x33c587 -> :sswitch_13
        0x364e9e -> :sswitch_12
        0x36758e -> :sswitch_11
        0x375194 -> :sswitch_10
        0x37b0c6 -> :sswitch_f
        0x58e7956 -> :sswitch_e
        0x59a58ff -> :sswitch_d
        0x5a0eebb -> :sswitch_c
        0x5a5a978 -> :sswitch_b
        0x5a73763 -> :sswitch_a
        0x5cb1923 -> :sswitch_9
        0x68b6f7b -> :sswitch_8
        0x693a6e6 -> :sswitch_7
        0x6bdcb31 -> :sswitch_6
        0x6da5f8d -> :sswitch_5
        0x1df56d39 -> :sswitch_4
        0x20a6f421 -> :sswitch_3
        0x35c3d12c -> :sswitch_2
        0x524f73d8 -> :sswitch_1
        0x5c13d641 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static stringToKeywordForJS(Ljava/lang/String;)I
    .locals 64
    .param p0, "name"    # Ljava/lang/String;

    .line 96
    move-object/from16 v0, p0

    const/16 v1, 0x85

    .line 97
    .local v1, "Id_break":I
    const/16 v2, 0x80

    .line 98
    .local v2, "Id_case":I
    const/16 v3, 0x86

    .line 99
    .local v3, "Id_continue":I
    const/16 v4, 0x81

    .line 100
    .local v4, "Id_default":I
    const/16 v5, 0x1f

    .line 101
    .local v5, "Id_delete":I
    const/16 v6, 0x83

    .line 102
    .local v6, "Id_do":I
    const/16 v7, 0x7e

    .line 103
    .local v7, "Id_else":I
    const/16 v8, 0x8c

    .line 104
    .local v8, "Id_export":I
    const/16 v9, 0x31

    .line 105
    .local v9, "Id_false":I
    const/16 v10, 0x84

    .line 106
    .local v10, "Id_for":I
    const/16 v11, 0x7a

    .line 107
    .local v11, "Id_function":I
    const/16 v12, 0x7d

    .line 108
    .local v12, "Id_if":I
    const/16 v13, 0x39

    .line 109
    .local v13, "Id_in":I
    const/16 v14, 0xa7

    .line 110
    .local v14, "Id_let":I
    const/16 v15, 0x1e

    .line 111
    .local v15, "Id_new":I
    const/16 v16, 0x2f

    .line 112
    .local v16, "Id_null":I
    const/16 v17, 0x4

    .line 113
    .local v17, "Id_return":I
    const/16 v18, 0x7f

    .line 114
    .local v18, "Id_switch":I
    const/16 v19, 0x30

    .line 115
    .local v19, "Id_this":I
    const/16 v20, 0x32

    .line 116
    .local v20, "Id_true":I
    const/16 v21, 0x20

    .line 117
    .local v21, "Id_typeof":I
    const/16 v22, 0x87

    .line 118
    .local v22, "Id_var":I
    const/16 v23, 0x8b

    .line 119
    .local v23, "Id_void":I
    const/16 v24, 0x82

    .line 120
    .local v24, "Id_while":I
    const/16 v25, 0x88

    .line 121
    .local v25, "Id_with":I
    const/16 v26, 0x4e

    .line 124
    .local v26, "Id_yield":I
    const/16 v27, 0x8c

    .line 125
    .local v27, "Id_abstract":I
    const/16 v28, 0x8c

    .line 126
    .local v28, "Id_boolean":I
    const/16 v29, 0x8c

    .line 127
    .local v29, "Id_byte":I
    const/16 v30, 0x89

    .line 128
    .local v30, "Id_catch":I
    const/16 v31, 0x8c

    .line 129
    .local v31, "Id_char":I
    const/16 v32, 0x8c

    .line 130
    .local v32, "Id_class":I
    const/16 v33, 0xa8

    .line 131
    .local v33, "Id_const":I
    const/16 v34, 0xae

    .line 132
    .local v34, "Id_debugger":I
    const/16 v35, 0x8c

    .line 133
    .local v35, "Id_double":I
    const/16 v36, 0x8c

    .line 134
    .local v36, "Id_enum":I
    const/16 v37, 0x8c

    .line 135
    .local v37, "Id_extends":I
    const/16 v38, 0x8c

    .line 136
    .local v38, "Id_final":I
    const/16 v39, 0x8a

    .line 137
    .local v39, "Id_finally":I
    const/16 v40, 0x8c

    .line 138
    .local v40, "Id_float":I
    const/16 v41, 0x8c

    .line 139
    .local v41, "Id_goto":I
    const/16 v42, 0x8c

    .line 140
    .local v42, "Id_implements":I
    const/16 v43, 0x8c

    .line 141
    .local v43, "Id_import":I
    const/16 v44, 0x3a

    .line 142
    .local v44, "Id_instanceof":I
    const/16 v45, 0x8c

    .line 143
    .local v45, "Id_int":I
    const/16 v46, 0x8c

    .line 144
    .local v46, "Id_interface":I
    const/16 v47, 0x8c

    .line 145
    .local v47, "Id_long":I
    const/16 v48, 0x8c

    .line 146
    .local v48, "Id_native":I
    const/16 v49, 0x8c

    .line 147
    .local v49, "Id_package":I
    const/16 v50, 0x8c

    .line 148
    .local v50, "Id_private":I
    const/16 v51, 0x8c

    .line 149
    .local v51, "Id_protected":I
    const/16 v52, 0x8c

    .line 150
    .local v52, "Id_public":I
    const/16 v53, 0x8c

    .line 151
    .local v53, "Id_short":I
    const/16 v54, 0x8c

    .line 152
    .local v54, "Id_static":I
    const/16 v55, 0x8c

    .line 153
    .local v55, "Id_super":I
    const/16 v56, 0x8c

    .line 154
    .local v56, "Id_synchronized":I
    const/16 v57, 0x37

    .line 155
    .local v57, "Id_throw":I
    const/16 v58, 0x8c

    .line 156
    .local v58, "Id_throws":I
    const/16 v59, 0x8c

    .line 157
    .local v59, "Id_transient":I
    const/16 v60, 0x5a

    .line 158
    .local v60, "Id_try":I
    const/16 v61, 0x8c

    .line 161
    .local v61, "Id_volatile":I
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v62

    const/16 v63, 0x0

    sparse-switch v62, :sswitch_data_0

    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .local v62, "Id_break":I
    goto/16 :goto_0

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_0
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "abstract"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x1a

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_1
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "default"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x3

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_2
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "function"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0xa

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_3
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string/jumbo v1, "transient"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x3a

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_4
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "instanceof"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x2b

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_5
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "debugger"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x21

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_6
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "interface"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x2d

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_7
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string/jumbo v1, "yield"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x19

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_8
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string/jumbo v1, "while"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x17

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_9
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string/jumbo v1, "throw"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x38

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_a
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string/jumbo v1, "super"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x36

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_b
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string/jumbo v1, "short"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x34

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_c
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "float"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x27

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_d
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "final"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x25

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_e
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "false"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x8

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_f
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "const"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x20

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_10
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "class"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x1f

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_11
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "catch"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x1d

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_12
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "break"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    move/from16 v1, v63

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_13
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "boolean"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x1b

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_14
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string/jumbo v1, "with"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x18

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_15
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string/jumbo v1, "void"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x16

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_16
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string/jumbo v1, "true"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x13

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_17
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string/jumbo v1, "this"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x12

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_18
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "null"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0xf

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_19
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "long"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x2e

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_1a
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "goto"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x28

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_1b
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "enum"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x23

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_1c
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "else"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x6

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_1d
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "char"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x1e

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_1e
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "case"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_1f
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "byte"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x1c

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_20
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string/jumbo v1, "var"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x15

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_21
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string/jumbo v1, "try"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x3b

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_22
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "new"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0xe

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_23
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "let"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0xd

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_24
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "int"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x2c

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_25
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "for"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x9

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_26
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "in"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0xc

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_27
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "if"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0xb

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_28
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "do"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x5

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_29
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string/jumbo v1, "private"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x31

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_2a
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "continue"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x2

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_2b
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string/jumbo v1, "protected"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x32

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_2c
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "package"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x30

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_2d
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "finally"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x26

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_2e
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string/jumbo v1, "typeof"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x14

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_2f
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string/jumbo v1, "throws"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x39

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_30
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string/jumbo v1, "switch"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x11

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_31
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string/jumbo v1, "static"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x35

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_32
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "implements"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x29

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_33
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string/jumbo v1, "return"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x10

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_34
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string/jumbo v1, "public"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x33

    goto/16 :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_35
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "native"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x2f

    goto :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_36
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "import"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x2a

    goto :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_37
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "export"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x7

    goto :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_38
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "extends"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x24

    goto :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_39
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "double"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x22

    goto :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_3a
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string v1, "delete"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x4

    goto :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_3b
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string/jumbo v1, "synchronized"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x37

    goto :goto_1

    .end local v62    # "Id_break":I
    .restart local v1    # "Id_break":I
    :sswitch_3c
    move/from16 v62, v1

    .end local v1    # "Id_break":I
    .restart local v62    # "Id_break":I
    const-string/jumbo v1, "volatile"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x3c

    goto :goto_1

    :cond_0
    :goto_0
    const/4 v1, -0x1

    :goto_1
    packed-switch v1, :pswitch_data_0

    .line 346
    const/4 v1, 0x0

    .local v1, "id":I
    goto/16 :goto_2

    .line 343
    .end local v1    # "id":I
    :pswitch_0
    const/16 v1, 0x8c

    .line 344
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 340
    .end local v1    # "id":I
    :pswitch_1
    const/16 v1, 0x5a

    .line 341
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 337
    .end local v1    # "id":I
    :pswitch_2
    const/16 v1, 0x8c

    .line 338
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 334
    .end local v1    # "id":I
    :pswitch_3
    const/16 v1, 0x8c

    .line 335
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 331
    .end local v1    # "id":I
    :pswitch_4
    const/16 v1, 0x37

    .line 332
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 328
    .end local v1    # "id":I
    :pswitch_5
    const/16 v1, 0x8c

    .line 329
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 325
    .end local v1    # "id":I
    :pswitch_6
    const/16 v1, 0x8c

    .line 326
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 322
    .end local v1    # "id":I
    :pswitch_7
    const/16 v1, 0x8c

    .line 323
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 319
    .end local v1    # "id":I
    :pswitch_8
    const/16 v1, 0x8c

    .line 320
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 316
    .end local v1    # "id":I
    :pswitch_9
    const/16 v1, 0x8c

    .line 317
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 313
    .end local v1    # "id":I
    :pswitch_a
    const/16 v1, 0x8c

    .line 314
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 310
    .end local v1    # "id":I
    :pswitch_b
    const/16 v1, 0x8c

    .line 311
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 307
    .end local v1    # "id":I
    :pswitch_c
    const/16 v1, 0x8c

    .line 308
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 304
    .end local v1    # "id":I
    :pswitch_d
    const/16 v1, 0x8c

    .line 305
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 301
    .end local v1    # "id":I
    :pswitch_e
    const/16 v1, 0x8c

    .line 302
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 298
    .end local v1    # "id":I
    :pswitch_f
    const/16 v1, 0x8c

    .line 299
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 295
    .end local v1    # "id":I
    :pswitch_10
    const/16 v1, 0x8c

    .line 296
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 292
    .end local v1    # "id":I
    :pswitch_11
    const/16 v1, 0x3a

    .line 293
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 289
    .end local v1    # "id":I
    :pswitch_12
    const/16 v1, 0x8c

    .line 290
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 286
    .end local v1    # "id":I
    :pswitch_13
    const/16 v1, 0x8c

    .line 287
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 283
    .end local v1    # "id":I
    :pswitch_14
    const/16 v1, 0x8c

    .line 284
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 280
    .end local v1    # "id":I
    :pswitch_15
    const/16 v1, 0x8c

    .line 281
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 277
    .end local v1    # "id":I
    :pswitch_16
    const/16 v1, 0x8a

    .line 278
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 274
    .end local v1    # "id":I
    :pswitch_17
    const/16 v1, 0x8c

    .line 275
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 271
    .end local v1    # "id":I
    :pswitch_18
    const/16 v1, 0x8c

    .line 272
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 268
    .end local v1    # "id":I
    :pswitch_19
    const/16 v1, 0x8c

    .line 269
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 265
    .end local v1    # "id":I
    :pswitch_1a
    const/16 v1, 0x8c

    .line 266
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 262
    .end local v1    # "id":I
    :pswitch_1b
    const/16 v1, 0xae

    .line 263
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 259
    .end local v1    # "id":I
    :pswitch_1c
    const/16 v1, 0xa8

    .line 260
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 256
    .end local v1    # "id":I
    :pswitch_1d
    const/16 v1, 0x8c

    .line 257
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 253
    .end local v1    # "id":I
    :pswitch_1e
    const/16 v1, 0x8c

    .line 254
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 250
    .end local v1    # "id":I
    :pswitch_1f
    const/16 v1, 0x89

    .line 251
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 247
    .end local v1    # "id":I
    :pswitch_20
    const/16 v1, 0x8c

    .line 248
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 244
    .end local v1    # "id":I
    :pswitch_21
    const/16 v1, 0x8c

    .line 245
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 241
    .end local v1    # "id":I
    :pswitch_22
    const/16 v1, 0x8c

    .line 242
    .restart local v1    # "id":I
    goto/16 :goto_2

    .line 238
    .end local v1    # "id":I
    :pswitch_23
    const/16 v1, 0x4e

    .line 239
    .restart local v1    # "id":I
    goto :goto_2

    .line 235
    .end local v1    # "id":I
    :pswitch_24
    const/16 v1, 0x88

    .line 236
    .restart local v1    # "id":I
    goto :goto_2

    .line 232
    .end local v1    # "id":I
    :pswitch_25
    const/16 v1, 0x82

    .line 233
    .restart local v1    # "id":I
    goto :goto_2

    .line 229
    .end local v1    # "id":I
    :pswitch_26
    const/16 v1, 0x8b

    .line 230
    .restart local v1    # "id":I
    goto :goto_2

    .line 226
    .end local v1    # "id":I
    :pswitch_27
    const/16 v1, 0x87

    .line 227
    .restart local v1    # "id":I
    goto :goto_2

    .line 223
    .end local v1    # "id":I
    :pswitch_28
    const/16 v1, 0x20

    .line 224
    .restart local v1    # "id":I
    goto :goto_2

    .line 220
    .end local v1    # "id":I
    :pswitch_29
    const/16 v1, 0x32

    .line 221
    .restart local v1    # "id":I
    goto :goto_2

    .line 217
    .end local v1    # "id":I
    :pswitch_2a
    const/16 v1, 0x30

    .line 218
    .restart local v1    # "id":I
    goto :goto_2

    .line 214
    .end local v1    # "id":I
    :pswitch_2b
    const/16 v1, 0x7f

    .line 215
    .restart local v1    # "id":I
    goto :goto_2

    .line 211
    .end local v1    # "id":I
    :pswitch_2c
    const/4 v1, 0x4

    .line 212
    .restart local v1    # "id":I
    goto :goto_2

    .line 208
    .end local v1    # "id":I
    :pswitch_2d
    const/16 v1, 0x2f

    .line 209
    .restart local v1    # "id":I
    goto :goto_2

    .line 205
    .end local v1    # "id":I
    :pswitch_2e
    const/16 v1, 0x1e

    .line 206
    .restart local v1    # "id":I
    goto :goto_2

    .line 202
    .end local v1    # "id":I
    :pswitch_2f
    const/16 v1, 0xa7

    .line 203
    .restart local v1    # "id":I
    goto :goto_2

    .line 199
    .end local v1    # "id":I
    :pswitch_30
    const/16 v1, 0x39

    .line 200
    .restart local v1    # "id":I
    goto :goto_2

    .line 196
    .end local v1    # "id":I
    :pswitch_31
    const/16 v1, 0x7d

    .line 197
    .restart local v1    # "id":I
    goto :goto_2

    .line 193
    .end local v1    # "id":I
    :pswitch_32
    const/16 v1, 0x7a

    .line 194
    .restart local v1    # "id":I
    goto :goto_2

    .line 190
    .end local v1    # "id":I
    :pswitch_33
    const/16 v1, 0x84

    .line 191
    .restart local v1    # "id":I
    goto :goto_2

    .line 187
    .end local v1    # "id":I
    :pswitch_34
    const/16 v1, 0x31

    .line 188
    .restart local v1    # "id":I
    goto :goto_2

    .line 184
    .end local v1    # "id":I
    :pswitch_35
    const/16 v1, 0x8c

    .line 185
    .restart local v1    # "id":I
    goto :goto_2

    .line 181
    .end local v1    # "id":I
    :pswitch_36
    const/16 v1, 0x7e

    .line 182
    .restart local v1    # "id":I
    goto :goto_2

    .line 178
    .end local v1    # "id":I
    :pswitch_37
    const/16 v1, 0x83

    .line 179
    .restart local v1    # "id":I
    goto :goto_2

    .line 175
    .end local v1    # "id":I
    :pswitch_38
    const/16 v1, 0x1f

    .line 176
    .restart local v1    # "id":I
    goto :goto_2

    .line 172
    .end local v1    # "id":I
    :pswitch_39
    const/16 v1, 0x81

    .line 173
    .restart local v1    # "id":I
    goto :goto_2

    .line 169
    .end local v1    # "id":I
    :pswitch_3a
    const/16 v1, 0x86

    .line 170
    .restart local v1    # "id":I
    goto :goto_2

    .line 166
    .end local v1    # "id":I
    :pswitch_3b
    const/16 v1, 0x80

    .line 167
    .restart local v1    # "id":I
    goto :goto_2

    .line 163
    .end local v1    # "id":I
    :pswitch_3c
    const/16 v1, 0x85

    .line 164
    .restart local v1    # "id":I
    nop

    .line 349
    :goto_2
    if-nez v1, :cond_1

    .line 350
    return v63

    .line 352
    :cond_1
    and-int/lit16 v0, v1, 0xff

    return v0

    :sswitch_data_0
    .sparse-switch
        -0x70890264 -> :sswitch_3c
        -0x576a7aec -> :sswitch_3b
        -0x4f997a55 -> :sswitch_3a
        -0x4f08842f -> :sswitch_39
        -0x4dd2db67 -> :sswitch_38
        -0x4cd6ec4c -> :sswitch_37
        -0x469e8c5b -> :sswitch_36
        -0x3ebdafe9 -> :sswitch_35
        -0x3a424d97 -> :sswitch_34
        -0x37b1c2d0 -> :sswitch_33
        -0x368fa850 -> :sswitch_32
        -0x35323192 -> :sswitch_31
        -0x350448cc -> :sswitch_30
        -0x341ec9b3 -> :sswitch_2f
        -0x3330496f -> :sswitch_2e
        -0x32dbb67d -> :sswitch_2d
        -0x301acbba -> :sswitch_2c
        -0x24459452 -> :sswitch_2b
        -0x21ced359 -> :sswitch_2a
        -0x12beda7d -> :sswitch_29
        0xc8b -> :sswitch_28
        0xd1d -> :sswitch_27
        0xd25 -> :sswitch_26
        0x18cc9 -> :sswitch_25
        0x197ef -> :sswitch_24
        0x1a21b -> :sswitch_23
        0x1a9a0 -> :sswitch_22
        0x1c1bb -> :sswitch_21
        0x1c727 -> :sswitch_20
        0x2e6108 -> :sswitch_1f
        0x2e7b30 -> :sswitch_1e
        0x2e9356 -> :sswitch_1d
        0x2f8d39 -> :sswitch_1c
        0x2f9501 -> :sswitch_1b
        0x308163 -> :sswitch_1a
        0x32c67c -> :sswitch_19
        0x33c587 -> :sswitch_18
        0x364e9e -> :sswitch_17
        0x36758e -> :sswitch_16
        0x375194 -> :sswitch_15
        0x37b0c6 -> :sswitch_14
        0x3db6c28 -> :sswitch_13
        0x59a58ff -> :sswitch_12
        0x5a0eebb -> :sswitch_11
        0x5a5a978 -> :sswitch_10
        0x5a73763 -> :sswitch_f
        0x5cb1923 -> :sswitch_e
        0x5cec176 -> :sswitch_d
        0x5d0225c -> :sswitch_c
        0x685847c -> :sswitch_b
        0x68b6f7b -> :sswitch_a
        0x693a6e6 -> :sswitch_9
        0x6bdcb31 -> :sswitch_8
        0x6da5f8d -> :sswitch_7
        0x1df56d39 -> :sswitch_6
        0x20a6f421 -> :sswitch_5
        0x35c3d12c -> :sswitch_4
        0x3ebfa28a -> :sswitch_3
        0x524f73d8 -> :sswitch_2
        0x5c13d641 -> :sswitch_1
        0x6749f022 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3c
        :pswitch_3b
        :pswitch_3a
        :pswitch_39
        :pswitch_38
        :pswitch_37
        :pswitch_36
        :pswitch_35
        :pswitch_34
        :pswitch_33
        :pswitch_32
        :pswitch_31
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private final substring(II)Ljava/lang/String;
    .locals 3
    .param p1, "beginIndex"    # I
    .param p2, "endIndex"    # I

    .line 2290
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceString:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 2291
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceString:Ljava/lang/String;

    invoke-virtual {v0, p1, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 2293
    :cond_0
    sub-int v0, p2, p1

    .line 2294
    .local v0, "count":I
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/mozilla/javascript/TokenStream;->sourceBuffer:[C

    invoke-direct {v1, v2, p1, v0}, Ljava/lang/String;-><init>([CII)V

    return-object v1
.end method

.method private ungetChar(I)V
    .locals 3
    .param p1, "c"    # I

    .line 2145
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->ungetCursor:I

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->ungetBuffer:[I

    iget v1, p0, Lorg/mozilla/javascript/TokenStream;->ungetCursor:I

    add-int/lit8 v1, v1, -0x1

    aget v0, v0, v1

    const/16 v1, 0xa

    if-ne v0, v1, :cond_0

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 2146
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->ungetBuffer:[I

    iget v1, p0, Lorg/mozilla/javascript/TokenStream;->ungetCursor:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/mozilla/javascript/TokenStream;->ungetCursor:I

    aput p1, v0, v1

    .line 2147
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->cursor:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->cursor:I

    .line 2148
    return-void
.end method

.method private ungetCharIgnoreLineEnd(I)V
    .locals 3
    .param p1, "c"    # I

    .line 2240
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->ungetBuffer:[I

    iget v1, p0, Lorg/mozilla/javascript/TokenStream;->ungetCursor:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/mozilla/javascript/TokenStream;->ungetCursor:I

    aput p1, v0, v1

    .line 2241
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->cursor:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->cursor:I

    .line 2242
    return-void
.end method

.method private ungetTemplateLiteralChar(I)V
    .locals 2
    .param p1, "c"    # I

    .line 1624
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/TokenStream;->ungetCharIgnoreLineEnd(I)V

    .line 1625
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->rawString:Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/mozilla/javascript/TokenStream;->rawString:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 1626
    return-void
.end method


# virtual methods
.method final eof()Z
    .locals 1

    .line 646
    iget-boolean v0, p0, Lorg/mozilla/javascript/TokenStream;->hitEOF:Z

    return v0
.end method

.method final getAndResetCurrentComment()Ljava/lang/String;
    .locals 5

    .line 2428
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceString:Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 2429
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->isMarkingComment()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 2430
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceString:Ljava/lang/String;

    iget v1, p0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    iget v2, p0, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 2432
    :cond_1
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->isMarkingComment()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 2433
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/mozilla/javascript/TokenStream;->commentPrefix:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 2434
    .local v0, "comment":Ljava/lang/StringBuilder;
    iget-object v1, p0, Lorg/mozilla/javascript/TokenStream;->sourceBuffer:[C

    iget v2, p0, Lorg/mozilla/javascript/TokenStream;->commentCursor:I

    invoke-virtual {p0}, Lorg/mozilla/javascript/TokenStream;->getTokenLength()I

    move-result v3

    iget-object v4, p0, Lorg/mozilla/javascript/TokenStream;->commentPrefix:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v3, v4

    invoke-virtual {v0, v1, v2, v3}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    .line 2435
    const/4 v1, -0x1

    iput v1, p0, Lorg/mozilla/javascript/TokenStream;->commentCursor:I

    .line 2436
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method final getBigInt()Ljava/math/BigInteger;
    .locals 1

    .line 626
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->bigInt:Ljava/math/BigInteger;

    return-object v0
.end method

.method public getCommentType()Lorg/mozilla/javascript/Token$CommentType;
    .locals 1

    .line 2409
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->commentType:Lorg/mozilla/javascript/Token$CommentType;

    return-object v0
.end method

.method public getCursor()I
    .locals 1

    .line 2385
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->cursor:I

    return v0
.end method

.method getFirstXMLToken()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1857
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->xmlOpenTagsCount:I

    .line 1858
    iput-boolean v0, p0, Lorg/mozilla/javascript/TokenStream;->xmlIsAttribute:Z

    .line 1859
    iput-boolean v0, p0, Lorg/mozilla/javascript/TokenStream;->xmlIsTagContent:Z

    .line 1860
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->canUngetChar()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, -0x1

    return v0

    .line 1861
    :cond_0
    const/16 v0, 0x3c

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/TokenStream;->ungetChar(I)V

    .line 1862
    invoke-virtual {p0}, Lorg/mozilla/javascript/TokenStream;->getNextXMLToken()I

    move-result v0

    return v0
.end method

.method public getLength()I
    .locals 2

    .line 2458
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    iget v1, p0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public getLine()Ljava/lang/String;
    .locals 5

    .line 2299
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceCursor:I

    .line 2300
    .local v0, "lineEnd":I
    iget v1, p0, Lorg/mozilla/javascript/TokenStream;->lineEndChar:I

    const/4 v2, -0x1

    if-ltz v1, :cond_0

    .line 2302
    add-int/2addr v0, v2

    .line 2303
    iget v1, p0, Lorg/mozilla/javascript/TokenStream;->lineEndChar:I

    const/16 v2, 0xa

    if-ne v1, v2, :cond_3

    add-int/lit8 v1, v0, -0x1

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/TokenStream;->charAt(I)I

    move-result v1

    const/16 v2, 0xd

    if-ne v1, v2, :cond_3

    .line 2304
    add-int/lit8 v0, v0, -0x1

    goto :goto_2

    .line 2308
    :cond_0
    iget v1, p0, Lorg/mozilla/javascript/TokenStream;->lineStart:I

    sub-int v1, v0, v1

    .line 2310
    .local v1, "lineLength":I
    :goto_0
    iget v3, p0, Lorg/mozilla/javascript/TokenStream;->lineStart:I

    add-int/2addr v3, v1

    invoke-direct {p0, v3}, Lorg/mozilla/javascript/TokenStream;->charAt(I)I

    move-result v3

    .line 2311
    .local v3, "c":I
    if-eq v3, v2, :cond_2

    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->isJSLineTerminator(I)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 2312
    goto :goto_1

    .line 2309
    .end local v3    # "c":I
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 2315
    :cond_2
    :goto_1
    iget v2, p0, Lorg/mozilla/javascript/TokenStream;->lineStart:I

    add-int v0, v2, v1

    .line 2317
    .end local v1    # "lineLength":I
    :cond_3
    :goto_2
    iget v1, p0, Lorg/mozilla/javascript/TokenStream;->lineStart:I

    invoke-direct {p0, v1, v0}, Lorg/mozilla/javascript/TokenStream;->substring(II)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method final getLine(I[I)Ljava/lang/String;
    .locals 10
    .param p1, "position"    # I
    .param p2, "linep"    # [I

    .line 2321
    if-ltz p1, :cond_a

    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->cursor:I

    if-gt p1, v0, :cond_a

    .line 2322
    array-length v0, p2

    const/4 v1, 0x2

    if-ne v0, v1, :cond_9

    .line 2323
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->cursor:I

    iget v1, p0, Lorg/mozilla/javascript/TokenStream;->ungetCursor:I

    add-int/2addr v0, v1

    sub-int/2addr v0, p1

    .line 2324
    .local v0, "delta":I
    iget v1, p0, Lorg/mozilla/javascript/TokenStream;->sourceCursor:I

    .line 2325
    .local v1, "cur":I
    if-le v0, v1, :cond_0

    .line 2327
    const/4 v2, 0x0

    return-object v2

    .line 2330
    :cond_0
    const/4 v2, 0x0

    .local v2, "end":I
    const/4 v3, 0x0

    .line 2331
    .local v3, "lines":I
    :goto_0
    if-lez v0, :cond_4

    .line 2332
    if-lez v1, :cond_3

    .line 2333
    add-int/lit8 v4, v1, -0x1

    invoke-direct {p0, v4}, Lorg/mozilla/javascript/TokenStream;->charAt(I)I

    move-result v4

    .line 2334
    .local v4, "c":I
    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->isJSLineTerminator(I)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 2335
    const/16 v5, 0xa

    if-ne v4, v5, :cond_1

    add-int/lit8 v5, v1, -0x2

    invoke-direct {p0, v5}, Lorg/mozilla/javascript/TokenStream;->charAt(I)I

    move-result v5

    const/16 v6, 0xd

    if-ne v5, v6, :cond_1

    .line 2337
    add-int/lit8 v0, v0, -0x1

    .line 2338
    add-int/lit8 v1, v1, -0x1

    .line 2340
    :cond_1
    add-int/lit8 v3, v3, 0x1

    .line 2341
    add-int/lit8 v2, v1, -0x1

    .line 2331
    .end local v4    # "c":I
    :cond_2
    add-int/lit8 v0, v0, -0x1

    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    .line 2332
    :cond_3
    new-instance v4, Ljava/lang/AssertionError;

    invoke-direct {v4}, Ljava/lang/AssertionError;-><init>()V

    throw v4

    .line 2345
    :cond_4
    const/4 v4, 0x0

    .local v4, "start":I
    const/4 v5, 0x0

    .line 2346
    .local v5, "offset":I
    :goto_1
    if-lez v1, :cond_6

    .line 2347
    add-int/lit8 v6, v1, -0x1

    invoke-direct {p0, v6}, Lorg/mozilla/javascript/TokenStream;->charAt(I)I

    move-result v6

    .line 2348
    .local v6, "c":I
    invoke-static {v6}, Lorg/mozilla/javascript/ScriptRuntime;->isJSLineTerminator(I)Z

    move-result v7

    if-eqz v7, :cond_5

    .line 2349
    move v4, v1

    .line 2350
    goto :goto_2

    .line 2346
    .end local v6    # "c":I
    :cond_5
    add-int/lit8 v1, v1, -0x1

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 2353
    :cond_6
    :goto_2
    iget v6, p0, Lorg/mozilla/javascript/TokenStream;->lineno:I

    sub-int/2addr v6, v3

    iget v7, p0, Lorg/mozilla/javascript/TokenStream;->lineEndChar:I

    const/4 v8, 0x0

    const/4 v9, 0x1

    if-ltz v7, :cond_7

    move v7, v9

    goto :goto_3

    :cond_7
    move v7, v8

    :goto_3
    add-int/2addr v6, v7

    aput v6, p2, v8

    .line 2354
    aput v5, p2, v9

    .line 2355
    if-nez v3, :cond_8

    .line 2356
    invoke-virtual {p0}, Lorg/mozilla/javascript/TokenStream;->getLine()Ljava/lang/String;

    move-result-object v6

    return-object v6

    .line 2358
    :cond_8
    invoke-direct {p0, v4, v2}, Lorg/mozilla/javascript/TokenStream;->substring(II)Ljava/lang/String;

    move-result-object v6

    return-object v6

    .line 2322
    .end local v0    # "delta":I
    .end local v1    # "cur":I
    .end local v2    # "end":I
    .end local v3    # "lines":I
    .end local v4    # "start":I
    .end local v5    # "offset":I
    :cond_9
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 2321
    :cond_a
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0
.end method

.method public getLineno()I
    .locals 1

    .line 606
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->lineno:I

    return v0
.end method

.method getNextXMLToken()I
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1866
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->lastLineEnd:I

    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->tokenStartLastLineEnd:I

    .line 1867
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->lineno:I

    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->tokenStartLineno:I

    .line 1868
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->cursor:I

    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 1869
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    .line 1871
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v1

    .local v1, "c":I
    :goto_0
    const-string v2, "msg.XML.bad.form"

    const/4 v3, 0x0

    const/4 v4, -0x1

    if-eq v1, v4, :cond_6

    .line 1872
    iget-boolean v5, p0, Lorg/mozilla/javascript/TokenStream;->xmlIsTagContent:Z

    const/16 v6, 0x9f

    const/4 v7, 0x1

    if-eqz v5, :cond_1

    .line 1873
    sparse-switch v1, :sswitch_data_0

    .line 1908
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1909
    iput-boolean v0, p0, Lorg/mozilla/javascript/TokenStream;->xmlIsAttribute:Z

    goto :goto_1

    .line 1889
    :sswitch_0
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/TokenStream;->ungetChar(I)V

    .line 1890
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getStringFromBuffer()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/javascript/TokenStream;->string:Ljava/lang/String;

    .line 1891
    return v6

    .line 1875
    :sswitch_1
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1876
    iput-boolean v0, p0, Lorg/mozilla/javascript/TokenStream;->xmlIsTagContent:Z

    .line 1877
    iput-boolean v0, p0, Lorg/mozilla/javascript/TokenStream;->xmlIsAttribute:Z

    .line 1878
    goto :goto_1

    .line 1898
    :sswitch_2
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1899
    iput-boolean v7, p0, Lorg/mozilla/javascript/TokenStream;->xmlIsAttribute:Z

    .line 1900
    goto :goto_1

    .line 1880
    :sswitch_3
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1881
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->peekChar()I

    move-result v2

    const/16 v3, 0x3e

    if-ne v2, v3, :cond_0

    .line 1882
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v1

    .line 1883
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1884
    iput-boolean v0, p0, Lorg/mozilla/javascript/TokenStream;->xmlIsTagContent:Z

    .line 1885
    iget v2, p0, Lorg/mozilla/javascript/TokenStream;->xmlOpenTagsCount:I

    sub-int/2addr v2, v7

    iput v2, p0, Lorg/mozilla/javascript/TokenStream;->xmlOpenTagsCount:I

    goto :goto_1

    .line 1894
    :sswitch_4
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1895
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/TokenStream;->readQuotedString(I)Z

    move-result v2

    if-nez v2, :cond_0

    return v4

    .line 1905
    :sswitch_5
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1906
    nop

    .line 1913
    :cond_0
    :goto_1
    iget-boolean v2, p0, Lorg/mozilla/javascript/TokenStream;->xmlIsTagContent:Z

    if-nez v2, :cond_5

    iget v2, p0, Lorg/mozilla/javascript/TokenStream;->xmlOpenTagsCount:I

    if-nez v2, :cond_5

    .line 1914
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getStringFromBuffer()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/javascript/TokenStream;->string:Ljava/lang/String;

    .line 1915
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceCursor:I

    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->cursor:I

    .line 1916
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->cursor:I

    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 1917
    const/16 v0, 0xa2

    return v0

    .line 1920
    :cond_1
    sparse-switch v1, :sswitch_data_1

    .line 2006
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    goto/16 :goto_2

    .line 2002
    :sswitch_6
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/TokenStream;->ungetChar(I)V

    .line 2003
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getStringFromBuffer()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/javascript/TokenStream;->string:Ljava/lang/String;

    .line 2004
    return v6

    .line 1922
    :sswitch_7
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1923
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->peekChar()I

    move-result v1

    .line 1924
    sparse-switch v1, :sswitch_data_2

    .line 1996
    iput-boolean v7, p0, Lorg/mozilla/javascript/TokenStream;->xmlIsTagContent:Z

    .line 1997
    iget v2, p0, Lorg/mozilla/javascript/TokenStream;->xmlOpenTagsCount:I

    add-int/2addr v2, v7

    iput v2, p0, Lorg/mozilla/javascript/TokenStream;->xmlOpenTagsCount:I

    .line 1998
    goto/16 :goto_2

    .line 1976
    :sswitch_8
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v1

    .line 1977
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1978
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->readPI()Z

    move-result v2

    if-nez v2, :cond_5

    return v4

    .line 1982
    :sswitch_9
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v1

    .line 1983
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1984
    iget v5, p0, Lorg/mozilla/javascript/TokenStream;->xmlOpenTagsCount:I

    if-nez v5, :cond_2

    .line 1986
    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    .line 1987
    iput-object v3, p0, Lorg/mozilla/javascript/TokenStream;->string:Ljava/lang/String;

    .line 1988
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v0, v2}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;)V

    .line 1989
    return v4

    .line 1991
    :cond_2
    iput-boolean v7, p0, Lorg/mozilla/javascript/TokenStream;->xmlIsTagContent:Z

    .line 1992
    iget v2, p0, Lorg/mozilla/javascript/TokenStream;->xmlOpenTagsCount:I

    sub-int/2addr v2, v7

    iput v2, p0, Lorg/mozilla/javascript/TokenStream;->xmlOpenTagsCount:I

    .line 1993
    goto/16 :goto_2

    .line 1926
    :sswitch_a
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v1

    .line 1927
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1928
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->peekChar()I

    move-result v1

    .line 1929
    sparse-switch v1, :sswitch_data_3

    .line 1971
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->readEntity()Z

    move-result v2

    if-nez v2, :cond_5

    return v4

    .line 1946
    :sswitch_b
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v1

    .line 1947
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1948
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v5

    const/16 v6, 0x43

    if-ne v5, v6, :cond_3

    .line 1949
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v5

    const/16 v7, 0x44

    if-ne v5, v7, :cond_3

    .line 1950
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v5

    const/16 v8, 0x41

    if-ne v5, v8, :cond_3

    .line 1951
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v5

    const/16 v9, 0x54

    if-ne v5, v9, :cond_3

    .line 1952
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v5

    if-ne v5, v8, :cond_3

    .line 1953
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v5

    const/16 v10, 0x5b

    if-ne v5, v10, :cond_3

    .line 1954
    invoke-direct {p0, v6}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1955
    invoke-direct {p0, v7}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1956
    invoke-direct {p0, v8}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1957
    invoke-direct {p0, v9}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1958
    invoke-direct {p0, v8}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1959
    invoke-direct {p0, v10}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1960
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->readCDATA()Z

    move-result v2

    if-nez v2, :cond_5

    return v4

    .line 1964
    :cond_3
    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    .line 1965
    iput-object v3, p0, Lorg/mozilla/javascript/TokenStream;->string:Ljava/lang/String;

    .line 1966
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v0, v2}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;)V

    .line 1967
    return v4

    .line 1931
    :sswitch_c
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v1

    .line 1932
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1933
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v1

    .line 1934
    const/16 v5, 0x2d

    if-ne v1, v5, :cond_4

    .line 1935
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1936
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->readXmlComment()Z

    move-result v2

    if-nez v2, :cond_5

    return v4

    .line 1939
    :cond_4
    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    .line 1940
    iput-object v3, p0, Lorg/mozilla/javascript/TokenStream;->string:Ljava/lang/String;

    .line 1941
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v0, v2}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;)V

    .line 1942
    return v4

    .line 1871
    :cond_5
    :goto_2
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v1

    goto/16 :goto_0

    .line 2012
    .end local v1    # "c":I
    :cond_6
    iget v1, p0, Lorg/mozilla/javascript/TokenStream;->cursor:I

    iput v1, p0, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 2013
    iput v0, p0, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    .line 2014
    iput-object v3, p0, Lorg/mozilla/javascript/TokenStream;->string:Ljava/lang/String;

    .line 2015
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v0, v2}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;)V

    .line 2016
    return v4

    nop

    :sswitch_data_0
    .sparse-switch
        0x9 -> :sswitch_5
        0xa -> :sswitch_5
        0xd -> :sswitch_5
        0x20 -> :sswitch_5
        0x22 -> :sswitch_4
        0x27 -> :sswitch_4
        0x2f -> :sswitch_3
        0x3d -> :sswitch_2
        0x3e -> :sswitch_1
        0x7b -> :sswitch_0
    .end sparse-switch

    :sswitch_data_1
    .sparse-switch
        0x3c -> :sswitch_7
        0x7b -> :sswitch_6
    .end sparse-switch

    :sswitch_data_2
    .sparse-switch
        0x21 -> :sswitch_a
        0x2f -> :sswitch_9
        0x3f -> :sswitch_8
    .end sparse-switch

    :sswitch_data_3
    .sparse-switch
        0x2d -> :sswitch_c
        0x5b -> :sswitch_b
    .end sparse-switch
.end method

.method final getNumber()D
    .locals 2

    .line 622
    iget-wide v0, p0, Lorg/mozilla/javascript/TokenStream;->number:D

    return-wide v0
.end method

.method public getOffset()I
    .locals 2

    .line 2255
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceCursor:I

    iget v1, p0, Lorg/mozilla/javascript/TokenStream;->lineStart:I

    sub-int/2addr v0, v1

    .line 2256
    .local v0, "n":I
    iget v1, p0, Lorg/mozilla/javascript/TokenStream;->lineEndChar:I

    if-ltz v1, :cond_0

    .line 2257
    add-int/lit8 v0, v0, -0x1

    .line 2259
    :cond_0
    return v0
.end method

.method public getPosition()I
    .locals 1

    .line 2453
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    return v0
.end method

.method final getQuoteChar()C
    .locals 1

    .line 618
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->quoteChar:I

    int-to-char v0, v0

    return v0
.end method

.method getRawString()Ljava/lang/String;
    .locals 1

    .line 1580
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->rawString:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-nez v0, :cond_0

    .line 1581
    const-string v0, ""

    return-object v0

    .line 1583
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->rawString:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method final getSourceString()Ljava/lang/String;
    .locals 1

    .line 601
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->sourceString:Ljava/lang/String;

    return-object v0
.end method

.method final getString()Ljava/lang/String;
    .locals 1

    .line 614
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->string:Ljava/lang/String;

    return-object v0
.end method

.method final getToken()I
    .locals 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 655
    move-object/from16 v1, p0

    :cond_0
    invoke-direct {v1}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .line 656
    .local v0, "c":I
    const/4 v2, 0x0

    const/4 v3, -0x1

    const/4 v4, 0x1

    if-ne v0, v3, :cond_1

    .line 657
    iget v3, v1, Lorg/mozilla/javascript/TokenStream;->lastLineEnd:I

    iput v3, v1, Lorg/mozilla/javascript/TokenStream;->tokenStartLastLineEnd:I

    .line 658
    iget v3, v1, Lorg/mozilla/javascript/TokenStream;->lineno:I

    iput v3, v1, Lorg/mozilla/javascript/TokenStream;->tokenStartLineno:I

    .line 659
    iget v3, v1, Lorg/mozilla/javascript/TokenStream;->cursor:I

    sub-int/2addr v3, v4

    iput v3, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 660
    iget v3, v1, Lorg/mozilla/javascript/TokenStream;->cursor:I

    iput v3, v1, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 661
    return v2

    .line 662
    :cond_1
    const/16 v5, 0xa

    if-ne v0, v5, :cond_2

    .line 663
    iput-boolean v2, v1, Lorg/mozilla/javascript/TokenStream;->dirtyLine:Z

    .line 664
    iget v2, v1, Lorg/mozilla/javascript/TokenStream;->lastLineEnd:I

    iput v2, v1, Lorg/mozilla/javascript/TokenStream;->tokenStartLastLineEnd:I

    .line 665
    iget v2, v1, Lorg/mozilla/javascript/TokenStream;->lineno:I

    iput v2, v1, Lorg/mozilla/javascript/TokenStream;->tokenStartLineno:I

    .line 666
    iget v2, v1, Lorg/mozilla/javascript/TokenStream;->cursor:I

    sub-int/2addr v2, v4

    iput v2, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 667
    iget v2, v1, Lorg/mozilla/javascript/TokenStream;->cursor:I

    iput v2, v1, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 668
    return v4

    .line 669
    :cond_2
    invoke-static {v0}, Lorg/mozilla/javascript/TokenStream;->isJSSpace(I)Z

    move-result v6

    if-nez v6, :cond_0

    .line 670
    const/16 v6, 0x2d

    if-eq v0, v6, :cond_3

    .line 671
    iput-boolean v4, v1, Lorg/mozilla/javascript/TokenStream;->dirtyLine:Z

    .line 678
    :cond_3
    iget v7, v1, Lorg/mozilla/javascript/TokenStream;->lastLineEnd:I

    iput v7, v1, Lorg/mozilla/javascript/TokenStream;->tokenStartLastLineEnd:I

    .line 679
    iget v7, v1, Lorg/mozilla/javascript/TokenStream;->lineno:I

    iput v7, v1, Lorg/mozilla/javascript/TokenStream;->tokenStartLineno:I

    .line 680
    iget v7, v1, Lorg/mozilla/javascript/TokenStream;->cursor:I

    sub-int/2addr v7, v4

    iput v7, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 681
    iget v7, v1, Lorg/mozilla/javascript/TokenStream;->cursor:I

    iput v7, v1, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 683
    const/16 v7, 0x40

    if-ne v0, v7, :cond_4

    const/16 v2, 0xa1

    return v2

    .line 688
    :cond_4
    const/4 v7, 0x0

    .line 689
    .local v7, "isUnicodeEscapeStart":Z
    const/16 v8, 0x5f

    const/16 v9, 0x75

    const/16 v10, 0x5c

    if-ne v0, v10, :cond_6

    .line 690
    invoke-direct {v1}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .line 691
    if-ne v0, v9, :cond_5

    .line 692
    const/4 v11, 0x1

    .line 693
    .local v11, "identifierStart":Z
    const/4 v7, 0x1

    .line 694
    iput v2, v1, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    goto :goto_2

    .line 696
    .end local v11    # "identifierStart":Z
    :cond_5
    const/4 v11, 0x0

    .line 697
    .restart local v11    # "identifierStart":Z
    invoke-direct {v1, v0}, Lorg/mozilla/javascript/TokenStream;->ungetChar(I)V

    .line 698
    const/16 v0, 0x5c

    goto :goto_2

    .line 701
    .end local v11    # "identifierStart":Z
    :cond_6
    invoke-static {v0}, Ljava/lang/Character;->isUnicodeIdentifierStart(I)Z

    move-result v11

    if-nez v11, :cond_8

    const/16 v11, 0x24

    if-eq v0, v11, :cond_8

    if-ne v0, v8, :cond_7

    goto :goto_0

    :cond_7
    move v11, v2

    goto :goto_1

    :cond_8
    :goto_0
    move v11, v4

    .line 702
    .restart local v11    # "identifierStart":Z
    :goto_1
    if-eqz v11, :cond_9

    .line 703
    iput v2, v1, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    .line 704
    invoke-direct {v1, v0}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 708
    :cond_9
    :goto_2
    const/4 v12, 0x4

    const-string v13, "msg.invalid.escape"

    const/16 v14, 0xc8

    if-eqz v11, :cond_1f

    .line 709
    move v2, v7

    .line 711
    .local v2, "containsEscape":Z
    :goto_3
    if-eqz v7, :cond_11

    .line 718
    const/4 v4, 0x0

    .line 719
    .local v4, "escapeVal":I
    const/16 v5, 0x7b

    invoke-direct {v1, v5}, Lorg/mozilla/javascript/TokenStream;->matchTemplateLiteralChar(I)Z

    move-result v5

    if-eqz v5, :cond_d

    .line 721
    :cond_a
    invoke-direct {v1}, Lorg/mozilla/javascript/TokenStream;->getTemplateLiteralChar()I

    move-result v0

    .line 723
    const/16 v5, 0x7d

    if-ne v0, v5, :cond_b

    .line 724
    goto :goto_4

    .line 726
    :cond_b
    invoke-static {v0, v4}, Lorg/mozilla/javascript/Kit;->xDigitToInt(II)I

    move-result v4

    .line 727
    if-gez v4, :cond_a

    .line 728
    nop

    .line 732
    :goto_4
    if-ltz v4, :cond_c

    const v5, 0x10ffff

    if-le v4, v5, :cond_f

    .line 733
    :cond_c
    iget-object v5, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v5, v13}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 734
    goto :goto_7

    .line 737
    :cond_d
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_5
    if-eq v5, v12, :cond_f

    .line 738
    invoke-direct {v1}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .line 739
    invoke-static {v0, v4}, Lorg/mozilla/javascript/Kit;->xDigitToInt(II)I

    move-result v4

    .line 741
    if-gez v4, :cond_e

    .line 742
    iget-object v6, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v6, v13}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 743
    goto :goto_6

    .line 737
    :cond_e
    add-int/lit8 v5, v5, 0x1

    goto :goto_5

    .line 747
    .end local v5    # "i":I
    :cond_f
    :goto_6
    if-gez v4, :cond_10

    .line 748
    iget-object v5, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v5, v13}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;)V

    .line 749
    return v3

    .line 751
    :cond_10
    invoke-direct {v1, v4}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 752
    const/4 v7, 0x0

    .line 753
    .end local v4    # "escapeVal":I
    goto :goto_3

    .line 754
    :cond_11
    invoke-direct {v1}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .line 755
    if-ne v0, v10, :cond_13

    .line 756
    invoke-direct {v1}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .line 757
    if-ne v0, v9, :cond_12

    .line 758
    const/4 v7, 0x1

    .line 759
    const/4 v2, 0x1

    goto :goto_3

    .line 761
    :cond_12
    iget-object v4, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    const-string v5, "msg.illegal.character"

    invoke-virtual {v4, v5, v0}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;I)V

    .line 762
    return v3

    .line 765
    :cond_13
    if-eq v0, v3, :cond_15

    const v4, 0xfeff

    if-eq v0, v4, :cond_15

    .line 767
    invoke-static {v0}, Ljava/lang/Character;->isUnicodeIdentifierPart(I)Z

    move-result v4

    if-nez v4, :cond_14

    const/16 v4, 0x24

    if-eq v0, v4, :cond_14

    .line 768
    goto :goto_7

    .line 770
    :cond_14
    invoke-direct {v1, v0}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    goto :goto_3

    .line 774
    :cond_15
    :goto_7
    invoke-direct {v1, v0}, Lorg/mozilla/javascript/TokenStream;->ungetChar(I)V

    .line 776
    invoke-direct {v1}, Lorg/mozilla/javascript/TokenStream;->getStringFromBuffer()Ljava/lang/String;

    move-result-object v4

    .line 777
    .local v4, "str":Ljava/lang/String;
    if-eqz v2, :cond_17

    iget-object v5, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    iget-object v5, v5, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    .line 778
    invoke-virtual {v5}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v5

    if-lt v5, v14, :cond_16

    goto :goto_8

    .line 806
    :cond_16
    iget-object v5, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    iget-object v5, v5, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    .line 808
    invoke-virtual {v5}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v5

    iget-object v6, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    .line 809
    invoke-virtual {v6}, Lorg/mozilla/javascript/Parser;->inUseStrictDirective()Z

    move-result v6

    .line 806
    invoke-static {v4, v5, v6}, Lorg/mozilla/javascript/TokenStream;->isKeyword(Ljava/lang/String;IZ)Z

    move-result v5

    if-eqz v5, :cond_1d

    .line 812
    invoke-static {v4}, Lorg/mozilla/javascript/TokenStream;->convertLastCharToHex(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_a

    .line 783
    :cond_17
    :goto_8
    iget-object v5, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    iget-object v5, v5, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    .line 786
    invoke-virtual {v5}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v5

    iget-object v6, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    .line 787
    invoke-virtual {v6}, Lorg/mozilla/javascript/Parser;->inUseStrictDirective()Z

    move-result v6

    .line 784
    invoke-static {v4, v5, v6}, Lorg/mozilla/javascript/TokenStream;->stringToKeyword(Ljava/lang/String;IZ)I

    move-result v5

    .line 788
    .local v5, "result":I
    if-eqz v5, :cond_1d

    .line 789
    const/16 v6, 0xa7

    if-eq v5, v6, :cond_18

    const/16 v6, 0x4e

    if-ne v5, v6, :cond_1a

    :cond_18
    iget-object v6, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    iget-object v6, v6, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    .line 790
    invoke-virtual {v6}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v6

    const/16 v8, 0xaa

    if-ge v6, v8, :cond_1a

    .line 792
    const/16 v6, 0xa7

    if-ne v5, v6, :cond_19

    const-string v6, "let"

    goto :goto_9

    :cond_19
    const-string/jumbo v6, "yield"

    :goto_9
    iput-object v6, v1, Lorg/mozilla/javascript/TokenStream;->string:Ljava/lang/String;

    .line 793
    const/16 v5, 0x2c

    .line 797
    :cond_1a
    invoke-direct {v1, v4}, Lorg/mozilla/javascript/TokenStream;->internString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v1, Lorg/mozilla/javascript/TokenStream;->string:Ljava/lang/String;

    .line 798
    const/16 v6, 0x8c

    if-eq v5, v6, :cond_1b

    .line 799
    return v5

    .line 800
    :cond_1b
    iget-object v6, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    iget-object v6, v6, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v6}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v6

    if-lt v6, v14, :cond_1c

    .line 801
    return v5

    .line 802
    :cond_1c
    iget-object v6, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    iget-object v6, v6, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v6}, Lorg/mozilla/javascript/CompilerEnvirons;->isReservedKeywordAsIdentifier()Z

    move-result v6

    if-nez v6, :cond_1d

    .line 803
    return v5

    .line 806
    .end local v5    # "result":I
    :cond_1d
    nop

    .line 815
    :goto_a
    if-eqz v2, :cond_1e

    iget-object v5, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    iget-object v5, v5, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    .line 816
    invoke-virtual {v5}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v5

    if-lt v5, v14, :cond_1e

    .line 817
    invoke-static {v4}, Lorg/mozilla/javascript/TokenStream;->isValidIdentifierName(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1e

    .line 818
    iget-object v5, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v5, v13}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 819
    return v3

    .line 822
    :cond_1e
    invoke-direct {v1, v4}, Lorg/mozilla/javascript/TokenStream;->internString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v1, Lorg/mozilla/javascript/TokenStream;->string:Ljava/lang/String;

    .line 823
    const/16 v3, 0x2c

    return v3

    .line 827
    .end local v2    # "containsEscape":Z
    .end local v4    # "str":Ljava/lang/String;
    :cond_1f
    invoke-static {v0}, Lorg/mozilla/javascript/TokenStream;->isDigit(I)Z

    move-result v15

    move/from16 v16, v8

    const/16 v8, 0x78

    move/from16 v17, v12

    const/16 v12, 0x2e

    if-nez v15, :cond_63

    if-ne v0, v12, :cond_20

    invoke-direct {v1}, Lorg/mozilla/javascript/TokenStream;->peekChar()I

    move-result v15

    invoke-static {v15}, Lorg/mozilla/javascript/TokenStream;->isDigit(I)Z

    move-result v15

    if-eqz v15, :cond_20

    goto/16 :goto_16

    .line 967
    :cond_20
    const/16 v15, 0x22

    if-eq v0, v15, :cond_53

    const/16 v15, 0x27

    if-ne v0, v15, :cond_21

    goto/16 :goto_e

    .line 1135
    :cond_21
    const/16 v2, 0x23

    const/16 v8, 0xaf

    if-ne v0, v2, :cond_22

    iget v2, v1, Lorg/mozilla/javascript/TokenStream;->cursor:I

    if-ne v2, v4, :cond_22

    .line 1137
    invoke-direct {v1}, Lorg/mozilla/javascript/TokenStream;->peekChar()I

    move-result v2

    const/16 v13, 0x21

    if-ne v2, v13, :cond_22

    iget-object v2, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    iget-boolean v2, v2, Lorg/mozilla/javascript/Parser;->calledByCompileFunction:Z

    if-nez v2, :cond_22

    .line 1140
    invoke-direct {v1}, Lorg/mozilla/javascript/TokenStream;->skipLine()V

    .line 1141
    return v8

    .line 1144
    :cond_22
    const/16 v2, 0x2a

    const/16 v13, 0x3e

    const/16 v15, 0x3d

    sparse-switch v0, :sswitch_data_0

    .line 1394
    iget-object v2, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    const-string v4, "msg.illegal.character"

    invoke-virtual {v2, v4, v0}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;I)V

    .line 1395
    return v3

    .line 1358
    :sswitch_0
    const/16 v2, 0x1b

    return v2

    .line 1154
    :sswitch_1
    return v16

    .line 1197
    :sswitch_2
    const/16 v2, 0x7c

    invoke-direct {v1, v2}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_24

    .line 1198
    invoke-direct {v1, v15}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_23

    const/16 v2, 0x65

    return v2

    .line 1199
    :cond_23
    return v9

    .line 1200
    :cond_24
    invoke-direct {v1, v15}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_25

    .line 1201
    const/16 v2, 0x64

    return v2

    .line 1203
    :cond_25
    const/16 v2, 0x9

    return v2

    .line 1152
    :sswitch_3
    const/16 v2, 0x5e

    return v2

    .line 1391
    :sswitch_4
    const/16 v2, 0xb4

    return v2

    .line 1207
    :sswitch_5
    invoke-direct {v1, v15}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_26

    .line 1208
    const/16 v2, 0x66

    return v2

    .line 1210
    :cond_26
    return v5

    .line 1150
    :sswitch_6
    const/16 v2, 0x5d

    return v2

    .line 1148
    :sswitch_7
    return v10

    .line 1162
    :sswitch_8
    iget-object v2, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    iget-object v2, v2, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v2}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v2

    if-lt v2, v14, :cond_2a

    .line 1163
    invoke-direct {v1}, Lorg/mozilla/javascript/TokenStream;->peekChar()I

    move-result v2

    if-ne v2, v12, :cond_28

    .line 1165
    invoke-direct {v1}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    .line 1166
    invoke-direct {v1}, Lorg/mozilla/javascript/TokenStream;->peekChar()I

    move-result v2

    invoke-static {v2}, Lorg/mozilla/javascript/TokenStream;->isDigit(I)Z

    move-result v2

    if-nez v2, :cond_27

    .line 1167
    const/16 v2, 0xba

    return v2

    .line 1169
    :cond_27
    invoke-direct {v1, v12}, Lorg/mozilla/javascript/TokenStream;->ungetChar(I)V

    goto :goto_b

    .line 1170
    :cond_28
    const/16 v2, 0x3f

    invoke-direct {v1, v2}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_2a

    .line 1171
    invoke-direct {v1, v15}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_29

    .line 1172
    const/16 v2, 0x72

    return v2

    .line 1174
    :cond_29
    const/16 v2, 0xb9

    return v2

    .line 1177
    :cond_2a
    :goto_b
    const/16 v2, 0x73

    return v2

    .line 1271
    :sswitch_9
    invoke-direct {v1, v13}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_2e

    .line 1272
    invoke-direct {v1, v13}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_2c

    .line 1273
    invoke-direct {v1, v15}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_2b

    .line 1274
    const/16 v2, 0x6b

    return v2

    .line 1276
    :cond_2b
    const/16 v2, 0x14

    return v2

    .line 1278
    :cond_2c
    invoke-direct {v1, v15}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_2d

    .line 1279
    const/16 v2, 0x6a

    return v2

    .line 1281
    :cond_2d
    const/16 v2, 0x13

    return v2

    .line 1283
    :cond_2e
    invoke-direct {v1, v15}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_2f

    .line 1284
    const/16 v2, 0x11

    return v2

    .line 1286
    :cond_2f
    const/16 v2, 0x10

    return v2

    .line 1223
    :sswitch_a
    invoke-direct {v1, v15}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_31

    .line 1224
    invoke-direct {v1, v15}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_30

    .line 1225
    const/16 v2, 0x33

    return v2

    .line 1227
    :cond_30
    const/16 v2, 0xc

    return v2

    .line 1228
    :cond_31
    invoke-direct {v1, v13}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_32

    .line 1229
    const/16 v2, 0xb2

    return v2

    .line 1231
    :cond_32
    const/16 v2, 0x63

    return v2

    .line 1245
    :sswitch_b
    const/16 v2, 0x21

    invoke-direct {v1, v2}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_35

    .line 1246
    invoke-direct {v1, v6}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_34

    .line 1247
    invoke-direct {v1, v6}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_33

    .line 1248
    iget v2, v1, Lorg/mozilla/javascript/TokenStream;->lastLineEnd:I

    iput v2, v1, Lorg/mozilla/javascript/TokenStream;->tokenStartLastLineEnd:I

    .line 1249
    iget v2, v1, Lorg/mozilla/javascript/TokenStream;->lineno:I

    iput v2, v1, Lorg/mozilla/javascript/TokenStream;->tokenStartLineno:I

    .line 1250
    iget v2, v1, Lorg/mozilla/javascript/TokenStream;->cursor:I

    add-int/lit8 v2, v2, -0x4

    iput v2, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 1251
    invoke-direct {v1}, Lorg/mozilla/javascript/TokenStream;->skipLine()V

    .line 1252
    sget-object v2, Lorg/mozilla/javascript/Token$CommentType;->HTML:Lorg/mozilla/javascript/Token$CommentType;

    iput-object v2, v1, Lorg/mozilla/javascript/TokenStream;->commentType:Lorg/mozilla/javascript/Token$CommentType;

    .line 1253
    return v8

    .line 1255
    :cond_33
    invoke-direct {v1, v6}, Lorg/mozilla/javascript/TokenStream;->ungetCharIgnoreLineEnd(I)V

    .line 1257
    :cond_34
    const/16 v2, 0x21

    invoke-direct {v1, v2}, Lorg/mozilla/javascript/TokenStream;->ungetCharIgnoreLineEnd(I)V

    .line 1259
    :cond_35
    const/16 v2, 0x3c

    invoke-direct {v1, v2}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_37

    .line 1260
    invoke-direct {v1, v15}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_36

    .line 1261
    const/16 v2, 0x69

    return v2

    .line 1263
    :cond_36
    const/16 v2, 0x12

    return v2

    .line 1265
    :cond_37
    invoke-direct {v1, v15}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_38

    .line 1266
    const/16 v2, 0xf

    return v2

    .line 1268
    :cond_38
    const/16 v2, 0xe

    return v2

    .line 1146
    :sswitch_c
    const/16 v2, 0x5b

    return v2

    .line 1179
    :sswitch_d
    const/16 v2, 0x3a

    invoke-direct {v1, v2}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_39

    .line 1180
    const/16 v2, 0x9e

    return v2

    .line 1182
    :cond_39
    const/16 v2, 0x74

    return v2

    .line 1303
    :sswitch_e
    invoke-direct {v1}, Lorg/mozilla/javascript/TokenStream;->markCommentStart()V

    .line 1305
    const/16 v5, 0x2f

    invoke-direct {v1, v5}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v5

    if-eqz v5, :cond_3a

    .line 1306
    iget v2, v1, Lorg/mozilla/javascript/TokenStream;->lastLineEnd:I

    iput v2, v1, Lorg/mozilla/javascript/TokenStream;->tokenStartLastLineEnd:I

    .line 1307
    iget v2, v1, Lorg/mozilla/javascript/TokenStream;->lineno:I

    iput v2, v1, Lorg/mozilla/javascript/TokenStream;->tokenStartLineno:I

    .line 1308
    iget v2, v1, Lorg/mozilla/javascript/TokenStream;->cursor:I

    add-int/lit8 v2, v2, -0x2

    iput v2, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 1309
    invoke-direct {v1}, Lorg/mozilla/javascript/TokenStream;->skipLine()V

    .line 1310
    sget-object v2, Lorg/mozilla/javascript/Token$CommentType;->LINE:Lorg/mozilla/javascript/Token$CommentType;

    iput-object v2, v1, Lorg/mozilla/javascript/TokenStream;->commentType:Lorg/mozilla/javascript/Token$CommentType;

    .line 1311
    return v8

    .line 1314
    :cond_3a
    invoke-direct {v1, v2}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v5

    if-eqz v5, :cond_40

    .line 1315
    const/4 v5, 0x0

    .line 1316
    .local v5, "lookForSlash":Z
    iget v6, v1, Lorg/mozilla/javascript/TokenStream;->lastLineEnd:I

    iput v6, v1, Lorg/mozilla/javascript/TokenStream;->tokenStartLastLineEnd:I

    .line 1317
    iget v6, v1, Lorg/mozilla/javascript/TokenStream;->lineno:I

    iput v6, v1, Lorg/mozilla/javascript/TokenStream;->tokenStartLineno:I

    .line 1318
    iget v6, v1, Lorg/mozilla/javascript/TokenStream;->cursor:I

    add-int/lit8 v6, v6, -0x2

    iput v6, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 1319
    invoke-direct {v1, v2}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v6

    if-eqz v6, :cond_3b

    .line 1320
    const/4 v5, 0x1

    .line 1321
    sget-object v6, Lorg/mozilla/javascript/Token$CommentType;->JSDOC:Lorg/mozilla/javascript/Token$CommentType;

    iput-object v6, v1, Lorg/mozilla/javascript/TokenStream;->commentType:Lorg/mozilla/javascript/Token$CommentType;

    goto :goto_c

    .line 1323
    :cond_3b
    sget-object v6, Lorg/mozilla/javascript/Token$CommentType;->BLOCK_COMMENT:Lorg/mozilla/javascript/Token$CommentType;

    iput-object v6, v1, Lorg/mozilla/javascript/TokenStream;->commentType:Lorg/mozilla/javascript/Token$CommentType;

    .line 1326
    :cond_3c
    :goto_c
    invoke-direct {v1}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .line 1327
    if-ne v0, v3, :cond_3d

    .line 1328
    iget v2, v1, Lorg/mozilla/javascript/TokenStream;->cursor:I

    sub-int/2addr v2, v4

    iput v2, v1, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 1329
    iget-object v2, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    const-string v3, "msg.unterminated.comment"

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;)V

    .line 1330
    return v8

    .line 1331
    :cond_3d
    if-ne v0, v2, :cond_3e

    .line 1332
    const/4 v5, 0x1

    goto :goto_c

    .line 1333
    :cond_3e
    const/16 v6, 0x2f

    if-ne v0, v6, :cond_3f

    .line 1334
    if-eqz v5, :cond_3c

    .line 1335
    iget v2, v1, Lorg/mozilla/javascript/TokenStream;->sourceCursor:I

    iput v2, v1, Lorg/mozilla/javascript/TokenStream;->cursor:I

    .line 1336
    iget v2, v1, Lorg/mozilla/javascript/TokenStream;->cursor:I

    iput v2, v1, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 1337
    return v8

    .line 1340
    :cond_3f
    const/4 v5, 0x0

    .line 1341
    iget v6, v1, Lorg/mozilla/javascript/TokenStream;->cursor:I

    iput v6, v1, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    goto :goto_c

    .line 1346
    .end local v5    # "lookForSlash":Z
    :cond_40
    invoke-direct {v1, v15}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_41

    .line 1347
    const/16 v2, 0x6f

    return v2

    .line 1349
    :cond_41
    const/16 v2, 0x18

    return v2

    .line 1184
    :sswitch_f
    invoke-direct {v1, v12}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_43

    .line 1185
    iget-object v2, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    iget-object v2, v2, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v2}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v2

    const/16 v3, 0xb4

    if-lt v2, v3, :cond_42

    .line 1186
    invoke-direct {v1, v12}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_42

    .line 1187
    const/16 v2, 0xb8

    return v2

    .line 1189
    :cond_42
    const/16 v2, 0x9d

    return v2

    .line 1190
    :cond_43
    const/16 v2, 0x28

    invoke-direct {v1, v2}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_44

    .line 1191
    const/16 v2, 0xa0

    return v2

    .line 1193
    :cond_44
    const/16 v2, 0x79

    return v2

    .line 1370
    :sswitch_10
    invoke-direct {v1, v15}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_45

    .line 1371
    const/16 v0, 0x6d

    goto :goto_d

    .line 1372
    :cond_45
    invoke-direct {v1, v6}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_47

    .line 1373
    iget-boolean v2, v1, Lorg/mozilla/javascript/TokenStream;->dirtyLine:Z

    if-nez v2, :cond_46

    .line 1376
    invoke-direct {v1, v13}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_46

    .line 1377
    const-string v2, "--"

    invoke-direct {v1, v2}, Lorg/mozilla/javascript/TokenStream;->markCommentStart(Ljava/lang/String;)V

    .line 1378
    invoke-direct {v1}, Lorg/mozilla/javascript/TokenStream;->skipLine()V

    .line 1379
    sget-object v2, Lorg/mozilla/javascript/Token$CommentType;->HTML:Lorg/mozilla/javascript/Token$CommentType;

    iput-object v2, v1, Lorg/mozilla/javascript/TokenStream;->commentType:Lorg/mozilla/javascript/Token$CommentType;

    .line 1380
    return v8

    .line 1383
    :cond_46
    const/16 v0, 0x78

    goto :goto_d

    .line 1385
    :cond_47
    const/16 v0, 0x16

    .line 1387
    :goto_d
    iput-boolean v4, v1, Lorg/mozilla/javascript/TokenStream;->dirtyLine:Z

    .line 1388
    return v0

    .line 1160
    :sswitch_11
    const/16 v2, 0x62

    return v2

    .line 1361
    :sswitch_12
    invoke-direct {v1, v15}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_48

    .line 1362
    const/16 v2, 0x6c

    return v2

    .line 1363
    :cond_48
    const/16 v2, 0x2b

    invoke-direct {v1, v2}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_49

    .line 1364
    const/16 v2, 0x77

    return v2

    .line 1366
    :cond_49
    const/16 v2, 0x15

    return v2

    .line 1289
    :sswitch_13
    iget-object v3, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    iget-object v3, v3, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v3}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v3

    if-lt v3, v14, :cond_4b

    .line 1290
    invoke-direct {v1, v2}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_4b

    .line 1291
    invoke-direct {v1, v15}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_4a

    .line 1292
    const/16 v2, 0x71

    return v2

    .line 1294
    :cond_4a
    const/16 v2, 0x51

    return v2

    .line 1297
    :cond_4b
    invoke-direct {v1, v15}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_4c

    .line 1298
    const/16 v2, 0x6e

    return v2

    .line 1300
    :cond_4c
    const/16 v2, 0x17

    return v2

    .line 1158
    :sswitch_14
    const/16 v2, 0x61

    return v2

    .line 1156
    :sswitch_15
    const/16 v2, 0x60

    return v2

    .line 1213
    :sswitch_16
    const/16 v2, 0x26

    invoke-direct {v1, v2}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_4e

    .line 1214
    invoke-direct {v1, v15}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_4d

    const/16 v2, 0x68

    return v2

    .line 1215
    :cond_4d
    const/16 v2, 0x76

    return v2

    .line 1216
    :cond_4e
    invoke-direct {v1, v15}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_4f

    .line 1217
    const/16 v2, 0x67

    return v2

    .line 1219
    :cond_4f
    const/16 v2, 0xb

    return v2

    .line 1352
    :sswitch_17
    invoke-direct {v1, v15}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_50

    .line 1353
    const/16 v2, 0x70

    return v2

    .line 1355
    :cond_50
    const/16 v2, 0x19

    return v2

    .line 1235
    :sswitch_18
    invoke-direct {v1, v15}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_52

    .line 1236
    invoke-direct {v1, v15}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_51

    .line 1237
    const/16 v2, 0x34

    return v2

    .line 1239
    :cond_51
    const/16 v2, 0xd

    return v2

    .line 1241
    :cond_52
    const/16 v2, 0x1a

    return v2

    .line 973
    :cond_53
    :goto_e
    iput v0, v1, Lorg/mozilla/javascript/TokenStream;->quoteChar:I

    .line 974
    iput v2, v1, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    .line 976
    invoke-direct {v1, v2}, Lorg/mozilla/javascript/TokenStream;->getCharIgnoreLineEnd(Z)I

    move-result v0

    .line 978
    :goto_f
    iget v4, v1, Lorg/mozilla/javascript/TokenStream;->quoteChar:I

    if-eq v0, v4, :cond_62

    .line 979
    const/4 v4, 0x0

    .line 980
    .local v4, "unterminated":Z
    if-ne v0, v3, :cond_54

    .line 981
    const/4 v4, 0x1

    goto :goto_10

    .line 982
    :cond_54
    if-ne v0, v5, :cond_55

    .line 983
    iget v6, v1, Lorg/mozilla/javascript/TokenStream;->lineEndChar:I

    sparse-switch v6, :sswitch_data_1

    goto :goto_10

    .line 991
    :sswitch_19
    iget v0, v1, Lorg/mozilla/javascript/TokenStream;->lineEndChar:I

    .line 992
    goto :goto_10

    .line 986
    :sswitch_1a
    const/4 v4, 0x1

    .line 987
    nop

    .line 998
    :cond_55
    :goto_10
    if-eqz v4, :cond_56

    .line 999
    invoke-direct {v1, v0}, Lorg/mozilla/javascript/TokenStream;->ungetCharIgnoreLineEnd(I)V

    .line 1000
    iget v2, v1, Lorg/mozilla/javascript/TokenStream;->cursor:I

    iput v2, v1, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 1001
    iget-object v2, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    const-string v5, "msg.unterminated.string.lit"

    invoke-virtual {v2, v5}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;)V

    .line 1002
    return v3

    .line 1005
    :cond_56
    if-ne v0, v10, :cond_61

    .line 1009
    invoke-direct {v1}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .line 1010
    sparse-switch v0, :sswitch_data_2

    .line 1106
    const/16 v6, 0x30

    if-gt v6, v0, :cond_61

    const/16 v9, 0x38

    if-ge v0, v9, :cond_61

    .line 1107
    add-int/lit8 v10, v0, -0x30

    .line 1108
    .local v10, "val":I
    invoke-direct {v1}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .line 1109
    if-gt v6, v0, :cond_60

    if-ge v0, v9, :cond_60

    .line 1110
    mul-int/lit8 v15, v10, 0x8

    add-int/2addr v15, v0

    add-int/lit8 v10, v15, -0x30

    .line 1111
    invoke-direct {v1}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .line 1112
    if-gt v6, v0, :cond_60

    if-ge v0, v9, :cond_60

    const/16 v9, 0x1f

    if-gt v10, v9, :cond_60

    .line 1115
    mul-int/lit8 v9, v10, 0x8

    add-int/2addr v9, v0

    add-int/lit8 v10, v9, -0x30

    .line 1116
    invoke-direct {v1}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    goto/16 :goto_14

    .line 1081
    .end local v10    # "val":I
    :sswitch_1b
    invoke-direct {v1}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .line 1082
    invoke-static {v0, v2}, Lorg/mozilla/javascript/Kit;->xDigitToInt(II)I

    move-result v6

    .line 1083
    .local v6, "escapeVal":I
    if-gez v6, :cond_57

    .line 1084
    invoke-direct {v1, v8}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1085
    goto :goto_f

    .line 1087
    :cond_57
    move v15, v0

    .line 1088
    .local v15, "c1":I
    invoke-direct {v1}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .line 1089
    invoke-static {v0, v6}, Lorg/mozilla/javascript/Kit;->xDigitToInt(II)I

    move-result v6

    .line 1090
    if-gez v6, :cond_58

    .line 1091
    invoke-direct {v1, v8}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1092
    invoke-direct {v1, v15}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1093
    goto :goto_f

    .line 1096
    :cond_58
    move v0, v6

    .line 1097
    goto/16 :goto_15

    .line 1030
    .end local v6    # "escapeVal":I
    .end local v15    # "c1":I
    :sswitch_1c
    const/16 v0, 0xb

    .line 1031
    goto/16 :goto_15

    .line 1037
    :sswitch_1d
    iget v6, v1, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    .line 1038
    .local v6, "escapeStart":I
    invoke-direct {v1, v9}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1039
    const/4 v15, 0x0

    .line 1040
    .local v15, "escapeVal":I
    const/16 v9, 0x7b

    invoke-direct {v1, v9}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v9

    if-eqz v9, :cond_5c

    .line 1042
    :goto_11
    invoke-direct {v1}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .line 1044
    const/16 v9, 0x7d

    if-ne v0, v9, :cond_59

    .line 1045
    invoke-direct {v1, v0}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1046
    goto :goto_12

    .line 1048
    :cond_59
    invoke-static {v0, v15}, Lorg/mozilla/javascript/Kit;->xDigitToInt(II)I

    move-result v15

    .line 1049
    if-gez v15, :cond_5b

    .line 1050
    nop

    .line 1055
    :goto_12
    if-ltz v15, :cond_5a

    const v9, 0x10ffff

    if-le v15, v9, :cond_5f

    .line 1056
    :cond_5a
    iget-object v9, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v9, v13}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 1057
    const/16 v9, 0x75

    goto/16 :goto_f

    .line 1052
    :cond_5b
    invoke-direct {v1, v0}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    goto :goto_11

    .line 1060
    :cond_5c
    const/4 v9, 0x0

    .local v9, "i":I
    :goto_13
    move/from16 v10, v17

    if-eq v9, v10, :cond_5f

    .line 1061
    invoke-direct {v1}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .line 1062
    invoke-static {v0, v15}, Lorg/mozilla/javascript/Kit;->xDigitToInt(II)I

    move-result v15

    .line 1063
    if-gez v15, :cond_5e

    .line 1064
    iget-object v10, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    iget-object v10, v10, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v10}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v10

    if-lt v10, v14, :cond_5d

    .line 1066
    iget-object v10, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v10, v13}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 978
    .end local v4    # "unterminated":Z
    .end local v6    # "escapeStart":I
    .end local v9    # "i":I
    .end local v15    # "escapeVal":I
    :cond_5d
    const/16 v9, 0x75

    const/16 v10, 0x5c

    const/16 v17, 0x4

    goto/16 :goto_f

    .line 1070
    .restart local v4    # "unterminated":Z
    .restart local v6    # "escapeStart":I
    .restart local v9    # "i":I
    .restart local v15    # "escapeVal":I
    :cond_5e
    invoke-direct {v1, v0}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1060
    add-int/lit8 v9, v9, 0x1

    const/16 v10, 0x5c

    const/16 v17, 0x4

    goto :goto_13

    .line 1075
    .end local v9    # "i":I
    :cond_5f
    iput v6, v1, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    .line 1076
    move v0, v15

    .line 1077
    goto :goto_15

    .line 1024
    .end local v6    # "escapeStart":I
    .end local v15    # "escapeVal":I
    :sswitch_1e
    const/16 v0, 0x9

    .line 1025
    goto :goto_15

    .line 1021
    :sswitch_1f
    const/16 v0, 0xd

    .line 1022
    goto :goto_15

    .line 1018
    :sswitch_20
    const/16 v0, 0xa

    .line 1019
    goto :goto_15

    .line 1015
    :sswitch_21
    const/16 v0, 0xc

    .line 1016
    goto :goto_15

    .line 1012
    :sswitch_22
    const/16 v0, 0x8

    .line 1013
    goto :goto_15

    .line 1102
    :sswitch_23
    invoke-direct {v1}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .line 1103
    const/16 v9, 0x75

    const/16 v10, 0x5c

    const/16 v17, 0x4

    goto/16 :goto_f

    .line 1119
    .restart local v10    # "val":I
    :cond_60
    :goto_14
    invoke-direct {v1, v0}, Lorg/mozilla/javascript/TokenStream;->ungetChar(I)V

    .line 1120
    move v0, v10

    .line 1124
    .end local v10    # "val":I
    :cond_61
    :goto_15
    invoke-direct {v1, v0}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1125
    invoke-direct {v1, v2}, Lorg/mozilla/javascript/TokenStream;->getChar(Z)I

    move-result v0

    .line 1126
    .end local v4    # "unterminated":Z
    const/16 v9, 0x75

    const/16 v10, 0x5c

    const/16 v17, 0x4

    goto/16 :goto_f

    .line 1128
    :cond_62
    invoke-direct {v1}, Lorg/mozilla/javascript/TokenStream;->getStringFromBuffer()Ljava/lang/String;

    move-result-object v2

    .line 1129
    .local v2, "str":Ljava/lang/String;
    invoke-direct {v1, v2}, Lorg/mozilla/javascript/TokenStream;->internString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v1, Lorg/mozilla/javascript/TokenStream;->string:Ljava/lang/String;

    .line 1130
    iget v3, v1, Lorg/mozilla/javascript/TokenStream;->sourceCursor:I

    iput v3, v1, Lorg/mozilla/javascript/TokenStream;->cursor:I

    .line 1131
    iget v3, v1, Lorg/mozilla/javascript/TokenStream;->cursor:I

    iput v3, v1, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 1132
    return v12

    .line 828
    .end local v2    # "str":Ljava/lang/String;
    :cond_63
    :goto_16
    iput v2, v1, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    .line 829
    const/16 v9, 0xa

    .line 830
    .local v9, "base":I
    iput-boolean v2, v1, Lorg/mozilla/javascript/TokenStream;->isBinary:Z

    iput-boolean v2, v1, Lorg/mozilla/javascript/TokenStream;->isOctal:Z

    iput-boolean v2, v1, Lorg/mozilla/javascript/TokenStream;->isOldOctal:Z

    iput-boolean v2, v1, Lorg/mozilla/javascript/TokenStream;->isHex:Z

    .line 831
    iget-object v10, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    iget-object v10, v10, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v10}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v10

    if-lt v10, v14, :cond_64

    move v10, v4

    goto :goto_17

    :cond_64
    move v10, v2

    .line 833
    .local v10, "es6":Z
    :goto_17
    const/16 v13, 0x30

    if-ne v0, v13, :cond_6c

    .line 834
    invoke-direct {v1}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .line 835
    if-eq v0, v8, :cond_6b

    const/16 v8, 0x58

    if-ne v0, v8, :cond_65

    goto :goto_18

    .line 839
    :cond_65
    if-eqz v10, :cond_67

    const/16 v8, 0x6f

    if-eq v0, v8, :cond_66

    const/16 v8, 0x4f

    if-ne v0, v8, :cond_67

    .line 840
    :cond_66
    const/16 v9, 0x8

    .line 841
    iput-boolean v4, v1, Lorg/mozilla/javascript/TokenStream;->isOctal:Z

    .line 842
    invoke-direct {v1}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    goto :goto_19

    .line 843
    :cond_67
    if-eqz v10, :cond_69

    const/16 v8, 0x62

    if-eq v0, v8, :cond_68

    const/16 v8, 0x42

    if-ne v0, v8, :cond_69

    .line 844
    :cond_68
    const/4 v9, 0x2

    .line 845
    iput-boolean v4, v1, Lorg/mozilla/javascript/TokenStream;->isBinary:Z

    .line 846
    invoke-direct {v1}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    goto :goto_19

    .line 847
    :cond_69
    invoke-static {v0}, Lorg/mozilla/javascript/TokenStream;->isDigit(I)Z

    move-result v8

    if-eqz v8, :cond_6a

    .line 848
    const/16 v9, 0x8

    .line 849
    iput-boolean v4, v1, Lorg/mozilla/javascript/TokenStream;->isOldOctal:Z

    goto :goto_19

    .line 851
    :cond_6a
    const/16 v13, 0x30

    invoke-direct {v1, v13}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    goto :goto_19

    .line 836
    :cond_6b
    :goto_18
    const/16 v9, 0x10

    .line 837
    iput-boolean v4, v1, Lorg/mozilla/javascript/TokenStream;->isHex:Z

    .line 838
    invoke-direct {v1}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .line 855
    :cond_6c
    :goto_19
    iget v4, v1, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    .line 856
    .local v4, "emptyDetector":I
    const/4 v8, -0x2

    const-string v13, "msg.caught.nfe"

    if-eq v9, v5, :cond_71

    const/16 v14, 0x10

    if-eq v9, v14, :cond_71

    const/16 v14, 0x8

    if-ne v9, v14, :cond_6d

    iget-boolean v14, v1, Lorg/mozilla/javascript/TokenStream;->isOldOctal:Z

    if-eqz v14, :cond_71

    :cond_6d
    const/4 v14, 0x2

    if-ne v9, v14, :cond_6e

    goto :goto_1c

    .line 863
    :cond_6e
    :goto_1a
    invoke-static {v0}, Lorg/mozilla/javascript/TokenStream;->isDigit(I)Z

    move-result v14

    if-eqz v14, :cond_72

    .line 865
    const/16 v14, 0x38

    if-lt v0, v14, :cond_70

    .line 872
    iget-object v15, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    if-ne v0, v14, :cond_6f

    const-string v14, "8"

    goto :goto_1b

    :cond_6f
    const-string v14, "9"

    :goto_1b
    const-string v2, "msg.bad.octal.literal"

    invoke-virtual {v15, v2, v14}, Lorg/mozilla/javascript/Parser;->addWarning(Ljava/lang/String;Ljava/lang/String;)V

    .line 873
    const/16 v9, 0xa

    .line 875
    invoke-direct {v1, v9, v0}, Lorg/mozilla/javascript/TokenStream;->readDigits(II)I

    move-result v0

    .line 876
    if-ne v0, v8, :cond_72

    .line 877
    iget-object v2, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v2, v13}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;)V

    .line 878
    return v3

    .line 882
    :cond_70
    invoke-direct {v1, v0}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 883
    invoke-direct {v1}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    const/4 v2, 0x0

    goto :goto_1a

    .line 857
    :cond_71
    :goto_1c
    invoke-direct {v1, v9, v0}, Lorg/mozilla/javascript/TokenStream;->readDigits(II)I

    move-result v0

    .line 858
    if-ne v0, v8, :cond_72

    .line 859
    iget-object v2, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v2, v13}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;)V

    .line 860
    return v3

    .line 886
    :cond_72
    iget v2, v1, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    if-ne v2, v4, :cond_74

    iget-boolean v2, v1, Lorg/mozilla/javascript/TokenStream;->isBinary:Z

    if-nez v2, :cond_73

    iget-boolean v2, v1, Lorg/mozilla/javascript/TokenStream;->isOctal:Z

    if-nez v2, :cond_73

    iget-boolean v2, v1, Lorg/mozilla/javascript/TokenStream;->isHex:Z

    if-eqz v2, :cond_74

    .line 887
    :cond_73
    iget-object v2, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v2, v13}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;)V

    .line 888
    return v3

    .line 891
    :cond_74
    const/4 v2, 0x1

    .line 892
    .local v2, "isInteger":Z
    const/4 v14, 0x0

    .line 894
    .local v14, "isBigInt":Z
    if-eqz v10, :cond_75

    const/16 v15, 0x6e

    if-ne v0, v15, :cond_75

    .line 895
    const/4 v14, 0x1

    .line 896
    invoke-direct {v1}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    move v8, v2

    move v2, v0

    goto/16 :goto_1e

    .line 897
    :cond_75
    if-ne v9, v5, :cond_7e

    if-eq v0, v12, :cond_76

    const/16 v15, 0x65

    if-eq v0, v15, :cond_76

    const/16 v15, 0x45

    if-ne v0, v15, :cond_7e

    .line 898
    :cond_76
    const/4 v2, 0x0

    .line 899
    if-ne v0, v12, :cond_77

    .line 900
    const/4 v2, 0x0

    .line 901
    invoke-direct {v1, v0}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 902
    invoke-direct {v1}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .line 903
    invoke-direct {v1, v9, v0}, Lorg/mozilla/javascript/TokenStream;->readDigits(II)I

    move-result v0

    .line 904
    if-ne v0, v8, :cond_77

    .line 905
    iget-object v5, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v5, v13}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;)V

    .line 906
    return v3

    .line 909
    :cond_77
    const/16 v12, 0x65

    if-eq v0, v12, :cond_79

    const/16 v12, 0x45

    if-ne v0, v12, :cond_78

    goto :goto_1d

    :cond_78
    move v8, v2

    move v2, v0

    goto :goto_1e

    .line 910
    :cond_79
    :goto_1d
    const/4 v2, 0x0

    .line 911
    invoke-direct {v1, v0}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 912
    invoke-direct {v1}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .line 913
    const/16 v12, 0x2b

    if-eq v0, v12, :cond_7a

    if-ne v0, v6, :cond_7b

    .line 914
    :cond_7a
    invoke-direct {v1, v0}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 915
    invoke-direct {v1}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v0

    .line 917
    :cond_7b
    invoke-static {v0}, Lorg/mozilla/javascript/TokenStream;->isDigit(I)Z

    move-result v12

    if-nez v12, :cond_7c

    .line 918
    iget-object v5, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    const-string v6, "msg.missing.exponent"

    invoke-virtual {v5, v6}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;)V

    .line 919
    return v3

    .line 921
    :cond_7c
    invoke-direct {v1, v9, v0}, Lorg/mozilla/javascript/TokenStream;->readDigits(II)I

    move-result v0

    .line 922
    if-ne v0, v8, :cond_7d

    .line 923
    iget-object v5, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v5, v13}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;)V

    .line 924
    return v3

    .line 922
    :cond_7d
    move v8, v2

    move v2, v0

    goto :goto_1e

    .line 928
    :cond_7e
    move v8, v2

    move v2, v0

    .end local v0    # "c":I
    .local v2, "c":I
    .local v8, "isInteger":Z
    :goto_1e
    invoke-direct {v1, v2}, Lorg/mozilla/javascript/TokenStream;->ungetChar(I)V

    .line 929
    invoke-direct {v1}, Lorg/mozilla/javascript/TokenStream;->getStringFromBuffer()Ljava/lang/String;

    move-result-object v0

    .line 930
    .local v0, "numString":Ljava/lang/String;
    iput-object v0, v1, Lorg/mozilla/javascript/TokenStream;->string:Ljava/lang/String;

    .line 933
    move/from16 v12, v16

    invoke-virtual {v0, v12}, Ljava/lang/String;->indexOf(I)I

    move-result v15

    .line 934
    .local v15, "pos":I
    if-eq v15, v3, :cond_81

    .line 935
    invoke-virtual {v0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v12

    .line 936
    .local v12, "chars":[C
    add-int/lit8 v18, v15, 0x1

    move/from16 v20, v18

    move/from16 v18, v3

    move/from16 v3, v20

    .local v3, "i":I
    :goto_1f
    move/from16 v19, v6

    array-length v6, v12

    if-ge v3, v6, :cond_80

    .line 937
    aget-char v6, v12, v3

    const/16 v5, 0x5f

    if-eq v6, v5, :cond_7f

    .line 938
    add-int/lit8 v6, v15, 0x1

    .end local v15    # "pos":I
    .local v6, "pos":I
    aget-char v16, v12, v3

    aput-char v16, v12, v15

    move v15, v6

    .line 936
    .end local v6    # "pos":I
    .restart local v15    # "pos":I
    :cond_7f
    add-int/lit8 v3, v3, 0x1

    move/from16 v6, v19

    const/16 v5, 0xa

    goto :goto_1f

    .line 941
    .end local v3    # "i":I
    :cond_80
    new-instance v3, Ljava/lang/String;

    const/4 v5, 0x0

    invoke-direct {v3, v12, v5, v15}, Ljava/lang/String;-><init>([CII)V

    move-object v0, v3

    goto :goto_20

    .line 934
    .end local v12    # "chars":[C
    :cond_81
    move/from16 v18, v3

    move/from16 v19, v6

    move-object v3, v0

    .line 944
    .end local v0    # "numString":Ljava/lang/String;
    .local v3, "numString":Ljava/lang/String;
    :goto_20
    if-eqz v14, :cond_82

    .line 945
    new-instance v0, Ljava/math/BigInteger;

    invoke-direct {v0, v3, v9}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;I)V

    iput-object v0, v1, Lorg/mozilla/javascript/TokenStream;->bigInt:Ljava/math/BigInteger;

    .line 946
    const/16 v0, 0x59

    return v0

    .line 950
    :cond_82
    const/16 v0, 0xa

    if-ne v9, v0, :cond_83

    if-nez v8, :cond_83

    .line 953
    :try_start_0
    invoke-static {v3}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v5
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 957
    .local v5, "dval":D
    goto :goto_21

    .line 954
    .end local v5    # "dval":D
    :catch_0
    move-exception v0

    .line 955
    .local v0, "ex":Ljava/lang/NumberFormatException;
    iget-object v5, v1, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v5, v13}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;)V

    .line 956
    return v18

    .line 959
    .end local v0    # "ex":Ljava/lang/NumberFormatException;
    :cond_83
    const/4 v5, 0x0

    invoke-static {v3, v5, v9}, Lorg/mozilla/javascript/ScriptRuntime;->stringPrefixToNumber(Ljava/lang/String;II)D

    move-result-wide v5

    .line 962
    .restart local v5    # "dval":D
    :goto_21
    iput-wide v5, v1, Lorg/mozilla/javascript/TokenStream;->number:D

    .line 963
    return v19

    nop

    :sswitch_data_0
    .sparse-switch
        0x21 -> :sswitch_18
        0x25 -> :sswitch_17
        0x26 -> :sswitch_16
        0x28 -> :sswitch_15
        0x29 -> :sswitch_14
        0x2a -> :sswitch_13
        0x2b -> :sswitch_12
        0x2c -> :sswitch_11
        0x2d -> :sswitch_10
        0x2e -> :sswitch_f
        0x2f -> :sswitch_e
        0x3a -> :sswitch_d
        0x3b -> :sswitch_c
        0x3c -> :sswitch_b
        0x3d -> :sswitch_a
        0x3e -> :sswitch_9
        0x3f -> :sswitch_8
        0x5b -> :sswitch_7
        0x5d -> :sswitch_6
        0x5e -> :sswitch_5
        0x60 -> :sswitch_4
        0x7b -> :sswitch_3
        0x7c -> :sswitch_2
        0x7d -> :sswitch_1
        0x7e -> :sswitch_0
    .end sparse-switch

    :sswitch_data_1
    .sparse-switch
        0xa -> :sswitch_1a
        0xd -> :sswitch_1a
        0x2028 -> :sswitch_19
        0x2029 -> :sswitch_19
    .end sparse-switch

    :sswitch_data_2
    .sparse-switch
        0xa -> :sswitch_23
        0x62 -> :sswitch_22
        0x66 -> :sswitch_21
        0x6e -> :sswitch_20
        0x72 -> :sswitch_1f
        0x74 -> :sswitch_1e
        0x75 -> :sswitch_1d
        0x76 -> :sswitch_1c
        0x78 -> :sswitch_1b
    .end sparse-switch
.end method

.method public getTokenBeg()I
    .locals 1

    .line 2390
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    return v0
.end method

.method public getTokenColumn()I
    .locals 2

    .line 2462
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    iget v1, p0, Lorg/mozilla/javascript/TokenStream;->tokenStartLastLineEnd:I

    sub-int/2addr v0, v1

    add-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public getTokenEnd()I
    .locals 1

    .line 2395
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    return v0
.end method

.method public getTokenLength()I
    .locals 2

    .line 2400
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    iget v1, p0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public getTokenStartLineno()I
    .locals 1

    .line 610
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->tokenStartLineno:I

    return v0
.end method

.method final isNumericBinary()Z
    .locals 1

    .line 630
    iget-boolean v0, p0, Lorg/mozilla/javascript/TokenStream;->isBinary:Z

    return v0
.end method

.method final isNumericHex()Z
    .locals 1

    .line 642
    iget-boolean v0, p0, Lorg/mozilla/javascript/TokenStream;->isHex:Z

    return v0
.end method

.method final isNumericOctal()Z
    .locals 1

    .line 638
    iget-boolean v0, p0, Lorg/mozilla/javascript/TokenStream;->isOctal:Z

    return v0
.end method

.method final isNumericOldOctal()Z
    .locals 1

    .line 634
    iget-boolean v0, p0, Lorg/mozilla/javascript/TokenStream;->isOldOctal:Z

    return v0
.end method

.method isXMLAttribute()Z
    .locals 1

    .line 1853
    iget-boolean v0, p0, Lorg/mozilla/javascript/TokenStream;->xmlIsAttribute:Z

    return v0
.end method

.method readAndClearRegExpFlags()Ljava/lang/String;
    .locals 2

    .line 1572
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->regExpFlags:Ljava/lang/String;

    .line 1573
    .local v0, "flags":Ljava/lang/String;
    const/4 v1, 0x0

    iput-object v1, p0, Lorg/mozilla/javascript/TokenStream;->regExpFlags:Ljava/lang/String;

    .line 1574
    return-object v0
.end method

.method readRegExp(I)V
    .locals 8
    .param p1, "startToken"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1508
    iget v0, p0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 1509
    .local v0, "start":I
    const/4 v1, 0x0

    iput v1, p0, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    .line 1510
    const/16 v2, 0x6f

    const-string v3, "msg.unterminated.re.lit"

    if-ne p1, v2, :cond_0

    .line 1512
    const/16 v2, 0x3d

    invoke-direct {p0, v2}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    goto :goto_0

    .line 1514
    :cond_0
    const/16 v2, 0x18

    if-eq p1, v2, :cond_1

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 1515
    :cond_1
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->peekChar()I

    move-result v2

    const/16 v4, 0x2a

    if-ne v2, v4, :cond_2

    .line 1516
    iget v2, p0, Lorg/mozilla/javascript/TokenStream;->cursor:I

    add-int/lit8 v2, v2, -0x1

    iput v2, p0, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 1517
    new-instance v2, Ljava/lang/String;

    iget-object v4, p0, Lorg/mozilla/javascript/TokenStream;->stringBuffer:[C

    iget v5, p0, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    invoke-direct {v2, v4, v1, v5}, Ljava/lang/String;-><init>([CII)V

    iput-object v2, p0, Lorg/mozilla/javascript/TokenStream;->string:Ljava/lang/String;

    .line 1518
    iget-object v1, p0, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v1, v3}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 1519
    return-void

    .line 1523
    :cond_2
    :goto_0
    const/4 v2, 0x0

    .line 1525
    .local v2, "inCharSet":Z
    :goto_1
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v4

    move v5, v4

    .local v5, "c":I
    const/16 v6, 0x2f

    if-ne v4, v6, :cond_a

    if-eqz v2, :cond_3

    goto/16 :goto_3

    .line 1550
    :cond_3
    iget v3, p0, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    .line 1553
    .local v3, "reEnd":I
    :goto_2
    const/16 v4, 0x67

    invoke-direct {p0, v4}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-direct {p0, v4}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    goto :goto_2

    .line 1554
    :cond_4
    const/16 v4, 0x69

    invoke-direct {p0, v4}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-direct {p0, v4}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    goto :goto_2

    .line 1555
    :cond_5
    const/16 v4, 0x6d

    invoke-direct {p0, v4}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v6

    if-eqz v6, :cond_6

    invoke-direct {p0, v4}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    goto :goto_2

    .line 1556
    :cond_6
    const/16 v4, 0x73

    invoke-direct {p0, v4}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v6

    if-eqz v6, :cond_7

    invoke-direct {p0, v4}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    goto :goto_2

    .line 1557
    :cond_7
    const/16 v4, 0x79

    invoke-direct {p0, v4}, Lorg/mozilla/javascript/TokenStream;->matchChar(I)Z

    move-result v6

    if-eqz v6, :cond_8

    invoke-direct {p0, v4}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    goto :goto_2

    .line 1560
    :cond_8
    iget v4, p0, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    add-int/2addr v4, v0

    add-int/lit8 v4, v4, 0x2

    iput v4, p0, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 1562
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->peekChar()I

    move-result v4

    invoke-static {v4}, Lorg/mozilla/javascript/TokenStream;->isAlpha(I)Z

    move-result v4

    if-eqz v4, :cond_9

    .line 1563
    iget-object v4, p0, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    .line 1564
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->peekChar()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Character;->toChars(I)[C

    move-result-object v6

    invoke-static {v6}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    move-result-object v6

    .line 1563
    const-string v7, "msg.invalid.re.flag"

    invoke-virtual {v4, v7, v6}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;Ljava/lang/String;)V

    .line 1567
    :cond_9
    new-instance v4, Ljava/lang/String;

    iget-object v6, p0, Lorg/mozilla/javascript/TokenStream;->stringBuffer:[C

    invoke-direct {v4, v6, v1, v3}, Ljava/lang/String;-><init>([CII)V

    iput-object v4, p0, Lorg/mozilla/javascript/TokenStream;->string:Ljava/lang/String;

    .line 1568
    new-instance v1, Ljava/lang/String;

    iget-object v4, p0, Lorg/mozilla/javascript/TokenStream;->stringBuffer:[C

    iget v6, p0, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    sub-int/2addr v6, v3

    invoke-direct {v1, v4, v3, v6}, Ljava/lang/String;-><init>([CII)V

    iput-object v1, p0, Lorg/mozilla/javascript/TokenStream;->regExpFlags:Ljava/lang/String;

    .line 1569
    return-void

    .line 1526
    .end local v3    # "reEnd":I
    :cond_a
    :goto_3
    const/16 v4, 0xa

    if-eq v5, v4, :cond_10

    const/4 v6, -0x1

    if-ne v5, v6, :cond_b

    goto :goto_5

    .line 1533
    :cond_b
    const/16 v7, 0x5c

    if-ne v5, v7, :cond_d

    .line 1534
    invoke-direct {p0, v5}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1535
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getChar()I

    move-result v5

    .line 1536
    if-eq v5, v4, :cond_c

    if-ne v5, v6, :cond_f

    .line 1537
    :cond_c
    invoke-direct {p0, v5}, Lorg/mozilla/javascript/TokenStream;->ungetChar(I)V

    .line 1538
    iget v4, p0, Lorg/mozilla/javascript/TokenStream;->cursor:I

    add-int/lit8 v4, v4, -0x1

    iput v4, p0, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 1539
    new-instance v4, Ljava/lang/String;

    iget-object v6, p0, Lorg/mozilla/javascript/TokenStream;->stringBuffer:[C

    iget v7, p0, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    invoke-direct {v4, v6, v1, v7}, Ljava/lang/String;-><init>([CII)V

    iput-object v4, p0, Lorg/mozilla/javascript/TokenStream;->string:Ljava/lang/String;

    .line 1540
    iget-object v1, p0, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v1, v3}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 1541
    return-void

    .line 1543
    :cond_d
    const/16 v4, 0x5b

    if-ne v5, v4, :cond_e

    .line 1544
    const/4 v2, 0x1

    goto :goto_4

    .line 1545
    :cond_e
    const/16 v4, 0x5d

    if-ne v5, v4, :cond_f

    .line 1546
    const/4 v2, 0x0

    .line 1548
    :cond_f
    :goto_4
    invoke-direct {p0, v5}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    goto/16 :goto_1

    .line 1527
    :cond_10
    :goto_5
    invoke-direct {p0, v5}, Lorg/mozilla/javascript/TokenStream;->ungetChar(I)V

    .line 1528
    iget v4, p0, Lorg/mozilla/javascript/TokenStream;->cursor:I

    add-int/lit8 v4, v4, -0x1

    iput v4, p0, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 1529
    new-instance v4, Ljava/lang/String;

    iget-object v6, p0, Lorg/mozilla/javascript/TokenStream;->stringBuffer:[C

    iget v7, p0, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    invoke-direct {v4, v6, v1, v7}, Ljava/lang/String;-><init>([CII)V

    iput-object v4, p0, Lorg/mozilla/javascript/TokenStream;->string:Ljava/lang/String;

    .line 1530
    iget-object v1, p0, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v1, v3}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 1531
    return-void
.end method

.method readTemplateLiteral(Z)I
    .locals 9
    .param p1, "isTaggedLiteral"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1644
    iget-object v0, p0, Lorg/mozilla/javascript/TokenStream;->rawString:Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 1645
    iput v1, p0, Lorg/mozilla/javascript/TokenStream;->stringBufferTop:I

    .line 1646
    const/4 v0, 0x0

    .line 1649
    .local v0, "hasInvalidEscapeSequences":Z
    :goto_0
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getTemplateLiteralChar()I

    move-result v1

    .line 1650
    .local v1, "c":I
    const/4 v2, 0x2

    const/16 v3, 0x7b

    const/4 v4, 0x0

    const/4 v5, -0x1

    sparse-switch v1, :sswitch_data_0

    .line 1846
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    goto/16 :goto_c

    .line 1657
    :sswitch_0
    iget-object v2, p0, Lorg/mozilla/javascript/TokenStream;->rawString:Ljava/lang/StringBuilder;

    iget-object v3, p0, Lorg/mozilla/javascript/TokenStream;->rawString:Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 1658
    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getStringFromBuffer()Ljava/lang/String;

    move-result-object v4

    :goto_1
    iput-object v4, p0, Lorg/mozilla/javascript/TokenStream;->string:Ljava/lang/String;

    .line 1659
    iget v2, p0, Lorg/mozilla/javascript/TokenStream;->sourceCursor:I

    iput v2, p0, Lorg/mozilla/javascript/TokenStream;->cursor:I

    .line 1660
    iget v2, p0, Lorg/mozilla/javascript/TokenStream;->cursor:I

    iput v2, p0, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 1661
    const/16 v2, 0xb4

    return v2

    .line 1692
    :sswitch_1
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getTemplateLiteralChar()I

    move-result v1

    .line 1693
    const/16 v4, 0x60

    const-string v6, "msg.syntax"

    sparse-switch v1, :sswitch_data_1

    goto/16 :goto_9

    .line 1723
    :sswitch_2
    const/4 v3, 0x0

    .line 1724
    .local v3, "escapeVal":I
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_2
    if-ge v7, v2, :cond_2

    .line 1725
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->peekTemplateLiteralChar()I

    move-result v8

    if-ne v8, v4, :cond_1

    .line 1726
    const/4 v3, -0x1

    .line 1727
    goto :goto_3

    .line 1729
    :cond_1
    nop

    .line 1730
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getTemplateLiteralChar()I

    move-result v8

    invoke-static {v8, v3}, Lorg/mozilla/javascript/Kit;->xDigitToInt(II)I

    move-result v3

    .line 1724
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 1733
    .end local v7    # "i":I
    :cond_2
    :goto_3
    if-gez v3, :cond_4

    .line 1734
    if-eqz p1, :cond_3

    .line 1735
    const/4 v0, 0x1

    .line 1736
    goto :goto_0

    .line 1738
    :cond_3
    iget-object v2, p0, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v2, v6}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 1739
    return v5

    .line 1742
    :cond_4
    move v1, v3

    .line 1743
    goto/16 :goto_9

    .line 1719
    .end local v3    # "escapeVal":I
    :sswitch_3
    const/16 v1, 0xb

    .line 1720
    goto/16 :goto_9

    .line 1747
    :sswitch_4
    const/4 v2, 0x0

    .line 1749
    .local v2, "escapeVal":I
    invoke-direct {p0, v3}, Lorg/mozilla/javascript/TokenStream;->matchTemplateLiteralChar(I)Z

    move-result v3

    if-eqz v3, :cond_c

    .line 1751
    :goto_4
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->peekTemplateLiteralChar()I

    move-result v3

    if-ne v3, v4, :cond_5

    .line 1752
    const/4 v2, -0x1

    .line 1753
    goto :goto_5

    .line 1756
    :cond_5
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getTemplateLiteralChar()I

    move-result v1

    .line 1757
    if-ne v1, v5, :cond_6

    .line 1758
    iget-object v3, p0, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v3, v6}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 1759
    return v5

    .line 1762
    :cond_6
    const/16 v3, 0x7d

    if-ne v1, v3, :cond_b

    .line 1763
    nop

    .line 1768
    :goto_5
    if-ltz v2, :cond_9

    const v3, 0x10ffff

    if-le v2, v3, :cond_7

    goto :goto_6

    .line 1778
    :cond_7
    const v3, 0xffff

    if-le v2, v3, :cond_8

    .line 1779
    invoke-static {v2}, Ljava/lang/Character;->highSurrogate(I)C

    move-result v3

    invoke-direct {p0, v3}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1780
    invoke-static {v2}, Ljava/lang/Character;->lowSurrogate(I)C

    move-result v3

    invoke-direct {p0, v3}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1781
    goto/16 :goto_0

    .line 1783
    :cond_8
    move v1, v2

    .line 1784
    goto/16 :goto_9

    .line 1769
    :cond_9
    :goto_6
    if-eqz p1, :cond_a

    .line 1770
    const/4 v0, 0x1

    .line 1771
    goto/16 :goto_0

    .line 1773
    :cond_a
    iget-object v3, p0, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v3, v6}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 1774
    return v5

    .line 1765
    :cond_b
    invoke-static {v1, v2}, Lorg/mozilla/javascript/Kit;->xDigitToInt(II)I

    move-result v2

    goto :goto_4

    .line 1787
    :cond_c
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_7
    const/4 v7, 0x4

    if-ge v3, v7, :cond_e

    .line 1788
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->peekTemplateLiteralChar()I

    move-result v7

    if-ne v7, v4, :cond_d

    .line 1789
    const/4 v2, -0x1

    .line 1790
    goto :goto_8

    .line 1792
    :cond_d
    nop

    .line 1793
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getTemplateLiteralChar()I

    move-result v7

    invoke-static {v7, v2}, Lorg/mozilla/javascript/Kit;->xDigitToInt(II)I

    move-result v2

    .line 1787
    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    .line 1796
    .end local v3    # "i":I
    :cond_e
    :goto_8
    if-gez v2, :cond_10

    .line 1797
    if-eqz p1, :cond_f

    .line 1798
    const/4 v0, 0x1

    .line 1799
    goto/16 :goto_0

    .line 1801
    :cond_f
    iget-object v3, p0, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v3, v6}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 1802
    return v5

    .line 1805
    :cond_10
    move v1, v2

    .line 1806
    goto :goto_9

    .line 1716
    .end local v2    # "escapeVal":I
    :sswitch_5
    const/16 v1, 0x9

    .line 1717
    goto :goto_9

    .line 1713
    :sswitch_6
    const/16 v1, 0xd

    .line 1714
    goto :goto_9

    .line 1710
    :sswitch_7
    const/16 v1, 0xa

    .line 1711
    goto :goto_9

    .line 1707
    :sswitch_8
    const/16 v1, 0xc

    .line 1708
    goto :goto_9

    .line 1704
    :sswitch_9
    const/16 v1, 0x8

    .line 1705
    goto :goto_9

    .line 1832
    :sswitch_a
    if-eqz p1, :cond_11

    .line 1833
    const/4 v0, 0x1

    .line 1834
    goto/16 :goto_0

    .line 1836
    :cond_11
    iget-object v2, p0, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v2, v6}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 1837
    return v5

    .line 1810
    :sswitch_b
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->peekTemplateLiteralChar()I

    move-result v2

    .line 1811
    .local v2, "d":I
    const/16 v3, 0x30

    if-lt v2, v3, :cond_13

    const/16 v3, 0x39

    if-gt v2, v3, :cond_13

    .line 1812
    if-eqz p1, :cond_12

    .line 1813
    const/4 v0, 0x1

    .line 1814
    goto/16 :goto_0

    .line 1816
    :cond_12
    iget-object v3, p0, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v3, v6}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 1817
    return v5

    .line 1820
    :cond_13
    const/4 v1, 0x0

    .line 1821
    goto :goto_9

    .line 1702
    .end local v2    # "d":I
    :sswitch_c
    goto :goto_9

    .line 1697
    :sswitch_d
    goto/16 :goto_0

    .line 1843
    :goto_9
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1844
    goto :goto_c

    .line 1663
    :sswitch_e
    invoke-direct {p0, v3}, Lorg/mozilla/javascript/TokenStream;->matchTemplateLiteralChar(I)Z

    move-result v3

    if-eqz v3, :cond_15

    .line 1664
    iget-object v3, p0, Lorg/mozilla/javascript/TokenStream;->rawString:Ljava/lang/StringBuilder;

    iget-object v5, p0, Lorg/mozilla/javascript/TokenStream;->rawString:Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    sub-int/2addr v5, v2

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 1665
    if-eqz v0, :cond_14

    goto :goto_a

    :cond_14
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getStringFromBuffer()Ljava/lang/String;

    move-result-object v4

    :goto_a
    iput-object v4, p0, Lorg/mozilla/javascript/TokenStream;->string:Ljava/lang/String;

    .line 1666
    iget v2, p0, Lorg/mozilla/javascript/TokenStream;->cursor:I

    add-int/lit8 v2, v2, -0x1

    iput v2, p0, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 1667
    const/16 v2, 0xb6

    return v2

    .line 1669
    :cond_15
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/TokenStream;->addToString(I)V

    .line 1670
    goto :goto_c

    .line 1652
    :sswitch_f
    if-eqz v0, :cond_16

    goto :goto_b

    :cond_16
    invoke-direct {p0}, Lorg/mozilla/javascript/TokenStream;->getStringFromBuffer()Ljava/lang/String;

    move-result-object v4

    :goto_b
    iput-object v4, p0, Lorg/mozilla/javascript/TokenStream;->string:Ljava/lang/String;

    .line 1653
    iget v2, p0, Lorg/mozilla/javascript/TokenStream;->cursor:I

    add-int/lit8 v2, v2, -0x1

    iput v2, p0, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 1654
    iget-object v2, p0, Lorg/mozilla/javascript/TokenStream;->parser:Lorg/mozilla/javascript/Parser;

    const-string v3, "msg.unexpected.eof"

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 1655
    return v5

    .line 1849
    .end local v1    # "c":I
    :goto_c
    goto/16 :goto_0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x1 -> :sswitch_f
        0x24 -> :sswitch_e
        0x5c -> :sswitch_1
        0x60 -> :sswitch_0
    .end sparse-switch

    :sswitch_data_1
    .sparse-switch
        0xa -> :sswitch_d
        0x22 -> :sswitch_c
        0x27 -> :sswitch_c
        0x30 -> :sswitch_b
        0x31 -> :sswitch_a
        0x32 -> :sswitch_a
        0x33 -> :sswitch_a
        0x34 -> :sswitch_a
        0x35 -> :sswitch_a
        0x36 -> :sswitch_a
        0x37 -> :sswitch_a
        0x38 -> :sswitch_a
        0x39 -> :sswitch_a
        0x5c -> :sswitch_c
        0x62 -> :sswitch_9
        0x66 -> :sswitch_8
        0x6e -> :sswitch_7
        0x72 -> :sswitch_6
        0x74 -> :sswitch_5
        0x75 -> :sswitch_4
        0x76 -> :sswitch_3
        0x78 -> :sswitch_2
        0x2028 -> :sswitch_d
        0x2029 -> :sswitch_d
    .end sparse-switch
.end method

.method tokenToString(I)Ljava/lang/String;
    .locals 1
    .param p1, "token"    # I

    .line 79
    const-string v0, ""

    return-object v0
.end method
