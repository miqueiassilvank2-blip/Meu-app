.class public final Lorg/jsoup/select/Evaluator$IsEmpty;
.super Lorg/jsoup/select/Evaluator;
.source "Evaluator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jsoup/select/Evaluator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "IsEmpty"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 780
    invoke-direct {p0}, Lorg/jsoup/select/Evaluator;-><init>()V

    return-void
.end method


# virtual methods
.method public matches(Lorg/jsoup/nodes/Element;Lorg/jsoup/nodes/Element;)Z
    .locals 3
    .param p1, "root"    # Lorg/jsoup/nodes/Element;
    .param p2, "el"    # Lorg/jsoup/nodes/Element;

    .line 783
    invoke-virtual {p2}, Lorg/jsoup/nodes/Element;->firstChild()Lorg/jsoup/nodes/Node;

    move-result-object v0

    .local v0, "n":Lorg/jsoup/nodes/Node;
    :goto_0
    if-eqz v0, :cond_2

    .line 784
    instance-of v1, v0, Lorg/jsoup/nodes/TextNode;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 785
    move-object v1, v0

    check-cast v1, Lorg/jsoup/nodes/TextNode;

    invoke-virtual {v1}, Lorg/jsoup/nodes/TextNode;->isBlank()Z

    move-result v1

    if-nez v1, :cond_1

    .line 786
    return v2

    .line 787
    :cond_0
    instance-of v1, v0, Lorg/jsoup/nodes/Comment;

    if-nez v1, :cond_1

    instance-of v1, v0, Lorg/jsoup/nodes/XmlDeclaration;

    if-nez v1, :cond_1

    instance-of v1, v0, Lorg/jsoup/nodes/DocumentType;

    if-nez v1, :cond_1

    .line 788
    return v2

    .line 783
    :cond_1
    invoke-virtual {v0}, Lorg/jsoup/nodes/Node;->nextSibling()Lorg/jsoup/nodes/Node;

    move-result-object v0

    goto :goto_0

    .line 790
    .end local v0    # "n":Lorg/jsoup/nodes/Node;
    :cond_2
    const/4 v0, 0x1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 795
    const-string v0, ":empty"

    return-object v0
.end method
