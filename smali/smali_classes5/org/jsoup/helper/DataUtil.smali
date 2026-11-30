.class public final Lorg/jsoup/helper/DataUtil;
.super Ljava/lang/Object;
.source "DataUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jsoup/helper/DataUtil$CharsetDoc;
    }
.end annotation


# static fields
.field public static final UTF_8:Ljava/nio/charset/Charset;

.field static final boundaryLength:I = 0x20

.field private static final charsetPattern:Ljava/util/regex/Pattern;

.field static final defaultCharsetName:Ljava/lang/String;

.field private static final firstReadBufferSize:I = 0x1400

.field private static final metaCharset:Lorg/jsoup/select/Evaluator;

.field private static final mimeBoundaryChars:[C


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 47
    const-string v0, "(?i)\\bcharset=\\s*(?:[\"\'])?([^\\s,;\"\']*)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/jsoup/helper/DataUtil;->charsetPattern:Ljava/util/regex/Pattern;

    .line 48
    const-string v0, "UTF-8"

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    sput-object v0, Lorg/jsoup/helper/DataUtil;->UTF_8:Ljava/nio/charset/Charset;

    .line 49
    sget-object v0, Lorg/jsoup/helper/DataUtil;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/jsoup/helper/DataUtil;->defaultCharsetName:Ljava/lang/String;

    .line 51
    nop

    .line 52
    const-string v0, "-_1234567890abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ"

    invoke-virtual {v0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    sput-object v0, Lorg/jsoup/helper/DataUtil;->mimeBoundaryChars:[C

    .line 238
    const-string v0, "meta[http-equiv=content-type], meta[charset]"

    invoke-static {v0}, Lorg/jsoup/select/Selector;->evaluatorOf(Ljava/lang/String;)Lorg/jsoup/select/Evaluator;

    move-result-object v0

    sput-object v0, Lorg/jsoup/helper/DataUtil;->metaCharset:Lorg/jsoup/select/Evaluator;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static crossStreams(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .locals 4
    .param p0, "in"    # Ljava/io/InputStream;
    .param p1, "out"    # Ljava/io/OutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 203
    const/16 v0, 0x2000

    new-array v0, v0, [B

    .line 205
    .local v0, "buffer":[B
    :goto_0
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    move v2, v1

    .local v2, "len":I
    const/4 v3, -0x1

    if-eq v1, v3, :cond_0

    .line 206
    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1, v2}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    .line 208
    :cond_0
    return-void
.end method

.method static detectCharset(Lorg/jsoup/internal/ControllableInputStream;Ljava/lang/String;Ljava/lang/String;Lorg/jsoup/parser/Parser;)Lorg/jsoup/helper/DataUtil$CharsetDoc;
    .locals 1
    .param p0, "input"    # Lorg/jsoup/internal/ControllableInputStream;
    .param p1, "charsetName"    # Ljava/lang/String;
    .param p2, "baseUri"    # Ljava/lang/String;
    .param p3, "parser"    # Lorg/jsoup/parser/Parser;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 242
    const/4 v0, 0x1

    invoke-static {p0, p1, p2, p3, v0}, Lorg/jsoup/helper/DataUtil;->detectCharset(Lorg/jsoup/internal/ControllableInputStream;Ljava/lang/String;Ljava/lang/String;Lorg/jsoup/parser/Parser;Z)Lorg/jsoup/helper/DataUtil$CharsetDoc;

    move-result-object v0

    return-object v0
.end method

.method private static detectCharset(Lorg/jsoup/internal/ControllableInputStream;Ljava/lang/String;Ljava/lang/String;Lorg/jsoup/parser/Parser;Z)Lorg/jsoup/helper/DataUtil$CharsetDoc;
    .locals 10
    .param p0, "input"    # Lorg/jsoup/internal/ControllableInputStream;
    .param p1, "charsetName"    # Ljava/lang/String;
    .param p2, "baseUri"    # Ljava/lang/String;
    .param p3, "parser"    # Lorg/jsoup/parser/Parser;
    .param p4, "reuseDocIfFullyRead"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 252
    const/4 v0, 0x0

    .line 255
    .local v0, "doc":Lorg/jsoup/nodes/Document;
    invoke-static {p0}, Lorg/jsoup/helper/DataUtil;->detectCharsetFromBom(Lorg/jsoup/internal/ControllableInputStream;)Ljava/lang/String;

    move-result-object v1

    .line 256
    .local v1, "bomCharset":Ljava/lang/String;
    if-eqz v1, :cond_0

    .line 257
    move-object p1, v1

    .line 259
    :cond_0
    if-nez p1, :cond_a

    .line 260
    invoke-virtual {p0}, Lorg/jsoup/internal/ControllableInputStream;->max()I

    move-result v2

    .line 261
    .local v2, "origMax":I
    const/16 v3, 0x1400

    invoke-virtual {p0, v3}, Lorg/jsoup/internal/ControllableInputStream;->max(I)V

    .line 262
    invoke-virtual {p0}, Lorg/jsoup/internal/ControllableInputStream;->resetFullyRead()V

    .line 263
    invoke-virtual {p0, v3}, Lorg/jsoup/internal/ControllableInputStream;->mark(I)V

    .line 264
    const/4 v3, 0x0

    invoke-virtual {p0, v3}, Lorg/jsoup/internal/ControllableInputStream;->allowClose(Z)V

    .line 265
    const/4 v4, 0x1

    :try_start_0
    new-instance v5, Lorg/jsoup/internal/SimpleStreamReader;

    sget-object v6, Lorg/jsoup/helper/DataUtil;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v5, p0, v6}, Lorg/jsoup/internal/SimpleStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V
    :try_end_0
    .catch Ljava/io/UncheckedIOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 266
    .local v5, "reader":Ljava/io/Reader;
    :try_start_1
    invoke-virtual {p3, v5, p2}, Lorg/jsoup/parser/Parser;->parseInput(Ljava/io/Reader;Ljava/lang/String;)Lorg/jsoup/nodes/Document;

    move-result-object v6

    move-object v0, v6

    .line 267
    invoke-virtual {p0}, Lorg/jsoup/internal/ControllableInputStream;->reset()V

    .line 268
    invoke-virtual {p0, v2}, Lorg/jsoup/internal/ControllableInputStream;->max(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 269
    :try_start_2
    invoke-virtual {v5}, Ljava/io/Reader;->close()V
    :try_end_2
    .catch Ljava/io/UncheckedIOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 272
    .end local v5    # "reader":Ljava/io/Reader;
    invoke-virtual {p0, v4}, Lorg/jsoup/internal/ControllableInputStream;->allowClose(Z)V

    .line 273
    nop

    .line 276
    sget-object v4, Lorg/jsoup/helper/DataUtil;->metaCharset:Lorg/jsoup/select/Evaluator;

    invoke-virtual {v0, v4}, Lorg/jsoup/nodes/Document;->select(Lorg/jsoup/select/Evaluator;)Lorg/jsoup/select/Elements;

    move-result-object v4

    .line 277
    .local v4, "metaElements":Lorg/jsoup/select/Elements;
    const/4 v5, 0x0

    .line 278
    .local v5, "foundCharset":Ljava/lang/String;
    invoke-virtual {v4}, Lorg/jsoup/select/Elements;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_4

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/jsoup/nodes/Element;

    .line 279
    .local v7, "meta":Lorg/jsoup/nodes/Element;
    const-string v8, "http-equiv"

    invoke-virtual {v7, v8}, Lorg/jsoup/nodes/Element;->hasAttr(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_1

    .line 280
    const-string v8, "content"

    invoke-virtual {v7, v8}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lorg/jsoup/helper/DataUtil;->getCharsetFromContentType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 281
    :cond_1
    if-nez v5, :cond_2

    const-string v8, "charset"

    invoke-virtual {v7, v8}, Lorg/jsoup/nodes/Element;->hasAttr(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_2

    .line 282
    invoke-virtual {v7, v8}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 283
    :cond_2
    if-eqz v5, :cond_3

    .line 284
    goto :goto_1

    .line 285
    .end local v7    # "meta":Lorg/jsoup/nodes/Element;
    :cond_3
    goto :goto_0

    .line 288
    :cond_4
    :goto_1
    if-nez v5, :cond_7

    invoke-virtual {v0}, Lorg/jsoup/nodes/Document;->childNodeSize()I

    move-result v6

    if-lez v6, :cond_7

    .line 289
    invoke-virtual {v0, v3}, Lorg/jsoup/nodes/Document;->childNode(I)Lorg/jsoup/nodes/Node;

    move-result-object v3

    .line 290
    .local v3, "first":Lorg/jsoup/nodes/Node;
    const/4 v6, 0x0

    .line 291
    .local v6, "decl":Lorg/jsoup/nodes/XmlDeclaration;
    instance-of v7, v3, Lorg/jsoup/nodes/XmlDeclaration;

    if-eqz v7, :cond_5

    .line 292
    move-object v6, v3

    check-cast v6, Lorg/jsoup/nodes/XmlDeclaration;

    goto :goto_2

    .line 293
    :cond_5
    instance-of v7, v3, Lorg/jsoup/nodes/Comment;

    if-eqz v7, :cond_6

    .line 294
    move-object v7, v3

    check-cast v7, Lorg/jsoup/nodes/Comment;

    .line 295
    .local v7, "comment":Lorg/jsoup/nodes/Comment;
    invoke-virtual {v7}, Lorg/jsoup/nodes/Comment;->isXmlDeclaration()Z

    move-result v8

    if-eqz v8, :cond_6

    .line 296
    invoke-virtual {v7}, Lorg/jsoup/nodes/Comment;->asXmlDeclaration()Lorg/jsoup/nodes/XmlDeclaration;

    move-result-object v6

    .line 298
    .end local v7    # "comment":Lorg/jsoup/nodes/Comment;
    :cond_6
    :goto_2
    if-eqz v6, :cond_7

    invoke-virtual {v6}, Lorg/jsoup/nodes/XmlDeclaration;->name()Ljava/lang/String;

    move-result-object v7

    const-string v8, "xml"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_7

    .line 299
    const-string v7, "encoding"

    invoke-virtual {v6, v7}, Lorg/jsoup/nodes/XmlDeclaration;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 302
    .end local v3    # "first":Lorg/jsoup/nodes/Node;
    .end local v6    # "decl":Lorg/jsoup/nodes/XmlDeclaration;
    :cond_7
    invoke-static {v5}, Lorg/jsoup/helper/DataUtil;->validateCharset(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 303
    .end local v5    # "foundCharset":Ljava/lang/String;
    .local v3, "foundCharset":Ljava/lang/String;
    if-eqz v3, :cond_8

    sget-object v5, Lorg/jsoup/helper/DataUtil;->defaultCharsetName:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_8

    .line 304
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    const-string v6, "[\"\']"

    const-string v7, ""

    invoke-virtual {v5, v6, v7}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 305
    move-object p1, v3

    .line 306
    const/4 v0, 0x0

    goto :goto_3

    .line 307
    :cond_8
    if-eqz p4, :cond_9

    invoke-virtual {p0}, Lorg/jsoup/internal/ControllableInputStream;->baseReadFully()Z

    move-result v5

    if-eqz v5, :cond_9

    .line 308
    invoke-virtual {p0}, Lorg/jsoup/internal/ControllableInputStream;->close()V

    goto :goto_3

    .line 310
    :cond_9
    const/4 v0, 0x0

    .line 312
    .end local v2    # "origMax":I
    .end local v3    # "foundCharset":Ljava/lang/String;
    .end local v4    # "metaElements":Lorg/jsoup/select/Elements;
    :goto_3
    goto :goto_6

    .line 265
    .restart local v2    # "origMax":I
    .local v5, "reader":Ljava/io/Reader;
    :catchall_0
    move-exception v3

    :try_start_3
    invoke-virtual {v5}, Ljava/io/Reader;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v6

    :try_start_4
    invoke-virtual {v3, v6}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "doc":Lorg/jsoup/nodes/Document;
    .end local v1    # "bomCharset":Ljava/lang/String;
    .end local v2    # "origMax":I
    .end local p0    # "input":Lorg/jsoup/internal/ControllableInputStream;
    .end local p1    # "charsetName":Ljava/lang/String;
    .end local p2    # "baseUri":Ljava/lang/String;
    .end local p3    # "parser":Lorg/jsoup/parser/Parser;
    .end local p4    # "reuseDocIfFullyRead":Z
    :goto_4
    throw v3
    :try_end_4
    .catch Ljava/io/UncheckedIOException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 272
    .end local v5    # "reader":Ljava/io/Reader;
    .restart local v0    # "doc":Lorg/jsoup/nodes/Document;
    .restart local v1    # "bomCharset":Ljava/lang/String;
    .restart local v2    # "origMax":I
    .restart local p0    # "input":Lorg/jsoup/internal/ControllableInputStream;
    .restart local p1    # "charsetName":Ljava/lang/String;
    .restart local p2    # "baseUri":Ljava/lang/String;
    .restart local p3    # "parser":Lorg/jsoup/parser/Parser;
    .restart local p4    # "reuseDocIfFullyRead":Z
    :catchall_2
    move-exception v3

    goto :goto_5

    .line 269
    :catch_0
    move-exception v3

    .line 270
    .local v3, "e":Ljava/io/UncheckedIOException;
    :try_start_5
    invoke-virtual {v3}, Ljava/io/UncheckedIOException;->getCause()Ljava/io/IOException;

    move-result-object v5

    .end local v0    # "doc":Lorg/jsoup/nodes/Document;
    .end local v1    # "bomCharset":Ljava/lang/String;
    .end local v2    # "origMax":I
    .end local p0    # "input":Lorg/jsoup/internal/ControllableInputStream;
    .end local p1    # "charsetName":Ljava/lang/String;
    .end local p2    # "baseUri":Ljava/lang/String;
    .end local p3    # "parser":Lorg/jsoup/parser/Parser;
    .end local p4    # "reuseDocIfFullyRead":Z
    throw v5
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 272
    .end local v3    # "e":Ljava/io/UncheckedIOException;
    .restart local v0    # "doc":Lorg/jsoup/nodes/Document;
    .restart local v1    # "bomCharset":Ljava/lang/String;
    .restart local v2    # "origMax":I
    .restart local p0    # "input":Lorg/jsoup/internal/ControllableInputStream;
    .restart local p1    # "charsetName":Ljava/lang/String;
    .restart local p2    # "baseUri":Ljava/lang/String;
    .restart local p3    # "parser":Lorg/jsoup/parser/Parser;
    .restart local p4    # "reuseDocIfFullyRead":Z
    :goto_5
    invoke-virtual {p0, v4}, Lorg/jsoup/internal/ControllableInputStream;->allowClose(Z)V

    .line 273
    throw v3

    .line 313
    .end local v2    # "origMax":I
    :cond_a
    const-string v2, "Must set charset arg to character set of file to parse. Set to null to attempt to detect from HTML"

    invoke-static {p1, v2}, Lorg/jsoup/helper/Validate;->notEmpty(Ljava/lang/String;Ljava/lang/String;)V

    .line 317
    :goto_6
    if-nez p1, :cond_b

    .line 318
    sget-object p1, Lorg/jsoup/helper/DataUtil;->defaultCharsetName:Ljava/lang/String;

    .line 319
    :cond_b
    sget-object v2, Lorg/jsoup/helper/DataUtil;->defaultCharsetName:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c

    sget-object v2, Lorg/jsoup/helper/DataUtil;->UTF_8:Ljava/nio/charset/Charset;

    goto :goto_7

    :cond_c
    invoke-static {p1}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v2

    .line 320
    .local v2, "charset":Ljava/nio/charset/Charset;
    :goto_7
    new-instance v3, Lorg/jsoup/helper/DataUtil$CharsetDoc;

    invoke-direct {v3, v2, v0, p0}, Lorg/jsoup/helper/DataUtil$CharsetDoc;-><init>(Ljava/nio/charset/Charset;Lorg/jsoup/nodes/Document;Ljava/io/InputStream;)V

    return-object v3
.end method

.method static detectCharsetForStreamParser(Lorg/jsoup/internal/ControllableInputStream;Ljava/lang/String;Ljava/lang/String;Lorg/jsoup/parser/Parser;)Lorg/jsoup/helper/DataUtil$CharsetDoc;
    .locals 1
    .param p0, "input"    # Lorg/jsoup/internal/ControllableInputStream;
    .param p1, "charsetName"    # Ljava/lang/String;
    .param p2, "baseUri"    # Ljava/lang/String;
    .param p3, "parser"    # Lorg/jsoup/parser/Parser;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 247
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, p3, v0}, Lorg/jsoup/helper/DataUtil;->detectCharset(Lorg/jsoup/internal/ControllableInputStream;Ljava/lang/String;Ljava/lang/String;Lorg/jsoup/parser/Parser;Z)Lorg/jsoup/helper/DataUtil$CharsetDoc;

    move-result-object v0

    return-object v0
.end method

.method private static detectCharsetFromBom(Lorg/jsoup/internal/ControllableInputStream;)Ljava/lang/String;
    .locals 8
    .param p0, "input"    # Lorg/jsoup/internal/ControllableInputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 407
    const/4 v0, 0x4

    new-array v1, v0, [B

    .line 408
    .local v1, "bom":[B
    array-length v2, v1

    invoke-virtual {p0, v2}, Lorg/jsoup/internal/ControllableInputStream;->mark(I)V

    .line 410
    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2, v0}, Lorg/jsoup/internal/ControllableInputStream;->read([BII)I

    .line 411
    invoke-virtual {p0}, Lorg/jsoup/internal/ControllableInputStream;->reset()V

    .line 414
    aget-byte v0, v1, v2

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, -0x2

    const/4 v6, -0x1

    const/4 v7, 0x1

    if-nez v0, :cond_0

    aget-byte v0, v1, v7

    if-nez v0, :cond_0

    aget-byte v0, v1, v4

    if-ne v0, v5, :cond_0

    aget-byte v0, v1, v3

    if-eq v0, v6, :cond_1

    :cond_0
    aget-byte v0, v1, v2

    if-ne v0, v6, :cond_2

    aget-byte v0, v1, v7

    if-ne v0, v5, :cond_2

    aget-byte v0, v1, v4

    if-nez v0, :cond_2

    aget-byte v0, v1, v3

    if-nez v0, :cond_2

    .line 416
    :cond_1
    const-string v0, "UTF-32"

    return-object v0

    .line 417
    :cond_2
    aget-byte v0, v1, v2

    if-ne v0, v5, :cond_3

    aget-byte v0, v1, v7

    if-eq v0, v6, :cond_4

    :cond_3
    aget-byte v0, v1, v2

    if-ne v0, v6, :cond_5

    aget-byte v0, v1, v7

    if-ne v0, v5, :cond_5

    .line 419
    :cond_4
    const-string v0, "UTF-16"

    return-object v0

    .line 420
    :cond_5
    aget-byte v0, v1, v2

    const/16 v5, -0x11

    if-ne v0, v5, :cond_6

    aget-byte v0, v1, v7

    const/16 v5, -0x45

    if-ne v0, v5, :cond_6

    aget-byte v0, v1, v4

    const/16 v4, -0x41

    if-ne v0, v4, :cond_6

    .line 421
    invoke-virtual {p0, v1, v2, v3}, Lorg/jsoup/internal/ControllableInputStream;->read([BII)I

    .line 422
    const-string v0, "UTF-8"

    return-object v0

    .line 424
    :cond_6
    const/4 v0, 0x0

    return-object v0
.end method

.method static emptyByteBuffer()Ljava/nio/ByteBuffer;
    .locals 1

    .line 361
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method static getCharsetFromContentType(Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .param p0, "contentType"    # Ljava/lang/String;

    .line 371
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 372
    :cond_0
    sget-object v1, Lorg/jsoup/helper/DataUtil;->charsetPattern:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 373
    .local v1, "m":Ljava/util/regex/Matcher;
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 374
    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 375
    .local v0, "charset":Ljava/lang/String;
    const-string v2, "charset="

    const-string v3, ""

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 376
    invoke-static {v0}, Lorg/jsoup/helper/DataUtil;->validateCharset(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 378
    .end local v0    # "charset":Ljava/lang/String;
    :cond_1
    return-object v0
.end method

.method public static load(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Lorg/jsoup/nodes/Document;
    .locals 1
    .param p0, "file"    # Ljava/io/File;
    .param p1, "charsetName"    # Ljava/lang/String;
    .param p2, "baseUri"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 69
    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    invoke-static {v0, p1, p2}, Lorg/jsoup/helper/DataUtil;->load(Ljava/nio/file/Path;Ljava/lang/String;Ljava/lang/String;)Lorg/jsoup/nodes/Document;

    move-result-object v0

    return-object v0
.end method

.method public static load(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Lorg/jsoup/parser/Parser;)Lorg/jsoup/nodes/Document;
    .locals 1
    .param p0, "file"    # Ljava/io/File;
    .param p1, "charsetName"    # Ljava/lang/String;
    .param p2, "baseUri"    # Ljava/lang/String;
    .param p3, "parser"    # Lorg/jsoup/parser/Parser;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 87
    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    invoke-static {v0, p1, p2, p3}, Lorg/jsoup/helper/DataUtil;->load(Ljava/nio/file/Path;Ljava/lang/String;Ljava/lang/String;Lorg/jsoup/parser/Parser;)Lorg/jsoup/nodes/Document;

    move-result-object v0

    return-object v0
.end method

.method public static load(Ljava/io/InputStream;Ljava/lang/String;Ljava/lang/String;)Lorg/jsoup/nodes/Document;
    .locals 2
    .param p0, "in"    # Ljava/io/InputStream;
    .param p1, "charsetName"    # Ljava/lang/String;
    .param p2, "baseUri"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 180
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lorg/jsoup/internal/ControllableInputStream;->wrap(Ljava/io/InputStream;I)Lorg/jsoup/internal/ControllableInputStream;

    move-result-object v0

    invoke-static {}, Lorg/jsoup/parser/Parser;->htmlParser()Lorg/jsoup/parser/Parser;

    move-result-object v1

    invoke-static {v0, p1, p2, v1}, Lorg/jsoup/helper/DataUtil;->parseInputStream(Lorg/jsoup/internal/ControllableInputStream;Ljava/lang/String;Ljava/lang/String;Lorg/jsoup/parser/Parser;)Lorg/jsoup/nodes/Document;

    move-result-object v0

    return-object v0
.end method

.method public static load(Ljava/io/InputStream;Ljava/lang/String;Ljava/lang/String;Lorg/jsoup/parser/Parser;)Lorg/jsoup/nodes/Document;
    .locals 1
    .param p0, "in"    # Ljava/io/InputStream;
    .param p1, "charsetName"    # Ljava/lang/String;
    .param p2, "baseUri"    # Ljava/lang/String;
    .param p3, "parser"    # Lorg/jsoup/parser/Parser;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 193
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lorg/jsoup/internal/ControllableInputStream;->wrap(Ljava/io/InputStream;I)Lorg/jsoup/internal/ControllableInputStream;

    move-result-object v0

    invoke-static {v0, p1, p2, p3}, Lorg/jsoup/helper/DataUtil;->parseInputStream(Lorg/jsoup/internal/ControllableInputStream;Ljava/lang/String;Ljava/lang/String;Lorg/jsoup/parser/Parser;)Lorg/jsoup/nodes/Document;

    move-result-object v0

    return-object v0
.end method

.method public static load(Ljava/nio/file/Path;Ljava/lang/String;Ljava/lang/String;)Lorg/jsoup/nodes/Document;
    .locals 1
    .param p0, "path"    # Ljava/nio/file/Path;
    .param p1, "charsetName"    # Ljava/lang/String;
    .param p2, "baseUri"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 102
    invoke-static {}, Lorg/jsoup/parser/Parser;->htmlParser()Lorg/jsoup/parser/Parser;

    move-result-object v0

    invoke-static {p0, p1, p2, v0}, Lorg/jsoup/helper/DataUtil;->load(Ljava/nio/file/Path;Ljava/lang/String;Ljava/lang/String;Lorg/jsoup/parser/Parser;)Lorg/jsoup/nodes/Document;

    move-result-object v0

    return-object v0
.end method

.method public static load(Ljava/nio/file/Path;Ljava/lang/String;Ljava/lang/String;Lorg/jsoup/parser/Parser;)Lorg/jsoup/nodes/Document;
    .locals 1
    .param p0, "path"    # Ljava/nio/file/Path;
    .param p1, "charsetName"    # Ljava/lang/String;
    .param p2, "baseUri"    # Ljava/lang/String;
    .param p3, "parser"    # Lorg/jsoup/parser/Parser;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 120
    invoke-static {p0}, Lorg/jsoup/helper/DataUtil;->openStream(Ljava/nio/file/Path;)Lorg/jsoup/internal/ControllableInputStream;

    move-result-object v0

    invoke-static {v0, p1, p2, p3}, Lorg/jsoup/helper/DataUtil;->parseInputStream(Lorg/jsoup/internal/ControllableInputStream;Ljava/lang/String;Ljava/lang/String;Lorg/jsoup/parser/Parser;)Lorg/jsoup/nodes/Document;

    move-result-object v0

    return-object v0
.end method

.method static mimeBoundary()Ljava/lang/String;
    .locals 5

    .line 398
    invoke-static {}, Lorg/jsoup/internal/StringUtil;->borrowBuilder()Ljava/lang/StringBuilder;

    move-result-object v0

    .line 399
    .local v0, "mime":Ljava/lang/StringBuilder;
    new-instance v1, Ljava/util/Random;

    invoke-direct {v1}, Ljava/util/Random;-><init>()V

    .line 400
    .local v1, "rand":Ljava/util/Random;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    const/16 v3, 0x20

    if-ge v2, v3, :cond_0

    .line 401
    sget-object v3, Lorg/jsoup/helper/DataUtil;->mimeBoundaryChars:[C

    sget-object v4, Lorg/jsoup/helper/DataUtil;->mimeBoundaryChars:[C

    array-length v4, v4

    invoke-virtual {v1, v4}, Ljava/util/Random;->nextInt(I)I

    move-result v4

    aget-char v3, v3, v4

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 400
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 403
    .end local v2    # "i":I
    :cond_0
    invoke-static {v0}, Lorg/jsoup/internal/StringUtil;->releaseBuilder(Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method private static openStream(Ljava/nio/file/Path;)Lorg/jsoup/internal/ControllableInputStream;
    .locals 7
    .param p0, "path"    # Ljava/nio/file/Path;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 155
    const/4 v0, 0x0

    new-array v1, v0, [Ljava/nio/file/OpenOption;

    invoke-static {p0, v1}, Ljava/nio/file/Files;->newByteChannel(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/nio/channels/SeekableByteChannel;

    move-result-object v1

    .line 156
    .local v1, "byteChannel":Ljava/nio/channels/SeekableByteChannel;
    invoke-static {v1}, Ljava/nio/channels/Channels;->newInputStream(Ljava/nio/channels/ReadableByteChannel;)Ljava/io/InputStream;

    move-result-object v2

    .line 157
    .local v2, "stream":Ljava/io/InputStream;
    invoke-interface {p0}, Ljava/nio/file/Path;->getFileName()Ljava/nio/file/Path;

    move-result-object v3

    invoke-interface {v3}, Ljava/nio/file/Path;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lorg/jsoup/internal/Normalizer;->lowerCase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 158
    .local v3, "name":Ljava/lang/String;
    const-string v4, ".gz"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_0

    const-string v4, ".z"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 160
    :cond_0
    :try_start_0
    invoke-virtual {v2}, Ljava/io/InputStream;->read()I

    move-result v4

    const/16 v5, 0x1f

    if-ne v4, v5, :cond_1

    invoke-virtual {v2}, Ljava/io/InputStream;->read()I

    move-result v4

    const/16 v5, 0x8b

    if-ne v4, v5, :cond_1

    const/4 v4, 0x1

    goto :goto_0

    :cond_1
    move v4, v0

    .line 161
    .local v4, "zipped":Z
    :goto_0
    const-wide/16 v5, 0x0

    invoke-interface {v1, v5, v6}, Ljava/nio/channels/SeekableByteChannel;->position(J)Ljava/nio/channels/SeekableByteChannel;

    .line 162
    if-eqz v4, :cond_2

    new-instance v5, Ljava/util/zip/GZIPInputStream;

    invoke-direct {v5, v2}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v2, v5

    .line 166
    .end local v4    # "zipped":Z
    :cond_2
    nop

    .line 168
    :cond_3
    invoke-static {v2, v0}, Lorg/jsoup/internal/ControllableInputStream;->wrap(Ljava/io/InputStream;I)Lorg/jsoup/internal/ControllableInputStream;

    move-result-object v0

    return-object v0

    .line 163
    :catch_0
    move-exception v0

    .line 164
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 165
    throw v0
.end method

.method static parseInputStream(Lorg/jsoup/helper/DataUtil$CharsetDoc;Ljava/lang/String;Lorg/jsoup/parser/Parser;)Lorg/jsoup/nodes/Document;
    .locals 5
    .param p0, "charsetDoc"    # Lorg/jsoup/helper/DataUtil$CharsetDoc;
    .param p1, "baseUri"    # Ljava/lang/String;
    .param p2, "parser"    # Lorg/jsoup/parser/Parser;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 325
    iget-object v0, p0, Lorg/jsoup/helper/DataUtil$CharsetDoc;->doc:Lorg/jsoup/nodes/Document;

    if-eqz v0, :cond_0

    .line 326
    iget-object v0, p0, Lorg/jsoup/helper/DataUtil$CharsetDoc;->doc:Lorg/jsoup/nodes/Document;

    return-object v0

    .line 328
    :cond_0
    iget-object v0, p0, Lorg/jsoup/helper/DataUtil$CharsetDoc;->input:Ljava/io/InputStream;

    .line 329
    .local v0, "input":Ljava/io/InputStream;
    invoke-static {v0}, Lorg/jsoup/helper/Validate;->notNull(Ljava/lang/Object;)V

    .line 331
    iget-object v1, p0, Lorg/jsoup/helper/DataUtil$CharsetDoc;->charset:Ljava/nio/charset/Charset;

    .line 332
    .local v1, "charset":Ljava/nio/charset/Charset;
    new-instance v2, Lorg/jsoup/internal/SimpleStreamReader;

    invoke-direct {v2, v0, v1}, Lorg/jsoup/internal/SimpleStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    .line 334
    .local v2, "reader":Ljava/io/Reader;
    :try_start_0
    invoke-virtual {p2, v2, p1}, Lorg/jsoup/parser/Parser;->parseInput(Ljava/io/Reader;Ljava/lang/String;)Lorg/jsoup/nodes/Document;

    move-result-object v3
    :try_end_0
    .catch Ljava/io/UncheckedIOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 338
    .local v3, "doc":Lorg/jsoup/nodes/Document;
    nop

    .line 339
    :try_start_1
    invoke-virtual {v3}, Lorg/jsoup/nodes/Document;->outputSettings()Lorg/jsoup/nodes/Document$OutputSettings;

    move-result-object v4

    invoke-virtual {v4, v1}, Lorg/jsoup/nodes/Document$OutputSettings;->charset(Ljava/nio/charset/Charset;)Lorg/jsoup/nodes/Document$OutputSettings;

    .line 340
    invoke-virtual {v1}, Ljava/nio/charset/Charset;->canEncode()Z

    move-result v4

    if-nez v4, :cond_1

    .line 342
    sget-object v4, Lorg/jsoup/helper/DataUtil;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v3, v4}, Lorg/jsoup/nodes/Document;->charset(Ljava/nio/charset/Charset;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 344
    :cond_1
    invoke-virtual {v2}, Ljava/io/Reader;->close()V

    .line 345
    .end local v2    # "reader":Ljava/io/Reader;
    return-object v3

    .line 332
    .end local v3    # "doc":Lorg/jsoup/nodes/Document;
    .restart local v2    # "reader":Ljava/io/Reader;
    :catchall_0
    move-exception v3

    goto :goto_0

    .line 335
    :catch_0
    move-exception v3

    .line 337
    .local v3, "e":Ljava/io/UncheckedIOException;
    :try_start_2
    invoke-virtual {v3}, Ljava/io/UncheckedIOException;->getCause()Ljava/io/IOException;

    move-result-object v4

    .end local v0    # "input":Ljava/io/InputStream;
    .end local v1    # "charset":Ljava/nio/charset/Charset;
    .end local v2    # "reader":Ljava/io/Reader;
    .end local p0    # "charsetDoc":Lorg/jsoup/helper/DataUtil$CharsetDoc;
    .end local p1    # "baseUri":Ljava/lang/String;
    .end local p2    # "parser":Lorg/jsoup/parser/Parser;
    throw v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 332
    .end local v3    # "e":Ljava/io/UncheckedIOException;
    .restart local v0    # "input":Ljava/io/InputStream;
    .restart local v1    # "charset":Ljava/nio/charset/Charset;
    .restart local v2    # "reader":Ljava/io/Reader;
    .restart local p0    # "charsetDoc":Lorg/jsoup/helper/DataUtil$CharsetDoc;
    .restart local p1    # "baseUri":Ljava/lang/String;
    .restart local p2    # "parser":Lorg/jsoup/parser/Parser;
    :goto_0
    :try_start_3
    invoke-virtual {v2}, Ljava/io/Reader;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v4

    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v3
.end method

.method static parseInputStream(Lorg/jsoup/internal/ControllableInputStream;Ljava/lang/String;Ljava/lang/String;Lorg/jsoup/parser/Parser;)Lorg/jsoup/nodes/Document;
    .locals 3
    .param p0, "input"    # Lorg/jsoup/internal/ControllableInputStream;
    .param p1, "charsetName"    # Ljava/lang/String;
    .param p2, "baseUri"    # Ljava/lang/String;
    .param p3, "parser"    # Lorg/jsoup/parser/Parser;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 224
    if-nez p0, :cond_0

    new-instance v0, Lorg/jsoup/nodes/Document;

    invoke-direct {v0, p2}, Lorg/jsoup/nodes/Document;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 227
    :cond_0
    const/4 v0, 0x0

    .line 229
    .local v0, "charsetDoc":Lorg/jsoup/helper/DataUtil$CharsetDoc;
    :try_start_0
    invoke-static {p0, p1, p2, p3}, Lorg/jsoup/helper/DataUtil;->detectCharset(Lorg/jsoup/internal/ControllableInputStream;Ljava/lang/String;Ljava/lang/String;Lorg/jsoup/parser/Parser;)Lorg/jsoup/helper/DataUtil$CharsetDoc;

    move-result-object v1

    move-object v0, v1

    .line 230
    invoke-static {v0, p2, p3}, Lorg/jsoup/helper/DataUtil;->parseInputStream(Lorg/jsoup/helper/DataUtil$CharsetDoc;Ljava/lang/String;Lorg/jsoup/parser/Parser;)Lorg/jsoup/nodes/Document;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 232
    .local v1, "doc":Lorg/jsoup/nodes/Document;
    if-eqz v0, :cond_1

    .line 233
    iget-object v2, v0, Lorg/jsoup/helper/DataUtil$CharsetDoc;->input:Ljava/io/InputStream;

    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 235
    :cond_1
    return-object v1

    .line 232
    .end local v1    # "doc":Lorg/jsoup/nodes/Document;
    :catchall_0
    move-exception v1

    if-eqz v0, :cond_2

    .line 233
    iget-object v2, v0, Lorg/jsoup/helper/DataUtil$CharsetDoc;->input:Ljava/io/InputStream;

    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 234
    :cond_2
    throw v1
.end method

.method public static readToByteBuffer(Ljava/io/InputStream;I)Ljava/nio/ByteBuffer;
    .locals 1
    .param p0, "inStream"    # Ljava/io/InputStream;
    .param p1, "maxSize"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 357
    invoke-static {p0, p1}, Lorg/jsoup/internal/ControllableInputStream;->readToByteBuffer(Ljava/io/InputStream;I)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public static streamParser(Ljava/nio/file/Path;Ljava/nio/charset/Charset;Ljava/lang/String;Lorg/jsoup/parser/Parser;)Lorg/jsoup/parser/StreamParser;
    .locals 6
    .param p0, "path"    # Ljava/nio/file/Path;
    .param p1, "charset"    # Ljava/nio/charset/Charset;
    .param p2, "baseUri"    # Ljava/lang/String;
    .param p3, "parser"    # Lorg/jsoup/parser/Parser;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 140
    new-instance v0, Lorg/jsoup/parser/StreamParser;

    invoke-direct {v0, p3}, Lorg/jsoup/parser/StreamParser;-><init>(Lorg/jsoup/parser/Parser;)V

    .line 141
    .local v0, "streamer":Lorg/jsoup/parser/StreamParser;
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 143
    .local v1, "charsetName":Ljava/lang/String;
    :goto_0
    :try_start_0
    invoke-static {p0}, Lorg/jsoup/helper/DataUtil;->openStream(Ljava/nio/file/Path;)Lorg/jsoup/internal/ControllableInputStream;

    move-result-object v2

    invoke-static {v2, v1, p2, p3}, Lorg/jsoup/helper/DataUtil;->detectCharsetForStreamParser(Lorg/jsoup/internal/ControllableInputStream;Ljava/lang/String;Ljava/lang/String;Lorg/jsoup/parser/Parser;)Lorg/jsoup/helper/DataUtil$CharsetDoc;

    move-result-object v2

    .line 144
    .local v2, "charsetDoc":Lorg/jsoup/helper/DataUtil$CharsetDoc;
    new-instance v3, Lorg/jsoup/internal/SimpleStreamReader;

    iget-object v4, v2, Lorg/jsoup/helper/DataUtil$CharsetDoc;->input:Ljava/io/InputStream;

    iget-object v5, v2, Lorg/jsoup/helper/DataUtil$CharsetDoc;->charset:Ljava/nio/charset/Charset;

    invoke-direct {v3, v4, v5}, Lorg/jsoup/internal/SimpleStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    .line 145
    .local v3, "reader":Ljava/io/Reader;
    invoke-virtual {v0, v3, p2}, Lorg/jsoup/parser/StreamParser;->parse(Ljava/io/Reader;Ljava/lang/String;)Lorg/jsoup/parser/StreamParser;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 149
    nop

    .line 150
    .end local v2    # "charsetDoc":Lorg/jsoup/helper/DataUtil$CharsetDoc;
    .end local v3    # "reader":Ljava/io/Reader;
    return-object v0

    .line 146
    :catch_0
    move-exception v2

    .line 147
    .local v2, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Lorg/jsoup/parser/StreamParser;->close()V

    .line 148
    throw v2
.end method

.method private static validateCharset(Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .param p0, "cs"    # Ljava/lang/String;

    .line 382
    const/4 v0, 0x0

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 383
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const-string v2, "[\"\']"

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 385
    :try_start_0
    invoke-static {p0}, Ljava/nio/charset/Charset;->isSupported(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    return-object p0

    .line 386
    :cond_1
    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    move-object p0, v1

    .line 387
    invoke-static {p0}, Ljava/nio/charset/Charset;->isSupported(Ljava/lang/String;)Z

    move-result v1
    :try_end_0
    .catch Ljava/nio/charset/IllegalCharsetNameException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v1, :cond_2

    return-object p0

    .line 390
    :cond_2
    goto :goto_0

    .line 388
    :catch_0
    move-exception v1

    .line 391
    :goto_0
    return-object v0

    .line 382
    :cond_3
    :goto_1
    return-object v0
.end method
