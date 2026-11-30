.class Lorg/jsoup/parser/Token$Character;
.super Lorg/jsoup/parser/Token;
.source "Token.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jsoup/parser/Token;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Character"
.end annotation


# static fields
.field private static final nullString:Ljava/lang/String;


# instance fields
.field final data:Lorg/jsoup/parser/TokenData;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 443
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/jsoup/parser/Token$Character;->nullString:Ljava/lang/String;

    return-void
.end method

.method constructor <init>()V
    .locals 2

    .line 393
    sget-object v0, Lorg/jsoup/parser/Token$TokenType;->Character:Lorg/jsoup/parser/Token$TokenType;

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lorg/jsoup/parser/Token;-><init>(Lorg/jsoup/parser/Token$TokenType;Lorg/jsoup/parser/Token$1;)V

    .line 390
    new-instance v0, Lorg/jsoup/parser/TokenData;

    invoke-direct {v0}, Lorg/jsoup/parser/TokenData;-><init>()V

    iput-object v0, p0, Lorg/jsoup/parser/Token$Character;->data:Lorg/jsoup/parser/TokenData;

    .line 394
    return-void
.end method

.method constructor <init>(Lorg/jsoup/parser/Token$Character;)V
    .locals 2
    .param p1, "source"    # Lorg/jsoup/parser/Token$Character;

    .line 398
    sget-object v0, Lorg/jsoup/parser/Token$TokenType;->Character:Lorg/jsoup/parser/Token$TokenType;

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lorg/jsoup/parser/Token;-><init>(Lorg/jsoup/parser/Token$TokenType;Lorg/jsoup/parser/Token$1;)V

    .line 390
    new-instance v0, Lorg/jsoup/parser/TokenData;

    invoke-direct {v0}, Lorg/jsoup/parser/TokenData;-><init>()V

    iput-object v0, p0, Lorg/jsoup/parser/Token$Character;->data:Lorg/jsoup/parser/TokenData;

    .line 399
    iget v0, p1, Lorg/jsoup/parser/Token$Character;->startPos:I

    iput v0, p0, Lorg/jsoup/parser/Token$Character;->startPos:I

    .line 400
    iget v0, p1, Lorg/jsoup/parser/Token$Character;->endPos:I

    iput v0, p0, Lorg/jsoup/parser/Token$Character;->endPos:I

    .line 401
    iget-object v0, p0, Lorg/jsoup/parser/Token$Character;->data:Lorg/jsoup/parser/TokenData;

    iget-object v1, p1, Lorg/jsoup/parser/Token$Character;->data:Lorg/jsoup/parser/TokenData;

    invoke-virtual {v1}, Lorg/jsoup/parser/TokenData;->value()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/jsoup/parser/TokenData;->set(Ljava/lang/String;)V

    .line 402
    return-void
.end method


# virtual methods
.method append(Ljava/lang/String;)Lorg/jsoup/parser/Token$Character;
    .locals 1
    .param p1, "str"    # Ljava/lang/String;

    .line 417
    iget-object v0, p0, Lorg/jsoup/parser/Token$Character;->data:Lorg/jsoup/parser/TokenData;

    invoke-virtual {v0, p1}, Lorg/jsoup/parser/TokenData;->append(Ljava/lang/String;)V

    .line 418
    return-object p0
.end method

.method data(Ljava/lang/String;)Lorg/jsoup/parser/Token$Character;
    .locals 1
    .param p1, "str"    # Ljava/lang/String;

    .line 412
    iget-object v0, p0, Lorg/jsoup/parser/Token$Character;->data:Lorg/jsoup/parser/TokenData;

    invoke-virtual {v0, p1}, Lorg/jsoup/parser/TokenData;->set(Ljava/lang/String;)V

    .line 413
    return-object p0
.end method

.method getData()Ljava/lang/String;
    .locals 1

    .line 422
    iget-object v0, p0, Lorg/jsoup/parser/Token$Character;->data:Lorg/jsoup/parser/TokenData;

    invoke-virtual {v0}, Lorg/jsoup/parser/TokenData;->value()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public normalizeNulls(Z)V
    .locals 4
    .param p1, "replace"    # Z

    .line 434
    iget-object v0, p0, Lorg/jsoup/parser/Token$Character;->data:Lorg/jsoup/parser/TokenData;

    invoke-virtual {v0}, Lorg/jsoup/parser/TokenData;->value()Ljava/lang/String;

    move-result-object v0

    .line 435
    .local v0, "data":Ljava/lang/String;
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    const/4 v3, -0x1

    if-ne v2, v3, :cond_0

    return-void

    .line 437
    :cond_0
    if-eqz p1, :cond_1

    .line 438
    const v2, 0xfffd

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 439
    :cond_1
    sget-object v1, Lorg/jsoup/parser/Token$Character;->nullString:Ljava/lang/String;

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    :goto_0
    nop

    .line 440
    .end local v0    # "data":Ljava/lang/String;
    .local v1, "data":Ljava/lang/String;
    iget-object v0, p0, Lorg/jsoup/parser/Token$Character;->data:Lorg/jsoup/parser/TokenData;

    invoke-virtual {v0, v1}, Lorg/jsoup/parser/TokenData;->set(Ljava/lang/String;)V

    .line 441
    return-void
.end method

.method reset()Lorg/jsoup/parser/Token;
    .locals 1

    .line 406
    invoke-super {p0}, Lorg/jsoup/parser/Token;->reset()Lorg/jsoup/parser/Token;

    .line 407
    iget-object v0, p0, Lorg/jsoup/parser/Token$Character;->data:Lorg/jsoup/parser/TokenData;

    invoke-virtual {v0}, Lorg/jsoup/parser/TokenData;->reset()V

    .line 408
    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 427
    invoke-virtual {p0}, Lorg/jsoup/parser/Token$Character;->getData()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
