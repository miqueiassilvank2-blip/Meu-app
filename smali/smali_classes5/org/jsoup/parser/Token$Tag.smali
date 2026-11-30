.class abstract Lorg/jsoup/parser/Token$Tag;
.super Lorg/jsoup/parser/Token;
.source "Token.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jsoup/parser/Token;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x408
    name = "Tag"
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field private static final MaxAttributes:I = 0x200


# instance fields
.field private final attrName:Lorg/jsoup/parser/TokenData;

.field attrNameEnd:I

.field attrNameStart:I

.field attrValEnd:I

.field attrValStart:I

.field private final attrValue:Lorg/jsoup/parser/TokenData;

.field attributes:Lorg/jsoup/nodes/Attributes;

.field private hasEmptyAttrValue:Z

.field protected normalName:Ljava/lang/String;

.field selfClosing:Z

.field protected tagName:Lorg/jsoup/parser/TokenData;

.field final trackSource:Z

.field final treeBuilder:Lorg/jsoup/parser/TreeBuilder;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 111
    const-class v0, Lorg/jsoup/parser/Token;

    return-void
.end method

.method constructor <init>(Lorg/jsoup/parser/Token$TokenType;Lorg/jsoup/parser/TreeBuilder;)V
    .locals 2
    .param p1, "type"    # Lorg/jsoup/parser/Token$TokenType;
    .param p2, "treeBuilder"    # Lorg/jsoup/parser/TreeBuilder;

    .line 127
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/jsoup/parser/Token;-><init>(Lorg/jsoup/parser/Token$TokenType;Lorg/jsoup/parser/Token$1;)V

    .line 112
    new-instance v0, Lorg/jsoup/parser/TokenData;

    invoke-direct {v0}, Lorg/jsoup/parser/TokenData;-><init>()V

    iput-object v0, p0, Lorg/jsoup/parser/Token$Tag;->tagName:Lorg/jsoup/parser/TokenData;

    .line 114
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/jsoup/parser/Token$Tag;->selfClosing:Z

    .line 117
    new-instance v1, Lorg/jsoup/parser/TokenData;

    invoke-direct {v1}, Lorg/jsoup/parser/TokenData;-><init>()V

    iput-object v1, p0, Lorg/jsoup/parser/Token$Tag;->attrName:Lorg/jsoup/parser/TokenData;

    .line 118
    new-instance v1, Lorg/jsoup/parser/TokenData;

    invoke-direct {v1}, Lorg/jsoup/parser/TokenData;-><init>()V

    iput-object v1, p0, Lorg/jsoup/parser/Token$Tag;->attrValue:Lorg/jsoup/parser/TokenData;

    .line 119
    iput-boolean v0, p0, Lorg/jsoup/parser/Token$Tag;->hasEmptyAttrValue:Z

    .line 128
    iput-object p2, p0, Lorg/jsoup/parser/Token$Tag;->treeBuilder:Lorg/jsoup/parser/TreeBuilder;

    .line 129
    iget-boolean v0, p2, Lorg/jsoup/parser/TreeBuilder;->trackSourceRange:Z

    iput-boolean v0, p0, Lorg/jsoup/parser/Token$Tag;->trackSource:Z

    .line 130
    return-void
.end method

.method private attrNamePos(II)V
    .locals 2
    .param p1, "startPos"    # I
    .param p2, "endPos"    # I

    .line 294
    iget-boolean v0, p0, Lorg/jsoup/parser/Token$Tag;->trackSource:Z

    if-eqz v0, :cond_1

    .line 295
    iget v0, p0, Lorg/jsoup/parser/Token$Tag;->attrNameStart:I

    const/4 v1, -0x1

    if-le v0, v1, :cond_0

    iget v0, p0, Lorg/jsoup/parser/Token$Tag;->attrNameStart:I

    goto :goto_0

    :cond_0
    move v0, p1

    :goto_0
    iput v0, p0, Lorg/jsoup/parser/Token$Tag;->attrNameStart:I

    .line 296
    iput p2, p0, Lorg/jsoup/parser/Token$Tag;->attrNameEnd:I

    .line 298
    :cond_1
    return-void
.end method

.method private attrValPos(II)V
    .locals 2
    .param p1, "startPos"    # I
    .param p2, "endPos"    # I

    .line 301
    iget-boolean v0, p0, Lorg/jsoup/parser/Token$Tag;->trackSource:Z

    if-eqz v0, :cond_1

    .line 302
    iget v0, p0, Lorg/jsoup/parser/Token$Tag;->attrValStart:I

    const/4 v1, -0x1

    if-le v0, v1, :cond_0

    iget v0, p0, Lorg/jsoup/parser/Token$Tag;->attrValStart:I

    goto :goto_0

    :cond_0
    move v0, p1

    :goto_0
    iput v0, p0, Lorg/jsoup/parser/Token$Tag;->attrValStart:I

    .line 303
    iput p2, p0, Lorg/jsoup/parser/Token$Tag;->attrValEnd:I

    .line 305
    :cond_1
    return-void
.end method

.method private resetPendingAttr()V
    .locals 1

    .line 144
    iget-object v0, p0, Lorg/jsoup/parser/Token$Tag;->attrName:Lorg/jsoup/parser/TokenData;

    invoke-virtual {v0}, Lorg/jsoup/parser/TokenData;->reset()V

    .line 145
    iget-object v0, p0, Lorg/jsoup/parser/Token$Tag;->attrValue:Lorg/jsoup/parser/TokenData;

    invoke-virtual {v0}, Lorg/jsoup/parser/TokenData;->reset()V

    .line 146
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/jsoup/parser/Token$Tag;->hasEmptyAttrValue:Z

    .line 148
    iget-boolean v0, p0, Lorg/jsoup/parser/Token$Tag;->trackSource:Z

    if-eqz v0, :cond_0

    .line 149
    const/4 v0, -0x1

    iput v0, p0, Lorg/jsoup/parser/Token$Tag;->attrValEnd:I

    iput v0, p0, Lorg/jsoup/parser/Token$Tag;->attrValStart:I

    iput v0, p0, Lorg/jsoup/parser/Token$Tag;->attrNameEnd:I

    iput v0, p0, Lorg/jsoup/parser/Token$Tag;->attrNameStart:I

    .line 150
    :cond_0
    return-void
.end method

.method private trackAttributeRange(Ljava/lang/String;)V
    .locals 11
    .param p1, "name"    # Ljava/lang/String;

    .line 183
    iget-boolean v0, p0, Lorg/jsoup/parser/Token$Tag;->trackSource:Z

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Lorg/jsoup/parser/Token$Tag;->isStartTag()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 184
    invoke-virtual {p0}, Lorg/jsoup/parser/Token$Tag;->asStartTag()Lorg/jsoup/parser/Token$StartTag;

    move-result-object v0

    .line 185
    .local v0, "start":Lorg/jsoup/parser/Token$StartTag;
    iget-object v1, v0, Lorg/jsoup/parser/Token$StartTag;->treeBuilder:Lorg/jsoup/parser/TreeBuilder;

    iget-object v1, v1, Lorg/jsoup/parser/TreeBuilder;->reader:Lorg/jsoup/parser/CharacterReader;

    .line 186
    .local v1, "r":Lorg/jsoup/parser/CharacterReader;
    iget-object v2, v0, Lorg/jsoup/parser/Token$StartTag;->treeBuilder:Lorg/jsoup/parser/TreeBuilder;

    iget-object v2, v2, Lorg/jsoup/parser/TreeBuilder;->settings:Lorg/jsoup/parser/ParseSettings;

    invoke-virtual {v2}, Lorg/jsoup/parser/ParseSettings;->preserveAttributeCase()Z

    move-result v2

    .line 188
    .local v2, "preserve":Z
    iget-object v3, p0, Lorg/jsoup/parser/Token$Tag;->attributes:Lorg/jsoup/nodes/Attributes;

    if-eqz v3, :cond_3

    .line 189
    if-nez v2, :cond_0

    invoke-static {p1}, Lorg/jsoup/internal/Normalizer;->lowerCase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 190
    :cond_0
    iget-object v3, p0, Lorg/jsoup/parser/Token$Tag;->attributes:Lorg/jsoup/nodes/Attributes;

    invoke-virtual {v3, p1}, Lorg/jsoup/nodes/Attributes;->sourceRange(Ljava/lang/String;)Lorg/jsoup/nodes/Range$AttributeRange;

    move-result-object v3

    invoke-virtual {v3}, Lorg/jsoup/nodes/Range$AttributeRange;->nameRange()Lorg/jsoup/nodes/Range;

    move-result-object v3

    invoke-virtual {v3}, Lorg/jsoup/nodes/Range;->isTracked()Z

    move-result v3

    if-eqz v3, :cond_1

    return-void

    .line 193
    :cond_1
    iget-object v3, p0, Lorg/jsoup/parser/Token$Tag;->attrValue:Lorg/jsoup/parser/TokenData;

    invoke-virtual {v3}, Lorg/jsoup/parser/TokenData;->hasData()Z

    move-result v3

    if-nez v3, :cond_2

    iget v3, p0, Lorg/jsoup/parser/Token$Tag;->attrNameEnd:I

    iput v3, p0, Lorg/jsoup/parser/Token$Tag;->attrValEnd:I

    iput v3, p0, Lorg/jsoup/parser/Token$Tag;->attrValStart:I

    .line 195
    :cond_2
    new-instance v3, Lorg/jsoup/nodes/Range$AttributeRange;

    new-instance v4, Lorg/jsoup/nodes/Range;

    new-instance v5, Lorg/jsoup/nodes/Range$Position;

    iget v6, p0, Lorg/jsoup/parser/Token$Tag;->attrNameStart:I

    iget v7, p0, Lorg/jsoup/parser/Token$Tag;->attrNameStart:I

    .line 197
    invoke-virtual {v1, v7}, Lorg/jsoup/parser/CharacterReader;->lineNumber(I)I

    move-result v7

    iget v8, p0, Lorg/jsoup/parser/Token$Tag;->attrNameStart:I

    invoke-virtual {v1, v8}, Lorg/jsoup/parser/CharacterReader;->columnNumber(I)I

    move-result v8

    invoke-direct {v5, v6, v7, v8}, Lorg/jsoup/nodes/Range$Position;-><init>(III)V

    new-instance v6, Lorg/jsoup/nodes/Range$Position;

    iget v7, p0, Lorg/jsoup/parser/Token$Tag;->attrNameEnd:I

    iget v8, p0, Lorg/jsoup/parser/Token$Tag;->attrNameEnd:I

    .line 198
    invoke-virtual {v1, v8}, Lorg/jsoup/parser/CharacterReader;->lineNumber(I)I

    move-result v8

    iget v9, p0, Lorg/jsoup/parser/Token$Tag;->attrNameEnd:I

    invoke-virtual {v1, v9}, Lorg/jsoup/parser/CharacterReader;->columnNumber(I)I

    move-result v9

    invoke-direct {v6, v7, v8, v9}, Lorg/jsoup/nodes/Range$Position;-><init>(III)V

    invoke-direct {v4, v5, v6}, Lorg/jsoup/nodes/Range;-><init>(Lorg/jsoup/nodes/Range$Position;Lorg/jsoup/nodes/Range$Position;)V

    new-instance v5, Lorg/jsoup/nodes/Range;

    new-instance v6, Lorg/jsoup/nodes/Range$Position;

    iget v7, p0, Lorg/jsoup/parser/Token$Tag;->attrValStart:I

    iget v8, p0, Lorg/jsoup/parser/Token$Tag;->attrValStart:I

    .line 200
    invoke-virtual {v1, v8}, Lorg/jsoup/parser/CharacterReader;->lineNumber(I)I

    move-result v8

    iget v9, p0, Lorg/jsoup/parser/Token$Tag;->attrValStart:I

    invoke-virtual {v1, v9}, Lorg/jsoup/parser/CharacterReader;->columnNumber(I)I

    move-result v9

    invoke-direct {v6, v7, v8, v9}, Lorg/jsoup/nodes/Range$Position;-><init>(III)V

    new-instance v7, Lorg/jsoup/nodes/Range$Position;

    iget v8, p0, Lorg/jsoup/parser/Token$Tag;->attrValEnd:I

    iget v9, p0, Lorg/jsoup/parser/Token$Tag;->attrValEnd:I

    .line 201
    invoke-virtual {v1, v9}, Lorg/jsoup/parser/CharacterReader;->lineNumber(I)I

    move-result v9

    iget v10, p0, Lorg/jsoup/parser/Token$Tag;->attrValEnd:I

    invoke-virtual {v1, v10}, Lorg/jsoup/parser/CharacterReader;->columnNumber(I)I

    move-result v10

    invoke-direct {v7, v8, v9, v10}, Lorg/jsoup/nodes/Range$Position;-><init>(III)V

    invoke-direct {v5, v6, v7}, Lorg/jsoup/nodes/Range;-><init>(Lorg/jsoup/nodes/Range$Position;Lorg/jsoup/nodes/Range$Position;)V

    invoke-direct {v3, v4, v5}, Lorg/jsoup/nodes/Range$AttributeRange;-><init>(Lorg/jsoup/nodes/Range;Lorg/jsoup/nodes/Range;)V

    .line 203
    .local v3, "range":Lorg/jsoup/nodes/Range$AttributeRange;
    iget-object v4, p0, Lorg/jsoup/parser/Token$Tag;->attributes:Lorg/jsoup/nodes/Attributes;

    invoke-virtual {v4, p1, v3}, Lorg/jsoup/nodes/Attributes;->sourceRange(Ljava/lang/String;Lorg/jsoup/nodes/Range$AttributeRange;)Lorg/jsoup/nodes/Attributes;

    goto :goto_0

    .line 188
    .end local v3    # "range":Lorg/jsoup/nodes/Range$AttributeRange;
    :cond_3
    new-instance v3, Ljava/lang/AssertionError;

    invoke-direct {v3}, Ljava/lang/AssertionError;-><init>()V

    throw v3

    .line 205
    .end local v0    # "start":Lorg/jsoup/parser/Token$StartTag;
    .end local v1    # "r":Lorg/jsoup/parser/CharacterReader;
    .end local v2    # "preserve":Z
    :cond_4
    :goto_0
    return-void
.end method


# virtual methods
.method final appendAttributeName(CII)V
    .locals 1
    .param p1, "append"    # C
    .param p2, "startPos"    # I
    .param p3, "endPos"    # I

    .line 268
    iget-object v0, p0, Lorg/jsoup/parser/Token$Tag;->attrName:Lorg/jsoup/parser/TokenData;

    invoke-virtual {v0, p1}, Lorg/jsoup/parser/TokenData;->append(C)V

    .line 269
    invoke-direct {p0, p2, p3}, Lorg/jsoup/parser/Token$Tag;->attrNamePos(II)V

    .line 270
    return-void
.end method

.method final appendAttributeName(Ljava/lang/String;II)V
    .locals 2
    .param p1, "append"    # Ljava/lang/String;
    .param p2, "startPos"    # I
    .param p3, "endPos"    # I

    .line 262
    const/4 v0, 0x0

    const v1, 0xfffd

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    .line 263
    iget-object v0, p0, Lorg/jsoup/parser/Token$Tag;->attrName:Lorg/jsoup/parser/TokenData;

    invoke-virtual {v0, p1}, Lorg/jsoup/parser/TokenData;->append(Ljava/lang/String;)V

    .line 264
    invoke-direct {p0, p2, p3}, Lorg/jsoup/parser/Token$Tag;->attrNamePos(II)V

    .line 265
    return-void
.end method

.method final appendAttributeValue(CII)V
    .locals 1
    .param p1, "append"    # C
    .param p2, "startPos"    # I
    .param p3, "endPos"    # I

    .line 278
    iget-object v0, p0, Lorg/jsoup/parser/Token$Tag;->attrValue:Lorg/jsoup/parser/TokenData;

    invoke-virtual {v0, p1}, Lorg/jsoup/parser/TokenData;->append(C)V

    .line 279
    invoke-direct {p0, p2, p3}, Lorg/jsoup/parser/Token$Tag;->attrValPos(II)V

    .line 280
    return-void
.end method

.method final appendAttributeValue(Ljava/lang/String;II)V
    .locals 1
    .param p1, "append"    # Ljava/lang/String;
    .param p2, "startPos"    # I
    .param p3, "endPos"    # I

    .line 273
    iget-object v0, p0, Lorg/jsoup/parser/Token$Tag;->attrValue:Lorg/jsoup/parser/TokenData;

    invoke-virtual {v0, p1}, Lorg/jsoup/parser/TokenData;->append(Ljava/lang/String;)V

    .line 274
    invoke-direct {p0, p2, p3}, Lorg/jsoup/parser/Token$Tag;->attrValPos(II)V

    .line 275
    return-void
.end method

.method final appendAttributeValue([III)V
    .locals 4
    .param p1, "appendCodepoints"    # [I
    .param p2, "startPos"    # I
    .param p3, "endPos"    # I

    .line 283
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget v2, p1, v1

    .line 284
    .local v2, "codepoint":I
    iget-object v3, p0, Lorg/jsoup/parser/Token$Tag;->attrValue:Lorg/jsoup/parser/TokenData;

    invoke-virtual {v3, v2}, Lorg/jsoup/parser/TokenData;->appendCodePoint(I)V

    .line 283
    .end local v2    # "codepoint":I
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 286
    :cond_0
    invoke-direct {p0, p2, p3}, Lorg/jsoup/parser/Token$Tag;->attrValPos(II)V

    .line 287
    return-void
.end method

.method final appendTagName(C)V
    .locals 1
    .param p1, "append"    # C

    .line 257
    invoke-static {p1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/jsoup/parser/Token$Tag;->appendTagName(Ljava/lang/String;)V

    .line 258
    return-void
.end method

.method final appendTagName(Ljava/lang/String;)V
    .locals 2
    .param p1, "append"    # Ljava/lang/String;

    .line 251
    const/4 v0, 0x0

    const v1, 0xfffd

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    .line 252
    iget-object v0, p0, Lorg/jsoup/parser/Token$Tag;->tagName:Lorg/jsoup/parser/TokenData;

    invoke-virtual {v0, p1}, Lorg/jsoup/parser/TokenData;->append(Ljava/lang/String;)V

    .line 253
    iget-object v0, p0, Lorg/jsoup/parser/Token$Tag;->tagName:Lorg/jsoup/parser/TokenData;

    invoke-virtual {v0}, Lorg/jsoup/parser/TokenData;->value()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/jsoup/parser/ParseSettings;->normalName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/jsoup/parser/Token$Tag;->normalName:Ljava/lang/String;

    .line 254
    return-void
.end method

.method final finaliseTag()V
    .locals 1

    .line 217
    iget-object v0, p0, Lorg/jsoup/parser/Token$Tag;->attrName:Lorg/jsoup/parser/TokenData;

    invoke-virtual {v0}, Lorg/jsoup/parser/TokenData;->hasData()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 218
    invoke-virtual {p0}, Lorg/jsoup/parser/Token$Tag;->newAttribute()V

    .line 220
    :cond_0
    return-void
.end method

.method final hasAttributeIgnoreCase(Ljava/lang/String;)Z
    .locals 1
    .param p1, "key"    # Ljava/lang/String;

    .line 212
    iget-object v0, p0, Lorg/jsoup/parser/Token$Tag;->attributes:Lorg/jsoup/nodes/Attributes;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/jsoup/parser/Token$Tag;->attributes:Lorg/jsoup/nodes/Attributes;

    invoke-virtual {v0, p1}, Lorg/jsoup/nodes/Attributes;->hasKeyIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method final hasAttributes()Z
    .locals 1

    .line 208
    iget-object v0, p0, Lorg/jsoup/parser/Token$Tag;->attributes:Lorg/jsoup/nodes/Attributes;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method final isSelfClosing()Z
    .locals 1

    .line 245
    iget-boolean v0, p0, Lorg/jsoup/parser/Token$Tag;->selfClosing:Z

    return v0
.end method

.method final name()Ljava/lang/String;
    .locals 1

    .line 224
    iget-object v0, p0, Lorg/jsoup/parser/Token$Tag;->tagName:Lorg/jsoup/parser/TokenData;

    invoke-virtual {v0}, Lorg/jsoup/parser/TokenData;->value()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method final name(Ljava/lang/String;)Lorg/jsoup/parser/Token$Tag;
    .locals 1
    .param p1, "name"    # Ljava/lang/String;

    .line 239
    iget-object v0, p0, Lorg/jsoup/parser/Token$Tag;->tagName:Lorg/jsoup/parser/TokenData;

    invoke-virtual {v0, p1}, Lorg/jsoup/parser/TokenData;->set(Ljava/lang/String;)V

    .line 240
    iget-object v0, p0, Lorg/jsoup/parser/Token$Tag;->tagName:Lorg/jsoup/parser/TokenData;

    invoke-virtual {v0}, Lorg/jsoup/parser/TokenData;->value()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/jsoup/parser/ParseSettings;->normalName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/jsoup/parser/Token$Tag;->normalName:Ljava/lang/String;

    .line 241
    return-object p0
.end method

.method final newAttribute()V
    .locals 3

    .line 158
    iget-object v0, p0, Lorg/jsoup/parser/Token$Tag;->attributes:Lorg/jsoup/nodes/Attributes;

    if-nez v0, :cond_0

    .line 159
    new-instance v0, Lorg/jsoup/nodes/Attributes;

    invoke-direct {v0}, Lorg/jsoup/nodes/Attributes;-><init>()V

    iput-object v0, p0, Lorg/jsoup/parser/Token$Tag;->attributes:Lorg/jsoup/nodes/Attributes;

    .line 161
    :cond_0
    iget-object v0, p0, Lorg/jsoup/parser/Token$Tag;->attrName:Lorg/jsoup/parser/TokenData;

    invoke-virtual {v0}, Lorg/jsoup/parser/TokenData;->hasData()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lorg/jsoup/parser/Token$Tag;->attributes:Lorg/jsoup/nodes/Attributes;

    invoke-virtual {v0}, Lorg/jsoup/nodes/Attributes;->size()I

    move-result v0

    const/16 v1, 0x200

    if-ge v0, v1, :cond_3

    .line 163
    iget-object v0, p0, Lorg/jsoup/parser/Token$Tag;->attrName:Lorg/jsoup/parser/TokenData;

    invoke-virtual {v0}, Lorg/jsoup/parser/TokenData;->value()Ljava/lang/String;

    move-result-object v0

    .line 164
    .local v0, "name":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 165
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    .line 167
    iget-object v1, p0, Lorg/jsoup/parser/Token$Tag;->attrValue:Lorg/jsoup/parser/TokenData;

    invoke-virtual {v1}, Lorg/jsoup/parser/TokenData;->hasData()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 168
    iget-object v1, p0, Lorg/jsoup/parser/Token$Tag;->attrValue:Lorg/jsoup/parser/TokenData;

    invoke-virtual {v1}, Lorg/jsoup/parser/TokenData;->value()Ljava/lang/String;

    move-result-object v1

    .local v1, "value":Ljava/lang/String;
    goto :goto_0

    .line 169
    .end local v1    # "value":Ljava/lang/String;
    :cond_1
    iget-boolean v1, p0, Lorg/jsoup/parser/Token$Tag;->hasEmptyAttrValue:Z

    if-eqz v1, :cond_2

    .line 170
    const-string v1, ""

    .restart local v1    # "value":Ljava/lang/String;
    goto :goto_0

    .line 172
    .end local v1    # "value":Ljava/lang/String;
    :cond_2
    const/4 v1, 0x0

    .line 174
    .restart local v1    # "value":Ljava/lang/String;
    :goto_0
    iget-object v2, p0, Lorg/jsoup/parser/Token$Tag;->attributes:Lorg/jsoup/nodes/Attributes;

    invoke-virtual {v2, v0, v1}, Lorg/jsoup/nodes/Attributes;->add(Ljava/lang/String;Ljava/lang/String;)Lorg/jsoup/nodes/Attributes;

    .line 176
    invoke-direct {p0, v0}, Lorg/jsoup/parser/Token$Tag;->trackAttributeRange(Ljava/lang/String;)V

    .line 179
    .end local v0    # "name":Ljava/lang/String;
    .end local v1    # "value":Ljava/lang/String;
    :cond_3
    invoke-direct {p0}, Lorg/jsoup/parser/Token$Tag;->resetPendingAttr()V

    .line 180
    return-void
.end method

.method final normalName()Ljava/lang/String;
    .locals 1

    .line 229
    iget-object v0, p0, Lorg/jsoup/parser/Token$Tag;->normalName:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/jsoup/parser/Token$Tag;->normalName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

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
    invoke-static {v0}, Lorg/jsoup/helper/Validate;->isFalse(Z)V

    .line 230
    iget-object v0, p0, Lorg/jsoup/parser/Token$Tag;->normalName:Ljava/lang/String;

    return-object v0
.end method

.method reset()Lorg/jsoup/parser/Token$Tag;
    .locals 2

    .line 134
    invoke-super {p0}, Lorg/jsoup/parser/Token;->reset()Lorg/jsoup/parser/Token;

    .line 135
    iget-object v0, p0, Lorg/jsoup/parser/Token$Tag;->tagName:Lorg/jsoup/parser/TokenData;

    invoke-virtual {v0}, Lorg/jsoup/parser/TokenData;->reset()V

    .line 136
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/jsoup/parser/Token$Tag;->normalName:Ljava/lang/String;

    .line 137
    const/4 v1, 0x0

    iput-boolean v1, p0, Lorg/jsoup/parser/Token$Tag;->selfClosing:Z

    .line 138
    iput-object v0, p0, Lorg/jsoup/parser/Token$Tag;->attributes:Lorg/jsoup/nodes/Attributes;

    .line 139
    invoke-direct {p0}, Lorg/jsoup/parser/Token$Tag;->resetPendingAttr()V

    .line 140
    return-object p0
.end method

.method bridge synthetic reset()Lorg/jsoup/parser/Token;
    .locals 1

    .line 111
    invoke-virtual {p0}, Lorg/jsoup/parser/Token$Tag;->reset()Lorg/jsoup/parser/Token$Tag;

    move-result-object v0

    return-object v0
.end method

.method final setEmptyAttributeValue()V
    .locals 1

    .line 290
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/jsoup/parser/Token$Tag;->hasEmptyAttrValue:Z

    .line 291
    return-void
.end method

.method public abstract toString()Ljava/lang/String;
.end method

.method final toStringName()Ljava/lang/String;
    .locals 2

    .line 234
    iget-object v0, p0, Lorg/jsoup/parser/Token$Tag;->tagName:Lorg/jsoup/parser/TokenData;

    invoke-virtual {v0}, Lorg/jsoup/parser/TokenData;->value()Ljava/lang/String;

    move-result-object v0

    .line 235
    .local v0, "name":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "[unset]"

    goto :goto_0

    :cond_0
    move-object v1, v0

    :goto_0
    return-object v1
.end method
