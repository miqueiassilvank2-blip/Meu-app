.class public Lorg/mozilla/javascript/ast/GeneratorMethodDefinition;
.super Lorg/mozilla/javascript/ast/AstNode;
.source "GeneratorMethodDefinition.java"


# instance fields
.field private methodName:Lorg/mozilla/javascript/ast/AstNode;


# direct methods
.method public constructor <init>(IILorg/mozilla/javascript/ast/AstNode;)V
    .locals 1
    .param p1, "pos"    # I
    .param p2, "len"    # I
    .param p3, "methodName"    # Lorg/mozilla/javascript/ast/AstNode;

    .line 20
    invoke-direct {p0, p1, p2}, Lorg/mozilla/javascript/ast/AstNode;-><init>(II)V

    .line 21
    const/16 v0, 0x17

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/ast/GeneratorMethodDefinition;->setType(I)Lorg/mozilla/javascript/Node;

    .line 22
    invoke-virtual {p0, p3}, Lorg/mozilla/javascript/ast/GeneratorMethodDefinition;->setMethodName(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 23
    return-void
.end method


# virtual methods
.method public getMethodName()Lorg/mozilla/javascript/ast/AstNode;
    .locals 1

    .line 26
    iget-object v0, p0, Lorg/mozilla/javascript/ast/GeneratorMethodDefinition;->methodName:Lorg/mozilla/javascript/ast/AstNode;

    return-object v0
.end method

.method public setMethodName(Lorg/mozilla/javascript/ast/AstNode;)V
    .locals 0
    .param p1, "methodName"    # Lorg/mozilla/javascript/ast/AstNode;

    .line 30
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/ast/GeneratorMethodDefinition;->assertNotNull(Ljava/lang/Object;)V

    .line 31
    iput-object p1, p0, Lorg/mozilla/javascript/ast/GeneratorMethodDefinition;->methodName:Lorg/mozilla/javascript/ast/AstNode;

    .line 32
    invoke-virtual {p1, p0}, Lorg/mozilla/javascript/ast/AstNode;->setParent(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 33
    return-void
.end method

.method public toSource(I)Ljava/lang/String;
    .locals 3
    .param p1, "depth"    # I

    .line 37
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/ast/GeneratorMethodDefinition;->makeIndent(I)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/javascript/ast/GeneratorMethodDefinition;->methodName:Lorg/mozilla/javascript/ast/AstNode;

    invoke-virtual {v1, p1}, Lorg/mozilla/javascript/ast/AstNode;->toSource(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "*"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public visit(Lorg/mozilla/javascript/ast/NodeVisitor;)V
    .locals 1
    .param p1, "v"    # Lorg/mozilla/javascript/ast/NodeVisitor;

    .line 43
    invoke-interface {p1, p0}, Lorg/mozilla/javascript/ast/NodeVisitor;->visit(Lorg/mozilla/javascript/ast/AstNode;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 44
    iget-object v0, p0, Lorg/mozilla/javascript/ast/GeneratorMethodDefinition;->methodName:Lorg/mozilla/javascript/ast/AstNode;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/ast/AstNode;->visit(Lorg/mozilla/javascript/ast/NodeVisitor;)V

    .line 46
    :cond_0
    return-void
.end method
