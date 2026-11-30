.class public Lorg/mozilla/javascript/LazyLoadSlot;
.super Lorg/mozilla/javascript/Slot;
.source "LazyLoadSlot.java"


# direct methods
.method constructor <init>(Ljava/lang/Object;I)V
    .locals 1
    .param p1, "name"    # Ljava/lang/Object;
    .param p2, "index"    # I

    .line 9
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lorg/mozilla/javascript/Slot;-><init>(Ljava/lang/Object;II)V

    .line 10
    return-void
.end method

.method constructor <init>(Lorg/mozilla/javascript/Slot;)V
    .locals 0
    .param p1, "oldSlot"    # Lorg/mozilla/javascript/Slot;

    .line 13
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/Slot;-><init>(Lorg/mozilla/javascript/Slot;)V

    .line 14
    return-void
.end method


# virtual methods
.method copySlot()Lorg/mozilla/javascript/LazyLoadSlot;
    .locals 2

    .line 18
    new-instance v0, Lorg/mozilla/javascript/LazyLoadSlot;

    invoke-direct {v0, p0}, Lorg/mozilla/javascript/LazyLoadSlot;-><init>(Lorg/mozilla/javascript/Slot;)V

    .line 19
    .local v0, "newSlot":Lorg/mozilla/javascript/LazyLoadSlot;
    iget-object v1, p0, Lorg/mozilla/javascript/LazyLoadSlot;->value:Ljava/lang/Object;

    iput-object v1, v0, Lorg/mozilla/javascript/LazyLoadSlot;->value:Ljava/lang/Object;

    .line 20
    const/4 v1, 0x0

    iput-object v1, v0, Lorg/mozilla/javascript/LazyLoadSlot;->next:Lorg/mozilla/javascript/Slot;

    .line 21
    iput-object v1, v0, Lorg/mozilla/javascript/LazyLoadSlot;->orderedNext:Lorg/mozilla/javascript/Slot;

    .line 22
    return-object v0
.end method

.method bridge synthetic copySlot()Lorg/mozilla/javascript/Slot;
    .locals 1

    .line 7
    invoke-virtual {p0}, Lorg/mozilla/javascript/LazyLoadSlot;->copySlot()Lorg/mozilla/javascript/LazyLoadSlot;

    move-result-object v0

    return-object v0
.end method

.method public getValue(Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;
    .locals 4
    .param p1, "start"    # Lorg/mozilla/javascript/Scriptable;

    .line 27
    iget-object v0, p0, Lorg/mozilla/javascript/LazyLoadSlot;->value:Ljava/lang/Object;

    .line 28
    .local v0, "val":Ljava/lang/Object;
    instance-of v1, v0, Lorg/mozilla/javascript/LazilyLoadedCtor;

    if-eqz v1, :cond_0

    .line 29
    move-object v1, v0

    check-cast v1, Lorg/mozilla/javascript/LazilyLoadedCtor;

    .line 31
    .local v1, "initializer":Lorg/mozilla/javascript/LazilyLoadedCtor;
    :try_start_0
    invoke-virtual {v1}, Lorg/mozilla/javascript/LazilyLoadedCtor;->init()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 33
    invoke-virtual {v1}, Lorg/mozilla/javascript/LazilyLoadedCtor;->getValue()Ljava/lang/Object;

    move-result-object v2

    move-object v0, v2

    iput-object v2, p0, Lorg/mozilla/javascript/LazyLoadSlot;->value:Ljava/lang/Object;

    .line 34
    goto :goto_0

    .line 33
    :catchall_0
    move-exception v2

    invoke-virtual {v1}, Lorg/mozilla/javascript/LazilyLoadedCtor;->getValue()Ljava/lang/Object;

    move-result-object v3

    move-object v0, v3

    iput-object v3, p0, Lorg/mozilla/javascript/LazyLoadSlot;->value:Ljava/lang/Object;

    .line 34
    throw v2

    .line 36
    .end local v1    # "initializer":Lorg/mozilla/javascript/LazilyLoadedCtor;
    :cond_0
    :goto_0
    return-object v0
.end method
