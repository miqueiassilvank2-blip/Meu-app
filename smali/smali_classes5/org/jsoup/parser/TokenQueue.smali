.class public Lorg/jsoup/parser/TokenQueue;
.super Ljava/lang/Object;
.source "TokenQueue.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# static fields
.field private static final CssIdentifierChars:[C

.field private static final ElementSelectorChars:[C

.field private static final Esc:C = '\\'

.field private static final Hyphen_Minus:C = '-'

.field private static final Replacement:C = '\ufffd'

.field private static final Unicode_Null:C


# instance fields
.field private final reader:Lorg/jsoup/parser/CharacterReader;


# direct methods
.method public static synthetic $r8$lambda$yxaP84vHAYya0ixZcWZjnCfufNU(C)Z
    .locals 0

    invoke-static {p0}, Lorg/jsoup/parser/TokenQueue;->isIdent(C)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 313
    const/4 v0, 0x4

    new-array v0, v0, [C

    fill-array-data v0, :array_0

    sput-object v0, Lorg/jsoup/parser/TokenQueue;->ElementSelectorChars:[C

    .line 434
    const/4 v0, 0x2

    new-array v0, v0, [C

    fill-array-data v0, :array_1

    sput-object v0, Lorg/jsoup/parser/TokenQueue;->CssIdentifierChars:[C

    return-void

    nop

    :array_0
    .array-data 2
        0x2as
        0x7cs
        0x5fs
        0x2ds
    .end array-data

    :array_1
    .array-data 2
        0x2ds
        0x5fs
    .end array-data
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1
    .param p1, "data"    # Ljava/lang/String;

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    new-instance v0, Lorg/jsoup/parser/CharacterReader;

    invoke-direct {v0, p1}, Lorg/jsoup/parser/CharacterReader;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lorg/jsoup/parser/TokenQueue;->reader:Lorg/jsoup/parser/CharacterReader;

    .line 24
    return-void
.end method

.method private static appendEscaped(Ljava/lang/StringBuilder;C)V
    .locals 1
    .param p0, "out"    # Ljava/lang/StringBuilder;
    .param p1, "c"    # C

    .line 285
    const/16 v0, 0x5c

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 286
    return-void
.end method

.method private static appendEscapedCodepoint(Ljava/lang/StringBuilder;C)V
    .locals 2
    .param p0, "out"    # Ljava/lang/StringBuilder;
    .param p1, "c"    # C

    .line 289
    const/16 v0, 0x5c

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 290
    return-void
.end method

.method private consumeCssEscapeSequenceInto(Ljava/lang/StringBuilder;)V
    .locals 6
    .param p1, "out"    # Ljava/lang/StringBuilder;

    .line 369
    invoke-virtual {p0}, Lorg/jsoup/parser/TokenQueue;->isEmpty()Z

    move-result v0

    const v1, 0xfffd

    if-eqz v0, :cond_0

    .line 370
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 371
    return-void

    .line 374
    :cond_0
    invoke-virtual {p0}, Lorg/jsoup/parser/TokenQueue;->consume()C

    move-result v0

    .line 375
    .local v0, "firstEscaped":C
    invoke-static {v0}, Lorg/jsoup/internal/StringUtil;->isHexDigit(C)Z

    move-result v2

    if-nez v2, :cond_1

    .line 376
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 378
    :cond_1
    iget-object v2, p0, Lorg/jsoup/parser/TokenQueue;->reader:Lorg/jsoup/parser/CharacterReader;

    invoke-virtual {v2}, Lorg/jsoup/parser/CharacterReader;->unconsume()V

    .line 379
    iget-object v2, p0, Lorg/jsoup/parser/TokenQueue;->reader:Lorg/jsoup/parser/CharacterReader;

    new-instance v3, Lorg/jsoup/parser/CharacterReader$$ExternalSyntheticLambda10;

    invoke-direct {v3}, Lorg/jsoup/parser/CharacterReader$$ExternalSyntheticLambda10;-><init>()V

    const/4 v4, 0x6

    invoke-virtual {v2, v3, v4}, Lorg/jsoup/parser/CharacterReader;->consumeMatching(Lorg/jsoup/parser/CharacterReader$CharPredicate;I)Ljava/lang/String;

    move-result-object v2

    .line 382
    .local v2, "hexString":Ljava/lang/String;
    const/16 v3, 0x10

    :try_start_0
    invoke-static {v2, v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v3
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 385
    .local v3, "codePoint":I
    nop

    .line 386
    invoke-static {v3}, Lorg/jsoup/parser/TokenQueue;->isValidCodePoint(I)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 387
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->appendCodePoint(I)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 389
    :cond_2
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 392
    :goto_0
    invoke-virtual {p0}, Lorg/jsoup/parser/TokenQueue;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5

    .line 393
    invoke-virtual {p0}, Lorg/jsoup/parser/TokenQueue;->current()C

    move-result v1

    .line 394
    .local v1, "c":C
    const/16 v4, 0xd

    if-ne v1, v4, :cond_3

    .line 397
    invoke-virtual {p0}, Lorg/jsoup/parser/TokenQueue;->advance()V

    .line 398
    invoke-virtual {p0}, Lorg/jsoup/parser/TokenQueue;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_5

    invoke-virtual {p0}, Lorg/jsoup/parser/TokenQueue;->current()C

    move-result v4

    const/16 v5, 0xa

    if-ne v4, v5, :cond_5

    invoke-virtual {p0}, Lorg/jsoup/parser/TokenQueue;->advance()V

    goto :goto_1

    .line 399
    :cond_3
    const/16 v4, 0x20

    if-eq v1, v4, :cond_4

    const/16 v4, 0x9

    if-eq v1, v4, :cond_4

    invoke-static {v1}, Lorg/jsoup/parser/TokenQueue;->isNewline(C)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 400
    :cond_4
    invoke-virtual {p0}, Lorg/jsoup/parser/TokenQueue;->advance()V

    .line 404
    .end local v1    # "c":C
    .end local v2    # "hexString":Ljava/lang/String;
    .end local v3    # "codePoint":I
    :cond_5
    :goto_1
    return-void

    .line 383
    .restart local v2    # "hexString":Ljava/lang/String;
    :catch_0
    move-exception v1

    .line 384
    .local v1, "e":Ljava/lang/NumberFormatException;
    new-instance v3, Ljava/lang/IllegalArgumentException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Invalid escape sequence: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3
.end method

.method private varargs consumeEscapedCssIdentifier([C)Ljava/lang/String;
    .locals 3
    .param p1, "matches"    # [C

    .line 437
    invoke-static {}, Lorg/jsoup/internal/StringUtil;->borrowBuilder()Ljava/lang/StringBuilder;

    move-result-object v0

    .line 438
    .local v0, "sb":Ljava/lang/StringBuilder;
    :goto_0
    invoke-virtual {p0}, Lorg/jsoup/parser/TokenQueue;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 439
    invoke-virtual {p0}, Lorg/jsoup/parser/TokenQueue;->current()C

    move-result v1

    .line 440
    .local v1, "c":C
    const/16 v2, 0x5c

    if-ne v1, v2, :cond_0

    .line 441
    invoke-virtual {p0}, Lorg/jsoup/parser/TokenQueue;->advance()V

    .line 442
    invoke-virtual {p0}, Lorg/jsoup/parser/TokenQueue;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {p0}, Lorg/jsoup/parser/TokenQueue;->consume()C

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 444
    :cond_0
    invoke-direct {p0, p1}, Lorg/jsoup/parser/TokenQueue;->matchesCssIdentifier([C)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 445
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 446
    invoke-virtual {p0}, Lorg/jsoup/parser/TokenQueue;->advance()V

    .line 450
    .end local v1    # "c":C
    :goto_1
    goto :goto_0

    .line 451
    :cond_1
    invoke-static {v0}, Lorg/jsoup/internal/StringUtil;->releaseBuilder(Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public static escapeCssIdentifier(Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .param p0, "in"    # Ljava/lang/String;

    .line 230
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    .line 232
    :cond_0
    invoke-static {}, Lorg/jsoup/internal/StringUtil;->borrowBuilder()Ljava/lang/StringBuilder;

    move-result-object v0

    .line 233
    .local v0, "out":Ljava/lang/StringBuilder;
    new-instance v1, Lorg/jsoup/parser/TokenQueue;

    invoke-direct {v1, p0}, Lorg/jsoup/parser/TokenQueue;-><init>(Ljava/lang/String;)V

    .line 235
    .local v1, "q":Lorg/jsoup/parser/TokenQueue;
    invoke-virtual {v1}, Lorg/jsoup/parser/TokenQueue;->current()C

    move-result v2

    .line 236
    .local v2, "firstChar":C
    const/16 v3, 0x2d

    if-ne v2, v3, :cond_3

    .line 237
    invoke-virtual {v1}, Lorg/jsoup/parser/TokenQueue;->advance()V

    .line 238
    invoke-virtual {v1}, Lorg/jsoup/parser/TokenQueue;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 241
    invoke-static {v0, v3}, Lorg/jsoup/parser/TokenQueue;->appendEscaped(Ljava/lang/StringBuilder;C)V

    goto :goto_0

    .line 243
    :cond_1
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 245
    invoke-virtual {v1}, Lorg/jsoup/parser/TokenQueue;->current()C

    move-result v3

    .line 246
    .local v3, "secondChar":C
    invoke-static {v3}, Lorg/jsoup/internal/StringUtil;->isDigit(C)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 249
    invoke-virtual {v1}, Lorg/jsoup/parser/TokenQueue;->consume()C

    move-result v4

    invoke-static {v0, v4}, Lorg/jsoup/parser/TokenQueue;->appendEscapedCodepoint(Ljava/lang/StringBuilder;C)V

    .line 251
    .end local v3    # "secondChar":C
    :cond_2
    goto :goto_0

    .line 252
    :cond_3
    invoke-static {v2}, Lorg/jsoup/internal/StringUtil;->isDigit(C)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 255
    invoke-virtual {v1}, Lorg/jsoup/parser/TokenQueue;->consume()C

    move-result v3

    invoke-static {v0, v3}, Lorg/jsoup/parser/TokenQueue;->appendEscapedCodepoint(Ljava/lang/StringBuilder;C)V

    .line 258
    :cond_4
    :goto_0
    invoke-virtual {v1}, Lorg/jsoup/parser/TokenQueue;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_9

    .line 261
    invoke-virtual {v1}, Lorg/jsoup/parser/TokenQueue;->consume()C

    move-result v3

    .line 262
    .local v3, "c":C
    if-nez v3, :cond_5

    .line 264
    const v4, 0xfffd

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 265
    :cond_5
    const/16 v4, 0x1f

    if-le v3, v4, :cond_8

    const/16 v4, 0x7f

    if-ne v3, v4, :cond_6

    goto :goto_1

    .line 269
    :cond_6
    invoke-static {v3}, Lorg/jsoup/parser/TokenQueue;->isIdent(C)Z

    move-result v4

    if-eqz v4, :cond_7

    .line 273
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 276
    :cond_7
    invoke-static {v0, v3}, Lorg/jsoup/parser/TokenQueue;->appendEscaped(Ljava/lang/StringBuilder;C)V

    goto :goto_2

    .line 268
    :cond_8
    :goto_1
    invoke-static {v0, v3}, Lorg/jsoup/parser/TokenQueue;->appendEscapedCodepoint(Ljava/lang/StringBuilder;C)V

    .line 278
    .end local v3    # "c":C
    :goto_2
    goto :goto_0

    .line 280
    :cond_9
    invoke-virtual {v1}, Lorg/jsoup/parser/TokenQueue;->close()V

    .line 281
    invoke-static {v0}, Lorg/jsoup/internal/StringUtil;->releaseBuilder(Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object v3

    return-object v3
.end method

.method private static isIdent(C)Z
    .locals 1
    .param p0, "c"    # C

    .line 420
    const/16 v0, 0x2d

    if-eq p0, v0, :cond_1

    invoke-static {p0}, Lorg/jsoup/internal/StringUtil;->isDigit(C)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p0}, Lorg/jsoup/parser/TokenQueue;->isIdentStart(C)Z

    move-result v0

    if-eqz v0, :cond_0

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

.method private static isIdentStart(C)Z
    .locals 1
    .param p0, "c"    # C

    .line 415
    const/16 v0, 0x5f

    if-eq p0, v0, :cond_1

    invoke-static {p0}, Lorg/jsoup/internal/StringUtil;->isAsciiLetter(C)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p0}, Lorg/jsoup/parser/TokenQueue;->isNonAscii(C)Z

    move-result v0

    if-eqz v0, :cond_0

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

.method private static isNewline(C)Z
    .locals 1
    .param p0, "c"    # C

    .line 426
    const/16 v0, 0xa

    if-eq p0, v0, :cond_1

    const/16 v0, 0xd

    if-eq p0, v0, :cond_1

    const/16 v0, 0xc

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

.method private static isNonAscii(C)Z
    .locals 1
    .param p0, "c"    # C

    .line 410
    const/16 v0, 0x80

    if-lt p0, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static isValidCodePoint(I)Z
    .locals 1
    .param p0, "codePoint"    # I

    .line 431
    if-eqz p0, :cond_0

    invoke-static {p0}, Ljava/lang/Character;->isValidCodePoint(I)Z

    move-result v0

    if-eqz v0, :cond_0

    int-to-char v0, p0

    invoke-static {v0}, Ljava/lang/Character;->isSurrogate(C)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private varargs matchesCssIdentifier([C)Z
    .locals 1
    .param p1, "matches"    # [C

    .line 455
    invoke-virtual {p0}, Lorg/jsoup/parser/TokenQueue;->matchesWord()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lorg/jsoup/parser/TokenQueue;->reader:Lorg/jsoup/parser/CharacterReader;

    invoke-virtual {v0, p1}, Lorg/jsoup/parser/CharacterReader;->matchesAny([C)Z

    move-result v0

    if-eqz v0, :cond_0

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

.method public static unescape(Ljava/lang/String;)Ljava/lang/String;
    .locals 7
    .param p0, "in"    # Ljava/lang/String;

    .line 205
    const/16 v0, 0x5c

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_0

    return-object p0

    .line 207
    :cond_0
    invoke-static {}, Lorg/jsoup/internal/StringUtil;->borrowBuilder()Ljava/lang/StringBuilder;

    move-result-object v1

    .line 208
    .local v1, "out":Ljava/lang/StringBuilder;
    const/4 v2, 0x0

    .line 209
    .local v2, "last":C
    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v3

    array-length v4, v3

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v4, :cond_3

    aget-char v6, v3, v5

    .line 210
    .local v6, "c":C
    if-ne v6, v0, :cond_1

    .line 211
    if-ne v2, v0, :cond_2

    .line 212
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 213
    const/4 v6, 0x0

    goto :goto_1

    .line 217
    :cond_1
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 218
    :cond_2
    :goto_1
    move v2, v6

    .line 209
    .end local v6    # "c":C
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 220
    :cond_3
    invoke-static {v1}, Lorg/jsoup/internal/StringUtil;->releaseBuilder(Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public advance()V
    .locals 1

    .line 46
    invoke-virtual {p0}, Lorg/jsoup/parser/TokenQueue;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lorg/jsoup/parser/TokenQueue;->reader:Lorg/jsoup/parser/CharacterReader;

    invoke-virtual {v0}, Lorg/jsoup/parser/CharacterReader;->advance()V

    .line 47
    :cond_0
    return-void
.end method

.method public chompBalanced(CC)Ljava/lang/String;
    .locals 10
    .param p1, "open"    # C
    .param p2, "close"    # C

    .line 157
    invoke-static {}, Lorg/jsoup/internal/StringUtil;->borrowBuilder()Ljava/lang/StringBuilder;

    move-result-object v0

    .line 158
    .local v0, "accum":Ljava/lang/StringBuilder;
    const/4 v1, 0x0

    .line 159
    .local v1, "depth":I
    const/4 v2, 0x0

    .line 160
    .local v2, "prev":C
    const/4 v3, 0x0

    .line 161
    .local v3, "inSingle":Z
    const/4 v4, 0x0

    .line 162
    .local v4, "inDouble":Z
    const/4 v5, 0x0

    .line 163
    .local v5, "inRegexQE":Z
    iget-object v6, p0, Lorg/jsoup/parser/TokenQueue;->reader:Lorg/jsoup/parser/CharacterReader;

    invoke-virtual {v6}, Lorg/jsoup/parser/CharacterReader;->mark()V

    .line 166
    :cond_0
    invoke-virtual {p0}, Lorg/jsoup/parser/TokenQueue;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_1

    goto/16 :goto_4

    .line 167
    :cond_1
    invoke-virtual {p0}, Lorg/jsoup/parser/TokenQueue;->consume()C

    move-result v6

    .line 168
    .local v6, "c":C
    const/16 v7, 0x5c

    if-ne v2, v7, :cond_4

    .line 169
    const/16 v7, 0x51

    if-ne v6, v7, :cond_2

    const/4 v5, 0x1

    goto :goto_0

    .line 170
    :cond_2
    const/16 v7, 0x45

    if-ne v6, v7, :cond_3

    const/4 v5, 0x0

    .line 171
    :cond_3
    :goto_0
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_3

    .line 173
    :cond_4
    const/16 v7, 0x27

    const/4 v8, 0x0

    const/4 v9, 0x1

    if-ne v6, v7, :cond_6

    if-eq v6, p1, :cond_6

    if-nez v4, :cond_6

    if-nez v3, :cond_5

    move v8, v9

    :cond_5
    move v3, v8

    goto :goto_1

    .line 174
    :cond_6
    const/16 v7, 0x22

    if-ne v6, v7, :cond_8

    if-eq v6, p1, :cond_8

    if-nez v3, :cond_8

    if-nez v4, :cond_7

    move v8, v9

    :cond_7
    move v4, v8

    .line 176
    :cond_8
    :goto_1
    if-nez v3, :cond_c

    if-nez v4, :cond_c

    if-eqz v5, :cond_9

    goto :goto_2

    .line 178
    :cond_9
    if-ne v6, p1, :cond_a

    .line 179
    add-int/lit8 v1, v1, 0x1

    .line 180
    if-le v1, v9, :cond_d

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_3

    .line 181
    :cond_a
    if-ne v6, p2, :cond_b

    .line 182
    add-int/lit8 v1, v1, -0x1

    .line 183
    if-lez v1, :cond_d

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_3

    .line 185
    :cond_b
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_3

    .line 177
    :cond_c
    :goto_2
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 188
    :cond_d
    :goto_3
    move v2, v6

    .line 189
    .end local v6    # "c":C
    if-gtz v1, :cond_0

    .line 191
    :goto_4
    invoke-static {v0}, Lorg/jsoup/internal/StringUtil;->releaseBuilder(Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object v6

    .line 192
    .local v6, "out":Ljava/lang/String;
    if-lez v1, :cond_e

    .line 193
    iget-object v7, p0, Lorg/jsoup/parser/TokenQueue;->reader:Lorg/jsoup/parser/CharacterReader;

    invoke-virtual {v7}, Lorg/jsoup/parser/CharacterReader;->rewindToMark()V

    .line 194
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Did not find balanced marker at \'"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "\'"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lorg/jsoup/helper/Validate;->fail(Ljava/lang/String;)V

    .line 196
    :cond_e
    return-object v6
.end method

.method public close()V
    .locals 1

    .line 473
    iget-object v0, p0, Lorg/jsoup/parser/TokenQueue;->reader:Lorg/jsoup/parser/CharacterReader;

    invoke-virtual {v0}, Lorg/jsoup/parser/CharacterReader;->close()V

    .line 474
    return-void
.end method

.method public consume()C
    .locals 1

    .line 39
    iget-object v0, p0, Lorg/jsoup/parser/TokenQueue;->reader:Lorg/jsoup/parser/CharacterReader;

    invoke-virtual {v0}, Lorg/jsoup/parser/CharacterReader;->consume()C

    move-result v0

    return v0
.end method

.method public consume(Ljava/lang/String;)V
    .locals 3
    .param p1, "seq"    # Ljava/lang/String;

    .line 117
    iget-object v0, p0, Lorg/jsoup/parser/TokenQueue;->reader:Lorg/jsoup/parser/CharacterReader;

    invoke-virtual {v0, p1}, Lorg/jsoup/parser/CharacterReader;->matchConsumeIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    .line 118
    .local v0, "found":Z
    if-eqz v0, :cond_0

    .line 119
    return-void

    .line 118
    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Queue did not match expected sequence"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public consumeCssIdentifier()Ljava/lang/String;
    .locals 5

    .line 327
    invoke-virtual {p0}, Lorg/jsoup/parser/TokenQueue;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_6

    .line 330
    iget-object v0, p0, Lorg/jsoup/parser/TokenQueue;->reader:Lorg/jsoup/parser/CharacterReader;

    new-instance v1, Lorg/jsoup/parser/TokenQueue$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lorg/jsoup/parser/TokenQueue$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {v0, v1}, Lorg/jsoup/parser/CharacterReader;->consumeMatching(Lorg/jsoup/parser/CharacterReader$CharPredicate;)Ljava/lang/String;

    move-result-object v0

    .line 331
    .local v0, "identifier":Ljava/lang/String;
    invoke-virtual {p0}, Lorg/jsoup/parser/TokenQueue;->current()C

    move-result v1

    .line 332
    .local v1, "c":C
    const/16 v2, 0x5c

    if-eq v1, v2, :cond_0

    if-eqz v1, :cond_0

    .line 334
    return-object v0

    .line 338
    :cond_0
    invoke-static {}, Lorg/jsoup/internal/StringUtil;->borrowBuilder()Ljava/lang/StringBuilder;

    move-result-object v3

    .line 339
    .local v3, "out":Ljava/lang/StringBuilder;
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1

    .line 341
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 344
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lorg/jsoup/parser/TokenQueue;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_5

    .line 345
    invoke-virtual {p0}, Lorg/jsoup/parser/TokenQueue;->current()C

    move-result v1

    .line 346
    invoke-static {v1}, Lorg/jsoup/parser/TokenQueue;->isIdent(C)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 347
    invoke-virtual {p0}, Lorg/jsoup/parser/TokenQueue;->consume()C

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 348
    :cond_2
    if-nez v1, :cond_3

    .line 350
    invoke-virtual {p0}, Lorg/jsoup/parser/TokenQueue;->advance()V

    .line 351
    const v4, 0xfffd

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 352
    :cond_3
    if-ne v1, v2, :cond_5

    .line 353
    invoke-virtual {p0}, Lorg/jsoup/parser/TokenQueue;->advance()V

    .line 354
    invoke-virtual {p0}, Lorg/jsoup/parser/TokenQueue;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_4

    invoke-virtual {p0}, Lorg/jsoup/parser/TokenQueue;->current()C

    move-result v4

    invoke-static {v4}, Lorg/jsoup/parser/TokenQueue;->isNewline(C)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 356
    iget-object v2, p0, Lorg/jsoup/parser/TokenQueue;->reader:Lorg/jsoup/parser/CharacterReader;

    invoke-virtual {v2}, Lorg/jsoup/parser/CharacterReader;->unconsume()V

    .line 357
    goto :goto_1

    .line 359
    :cond_4
    invoke-direct {p0, v3}, Lorg/jsoup/parser/TokenQueue;->consumeCssEscapeSequenceInto(Ljava/lang/StringBuilder;)V

    goto :goto_0

    .line 365
    :cond_5
    :goto_1
    invoke-static {v3}, Lorg/jsoup/internal/StringUtil;->releaseBuilder(Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 327
    .end local v0    # "identifier":Ljava/lang/String;
    .end local v1    # "c":C
    .end local v3    # "out":Ljava/lang/StringBuilder;
    :cond_6
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "CSS identifier expected, but end of input found"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public consumeElementSelector()Ljava/lang/String;
    .locals 1

    .line 311
    sget-object v0, Lorg/jsoup/parser/TokenQueue;->ElementSelectorChars:[C

    invoke-direct {p0, v0}, Lorg/jsoup/parser/TokenQueue;->consumeEscapedCssIdentifier([C)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public consumeTo(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p1, "seq"    # Ljava/lang/String;

    .line 127
    iget-object v0, p0, Lorg/jsoup/parser/TokenQueue;->reader:Lorg/jsoup/parser/CharacterReader;

    invoke-virtual {v0, p1}, Lorg/jsoup/parser/CharacterReader;->consumeTo(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public varargs consumeToAny([Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .param p1, "seq"    # [Ljava/lang/String;

    .line 136
    invoke-static {}, Lorg/jsoup/internal/StringUtil;->borrowBuilder()Ljava/lang/StringBuilder;

    move-result-object v0

    .line 137
    .local v0, "sb":Ljava/lang/StringBuilder;
    :goto_0
    invoke-virtual {p0}, Lorg/jsoup/parser/TokenQueue;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    .line 138
    array-length v1, p1

    const/4 v2, 0x0

    :goto_1
    if-ge v2, v1, :cond_1

    aget-object v3, p1, v2

    .line 139
    .local v3, "s":Ljava/lang/String;
    iget-object v4, p0, Lorg/jsoup/parser/TokenQueue;->reader:Lorg/jsoup/parser/CharacterReader;

    invoke-virtual {v4, v3}, Lorg/jsoup/parser/CharacterReader;->matchesIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_2

    .line 138
    .end local v3    # "s":Ljava/lang/String;
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 141
    :cond_1
    invoke-virtual {p0}, Lorg/jsoup/parser/TokenQueue;->consume()C

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 143
    :cond_2
    :goto_2
    invoke-static {v0}, Lorg/jsoup/internal/StringUtil;->releaseBuilder(Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public consumeWhitespace()Z
    .locals 2

    .line 297
    const/4 v0, 0x0

    .line 298
    .local v0, "seen":Z
    :goto_0
    invoke-virtual {p0}, Lorg/jsoup/parser/TokenQueue;->matchesWhitespace()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 299
    invoke-virtual {p0}, Lorg/jsoup/parser/TokenQueue;->advance()V

    .line 300
    const/4 v0, 0x1

    goto :goto_0

    .line 302
    :cond_0
    return v0
.end method

.method current()C
    .locals 1

    .line 50
    iget-object v0, p0, Lorg/jsoup/parser/TokenQueue;->reader:Lorg/jsoup/parser/CharacterReader;

    invoke-virtual {v0}, Lorg/jsoup/parser/CharacterReader;->current()C

    move-result v0

    return v0
.end method

.method public isEmpty()Z
    .locals 1

    .line 31
    iget-object v0, p0, Lorg/jsoup/parser/TokenQueue;->reader:Lorg/jsoup/parser/CharacterReader;

    invoke-virtual {v0}, Lorg/jsoup/parser/CharacterReader;->isEmpty()Z

    move-result v0

    return v0
.end method

.method public matchChomp(C)Z
    .locals 1
    .param p1, "c"    # C

    .line 87
    iget-object v0, p0, Lorg/jsoup/parser/TokenQueue;->reader:Lorg/jsoup/parser/CharacterReader;

    invoke-virtual {v0, p1}, Lorg/jsoup/parser/CharacterReader;->matches(C)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 88
    invoke-virtual {p0}, Lorg/jsoup/parser/TokenQueue;->consume()C

    .line 89
    const/4 v0, 0x1

    return v0

    .line 91
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public matchChomp(Ljava/lang/String;)Z
    .locals 1
    .param p1, "seq"    # Ljava/lang/String;

    .line 82
    iget-object v0, p0, Lorg/jsoup/parser/TokenQueue;->reader:Lorg/jsoup/parser/CharacterReader;

    invoke-virtual {v0, p1}, Lorg/jsoup/parser/CharacterReader;->matchConsumeIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public matches(C)Z
    .locals 1
    .param p1, "c"    # C

    .line 64
    iget-object v0, p0, Lorg/jsoup/parser/TokenQueue;->reader:Lorg/jsoup/parser/CharacterReader;

    invoke-virtual {v0, p1}, Lorg/jsoup/parser/CharacterReader;->matches(C)Z

    move-result v0

    return v0
.end method

.method public matches(Ljava/lang/String;)Z
    .locals 1
    .param p1, "seq"    # Ljava/lang/String;

    .line 59
    iget-object v0, p0, Lorg/jsoup/parser/TokenQueue;->reader:Lorg/jsoup/parser/CharacterReader;

    invoke-virtual {v0, p1}, Lorg/jsoup/parser/CharacterReader;->matchesIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public varargs matchesAny([C)Z
    .locals 1
    .param p1, "seq"    # [C

    .line 73
    iget-object v0, p0, Lorg/jsoup/parser/TokenQueue;->reader:Lorg/jsoup/parser/CharacterReader;

    invoke-virtual {v0, p1}, Lorg/jsoup/parser/CharacterReader;->matchesAny([C)Z

    move-result v0

    return v0
.end method

.method public matchesWhitespace()Z
    .locals 1

    .line 99
    iget-object v0, p0, Lorg/jsoup/parser/TokenQueue;->reader:Lorg/jsoup/parser/CharacterReader;

    invoke-virtual {v0}, Lorg/jsoup/parser/CharacterReader;->current()C

    move-result v0

    invoke-static {v0}, Lorg/jsoup/internal/StringUtil;->isWhitespace(I)Z

    move-result v0

    return v0
.end method

.method public matchesWord()Z
    .locals 1

    .line 107
    iget-object v0, p0, Lorg/jsoup/parser/TokenQueue;->reader:Lorg/jsoup/parser/CharacterReader;

    invoke-virtual {v0}, Lorg/jsoup/parser/CharacterReader;->current()C

    move-result v0

    invoke-static {v0}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result v0

    return v0
.end method

.method public remainder()Ljava/lang/String;
    .locals 1

    .line 463
    iget-object v0, p0, Lorg/jsoup/parser/TokenQueue;->reader:Lorg/jsoup/parser/CharacterReader;

    invoke-virtual {v0}, Lorg/jsoup/parser/CharacterReader;->consumeToEnd()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 468
    iget-object v0, p0, Lorg/jsoup/parser/TokenQueue;->reader:Lorg/jsoup/parser/CharacterReader;

    invoke-virtual {v0}, Lorg/jsoup/parser/CharacterReader;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
