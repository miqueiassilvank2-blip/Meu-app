.class Lorg/mozilla/javascript/NativePromise$ResolvingFunctions;
.super Ljava/lang/Object;
.source "NativePromise.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/javascript/NativePromise;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ResolvingFunctions"
.end annotation


# instance fields
.field private alreadyResolved:Z

.field reject:Lorg/mozilla/javascript/LambdaFunction;

.field resolve:Lorg/mozilla/javascript/LambdaFunction;


# direct methods
.method constructor <init>(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativePromise;)V
    .locals 3
    .param p1, "topScope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "promise"    # Lorg/mozilla/javascript/NativePromise;

    .line 566
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 562
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/javascript/NativePromise$ResolvingFunctions;->alreadyResolved:Z

    .line 567
    new-instance v0, Lorg/mozilla/javascript/LambdaFunction;

    new-instance v1, Lorg/mozilla/javascript/NativePromise$ResolvingFunctions$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p2}, Lorg/mozilla/javascript/NativePromise$ResolvingFunctions$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/javascript/NativePromise$ResolvingFunctions;Lorg/mozilla/javascript/NativePromise;)V

    const/4 v2, 0x1

    invoke-direct {v0, p1, v2, v1}, Lorg/mozilla/javascript/LambdaFunction;-><init>(Lorg/mozilla/javascript/Scriptable;ILorg/mozilla/javascript/Callable;)V

    iput-object v0, p0, Lorg/mozilla/javascript/NativePromise$ResolvingFunctions;->resolve:Lorg/mozilla/javascript/LambdaFunction;

    .line 577
    new-instance v0, Lorg/mozilla/javascript/LambdaFunction;

    new-instance v1, Lorg/mozilla/javascript/NativePromise$ResolvingFunctions$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p2}, Lorg/mozilla/javascript/NativePromise$ResolvingFunctions$$ExternalSyntheticLambda1;-><init>(Lorg/mozilla/javascript/NativePromise$ResolvingFunctions;Lorg/mozilla/javascript/NativePromise;)V

    invoke-direct {v0, p1, v2, v1}, Lorg/mozilla/javascript/LambdaFunction;-><init>(Lorg/mozilla/javascript/Scriptable;ILorg/mozilla/javascript/Callable;)V

    iput-object v0, p0, Lorg/mozilla/javascript/NativePromise$ResolvingFunctions;->reject:Lorg/mozilla/javascript/LambdaFunction;

    .line 587
    return-void
.end method

.method static synthetic lambda$resolve$2(Lorg/mozilla/javascript/NativePromise;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 1
    .param p0, "promise"    # Lorg/mozilla/javascript/NativePromise;
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "resolution"    # Ljava/lang/Object;
    .param p4, "thenObj"    # Ljava/lang/Object;

    .line 625
    move-object v0, p4

    check-cast v0, Lorg/mozilla/javascript/Callable;

    invoke-static {p0, p1, p2, p3, v0}, Lorg/mozilla/javascript/NativePromise;->-$$Nest$mcallThenable(Lorg/mozilla/javascript/NativePromise;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Lorg/mozilla/javascript/Callable;)V

    return-void
.end method

.method private reject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativePromise;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "promise"    # Lorg/mozilla/javascript/NativePromise;
    .param p4, "reason"    # Ljava/lang/Object;

    .line 590
    iget-boolean v0, p0, Lorg/mozilla/javascript/NativePromise$ResolvingFunctions;->alreadyResolved:Z

    if-eqz v0, :cond_0

    .line 591
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    return-object v0

    .line 593
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/javascript/NativePromise$ResolvingFunctions;->alreadyResolved:Z

    .line 594
    invoke-static {p3, p1, p2, p4}, Lorg/mozilla/javascript/NativePromise;->-$$Nest$mrejectPromise(Lorg/mozilla/javascript/NativePromise;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method private resolve(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativePromise;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "promise"    # Lorg/mozilla/javascript/NativePromise;
    .param p4, "resolution"    # Ljava/lang/Object;

    .line 599
    iget-boolean v0, p0, Lorg/mozilla/javascript/NativePromise$ResolvingFunctions;->alreadyResolved:Z

    if-eqz v0, :cond_0

    .line 600
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    return-object v0

    .line 602
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/javascript/NativePromise$ResolvingFunctions;->alreadyResolved:Z

    .line 604
    if-ne p4, p3, :cond_1

    .line 605
    sget-object v0, Lorg/mozilla/javascript/TopLevel$NativeErrors;->TypeError:Lorg/mozilla/javascript/TopLevel$NativeErrors;

    const-string v1, "No promise self-resolution"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 606
    invoke-static {p1, p2, v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->newNativeError(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/TopLevel$NativeErrors;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 611
    .local v0, "err":Ljava/lang/Object;
    invoke-static {p3, p1, p2, v0}, Lorg/mozilla/javascript/NativePromise;->-$$Nest$mrejectPromise(Lorg/mozilla/javascript/NativePromise;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 614
    .end local v0    # "err":Ljava/lang/Object;
    :cond_1
    invoke-static {p4}, Lorg/mozilla/javascript/ScriptRuntime;->isObject(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 615
    invoke-static {p3, p1, p2, p4}, Lorg/mozilla/javascript/NativePromise;->-$$Nest$mfulfillPromise(Lorg/mozilla/javascript/NativePromise;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 618
    :cond_2
    invoke-static {p4}, Lorg/mozilla/javascript/ScriptableObject;->ensureScriptable(Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 619
    .local v0, "sresolution":Lorg/mozilla/javascript/Scriptable;
    const-string/jumbo v1, "then"

    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .line 620
    .local v7, "thenObj":Ljava/lang/Object;
    instance-of v1, v7, Lorg/mozilla/javascript/Callable;

    if-nez v1, :cond_3

    .line 621
    invoke-static {p3, p1, p2, p4}, Lorg/mozilla/javascript/NativePromise;->-$$Nest$mfulfillPromise(Lorg/mozilla/javascript/NativePromise;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 624
    :cond_3
    new-instance v2, Lorg/mozilla/javascript/NativePromise$ResolvingFunctions$$ExternalSyntheticLambda2;

    move-object v4, p1

    move-object v5, p2

    move-object v3, p3

    move-object v6, p4

    .end local p1    # "cx":Lorg/mozilla/javascript/Context;
    .end local p2    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local p3    # "promise":Lorg/mozilla/javascript/NativePromise;
    .end local p4    # "resolution":Ljava/lang/Object;
    .local v3, "promise":Lorg/mozilla/javascript/NativePromise;
    .local v4, "cx":Lorg/mozilla/javascript/Context;
    .local v5, "scope":Lorg/mozilla/javascript/Scriptable;
    .local v6, "resolution":Ljava/lang/Object;
    invoke-direct/range {v2 .. v7}, Lorg/mozilla/javascript/NativePromise$ResolvingFunctions$$ExternalSyntheticLambda2;-><init>(Lorg/mozilla/javascript/NativePromise;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v4, v2}, Lorg/mozilla/javascript/Context;->enqueueMicrotask(Ljava/lang/Runnable;)V

    .line 626
    sget-object p1, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    return-object p1
.end method


# virtual methods
.method synthetic lambda$new$0$org-mozilla-javascript-NativePromise$ResolvingFunctions(Lorg/mozilla/javascript/NativePromise;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "promise"    # Lorg/mozilla/javascript/NativePromise;
    .param p2, "cx"    # Lorg/mozilla/javascript/Context;
    .param p3, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p5, "args"    # [Ljava/lang/Object;

    .line 572
    nop

    .line 576
    array-length v0, p5

    if-lez v0, :cond_0

    const/4 v0, 0x0

    aget-object v0, p5, v0

    goto :goto_0

    :cond_0
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 572
    :goto_0
    invoke-direct {p0, p2, p3, p1, v0}, Lorg/mozilla/javascript/NativePromise$ResolvingFunctions;->resolve(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativePromise;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$new$1$org-mozilla-javascript-NativePromise$ResolvingFunctions(Lorg/mozilla/javascript/NativePromise;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "promise"    # Lorg/mozilla/javascript/NativePromise;
    .param p2, "cx"    # Lorg/mozilla/javascript/Context;
    .param p3, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p5, "args"    # [Ljava/lang/Object;

    .line 582
    nop

    .line 586
    array-length v0, p5

    if-lez v0, :cond_0

    const/4 v0, 0x0

    aget-object v0, p5, v0

    goto :goto_0

    :cond_0
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 582
    :goto_0
    invoke-direct {p0, p2, p3, p1, v0}, Lorg/mozilla/javascript/NativePromise$ResolvingFunctions;->reject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativePromise;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
