.class public Lorg/jsoup/helper/W3CDom$W3CBuilder;
.super Ljava/lang/Object;
.source "W3CDom.java"

# interfaces
.implements Lorg/jsoup/select/NodeVisitor;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jsoup/helper/W3CDom;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xc
    name = "W3CBuilder"
.end annotation


# static fields
.field private static final undefinedNs:Ljava/lang/String; = "undefined"


# instance fields
.field private final contextElement:Lorg/jsoup/nodes/Element;

.field private dest:Lorg/w3c/dom/Node;

.field private final doc:Lorg/w3c/dom/Document;

.field private namespaceAware:Z

.field private syntax:Lorg/jsoup/nodes/Document$OutputSettings$Syntax;


# direct methods
.method public constructor <init>(Lorg/w3c/dom/Document;)V
    .locals 1
    .param p1, "doc"    # Lorg/w3c/dom/Document;

    .line 351
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 346
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/jsoup/helper/W3CDom$W3CBuilder;->namespaceAware:Z

    .line 348
    sget-object v0, Lorg/jsoup/nodes/Document$OutputSettings$Syntax;->xml:Lorg/jsoup/nodes/Document$OutputSettings$Syntax;

    iput-object v0, p0, Lorg/jsoup/helper/W3CDom$W3CBuilder;->syntax:Lorg/jsoup/nodes/Document$OutputSettings$Syntax;

    .line 352
    iput-object p1, p0, Lorg/jsoup/helper/W3CDom$W3CBuilder;->doc:Lorg/w3c/dom/Document;

    .line 353
    iput-object p1, p0, Lorg/jsoup/helper/W3CDom$W3CBuilder;->dest:Lorg/w3c/dom/Node;

    .line 354
    const-string v0, "jsoupContextSource"

    invoke-interface {p1, v0}, Lorg/w3c/dom/Document;->getUserData(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jsoup/nodes/Element;

    iput-object v0, p0, Lorg/jsoup/helper/W3CDom$W3CBuilder;->contextElement:Lorg/jsoup/nodes/Element;

    .line 355
    return-void
.end method

.method static synthetic access$002(Lorg/jsoup/helper/W3CDom$W3CBuilder;Z)Z
    .locals 0
    .param p0, "x0"    # Lorg/jsoup/helper/W3CDom$W3CBuilder;
    .param p1, "x1"    # Z

    .line 344
    iput-boolean p1, p0, Lorg/jsoup/helper/W3CDom$W3CBuilder;->namespaceAware:Z

    return p1
.end method

.method static synthetic access$102(Lorg/jsoup/helper/W3CDom$W3CBuilder;Lorg/jsoup/nodes/Document$OutputSettings$Syntax;)Lorg/jsoup/nodes/Document$OutputSettings$Syntax;
    .locals 0
    .param p0, "x0"    # Lorg/jsoup/helper/W3CDom$W3CBuilder;
    .param p1, "x1"    # Lorg/jsoup/nodes/Document$OutputSettings$Syntax;

    .line 344
    iput-object p1, p0, Lorg/jsoup/helper/W3CDom$W3CBuilder;->syntax:Lorg/jsoup/nodes/Document$OutputSettings$Syntax;

    return-object p1
.end method

.method private append(Lorg/w3c/dom/Node;Lorg/jsoup/nodes/Node;)V
    .locals 2
    .param p1, "append"    # Lorg/w3c/dom/Node;
    .param p2, "source"    # Lorg/jsoup/nodes/Node;

    .line 394
    const-string v0, "jsoupSource"

    const/4 v1, 0x0

    invoke-interface {p1, v0, p2, v1}, Lorg/w3c/dom/Node;->setUserData(Ljava/lang/String;Ljava/lang/Object;Lorg/w3c/dom/UserDataHandler;)Ljava/lang/Object;

    .line 395
    iget-object v0, p0, Lorg/jsoup/helper/W3CDom$W3CBuilder;->dest:Lorg/w3c/dom/Node;

    invoke-interface {v0, p1}, Lorg/w3c/dom/Node;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 396
    return-void
.end method

.method private copyAttributes(Lorg/jsoup/nodes/Element;Lorg/w3c/dom/Element;)V
    .locals 5
    .param p1, "jEl"    # Lorg/jsoup/nodes/Element;
    .param p2, "wEl"    # Lorg/w3c/dom/Element;

    .line 406
    invoke-virtual {p1}, Lorg/jsoup/nodes/Element;->attributes()Lorg/jsoup/nodes/Attributes;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jsoup/nodes/Attributes;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jsoup/nodes/Attribute;

    .line 408
    .local v1, "attribute":Lorg/jsoup/nodes/Attribute;
    :try_start_0
    iget-object v2, p0, Lorg/jsoup/helper/W3CDom$W3CBuilder;->syntax:Lorg/jsoup/nodes/Document$OutputSettings$Syntax;

    invoke-direct {p0, p1, p2, v1, v2}, Lorg/jsoup/helper/W3CDom$W3CBuilder;->setAttribute(Lorg/jsoup/nodes/Element;Lorg/w3c/dom/Element;Lorg/jsoup/nodes/Attribute;Lorg/jsoup/nodes/Document$OutputSettings$Syntax;)V
    :try_end_0
    .catch Lorg/w3c/dom/DOMException; {:try_start_0 .. :try_end_0} :catch_0

    .line 412
    goto :goto_1

    .line 409
    :catch_0
    move-exception v2

    .line 410
    .local v2, "e":Lorg/w3c/dom/DOMException;
    iget-object v3, p0, Lorg/jsoup/helper/W3CDom$W3CBuilder;->syntax:Lorg/jsoup/nodes/Document$OutputSettings$Syntax;

    sget-object v4, Lorg/jsoup/nodes/Document$OutputSettings$Syntax;->xml:Lorg/jsoup/nodes/Document$OutputSettings$Syntax;

    if-eq v3, v4, :cond_0

    .line 411
    sget-object v3, Lorg/jsoup/nodes/Document$OutputSettings$Syntax;->xml:Lorg/jsoup/nodes/Document$OutputSettings$Syntax;

    invoke-direct {p0, p1, p2, v1, v3}, Lorg/jsoup/helper/W3CDom$W3CBuilder;->setAttribute(Lorg/jsoup/nodes/Element;Lorg/w3c/dom/Element;Lorg/jsoup/nodes/Attribute;Lorg/jsoup/nodes/Document$OutputSettings$Syntax;)V

    .line 413
    .end local v1    # "attribute":Lorg/jsoup/nodes/Attribute;
    .end local v2    # "e":Lorg/w3c/dom/DOMException;
    :cond_0
    :goto_1
    goto :goto_0

    .line 414
    :cond_1
    return-void
.end method

.method private maybeAddUndeclaredNs(Ljava/lang/String;Ljava/lang/String;Lorg/jsoup/nodes/Element;Lorg/w3c/dom/Element;)V
    .locals 7
    .param p1, "namespace"    # Ljava/lang/String;
    .param p2, "attrKey"    # Ljava/lang/String;
    .param p3, "jEl"    # Lorg/jsoup/nodes/Element;
    .param p4, "wEl"    # Lorg/w3c/dom/Element;

    .line 436
    iget-boolean v0, p0, Lorg/jsoup/helper/W3CDom$W3CBuilder;->namespaceAware:Z

    if-eqz v0, :cond_5

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 437
    :cond_0
    const/16 v0, 0x3a

    invoke-virtual {p2, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 438
    .local v0, "pos":I
    const/4 v1, -0x1

    if-eq v0, v1, :cond_4

    .line 439
    const/4 v1, 0x0

    invoke-virtual {p2, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 440
    .local v1, "prefix":Ljava/lang/String;
    const-string v2, "xmlns"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    return-void

    .line 441
    :cond_1
    invoke-virtual {p3}, Lorg/jsoup/nodes/Element;->ownerDocument()Lorg/jsoup/nodes/Document;

    move-result-object v2

    .line 442
    .local v2, "doc":Lorg/jsoup/nodes/Document;
    const-string v3, "xmlns:"

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Lorg/jsoup/nodes/Document;->parser()Lorg/jsoup/parser/Parser;

    move-result-object v4

    invoke-virtual {v4}, Lorg/jsoup/parser/Parser;->getTreeBuilder()Lorg/jsoup/parser/TreeBuilder;

    move-result-object v4

    instance-of v4, v4, Lorg/jsoup/parser/HtmlTreeBuilder;

    if-eqz v4, :cond_3

    .line 444
    move-object v4, p3

    .local v4, "el":Lorg/jsoup/nodes/Element;
    :goto_0
    if-eqz v4, :cond_3

    .line 445
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 446
    .local v5, "ns":Ljava/lang/String;
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_2

    .line 447
    move-object p1, v5

    .line 449
    invoke-virtual {p3, p2}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p4, p1, p2, v3}, Lorg/w3c/dom/Element;->setAttributeNS(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 450
    return-void

    .line 444
    .end local v5    # "ns":Ljava/lang/String;
    :cond_2
    invoke-virtual {v4}, Lorg/jsoup/nodes/Element;->parent()Lorg/jsoup/nodes/Element;

    move-result-object v4

    goto :goto_0

    .line 456
    .end local v4    # "el":Lorg/jsoup/nodes/Element;
    :cond_3
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "undefined"

    invoke-interface {p4, v3, v4}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 458
    .end local v1    # "prefix":Ljava/lang/String;
    .end local v2    # "doc":Lorg/jsoup/nodes/Document;
    :cond_4
    return-void

    .line 436
    .end local v0    # "pos":I
    :cond_5
    :goto_1
    return-void
.end method

.method private setAttribute(Lorg/jsoup/nodes/Element;Lorg/w3c/dom/Element;Lorg/jsoup/nodes/Attribute;Lorg/jsoup/nodes/Document$OutputSettings$Syntax;)V
    .locals 3
    .param p1, "jEl"    # Lorg/jsoup/nodes/Element;
    .param p2, "wEl"    # Lorg/w3c/dom/Element;
    .param p3, "attribute"    # Lorg/jsoup/nodes/Attribute;
    .param p4, "syntax"    # Lorg/jsoup/nodes/Document$OutputSettings$Syntax;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/w3c/dom/DOMException;
        }
    .end annotation

    .line 417
    invoke-virtual {p3}, Lorg/jsoup/nodes/Attribute;->getKey()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p4}, Lorg/jsoup/nodes/Attribute;->getValidKey(Ljava/lang/String;Lorg/jsoup/nodes/Document$OutputSettings$Syntax;)Ljava/lang/String;

    move-result-object v0

    .line 418
    .local v0, "key":Ljava/lang/String;
    if-eqz v0, :cond_1

    .line 419
    invoke-virtual {p3}, Lorg/jsoup/nodes/Attribute;->namespace()Ljava/lang/String;

    move-result-object v1

    .line 420
    .local v1, "namespace":Ljava/lang/String;
    iget-boolean v2, p0, Lorg/jsoup/helper/W3CDom$W3CBuilder;->namespaceAware:Z

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    .line 421
    invoke-virtual {p3}, Lorg/jsoup/nodes/Attribute;->getValue()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p2, v1, v0, v2}, Lorg/w3c/dom/Element;->setAttributeNS(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 423
    :cond_0
    invoke-virtual {p3}, Lorg/jsoup/nodes/Attribute;->getValue()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p2, v0, v2}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 424
    :goto_0
    invoke-direct {p0, v1, v0, p1, p2}, Lorg/jsoup/helper/W3CDom$W3CBuilder;->maybeAddUndeclaredNs(Ljava/lang/String;Ljava/lang/String;Lorg/jsoup/nodes/Element;Lorg/w3c/dom/Element;)V

    .line 426
    .end local v1    # "namespace":Ljava/lang/String;
    :cond_1
    return-void
.end method


# virtual methods
.method public head(Lorg/jsoup/nodes/Node;I)V
    .locals 8
    .param p1, "source"    # Lorg/jsoup/nodes/Node;
    .param p2, "depth"    # I

    .line 359
    instance-of v0, p1, Lorg/jsoup/nodes/Element;

    if-eqz v0, :cond_3

    .line 360
    move-object v0, p1

    check-cast v0, Lorg/jsoup/nodes/Element;

    .line 361
    .local v0, "sourceEl":Lorg/jsoup/nodes/Element;
    iget-boolean v1, p0, Lorg/jsoup/helper/W3CDom$W3CBuilder;->namespaceAware:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lorg/jsoup/nodes/Element;->tag()Lorg/jsoup/parser/Tag;

    move-result-object v1

    invoke-virtual {v1}, Lorg/jsoup/parser/Tag;->namespace()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v2

    .line 362
    .local v1, "namespace":Ljava/lang/String;
    :goto_0
    invoke-virtual {v0}, Lorg/jsoup/nodes/Element;->tagName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lorg/jsoup/internal/Normalizer;->xmlSafeTagName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 365
    .local v3, "tagName":Ljava/lang/String;
    if-nez v1, :cond_1

    :try_start_0
    const-string v4, ":"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    const-string v4, ""

    goto :goto_1

    .line 372
    :catch_0
    move-exception v2

    goto :goto_2

    .line 365
    :cond_1
    move-object v4, v1

    .line 366
    .local v4, "imputedNamespace":Ljava/lang/String;
    :goto_1
    iget-object v5, p0, Lorg/jsoup/helper/W3CDom$W3CBuilder;->doc:Lorg/w3c/dom/Document;

    invoke-interface {v5, v4, v3}, Lorg/w3c/dom/Document;->createElementNS(Ljava/lang/String;Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v5

    .line 367
    .local v5, "el":Lorg/w3c/dom/Element;
    invoke-direct {p0, v0, v5}, Lorg/jsoup/helper/W3CDom$W3CBuilder;->copyAttributes(Lorg/jsoup/nodes/Element;Lorg/w3c/dom/Element;)V

    .line 368
    invoke-direct {p0, v5, v0}, Lorg/jsoup/helper/W3CDom$W3CBuilder;->append(Lorg/w3c/dom/Node;Lorg/jsoup/nodes/Node;)V

    .line 369
    iget-object v6, p0, Lorg/jsoup/helper/W3CDom$W3CBuilder;->contextElement:Lorg/jsoup/nodes/Element;

    if-ne v0, v6, :cond_2

    .line 370
    iget-object v6, p0, Lorg/jsoup/helper/W3CDom$W3CBuilder;->doc:Lorg/w3c/dom/Document;

    const-string v7, "jsoupContextNode"

    invoke-interface {v6, v7, v5, v2}, Lorg/w3c/dom/Document;->setUserData(Ljava/lang/String;Ljava/lang/Object;Lorg/w3c/dom/UserDataHandler;)Ljava/lang/Object;

    .line 371
    :cond_2
    iput-object v5, p0, Lorg/jsoup/helper/W3CDom$W3CBuilder;->dest:Lorg/w3c/dom/Node;
    :try_end_0
    .catch Lorg/w3c/dom/DOMException; {:try_start_0 .. :try_end_0} :catch_0

    .line 375
    .end local v4    # "imputedNamespace":Ljava/lang/String;
    .end local v5    # "el":Lorg/w3c/dom/Element;
    goto :goto_3

    .line 374
    .local v2, "e":Lorg/w3c/dom/DOMException;
    :goto_2
    iget-object v4, p0, Lorg/jsoup/helper/W3CDom$W3CBuilder;->doc:Lorg/w3c/dom/Document;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "<"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ">"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5}, Lorg/w3c/dom/Document;->createTextNode(Ljava/lang/String;)Lorg/w3c/dom/Text;

    move-result-object v4

    invoke-direct {p0, v4, v0}, Lorg/jsoup/helper/W3CDom$W3CBuilder;->append(Lorg/w3c/dom/Node;Lorg/jsoup/nodes/Node;)V

    .line 376
    .end local v0    # "sourceEl":Lorg/jsoup/nodes/Element;
    .end local v1    # "namespace":Ljava/lang/String;
    .end local v2    # "e":Lorg/w3c/dom/DOMException;
    .end local v3    # "tagName":Ljava/lang/String;
    :goto_3
    goto :goto_5

    :cond_3
    instance-of v0, p1, Lorg/jsoup/nodes/TextNode;

    if-eqz v0, :cond_4

    .line 377
    move-object v0, p1

    check-cast v0, Lorg/jsoup/nodes/TextNode;

    .line 378
    .local v0, "sourceText":Lorg/jsoup/nodes/TextNode;
    iget-object v1, p0, Lorg/jsoup/helper/W3CDom$W3CBuilder;->doc:Lorg/w3c/dom/Document;

    invoke-virtual {v0}, Lorg/jsoup/nodes/TextNode;->getWholeText()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Lorg/w3c/dom/Document;->createTextNode(Ljava/lang/String;)Lorg/w3c/dom/Text;

    move-result-object v1

    .line 379
    .local v1, "text":Lorg/w3c/dom/Text;
    invoke-direct {p0, v1, v0}, Lorg/jsoup/helper/W3CDom$W3CBuilder;->append(Lorg/w3c/dom/Node;Lorg/jsoup/nodes/Node;)V

    .line 380
    .end local v0    # "sourceText":Lorg/jsoup/nodes/TextNode;
    .end local v1    # "text":Lorg/w3c/dom/Text;
    goto :goto_5

    :cond_4
    instance-of v0, p1, Lorg/jsoup/nodes/Comment;

    if-eqz v0, :cond_5

    .line 381
    move-object v0, p1

    check-cast v0, Lorg/jsoup/nodes/Comment;

    .line 382
    .local v0, "sourceComment":Lorg/jsoup/nodes/Comment;
    iget-object v1, p0, Lorg/jsoup/helper/W3CDom$W3CBuilder;->doc:Lorg/w3c/dom/Document;

    invoke-virtual {v0}, Lorg/jsoup/nodes/Comment;->getData()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Lorg/w3c/dom/Document;->createComment(Ljava/lang/String;)Lorg/w3c/dom/Comment;

    move-result-object v1

    .line 383
    .local v1, "comment":Lorg/w3c/dom/Comment;
    invoke-direct {p0, v1, v0}, Lorg/jsoup/helper/W3CDom$W3CBuilder;->append(Lorg/w3c/dom/Node;Lorg/jsoup/nodes/Node;)V

    .end local v0    # "sourceComment":Lorg/jsoup/nodes/Comment;
    .end local v1    # "comment":Lorg/w3c/dom/Comment;
    goto :goto_4

    .line 384
    :cond_5
    instance-of v0, p1, Lorg/jsoup/nodes/DataNode;

    if-eqz v0, :cond_6

    .line 385
    move-object v0, p1

    check-cast v0, Lorg/jsoup/nodes/DataNode;

    .line 386
    .local v0, "sourceData":Lorg/jsoup/nodes/DataNode;
    iget-object v1, p0, Lorg/jsoup/helper/W3CDom$W3CBuilder;->doc:Lorg/w3c/dom/Document;

    invoke-virtual {v0}, Lorg/jsoup/nodes/DataNode;->getWholeData()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Lorg/w3c/dom/Document;->createTextNode(Ljava/lang/String;)Lorg/w3c/dom/Text;

    move-result-object v1

    .line 387
    .local v1, "node":Lorg/w3c/dom/Text;
    invoke-direct {p0, v1, v0}, Lorg/jsoup/helper/W3CDom$W3CBuilder;->append(Lorg/w3c/dom/Node;Lorg/jsoup/nodes/Node;)V

    goto :goto_5

    .line 384
    .end local v0    # "sourceData":Lorg/jsoup/nodes/DataNode;
    .end local v1    # "node":Lorg/w3c/dom/Text;
    :cond_6
    :goto_4
    nop

    .line 391
    :goto_5
    return-void
.end method

.method public tail(Lorg/jsoup/nodes/Node;I)V
    .locals 1
    .param p1, "source"    # Lorg/jsoup/nodes/Node;
    .param p2, "depth"    # I

    .line 400
    instance-of v0, p1, Lorg/jsoup/nodes/Element;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/jsoup/helper/W3CDom$W3CBuilder;->dest:Lorg/w3c/dom/Node;

    invoke-interface {v0}, Lorg/w3c/dom/Node;->getParentNode()Lorg/w3c/dom/Node;

    move-result-object v0

    instance-of v0, v0, Lorg/w3c/dom/Element;

    if-eqz v0, :cond_0

    .line 401
    iget-object v0, p0, Lorg/jsoup/helper/W3CDom$W3CBuilder;->dest:Lorg/w3c/dom/Node;

    invoke-interface {v0}, Lorg/w3c/dom/Node;->getParentNode()Lorg/w3c/dom/Node;

    move-result-object v0

    iput-object v0, p0, Lorg/jsoup/helper/W3CDom$W3CBuilder;->dest:Lorg/w3c/dom/Node;

    .line 403
    :cond_0
    return-void
.end method
