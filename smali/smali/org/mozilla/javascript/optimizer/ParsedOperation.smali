.class Lorg/mozilla/javascript/optimizer/ParsedOperation;
.super Ljava/lang/Object;
.source "ParsedOperation.java"


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field private final name:Ljava/lang/String;

.field private final namespace:Ljdk/dynalink/Namespace;

.field private final operation:Ljdk/dynalink/Operation;

.field private final root:Ljdk/dynalink/Operation;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 8
    return-void
.end method

.method constructor <init>(Ljdk/dynalink/Operation;)V
    .locals 5
    .param p1, "rootOp"    # Ljdk/dynalink/Operation;

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-object p1, p0, Lorg/mozilla/javascript/optimizer/ParsedOperation;->root:Ljdk/dynalink/Operation;

    .line 18
    invoke-static {p1}, Ljdk/dynalink/NamedOperation;->getName(Ljdk/dynalink/Operation;)Ljava/lang/Object;

    move-result-object v0

    .line 19
    .local v0, "nameObj":Ljava/lang/Object;
    instance-of v1, v0, Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 20
    move-object v1, v0

    check-cast v1, Ljava/lang/String;

    iput-object v1, p0, Lorg/mozilla/javascript/optimizer/ParsedOperation;->name:Ljava/lang/String;

    goto :goto_0

    .line 21
    :cond_0
    if-nez v0, :cond_3

    .line 24
    const-string v1, ""

    iput-object v1, p0, Lorg/mozilla/javascript/optimizer/ParsedOperation;->name:Ljava/lang/String;

    .line 28
    :goto_0
    invoke-static {p1}, Ljdk/dynalink/NamedOperation;->getBaseOperation(Ljdk/dynalink/Operation;)Ljdk/dynalink/Operation;

    move-result-object v1

    .line 29
    .local v1, "op":Ljdk/dynalink/Operation;
    instance-of v2, v1, Ljdk/dynalink/NamespaceOperation;

    if-eqz v2, :cond_2

    .line 30
    move-object v2, v1

    check-cast v2, Ljdk/dynalink/NamespaceOperation;

    .line 31
    .local v2, "nsOp":Ljdk/dynalink/NamespaceOperation;
    invoke-virtual {v2}, Ljdk/dynalink/NamespaceOperation;->getNamespaceCount()I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_1

    .line 32
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljdk/dynalink/NamespaceOperation;->getNamespace(I)Ljdk/dynalink/Namespace;

    move-result-object v3

    iput-object v3, p0, Lorg/mozilla/javascript/optimizer/ParsedOperation;->namespace:Ljdk/dynalink/Namespace;

    .line 33
    invoke-virtual {v2}, Ljdk/dynalink/NamespaceOperation;->getBaseOperation()Ljdk/dynalink/Operation;

    move-result-object v3

    iput-object v3, p0, Lorg/mozilla/javascript/optimizer/ParsedOperation;->operation:Ljdk/dynalink/Operation;

    .line 34
    return-void

    .line 31
    :cond_1
    new-instance v3, Ljava/lang/AssertionError;

    invoke-direct {v3}, Ljava/lang/AssertionError;-><init>()V

    throw v3

    .line 29
    .end local v2    # "nsOp":Ljdk/dynalink/NamespaceOperation;
    :cond_2
    new-instance v2, Ljava/lang/AssertionError;

    invoke-direct {v2}, Ljava/lang/AssertionError;-><init>()V

    throw v2

    .line 22
    .end local v1    # "op":Ljdk/dynalink/Operation;
    :cond_3
    new-instance v1, Ljava/lang/UnsupportedOperationException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v1
.end method


# virtual methods
.method getName()Ljava/lang/String;
    .locals 1

    .line 49
    iget-object v0, p0, Lorg/mozilla/javascript/optimizer/ParsedOperation;->name:Ljava/lang/String;

    return-object v0
.end method

.method isNamespace(Ljdk/dynalink/Namespace;)Z
    .locals 1
    .param p1, "ns"    # Ljdk/dynalink/Namespace;

    .line 37
    iget-object v0, p0, Lorg/mozilla/javascript/optimizer/ParsedOperation;->namespace:Ljdk/dynalink/Namespace;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method isOperation(Ljdk/dynalink/Operation;)Z
    .locals 1
    .param p1, "op"    # Ljdk/dynalink/Operation;

    .line 41
    iget-object v0, p0, Lorg/mozilla/javascript/optimizer/ParsedOperation;->operation:Ljdk/dynalink/Operation;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method isOperation(Ljdk/dynalink/Operation;Ljdk/dynalink/Operation;)Z
    .locals 1
    .param p1, "op1"    # Ljdk/dynalink/Operation;
    .param p2, "op2"    # Ljdk/dynalink/Operation;

    .line 45
    iget-object v0, p0, Lorg/mozilla/javascript/optimizer/ParsedOperation;->operation:Ljdk/dynalink/Operation;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/javascript/optimizer/ParsedOperation;->operation:Ljdk/dynalink/Operation;

    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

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
    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 54
    iget-object v0, p0, Lorg/mozilla/javascript/optimizer/ParsedOperation;->root:Ljdk/dynalink/Operation;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
