.class public Lorg/mozilla/javascript/ast/ComputedPropertyKey;
.super Lorg/mozilla/javascript/ast/AstNode;
.source "ComputedPropertyKey.java"


# instance fields
.field private expression:Lorg/mozilla/javascript/ast/AstNode;


# direct methods
.method public constructor <init>(II)V
    .locals 1
    .param p1, "pos"    # I
    .param p2, "len"    # I

    .line 21
    invoke-direct {p0, p1, p2}, Lorg/mozilla/javascript/ast/AstNode;-><init>(II)V

    .line 17
    const/16 v0, 0x8e

    iput v0, p0, Lorg/mozilla/javascript/ast/ComputedPropertyKey;->type:I

    .line 22
    return-void
.end method


# virtual methods
.method public getExpression()Lorg/mozilla/javascript/ast/AstNode;
    .locals 1

    .line 25
    iget-object v0, p0, Lorg/mozilla/javascript/ast/ComputedPropertyKey;->expression:Lorg/mozilla/javascript/ast/AstNode;

    return-object v0
.end method

.method public hasSideEffects()Z
    .locals 1

    .line 36
    iget-object v0, p0, Lorg/mozilla/javascript/ast/ComputedPropertyKey;->expression:Lorg/mozilla/javascript/ast/AstNode;

    if-nez v0, :cond_0

    invoke-static {}, Lorg/mozilla/javascript/ast/ComputedPropertyKey;->codeBug()Ljava/lang/RuntimeException;

    .line 37
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/ast/ComputedPropertyKey;->expression:Lorg/mozilla/javascript/ast/AstNode;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/AstNode;->hasSideEffects()Z

    move-result v0

    return v0
.end method

.method public setExpression(Lorg/mozilla/javascript/ast/AstNode;)V
    .locals 0
    .param p1, "expression"    # Lorg/mozilla/javascript/ast/AstNode;

    .line 29
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/ast/ComputedPropertyKey;->assertNotNull(Ljava/lang/Object;)V

    .line 30
    iput-object p1, p0, Lorg/mozilla/javascript/ast/ComputedPropertyKey;->expression:Lorg/mozilla/javascript/ast/AstNode;

    .line 31
    invoke-virtual {p1, p0}, Lorg/mozilla/javascript/ast/AstNode;->setParent(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 32
    return-void
.end method

.method public toSource(I)Ljava/lang/String;
    .locals 3
    .param p1, "depth"    # I

    .line 42
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/ast/ComputedPropertyKey;->makeIndent(I)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/javascript/ast/ComputedPropertyKey;->expression:Lorg/mozilla/javascript/ast/AstNode;

    invoke-virtual {v1, p1}, Lorg/mozilla/javascript/ast/AstNode;->toSource(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "["

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public visit(Lorg/mozilla/javascript/ast/NodeVisitor;)V
    .locals 1
    .param p1, "v"    # Lorg/mozilla/javascript/ast/NodeVisitor;

    .line 48
    invoke-interface {p1, p0}, Lorg/mozilla/javascript/ast/NodeVisitor;->visit(Lorg/mozilla/javascript/ast/AstNode;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 49
    iget-object v0, p0, Lorg/mozilla/javascript/ast/ComputedPropertyKey;->expression:Lorg/mozilla/javascript/ast/AstNode;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/ast/AstNode;->visit(Lorg/mozilla/javascript/ast/NodeVisitor;)V

    .line 51
    :cond_0
    return-void
.end method
