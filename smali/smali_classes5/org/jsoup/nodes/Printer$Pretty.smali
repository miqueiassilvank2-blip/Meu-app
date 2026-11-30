.class Lorg/jsoup/nodes/Printer$Pretty;
.super Lorg/jsoup/nodes/Printer;
.source "Printer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jsoup/nodes/Printer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Pretty"
.end annotation


# static fields
.field private static final maxScan:I = 0x5


# instance fields
.field preserveWhitespace:Z


# direct methods
.method constructor <init>(Lorg/jsoup/nodes/Node;Lorg/jsoup/internal/QuietAppendable;Lorg/jsoup/nodes/Document$OutputSettings;)V
    .locals 2
    .param p1, "root"    # Lorg/jsoup/nodes/Node;
    .param p2, "accum"    # Lorg/jsoup/internal/QuietAppendable;
    .param p3, "settings"    # Lorg/jsoup/nodes/Document$OutputSettings;

    .line 62
    invoke-direct {p0, p1, p2, p3}, Lorg/jsoup/nodes/Printer;-><init>(Lorg/jsoup/nodes/Node;Lorg/jsoup/internal/QuietAppendable;Lorg/jsoup/nodes/Document$OutputSettings;)V

    .line 59
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/jsoup/nodes/Printer$Pretty;->preserveWhitespace:Z

    .line 65
    move-object v0, p1

    .local v0, "node":Lorg/jsoup/nodes/Node;
    :goto_0
    if-eqz v0, :cond_1

    .line 66
    sget v1, Lorg/jsoup/parser/Tag;->PreserveWhitespace:I

    invoke-static {v1, v0}, Lorg/jsoup/nodes/Printer$Pretty;->tagIs(ILorg/jsoup/nodes/Node;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 67
    const/4 v1, 0x1

    iput-boolean v1, p0, Lorg/jsoup/nodes/Printer$Pretty;->preserveWhitespace:Z

    .line 68
    goto :goto_1

    .line 65
    :cond_0
    invoke-virtual {v0}, Lorg/jsoup/nodes/Node;->parentNode()Lorg/jsoup/nodes/Node;

    move-result-object v0

    goto :goto_0

    .line 71
    .end local v0    # "node":Lorg/jsoup/nodes/Node;
    :cond_1
    :goto_1
    return-void
.end method

.method static hasChildBlocks(Lorg/jsoup/nodes/Element;)Z
    .locals 3
    .param p0, "el"    # Lorg/jsoup/nodes/Element;

    .line 175
    invoke-virtual {p0}, Lorg/jsoup/nodes/Element;->firstElementChild()Lorg/jsoup/nodes/Element;

    move-result-object v0

    .line 176
    .local v0, "child":Lorg/jsoup/nodes/Element;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    const/4 v2, 0x5

    if-ge v1, v2, :cond_2

    if-eqz v0, :cond_2

    .line 177
    invoke-virtual {v0}, Lorg/jsoup/nodes/Element;->isBlock()Z

    move-result v2

    if-nez v2, :cond_1

    iget-object v2, v0, Lorg/jsoup/nodes/Element;->tag:Lorg/jsoup/parser/Tag;

    invoke-virtual {v2}, Lorg/jsoup/parser/Tag;->isKnownTag()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_1

    .line 178
    :cond_0
    invoke-virtual {v0}, Lorg/jsoup/nodes/Element;->nextElementSibling()Lorg/jsoup/nodes/Element;

    move-result-object v0

    .line 176
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 177
    :cond_1
    :goto_1
    const/4 v2, 0x1

    return v2

    .line 180
    .end local v1    # "i":I
    :cond_2
    const/4 v1, 0x0

    return v1
.end method

.method static hasNonTextNodes(Lorg/jsoup/nodes/Element;)Z
    .locals 3
    .param p0, "el"    # Lorg/jsoup/nodes/Element;

    .line 185
    invoke-virtual {p0}, Lorg/jsoup/nodes/Element;->firstChild()Lorg/jsoup/nodes/Node;

    move-result-object v0

    .line 186
    .local v0, "child":Lorg/jsoup/nodes/Node;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    const/4 v2, 0x5

    if-ge v1, v2, :cond_1

    if-eqz v0, :cond_1

    .line 187
    instance-of v2, v0, Lorg/jsoup/nodes/TextNode;

    if-nez v2, :cond_0

    const/4 v2, 0x1

    return v2

    .line 188
    :cond_0
    invoke-virtual {v0}, Lorg/jsoup/nodes/Node;->nextSibling()Lorg/jsoup/nodes/Node;

    move-result-object v0

    .line 186
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 190
    .end local v1    # "i":I
    :cond_1
    const/4 v1, 0x0

    return v1
.end method

.method static isBlankText(Lorg/jsoup/nodes/Node;)Z
    .locals 1
    .param p0, "node"    # Lorg/jsoup/nodes/Node;

    .line 205
    instance-of v0, p0, Lorg/jsoup/nodes/TextNode;

    if-eqz v0, :cond_0

    move-object v0, p0

    check-cast v0, Lorg/jsoup/nodes/TextNode;

    invoke-virtual {v0}, Lorg/jsoup/nodes/TextNode;->isBlank()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static nextNonBlank(Lorg/jsoup/nodes/Node;)Lorg/jsoup/nodes/Node;
    .locals 1
    .param p0, "node"    # Lorg/jsoup/nodes/Node;

    .line 200
    nop

    :goto_0
    invoke-static {p0}, Lorg/jsoup/nodes/Printer$Pretty;->isBlankText(Lorg/jsoup/nodes/Node;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lorg/jsoup/nodes/Node;->nextSibling()Lorg/jsoup/nodes/Node;

    move-result-object p0

    goto :goto_0

    .line 201
    :cond_0
    return-object p0
.end method

.method static previousNonblank(Lorg/jsoup/nodes/Node;)Lorg/jsoup/nodes/Node;
    .locals 2
    .param p0, "node"    # Lorg/jsoup/nodes/Node;

    .line 194
    invoke-virtual {p0}, Lorg/jsoup/nodes/Node;->previousSibling()Lorg/jsoup/nodes/Node;

    move-result-object v0

    .line 195
    .local v0, "prev":Lorg/jsoup/nodes/Node;
    :goto_0
    invoke-static {v0}, Lorg/jsoup/nodes/Printer$Pretty;->isBlankText(Lorg/jsoup/nodes/Node;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lorg/jsoup/nodes/Node;->previousSibling()Lorg/jsoup/nodes/Node;

    move-result-object v0

    goto :goto_0

    .line 196
    :cond_0
    return-object v0
.end method

.method static tagIs(ILorg/jsoup/nodes/Node;)Z
    .locals 1
    .param p0, "option"    # I
    .param p1, "node"    # Lorg/jsoup/nodes/Node;

    .line 209
    instance-of v0, p1, Lorg/jsoup/nodes/Element;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lorg/jsoup/nodes/Element;

    iget-object v0, v0, Lorg/jsoup/nodes/Element;->tag:Lorg/jsoup/parser/Tag;

    invoke-virtual {v0, p0}, Lorg/jsoup/parser/Tag;->is(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method


# virtual methods
.method addHead(Lorg/jsoup/nodes/Element;I)V
    .locals 1
    .param p1, "el"    # Lorg/jsoup/nodes/Element;
    .param p2, "depth"    # I

    .line 75
    invoke-virtual {p0, p1}, Lorg/jsoup/nodes/Printer$Pretty;->shouldIndent(Lorg/jsoup/nodes/Node;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 76
    invoke-virtual {p0, p2}, Lorg/jsoup/nodes/Printer$Pretty;->indent(I)V

    .line 77
    :cond_0
    invoke-super {p0, p1, p2}, Lorg/jsoup/nodes/Printer;->addHead(Lorg/jsoup/nodes/Element;I)V

    .line 78
    sget v0, Lorg/jsoup/parser/Tag;->PreserveWhitespace:I

    invoke-static {v0, p1}, Lorg/jsoup/nodes/Printer$Pretty;->tagIs(ILorg/jsoup/nodes/Node;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/jsoup/nodes/Printer$Pretty;->preserveWhitespace:Z

    .line 79
    :cond_1
    return-void
.end method

.method addNode(Lorg/jsoup/nodes/LeafNode;I)V
    .locals 1
    .param p1, "node"    # Lorg/jsoup/nodes/LeafNode;
    .param p2, "depth"    # I

    .line 99
    invoke-virtual {p0, p1}, Lorg/jsoup/nodes/Printer$Pretty;->shouldIndent(Lorg/jsoup/nodes/Node;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 100
    invoke-virtual {p0, p2}, Lorg/jsoup/nodes/Printer$Pretty;->indent(I)V

    .line 101
    :cond_0
    invoke-super {p0, p1, p2}, Lorg/jsoup/nodes/Printer;->addNode(Lorg/jsoup/nodes/LeafNode;I)V

    .line 102
    return-void
.end method

.method addTail(Lorg/jsoup/nodes/Element;I)V
    .locals 2
    .param p1, "el"    # Lorg/jsoup/nodes/Element;
    .param p2, "depth"    # I

    .line 83
    invoke-virtual {p1}, Lorg/jsoup/nodes/Element;->firstChild()Lorg/jsoup/nodes/Node;

    move-result-object v0

    invoke-static {v0}, Lorg/jsoup/nodes/Printer$Pretty;->nextNonBlank(Lorg/jsoup/nodes/Node;)Lorg/jsoup/nodes/Node;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/jsoup/nodes/Printer$Pretty;->shouldIndent(Lorg/jsoup/nodes/Node;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 84
    invoke-virtual {p0, p2}, Lorg/jsoup/nodes/Printer$Pretty;->indent(I)V

    .line 86
    :cond_0
    invoke-super {p0, p1, p2}, Lorg/jsoup/nodes/Printer;->addTail(Lorg/jsoup/nodes/Element;I)V

    .line 89
    iget-boolean v0, p0, Lorg/jsoup/nodes/Printer$Pretty;->preserveWhitespace:Z

    if-eqz v0, :cond_3

    iget-object v0, p1, Lorg/jsoup/nodes/Element;->tag:Lorg/jsoup/parser/Tag;

    sget v1, Lorg/jsoup/parser/Tag;->PreserveWhitespace:I

    invoke-virtual {v0, v1}, Lorg/jsoup/parser/Tag;->is(I)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 90
    invoke-virtual {p1}, Lorg/jsoup/nodes/Element;->parent()Lorg/jsoup/nodes/Element;

    move-result-object v0

    .local v0, "parent":Lorg/jsoup/nodes/Element;
    :goto_0
    if-eqz v0, :cond_2

    .line 91
    invoke-virtual {v0}, Lorg/jsoup/nodes/Element;->tag()Lorg/jsoup/parser/Tag;

    move-result-object v1

    invoke-virtual {v1}, Lorg/jsoup/parser/Tag;->preserveWhitespace()Z

    move-result v1

    if-eqz v1, :cond_1

    return-void

    .line 90
    :cond_1
    invoke-virtual {v0}, Lorg/jsoup/nodes/Element;->parent()Lorg/jsoup/nodes/Element;

    move-result-object v0

    goto :goto_0

    .line 93
    .end local v0    # "parent":Lorg/jsoup/nodes/Element;
    :cond_2
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/jsoup/nodes/Printer$Pretty;->preserveWhitespace:Z

    .line 95
    :cond_3
    return-void
.end method

.method addText(Lorg/jsoup/nodes/TextNode;II)V
    .locals 1
    .param p1, "node"    # Lorg/jsoup/nodes/TextNode;
    .param p2, "textOptions"    # I
    .param p3, "depth"    # I

    .line 106
    iget-boolean v0, p0, Lorg/jsoup/nodes/Printer$Pretty;->preserveWhitespace:Z

    if-nez v0, :cond_0

    .line 107
    or-int/lit8 p2, p2, 0x4

    .line 108
    invoke-virtual {p0, p1, p2}, Lorg/jsoup/nodes/Printer$Pretty;->textTrim(Lorg/jsoup/nodes/TextNode;I)I

    move-result p2

    .line 110
    invoke-virtual {p1}, Lorg/jsoup/nodes/TextNode;->isBlank()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p1, Lorg/jsoup/nodes/TextNode;->parentNode:Lorg/jsoup/nodes/Element;

    invoke-virtual {p0, v0}, Lorg/jsoup/nodes/Printer$Pretty;->isBlockEl(Lorg/jsoup/nodes/Node;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, p1}, Lorg/jsoup/nodes/Printer$Pretty;->shouldIndent(Lorg/jsoup/nodes/Node;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 111
    invoke-virtual {p0, p3}, Lorg/jsoup/nodes/Printer$Pretty;->indent(I)V

    .line 114
    :cond_0
    invoke-super {p0, p1, p2, p3}, Lorg/jsoup/nodes/Printer;->addText(Lorg/jsoup/nodes/TextNode;II)V

    .line 115
    return-void
.end method

.method isBlockEl(Lorg/jsoup/nodes/Node;)Z
    .locals 4
    .param p1, "node"    # Lorg/jsoup/nodes/Node;

    .line 159
    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 160
    :cond_0
    instance-of v1, p1, Lorg/jsoup/nodes/Element;

    if-eqz v1, :cond_4

    .line 161
    move-object v1, p1

    check-cast v1, Lorg/jsoup/nodes/Element;

    .line 162
    .local v1, "el":Lorg/jsoup/nodes/Element;
    const-string v2, "br"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Element;->nameIs(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    return v3

    .line 163
    :cond_1
    invoke-virtual {v1}, Lorg/jsoup/nodes/Element;->isBlock()Z

    move-result v2

    if-nez v2, :cond_2

    iget-object v2, v1, Lorg/jsoup/nodes/Element;->tag:Lorg/jsoup/parser/Tag;

    .line 164
    invoke-virtual {v2}, Lorg/jsoup/parser/Tag;->isKnownTag()Z

    move-result v2

    if-nez v2, :cond_3

    iget-object v2, v1, Lorg/jsoup/nodes/Element;->parentNode:Lorg/jsoup/nodes/Element;

    instance-of v2, v2, Lorg/jsoup/nodes/Document;

    if-nez v2, :cond_2

    invoke-static {v1}, Lorg/jsoup/nodes/Printer$Pretty;->hasChildBlocks(Lorg/jsoup/nodes/Element;)Z

    move-result v2

    if-eqz v2, :cond_3

    :cond_2
    move v0, v3

    .line 163
    :cond_3
    return v0

    .line 167
    .end local v1    # "el":Lorg/jsoup/nodes/Element;
    :cond_4
    return v0
.end method

.method shouldIndent(Lorg/jsoup/nodes/Node;)Z
    .locals 6
    .param p1, "node"    # Lorg/jsoup/nodes/Node;

    .line 141
    const/4 v0, 0x0

    if-eqz p1, :cond_7

    iget-object v1, p0, Lorg/jsoup/nodes/Printer$Pretty;->root:Lorg/jsoup/nodes/Node;

    if-eq p1, v1, :cond_7

    iget-boolean v1, p0, Lorg/jsoup/nodes/Printer$Pretty;->preserveWhitespace:Z

    if-nez v1, :cond_7

    invoke-static {p1}, Lorg/jsoup/nodes/Printer$Pretty;->isBlankText(Lorg/jsoup/nodes/Node;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_3

    .line 143
    :cond_0
    invoke-virtual {p0, p1}, Lorg/jsoup/nodes/Printer$Pretty;->isBlockEl(Lorg/jsoup/nodes/Node;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    .line 144
    return v2

    .line 146
    :cond_1
    invoke-static {p1}, Lorg/jsoup/nodes/Printer$Pretty;->previousNonblank(Lorg/jsoup/nodes/Node;)Lorg/jsoup/nodes/Node;

    move-result-object v1

    .line 147
    .local v1, "prevSib":Lorg/jsoup/nodes/Node;
    invoke-virtual {p0, v1}, Lorg/jsoup/nodes/Printer$Pretty;->isBlockEl(Lorg/jsoup/nodes/Node;)Z

    move-result v3

    if-eqz v3, :cond_2

    return v2

    .line 149
    :cond_2
    iget-object v3, p1, Lorg/jsoup/nodes/Node;->parentNode:Lorg/jsoup/nodes/Element;

    .line 150
    .local v3, "parent":Lorg/jsoup/nodes/Element;
    invoke-virtual {p0, v3}, Lorg/jsoup/nodes/Printer$Pretty;->isBlockEl(Lorg/jsoup/nodes/Node;)Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-virtual {v3}, Lorg/jsoup/nodes/Element;->tag()Lorg/jsoup/parser/Tag;

    move-result-object v4

    sget v5, Lorg/jsoup/parser/Tag;->InlineContainer:I

    invoke-virtual {v4, v5}, Lorg/jsoup/parser/Tag;->is(I)Z

    move-result v4

    if-nez v4, :cond_6

    invoke-static {v3}, Lorg/jsoup/nodes/Printer$Pretty;->hasNonTextNodes(Lorg/jsoup/nodes/Element;)Z

    move-result v4

    if-nez v4, :cond_3

    goto :goto_2

    .line 153
    :cond_3
    if-eqz v1, :cond_5

    instance-of v4, v1, Lorg/jsoup/nodes/TextNode;

    if-nez v4, :cond_4

    .line 155
    invoke-virtual {p0, v1}, Lorg/jsoup/nodes/Printer$Pretty;->isBlockEl(Lorg/jsoup/nodes/Node;)Z

    move-result v4

    if-nez v4, :cond_5

    instance-of v4, v1, Lorg/jsoup/nodes/Element;

    if-nez v4, :cond_4

    goto :goto_0

    :cond_4
    goto :goto_1

    :cond_5
    :goto_0
    move v0, v2

    .line 153
    :goto_1
    return v0

    .line 151
    :cond_6
    :goto_2
    return v0

    .line 142
    .end local v1    # "prevSib":Lorg/jsoup/nodes/Node;
    .end local v3    # "parent":Lorg/jsoup/nodes/Element;
    :cond_7
    :goto_3
    return v0
.end method

.method textTrim(Lorg/jsoup/nodes/TextNode;I)I
    .locals 4
    .param p1, "node"    # Lorg/jsoup/nodes/TextNode;
    .param p2, "options"    # I

    .line 118
    iget-object v0, p1, Lorg/jsoup/nodes/TextNode;->parentNode:Lorg/jsoup/nodes/Element;

    invoke-virtual {p0, v0}, Lorg/jsoup/nodes/Printer$Pretty;->isBlockEl(Lorg/jsoup/nodes/Node;)Z

    move-result v0

    if-nez v0, :cond_0

    return p2

    .line 119
    :cond_0
    invoke-virtual {p1}, Lorg/jsoup/nodes/TextNode;->previousSibling()Lorg/jsoup/nodes/Node;

    move-result-object v0

    .line 120
    .local v0, "prev":Lorg/jsoup/nodes/Node;
    invoke-virtual {p1}, Lorg/jsoup/nodes/TextNode;->nextSibling()Lorg/jsoup/nodes/Node;

    move-result-object v1

    .line 123
    .local v1, "next":Lorg/jsoup/nodes/Node;
    instance-of v2, v0, Lorg/jsoup/nodes/Element;

    if-eqz v2, :cond_1

    invoke-virtual {p0, v0}, Lorg/jsoup/nodes/Printer$Pretty;->isBlockEl(Lorg/jsoup/nodes/Node;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 125
    :cond_1
    if-eqz v0, :cond_2

    instance-of v2, v0, Lorg/jsoup/nodes/TextNode;

    if-nez v2, :cond_3

    invoke-virtual {p0, v0}, Lorg/jsoup/nodes/Printer$Pretty;->shouldIndent(Lorg/jsoup/nodes/Node;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 126
    :cond_2
    or-int/lit8 p2, p2, 0x8

    .line 129
    :cond_3
    if-eqz v1, :cond_5

    instance-of v2, v1, Lorg/jsoup/nodes/TextNode;

    if-nez v2, :cond_4

    invoke-virtual {p0, v1}, Lorg/jsoup/nodes/Printer$Pretty;->shouldIndent(Lorg/jsoup/nodes/Node;)Z

    move-result v2

    if-eqz v2, :cond_4

    goto :goto_0

    .line 132
    :cond_4
    invoke-static {v1}, Lorg/jsoup/nodes/Printer$Pretty;->nextNonBlank(Lorg/jsoup/nodes/Node;)Lorg/jsoup/nodes/Node;

    move-result-object v1

    .line 133
    instance-of v2, v1, Lorg/jsoup/nodes/TextNode;

    if-eqz v2, :cond_6

    invoke-virtual {v1}, Lorg/jsoup/nodes/Node;->nodeValue()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/lang/String;->codePointAt(I)I

    move-result v2

    invoke-static {v2}, Lorg/jsoup/internal/StringUtil;->isWhitespace(I)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 134
    or-int/lit8 p2, p2, 0x10

    goto :goto_1

    .line 130
    :cond_5
    :goto_0
    or-int/lit8 p2, p2, 0x10

    .line 137
    :cond_6
    :goto_1
    return p2
.end method
