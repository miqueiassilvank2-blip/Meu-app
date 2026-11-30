.class public Lorg/jsoup/parser/Tag;
.super Ljava/lang/Object;
.source "Tag.java"

# interfaces
.implements Ljava/lang/Cloneable;


# static fields
.field public static Block:I

.field public static Data:I

.field public static FormSubmittable:I

.field public static InlineContainer:I

.field public static Known:I

.field public static PreserveWhitespace:I

.field public static RcData:I

.field public static SeenSelfClose:I

.field public static SelfClose:I

.field public static TextBoundary:I

.field public static Void:I


# instance fields
.field namespace:Ljava/lang/String;

.field normalName:Ljava/lang/String;

.field options:I

.field tagName:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 18
    const/4 v0, 0x1

    sput v0, Lorg/jsoup/parser/Tag;->Known:I

    .line 20
    const/4 v0, 0x2

    sput v0, Lorg/jsoup/parser/Tag;->Void:I

    .line 22
    const/4 v0, 0x4

    sput v0, Lorg/jsoup/parser/Tag;->Block:I

    .line 24
    const/16 v0, 0x8

    sput v0, Lorg/jsoup/parser/Tag;->InlineContainer:I

    .line 26
    const/16 v0, 0x10

    sput v0, Lorg/jsoup/parser/Tag;->SelfClose:I

    .line 28
    const/16 v0, 0x20

    sput v0, Lorg/jsoup/parser/Tag;->SeenSelfClose:I

    .line 30
    const/16 v0, 0x40

    sput v0, Lorg/jsoup/parser/Tag;->PreserveWhitespace:I

    .line 32
    const/16 v0, 0x80

    sput v0, Lorg/jsoup/parser/Tag;->RcData:I

    .line 34
    const/16 v0, 0x100

    sput v0, Lorg/jsoup/parser/Tag;->Data:I

    .line 36
    const/16 v0, 0x200

    sput v0, Lorg/jsoup/parser/Tag;->FormSubmittable:I

    .line 38
    const/16 v0, 0x400

    sput v0, Lorg/jsoup/parser/Tag;->TextBoundary:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 2
    .param p1, "tagName"    # Ljava/lang/String;

    .line 65
    invoke-static {p1}, Lorg/jsoup/parser/ParseSettings;->normalName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "http://www.w3.org/1999/xhtml"

    invoke-direct {p0, p1, v0, v1}, Lorg/jsoup/parser/Tag;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 66
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "tagName"    # Ljava/lang/String;
    .param p2, "namespace"    # Ljava/lang/String;

    .line 54
    invoke-static {p1}, Lorg/jsoup/parser/ParseSettings;->normalName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0, p2}, Lorg/jsoup/parser/Tag;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 55
    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "tagName"    # Ljava/lang/String;
    .param p2, "normalName"    # Ljava/lang/String;
    .param p3, "namespace"    # Ljava/lang/String;

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    const/4 v0, 0x0

    iput v0, p0, Lorg/jsoup/parser/Tag;->options:I

    .line 70
    iput-object p1, p0, Lorg/jsoup/parser/Tag;->tagName:Ljava/lang/String;

    .line 71
    iput-object p2, p0, Lorg/jsoup/parser/Tag;->normalName:Ljava/lang/String;

    .line 72
    iput-object p3, p0, Lorg/jsoup/parser/Tag;->namespace:Ljava/lang/String;

    .line 73
    return-void
.end method

.method public static isKnownTag(Ljava/lang/String;)Z
    .locals 2
    .param p0, "tagName"    # Ljava/lang/String;

    .line 299
    sget-object v0, Lorg/jsoup/parser/TagSet;->HtmlTagSet:Lorg/jsoup/parser/TagSet;

    const-string v1, "http://www.w3.org/1999/xhtml"

    invoke-virtual {v0, p0, v1}, Lorg/jsoup/parser/TagSet;->get(Ljava/lang/String;Ljava/lang/String;)Lorg/jsoup/parser/Tag;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/jsoup/parser/Tag;
    .locals 2
    .param p0, "tagName"    # Ljava/lang/String;

    .line 219
    const-string v0, "http://www.w3.org/1999/xhtml"

    sget-object v1, Lorg/jsoup/parser/ParseSettings;->preserveCase:Lorg/jsoup/parser/ParseSettings;

    invoke-static {p0, v0, v1}, Lorg/jsoup/parser/Tag;->valueOf(Ljava/lang/String;Ljava/lang/String;Lorg/jsoup/parser/ParseSettings;)Lorg/jsoup/parser/Tag;

    move-result-object v0

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;Ljava/lang/String;Lorg/jsoup/parser/ParseSettings;)Lorg/jsoup/parser/Tag;
    .locals 3
    .param p0, "tagName"    # Ljava/lang/String;
    .param p1, "namespace"    # Ljava/lang/String;
    .param p2, "settings"    # Lorg/jsoup/parser/ParseSettings;

    .line 205
    invoke-static {}, Lorg/jsoup/parser/TagSet;->Html()Lorg/jsoup/parser/TagSet;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p2}, Lorg/jsoup/parser/ParseSettings;->preserveTagCase()Z

    move-result v2

    invoke-virtual {v0, p0, v1, p1, v2}, Lorg/jsoup/parser/TagSet;->valueOf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Lorg/jsoup/parser/Tag;

    move-result-object v0

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;Lorg/jsoup/parser/ParseSettings;)Lorg/jsoup/parser/Tag;
    .locals 1
    .param p0, "tagName"    # Ljava/lang/String;
    .param p1, "settings"    # Lorg/jsoup/parser/ParseSettings;

    .line 234
    const-string v0, "http://www.w3.org/1999/xhtml"

    invoke-static {p0, v0, p1}, Lorg/jsoup/parser/Tag;->valueOf(Ljava/lang/String;Ljava/lang/String;Lorg/jsoup/parser/ParseSettings;)Lorg/jsoup/parser/Tag;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public clear(I)Lorg/jsoup/parser/Tag;
    .locals 2
    .param p1, "option"    # I

    .line 186
    iget v0, p0, Lorg/jsoup/parser/Tag;->options:I

    not-int v1, p1

    and-int/2addr v0, v1

    iput v0, p0, Lorg/jsoup/parser/Tag;->options:I

    .line 188
    sget v0, Lorg/jsoup/parser/Tag;->Known:I

    if-eq p1, v0, :cond_0

    iget v0, p0, Lorg/jsoup/parser/Tag;->options:I

    sget v1, Lorg/jsoup/parser/Tag;->Known:I

    or-int/2addr v0, v1

    iput v0, p0, Lorg/jsoup/parser/Tag;->options:I

    .line 189
    :cond_0
    return-object p0
.end method

.method protected bridge synthetic clone()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 15
    invoke-virtual {p0}, Lorg/jsoup/parser/Tag;->clone()Lorg/jsoup/parser/Tag;

    move-result-object v0

    return-object v0
.end method

.method protected clone()Lorg/jsoup/parser/Tag;
    .locals 2

    .line 359
    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jsoup/parser/Tag;
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 360
    :catch_0
    move-exception v0

    .line 361
    .local v0, "e":Ljava/lang/CloneNotSupportedException;
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5
    .param p1, "o"    # Ljava/lang/Object;

    .line 334
    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 335
    :cond_0
    instance-of v1, p1, Lorg/jsoup/parser/Tag;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 336
    :cond_1
    move-object v1, p1

    check-cast v1, Lorg/jsoup/parser/Tag;

    .line 337
    .local v1, "tag":Lorg/jsoup/parser/Tag;
    iget-object v3, p0, Lorg/jsoup/parser/Tag;->tagName:Ljava/lang/String;

    iget-object v4, v1, Lorg/jsoup/parser/Tag;->tagName:Ljava/lang/String;

    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v3, p0, Lorg/jsoup/parser/Tag;->namespace:Ljava/lang/String;

    iget-object v4, v1, Lorg/jsoup/parser/Tag;->namespace:Ljava/lang/String;

    .line 338
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v3, p0, Lorg/jsoup/parser/Tag;->normalName:Ljava/lang/String;

    iget-object v4, v1, Lorg/jsoup/parser/Tag;->normalName:Ljava/lang/String;

    .line 339
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    iget v3, p0, Lorg/jsoup/parser/Tag;->options:I

    iget v4, v1, Lorg/jsoup/parser/Tag;->options:I

    if-ne v3, v4, :cond_2

    goto :goto_0

    :cond_2
    move v0, v2

    .line 337
    :goto_0
    return v0
.end method

.method public formatAsBlock()Z
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 253
    iget v0, p0, Lorg/jsoup/parser/Tag;->options:I

    sget v1, Lorg/jsoup/parser/Tag;->InlineContainer:I

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 81
    iget-object v0, p0, Lorg/jsoup/parser/Tag;->tagName:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 2

    .line 348
    iget-object v0, p0, Lorg/jsoup/parser/Tag;->tagName:Ljava/lang/String;

    iget-object v1, p0, Lorg/jsoup/parser/Tag;->namespace:Ljava/lang/String;

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public is(I)Z
    .locals 1
    .param p1, "option"    # I

    .line 176
    iget v0, p0, Lorg/jsoup/parser/Tag;->options:I

    and-int/2addr v0, p1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isBlock()Z
    .locals 2

    .line 243
    iget v0, p0, Lorg/jsoup/parser/Tag;->options:I

    sget v1, Lorg/jsoup/parser/Tag;->Block:I

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isEmpty()Z
    .locals 2

    .line 271
    iget v0, p0, Lorg/jsoup/parser/Tag;->options:I

    sget v1, Lorg/jsoup/parser/Tag;->Void:I

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isFormSubmittable()Z
    .locals 2

    .line 316
    iget v0, p0, Lorg/jsoup/parser/Tag;->options:I

    sget v1, Lorg/jsoup/parser/Tag;->FormSubmittable:I

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isInline()Z
    .locals 2

    .line 262
    iget v0, p0, Lorg/jsoup/parser/Tag;->options:I

    sget v1, Lorg/jsoup/parser/Tag;->Block:I

    and-int/2addr v0, v1

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isKnownTag()Z
    .locals 2

    .line 289
    iget v0, p0, Lorg/jsoup/parser/Tag;->options:I

    sget v1, Lorg/jsoup/parser/Tag;->Known:I

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isSelfClosing()Z
    .locals 2

    .line 280
    iget v0, p0, Lorg/jsoup/parser/Tag;->options:I

    sget v1, Lorg/jsoup/parser/Tag;->SelfClose:I

    and-int/2addr v0, v1

    if-nez v0, :cond_1

    iget v0, p0, Lorg/jsoup/parser/Tag;->options:I

    sget v1, Lorg/jsoup/parser/Tag;->Void:I

    and-int/2addr v0, v1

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

.method public localName()Ljava/lang/String;
    .locals 3

    .line 123
    iget-object v0, p0, Lorg/jsoup/parser/Tag;->tagName:Ljava/lang/String;

    const/16 v1, 0x3a

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 124
    .local v0, "pos":I
    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    iget-object v1, p0, Lorg/jsoup/parser/Tag;->tagName:Ljava/lang/String;

    return-object v1

    .line 125
    :cond_0
    iget-object v1, p0, Lorg/jsoup/parser/Tag;->tagName:Ljava/lang/String;

    add-int/lit8 v2, v0, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public name()Ljava/lang/String;
    .locals 1

    .line 89
    iget-object v0, p0, Lorg/jsoup/parser/Tag;->tagName:Ljava/lang/String;

    return-object v0
.end method

.method public name(Ljava/lang/String;)Lorg/jsoup/parser/Tag;
    .locals 1
    .param p1, "tagName"    # Ljava/lang/String;

    .line 99
    iput-object p1, p0, Lorg/jsoup/parser/Tag;->tagName:Ljava/lang/String;

    .line 100
    invoke-static {p1}, Lorg/jsoup/parser/ParseSettings;->normalName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/jsoup/parser/Tag;->normalName:Ljava/lang/String;

    .line 101
    return-object p0
.end method

.method public namespace()Ljava/lang/String;
    .locals 1

    .line 141
    iget-object v0, p0, Lorg/jsoup/parser/Tag;->namespace:Ljava/lang/String;

    return-object v0
.end method

.method public namespace(Ljava/lang/String;)Lorg/jsoup/parser/Tag;
    .locals 0
    .param p1, "namespace"    # Ljava/lang/String;

    .line 151
    iput-object p1, p0, Lorg/jsoup/parser/Tag;->namespace:Ljava/lang/String;

    .line 152
    return-object p0
.end method

.method public normalName()Ljava/lang/String;
    .locals 1

    .line 133
    iget-object v0, p0, Lorg/jsoup/parser/Tag;->normalName:Ljava/lang/String;

    return-object v0
.end method

.method public prefix()Ljava/lang/String;
    .locals 3

    .line 111
    iget-object v0, p0, Lorg/jsoup/parser/Tag;->tagName:Ljava/lang/String;

    const/16 v1, 0x3a

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 112
    .local v0, "pos":I
    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    const-string v1, ""

    return-object v1

    .line 113
    :cond_0
    iget-object v1, p0, Lorg/jsoup/parser/Tag;->tagName:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public preserveWhitespace()Z
    .locals 2

    .line 308
    iget v0, p0, Lorg/jsoup/parser/Tag;->options:I

    sget v1, Lorg/jsoup/parser/Tag;->PreserveWhitespace:I

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public set(I)Lorg/jsoup/parser/Tag;
    .locals 2
    .param p1, "option"    # I

    .line 163
    iget v0, p0, Lorg/jsoup/parser/Tag;->options:I

    or-int/2addr v0, p1

    iput v0, p0, Lorg/jsoup/parser/Tag;->options:I

    .line 164
    iget v0, p0, Lorg/jsoup/parser/Tag;->options:I

    sget v1, Lorg/jsoup/parser/Tag;->Known:I

    or-int/2addr v0, v1

    iput v0, p0, Lorg/jsoup/parser/Tag;->options:I

    .line 165
    return-object p0
.end method

.method setSeenSelfClose()V
    .locals 2

    .line 320
    iget v0, p0, Lorg/jsoup/parser/Tag;->options:I

    sget v1, Lorg/jsoup/parser/Tag;->SeenSelfClose:I

    or-int/2addr v0, v1

    iput v0, p0, Lorg/jsoup/parser/Tag;->options:I

    .line 321
    return-void
.end method

.method textState()Lorg/jsoup/parser/TokeniserState;
    .locals 1

    .line 327
    sget v0, Lorg/jsoup/parser/Tag;->RcData:I

    invoke-virtual {p0, v0}, Lorg/jsoup/parser/Tag;->is(I)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lorg/jsoup/parser/TokeniserState;->Rcdata:Lorg/jsoup/parser/TokeniserState;

    return-object v0

    .line 328
    :cond_0
    sget v0, Lorg/jsoup/parser/Tag;->Data:I

    invoke-virtual {p0, v0}, Lorg/jsoup/parser/Tag;->is(I)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lorg/jsoup/parser/TokeniserState;->Rawtext:Lorg/jsoup/parser/TokeniserState;

    return-object v0

    .line 329
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 353
    iget-object v0, p0, Lorg/jsoup/parser/Tag;->tagName:Ljava/lang/String;

    return-object v0
.end method
