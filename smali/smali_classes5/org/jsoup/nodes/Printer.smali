.class Lorg/jsoup/nodes/Printer;
.super Ljava/lang/Object;
.source "Printer.java"

# interfaces
.implements Lorg/jsoup/select/NodeVisitor;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jsoup/nodes/Printer$Outline;,
        Lorg/jsoup/nodes/Printer$Pretty;
    }
.end annotation


# instance fields
.field final accum:Lorg/jsoup/internal/QuietAppendable;

.field final root:Lorg/jsoup/nodes/Node;

.field final settings:Lorg/jsoup/nodes/Document$OutputSettings;


# direct methods
.method constructor <init>(Lorg/jsoup/nodes/Node;Lorg/jsoup/internal/QuietAppendable;Lorg/jsoup/nodes/Document$OutputSettings;)V
    .locals 0
    .param p1, "root"    # Lorg/jsoup/nodes/Node;
    .param p2, "accum"    # Lorg/jsoup/internal/QuietAppendable;
    .param p3, "settings"    # Lorg/jsoup/nodes/Document$OutputSettings;

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    iput-object p1, p0, Lorg/jsoup/nodes/Printer;->root:Lorg/jsoup/nodes/Node;

    .line 18
    iput-object p2, p0, Lorg/jsoup/nodes/Printer;->accum:Lorg/jsoup/internal/QuietAppendable;

    .line 19
    iput-object p3, p0, Lorg/jsoup/nodes/Printer;->settings:Lorg/jsoup/nodes/Document$OutputSettings;

    .line 20
    return-void
.end method

.method static printerFor(Lorg/jsoup/nodes/Node;Lorg/jsoup/internal/QuietAppendable;)Lorg/jsoup/nodes/Printer;
    .locals 2
    .param p0, "root"    # Lorg/jsoup/nodes/Node;
    .param p1, "accum"    # Lorg/jsoup/internal/QuietAppendable;

    .line 236
    invoke-static {p0}, Lorg/jsoup/nodes/NodeUtils;->outputSettings(Lorg/jsoup/nodes/Node;)Lorg/jsoup/nodes/Document$OutputSettings;

    move-result-object v0

    .line 237
    .local v0, "settings":Lorg/jsoup/nodes/Document$OutputSettings;
    invoke-virtual {v0}, Lorg/jsoup/nodes/Document$OutputSettings;->outline()Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Lorg/jsoup/nodes/Printer$Outline;

    invoke-direct {v1, p0, p1, v0}, Lorg/jsoup/nodes/Printer$Outline;-><init>(Lorg/jsoup/nodes/Node;Lorg/jsoup/internal/QuietAppendable;Lorg/jsoup/nodes/Document$OutputSettings;)V

    return-object v1

    .line 238
    :cond_0
    invoke-virtual {v0}, Lorg/jsoup/nodes/Document$OutputSettings;->prettyPrint()Z

    move-result v1

    if-eqz v1, :cond_1

    new-instance v1, Lorg/jsoup/nodes/Printer$Pretty;

    invoke-direct {v1, p0, p1, v0}, Lorg/jsoup/nodes/Printer$Pretty;-><init>(Lorg/jsoup/nodes/Node;Lorg/jsoup/internal/QuietAppendable;Lorg/jsoup/nodes/Document$OutputSettings;)V

    return-object v1

    .line 239
    :cond_1
    new-instance v1, Lorg/jsoup/nodes/Printer;

    invoke-direct {v1, p0, p1, v0}, Lorg/jsoup/nodes/Printer;-><init>(Lorg/jsoup/nodes/Node;Lorg/jsoup/internal/QuietAppendable;Lorg/jsoup/nodes/Document$OutputSettings;)V

    return-object v1
.end method


# virtual methods
.method addHead(Lorg/jsoup/nodes/Element;I)V
    .locals 2
    .param p1, "el"    # Lorg/jsoup/nodes/Element;
    .param p2, "depth"    # I

    .line 23
    iget-object v0, p0, Lorg/jsoup/nodes/Printer;->accum:Lorg/jsoup/internal/QuietAppendable;

    iget-object v1, p0, Lorg/jsoup/nodes/Printer;->settings:Lorg/jsoup/nodes/Document$OutputSettings;

    invoke-virtual {p1, v0, v1}, Lorg/jsoup/nodes/Element;->outerHtmlHead(Lorg/jsoup/internal/QuietAppendable;Lorg/jsoup/nodes/Document$OutputSettings;)V

    .line 24
    return-void
.end method

.method addNode(Lorg/jsoup/nodes/LeafNode;I)V
    .locals 2
    .param p1, "node"    # Lorg/jsoup/nodes/LeafNode;
    .param p2, "depth"    # I

    .line 36
    iget-object v0, p0, Lorg/jsoup/nodes/Printer;->accum:Lorg/jsoup/internal/QuietAppendable;

    iget-object v1, p0, Lorg/jsoup/nodes/Printer;->settings:Lorg/jsoup/nodes/Document$OutputSettings;

    invoke-virtual {p1, v0, v1}, Lorg/jsoup/nodes/LeafNode;->outerHtmlHead(Lorg/jsoup/internal/QuietAppendable;Lorg/jsoup/nodes/Document$OutputSettings;)V

    .line 37
    return-void
.end method

.method addTail(Lorg/jsoup/nodes/Element;I)V
    .locals 2
    .param p1, "el"    # Lorg/jsoup/nodes/Element;
    .param p2, "depth"    # I

    .line 27
    iget-object v0, p0, Lorg/jsoup/nodes/Printer;->accum:Lorg/jsoup/internal/QuietAppendable;

    iget-object v1, p0, Lorg/jsoup/nodes/Printer;->settings:Lorg/jsoup/nodes/Document$OutputSettings;

    invoke-virtual {p1, v0, v1}, Lorg/jsoup/nodes/Element;->outerHtmlTail(Lorg/jsoup/internal/QuietAppendable;Lorg/jsoup/nodes/Document$OutputSettings;)V

    .line 28
    return-void
.end method

.method addText(Lorg/jsoup/nodes/TextNode;II)V
    .locals 4
    .param p1, "textNode"    # Lorg/jsoup/nodes/TextNode;
    .param p2, "textOptions"    # I
    .param p3, "depth"    # I

    .line 31
    or-int/lit8 v0, p2, 0x1

    .line 32
    .local v0, "options":I
    iget-object v1, p0, Lorg/jsoup/nodes/Printer;->accum:Lorg/jsoup/internal/QuietAppendable;

    invoke-virtual {p1}, Lorg/jsoup/nodes/TextNode;->coreValue()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lorg/jsoup/nodes/Printer;->settings:Lorg/jsoup/nodes/Document$OutputSettings;

    invoke-static {v1, v2, v3, v0}, Lorg/jsoup/nodes/Entities;->escape(Lorg/jsoup/internal/QuietAppendable;Ljava/lang/String;Lorg/jsoup/nodes/Document$OutputSettings;I)V

    .line 33
    return-void
.end method

.method public head(Lorg/jsoup/nodes/Node;I)V
    .locals 2
    .param p1, "node"    # Lorg/jsoup/nodes/Node;
    .param p2, "depth"    # I

    .line 45
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lorg/jsoup/nodes/TextNode;

    if-ne v0, v1, :cond_0

    move-object v0, p1

    check-cast v0, Lorg/jsoup/nodes/TextNode;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1, p2}, Lorg/jsoup/nodes/Printer;->addText(Lorg/jsoup/nodes/TextNode;II)V

    goto :goto_0

    .line 46
    :cond_0
    instance-of v0, p1, Lorg/jsoup/nodes/Element;

    if-eqz v0, :cond_1

    move-object v0, p1

    check-cast v0, Lorg/jsoup/nodes/Element;

    invoke-virtual {p0, v0, p2}, Lorg/jsoup/nodes/Printer;->addHead(Lorg/jsoup/nodes/Element;I)V

    goto :goto_0

    .line 47
    :cond_1
    move-object v0, p1

    check-cast v0, Lorg/jsoup/nodes/LeafNode;

    invoke-virtual {p0, v0, p2}, Lorg/jsoup/nodes/Printer;->addNode(Lorg/jsoup/nodes/LeafNode;I)V

    .line 48
    :goto_0
    return-void
.end method

.method indent(I)V
    .locals 3
    .param p1, "depth"    # I

    .line 40
    iget-object v0, p0, Lorg/jsoup/nodes/Printer;->accum:Lorg/jsoup/internal/QuietAppendable;

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Lorg/jsoup/internal/QuietAppendable;->append(C)Lorg/jsoup/internal/QuietAppendable;

    move-result-object v0

    iget-object v1, p0, Lorg/jsoup/nodes/Printer;->settings:Lorg/jsoup/nodes/Document$OutputSettings;

    invoke-virtual {v1}, Lorg/jsoup/nodes/Document$OutputSettings;->indentAmount()I

    move-result v1

    mul-int/2addr v1, p1

    iget-object v2, p0, Lorg/jsoup/nodes/Printer;->settings:Lorg/jsoup/nodes/Document$OutputSettings;

    invoke-virtual {v2}, Lorg/jsoup/nodes/Document$OutputSettings;->maxPaddingWidth()I

    move-result v2

    invoke-static {v1, v2}, Lorg/jsoup/internal/StringUtil;->padding(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/jsoup/internal/QuietAppendable;->append(Ljava/lang/CharSequence;)Lorg/jsoup/internal/QuietAppendable;

    .line 41
    return-void
.end method

.method public tail(Lorg/jsoup/nodes/Node;I)V
    .locals 1
    .param p1, "node"    # Lorg/jsoup/nodes/Node;
    .param p2, "depth"    # I

    .line 52
    instance-of v0, p1, Lorg/jsoup/nodes/Element;

    if-eqz v0, :cond_0

    .line 53
    move-object v0, p1

    check-cast v0, Lorg/jsoup/nodes/Element;

    invoke-virtual {p0, v0, p2}, Lorg/jsoup/nodes/Printer;->addTail(Lorg/jsoup/nodes/Element;I)V

    .line 55
    :cond_0
    return-void
.end method
