.class public Lorg/jsoup/nodes/Entities;
.super Ljava/lang/Object;
.source "Entities.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jsoup/nodes/Entities$EscapeMode;,
        Lorg/jsoup/nodes/Entities$CoreCharset;
    }
.end annotation


# static fields
.field private static final BaseCount:I = 0x6a

.field static final ForAttribute:I = 0x2

.field static final ForText:I = 0x1

.field private static final LocalEncoder:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/nio/charset/CharsetEncoder;",
            ">;"
        }
    .end annotation
.end field

.field static final Normalise:I = 0x4

.field static final TrimLeading:I = 0x8

.field static final TrimTrailing:I = 0x10

.field private static final baseSorted:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final charBuf:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "[C>;"
        }
    .end annotation
.end field

.field private static final codeDelims:[C

.field static final codepointRadix:I = 0x24

.field private static final empty:I = -0x1

.field private static final emptyName:Ljava/lang/String; = ""

.field private static final multipoints:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 36
    const/4 v0, 0x2

    new-array v0, v0, [C

    fill-array-data v0, :array_0

    sput-object v0, Lorg/jsoup/nodes/Entities;->codeDelims:[C

    .line 37
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lorg/jsoup/nodes/Entities;->multipoints:Ljava/util/HashMap;

    .line 40
    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0x6a

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    sput-object v0, Lorg/jsoup/nodes/Entities;->baseSorted:Ljava/util/ArrayList;

    .line 284
    new-instance v0, Lorg/jsoup/nodes/Entities$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/jsoup/nodes/Entities$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0}, Ljava/lang/ThreadLocal;->withInitial(Ljava/util/function/Supplier;)Ljava/lang/ThreadLocal;

    move-result-object v0

    sput-object v0, Lorg/jsoup/nodes/Entities;->charBuf:Ljava/lang/ThreadLocal;

    .line 374
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lorg/jsoup/nodes/Entities;->LocalEncoder:Ljava/lang/ThreadLocal;

    return-void

    nop

    :array_0
    .array-data 2
        0x2cs
        0x3bs
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 91
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 92
    return-void
.end method

.method static synthetic access$000()Ljava/util/ArrayList;
    .locals 1

    .line 25
    sget-object v0, Lorg/jsoup/nodes/Entities;->baseSorted:Ljava/util/ArrayList;

    return-object v0
.end method

.method static synthetic access$100(Lorg/jsoup/nodes/Entities$EscapeMode;Ljava/lang/String;I)V
    .locals 0
    .param p0, "x0"    # Lorg/jsoup/nodes/Entities$EscapeMode;
    .param p1, "x1"    # Ljava/lang/String;
    .param p2, "x2"    # I

    .line 25
    invoke-static {p0, p1, p2}, Lorg/jsoup/nodes/Entities;->load(Lorg/jsoup/nodes/Entities$EscapeMode;Ljava/lang/String;I)V

    return-void
.end method

.method private static appendApos(Lorg/jsoup/internal/QuietAppendable;ILorg/jsoup/nodes/Entities$EscapeMode;)V
    .locals 1
    .param p0, "accum"    # Lorg/jsoup/internal/QuietAppendable;
    .param p1, "options"    # I
    .param p2, "escapeMode"    # Lorg/jsoup/nodes/Entities$EscapeMode;

    .line 292
    and-int/lit8 v0, p1, 0x2

    if-eqz v0, :cond_1

    and-int/lit8 v0, p1, 0x1

    if-eqz v0, :cond_1

    .line 293
    sget-object v0, Lorg/jsoup/nodes/Entities$EscapeMode;->xhtml:Lorg/jsoup/nodes/Entities$EscapeMode;

    if-ne p2, v0, :cond_0

    const-string v0, "&#x27;"

    invoke-virtual {p0, v0}, Lorg/jsoup/internal/QuietAppendable;->append(Ljava/lang/CharSequence;)Lorg/jsoup/internal/QuietAppendable;

    goto :goto_0

    .line 294
    :cond_0
    const-string v0, "&apos;"

    invoke-virtual {p0, v0}, Lorg/jsoup/internal/QuietAppendable;->append(Ljava/lang/CharSequence;)Lorg/jsoup/internal/QuietAppendable;

    goto :goto_0

    .line 296
    :cond_1
    const/16 v0, 0x27

    invoke-virtual {p0, v0}, Lorg/jsoup/internal/QuietAppendable;->append(C)Lorg/jsoup/internal/QuietAppendable;

    .line 298
    :goto_0
    return-void
.end method

.method private static appendEncoded(Lorg/jsoup/internal/QuietAppendable;Lorg/jsoup/nodes/Entities$EscapeMode;I)V
    .locals 4
    .param p0, "accum"    # Lorg/jsoup/internal/QuietAppendable;
    .param p1, "escapeMode"    # Lorg/jsoup/nodes/Entities$EscapeMode;
    .param p2, "codePoint"    # I

    .line 301
    invoke-virtual {p1, p2}, Lorg/jsoup/nodes/Entities$EscapeMode;->nameForCodepoint(I)Ljava/lang/String;

    move-result-object v0

    .line 302
    .local v0, "name":Ljava/lang/String;
    const-string v1, ""

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/16 v2, 0x3b

    if-nez v1, :cond_0

    .line 303
    const/16 v1, 0x26

    invoke-virtual {p0, v1}, Lorg/jsoup/internal/QuietAppendable;->append(C)Lorg/jsoup/internal/QuietAppendable;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/jsoup/internal/QuietAppendable;->append(Ljava/lang/CharSequence;)Lorg/jsoup/internal/QuietAppendable;

    move-result-object v1

    invoke-virtual {v1, v2}, Lorg/jsoup/internal/QuietAppendable;->append(C)Lorg/jsoup/internal/QuietAppendable;

    goto :goto_0

    .line 305
    :cond_0
    const-string v1, "&#x"

    invoke-virtual {p0, v1}, Lorg/jsoup/internal/QuietAppendable;->append(Ljava/lang/CharSequence;)Lorg/jsoup/internal/QuietAppendable;

    move-result-object v1

    invoke-static {p2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lorg/jsoup/internal/QuietAppendable;->append(Ljava/lang/CharSequence;)Lorg/jsoup/internal/QuietAppendable;

    move-result-object v1

    invoke-virtual {v1, v2}, Lorg/jsoup/internal/QuietAppendable;->append(C)Lorg/jsoup/internal/QuietAppendable;

    .line 306
    :goto_0
    return-void
.end method

.method private static appendEscaped(ILorg/jsoup/internal/QuietAppendable;ILorg/jsoup/nodes/Entities$EscapeMode;Lorg/jsoup/nodes/Entities$CoreCharset;Ljava/nio/charset/CharsetEncoder;)V
    .locals 4
    .param p0, "codePoint"    # I
    .param p1, "accum"    # Lorg/jsoup/internal/QuietAppendable;
    .param p2, "options"    # I
    .param p3, "escapeMode"    # Lorg/jsoup/nodes/Entities$EscapeMode;
    .param p4, "coreCharset"    # Lorg/jsoup/nodes/Entities$CoreCharset;
    .param p5, "fallback"    # Ljava/nio/charset/CharsetEncoder;

    .line 233
    sget-object v0, Lorg/jsoup/nodes/Entities$EscapeMode;->xhtml:Lorg/jsoup/nodes/Entities$EscapeMode;

    if-ne v0, p3, :cond_0

    invoke-static {p0}, Lorg/jsoup/nodes/Entities;->isValidXmlChar(I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 234
    return-void

    .line 238
    :cond_0
    int-to-char v0, p0

    .line 239
    .local v0, "c":C
    const/high16 v1, 0x10000

    if-ge p0, v1, :cond_4

    .line 241
    sparse-switch v0, :sswitch_data_0

    .line 269
    const/16 v1, 0x20

    if-lt v0, v1, :cond_3

    invoke-static {p4, v0, p5}, Lorg/jsoup/nodes/Entities;->canEncode(Lorg/jsoup/nodes/Entities$CoreCharset;CLjava/nio/charset/CharsetEncoder;)Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_0

    .line 246
    :sswitch_0
    invoke-static {p1, p3}, Lorg/jsoup/nodes/Entities;->appendNbsp(Lorg/jsoup/internal/QuietAppendable;Lorg/jsoup/nodes/Entities$EscapeMode;)V

    .line 247
    goto :goto_1

    .line 252
    :sswitch_1
    const-string v1, "&gt;"

    invoke-virtual {p1, v1}, Lorg/jsoup/internal/QuietAppendable;->append(Ljava/lang/CharSequence;)Lorg/jsoup/internal/QuietAppendable;

    .line 253
    goto :goto_1

    .line 249
    :sswitch_2
    const-string v1, "&lt;"

    invoke-virtual {p1, v1}, Lorg/jsoup/internal/QuietAppendable;->append(Ljava/lang/CharSequence;)Lorg/jsoup/internal/QuietAppendable;

    .line 250
    goto :goto_1

    .line 260
    :sswitch_3
    invoke-static {p1, p2, p3}, Lorg/jsoup/nodes/Entities;->appendApos(Lorg/jsoup/internal/QuietAppendable;ILorg/jsoup/nodes/Entities$EscapeMode;)V

    .line 261
    goto :goto_1

    .line 243
    :sswitch_4
    const-string v1, "&amp;"

    invoke-virtual {p1, v1}, Lorg/jsoup/internal/QuietAppendable;->append(Ljava/lang/CharSequence;)Lorg/jsoup/internal/QuietAppendable;

    .line 244
    goto :goto_1

    .line 255
    :sswitch_5
    and-int/lit8 v1, p2, 0x2

    if-eqz v1, :cond_1

    const-string v1, "&quot;"

    invoke-virtual {p1, v1}, Lorg/jsoup/internal/QuietAppendable;->append(Ljava/lang/CharSequence;)Lorg/jsoup/internal/QuietAppendable;

    goto :goto_1

    .line 256
    :cond_1
    invoke-virtual {p1, v0}, Lorg/jsoup/internal/QuietAppendable;->append(C)Lorg/jsoup/internal/QuietAppendable;

    .line 257
    goto :goto_1

    .line 266
    :sswitch_6
    invoke-virtual {p1, v0}, Lorg/jsoup/internal/QuietAppendable;->append(C)Lorg/jsoup/internal/QuietAppendable;

    .line 267
    goto :goto_1

    .line 270
    :cond_2
    invoke-virtual {p1, v0}, Lorg/jsoup/internal/QuietAppendable;->append(C)Lorg/jsoup/internal/QuietAppendable;

    goto :goto_1

    .line 269
    :cond_3
    :goto_0
    invoke-static {p1, p3, p0}, Lorg/jsoup/nodes/Entities;->appendEncoded(Lorg/jsoup/internal/QuietAppendable;Lorg/jsoup/nodes/Entities$EscapeMode;I)V

    goto :goto_1

    .line 273
    :cond_4
    invoke-static {p4, v0, p5}, Lorg/jsoup/nodes/Entities;->canEncode(Lorg/jsoup/nodes/Entities$CoreCharset;CLjava/nio/charset/CharsetEncoder;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 275
    sget-object v1, Lorg/jsoup/nodes/Entities;->charBuf:Ljava/lang/ThreadLocal;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [C

    .line 276
    .local v1, "chars":[C
    const/4 v2, 0x0

    invoke-static {p0, v1, v2}, Ljava/lang/Character;->toChars(I[CI)I

    move-result v3

    .line 277
    .local v3, "len":I
    invoke-virtual {p1, v1, v2, v3}, Lorg/jsoup/internal/QuietAppendable;->append([CII)Lorg/jsoup/internal/QuietAppendable;

    .line 278
    .end local v1    # "chars":[C
    .end local v3    # "len":I
    goto :goto_1

    .line 279
    :cond_5
    invoke-static {p1, p3, p0}, Lorg/jsoup/nodes/Entities;->appendEncoded(Lorg/jsoup/internal/QuietAppendable;Lorg/jsoup/nodes/Entities$EscapeMode;I)V

    .line 282
    :goto_1
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x9 -> :sswitch_6
        0xa -> :sswitch_6
        0xd -> :sswitch_6
        0x22 -> :sswitch_5
        0x26 -> :sswitch_4
        0x27 -> :sswitch_3
        0x3c -> :sswitch_2
        0x3e -> :sswitch_1
        0xa0 -> :sswitch_0
    .end sparse-switch
.end method

.method private static appendNbsp(Lorg/jsoup/internal/QuietAppendable;Lorg/jsoup/nodes/Entities$EscapeMode;)V
    .locals 1
    .param p0, "accum"    # Lorg/jsoup/internal/QuietAppendable;
    .param p1, "escapeMode"    # Lorg/jsoup/nodes/Entities$EscapeMode;

    .line 287
    sget-object v0, Lorg/jsoup/nodes/Entities$EscapeMode;->xhtml:Lorg/jsoup/nodes/Entities$EscapeMode;

    if-eq p1, v0, :cond_0

    const-string v0, "&nbsp;"

    invoke-virtual {p0, v0}, Lorg/jsoup/internal/QuietAppendable;->append(Ljava/lang/CharSequence;)Lorg/jsoup/internal/QuietAppendable;

    goto :goto_0

    .line 288
    :cond_0
    const-string v0, "&#xa0;"

    invoke-virtual {p0, v0}, Lorg/jsoup/internal/QuietAppendable;->append(Ljava/lang/CharSequence;)Lorg/jsoup/internal/QuietAppendable;

    .line 289
    :goto_0
    return-void
.end method

.method private static canEncode(Lorg/jsoup/nodes/Entities$CoreCharset;CLjava/nio/charset/CharsetEncoder;)Z
    .locals 3
    .param p0, "charset"    # Lorg/jsoup/nodes/Entities$CoreCharset;
    .param p1, "c"    # C
    .param p2, "fallback"    # Ljava/nio/charset/CharsetEncoder;

    .line 344
    sget-object v0, Lorg/jsoup/nodes/Entities$1;->$SwitchMap$org$jsoup$nodes$Entities$CoreCharset:[I

    invoke-virtual {p0}, Lorg/jsoup/nodes/Entities$CoreCharset;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_0

    .line 350
    invoke-virtual {p2, p1}, Ljava/nio/charset/CharsetEncoder;->canEncode(C)Z

    move-result v0

    return v0

    .line 348
    :pswitch_0
    const v0, 0xd800

    if-lt p1, v0, :cond_1

    const v0, 0xe000

    if-lt p1, v0, :cond_0

    goto :goto_0

    :cond_0
    move v1, v2

    :cond_1
    :goto_0
    return v1

    .line 346
    :pswitch_1
    const/16 v0, 0x80

    if-ge p1, v0, :cond_2

    goto :goto_1

    :cond_2
    move v1, v2

    :goto_1
    return v1

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static codepointsForName(Ljava/lang/String;[I)I
    .locals 5
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "codepoints"    # [I

    .line 132
    sget-object v0, Lorg/jsoup/nodes/Entities;->multipoints:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 133
    .local v0, "val":Ljava/lang/String;
    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 134
    invoke-virtual {v0, v2}, Ljava/lang/String;->codePointAt(I)I

    move-result v3

    aput v3, p1, v2

    .line 135
    invoke-virtual {v0, v1}, Ljava/lang/String;->codePointAt(I)I

    move-result v2

    aput v2, p1, v1

    .line 136
    const/4 v1, 0x2

    return v1

    .line 138
    :cond_0
    sget-object v3, Lorg/jsoup/nodes/Entities$EscapeMode;->extended:Lorg/jsoup/nodes/Entities$EscapeMode;

    invoke-virtual {v3, p0}, Lorg/jsoup/nodes/Entities$EscapeMode;->codepointForName(Ljava/lang/String;)I

    move-result v3

    .line 139
    .local v3, "codepoint":I
    const/4 v4, -0x1

    if-eq v3, v4, :cond_1

    .line 140
    aput v3, p1, v2

    .line 141
    return v1

    .line 143
    :cond_1
    return v2
.end method

.method private static doEscape(Ljava/lang/String;Lorg/jsoup/internal/QuietAppendable;Lorg/jsoup/nodes/Entities$EscapeMode;Ljava/nio/charset/Charset;I)V
    .locals 11
    .param p0, "data"    # Ljava/lang/String;
    .param p1, "accum"    # Lorg/jsoup/internal/QuietAppendable;
    .param p2, "mode"    # Lorg/jsoup/nodes/Entities$EscapeMode;
    .param p3, "charset"    # Ljava/nio/charset/Charset;
    .param p4, "options"    # I

    .line 195
    invoke-virtual {p3}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/jsoup/nodes/Entities$CoreCharset;->byName(Ljava/lang/String;)Lorg/jsoup/nodes/Entities$CoreCharset;

    move-result-object v5

    .line 196
    .local v5, "coreCharset":Lorg/jsoup/nodes/Entities$CoreCharset;
    invoke-static {p3}, Lorg/jsoup/nodes/Entities;->encoderFor(Ljava/nio/charset/Charset;)Ljava/nio/charset/CharsetEncoder;

    move-result-object v6

    .line 197
    .local v6, "fallback":Ljava/nio/charset/CharsetEncoder;
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    .line 200
    .local v0, "length":I
    const/4 v1, 0x0

    .line 201
    .local v1, "lastWasWhite":Z
    const/4 v2, 0x0

    .line 202
    .local v2, "reachedNonWhite":Z
    const/4 v3, 0x0

    .line 203
    .local v3, "skipped":Z
    const/4 v4, 0x0

    move v7, v4

    .local v7, "offset":I
    :goto_0
    if-ge v7, v0, :cond_6

    .line 204
    move v4, v1

    .end local v1    # "lastWasWhite":Z
    .local v4, "lastWasWhite":Z
    invoke-virtual {p0, v7}, Ljava/lang/String;->codePointAt(I)I

    move-result v1

    .line 206
    .local v1, "codePoint":I
    and-int/lit8 v8, p4, 0x4

    if-eqz v8, :cond_5

    .line 207
    invoke-static {v1}, Lorg/jsoup/internal/StringUtil;->isWhitespace(I)Z

    move-result v8

    const/16 v9, 0x20

    if-eqz v8, :cond_3

    .line 208
    and-int/lit8 v8, p4, 0x8

    if-eqz v8, :cond_0

    if-nez v2, :cond_0

    goto :goto_2

    .line 209
    :cond_0
    if-eqz v4, :cond_1

    goto :goto_2

    .line 210
    :cond_1
    and-int/lit8 v8, p4, 0x10

    if-eqz v8, :cond_2

    .line 211
    const/4 v3, 0x1

    .line 212
    goto :goto_2

    .line 214
    :cond_2
    invoke-virtual {p1, v9}, Lorg/jsoup/internal/QuietAppendable;->append(C)Lorg/jsoup/internal/QuietAppendable;

    .line 215
    const/4 v4, 0x1

    .line 216
    goto :goto_2

    .line 218
    :cond_3
    const/4 v4, 0x0

    .line 219
    const/4 v2, 0x1

    .line 220
    if-eqz v3, :cond_4

    .line 221
    invoke-virtual {p1, v9}, Lorg/jsoup/internal/QuietAppendable;->append(C)Lorg/jsoup/internal/QuietAppendable;

    .line 222
    const/4 v3, 0x0

    move v9, v2

    move v10, v3

    move v8, v4

    goto :goto_1

    .line 220
    :cond_4
    move v9, v2

    move v10, v3

    move v8, v4

    goto :goto_1

    .line 206
    :cond_5
    move v9, v2

    move v10, v3

    move v8, v4

    .line 226
    .end local v2    # "reachedNonWhite":Z
    .end local v3    # "skipped":Z
    .end local v4    # "lastWasWhite":Z
    .local v8, "lastWasWhite":Z
    .local v9, "reachedNonWhite":Z
    .local v10, "skipped":Z
    :goto_1
    move-object v2, p1

    move-object v4, p2

    move v3, p4

    .end local p1    # "accum":Lorg/jsoup/internal/QuietAppendable;
    .end local p2    # "mode":Lorg/jsoup/nodes/Entities$EscapeMode;
    .end local p4    # "options":I
    .local v2, "accum":Lorg/jsoup/internal/QuietAppendable;
    .local v3, "options":I
    .local v4, "mode":Lorg/jsoup/nodes/Entities$EscapeMode;
    invoke-static/range {v1 .. v6}, Lorg/jsoup/nodes/Entities;->appendEscaped(ILorg/jsoup/internal/QuietAppendable;ILorg/jsoup/nodes/Entities$EscapeMode;Lorg/jsoup/nodes/Entities$CoreCharset;Ljava/nio/charset/CharsetEncoder;)V

    move v4, v8

    move v2, v9

    move v3, v10

    .line 203
    .end local v8    # "lastWasWhite":Z
    .end local v9    # "reachedNonWhite":Z
    .end local v10    # "skipped":Z
    .local v2, "reachedNonWhite":Z
    .local v3, "skipped":Z
    .local v4, "lastWasWhite":Z
    .restart local p1    # "accum":Lorg/jsoup/internal/QuietAppendable;
    .restart local p2    # "mode":Lorg/jsoup/nodes/Entities$EscapeMode;
    .restart local p4    # "options":I
    :goto_2
    invoke-static {v1}, Ljava/lang/Character;->charCount(I)I

    move-result v8

    add-int/2addr v7, v8

    move v1, v4

    goto :goto_0

    .line 228
    .end local v4    # "lastWasWhite":Z
    .end local v7    # "offset":I
    .local v1, "lastWasWhite":Z
    :cond_6
    return-void
.end method

.method private static encoderFor(Ljava/nio/charset/Charset;)Ljava/nio/charset/CharsetEncoder;
    .locals 2
    .param p0, "charset"    # Ljava/nio/charset/Charset;

    .line 376
    sget-object v0, Lorg/jsoup/nodes/Entities;->LocalEncoder:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/nio/charset/CharsetEncoder;

    .line 377
    .local v0, "encoder":Ljava/nio/charset/CharsetEncoder;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/nio/charset/CharsetEncoder;->charset()Ljava/nio/charset/Charset;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/nio/charset/Charset;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 378
    :cond_0
    invoke-virtual {p0}, Ljava/nio/charset/Charset;->newEncoder()Ljava/nio/charset/CharsetEncoder;

    move-result-object v0

    .line 379
    sget-object v1, Lorg/jsoup/nodes/Entities;->LocalEncoder:Ljava/lang/ThreadLocal;

    invoke-virtual {v1, v0}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 381
    :cond_1
    return-object v0
.end method

.method public static escape(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p0, "data"    # Ljava/lang/String;

    .line 180
    sget-object v0, Lorg/jsoup/nodes/Entities$EscapeMode;->base:Lorg/jsoup/nodes/Entities$EscapeMode;

    sget-object v1, Lorg/jsoup/helper/DataUtil;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {p0, v0, v1}, Lorg/jsoup/nodes/Entities;->escapeString(Ljava/lang/String;Lorg/jsoup/nodes/Entities$EscapeMode;Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static escape(Ljava/lang/String;Lorg/jsoup/nodes/Document$OutputSettings;)Ljava/lang/String;
    .locals 2
    .param p0, "data"    # Ljava/lang/String;
    .param p1, "out"    # Lorg/jsoup/nodes/Document$OutputSettings;

    .line 169
    invoke-virtual {p1}, Lorg/jsoup/nodes/Document$OutputSettings;->escapeMode()Lorg/jsoup/nodes/Entities$EscapeMode;

    move-result-object v0

    invoke-virtual {p1}, Lorg/jsoup/nodes/Document$OutputSettings;->charset()Ljava/nio/charset/Charset;

    move-result-object v1

    invoke-static {p0, v0, v1}, Lorg/jsoup/nodes/Entities;->escapeString(Ljava/lang/String;Lorg/jsoup/nodes/Entities$EscapeMode;Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static escape(Lorg/jsoup/internal/QuietAppendable;Ljava/lang/String;Lorg/jsoup/nodes/Document$OutputSettings;I)V
    .locals 2
    .param p0, "accum"    # Lorg/jsoup/internal/QuietAppendable;
    .param p1, "data"    # Ljava/lang/String;
    .param p2, "out"    # Lorg/jsoup/nodes/Document$OutputSettings;
    .param p3, "options"    # I

    .line 191
    invoke-virtual {p2}, Lorg/jsoup/nodes/Document$OutputSettings;->escapeMode()Lorg/jsoup/nodes/Entities$EscapeMode;

    move-result-object v0

    invoke-virtual {p2}, Lorg/jsoup/nodes/Document$OutputSettings;->charset()Ljava/nio/charset/Charset;

    move-result-object v1

    invoke-static {p1, p0, v0, v1, p3}, Lorg/jsoup/nodes/Entities;->doEscape(Ljava/lang/String;Lorg/jsoup/internal/QuietAppendable;Lorg/jsoup/nodes/Entities$EscapeMode;Ljava/nio/charset/Charset;I)V

    .line 192
    return-void
.end method

.method private static escapeString(Ljava/lang/String;Lorg/jsoup/nodes/Entities$EscapeMode;Ljava/nio/charset/Charset;)Ljava/lang/String;
    .locals 3
    .param p0, "data"    # Ljava/lang/String;
    .param p1, "escapeMode"    # Lorg/jsoup/nodes/Entities$EscapeMode;
    .param p2, "charset"    # Ljava/nio/charset/Charset;

    .line 184
    if-nez p0, :cond_0

    const-string v0, ""

    return-object v0

    .line 185
    :cond_0
    invoke-static {}, Lorg/jsoup/internal/StringUtil;->borrowBuilder()Ljava/lang/StringBuilder;

    move-result-object v0

    .line 186
    .local v0, "sb":Ljava/lang/StringBuilder;
    invoke-static {v0}, Lorg/jsoup/internal/QuietAppendable;->wrap(Ljava/lang/Appendable;)Lorg/jsoup/internal/QuietAppendable;

    move-result-object v1

    const/4 v2, 0x3

    invoke-static {p0, v1, p1, p2, v2}, Lorg/jsoup/nodes/Entities;->doEscape(Ljava/lang/String;Lorg/jsoup/internal/QuietAppendable;Lorg/jsoup/nodes/Entities$EscapeMode;Ljava/nio/charset/Charset;I)V

    .line 187
    invoke-static {v0}, Lorg/jsoup/internal/StringUtil;->releaseBuilder(Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public static findPrefix(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p0, "input"    # Ljava/lang/String;

    .line 152
    sget-object v0, Lorg/jsoup/nodes/Entities;->baseSorted:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 153
    .local v1, "name":Ljava/lang/String;
    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    .line 154
    .end local v1    # "name":Ljava/lang/String;
    :cond_0
    goto :goto_0

    .line 155
    :cond_1
    const-string v0, ""

    return-object v0
.end method

.method public static getByName(Ljava/lang/String;)Ljava/lang/String;
    .locals 6
    .param p0, "name"    # Ljava/lang/String;

    .line 122
    sget-object v0, Lorg/jsoup/nodes/Entities;->multipoints:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 123
    .local v0, "val":Ljava/lang/String;
    if-eqz v0, :cond_0

    .line 124
    return-object v0

    .line 125
    :cond_0
    sget-object v1, Lorg/jsoup/nodes/Entities$EscapeMode;->extended:Lorg/jsoup/nodes/Entities$EscapeMode;

    invoke-virtual {v1, p0}, Lorg/jsoup/nodes/Entities$EscapeMode;->codepointForName(Ljava/lang/String;)I

    move-result v1

    .line 126
    .local v1, "codepoint":I
    const/4 v2, -0x1

    if-eq v1, v2, :cond_1

    .line 127
    new-instance v2, Ljava/lang/String;

    filled-new-array {v1}, [I

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    invoke-direct {v2, v3, v4, v5}, Ljava/lang/String;-><init>([III)V

    return-object v2

    .line 128
    :cond_1
    const-string v2, ""

    return-object v2
.end method

.method public static isBaseNamedEntity(Ljava/lang/String;)Z
    .locals 2
    .param p0, "name"    # Ljava/lang/String;

    .line 112
    sget-object v0, Lorg/jsoup/nodes/Entities$EscapeMode;->base:Lorg/jsoup/nodes/Entities$EscapeMode;

    invoke-virtual {v0, p0}, Lorg/jsoup/nodes/Entities$EscapeMode;->codepointForName(Ljava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static isNamedEntity(Ljava/lang/String;)Z
    .locals 2
    .param p0, "name"    # Ljava/lang/String;

    .line 101
    sget-object v0, Lorg/jsoup/nodes/Entities$EscapeMode;->extended:Lorg/jsoup/nodes/Entities$EscapeMode;

    invoke-virtual {v0, p0}, Lorg/jsoup/nodes/Entities$EscapeMode;->codepointForName(Ljava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static isValidXmlChar(I)Z
    .locals 1
    .param p0, "codePoint"    # I

    .line 357
    const/16 v0, 0x9

    if-eq p0, v0, :cond_3

    const/16 v0, 0xa

    if-eq p0, v0, :cond_3

    const/16 v0, 0xd

    if-eq p0, v0, :cond_3

    const/16 v0, 0x20

    if-lt p0, v0, :cond_0

    const v0, 0xd7ff

    if-le p0, v0, :cond_3

    :cond_0
    const v0, 0xe000

    if-lt p0, v0, :cond_1

    const v0, 0xfffd

    if-le p0, v0, :cond_3

    :cond_1
    const/high16 v0, 0x10000

    if-lt p0, v0, :cond_2

    const v0, 0x10ffff

    if-gt p0, v0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    goto :goto_1

    :cond_3
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method static synthetic lambda$static$0()[C
    .locals 1

    .line 284
    const/4 v0, 0x2

    new-array v0, v0, [C

    return-object v0
.end method

.method private static load(Lorg/jsoup/nodes/Entities$EscapeMode;Ljava/lang/String;I)V
    .locals 13
    .param p0, "e"    # Lorg/jsoup/nodes/Entities$EscapeMode;
    .param p1, "pointsData"    # Ljava/lang/String;
    .param p2, "size"    # I

    .line 385
    new-array v0, p2, [Ljava/lang/String;

    invoke-static {p0, v0}, Lorg/jsoup/nodes/Entities$EscapeMode;->access$202(Lorg/jsoup/nodes/Entities$EscapeMode;[Ljava/lang/String;)[Ljava/lang/String;

    .line 386
    new-array v0, p2, [I

    invoke-static {p0, v0}, Lorg/jsoup/nodes/Entities$EscapeMode;->access$302(Lorg/jsoup/nodes/Entities$EscapeMode;[I)[I

    .line 387
    new-array v0, p2, [I

    invoke-static {p0, v0}, Lorg/jsoup/nodes/Entities$EscapeMode;->access$402(Lorg/jsoup/nodes/Entities$EscapeMode;[I)[I

    .line 388
    new-array v0, p2, [Ljava/lang/String;

    invoke-static {p0, v0}, Lorg/jsoup/nodes/Entities$EscapeMode;->access$502(Lorg/jsoup/nodes/Entities$EscapeMode;[Ljava/lang/String;)[Ljava/lang/String;

    .line 390
    const/4 v0, 0x0

    .line 391
    .local v0, "i":I
    new-instance v1, Lorg/jsoup/parser/CharacterReader;

    invoke-direct {v1, p1}, Lorg/jsoup/parser/CharacterReader;-><init>(Ljava/lang/String;)V

    .line 392
    .local v1, "reader":Lorg/jsoup/parser/CharacterReader;
    :goto_0
    :try_start_0
    invoke-virtual {v1}, Lorg/jsoup/parser/CharacterReader;->isEmpty()Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_2

    .line 395
    const/16 v2, 0x3d

    invoke-virtual {v1, v2}, Lorg/jsoup/parser/CharacterReader;->consumeTo(C)Ljava/lang/String;

    move-result-object v2

    .line 396
    .local v2, "name":Ljava/lang/String;
    invoke-virtual {v1}, Lorg/jsoup/parser/CharacterReader;->advance()V

    .line 397
    sget-object v4, Lorg/jsoup/nodes/Entities;->codeDelims:[C

    invoke-virtual {v1, v4}, Lorg/jsoup/parser/CharacterReader;->consumeToAny([C)Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0x24

    invoke-static {v4, v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v4

    .line 398
    .local v4, "cp1":I
    invoke-virtual {v1}, Lorg/jsoup/parser/CharacterReader;->current()C

    move-result v6

    .line 399
    .local v6, "codeDelim":C
    invoke-virtual {v1}, Lorg/jsoup/parser/CharacterReader;->advance()V

    .line 401
    const/16 v7, 0x2c

    if-ne v6, v7, :cond_0

    .line 402
    const/16 v7, 0x3b

    invoke-virtual {v1, v7}, Lorg/jsoup/parser/CharacterReader;->consumeTo(C)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v7

    .line 403
    .local v7, "cp2":I
    invoke-virtual {v1}, Lorg/jsoup/parser/CharacterReader;->advance()V

    goto :goto_1

    .line 405
    .end local v7    # "cp2":I
    :cond_0
    const/4 v7, -0x1

    .line 407
    .restart local v7    # "cp2":I
    :goto_1
    const/16 v8, 0x26

    invoke-virtual {v1, v8}, Lorg/jsoup/parser/CharacterReader;->consumeTo(C)Ljava/lang/String;

    move-result-object v8

    .line 408
    .local v8, "indexS":Ljava/lang/String;
    invoke-static {v8, v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v5

    .line 409
    .local v5, "index":I
    invoke-virtual {v1}, Lorg/jsoup/parser/CharacterReader;->advance()V

    .line 411
    invoke-static {p0}, Lorg/jsoup/nodes/Entities$EscapeMode;->access$200(Lorg/jsoup/nodes/Entities$EscapeMode;)[Ljava/lang/String;

    move-result-object v9

    aput-object v2, v9, v0

    .line 412
    invoke-static {p0}, Lorg/jsoup/nodes/Entities$EscapeMode;->access$300(Lorg/jsoup/nodes/Entities$EscapeMode;)[I

    move-result-object v9

    aput v4, v9, v0

    .line 413
    invoke-static {p0}, Lorg/jsoup/nodes/Entities$EscapeMode;->access$400(Lorg/jsoup/nodes/Entities$EscapeMode;)[I

    move-result-object v9

    aput v4, v9, v5

    .line 414
    invoke-static {p0}, Lorg/jsoup/nodes/Entities$EscapeMode;->access$500(Lorg/jsoup/nodes/Entities$EscapeMode;)[Ljava/lang/String;

    move-result-object v9

    aput-object v2, v9, v5

    .line 416
    const/4 v9, -0x1

    if-eq v7, v9, :cond_1

    .line 417
    sget-object v9, Lorg/jsoup/nodes/Entities;->multipoints:Ljava/util/HashMap;

    new-instance v10, Ljava/lang/String;

    filled-new-array {v4, v7}, [I

    move-result-object v11

    const/4 v12, 0x2

    invoke-direct {v10, v11, v3, v12}, Ljava/lang/String;-><init>([III)V

    invoke-virtual {v9, v2, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 419
    :cond_1
    nop

    .end local v2    # "name":Ljava/lang/String;
    .end local v4    # "cp1":I
    .end local v5    # "index":I
    .end local v6    # "codeDelim":C
    .end local v7    # "cp2":I
    .end local v8    # "indexS":Ljava/lang/String;
    add-int/lit8 v0, v0, 0x1

    .line 420
    goto :goto_0

    .line 422
    :cond_2
    if-ne v0, p2, :cond_3

    const/4 v3, 0x1

    :cond_3
    const-string v2, "Unexpected count of entities loaded"

    invoke-static {v3, v2}, Lorg/jsoup/helper/Validate;->isTrue(ZLjava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 423
    invoke-virtual {v1}, Lorg/jsoup/parser/CharacterReader;->close()V

    .line 424
    .end local v1    # "reader":Lorg/jsoup/parser/CharacterReader;
    return-void

    .line 391
    .restart local v1    # "reader":Lorg/jsoup/parser/CharacterReader;
    :catchall_0
    move-exception v2

    :try_start_1
    invoke-virtual {v1}, Lorg/jsoup/parser/CharacterReader;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v3

    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw v2
.end method

.method public static unescape(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p0, "string"    # Ljava/lang/String;

    .line 315
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lorg/jsoup/nodes/Entities;->unescape(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static unescape(Ljava/lang/String;Z)Ljava/lang/String;
    .locals 1
    .param p0, "string"    # Ljava/lang/String;
    .param p1, "strict"    # Z

    .line 326
    invoke-static {p0, p1}, Lorg/jsoup/parser/Parser;->unescapeEntities(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
