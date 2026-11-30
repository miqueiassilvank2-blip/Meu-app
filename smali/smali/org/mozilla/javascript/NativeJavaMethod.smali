.class public Lorg/mozilla/javascript/NativeJavaMethod;
.super Lorg/mozilla/javascript/BaseFunction;
.source "NativeJavaMethod.java"


# static fields
.field private static final PREFERENCE_AMBIGUOUS:I = 0x3

.field private static final PREFERENCE_EQUAL:I = 0x0

.field private static final PREFERENCE_FIRST_ARG:I = 0x1

.field private static final PREFERENCE_SECOND_ARG:I = 0x2

.field private static final debug:Z = false

.field private static final serialVersionUID:J = -0x2fbeb1018d019700L


# instance fields
.field private functionName:Ljava/lang/String;

.field methods:[Lorg/mozilla/javascript/MemberBox;

.field private final transient overloadCache:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lorg/mozilla/javascript/ResolvedOverload;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/reflect/Method;Ljava/lang/String;)V
    .locals 1
    .param p1, "method"    # Ljava/lang/reflect/Method;
    .param p2, "name"    # Ljava/lang/String;

    .line 44
    new-instance v0, Lorg/mozilla/javascript/MemberBox;

    invoke-direct {v0, p1}, Lorg/mozilla/javascript/MemberBox;-><init>(Ljava/lang/reflect/Method;)V

    invoke-direct {p0, v0, p2}, Lorg/mozilla/javascript/NativeJavaMethod;-><init>(Lorg/mozilla/javascript/MemberBox;Ljava/lang/String;)V

    .line 45
    return-void
.end method

.method constructor <init>(Lorg/mozilla/javascript/MemberBox;Ljava/lang/String;)V
    .locals 2
    .param p1, "method"    # Lorg/mozilla/javascript/MemberBox;
    .param p2, "name"    # Ljava/lang/String;

    .line 38
    invoke-direct {p0}, Lorg/mozilla/javascript/BaseFunction;-><init>()V

    .line 526
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lorg/mozilla/javascript/NativeJavaMethod;->overloadCache:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 39
    iput-object p2, p0, Lorg/mozilla/javascript/NativeJavaMethod;->functionName:Ljava/lang/String;

    .line 40
    const/4 v0, 0x1

    new-array v0, v0, [Lorg/mozilla/javascript/MemberBox;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    iput-object v0, p0, Lorg/mozilla/javascript/NativeJavaMethod;->methods:[Lorg/mozilla/javascript/MemberBox;

    .line 41
    return-void
.end method

.method constructor <init>([Lorg/mozilla/javascript/MemberBox;)V
    .locals 1
    .param p1, "methods"    # [Lorg/mozilla/javascript/MemberBox;

    .line 28
    invoke-direct {p0}, Lorg/mozilla/javascript/BaseFunction;-><init>()V

    .line 526
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lorg/mozilla/javascript/NativeJavaMethod;->overloadCache:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 29
    const/4 v0, 0x0

    aget-object v0, p1, v0

    invoke-virtual {v0}, Lorg/mozilla/javascript/MemberBox;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/javascript/NativeJavaMethod;->functionName:Ljava/lang/String;

    .line 30
    iput-object p1, p0, Lorg/mozilla/javascript/NativeJavaMethod;->methods:[Lorg/mozilla/javascript/MemberBox;

    .line 31
    return-void
.end method

.method constructor <init>([Lorg/mozilla/javascript/MemberBox;Ljava/lang/String;)V
    .locals 1
    .param p1, "methods"    # [Lorg/mozilla/javascript/MemberBox;
    .param p2, "name"    # Ljava/lang/String;

    .line 33
    invoke-direct {p0}, Lorg/mozilla/javascript/BaseFunction;-><init>()V

    .line 526
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lorg/mozilla/javascript/NativeJavaMethod;->overloadCache:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 34
    iput-object p2, p0, Lorg/mozilla/javascript/NativeJavaMethod;->functionName:Ljava/lang/String;

    .line 35
    iput-object p1, p0, Lorg/mozilla/javascript/NativeJavaMethod;->methods:[Lorg/mozilla/javascript/MemberBox;

    .line 36
    return-void
.end method

.method static findFunction(Lorg/mozilla/javascript/Context;[Lorg/mozilla/javascript/MemberBox;[Ljava/lang/Object;)I
    .locals 20
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "methodsOrCtors"    # [Lorg/mozilla/javascript/MemberBox;
    .param p2, "args"    # [Ljava/lang/Object;

    .line 266
    move-object/from16 v0, p1

    move-object/from16 v1, p2

    array-length v2, v0

    const/4 v3, -0x1

    if-nez v2, :cond_0

    .line 267
    return v3

    .line 268
    :cond_0
    array-length v2, v0

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-ne v2, v5, :cond_5

    .line 269
    aget-object v2, v0, v4

    .line 270
    .local v2, "member":Lorg/mozilla/javascript/MemberBox;
    iget-object v5, v2, Lorg/mozilla/javascript/MemberBox;->argTypes:[Ljava/lang/Class;

    .line 271
    .local v5, "argTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    array-length v6, v5

    .line 273
    .local v6, "alength":I
    iget-boolean v7, v2, Lorg/mozilla/javascript/MemberBox;->vararg:Z

    if-eqz v7, :cond_1

    .line 274
    add-int/lit8 v6, v6, -0x1

    .line 275
    array-length v7, v1

    if-le v6, v7, :cond_2

    .line 276
    return v3

    .line 279
    :cond_1
    array-length v7, v1

    if-eq v6, v7, :cond_2

    .line 280
    return v3

    .line 283
    :cond_2
    const/4 v7, 0x0

    .local v7, "j":I
    :goto_0
    if-eq v7, v6, :cond_4

    .line 284
    aget-object v8, v1, v7

    aget-object v9, v5, v7

    invoke-static {v8, v9}, Lorg/mozilla/javascript/NativeJavaObject;->canConvert(Ljava/lang/Object;Ljava/lang/Class;)Z

    move-result v8

    if-nez v8, :cond_3

    .line 286
    return v3

    .line 283
    :cond_3
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 290
    .end local v7    # "j":I
    :cond_4
    return v4

    .line 293
    .end local v2    # "member":Lorg/mozilla/javascript/MemberBox;
    .end local v5    # "argTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    .end local v6    # "alength":I
    :cond_5
    const/4 v2, -0x1

    .line 294
    .local v2, "firstBestFit":I
    const/4 v6, 0x0

    .line 295
    .local v6, "extraBestFits":[I
    const/4 v7, 0x0

    .line 298
    .local v7, "extraBestFitsCount":I
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_1
    array-length v9, v0

    if-ge v8, v9, :cond_19

    .line 299
    aget-object v9, v0, v8

    .line 300
    .local v9, "member":Lorg/mozilla/javascript/MemberBox;
    iget-object v10, v9, Lorg/mozilla/javascript/MemberBox;->argTypes:[Ljava/lang/Class;

    .line 301
    .local v10, "argTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    array-length v11, v10

    .line 302
    .local v11, "alength":I
    iget-boolean v12, v9, Lorg/mozilla/javascript/MemberBox;->vararg:Z

    if-eqz v12, :cond_6

    .line 303
    add-int/lit8 v11, v11, -0x1

    .line 304
    array-length v12, v1

    if-le v11, v12, :cond_7

    .line 305
    move/from16 v19, v2

    move/from16 v16, v4

    goto/16 :goto_7

    .line 308
    :cond_6
    array-length v12, v1

    if-eq v11, v12, :cond_7

    .line 309
    move/from16 v19, v2

    move/from16 v16, v4

    goto/16 :goto_7

    .line 312
    :cond_7
    const/4 v12, 0x0

    .local v12, "j":I
    :goto_2
    if-ge v12, v11, :cond_9

    .line 313
    aget-object v13, v1, v12

    aget-object v14, v10, v12

    invoke-static {v13, v14}, Lorg/mozilla/javascript/NativeJavaObject;->canConvert(Ljava/lang/Object;Ljava/lang/Class;)Z

    move-result v13

    if-nez v13, :cond_8

    .line 315
    move/from16 v19, v2

    move/from16 v16, v4

    goto/16 :goto_7

    .line 312
    :cond_8
    add-int/lit8 v12, v12, 0x1

    goto :goto_2

    .line 318
    .end local v12    # "j":I
    :cond_9
    if-gez v2, :cond_a

    .line 320
    move v2, v8

    move/from16 v16, v4

    move/from16 v18, v5

    goto/16 :goto_9

    .line 326
    :cond_a
    const/4 v12, 0x0

    .line 328
    .local v12, "betterCount":I
    const/4 v13, 0x0

    .line 330
    .local v13, "worseCount":I
    const/4 v14, -0x1

    .local v14, "j":I
    :goto_3
    if-eq v14, v7, :cond_14

    .line 332
    if-ne v14, v3, :cond_b

    .line 333
    move v15, v2

    .local v15, "bestFitIndex":I
    goto :goto_4

    .line 335
    .end local v15    # "bestFitIndex":I
    :cond_b
    aget v15, v6, v14

    .line 337
    .restart local v15    # "bestFitIndex":I
    :goto_4
    move/from16 v16, v4

    aget-object v4, v0, v15

    .line 338
    .local v4, "bestFit":Lorg/mozilla/javascript/MemberBox;
    const/16 v3, 0xd

    move-object/from16 v5, p0

    invoke-virtual {v5, v3}, Lorg/mozilla/javascript/Context;->hasFeature(I)Z

    move-result v3

    if-eqz v3, :cond_d

    .line 339
    invoke-virtual {v4}, Lorg/mozilla/javascript/MemberBox;->isPublic()Z

    move-result v3

    move/from16 v19, v2

    .end local v2    # "firstBestFit":I
    .local v19, "firstBestFit":I
    invoke-virtual {v9}, Lorg/mozilla/javascript/MemberBox;->isPublic()Z

    move-result v2

    if-eq v3, v2, :cond_e

    .line 343
    invoke-virtual {v4}, Lorg/mozilla/javascript/MemberBox;->isPublic()Z

    move-result v2

    if-nez v2, :cond_c

    add-int/lit8 v12, v12, 0x1

    goto :goto_5

    .line 344
    :cond_c
    add-int/lit8 v13, v13, 0x1

    goto :goto_5

    .line 338
    .end local v19    # "firstBestFit":I
    .restart local v2    # "firstBestFit":I
    :cond_d
    move/from16 v19, v2

    .line 346
    .end local v2    # "firstBestFit":I
    .restart local v19    # "firstBestFit":I
    :cond_e
    iget-boolean v2, v9, Lorg/mozilla/javascript/MemberBox;->vararg:Z

    iget-object v3, v4, Lorg/mozilla/javascript/MemberBox;->argTypes:[Ljava/lang/Class;

    iget-boolean v5, v4, Lorg/mozilla/javascript/MemberBox;->vararg:Z

    .line 347
    invoke-static {v1, v10, v2, v3, v5}, Lorg/mozilla/javascript/NativeJavaMethod;->preferSignature([Ljava/lang/Object;[Ljava/lang/Class;Z[Ljava/lang/Class;Z)I

    move-result v2

    .line 353
    .local v2, "preference":I
    const/4 v3, 0x3

    if-ne v2, v3, :cond_f

    .line 354
    goto :goto_6

    .line 355
    :cond_f
    const/4 v3, 0x1

    if-ne v2, v3, :cond_10

    .line 356
    add-int/lit8 v12, v12, 0x1

    goto :goto_5

    .line 357
    :cond_10
    const/4 v3, 0x2

    if-ne v2, v3, :cond_11

    .line 358
    add-int/lit8 v13, v13, 0x1

    .line 330
    .end local v2    # "preference":I
    .end local v4    # "bestFit":Lorg/mozilla/javascript/MemberBox;
    .end local v15    # "bestFitIndex":I
    :goto_5
    add-int/lit8 v14, v14, 0x1

    move/from16 v4, v16

    move/from16 v2, v19

    const/4 v3, -0x1

    const/4 v5, 0x1

    goto :goto_3

    .line 360
    .restart local v2    # "preference":I
    .restart local v4    # "bestFit":Lorg/mozilla/javascript/MemberBox;
    .restart local v15    # "bestFitIndex":I
    :cond_11
    if-eqz v2, :cond_12

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 366
    :cond_12
    invoke-virtual {v4}, Lorg/mozilla/javascript/MemberBox;->isStatic()Z

    move-result v3

    if-eqz v3, :cond_16

    .line 367
    invoke-virtual {v4}, Lorg/mozilla/javascript/MemberBox;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v3

    .line 368
    invoke-virtual {v9}, Lorg/mozilla/javascript/MemberBox;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v3

    if-eqz v3, :cond_16

    .line 375
    const/4 v3, -0x1

    if-ne v14, v3, :cond_13

    .line 376
    move v3, v8

    move v2, v3

    const/16 v18, 0x1

    .end local v19    # "firstBestFit":I
    .local v3, "firstBestFit":I
    goto :goto_9

    .line 378
    .end local v3    # "firstBestFit":I
    .restart local v19    # "firstBestFit":I
    :cond_13
    aput v8, v6, v14

    goto :goto_7

    .line 330
    .end local v4    # "bestFit":Lorg/mozilla/javascript/MemberBox;
    .end local v15    # "bestFitIndex":I
    .end local v19    # "firstBestFit":I
    .local v2, "firstBestFit":I
    :cond_14
    move/from16 v19, v2

    move/from16 v16, v4

    .line 388
    .end local v2    # "firstBestFit":I
    .end local v14    # "j":I
    .restart local v19    # "firstBestFit":I
    :goto_6
    add-int/lit8 v2, v7, 0x1

    if-ne v12, v2, :cond_15

    .line 391
    move v2, v8

    .line 392
    .end local v19    # "firstBestFit":I
    .restart local v2    # "firstBestFit":I
    const/4 v3, 0x0

    move v7, v3

    const/16 v18, 0x1

    .end local v7    # "extraBestFitsCount":I
    .local v3, "extraBestFitsCount":I
    goto :goto_9

    .line 393
    .end local v2    # "firstBestFit":I
    .end local v3    # "extraBestFitsCount":I
    .restart local v7    # "extraBestFitsCount":I
    .restart local v19    # "firstBestFit":I
    :cond_15
    add-int/lit8 v2, v7, 0x1

    if-ne v13, v2, :cond_17

    .line 298
    .end local v9    # "member":Lorg/mozilla/javascript/MemberBox;
    .end local v10    # "argTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    .end local v11    # "alength":I
    .end local v12    # "betterCount":I
    .end local v13    # "worseCount":I
    .end local v19    # "firstBestFit":I
    .restart local v2    # "firstBestFit":I
    :cond_16
    :goto_7
    move/from16 v2, v19

    const/16 v18, 0x1

    .end local v2    # "firstBestFit":I
    .restart local v19    # "firstBestFit":I
    goto :goto_9

    .line 399
    .restart local v9    # "member":Lorg/mozilla/javascript/MemberBox;
    .restart local v10    # "argTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    .restart local v11    # "alength":I
    .restart local v12    # "betterCount":I
    .restart local v13    # "worseCount":I
    :cond_17
    if-nez v6, :cond_18

    .line 401
    array-length v2, v0

    const/16 v18, 0x1

    add-int/lit8 v2, v2, -0x1

    new-array v6, v2, [I

    goto :goto_8

    .line 399
    :cond_18
    const/16 v18, 0x1

    .line 403
    :goto_8
    aput v8, v6, v7

    .line 404
    add-int/lit8 v7, v7, 0x1

    move/from16 v2, v19

    .line 298
    .end local v9    # "member":Lorg/mozilla/javascript/MemberBox;
    .end local v10    # "argTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    .end local v11    # "alength":I
    .end local v12    # "betterCount":I
    .end local v13    # "worseCount":I
    .end local v19    # "firstBestFit":I
    .restart local v2    # "firstBestFit":I
    :goto_9
    add-int/lit8 v8, v8, 0x1

    move/from16 v4, v16

    move/from16 v5, v18

    const/4 v3, -0x1

    goto/16 :goto_1

    :cond_19
    move/from16 v19, v2

    move/from16 v16, v4

    .line 409
    .end local v2    # "firstBestFit":I
    .end local v8    # "i":I
    .restart local v19    # "firstBestFit":I
    if-gez v19, :cond_1a

    .line 411
    const/16 v17, -0x1

    return v17

    .line 412
    :cond_1a
    if-nez v7, :cond_1b

    .line 414
    return v19

    .line 418
    :cond_1b
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 419
    .local v2, "buf":Ljava/lang/StringBuilder;
    const/4 v3, -0x1

    .local v3, "j":I
    :goto_a
    if-eq v3, v7, :cond_1d

    .line 421
    const/4 v4, -0x1

    if-ne v3, v4, :cond_1c

    .line 422
    move/from16 v5, v19

    .local v5, "bestFitIndex":I
    goto :goto_b

    .line 424
    .end local v5    # "bestFitIndex":I
    :cond_1c
    aget v5, v6, v3

    .line 426
    .restart local v5    # "bestFitIndex":I
    :goto_b
    const-string v8, "\n    "

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 427
    aget-object v8, v0, v5

    invoke-virtual {v8}, Lorg/mozilla/javascript/MemberBox;->toJavaDeclaration()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 419
    .end local v5    # "bestFitIndex":I
    add-int/lit8 v3, v3, 0x1

    goto :goto_a

    .line 430
    .end local v3    # "j":I
    :cond_1d
    aget-object v3, v0, v19

    .line 431
    .local v3, "firstFitMember":Lorg/mozilla/javascript/MemberBox;
    invoke-virtual {v3}, Lorg/mozilla/javascript/MemberBox;->getName()Ljava/lang/String;

    move-result-object v4

    .line 432
    .local v4, "memberName":Ljava/lang/String;
    invoke-virtual {v3}, Lorg/mozilla/javascript/MemberBox;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v5

    .line 434
    .local v5, "memberClass":Ljava/lang/String;
    aget-object v8, v0, v16

    invoke-virtual {v8}, Lorg/mozilla/javascript/MemberBox;->isCtor()Z

    move-result v8

    if-eqz v8, :cond_1e

    .line 435
    nop

    .line 436
    invoke-static {v1}, Lorg/mozilla/javascript/NativeJavaMethod;->scriptSignature([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    filled-new-array {v4, v8, v9}, [Ljava/lang/Object;

    move-result-object v8

    .line 435
    const-string v9, "msg.constructor.ambiguous"

    invoke-static {v9, v8}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v8

    throw v8

    .line 438
    :cond_1e
    nop

    .line 442
    invoke-static {v1}, Lorg/mozilla/javascript/NativeJavaMethod;->scriptSignature([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    .line 443
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    filled-new-array {v5, v4, v8, v9}, [Ljava/lang/Object;

    move-result-object v8

    .line 438
    const-string v9, "msg.method.ambiguous"

    invoke-static {v9, v8}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v8

    throw v8
.end method

.method private static preferSignature([Ljava/lang/Object;[Ljava/lang/Class;Z[Ljava/lang/Class;Z)I
    .locals 9
    .param p0, "args"    # [Ljava/lang/Object;
    .param p2, "vararg1"    # Z
    .param p4, "vararg2"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/Object;",
            "[",
            "Ljava/lang/Class<",
            "*>;Z[",
            "Ljava/lang/Class<",
            "*>;Z)I"
        }
    .end annotation

    .line 461
    .local p1, "sig1":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    .local p3, "sig2":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    const/4 v0, 0x0

    .line 462
    .local v0, "totalPreference":I
    const/4 v1, 0x0

    .local v1, "j":I
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_9

    .line 463
    if-eqz p2, :cond_0

    array-length v2, p1

    if-lt v1, v2, :cond_0

    array-length v2, p1

    add-int/lit8 v2, v2, -0x1

    aget-object v2, p1, v2

    goto :goto_1

    :cond_0
    aget-object v2, p1, v1

    .line 464
    .local v2, "type1":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :goto_1
    if-eqz p4, :cond_1

    array-length v3, p3

    if-lt v1, v3, :cond_1

    array-length v3, p3

    add-int/lit8 v3, v3, -0x1

    aget-object v3, p3, v3

    goto :goto_2

    :cond_1
    aget-object v3, p3, v1

    .line 465
    .local v3, "type2":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :goto_2
    if-ne v2, v3, :cond_2

    .line 466
    goto :goto_4

    .line 468
    :cond_2
    aget-object v4, p0, v1

    .line 472
    .local v4, "arg":Ljava/lang/Object;
    invoke-static {v4, v2}, Lorg/mozilla/javascript/NativeJavaObject;->getConversionWeight(Ljava/lang/Object;Ljava/lang/Class;)I

    move-result v5

    .line 473
    .local v5, "rank1":I
    invoke-static {v4, v3}, Lorg/mozilla/javascript/NativeJavaObject;->getConversionWeight(Ljava/lang/Object;Ljava/lang/Class;)I

    move-result v6

    .line 476
    .local v6, "rank2":I
    if-ge v5, v6, :cond_3

    .line 477
    const/4 v7, 0x1

    .local v7, "preference":I
    goto :goto_3

    .line 478
    .end local v7    # "preference":I
    :cond_3
    if-le v5, v6, :cond_4

    .line 479
    const/4 v7, 0x2

    .restart local v7    # "preference":I
    goto :goto_3

    .line 482
    .end local v7    # "preference":I
    :cond_4
    if-nez v5, :cond_7

    .line 483
    invoke-virtual {v2, v3}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v7

    if-eqz v7, :cond_5

    .line 484
    const/4 v7, 0x2

    .restart local v7    # "preference":I
    goto :goto_3

    .line 485
    .end local v7    # "preference":I
    :cond_5
    invoke-virtual {v3, v2}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v7

    if-eqz v7, :cond_6

    .line 486
    const/4 v7, 0x1

    .restart local v7    # "preference":I
    goto :goto_3

    .line 488
    .end local v7    # "preference":I
    :cond_6
    const/4 v7, 0x3

    .restart local v7    # "preference":I
    goto :goto_3

    .line 491
    .end local v7    # "preference":I
    :cond_7
    const/4 v7, 0x3

    .line 495
    .restart local v7    # "preference":I
    :goto_3
    or-int/2addr v0, v7

    .line 497
    const/4 v8, 0x3

    if-ne v0, v8, :cond_8

    .line 498
    goto :goto_5

    .line 462
    .end local v2    # "type1":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v3    # "type2":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v4    # "arg":Ljava/lang/Object;
    .end local v5    # "rank1":I
    .end local v6    # "rank2":I
    .end local v7    # "preference":I
    :cond_8
    :goto_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 501
    .end local v1    # "j":I
    :cond_9
    :goto_5
    return v0
.end method

.method private static printDebug(Ljava/lang/String;Lorg/mozilla/javascript/MemberBox;[Ljava/lang/Object;)V
    .locals 0
    .param p0, "msg"    # Ljava/lang/String;
    .param p1, "member"    # Lorg/mozilla/javascript/MemberBox;
    .param p2, "args"    # [Ljava/lang/Object;

    .line 522
    return-void
.end method

.method static scriptSignature([Ljava/lang/Object;)Ljava/lang/String;
    .locals 5
    .param p0, "values"    # [Ljava/lang/Object;

    .line 53
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 54
    .local v0, "sig":Ljava/lang/StringBuilder;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v2, p0

    if-eq v1, v2, :cond_9

    .line 55
    aget-object v2, p0, v1

    .line 58
    .local v2, "value":Ljava/lang/Object;
    if-nez v2, :cond_0

    .line 59
    const-string v3, "null"

    .local v3, "s":Ljava/lang/String;
    goto :goto_1

    .line 60
    .end local v3    # "s":Ljava/lang/String;
    :cond_0
    instance-of v3, v2, Ljava/lang/Boolean;

    if-eqz v3, :cond_1

    .line 61
    const-string v3, "boolean"

    .restart local v3    # "s":Ljava/lang/String;
    goto :goto_1

    .line 62
    .end local v3    # "s":Ljava/lang/String;
    :cond_1
    instance-of v3, v2, Ljava/lang/String;

    if-eqz v3, :cond_2

    .line 63
    const-string/jumbo v3, "string"

    .restart local v3    # "s":Ljava/lang/String;
    goto :goto_1

    .line 64
    .end local v3    # "s":Ljava/lang/String;
    :cond_2
    instance-of v3, v2, Ljava/lang/Number;

    if-eqz v3, :cond_3

    .line 65
    const-string v3, "number"

    .restart local v3    # "s":Ljava/lang/String;
    goto :goto_1

    .line 66
    .end local v3    # "s":Ljava/lang/String;
    :cond_3
    instance-of v3, v2, Lorg/mozilla/javascript/Scriptable;

    if-eqz v3, :cond_7

    .line 67
    instance-of v3, v2, Lorg/mozilla/javascript/Undefined;

    if-eqz v3, :cond_4

    .line 68
    const-string/jumbo v3, "undefined"

    .restart local v3    # "s":Ljava/lang/String;
    goto :goto_1

    .line 69
    .end local v3    # "s":Ljava/lang/String;
    :cond_4
    instance-of v3, v2, Lorg/mozilla/javascript/Wrapper;

    if-eqz v3, :cond_5

    .line 70
    move-object v3, v2

    check-cast v3, Lorg/mozilla/javascript/Wrapper;

    invoke-interface {v3}, Lorg/mozilla/javascript/Wrapper;->unwrap()Ljava/lang/Object;

    move-result-object v3

    .line 71
    .local v3, "wrapped":Ljava/lang/Object;
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    .line 72
    .local v3, "s":Ljava/lang/String;
    goto :goto_1

    .end local v3    # "s":Ljava/lang/String;
    :cond_5
    instance-of v3, v2, Lorg/mozilla/javascript/Function;

    if-eqz v3, :cond_6

    .line 73
    const-string v3, "function"

    .restart local v3    # "s":Ljava/lang/String;
    goto :goto_1

    .line 75
    .end local v3    # "s":Ljava/lang/String;
    :cond_6
    const-string v3, "object"

    .restart local v3    # "s":Ljava/lang/String;
    goto :goto_1

    .line 78
    .end local v3    # "s":Ljava/lang/String;
    :cond_7
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-static {v3}, Lorg/mozilla/javascript/JavaMembers;->javaSignature(Ljava/lang/Class;)Ljava/lang/String;

    move-result-object v3

    .line 81
    .restart local v3    # "s":Ljava/lang/String;
    :goto_1
    if-eqz v1, :cond_8

    .line 82
    const/16 v4, 0x2c

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 84
    :cond_8
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 54
    .end local v2    # "value":Ljava/lang/Object;
    .end local v3    # "s":Ljava/lang/String;
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 86
    .end local v1    # "i":I
    :cond_9
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method


# virtual methods
.method public call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 126
    iget-object v0, p0, Lorg/mozilla/javascript/NativeJavaMethod;->methods:[Lorg/mozilla/javascript/MemberBox;

    array-length v0, v0

    if-eqz v0, :cond_d

    .line 130
    invoke-virtual {p0, p1, p4}, Lorg/mozilla/javascript/NativeJavaMethod;->findCachedFunction(Lorg/mozilla/javascript/Context;[Ljava/lang/Object;)I

    move-result v0

    .line 131
    .local v0, "index":I
    if-ltz v0, :cond_c

    .line 137
    iget-object v1, p0, Lorg/mozilla/javascript/NativeJavaMethod;->methods:[Lorg/mozilla/javascript/MemberBox;

    aget-object v1, v1, v0

    .line 138
    .local v1, "meth":Lorg/mozilla/javascript/MemberBox;
    iget-object v2, v1, Lorg/mozilla/javascript/MemberBox;->argTypes:[Ljava/lang/Class;

    .line 140
    .local v2, "argTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    iget-boolean v3, v1, Lorg/mozilla/javascript/MemberBox;->vararg:Z

    if-eqz v3, :cond_4

    .line 142
    array-length v3, v2

    new-array v3, v3, [Ljava/lang/Object;

    .line 143
    .local v3, "newArgs":[Ljava/lang/Object;
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    array-length v5, v2

    add-int/lit8 v5, v5, -0x1

    if-ge v4, v5, :cond_0

    .line 144
    aget-object v5, p4, v4

    aget-object v6, v2, v4

    invoke-static {v5, v6}, Lorg/mozilla/javascript/Context;->jsToJava(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v5

    aput-object v5, v3, v4

    .line 143
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 151
    .end local v4    # "i":I
    :cond_0
    array-length v4, p4

    array-length v5, v2

    if-ne v4, v5, :cond_2

    array-length v4, p4

    add-int/lit8 v4, v4, -0x1

    aget-object v4, p4, v4

    if-eqz v4, :cond_1

    array-length v4, p4

    add-int/lit8 v4, v4, -0x1

    aget-object v4, p4, v4

    instance-of v4, v4, Lorg/mozilla/javascript/NativeArray;

    if-nez v4, :cond_1

    array-length v4, p4

    add-int/lit8 v4, v4, -0x1

    aget-object v4, p4, v4

    instance-of v4, v4, Lorg/mozilla/javascript/NativeJavaArray;

    if-eqz v4, :cond_2

    .line 156
    :cond_1
    array-length v4, p4

    add-int/lit8 v4, v4, -0x1

    aget-object v4, p4, v4

    array-length v5, v2

    add-int/lit8 v5, v5, -0x1

    aget-object v5, v2, v5

    invoke-static {v4, v5}, Lorg/mozilla/javascript/Context;->jsToJava(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v4

    .local v4, "varArgs":Ljava/lang/Object;
    goto :goto_2

    .line 159
    .end local v4    # "varArgs":Ljava/lang/Object;
    :cond_2
    array-length v4, v2

    add-int/lit8 v4, v4, -0x1

    aget-object v4, v2, v4

    invoke-virtual {v4}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    move-result-object v4

    .line 160
    .local v4, "componentType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    array-length v5, p4

    array-length v6, v2

    sub-int/2addr v5, v6

    add-int/lit8 v5, v5, 0x1

    invoke-static {v4, v5}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object v5

    .line 161
    .local v5, "varArgs":Ljava/lang/Object;
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_1
    invoke-static {v5}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v7

    if-ge v6, v7, :cond_3

    .line 162
    array-length v7, v2

    add-int/lit8 v7, v7, -0x1

    add-int/2addr v7, v6

    aget-object v7, p4, v7

    invoke-static {v7, v4}, Lorg/mozilla/javascript/Context;->jsToJava(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v7

    .line 163
    .local v7, "value":Ljava/lang/Object;
    invoke-static {v5, v6, v7}, Ljava/lang/reflect/Array;->set(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 161
    .end local v7    # "value":Ljava/lang/Object;
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_3
    move-object v4, v5

    .line 168
    .end local v5    # "varArgs":Ljava/lang/Object;
    .end local v6    # "i":I
    .local v4, "varArgs":Ljava/lang/Object;
    :goto_2
    array-length v5, v2

    add-int/lit8 v5, v5, -0x1

    aput-object v4, v3, v5

    .line 170
    nop

    .line 171
    .end local v4    # "varArgs":Ljava/lang/Object;
    .end local p4    # "args":[Ljava/lang/Object;
    .local v3, "args":[Ljava/lang/Object;
    goto :goto_4

    .line 173
    .end local v3    # "args":[Ljava/lang/Object;
    .restart local p4    # "args":[Ljava/lang/Object;
    :cond_4
    move-object v3, p4

    .line 174
    .local v3, "origArgs":[Ljava/lang/Object;
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_3
    array-length v5, p4

    if-ge v4, v5, :cond_7

    .line 175
    aget-object v5, p4, v4

    .line 176
    .local v5, "arg":Ljava/lang/Object;
    aget-object v6, v2, v4

    invoke-static {v5, v6}, Lorg/mozilla/javascript/Context;->jsToJava(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v6

    .line 177
    .local v6, "coerced":Ljava/lang/Object;
    if-eq v6, v5, :cond_6

    .line 178
    if-ne v3, p4, :cond_5

    .line 179
    invoke-virtual {p4}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v7

    move-object p4, v7

    check-cast p4, [Ljava/lang/Object;

    .line 181
    :cond_5
    aput-object v6, p4, v4

    .line 174
    .end local v5    # "arg":Ljava/lang/Object;
    .end local v6    # "coerced":Ljava/lang/Object;
    :cond_6
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    :cond_7
    move-object v3, p4

    .line 186
    .end local v4    # "i":I
    .end local p4    # "args":[Ljava/lang/Object;
    .local v3, "args":[Ljava/lang/Object;
    :goto_4
    invoke-virtual {v1}, Lorg/mozilla/javascript/MemberBox;->isStatic()Z

    move-result p4

    if-eqz p4, :cond_8

    .line 187
    const/4 p4, 0x0

    .local p4, "javaObject":Ljava/lang/Object;
    goto :goto_6

    .line 189
    .end local p4    # "javaObject":Ljava/lang/Object;
    :cond_8
    move-object p4, p3

    .line 190
    .local p4, "o":Lorg/mozilla/javascript/Scriptable;
    invoke-virtual {v1}, Lorg/mozilla/javascript/MemberBox;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v4

    .line 192
    .local v4, "c":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :goto_5
    if-eqz p4, :cond_b

    .line 199
    instance-of v5, p4, Lorg/mozilla/javascript/Wrapper;

    if-eqz v5, :cond_a

    .line 200
    move-object v5, p4

    check-cast v5, Lorg/mozilla/javascript/Wrapper;

    invoke-interface {v5}, Lorg/mozilla/javascript/Wrapper;->unwrap()Ljava/lang/Object;

    move-result-object v5

    .line 201
    .local v5, "javaObject":Ljava/lang/Object;
    invoke-virtual {v4, v5}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_a

    .line 202
    move-object p4, v5

    .line 212
    .end local v4    # "c":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v5    # "javaObject":Ljava/lang/Object;
    .local p4, "javaObject":Ljava/lang/Object;
    :goto_6
    invoke-virtual {v1, p4, v3}, Lorg/mozilla/javascript/MemberBox;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 213
    .local v4, "retval":Ljava/lang/Object;
    invoke-virtual {v1}, Lorg/mozilla/javascript/MemberBox;->method()Ljava/lang/reflect/Method;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v5

    .line 226
    .local v5, "staticType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    nop

    .line 227
    invoke-virtual {p1}, Lorg/mozilla/javascript/Context;->getWrapFactory()Lorg/mozilla/javascript/WrapFactory;

    move-result-object v6

    .line 228
    invoke-virtual {v6, p1, p2, v4, v5}, Lorg/mozilla/javascript/WrapFactory;->wrap(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v6

    .line 236
    .local v6, "wrapped":Ljava/lang/Object;
    if-nez v6, :cond_9

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    if-ne v5, v7, :cond_9

    .line 237
    sget-object v6, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 239
    :cond_9
    return-object v6

    .line 205
    .end local v5    # "staticType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v6    # "wrapped":Ljava/lang/Object;
    .local v4, "c":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .local p4, "o":Lorg/mozilla/javascript/Scriptable;
    :cond_a
    invoke-interface {p4}, Lorg/mozilla/javascript/Scriptable;->getPrototype()Lorg/mozilla/javascript/Scriptable;

    move-result-object p4

    goto :goto_5

    .line 193
    :cond_b
    nop

    .line 195
    invoke-virtual {p0}, Lorg/mozilla/javascript/NativeJavaMethod;->getFunctionName()Ljava/lang/String;

    move-result-object v5

    .line 196
    invoke-static {p3}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    .line 197
    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v7

    filled-new-array {v5, v6, v7}, [Ljava/lang/Object;

    move-result-object v5

    .line 193
    const-string v6, "msg.nonjava.method"

    invoke-static {v6, v5}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v5

    throw v5

    .line 132
    .end local v1    # "meth":Lorg/mozilla/javascript/MemberBox;
    .end local v2    # "argTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    .end local v3    # "args":[Ljava/lang/Object;
    .end local v4    # "c":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .local p4, "args":[Ljava/lang/Object;
    :cond_c
    iget-object v1, p0, Lorg/mozilla/javascript/NativeJavaMethod;->methods:[Lorg/mozilla/javascript/MemberBox;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-virtual {v1}, Lorg/mozilla/javascript/MemberBox;->method()Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/reflect/Method;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v1

    .line 133
    .local v1, "c":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lorg/mozilla/javascript/NativeJavaMethod;->getFunctionName()Ljava/lang/String;

    move-result-object v3

    invoke-static {p4}, Lorg/mozilla/javascript/NativeJavaMethod;->scriptSignature([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, "."

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 134
    .local v2, "sig":Ljava/lang/String;
    const-string v3, "msg.java.no_such_method"

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v4}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v3

    throw v3

    .line 127
    .end local v0    # "index":I
    .end local v1    # "c":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v2    # "sig":Ljava/lang/String;
    :cond_d
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "No methods defined for call"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method decompile(ILjava/util/EnumSet;)Ljava/lang/String;
    .locals 3
    .param p1, "indent"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/EnumSet<",
            "Lorg/mozilla/javascript/DecompilerFlag;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 91
    .local p2, "flags":Ljava/util/EnumSet;, "Ljava/util/EnumSet<Lorg/mozilla/javascript/DecompilerFlag;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 92
    .local v0, "sb":Ljava/lang/StringBuilder;
    sget-object v1, Lorg/mozilla/javascript/DecompilerFlag;->ONLY_BODY:Lorg/mozilla/javascript/DecompilerFlag;

    invoke-virtual {p2, v1}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v1

    .line 93
    .local v1, "justbody":Z
    if-nez v1, :cond_0

    .line 94
    const-string v2, "function "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 95
    invoke-virtual {p0}, Lorg/mozilla/javascript/NativeJavaMethod;->getFunctionName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 96
    const-string v2, "() {"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 98
    :cond_0
    const-string v2, "/*\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 99
    invoke-virtual {p0}, Lorg/mozilla/javascript/NativeJavaMethod;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 100
    if-eqz v1, :cond_1

    const-string v2, "*/\n"

    goto :goto_0

    :cond_1
    const-string v2, "*/}\n"

    :goto_0
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 101
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method findCachedFunction(Lorg/mozilla/javascript/Context;[Ljava/lang/Object;)I
    .locals 3
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "args"    # [Ljava/lang/Object;

    .line 243
    iget-object v0, p0, Lorg/mozilla/javascript/NativeJavaMethod;->methods:[Lorg/mozilla/javascript/MemberBox;

    array-length v0, v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_3

    .line 244
    iget-object v0, p0, Lorg/mozilla/javascript/NativeJavaMethod;->overloadCache:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/javascript/ResolvedOverload;

    .line 245
    .local v1, "ovl":Lorg/mozilla/javascript/ResolvedOverload;
    invoke-virtual {v1, p2}, Lorg/mozilla/javascript/ResolvedOverload;->matches([Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 246
    iget v0, v1, Lorg/mozilla/javascript/ResolvedOverload;->index:I

    return v0

    .line 248
    .end local v1    # "ovl":Lorg/mozilla/javascript/ResolvedOverload;
    :cond_0
    goto :goto_0

    .line 249
    :cond_1
    iget-object v0, p0, Lorg/mozilla/javascript/NativeJavaMethod;->methods:[Lorg/mozilla/javascript/MemberBox;

    invoke-static {p1, v0, p2}, Lorg/mozilla/javascript/NativeJavaMethod;->findFunction(Lorg/mozilla/javascript/Context;[Lorg/mozilla/javascript/MemberBox;[Ljava/lang/Object;)I

    move-result v0

    .line 252
    .local v0, "index":I
    iget-object v1, p0, Lorg/mozilla/javascript/NativeJavaMethod;->overloadCache:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v1

    iget-object v2, p0, Lorg/mozilla/javascript/NativeJavaMethod;->methods:[Lorg/mozilla/javascript/MemberBox;

    array-length v2, v2

    mul-int/lit8 v2, v2, 0x2

    if-ge v1, v2, :cond_2

    .line 253
    new-instance v1, Lorg/mozilla/javascript/ResolvedOverload;

    invoke-direct {v1, p2, v0}, Lorg/mozilla/javascript/ResolvedOverload;-><init>([Ljava/lang/Object;I)V

    .line 254
    .restart local v1    # "ovl":Lorg/mozilla/javascript/ResolvedOverload;
    iget-object v2, p0, Lorg/mozilla/javascript/NativeJavaMethod;->overloadCache:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v2, v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->addIfAbsent(Ljava/lang/Object;)Z

    .line 256
    .end local v1    # "ovl":Lorg/mozilla/javascript/ResolvedOverload;
    :cond_2
    return v0

    .line 258
    .end local v0    # "index":I
    :cond_3
    iget-object v0, p0, Lorg/mozilla/javascript/NativeJavaMethod;->methods:[Lorg/mozilla/javascript/MemberBox;

    invoke-static {p1, v0, p2}, Lorg/mozilla/javascript/NativeJavaMethod;->findFunction(Lorg/mozilla/javascript/Context;[Lorg/mozilla/javascript/MemberBox;[Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public getFunctionName()Ljava/lang/String;
    .locals 1

    .line 49
    iget-object v0, p0, Lorg/mozilla/javascript/NativeJavaMethod;->functionName:Ljava/lang/String;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    .line 106
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 107
    .local v0, "sb":Ljava/lang/StringBuilder;
    const/4 v1, 0x0

    .local v1, "i":I
    iget-object v2, p0, Lorg/mozilla/javascript/NativeJavaMethod;->methods:[Lorg/mozilla/javascript/MemberBox;

    array-length v2, v2

    .local v2, "N":I
    :goto_0
    if-eq v1, v2, :cond_1

    .line 109
    iget-object v3, p0, Lorg/mozilla/javascript/NativeJavaMethod;->methods:[Lorg/mozilla/javascript/MemberBox;

    aget-object v3, v3, v1

    invoke-virtual {v3}, Lorg/mozilla/javascript/MemberBox;->isMethod()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 110
    iget-object v3, p0, Lorg/mozilla/javascript/NativeJavaMethod;->methods:[Lorg/mozilla/javascript/MemberBox;

    aget-object v3, v3, v1

    invoke-virtual {v3}, Lorg/mozilla/javascript/MemberBox;->method()Ljava/lang/reflect/Method;

    move-result-object v3

    .line 111
    .local v3, "method":Ljava/lang/reflect/Method;
    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v4

    invoke-static {v4}, Lorg/mozilla/javascript/JavaMembers;->javaSignature(Ljava/lang/Class;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 112
    const/16 v4, 0x20

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 113
    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 114
    .end local v3    # "method":Ljava/lang/reflect/Method;
    goto :goto_1

    .line 115
    :cond_0
    iget-object v3, p0, Lorg/mozilla/javascript/NativeJavaMethod;->methods:[Lorg/mozilla/javascript/MemberBox;

    aget-object v3, v3, v1

    invoke-virtual {v3}, Lorg/mozilla/javascript/MemberBox;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 117
    :goto_1
    iget-object v3, p0, Lorg/mozilla/javascript/NativeJavaMethod;->methods:[Lorg/mozilla/javascript/MemberBox;

    aget-object v3, v3, v1

    iget-object v3, v3, Lorg/mozilla/javascript/MemberBox;->argTypes:[Ljava/lang/Class;

    invoke-static {v3}, Lorg/mozilla/javascript/JavaMembers;->liveConnectSignature([Ljava/lang/Class;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 118
    const/16 v3, 0xa

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 107
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 120
    .end local v1    # "i":I
    .end local v2    # "N":I
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method
