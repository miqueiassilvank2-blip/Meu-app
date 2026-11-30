.class Lorg/mozilla/javascript/NativePromise$PromiseAnyRejector;
.super Ljava/lang/Object;
.source "NativePromise.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/javascript/NativePromise;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "PromiseAnyRejector"
.end annotation


# static fields
.field private static final MAX_PROMISES:I = 0x200000


# instance fields
.field capability:Lorg/mozilla/javascript/NativePromise$Capability;

.field final errors:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field iterator:Lorg/mozilla/javascript/IteratorLikeIterable$Itr;

.field remainingElements:I

.field thisObj:Lorg/mozilla/javascript/Scriptable;


# direct methods
.method constructor <init>(Lorg/mozilla/javascript/IteratorLikeIterable$Itr;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativePromise$Capability;)V
    .locals 1
    .param p1, "iter"    # Lorg/mozilla/javascript/IteratorLikeIterable$Itr;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "cap"    # Lorg/mozilla/javascript/NativePromise$Capability;

    .line 864
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 857
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/mozilla/javascript/NativePromise$PromiseAnyRejector;->errors:Ljava/util/ArrayList;

    .line 858
    const/4 v0, 0x1

    iput v0, p0, Lorg/mozilla/javascript/NativePromise$PromiseAnyRejector;->remainingElements:I

    .line 865
    iput-object p1, p0, Lorg/mozilla/javascript/NativePromise$PromiseAnyRejector;->iterator:Lorg/mozilla/javascript/IteratorLikeIterable$Itr;

    .line 866
    iput-object p2, p0, Lorg/mozilla/javascript/NativePromise$PromiseAnyRejector;->thisObj:Lorg/mozilla/javascript/Scriptable;

    .line 867
    iput-object p3, p0, Lorg/mozilla/javascript/NativePromise$PromiseAnyRejector;->capability:Lorg/mozilla/javascript/NativePromise$Capability;

    .line 868
    return-void
.end method


# virtual methods
.method finalRejection(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)V
    .locals 5
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;

    .line 946
    iget-object v0, p0, Lorg/mozilla/javascript/NativePromise$PromiseAnyRejector;->errors:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->toArray()[Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Lorg/mozilla/javascript/Context;->newArray(Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 947
    .local v0, "newArray":Lorg/mozilla/javascript/Scriptable;
    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v1

    .line 948
    const-string v2, "AggregateError"

    invoke-virtual {p1, p2, v2, v1}, Lorg/mozilla/javascript/Context;->newObject(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    check-cast v1, Lorg/mozilla/javascript/NativeError;

    .line 949
    .local v1, "error":Lorg/mozilla/javascript/NativeError;
    iget-object v2, p0, Lorg/mozilla/javascript/NativePromise$PromiseAnyRejector;->capability:Lorg/mozilla/javascript/NativePromise$Capability;

    iget-object v2, v2, Lorg/mozilla/javascript/NativePromise$Capability;->reject:Lorg/mozilla/javascript/Callable;

    sget-object v3, Lorg/mozilla/javascript/Undefined;->SCRIPTABLE_UNDEFINED:Lorg/mozilla/javascript/Scriptable;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v2, p1, p2, v3, v4}, Lorg/mozilla/javascript/Callable;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 950
    return-void
.end method

.method synthetic lambda$reject$0$org-mozilla-javascript-NativePromise$PromiseAnyRejector(Lorg/mozilla/javascript/NativePromise$PromiseElementResolver;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p1, "eltResolver"    # Lorg/mozilla/javascript/NativePromise$PromiseElementResolver;
    .param p2, "cx"    # Lorg/mozilla/javascript/Context;
    .param p3, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p5, "args"    # [Ljava/lang/Object;

    .line 928
    array-length v0, p5

    if-lez v0, :cond_0

    const/4 v0, 0x0

    aget-object v0, p5, v0

    goto :goto_0

    :cond_0
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 929
    .local v0, "value":Ljava/lang/Object;
    :goto_0
    invoke-virtual {p1, p2, p3, v0, p0}, Lorg/mozilla/javascript/NativePromise$PromiseElementResolver;->reject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Lorg/mozilla/javascript/NativePromise$PromiseAnyRejector;)Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method reject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;
    .locals 12
    .param p1, "topCx"    # Lorg/mozilla/javascript/Context;
    .param p2, "topScope"    # Lorg/mozilla/javascript/Scriptable;

    .line 871
    const/4 v0, 0x0

    .line 874
    .local v0, "index":I
    iget-object v1, p0, Lorg/mozilla/javascript/NativePromise$PromiseAnyRejector;->thisObj:Lorg/mozilla/javascript/Scriptable;

    .line 875
    const-string/jumbo v2, "resolve"

    invoke-static {v1, v2, p1, p2}, Lorg/mozilla/javascript/ScriptRuntime;->getPropFunctionAndThis(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Callable;

    move-result-object v1

    .line 876
    .local v1, "resolve":Lorg/mozilla/javascript/Callable;
    invoke-static {p1}, Lorg/mozilla/javascript/ScriptRuntime;->lastStoredScriptable(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    .line 880
    .local v2, "storedThis":Lorg/mozilla/javascript/Scriptable;
    :goto_0
    const/high16 v3, 0x200000

    const/4 v4, 0x0

    if-eq v0, v3, :cond_5

    .line 884
    sget-object v3, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 885
    .local v3, "nextVal":Ljava/lang/Object;
    const/4 v5, 0x0

    .line 887
    .local v5, "nextOk":Z
    const/4 v6, 0x1

    :try_start_0
    iget-object v7, p0, Lorg/mozilla/javascript/NativePromise$PromiseAnyRejector;->iterator:Lorg/mozilla/javascript/IteratorLikeIterable$Itr;

    invoke-virtual {v7}, Lorg/mozilla/javascript/IteratorLikeIterable$Itr;->hasNext()Z

    move-result v7

    .line 888
    .local v7, "hasNext":Z
    if-eqz v7, :cond_0

    .line 889
    iget-object v8, p0, Lorg/mozilla/javascript/NativePromise$PromiseAnyRejector;->iterator:Lorg/mozilla/javascript/IteratorLikeIterable$Itr;

    invoke-virtual {v8}, Lorg/mozilla/javascript/IteratorLikeIterable$Itr;->next()Ljava/lang/Object;

    move-result-object v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v3, v8

    .line 891
    :cond_0
    const/4 v5, 0x1

    .line 893
    if-nez v5, :cond_1

    .line 894
    iget-object v8, p0, Lorg/mozilla/javascript/NativePromise$PromiseAnyRejector;->iterator:Lorg/mozilla/javascript/IteratorLikeIterable$Itr;

    invoke-virtual {v8, v6}, Lorg/mozilla/javascript/IteratorLikeIterable$Itr;->setDone(Z)V

    .line 898
    :cond_1
    if-nez v7, :cond_3

    .line 899
    iget v8, p0, Lorg/mozilla/javascript/NativePromise$PromiseAnyRejector;->remainingElements:I

    sub-int/2addr v8, v6

    iput v8, p0, Lorg/mozilla/javascript/NativePromise$PromiseAnyRejector;->remainingElements:I

    if-eqz v8, :cond_2

    .line 909
    iget-object v4, p0, Lorg/mozilla/javascript/NativePromise$PromiseAnyRejector;->capability:Lorg/mozilla/javascript/NativePromise$Capability;

    iget-object v4, v4, Lorg/mozilla/javascript/NativePromise$Capability;->promise:Ljava/lang/Object;

    return-object v4

    .line 900
    :cond_2
    iget-object v6, p0, Lorg/mozilla/javascript/NativePromise$PromiseAnyRejector;->errors:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->toArray()[Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {p1, p2, v6}, Lorg/mozilla/javascript/Context;->newArray(Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v6

    .line 901
    .local v6, "newArray":Lorg/mozilla/javascript/Scriptable;
    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v8

    .line 903
    const-string v9, "AggregateError"

    invoke-virtual {p1, p2, v9, v8}, Lorg/mozilla/javascript/Context;->newObject(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v8

    check-cast v8, Lorg/mozilla/javascript/NativeError;

    .line 907
    .local v8, "error":Lorg/mozilla/javascript/NativeError;
    new-instance v9, Lorg/mozilla/javascript/JavaScriptException;

    const/4 v10, 0x0

    invoke-direct {v9, v8, v10, v4}, Lorg/mozilla/javascript/JavaScriptException;-><init>(Ljava/lang/Object;Ljava/lang/String;I)V

    throw v9

    .line 912
    .end local v6    # "newArray":Lorg/mozilla/javascript/Scriptable;
    .end local v8    # "error":Lorg/mozilla/javascript/NativeError;
    :cond_3
    iget-object v4, p0, Lorg/mozilla/javascript/NativePromise$PromiseAnyRejector;->errors:Ljava/util/ArrayList;

    sget-object v8, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 915
    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v4

    .line 916
    invoke-interface {v1, p1, p2, v2, v4}, Lorg/mozilla/javascript/Callable;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 919
    .local v4, "nextPromise":Ljava/lang/Object;
    new-instance v8, Lorg/mozilla/javascript/NativePromise$PromiseElementResolver;

    invoke-direct {v8, v0}, Lorg/mozilla/javascript/NativePromise$PromiseElementResolver;-><init>(I)V

    .line 920
    .local v8, "eltResolver":Lorg/mozilla/javascript/NativePromise$PromiseElementResolver;
    new-instance v9, Lorg/mozilla/javascript/LambdaFunction;

    new-instance v10, Lorg/mozilla/javascript/NativePromise$PromiseAnyRejector$$ExternalSyntheticLambda0;

    invoke-direct {v10, p0, v8}, Lorg/mozilla/javascript/NativePromise$PromiseAnyRejector$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/javascript/NativePromise$PromiseAnyRejector;Lorg/mozilla/javascript/NativePromise$PromiseElementResolver;)V

    invoke-direct {v9, p2, v6, v10}, Lorg/mozilla/javascript/LambdaFunction;-><init>(Lorg/mozilla/javascript/Scriptable;ILorg/mozilla/javascript/Callable;)V

    .line 931
    .local v9, "rejectFunc":Lorg/mozilla/javascript/LambdaFunction;
    iget v10, p0, Lorg/mozilla/javascript/NativePromise$PromiseAnyRejector;->remainingElements:I

    add-int/2addr v10, v6

    iput v10, p0, Lorg/mozilla/javascript/NativePromise$PromiseAnyRejector;->remainingElements:I

    .line 934
    nop

    .line 935
    const-string/jumbo v6, "then"

    invoke-static {v4, v6, p1, p2}, Lorg/mozilla/javascript/ScriptRuntime;->getPropFunctionAndThis(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Callable;

    move-result-object v6

    .line 936
    .local v6, "thenFunc":Lorg/mozilla/javascript/Callable;
    nop

    .line 939
    invoke-static {p1}, Lorg/mozilla/javascript/ScriptRuntime;->lastStoredScriptable(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v10

    iget-object v11, p0, Lorg/mozilla/javascript/NativePromise$PromiseAnyRejector;->capability:Lorg/mozilla/javascript/NativePromise$Capability;

    iget-object v11, v11, Lorg/mozilla/javascript/NativePromise$Capability;->resolve:Lorg/mozilla/javascript/Callable;

    filled-new-array {v11, v9}, [Ljava/lang/Object;

    move-result-object v11

    .line 936
    invoke-interface {v6, p1, p2, v10, v11}, Lorg/mozilla/javascript/Callable;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 941
    nop

    .end local v3    # "nextVal":Ljava/lang/Object;
    .end local v4    # "nextPromise":Ljava/lang/Object;
    .end local v5    # "nextOk":Z
    .end local v6    # "thenFunc":Lorg/mozilla/javascript/Callable;
    .end local v7    # "hasNext":Z
    .end local v8    # "eltResolver":Lorg/mozilla/javascript/NativePromise$PromiseElementResolver;
    .end local v9    # "rejectFunc":Lorg/mozilla/javascript/LambdaFunction;
    add-int/lit8 v0, v0, 0x1

    .line 942
    goto/16 :goto_0

    .line 893
    .restart local v3    # "nextVal":Ljava/lang/Object;
    .restart local v5    # "nextOk":Z
    :catchall_0
    move-exception v4

    if-nez v5, :cond_4

    .line 894
    iget-object v7, p0, Lorg/mozilla/javascript/NativePromise$PromiseAnyRejector;->iterator:Lorg/mozilla/javascript/IteratorLikeIterable$Itr;

    invoke-virtual {v7, v6}, Lorg/mozilla/javascript/IteratorLikeIterable$Itr;->setDone(Z)V

    .line 896
    :cond_4
    throw v4

    .line 881
    .end local v3    # "nextVal":Ljava/lang/Object;
    .end local v5    # "nextOk":Z
    :cond_5
    const-string v3, "msg.promise.any.toobig"

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {v3, v4}, Lorg/mozilla/javascript/ScriptRuntime;->rangeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v3

    throw v3
.end method
