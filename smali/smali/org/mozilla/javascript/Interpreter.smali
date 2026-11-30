.class public final Lorg/mozilla/javascript/Interpreter;
.super Lorg/mozilla/javascript/Icode;
.source "Interpreter.java"

# interfaces
.implements Lorg/mozilla/javascript/Evaluator;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/javascript/Interpreter$CallFrame;,
        Lorg/mozilla/javascript/Interpreter$GeneratorState;,
        Lorg/mozilla/javascript/Interpreter$ContinuationJump;,
        Lorg/mozilla/javascript/Interpreter$NewState;,
        Lorg/mozilla/javascript/Interpreter$ContinueLoop;,
        Lorg/mozilla/javascript/Interpreter$StateContinue;,
        Lorg/mozilla/javascript/Interpreter$NewThrowable;
    }
.end annotation


# static fields
.field private static final EXCEPTION_COST:I = 0x64

.field static final EXCEPTION_HANDLER_SLOT:I = 0x2

.field static final EXCEPTION_LOCAL_SLOT:I = 0x4

.field static final EXCEPTION_SCOPE_SLOT:I = 0x5

.field static final EXCEPTION_SLOT_SIZE:I = 0x6

.field static final EXCEPTION_TRY_END_SLOT:I = 0x1

.field static final EXCEPTION_TRY_START_SLOT:I = 0x0

.field static final EXCEPTION_TYPE_SLOT:I = 0x3

.field private static final INVOCATION_COST:I = 0x64

.field private static final undefined:Ljava/lang/Object;


# instance fields
.field itsData:Lorg/mozilla/javascript/InterpreterData;


# direct methods
.method static bridge synthetic -$$Nest$smcompareIdata(Lorg/mozilla/javascript/InterpreterData;Lorg/mozilla/javascript/InterpreterData;)Z
    .locals 0

    invoke-static {p0, p1}, Lorg/mozilla/javascript/Interpreter;->compareIdata(Lorg/mozilla/javascript/InterpreterData;Lorg/mozilla/javascript/InterpreterData;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smgetArgsArray([Ljava/lang/Object;[DII)[Ljava/lang/Object;
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lorg/mozilla/javascript/Interpreter;->getArgsArray([Ljava/lang/Object;[DII)[Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$sminitFunction(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/InterpretedFunction;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lorg/mozilla/javascript/Interpreter;->initFunction(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/InterpretedFunction;I)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 1221
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    sput-object v0, Lorg/mozilla/javascript/Interpreter;->undefined:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Lorg/mozilla/javascript/Icode;-><init>()V

    return-void
.end method

.method private static addInstructionCount(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;I)V
    .locals 3
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p2, "extra"    # I

    .line 4021
    iget v0, p0, Lorg/mozilla/javascript/Context;->instructionCount:I

    iget v1, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    iget v2, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->pcPrevBranch:I

    sub-int/2addr v1, v2

    add-int/2addr v1, p2

    add-int/2addr v0, v1

    iput v0, p0, Lorg/mozilla/javascript/Context;->instructionCount:I

    .line 4022
    iget v0, p0, Lorg/mozilla/javascript/Context;->instructionCount:I

    iget v1, p0, Lorg/mozilla/javascript/Context;->instructionThreshold:I

    if-le v0, v1, :cond_0

    .line 4023
    iget v0, p0, Lorg/mozilla/javascript/Context;->instructionCount:I

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/Context;->observeInstructionCount(I)V

    .line 4024
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/javascript/Context;->instructionCount:I

    .line 4026
    :cond_0
    return-void
.end method

.method private static bytecodeSpan(I)I
    .locals 3
    .param p0, "bytecode"    # I

    .line 817
    const/4 v0, 0x5

    const/4 v1, 0x2

    const/4 v2, 0x3

    sparse-switch p0, :sswitch_data_0

    .line 903
    invoke-static {p0}, Lorg/mozilla/javascript/Interpreter;->validBytecode(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 904
    const/4 v0, 0x1

    return v0

    .line 847
    :sswitch_0
    return v1

    .line 855
    :sswitch_1
    return v1

    .line 843
    :sswitch_2
    return v0

    .line 897
    :sswitch_3
    return v2

    .line 859
    :sswitch_4
    return v2

    .line 863
    :sswitch_5
    return v0

    .line 901
    :sswitch_6
    return v1

    .line 867
    :sswitch_7
    return v1

    .line 871
    :sswitch_8
    return v2

    .line 875
    :sswitch_9
    return v0

    .line 879
    :sswitch_a
    return v1

    .line 883
    :sswitch_b
    return v2

    .line 887
    :sswitch_c
    return v0

    .line 893
    :sswitch_d
    return v1

    .line 825
    :sswitch_e
    return v2

    .line 836
    :sswitch_f
    return v2

    .line 903
    :cond_0
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x54 -> :sswitch_f
        -0x53 -> :sswitch_f
        -0x49 -> :sswitch_e
        -0x48 -> :sswitch_e
        -0x46 -> :sswitch_e
        -0x45 -> :sswitch_e
        -0x44 -> :sswitch_d
        -0x3d -> :sswitch_f
        -0x38 -> :sswitch_d
        -0x37 -> :sswitch_d
        -0x36 -> :sswitch_c
        -0x35 -> :sswitch_b
        -0x34 -> :sswitch_a
        -0x2f -> :sswitch_9
        -0x2e -> :sswitch_8
        -0x2d -> :sswitch_7
        -0x22 -> :sswitch_6
        -0x21 -> :sswitch_5
        -0x20 -> :sswitch_4
        -0x1f -> :sswitch_3
        -0x1c -> :sswitch_f
        -0x1a -> :sswitch_2
        -0x19 -> :sswitch_2
        -0xb -> :sswitch_1
        -0xa -> :sswitch_1
        -0x9 -> :sswitch_1
        -0x8 -> :sswitch_1
        -0x7 -> :sswitch_1
        -0x6 -> :sswitch_f
        0x5 -> :sswitch_f
        0x6 -> :sswitch_f
        0x7 -> :sswitch_f
        0x37 -> :sswitch_e
        0x3e -> :sswitch_0
        0x4e -> :sswitch_e
    .end sparse-switch
.end method

.method public static captureContinuation(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/NativeContinuation;
    .locals 2
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;

    .line 3797
    iget-object v0, p0, Lorg/mozilla/javascript/Context;->lastInterpreterFrame:Ljava/lang/Object;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/javascript/Context;->lastInterpreterFrame:Ljava/lang/Object;

    instance-of v0, v0, Lorg/mozilla/javascript/Interpreter$CallFrame;

    if-eqz v0, :cond_0

    .line 3800
    iget-object v0, p0, Lorg/mozilla/javascript/Context;->lastInterpreterFrame:Ljava/lang/Object;

    check-cast v0, Lorg/mozilla/javascript/Interpreter$CallFrame;

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lorg/mozilla/javascript/Interpreter;->captureContinuation(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;Z)Lorg/mozilla/javascript/NativeContinuation;

    move-result-object v0

    return-object v0

    .line 3798
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Interpreter frames not found"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static captureContinuation(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;Z)Lorg/mozilla/javascript/NativeContinuation;
    .locals 6
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p2, "requireContinuationsTopFrame"    # Z

    .line 3805
    new-instance v0, Lorg/mozilla/javascript/NativeContinuation;

    invoke-direct {v0}, Lorg/mozilla/javascript/NativeContinuation;-><init>()V

    .line 3806
    .local v0, "c":Lorg/mozilla/javascript/NativeContinuation;
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptRuntime;->getTopCallScope(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->setObjectProtoAndParent(Lorg/mozilla/javascript/ScriptableObject;Lorg/mozilla/javascript/Scriptable;)V

    .line 3809
    move-object v1, p1

    .line 3810
    .local v1, "x":Lorg/mozilla/javascript/Interpreter$CallFrame;
    move-object v2, p1

    .line 3811
    .local v2, "outermost":Lorg/mozilla/javascript/Interpreter$CallFrame;
    :goto_0
    if-eqz v1, :cond_4

    iget-boolean v3, v1, Lorg/mozilla/javascript/Interpreter$CallFrame;->frozen:Z

    if-nez v3, :cond_4

    .line 3812
    const/4 v3, 0x1

    iput-boolean v3, v1, Lorg/mozilla/javascript/Interpreter$CallFrame;->frozen:Z

    .line 3814
    iget v4, v1, Lorg/mozilla/javascript/Interpreter$CallFrame;->savedStackTop:I

    add-int/2addr v4, v3

    .local v4, "i":I
    :goto_1
    iget-object v3, v1, Lorg/mozilla/javascript/Interpreter$CallFrame;->stack:[Ljava/lang/Object;

    array-length v3, v3

    const/4 v5, 0x0

    if-eq v4, v3, :cond_0

    .line 3816
    iget-object v3, v1, Lorg/mozilla/javascript/Interpreter$CallFrame;->stack:[Ljava/lang/Object;

    aput-object v5, v3, v4

    .line 3817
    iget-object v3, v1, Lorg/mozilla/javascript/Interpreter$CallFrame;->stackAttributes:[I

    const/4 v5, 0x0

    aput v5, v3, v4

    .line 3814
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 3819
    .end local v4    # "i":I
    :cond_0
    iget v3, v1, Lorg/mozilla/javascript/Interpreter$CallFrame;->savedCallOp:I

    const/16 v4, 0x2b

    if-eq v3, v4, :cond_2

    iget v3, v1, Lorg/mozilla/javascript/Interpreter$CallFrame;->savedCallOp:I

    const/16 v4, -0x55

    if-ne v3, v4, :cond_1

    goto :goto_2

    .line 3823
    :cond_1
    iget v3, v1, Lorg/mozilla/javascript/Interpreter$CallFrame;->savedCallOp:I

    const/16 v4, 0x1e

    if-eq v3, v4, :cond_3

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    goto :goto_3

    .line 3821
    :cond_2
    :goto_2
    iget-object v3, v1, Lorg/mozilla/javascript/Interpreter$CallFrame;->stack:[Ljava/lang/Object;

    iget v4, v1, Lorg/mozilla/javascript/Interpreter$CallFrame;->savedStackTop:I

    aput-object v5, v3, v4

    .line 3828
    :cond_3
    :goto_3
    move-object v2, v1

    .line 3829
    iget-object v1, v1, Lorg/mozilla/javascript/Interpreter$CallFrame;->parentFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    goto :goto_0

    .line 3832
    :cond_4
    if-eqz p2, :cond_7

    .line 3833
    :goto_4
    iget-object v3, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->parentFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    if-eqz v3, :cond_5

    iget-object v2, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->parentFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    goto :goto_4

    .line 3835
    :cond_5
    iget-boolean v3, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->isContinuationsTopFrame:Z

    if-eqz v3, :cond_6

    goto :goto_5

    .line 3836
    :cond_6
    new-instance v3, Ljava/lang/IllegalStateException;

    const-string v4, "Cannot capture continuation from JavaScript code not called directly by executeScriptWithContinuations or callFunctionWithContinuations"

    invoke-direct {v3, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 3844
    :cond_7
    :goto_5
    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/NativeContinuation;->initImplementation(Ljava/lang/Object;)V

    .line 3845
    return-object v0
.end method

.method private static captureFrameForGenerator(Lorg/mozilla/javascript/Interpreter$CallFrame;)Lorg/mozilla/javascript/Interpreter$CallFrame;
    .locals 3
    .param p0, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;

    .line 410
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->frozen:Z

    .line 411
    invoke-virtual {p0}, Lorg/mozilla/javascript/Interpreter$CallFrame;->cloneFrozen()Lorg/mozilla/javascript/Interpreter$CallFrame;

    move-result-object v0

    .line 412
    .local v0, "result":Lorg/mozilla/javascript/Interpreter$CallFrame;
    const/4 v1, 0x0

    iput-boolean v1, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->frozen:Z

    .line 415
    const/4 v2, 0x0

    iput-object v2, v0, Lorg/mozilla/javascript/Interpreter$CallFrame;->parentFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    .line 416
    iput v1, v0, Lorg/mozilla/javascript/Interpreter$CallFrame;->frameIndex:I

    .line 418
    return-object v0
.end method

.method private static compareIdata(Lorg/mozilla/javascript/InterpreterData;Lorg/mozilla/javascript/InterpreterData;)Z
    .locals 2
    .param p0, "i1"    # Lorg/mozilla/javascript/InterpreterData;
    .param p1, "i2"    # Lorg/mozilla/javascript/InterpreterData;

    .line 355
    if-eq p0, p1, :cond_1

    invoke-static {p0}, Lorg/mozilla/javascript/Interpreter;->getRawSource(Lorg/mozilla/javascript/InterpreterData;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1}, Lorg/mozilla/javascript/Interpreter;->getRawSource(Lorg/mozilla/javascript/InterpreterData;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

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

.method private static doAdd([Ljava/lang/Object;[DILorg/mozilla/javascript/Context;)V
    .locals 9
    .param p0, "stack"    # [Ljava/lang/Object;
    .param p1, "sDbl"    # [D
    .param p2, "stackTop"    # I
    .param p3, "cx"    # Lorg/mozilla/javascript/Context;

    .line 3894
    add-int/lit8 v0, p2, 0x1

    aget-object v0, p0, v0

    .line 3895
    .local v0, "rhs":Ljava/lang/Object;
    aget-object v1, p0, p2

    .line 3898
    .local v1, "lhs":Ljava/lang/Object;
    sget-object v2, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    const-string v3, "BigInt"

    const-string v4, "msg.cant.convert.to.number"

    if-ne v0, v2, :cond_1

    .line 3899
    add-int/lit8 v2, p2, 0x1

    aget-wide v5, p1, v2

    .line 3900
    .local v5, "d":D
    sget-object v2, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v1, v2, :cond_0

    .line 3901
    aget-wide v2, p1, p2

    add-double/2addr v2, v5

    aput-wide v2, p1, p2

    .line 3902
    return-void

    .line 3904
    :cond_0
    const/4 v2, 0x1

    .local v2, "leftRightOrder":Z
    goto :goto_0

    .line 3906
    .end local v2    # "leftRightOrder":Z
    .end local v5    # "d":D
    :cond_1
    sget-object v2, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v1, v2, :cond_8

    .line 3907
    aget-wide v5, p1, p2

    .line 3908
    .restart local v5    # "d":D
    move-object v1, v0

    .line 3909
    const/4 v2, 0x0

    .line 3945
    .restart local v2    # "leftRightOrder":Z
    :goto_0
    instance-of v7, v1, Lorg/mozilla/javascript/Scriptable;

    if-eqz v7, :cond_3

    .line 3946
    invoke-static {v5, v6}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v0

    .line 3947
    if-nez v2, :cond_2

    .line 3948
    move-object v3, v1

    .line 3949
    .local v3, "tmp":Ljava/lang/Object;
    move-object v1, v0

    .line 3950
    move-object v0, v3

    .line 3952
    .end local v3    # "tmp":Ljava/lang/Object;
    :cond_2
    invoke-static {v1, v0, p3}, Lorg/mozilla/javascript/ScriptRuntime;->add(Ljava/lang/Object;Ljava/lang/Object;Lorg/mozilla/javascript/Context;)Ljava/lang/Object;

    move-result-object v3

    aput-object v3, p0, p2

    goto :goto_3

    .line 3953
    :cond_3
    instance-of v7, v1, Ljava/lang/CharSequence;

    if-eqz v7, :cond_5

    .line 3954
    const/16 v3, 0xa

    invoke-static {v5, v6, v3}, Lorg/mozilla/javascript/ScriptRuntime;->numberToString(DI)Ljava/lang/String;

    move-result-object v3

    .line 3955
    .local v3, "rstr":Ljava/lang/CharSequence;
    if-eqz v2, :cond_4

    .line 3956
    new-instance v4, Lorg/mozilla/javascript/ConsString;

    move-object v7, v1

    check-cast v7, Ljava/lang/CharSequence;

    invoke-direct {v4, v7, v3}, Lorg/mozilla/javascript/ConsString;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    aput-object v4, p0, p2

    goto :goto_1

    .line 3958
    :cond_4
    new-instance v4, Lorg/mozilla/javascript/ConsString;

    move-object v7, v1

    check-cast v7, Ljava/lang/CharSequence;

    invoke-direct {v4, v3, v7}, Lorg/mozilla/javascript/ConsString;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    aput-object v4, p0, p2

    .line 3960
    .end local v3    # "rstr":Ljava/lang/CharSequence;
    :goto_1
    goto :goto_3

    .line 3961
    :cond_5
    instance-of v7, v1, Ljava/lang/Number;

    if-eqz v7, :cond_6

    move-object v7, v1

    check-cast v7, Ljava/lang/Number;

    goto :goto_2

    :cond_6
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toNumeric(Ljava/lang/Object;)Ljava/lang/Number;

    move-result-object v7

    .line 3962
    .local v7, "lNum":Ljava/lang/Number;
    :goto_2
    instance-of v8, v7, Ljava/math/BigInteger;

    if-nez v8, :cond_7

    .line 3965
    sget-object v3, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    aput-object v3, p0, p2

    .line 3966
    invoke-virtual {v7}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v3

    add-double/2addr v3, v5

    aput-wide v3, p1, p2

    .line 3969
    .end local v7    # "lNum":Ljava/lang/Number;
    :goto_3
    return-void

    .line 3963
    .restart local v7    # "lNum":Ljava/lang/Number;
    :cond_7
    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v4, v3}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v3

    throw v3

    .line 3912
    .end local v2    # "leftRightOrder":Z
    .end local v5    # "d":D
    .end local v7    # "lNum":Ljava/lang/Number;
    :cond_8
    instance-of v2, v1, Lorg/mozilla/javascript/Scriptable;

    if-nez v2, :cond_11

    instance-of v2, v0, Lorg/mozilla/javascript/Scriptable;

    if-eqz v2, :cond_9

    goto/16 :goto_6

    .line 3917
    :cond_9
    instance-of v2, v1, Ljava/lang/CharSequence;

    if-eqz v2, :cond_b

    .line 3918
    instance-of v2, v0, Ljava/lang/CharSequence;

    if-eqz v2, :cond_a

    .line 3919
    new-instance v2, Lorg/mozilla/javascript/ConsString;

    move-object v3, v1

    check-cast v3, Ljava/lang/CharSequence;

    move-object v4, v0

    check-cast v4, Ljava/lang/CharSequence;

    invoke-direct {v2, v3, v4}, Lorg/mozilla/javascript/ConsString;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    aput-object v2, p0, p2

    goto/16 :goto_7

    .line 3921
    :cond_a
    new-instance v2, Lorg/mozilla/javascript/ConsString;

    move-object v3, v1

    check-cast v3, Ljava/lang/CharSequence;

    .line 3922
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->toCharSequence(Ljava/lang/Object;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Lorg/mozilla/javascript/ConsString;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    aput-object v2, p0, p2

    goto :goto_7

    .line 3924
    :cond_b
    instance-of v2, v0, Ljava/lang/CharSequence;

    if-eqz v2, :cond_c

    .line 3925
    new-instance v2, Lorg/mozilla/javascript/ConsString;

    .line 3926
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toCharSequence(Ljava/lang/Object;)Ljava/lang/CharSequence;

    move-result-object v3

    move-object v4, v0

    check-cast v4, Ljava/lang/CharSequence;

    invoke-direct {v2, v3, v4}, Lorg/mozilla/javascript/ConsString;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    aput-object v2, p0, p2

    goto :goto_7

    .line 3929
    :cond_c
    instance-of v2, v1, Ljava/lang/Number;

    if-eqz v2, :cond_d

    move-object v2, v1

    check-cast v2, Ljava/lang/Number;

    goto :goto_4

    :cond_d
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toNumeric(Ljava/lang/Object;)Ljava/lang/Number;

    move-result-object v2

    .line 3930
    .local v2, "lNum":Ljava/lang/Number;
    :goto_4
    instance-of v5, v0, Ljava/lang/Number;

    if-eqz v5, :cond_e

    move-object v5, v0

    check-cast v5, Ljava/lang/Number;

    goto :goto_5

    :cond_e
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->toNumeric(Ljava/lang/Object;)Ljava/lang/Number;

    move-result-object v5

    .line 3932
    .local v5, "rNum":Ljava/lang/Number;
    :goto_5
    instance-of v6, v2, Ljava/math/BigInteger;

    if-eqz v6, :cond_f

    instance-of v6, v5, Ljava/math/BigInteger;

    if-eqz v6, :cond_f

    .line 3933
    move-object v3, v2

    check-cast v3, Ljava/math/BigInteger;

    move-object v4, v5

    check-cast v4, Ljava/math/BigInteger;

    invoke-virtual {v3, v4}, Ljava/math/BigInteger;->add(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v3

    aput-object v3, p0, p2

    goto :goto_7

    .line 3934
    :cond_f
    instance-of v6, v2, Ljava/math/BigInteger;

    if-nez v6, :cond_10

    instance-of v6, v5, Ljava/math/BigInteger;

    if-nez v6, :cond_10

    .line 3937
    sget-object v3, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    aput-object v3, p0, p2

    .line 3938
    invoke-virtual {v2}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v3

    invoke-virtual {v5}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v6

    add-double/2addr v3, v6

    aput-wide v3, p1, p2

    goto :goto_7

    .line 3935
    :cond_10
    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v4, v3}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v3

    throw v3

    .line 3913
    .end local v2    # "lNum":Ljava/lang/Number;
    .end local v5    # "rNum":Ljava/lang/Number;
    :cond_11
    :goto_6
    invoke-static {v1, v0, p3}, Lorg/mozilla/javascript/ScriptRuntime;->add(Ljava/lang/Object;Ljava/lang/Object;Lorg/mozilla/javascript/Context;)Ljava/lang/Object;

    move-result-object v2

    aput-object v2, p0, p2

    .line 3941
    :goto_7
    return-void
.end method

.method private static doArithmetic(Lorg/mozilla/javascript/Interpreter$CallFrame;I[Ljava/lang/Object;[DI)I
    .locals 5
    .param p0, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p1, "op"    # I
    .param p2, "stack"    # [Ljava/lang/Object;
    .param p3, "sDbl"    # [D
    .param p4, "stackTop"    # I

    .line 3973
    add-int/lit8 v0, p4, -0x1

    invoke-static {p0, v0}, Lorg/mozilla/javascript/Interpreter;->stack_numeric(Lorg/mozilla/javascript/Interpreter$CallFrame;I)Ljava/lang/Number;

    move-result-object v0

    .line 3974
    .local v0, "lNum":Ljava/lang/Number;
    invoke-static {p0, p4}, Lorg/mozilla/javascript/Interpreter;->stack_numeric(Lorg/mozilla/javascript/Interpreter$CallFrame;I)Ljava/lang/Number;

    move-result-object v1

    .line 3975
    .local v1, "rNum":Ljava/lang/Number;
    add-int/lit8 p4, p4, -0x1

    .line 3977
    const/4 v2, 0x0

    .line 3978
    .local v2, "result":Ljava/lang/Number;
    sparse-switch p1, :sswitch_data_0

    goto :goto_0

    .line 3992
    :sswitch_0
    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->exponentiate(Ljava/lang/Number;Ljava/lang/Number;)Ljava/lang/Number;

    move-result-object v2

    goto :goto_0

    .line 3989
    :sswitch_1
    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->remainder(Ljava/lang/Number;Ljava/lang/Number;)Ljava/lang/Number;

    move-result-object v2

    .line 3990
    goto :goto_0

    .line 3986
    :sswitch_2
    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->divide(Ljava/lang/Number;Ljava/lang/Number;)Ljava/lang/Number;

    move-result-object v2

    .line 3987
    goto :goto_0

    .line 3983
    :sswitch_3
    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->multiply(Ljava/lang/Number;Ljava/lang/Number;)Ljava/lang/Number;

    move-result-object v2

    .line 3984
    goto :goto_0

    .line 3980
    :sswitch_4
    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->subtract(Ljava/lang/Number;Ljava/lang/Number;)Ljava/lang/Number;

    move-result-object v2

    .line 3981
    nop

    .line 3996
    :goto_0
    instance-of v3, v2, Ljava/math/BigInteger;

    if-eqz v3, :cond_0

    .line 3997
    aput-object v2, p2, p4

    goto :goto_1

    .line 3999
    :cond_0
    sget-object v3, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    aput-object v3, p2, p4

    .line 4000
    invoke-virtual {v2}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v3

    aput-wide v3, p3, p4

    .line 4002
    :goto_1
    return p4

    :sswitch_data_0
    .sparse-switch
        0x16 -> :sswitch_4
        0x17 -> :sswitch_3
        0x18 -> :sswitch_2
        0x19 -> :sswitch_1
        0x51 -> :sswitch_0
    .end sparse-switch
.end method

.method private static doBitNOT(Lorg/mozilla/javascript/Interpreter$CallFrame;[Ljava/lang/Object;[DI)I
    .locals 4
    .param p0, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p1, "stack"    # [Ljava/lang/Object;
    .param p2, "sDbl"    # [D
    .param p3, "stackTop"    # I

    .line 3102
    invoke-static {p0, p3}, Lorg/mozilla/javascript/Interpreter;->stack_numeric(Lorg/mozilla/javascript/Interpreter$CallFrame;I)Ljava/lang/Number;

    move-result-object v0

    .line 3103
    .local v0, "value":Ljava/lang/Number;
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->bitwiseNOT(Ljava/lang/Number;)Ljava/lang/Number;

    move-result-object v1

    .line 3104
    .local v1, "result":Ljava/lang/Number;
    instance-of v2, v1, Ljava/math/BigInteger;

    if-eqz v2, :cond_0

    .line 3105
    aput-object v1, p1, p3

    goto :goto_0

    .line 3107
    :cond_0
    sget-object v2, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    aput-object v2, p1, p3

    .line 3108
    invoke-virtual {v1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v2

    aput-wide v2, p2, p3

    .line 3110
    :goto_0
    return p3
.end method

.method private static doBitOp(Lorg/mozilla/javascript/Interpreter$CallFrame;I[Ljava/lang/Object;[DI)I
    .locals 5
    .param p0, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p1, "op"    # I
    .param p2, "stack"    # [Ljava/lang/Object;
    .param p3, "sDbl"    # [D
    .param p4, "stackTop"    # I

    .line 3069
    add-int/lit8 v0, p4, -0x1

    invoke-static {p0, v0}, Lorg/mozilla/javascript/Interpreter;->stack_numeric(Lorg/mozilla/javascript/Interpreter$CallFrame;I)Ljava/lang/Number;

    move-result-object v0

    .line 3070
    .local v0, "lValue":Ljava/lang/Number;
    invoke-static {p0, p4}, Lorg/mozilla/javascript/Interpreter;->stack_numeric(Lorg/mozilla/javascript/Interpreter$CallFrame;I)Ljava/lang/Number;

    move-result-object v1

    .line 3071
    .local v1, "rValue":Ljava/lang/Number;
    add-int/lit8 p4, p4, -0x1

    .line 3073
    const/4 v2, 0x0

    .line 3074
    .local v2, "result":Ljava/lang/Number;
    sparse-switch p1, :sswitch_data_0

    goto :goto_0

    .line 3088
    :sswitch_0
    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->signedRightShift(Ljava/lang/Number;Ljava/lang/Number;)Ljava/lang/Number;

    move-result-object v2

    goto :goto_0

    .line 3085
    :sswitch_1
    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->leftShift(Ljava/lang/Number;Ljava/lang/Number;)Ljava/lang/Number;

    move-result-object v2

    .line 3086
    goto :goto_0

    .line 3076
    :sswitch_2
    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->bitwiseAND(Ljava/lang/Number;Ljava/lang/Number;)Ljava/lang/Number;

    move-result-object v2

    .line 3077
    goto :goto_0

    .line 3082
    :sswitch_3
    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->bitwiseXOR(Ljava/lang/Number;Ljava/lang/Number;)Ljava/lang/Number;

    move-result-object v2

    .line 3083
    goto :goto_0

    .line 3079
    :sswitch_4
    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->bitwiseOR(Ljava/lang/Number;Ljava/lang/Number;)Ljava/lang/Number;

    move-result-object v2

    .line 3080
    nop

    .line 3092
    :goto_0
    instance-of v3, v2, Ljava/math/BigInteger;

    if-eqz v3, :cond_0

    .line 3093
    aput-object v2, p2, p4

    goto :goto_1

    .line 3095
    :cond_0
    sget-object v3, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    aput-object v3, p2, p4

    .line 3096
    invoke-virtual {v2}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v3

    aput-wide v3, p3, p4

    .line 3098
    :goto_1
    return p4

    :sswitch_data_0
    .sparse-switch
        0x9 -> :sswitch_4
        0xa -> :sswitch_3
        0xb -> :sswitch_2
        0x12 -> :sswitch_1
        0x13 -> :sswitch_0
    .end sparse-switch
.end method

.method private static final doCallByteCode(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;ZIII)Lorg/mozilla/javascript/Interpreter$NewState;
    .locals 18
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p2, "instructionCounting"    # Z
    .param p3, "op"    # I
    .param p4, "stackTop"    # I
    .param p5, "indexReg"    # I

    .line 2798
    move-object/from16 v0, p0

    move-object/from16 v6, p1

    move/from16 v10, p3

    move/from16 v1, p5

    iget-object v2, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->stack:[Ljava/lang/Object;

    .line 2799
    .local v2, "stack":[Ljava/lang/Object;
    iget-object v3, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->sDbl:[D

    .line 2801
    .local v3, "sDbl":[D
    if-eqz p2, :cond_0

    .line 2802
    iget v4, v0, Lorg/mozilla/javascript/Context;->instructionCount:I

    add-int/lit8 v4, v4, 0x64

    iput v4, v0, Lorg/mozilla/javascript/Context;->instructionCount:I

    .line 2806
    :cond_0
    add-int/lit8 v4, v1, 0x1

    sub-int v11, p4, v4

    .line 2810
    .end local p4    # "stackTop":I
    .local v11, "stackTop":I
    aget-object v4, v2, v11

    check-cast v4, Lorg/mozilla/javascript/Callable;

    .line 2811
    .local v4, "fun":Lorg/mozilla/javascript/Callable;
    add-int/lit8 v5, v11, 0x1

    aget-object v5, v2, v5

    check-cast v5, Lorg/mozilla/javascript/Scriptable;

    .line 2813
    .local v5, "funThisObj":Lorg/mozilla/javascript/Scriptable;
    instance-of v7, v4, Lorg/mozilla/javascript/BaseFunction;

    const/4 v12, 0x0

    if-eqz v7, :cond_1

    move-object v7, v4

    check-cast v7, Lorg/mozilla/javascript/BaseFunction;

    invoke-virtual {v7}, Lorg/mozilla/javascript/BaseFunction;->getHomeObject()Lorg/mozilla/javascript/Scriptable;

    move-result-object v7

    goto :goto_0

    :cond_1
    move-object v7, v12

    .line 2814
    .local v7, "funHomeObj":Lorg/mozilla/javascript/Scriptable;
    :goto_0
    const/16 v8, -0x55

    if-ne v10, v8, :cond_2

    .line 2819
    iget-object v5, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->thisObj:Lorg/mozilla/javascript/Scriptable;

    .line 2822
    :cond_2
    const/16 v8, 0x4c

    if-ne v10, v8, :cond_3

    .line 2823
    add-int/lit8 v8, v11, 0x2

    invoke-static {v2, v3, v8, v1}, Lorg/mozilla/javascript/Interpreter;->getArgsArray([Ljava/lang/Object;[DII)[Ljava/lang/Object;

    move-result-object v8

    .line 2824
    .local v8, "outArgs":[Ljava/lang/Object;
    nop

    .line 2825
    invoke-static {v4, v5, v8, v0}, Lorg/mozilla/javascript/ScriptRuntime;->callRef(Lorg/mozilla/javascript/Callable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/Ref;

    move-result-object v9

    aput-object v9, v2, v11

    .line 2828
    new-instance v9, Lorg/mozilla/javascript/Interpreter$ContinueLoop;

    invoke-direct {v9, v6, v11, v1, v12}, Lorg/mozilla/javascript/Interpreter$ContinueLoop;-><init>(Lorg/mozilla/javascript/Interpreter$CallFrame;IILorg/mozilla/javascript/Interpreter-IA;)V

    return-object v9

    .line 2830
    .end local v8    # "outArgs":[Ljava/lang/Object;
    :cond_3
    iget-object v8, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    .line 2831
    .local v8, "calleeScope":Lorg/mozilla/javascript/Scriptable;
    iget-boolean v9, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->useActivation:Z

    if-eqz v9, :cond_4

    .line 2832
    iget-object v9, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    invoke-static {v9}, Lorg/mozilla/javascript/ScriptableObject;->getTopLevelScope(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v8

    move-object v13, v4

    move-object v9, v8

    move v4, v1

    move-object v1, v2

    move-object v2, v3

    move-object v8, v7

    move-object v7, v5

    goto :goto_1

    .line 2831
    :cond_4
    move-object v13, v4

    move-object v9, v8

    move v4, v1

    move-object v1, v2

    move-object v2, v3

    move-object v8, v7

    move-object v7, v5

    .line 2842
    .end local v3    # "sDbl":[D
    .end local v5    # "funThisObj":Lorg/mozilla/javascript/Scriptable;
    .end local p5    # "indexReg":I
    .local v1, "stack":[Ljava/lang/Object;
    .local v2, "sDbl":[D
    .local v4, "indexReg":I
    .local v7, "funThisObj":Lorg/mozilla/javascript/Scriptable;
    .local v8, "funHomeObj":Lorg/mozilla/javascript/Scriptable;
    .local v9, "calleeScope":Lorg/mozilla/javascript/Scriptable;
    .local v13, "fun":Lorg/mozilla/javascript/Callable;
    :goto_1
    instance-of v3, v13, Lorg/mozilla/javascript/ArrowFunction;

    if-eqz v3, :cond_5

    .line 2843
    move-object v3, v13

    check-cast v3, Lorg/mozilla/javascript/ArrowFunction;

    .line 2844
    .local v3, "afun":Lorg/mozilla/javascript/ArrowFunction;
    invoke-virtual {v3}, Lorg/mozilla/javascript/ArrowFunction;->getTargetFunction()Lorg/mozilla/javascript/Callable;

    move-result-object v13

    .line 2845
    invoke-virtual {v3, v0}, Lorg/mozilla/javascript/ArrowFunction;->getCallThis(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v7

    .line 2846
    invoke-virtual {v3}, Lorg/mozilla/javascript/ArrowFunction;->getBoundHomeObject()Lorg/mozilla/javascript/Scriptable;

    move-result-object v8

    .line 2847
    .end local v3    # "afun":Lorg/mozilla/javascript/ArrowFunction;
    goto :goto_1

    :cond_5
    instance-of v3, v13, Lorg/mozilla/javascript/LambdaConstructor;

    if-eqz v3, :cond_6

    .line 2848
    move-object v14, v6

    goto/16 :goto_4

    .line 2849
    :cond_6
    instance-of v3, v13, Lorg/mozilla/javascript/LambdaFunction;

    if-eqz v3, :cond_7

    .line 2850
    move-object v3, v13

    check-cast v3, Lorg/mozilla/javascript/LambdaFunction;

    invoke-virtual {v3}, Lorg/mozilla/javascript/LambdaFunction;->getTarget()Lorg/mozilla/javascript/Callable;

    move-result-object v13

    goto :goto_1

    .line 2851
    :cond_7
    instance-of v3, v13, Lorg/mozilla/javascript/BoundFunction;

    const/4 v15, 0x2

    if-eqz v3, :cond_9

    .line 2852
    move-object v3, v13

    check-cast v3, Lorg/mozilla/javascript/BoundFunction;

    .line 2853
    .local v3, "bfun":Lorg/mozilla/javascript/BoundFunction;
    invoke-virtual {v3}, Lorg/mozilla/javascript/BoundFunction;->getTargetFunction()Lorg/mozilla/javascript/Callable;

    move-result-object v13

    .line 2854
    invoke-virtual {v3, v0, v9}, Lorg/mozilla/javascript/BoundFunction;->getCallThis(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v7

    .line 2855
    invoke-virtual {v3}, Lorg/mozilla/javascript/BoundFunction;->getBoundArgs()[Ljava/lang/Object;

    move-result-object v5

    .line 2856
    .local v5, "boundArgs":[Ljava/lang/Object;
    array-length v12, v5

    .line 2857
    .local v12, "blen":I
    if-lez v12, :cond_8

    .line 2858
    add-int v16, v12, v11

    add-int/lit8 v16, v16, 0x2

    add-int v15, v16, v4

    invoke-virtual {v6, v15}, Lorg/mozilla/javascript/Interpreter$CallFrame;->ensureStackLength(I)[Ljava/lang/Object;

    move-result-object v1

    .line 2859
    iget-object v2, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->sDbl:[D

    .line 2860
    add-int/lit8 v15, v11, 0x2

    add-int/lit8 v16, v11, 0x2

    add-int v14, v16, v12

    invoke-static {v1, v15, v1, v14, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2861
    add-int/lit8 v14, v11, 0x2

    add-int/lit8 v15, v11, 0x2

    add-int/2addr v15, v12

    invoke-static {v2, v14, v2, v15, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2862
    add-int/lit8 v14, v11, 0x2

    const/4 v15, 0x0

    invoke-static {v5, v15, v1, v14, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2863
    add-int/2addr v4, v12

    .line 2865
    .end local v3    # "bfun":Lorg/mozilla/javascript/BoundFunction;
    .end local v5    # "boundArgs":[Ljava/lang/Object;
    .end local v12    # "blen":I
    :cond_8
    const/4 v12, 0x0

    goto :goto_1

    :cond_9
    instance-of v3, v13, Lorg/mozilla/javascript/IdFunctionObject;

    if-eqz v3, :cond_f

    .line 2866
    move-object v12, v13

    check-cast v12, Lorg/mozilla/javascript/IdFunctionObject;

    .line 2870
    .local v12, "ifun":Lorg/mozilla/javascript/IdFunctionObject;
    invoke-static {v12}, Lorg/mozilla/javascript/BaseFunction;->isApplyOrCall(Lorg/mozilla/javascript/IdFunctionObject;)Z

    move-result v3

    if-eqz v3, :cond_e

    .line 2872
    invoke-static {v7}, Lorg/mozilla/javascript/ScriptRuntime;->getCallable(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Callable;

    move-result-object v5

    .line 2874
    .end local v13    # "fun":Lorg/mozilla/javascript/Callable;
    .local v5, "fun":Lorg/mozilla/javascript/Callable;
    add-int/lit8 v3, v11, 0x2

    invoke-static/range {v0 .. v6}, Lorg/mozilla/javascript/Interpreter;->getApplyThis(Lorg/mozilla/javascript/Context;[Ljava/lang/Object;[DIILorg/mozilla/javascript/Callable;Lorg/mozilla/javascript/Interpreter$CallFrame;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v7

    .line 2875
    move-object v14, v6

    invoke-static {v12}, Lorg/mozilla/javascript/BaseFunction;->isApply(Lorg/mozilla/javascript/IdFunctionObject;)Z

    move-result v3

    if-eqz v3, :cond_b

    .line 2880
    if-ge v4, v15, :cond_a

    .line 2881
    sget-object v3, Lorg/mozilla/javascript/ScriptRuntime;->emptyArgs:[Ljava/lang/Object;

    goto :goto_2

    .line 2882
    :cond_a
    add-int/lit8 v3, v11, 0x3

    aget-object v3, v1, v3

    invoke-static {v0, v3}, Lorg/mozilla/javascript/ScriptRuntime;->getApplyArguments(Lorg/mozilla/javascript/Context;Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v3

    :goto_2
    nop

    .line 2883
    .local v3, "callArgs":[Ljava/lang/Object;
    array-length v6, v3

    .line 2884
    .local v6, "alen":I
    add-int v13, v6, v11

    add-int/2addr v13, v15

    invoke-virtual {v14, v13}, Lorg/mozilla/javascript/Interpreter$CallFrame;->ensureStackLength(I)[Ljava/lang/Object;

    move-result-object v1

    .line 2885
    iget-object v2, v14, Lorg/mozilla/javascript/Interpreter$CallFrame;->sDbl:[D

    .line 2886
    add-int/lit8 v13, v11, 0x2

    const/4 v15, 0x0

    invoke-static {v3, v15, v1, v13, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2887
    nop

    .line 2888
    .end local v3    # "callArgs":[Ljava/lang/Object;
    .end local v4    # "indexReg":I
    .local v6, "indexReg":I
    move v4, v6

    goto :goto_3

    .line 2890
    .end local v6    # "indexReg":I
    .restart local v4    # "indexReg":I
    :cond_b
    if-lez v4, :cond_d

    .line 2891
    const/4 v3, 0x1

    if-le v4, v3, :cond_c

    .line 2892
    add-int/lit8 v3, v11, 0x3

    add-int/lit8 v6, v11, 0x2

    add-int/lit8 v13, v4, -0x1

    invoke-static {v1, v3, v1, v6, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2894
    add-int/lit8 v3, v11, 0x3

    add-int/lit8 v6, v11, 0x2

    add-int/lit8 v13, v4, -0x1

    invoke-static {v2, v3, v2, v6, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2897
    :cond_c
    add-int/lit8 v4, v4, -0x1

    .line 2905
    .end local v12    # "ifun":Lorg/mozilla/javascript/IdFunctionObject;
    :cond_d
    :goto_3
    move-object v13, v5

    move-object v6, v14

    const/4 v12, 0x0

    goto/16 :goto_1

    .line 2870
    .end local v5    # "fun":Lorg/mozilla/javascript/Callable;
    .restart local v12    # "ifun":Lorg/mozilla/javascript/IdFunctionObject;
    .restart local v13    # "fun":Lorg/mozilla/javascript/Callable;
    :cond_e
    move-object v14, v6

    goto :goto_4

    .line 2905
    .end local v12    # "ifun":Lorg/mozilla/javascript/IdFunctionObject;
    :cond_f
    move-object v14, v6

    instance-of v3, v13, Lorg/mozilla/javascript/ScriptRuntime$NoSuchMethodShim;

    if-eqz v3, :cond_10

    .line 2906
    move-object v3, v13

    check-cast v3, Lorg/mozilla/javascript/ScriptRuntime$NoSuchMethodShim;

    .line 2910
    .local v3, "nsmfun":Lorg/mozilla/javascript/ScriptRuntime$NoSuchMethodShim;
    add-int/lit8 v5, v11, 0x4

    invoke-virtual {v14, v5}, Lorg/mozilla/javascript/Interpreter$CallFrame;->ensureStackLength(I)[Ljava/lang/Object;

    move-result-object v1

    .line 2911
    iget-object v2, v14, Lorg/mozilla/javascript/Interpreter$CallFrame;->sDbl:[D

    .line 2912
    add-int/lit8 v5, v11, 0x2

    invoke-static {v1, v2, v5, v4}, Lorg/mozilla/javascript/Interpreter;->getArgsArray([Ljava/lang/Object;[DII)[Ljava/lang/Object;

    move-result-object v5

    .line 2913
    .local v5, "elements":[Ljava/lang/Object;
    iget-object v13, v3, Lorg/mozilla/javascript/ScriptRuntime$NoSuchMethodShim;->noSuchMethodMethod:Lorg/mozilla/javascript/Callable;

    .line 2914
    add-int/lit8 v6, v11, 0x2

    iget-object v12, v3, Lorg/mozilla/javascript/ScriptRuntime$NoSuchMethodShim;->methodName:Ljava/lang/String;

    aput-object v12, v1, v6

    .line 2915
    add-int/lit8 v6, v11, 0x3

    invoke-virtual {v0, v9, v5}, Lorg/mozilla/javascript/Context;->newArray(Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v12

    aput-object v12, v1, v6

    .line 2916
    const/4 v4, 0x2

    .line 2917
    .end local v3    # "nsmfun":Lorg/mozilla/javascript/ScriptRuntime$NoSuchMethodShim;
    .end local v5    # "elements":[Ljava/lang/Object;
    move-object v6, v14

    const/4 v12, 0x0

    goto/16 :goto_1

    :cond_10
    if-eqz v13, :cond_18

    .line 2926
    :goto_4
    instance-of v3, v13, Lorg/mozilla/javascript/InterpretedFunction;

    if-eqz v3, :cond_14

    .line 2927
    move-object v3, v8

    .end local v8    # "funHomeObj":Lorg/mozilla/javascript/Scriptable;
    .local v3, "funHomeObj":Lorg/mozilla/javascript/Scriptable;
    move-object v8, v13

    check-cast v8, Lorg/mozilla/javascript/InterpretedFunction;

    .line 2928
    .local v8, "ifun":Lorg/mozilla/javascript/InterpretedFunction;
    iget-object v5, v14, Lorg/mozilla/javascript/Interpreter$CallFrame;->fnOrScript:Lorg/mozilla/javascript/InterpretedFunction;

    iget-object v5, v5, Lorg/mozilla/javascript/InterpretedFunction;->securityDomain:Ljava/lang/Object;

    iget-object v6, v8, Lorg/mozilla/javascript/InterpretedFunction;->securityDomain:Ljava/lang/Object;

    if-ne v5, v6, :cond_13

    .line 2929
    move-object/from16 v5, p1

    .line 2930
    .local v5, "callParentFrame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    const/16 v12, -0x3e

    if-ne v10, v12, :cond_11

    .line 2948
    iget-object v5, v14, Lorg/mozilla/javascript/Interpreter$CallFrame;->parentFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    .line 2952
    const/4 v6, 0x0

    invoke-static {v0, v14, v6}, Lorg/mozilla/javascript/Interpreter;->exitFrame(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;Ljava/lang/Object;)V

    .line 2954
    :cond_11
    add-int/lit8 v6, v11, 0x2

    .line 2955
    move/from16 v17, v4

    move-object v4, v1

    move-object v1, v9

    move-object v9, v5

    move-object v5, v2

    move-object v2, v7

    move/from16 v7, v17

    .local v1, "calleeScope":Lorg/mozilla/javascript/Scriptable;
    .local v2, "funThisObj":Lorg/mozilla/javascript/Scriptable;
    .local v4, "stack":[Ljava/lang/Object;
    .local v5, "sDbl":[D
    .local v7, "indexReg":I
    .local v9, "callParentFrame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    invoke-static/range {v0 .. v9}, Lorg/mozilla/javascript/Interpreter;->initFrame(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;[DIILorg/mozilla/javascript/InterpretedFunction;Lorg/mozilla/javascript/Interpreter$CallFrame;)Lorg/mozilla/javascript/Interpreter$CallFrame;

    move-result-object v6

    .line 2966
    move-object/from16 v17, v5

    move-object v5, v4

    move v4, v7

    move-object/from16 v7, v17

    .local v4, "indexReg":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "calleeFrame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v7, "sDbl":[D
    if-eq v10, v12, :cond_12

    .line 2967
    iput v11, v14, Lorg/mozilla/javascript/Interpreter$CallFrame;->savedStackTop:I

    .line 2968
    iput v10, v14, Lorg/mozilla/javascript/Interpreter$CallFrame;->savedCallOp:I

    .line 2970
    :cond_12
    new-instance v12, Lorg/mozilla/javascript/Interpreter$StateContinue;

    const/4 v15, 0x0

    invoke-direct {v12, v6, v15}, Lorg/mozilla/javascript/Interpreter$StateContinue;-><init>(Lorg/mozilla/javascript/Interpreter$CallFrame;Lorg/mozilla/javascript/Interpreter-IA;)V

    return-object v12

    .line 2928
    .end local v5    # "stack":[Ljava/lang/Object;
    .end local v6    # "calleeFrame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v1, "stack":[Ljava/lang/Object;
    .local v2, "sDbl":[D
    .local v7, "funThisObj":Lorg/mozilla/javascript/Scriptable;
    .local v9, "calleeScope":Lorg/mozilla/javascript/Scriptable;
    :cond_13
    move-object v5, v7

    move-object v7, v2

    move-object v2, v5

    move-object v5, v1

    move-object v1, v9

    .end local v9    # "calleeScope":Lorg/mozilla/javascript/Scriptable;
    .local v1, "calleeScope":Lorg/mozilla/javascript/Scriptable;
    .local v2, "funThisObj":Lorg/mozilla/javascript/Scriptable;
    .restart local v5    # "stack":[Ljava/lang/Object;
    .local v7, "sDbl":[D
    goto :goto_5

    .line 2926
    .end local v3    # "funHomeObj":Lorg/mozilla/javascript/Scriptable;
    .end local v5    # "stack":[Ljava/lang/Object;
    .local v1, "stack":[Ljava/lang/Object;
    .local v2, "sDbl":[D
    .local v7, "funThisObj":Lorg/mozilla/javascript/Scriptable;
    .local v8, "funHomeObj":Lorg/mozilla/javascript/Scriptable;
    .restart local v9    # "calleeScope":Lorg/mozilla/javascript/Scriptable;
    :cond_14
    move-object v3, v7

    move-object v7, v2

    move-object v2, v3

    move-object v5, v1

    move-object v3, v8

    move-object v1, v9

    .line 2974
    .end local v8    # "funHomeObj":Lorg/mozilla/javascript/Scriptable;
    .end local v9    # "calleeScope":Lorg/mozilla/javascript/Scriptable;
    .local v1, "calleeScope":Lorg/mozilla/javascript/Scriptable;
    .local v2, "funThisObj":Lorg/mozilla/javascript/Scriptable;
    .restart local v3    # "funHomeObj":Lorg/mozilla/javascript/Scriptable;
    .restart local v5    # "stack":[Ljava/lang/Object;
    .local v7, "sDbl":[D
    :goto_5
    instance-of v6, v13, Lorg/mozilla/javascript/NativeContinuation;

    if-eqz v6, :cond_16

    .line 2977
    new-instance v6, Lorg/mozilla/javascript/Interpreter$ContinuationJump;

    move-object v8, v13

    check-cast v8, Lorg/mozilla/javascript/NativeContinuation;

    invoke-direct {v6, v8, v14}, Lorg/mozilla/javascript/Interpreter$ContinuationJump;-><init>(Lorg/mozilla/javascript/NativeContinuation;Lorg/mozilla/javascript/Interpreter$CallFrame;)V

    .line 2981
    .local v6, "cjump":Lorg/mozilla/javascript/Interpreter$ContinuationJump;
    if-nez v4, :cond_15

    .line 2982
    sget-object v8, Lorg/mozilla/javascript/Interpreter;->undefined:Ljava/lang/Object;

    iput-object v8, v6, Lorg/mozilla/javascript/Interpreter$ContinuationJump;->result:Ljava/lang/Object;

    goto :goto_6

    .line 2984
    :cond_15
    add-int/lit8 v8, v11, 0x2

    aget-object v8, v5, v8

    iput-object v8, v6, Lorg/mozilla/javascript/Interpreter$ContinuationJump;->result:Ljava/lang/Object;

    .line 2985
    add-int/lit8 v8, v11, 0x2

    aget-wide v8, v7, v8

    iput-wide v8, v6, Lorg/mozilla/javascript/Interpreter$ContinuationJump;->resultDbl:D

    .line 2989
    :goto_6
    new-instance v8, Lorg/mozilla/javascript/Interpreter$NewThrowable;

    const/4 v15, 0x0

    invoke-direct {v8, v6, v15}, Lorg/mozilla/javascript/Interpreter$NewThrowable;-><init>(Ljava/lang/Object;Lorg/mozilla/javascript/Interpreter-IA;)V

    return-object v8

    .line 2992
    .end local v6    # "cjump":Lorg/mozilla/javascript/Interpreter$ContinuationJump;
    :cond_16
    instance-of v6, v13, Lorg/mozilla/javascript/IdFunctionObject;

    if-eqz v6, :cond_17

    .line 2993
    move-object v6, v13

    check-cast v6, Lorg/mozilla/javascript/IdFunctionObject;

    .line 2994
    .local v6, "ifun":Lorg/mozilla/javascript/IdFunctionObject;
    invoke-static {v6}, Lorg/mozilla/javascript/NativeContinuation;->isContinuationConstructor(Lorg/mozilla/javascript/IdFunctionObject;)Z

    move-result v8

    if-eqz v8, :cond_17

    .line 2995
    iget-object v8, v14, Lorg/mozilla/javascript/Interpreter$CallFrame;->stack:[Ljava/lang/Object;

    iget-object v9, v14, Lorg/mozilla/javascript/Interpreter$CallFrame;->parentFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    const/4 v15, 0x0

    invoke-static {v0, v9, v15}, Lorg/mozilla/javascript/Interpreter;->captureContinuation(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;Z)Lorg/mozilla/javascript/NativeContinuation;

    move-result-object v9

    aput-object v9, v8, v11

    .line 2996
    new-instance v8, Lorg/mozilla/javascript/Interpreter$ContinueLoop;

    const/4 v15, 0x0

    invoke-direct {v8, v14, v11, v4, v15}, Lorg/mozilla/javascript/Interpreter$ContinueLoop;-><init>(Lorg/mozilla/javascript/Interpreter$CallFrame;IILorg/mozilla/javascript/Interpreter-IA;)V

    return-object v8

    .line 3000
    .end local v6    # "ifun":Lorg/mozilla/javascript/IdFunctionObject;
    :cond_17
    iput-object v14, v0, Lorg/mozilla/javascript/Context;->lastInterpreterFrame:Ljava/lang/Object;

    .line 3001
    iput v10, v14, Lorg/mozilla/javascript/Interpreter$CallFrame;->savedCallOp:I

    .line 3002
    iput v11, v14, Lorg/mozilla/javascript/Interpreter$CallFrame;->savedStackTop:I

    .line 3003
    add-int/lit8 v6, v11, 0x2

    .line 3008
    invoke-static {v5, v7, v6, v4}, Lorg/mozilla/javascript/Interpreter;->getArgsArray([Ljava/lang/Object;[DII)[Ljava/lang/Object;

    move-result-object v6

    .line 3004
    invoke-interface {v13, v0, v1, v2, v6}, Lorg/mozilla/javascript/Callable;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    aput-object v6, v5, v11

    .line 3010
    new-instance v6, Lorg/mozilla/javascript/Interpreter$ContinueLoop;

    const/4 v15, 0x0

    invoke-direct {v6, v14, v11, v4, v15}, Lorg/mozilla/javascript/Interpreter$ContinueLoop;-><init>(Lorg/mozilla/javascript/Interpreter$CallFrame;IILorg/mozilla/javascript/Interpreter-IA;)V

    return-object v6

    .line 2918
    .end local v3    # "funHomeObj":Lorg/mozilla/javascript/Scriptable;
    .end local v5    # "stack":[Ljava/lang/Object;
    .local v1, "stack":[Ljava/lang/Object;
    .local v2, "sDbl":[D
    .local v7, "funThisObj":Lorg/mozilla/javascript/Scriptable;
    .restart local v8    # "funHomeObj":Lorg/mozilla/javascript/Scriptable;
    .restart local v9    # "calleeScope":Lorg/mozilla/javascript/Scriptable;
    :cond_18
    const/4 v15, 0x0

    invoke-static {v15, v15}, Lorg/mozilla/javascript/ScriptRuntime;->notFunctionError(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v6

    throw v6
.end method

.method private static doCallSpecial(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;[Ljava/lang/Object;[DI[BIZ)I
    .locals 17
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p2, "stack"    # [Ljava/lang/Object;
    .param p3, "sDbl"    # [D
    .param p4, "stackTop"    # I
    .param p5, "iCode"    # [B
    .param p6, "indexReg"    # I
    .param p7, "isOptionalChainingCall"    # Z

    .line 3234
    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v3, p5

    move/from16 v4, p6

    iget v5, v0, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    aget-byte v5, v3, v5

    and-int/lit16 v12, v5, 0xff

    .line 3235
    .local v12, "callType":I
    iget v5, v0, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    const/4 v6, 0x1

    add-int/2addr v5, v6

    aget-byte v5, v3, v5

    if-eqz v5, :cond_0

    goto :goto_0

    :cond_0
    const/4 v6, 0x0

    :goto_0
    move v5, v6

    .line 3236
    .local v5, "isNew":Z
    iget v6, v0, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    add-int/lit8 v6, v6, 0x2

    invoke-static {v3, v6}, Lorg/mozilla/javascript/Interpreter;->getIndex([BI)I

    move-result v14

    .line 3239
    .local v14, "sourceLine":I
    if-eqz v5, :cond_2

    .line 3241
    sub-int v6, p4, v4

    .line 3243
    .end local p4    # "stackTop":I
    .local v6, "stackTop":I
    aget-object v7, v1, v6

    .line 3244
    .local v7, "function":Ljava/lang/Object;
    sget-object v8, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v7, v8, :cond_1

    aget-wide v8, v2, v6

    invoke-static {v8, v9}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v7

    .line 3245
    :cond_1
    add-int/lit8 v8, v6, 0x1

    invoke-static {v1, v2, v8, v4}, Lorg/mozilla/javascript/Interpreter;->getArgsArray([Ljava/lang/Object;[DII)[Ljava/lang/Object;

    move-result-object v8

    .line 3246
    .local v8, "outArgs":[Ljava/lang/Object;
    iget-object v9, v0, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    .line 3247
    move-object/from16 v10, p0

    invoke-static {v10, v7, v8, v9, v12}, Lorg/mozilla/javascript/ScriptRuntime;->newSpecial(Lorg/mozilla/javascript/Context;Ljava/lang/Object;[Ljava/lang/Object;Lorg/mozilla/javascript/Scriptable;I)Ljava/lang/Object;

    move-result-object v9

    aput-object v9, v1, v6

    .line 3248
    .end local v7    # "function":Ljava/lang/Object;
    .end local v8    # "outArgs":[Ljava/lang/Object;
    goto :goto_1

    .line 3250
    .end local v6    # "stackTop":I
    .restart local p4    # "stackTop":I
    :cond_2
    move-object/from16 v10, p0

    add-int/lit8 v6, v4, 0x1

    sub-int v16, p4, v6

    .line 3254
    .end local p4    # "stackTop":I
    .local v16, "stackTop":I
    add-int/lit8 v6, v16, 0x1

    aget-object v6, v1, v6

    move-object v8, v6

    check-cast v8, Lorg/mozilla/javascript/Scriptable;

    .line 3255
    .local v8, "functionThis":Lorg/mozilla/javascript/Scriptable;
    aget-object v6, v1, v16

    move-object v7, v6

    check-cast v7, Lorg/mozilla/javascript/Callable;

    .line 3256
    .local v7, "function":Lorg/mozilla/javascript/Callable;
    add-int/lit8 v6, v16, 0x2

    invoke-static {v1, v2, v6, v4}, Lorg/mozilla/javascript/Interpreter;->getArgsArray([Ljava/lang/Object;[DII)[Ljava/lang/Object;

    move-result-object v9

    .line 3257
    .local v9, "outArgs":[Ljava/lang/Object;
    iget-object v10, v0, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    iget-object v11, v0, Lorg/mozilla/javascript/Interpreter$CallFrame;->thisObj:Lorg/mozilla/javascript/Scriptable;

    iget-object v6, v0, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget-object v13, v6, Lorg/mozilla/javascript/InterpreterData;->itsSourceFile:Ljava/lang/String;

    .line 3258
    move-object/from16 v6, p0

    move/from16 v15, p7

    invoke-static/range {v6 .. v15}, Lorg/mozilla/javascript/ScriptRuntime;->callSpecial(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Callable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;ILjava/lang/String;IZ)Ljava/lang/Object;

    move-result-object v10

    aput-object v10, v1, v16

    move/from16 v6, v16

    .line 3270
    .end local v7    # "function":Lorg/mozilla/javascript/Callable;
    .end local v8    # "functionThis":Lorg/mozilla/javascript/Scriptable;
    .end local v9    # "outArgs":[Ljava/lang/Object;
    .end local v16    # "stackTop":I
    .restart local v6    # "stackTop":I
    :goto_1
    iget v7, v0, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    add-int/lit8 v7, v7, 0x4

    iput v7, v0, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    .line 3271
    return v6
.end method

.method private static doCompare(Lorg/mozilla/javascript/Interpreter$CallFrame;I[Ljava/lang/Object;[DI)I
    .locals 5
    .param p0, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p1, "op"    # I
    .param p2, "stack"    # [Ljava/lang/Object;
    .param p3, "sDbl"    # [D
    .param p4, "stackTop"    # I

    .line 3040
    add-int/lit8 p4, p4, -0x1

    .line 3041
    add-int/lit8 v0, p4, 0x1

    aget-object v0, p2, v0

    .line 3042
    .local v0, "rhs":Ljava/lang/Object;
    aget-object v1, p2, p4

    .line 3049
    .local v1, "lhs":Ljava/lang/Object;
    sget-object v2, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v0, v2, :cond_0

    .line 3050
    add-int/lit8 v2, p4, 0x1

    aget-wide v2, p3, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    .line 3051
    .local v2, "rNum":Ljava/lang/Number;
    invoke-static {p0, p4}, Lorg/mozilla/javascript/Interpreter;->stack_numeric(Lorg/mozilla/javascript/Interpreter$CallFrame;I)Ljava/lang/Number;

    move-result-object v3

    .local v3, "lNum":Ljava/lang/Number;
    goto :goto_0

    .line 3052
    .end local v2    # "rNum":Ljava/lang/Number;
    .end local v3    # "lNum":Ljava/lang/Number;
    :cond_0
    sget-object v2, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v1, v2, :cond_1

    .line 3053
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->toNumeric(Ljava/lang/Object;)Ljava/lang/Number;

    move-result-object v2

    .line 3054
    .restart local v2    # "rNum":Ljava/lang/Number;
    aget-wide v3, p3, p4

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    .line 3058
    .restart local v3    # "lNum":Ljava/lang/Number;
    :goto_0
    invoke-static {v3, v2, p1}, Lorg/mozilla/javascript/ScriptRuntime;->compare(Ljava/lang/Number;Ljava/lang/Number;I)Z

    move-result v4

    .line 3059
    .local v4, "valBln":Z
    goto :goto_1

    .line 3061
    .end local v2    # "rNum":Ljava/lang/Number;
    .end local v3    # "lNum":Ljava/lang/Number;
    .end local v4    # "valBln":Z
    :cond_1
    invoke-static {v1, v0, p1}, Lorg/mozilla/javascript/ScriptRuntime;->compare(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v4

    .line 3063
    .restart local v4    # "valBln":Z
    :goto_1
    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->wrapBoolean(Z)Ljava/lang/Boolean;

    move-result-object v2

    aput-object v2, p2, p4

    .line 3064
    return p4
.end method

.method private static doDelName(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;I[Ljava/lang/Object;[DI)I
    .locals 4
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p2, "op"    # I
    .param p3, "stack"    # [Ljava/lang/Object;
    .param p4, "sDbl"    # [D
    .param p5, "stackTop"    # I

    .line 3115
    aget-object v0, p3, p5

    .line 3116
    .local v0, "rhs":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v0, v1, :cond_0

    aget-wide v1, p4, p5

    invoke-static {v1, v2}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v0

    .line 3117
    :cond_0
    add-int/lit8 p5, p5, -0x1

    .line 3118
    aget-object v1, p3, p5

    .line 3119
    .local v1, "lhs":Ljava/lang/Object;
    sget-object v2, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v1, v2, :cond_1

    aget-wide v2, p4, p5

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v1

    .line 3120
    :cond_1
    iget-object v2, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    if-nez p2, :cond_2

    const/4 v3, 0x1

    goto :goto_0

    :cond_2
    const/4 v3, 0x0

    :goto_0
    invoke-static {v1, v0, p0, v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->delete(Ljava/lang/Object;Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Z)Ljava/lang/Object;

    move-result-object v2

    aput-object v2, p3, p5

    .line 3121
    return p5
.end method

.method private static doElemIncDec(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;[B[Ljava/lang/Object;[DI)I
    .locals 4
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p2, "iCode"    # [B
    .param p3, "stack"    # [Ljava/lang/Object;
    .param p4, "sDbl"    # [D
    .param p5, "stackTop"    # I

    .line 3215
    aget-object v0, p3, p5

    .line 3216
    .local v0, "rhs":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v0, v1, :cond_0

    aget-wide v1, p4, p5

    invoke-static {v1, v2}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v0

    .line 3217
    :cond_0
    add-int/lit8 p5, p5, -0x1

    .line 3218
    aget-object v1, p3, p5

    .line 3219
    .local v1, "lhs":Ljava/lang/Object;
    sget-object v2, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v1, v2, :cond_1

    aget-wide v2, p4, p5

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v1

    .line 3220
    :cond_1
    iget-object v2, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    iget v3, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    aget-byte v3, p2, v3

    invoke-static {v1, v0, p0, v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->elemIncrDecr(Ljava/lang/Object;Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;I)Ljava/lang/Object;

    move-result-object v2

    aput-object v2, p3, p5

    .line 3221
    iget v2, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    .line 3222
    return p5
.end method

.method private static doEquals([Ljava/lang/Object;[DI)Z
    .locals 6
    .param p0, "stack"    # [Ljava/lang/Object;
    .param p1, "sDbl"    # [D
    .param p2, "stackTop"    # I

    .line 3459
    add-int/lit8 v0, p2, 0x1

    aget-object v0, p0, v0

    .line 3460
    .local v0, "rhs":Ljava/lang/Object;
    aget-object v1, p0, p2

    .line 3461
    .local v1, "lhs":Ljava/lang/Object;
    sget-object v2, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v0, v2, :cond_2

    .line 3462
    sget-object v2, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v1, v2, :cond_1

    .line 3463
    aget-wide v2, p1, p2

    add-int/lit8 v4, p2, 0x1

    aget-wide v4, p1, v4

    cmpl-double v2, v2, v4

    if-nez v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    return v2

    .line 3465
    :cond_1
    add-int/lit8 v2, p2, 0x1

    aget-wide v2, p1, v2

    invoke-static {v2, v3, v1}, Lorg/mozilla/javascript/ScriptRuntime;->eqNumber(DLjava/lang/Object;)Z

    move-result v2

    return v2

    .line 3467
    :cond_2
    sget-object v2, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v1, v2, :cond_3

    .line 3468
    aget-wide v2, p1, p2

    invoke-static {v2, v3, v0}, Lorg/mozilla/javascript/ScriptRuntime;->eqNumber(DLjava/lang/Object;)Z

    move-result v2

    return v2

    .line 3470
    :cond_3
    invoke-static {v1, v0}, Lorg/mozilla/javascript/ScriptRuntime;->eq(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    return v2
.end method

.method private static doGetElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;[Ljava/lang/Object;[DI)I
    .locals 5
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p2, "stack"    # [Ljava/lang/Object;
    .param p3, "sDbl"    # [D
    .param p4, "stackTop"    # I

    .line 3126
    add-int/lit8 p4, p4, -0x1

    .line 3127
    aget-object v0, p2, p4

    .line 3128
    .local v0, "lhs":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v0, v1, :cond_0

    .line 3129
    aget-wide v1, p3, p4

    invoke-static {v1, v2}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v0

    .line 3132
    :cond_0
    add-int/lit8 v1, p4, 0x1

    aget-object v1, p2, v1

    .line 3133
    .local v1, "id":Ljava/lang/Object;
    sget-object v2, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-eq v1, v2, :cond_1

    .line 3134
    iget-object v2, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    invoke-static {v0, v1, p0, v2}, Lorg/mozilla/javascript/ScriptRuntime;->getObjectElem(Ljava/lang/Object;Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v2

    .local v2, "value":Ljava/lang/Object;
    goto :goto_0

    .line 3136
    .end local v2    # "value":Ljava/lang/Object;
    :cond_1
    add-int/lit8 v2, p4, 0x1

    aget-wide v2, p3, v2

    .line 3137
    .local v2, "d":D
    iget-object v4, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    invoke-static {v0, v2, v3, p0, v4}, Lorg/mozilla/javascript/ScriptRuntime;->getObjectIndex(Ljava/lang/Object;DLorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v4

    move-object v2, v4

    .line 3139
    .local v2, "value":Ljava/lang/Object;
    :goto_0
    aput-object v2, p2, p4

    .line 3140
    return p4
.end method

.method private static doGetElemSuper(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;[Ljava/lang/Object;[DI)I
    .locals 7
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p2, "stack"    # [Ljava/lang/Object;
    .param p3, "sDbl"    # [D
    .param p4, "stackTop"    # I

    .line 3145
    add-int/lit8 p4, p4, -0x1

    .line 3146
    aget-object v0, p2, p4

    .line 3147
    .local v0, "superObject":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v0, v1, :cond_0

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 3149
    :cond_0
    add-int/lit8 v1, p4, 0x1

    aget-object v6, p2, v1

    .line 3150
    .local v6, "id":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-eq v6, v1, :cond_1

    .line 3151
    iget-object v1, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    iget-object v2, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->thisObj:Lorg/mozilla/javascript/Scriptable;

    invoke-static {v0, v6, p0, v1, v2}, Lorg/mozilla/javascript/ScriptRuntime;->getSuperElem(Ljava/lang/Object;Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v3, p0

    .local v1, "value":Ljava/lang/Object;
    goto :goto_0

    .line 3153
    .end local v1    # "value":Ljava/lang/Object;
    :cond_1
    add-int/lit8 v1, p4, 0x1

    aget-wide v1, p3, v1

    .line 3154
    .local v1, "d":D
    iget-object v4, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    iget-object v5, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->thisObj:Lorg/mozilla/javascript/Scriptable;

    move-object v3, p0

    .end local p0    # "cx":Lorg/mozilla/javascript/Context;
    .local v3, "cx":Lorg/mozilla/javascript/Context;
    invoke-static/range {v0 .. v5}, Lorg/mozilla/javascript/ScriptRuntime;->getSuperIndex(Ljava/lang/Object;DLorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    move-object v1, p0

    .line 3156
    .local v1, "value":Ljava/lang/Object;
    :goto_0
    aput-object v1, p2, p4

    .line 3157
    return p4
.end method

.method private static doGetVar(Lorg/mozilla/javascript/Interpreter$CallFrame;[Ljava/lang/Object;[DI[Ljava/lang/Object;[DI)I
    .locals 3
    .param p0, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p1, "stack"    # [Ljava/lang/Object;
    .param p2, "sDbl"    # [D
    .param p3, "stackTop"    # I
    .param p4, "vars"    # [Ljava/lang/Object;
    .param p5, "varDbls"    # [D
    .param p6, "indexReg"    # I

    .line 3336
    add-int/lit8 p3, p3, 0x1

    .line 3337
    iget-boolean v0, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->useActivation:Z

    if-nez v0, :cond_0

    .line 3338
    aget-object v0, p4, p6

    aput-object v0, p1, p3

    .line 3339
    aget-wide v0, p5, p6

    aput-wide v0, p2, p3

    goto :goto_0

    .line 3341
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget-object v0, v0, Lorg/mozilla/javascript/InterpreterData;->argNames:[Ljava/lang/String;

    aget-object v0, v0, p6

    .line 3342
    .local v0, "stringReg":Ljava/lang/String;
    iget-object v1, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    iget-object v2, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    invoke-interface {v1, v0, v2}, Lorg/mozilla/javascript/Scriptable;->get(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v1

    aput-object v1, p1, p3

    .line 3344
    .end local v0    # "stringReg":Ljava/lang/String;
    :goto_0
    return p3
.end method

.method private static doInOrInstanceof(Lorg/mozilla/javascript/Context;I[Ljava/lang/Object;[DI)I
    .locals 4
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "op"    # I
    .param p2, "stack"    # [Ljava/lang/Object;
    .param p3, "sDbl"    # [D
    .param p4, "stackTop"    # I

    .line 3023
    aget-object v0, p2, p4

    .line 3024
    .local v0, "rhs":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v0, v1, :cond_0

    aget-wide v1, p3, p4

    invoke-static {v1, v2}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v0

    .line 3025
    :cond_0
    add-int/lit8 p4, p4, -0x1

    .line 3026
    aget-object v1, p2, p4

    .line 3027
    .local v1, "lhs":Ljava/lang/Object;
    sget-object v2, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v1, v2, :cond_1

    aget-wide v2, p3, p4

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v1

    .line 3029
    :cond_1
    const/16 v2, 0x39

    if-ne p1, v2, :cond_2

    .line 3030
    invoke-static {v1, v0, p0}, Lorg/mozilla/javascript/ScriptRuntime;->in(Ljava/lang/Object;Ljava/lang/Object;Lorg/mozilla/javascript/Context;)Z

    move-result v2

    .local v2, "valBln":Z
    goto :goto_0

    .line 3032
    .end local v2    # "valBln":Z
    :cond_2
    invoke-static {v1, v0, p0}, Lorg/mozilla/javascript/ScriptRuntime;->instanceOf(Ljava/lang/Object;Ljava/lang/Object;Lorg/mozilla/javascript/Context;)Z

    move-result v2

    .line 3034
    .restart local v2    # "valBln":Z
    :goto_0
    invoke-static {v2}, Lorg/mozilla/javascript/ScriptRuntime;->wrapBoolean(Z)Ljava/lang/Boolean;

    move-result-object v3

    aput-object v3, p2, p4

    .line 3035
    return p4
.end method

.method private static doRefMember(Lorg/mozilla/javascript/Context;[Ljava/lang/Object;[DII)I
    .locals 4
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "stack"    # [Ljava/lang/Object;
    .param p2, "sDbl"    # [D
    .param p3, "stackTop"    # I
    .param p4, "flags"    # I

    .line 3424
    aget-object v0, p1, p3

    .line 3425
    .local v0, "elem":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v0, v1, :cond_0

    aget-wide v1, p2, p3

    invoke-static {v1, v2}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v0

    .line 3426
    :cond_0
    add-int/lit8 p3, p3, -0x1

    .line 3427
    aget-object v1, p1, p3

    .line 3428
    .local v1, "obj":Ljava/lang/Object;
    sget-object v2, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v1, v2, :cond_1

    aget-wide v2, p2, p3

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v1

    .line 3429
    :cond_1
    invoke-static {v1, v0, p0, p4}, Lorg/mozilla/javascript/ScriptRuntime;->memberRef(Ljava/lang/Object;Ljava/lang/Object;Lorg/mozilla/javascript/Context;I)Lorg/mozilla/javascript/Ref;

    move-result-object v2

    aput-object v2, p1, p3

    .line 3430
    return p3
.end method

.method private static doRefNsMember(Lorg/mozilla/javascript/Context;[Ljava/lang/Object;[DII)I
    .locals 5
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "stack"    # [Ljava/lang/Object;
    .param p2, "sDbl"    # [D
    .param p3, "stackTop"    # I
    .param p4, "flags"    # I

    .line 3435
    aget-object v0, p1, p3

    .line 3436
    .local v0, "elem":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v0, v1, :cond_0

    aget-wide v1, p2, p3

    invoke-static {v1, v2}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v0

    .line 3437
    :cond_0
    add-int/lit8 p3, p3, -0x1

    .line 3438
    aget-object v1, p1, p3

    .line 3439
    .local v1, "ns":Ljava/lang/Object;
    sget-object v2, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v1, v2, :cond_1

    aget-wide v2, p2, p3

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v1

    .line 3440
    :cond_1
    add-int/lit8 p3, p3, -0x1

    .line 3441
    aget-object v2, p1, p3

    .line 3442
    .local v2, "obj":Ljava/lang/Object;
    sget-object v3, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v2, v3, :cond_2

    aget-wide v3, p2, p3

    invoke-static {v3, v4}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v2

    .line 3443
    :cond_2
    invoke-static {v2, v1, v0, p0, p4}, Lorg/mozilla/javascript/ScriptRuntime;->memberRef(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Lorg/mozilla/javascript/Context;I)Lorg/mozilla/javascript/Ref;

    move-result-object v3

    aput-object v3, p1, p3

    .line 3444
    return p3
.end method

.method private static doRefNsName(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;[Ljava/lang/Object;[DII)I
    .locals 4
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p2, "stack"    # [Ljava/lang/Object;
    .param p3, "sDbl"    # [D
    .param p4, "stackTop"    # I
    .param p5, "flags"    # I

    .line 3449
    aget-object v0, p2, p4

    .line 3450
    .local v0, "name":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v0, v1, :cond_0

    aget-wide v1, p3, p4

    invoke-static {v1, v2}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v0

    .line 3451
    :cond_0
    add-int/lit8 p4, p4, -0x1

    .line 3452
    aget-object v1, p2, p4

    .line 3453
    .local v1, "ns":Ljava/lang/Object;
    sget-object v2, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v1, v2, :cond_1

    aget-wide v2, p3, p4

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v1

    .line 3454
    :cond_1
    iget-object v2, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    invoke-static {v1, v0, p0, v2, p5}, Lorg/mozilla/javascript/ScriptRuntime;->nameRef(Ljava/lang/Object;Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;I)Lorg/mozilla/javascript/Ref;

    move-result-object v2

    aput-object v2, p2, p4

    .line 3455
    return p4
.end method

.method private static doSetConstVar(Lorg/mozilla/javascript/Interpreter$CallFrame;[Ljava/lang/Object;[DI[Ljava/lang/Object;[D[II)I
    .locals 4
    .param p0, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p1, "stack"    # [Ljava/lang/Object;
    .param p2, "sDbl"    # [D
    .param p3, "stackTop"    # I
    .param p4, "vars"    # [Ljava/lang/Object;
    .param p5, "varDbls"    # [D
    .param p6, "varAttributes"    # [I
    .param p7, "indexReg"    # I

    .line 3283
    iget-boolean v0, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->useActivation:Z

    if-nez v0, :cond_1

    .line 3284
    aget v0, p6, p7

    and-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_0

    .line 3288
    aget v0, p6, p7

    and-int/lit8 v0, v0, 0x8

    if-eqz v0, :cond_3

    .line 3289
    aget-object v0, p1, p3

    aput-object v0, p4, p7

    .line 3290
    aget v0, p6, p7

    and-int/lit8 v0, v0, -0x9

    aput v0, p6, p7

    .line 3291
    aget-wide v0, p2, p3

    aput-wide v0, p5, p7

    goto :goto_0

    .line 3285
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget-object v0, v0, Lorg/mozilla/javascript/InterpreterData;->argNames:[Ljava/lang/String;

    aget-object v0, v0, p7

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "msg.var.redecl"

    invoke-static {v1, v0}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v0

    throw v0

    .line 3294
    :cond_1
    aget-object v0, p1, p3

    .line 3295
    .local v0, "val":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v0, v1, :cond_2

    aget-wide v1, p2, p3

    invoke-static {v1, v2}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v0

    .line 3296
    :cond_2
    iget-object v1, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget-object v1, v1, Lorg/mozilla/javascript/InterpreterData;->argNames:[Ljava/lang/String;

    aget-object v1, v1, p7

    .line 3297
    .local v1, "stringReg":Ljava/lang/String;
    iget-object v2, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    instance-of v2, v2, Lorg/mozilla/javascript/ConstProperties;

    if-eqz v2, :cond_4

    .line 3298
    iget-object v2, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    check-cast v2, Lorg/mozilla/javascript/ConstProperties;

    .line 3299
    .local v2, "cp":Lorg/mozilla/javascript/ConstProperties;
    iget-object v3, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    invoke-interface {v2, v1, v3, v0}, Lorg/mozilla/javascript/ConstProperties;->putConst(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 3300
    .end local v2    # "cp":Lorg/mozilla/javascript/ConstProperties;
    nop

    .line 3302
    .end local v0    # "val":Ljava/lang/Object;
    .end local v1    # "stringReg":Ljava/lang/String;
    :cond_3
    :goto_0
    return p3

    .line 3300
    .restart local v0    # "val":Ljava/lang/Object;
    .restart local v1    # "stringReg":Ljava/lang/String;
    :cond_4
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2
.end method

.method private static doSetElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;[Ljava/lang/Object;[DI)I
    .locals 7
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p2, "stack"    # [Ljava/lang/Object;
    .param p3, "sDbl"    # [D
    .param p4, "stackTop"    # I

    .line 3162
    add-int/lit8 p4, p4, -0x2

    .line 3163
    add-int/lit8 v0, p4, 0x2

    aget-object v0, p2, v0

    .line 3164
    .local v0, "rhs":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v0, v1, :cond_0

    .line 3165
    add-int/lit8 v1, p4, 0x2

    aget-wide v1, p3, v1

    invoke-static {v1, v2}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v0

    move-object v4, v0

    goto :goto_0

    .line 3164
    :cond_0
    move-object v4, v0

    .line 3167
    .end local v0    # "rhs":Ljava/lang/Object;
    .local v4, "rhs":Ljava/lang/Object;
    :goto_0
    aget-object v0, p2, p4

    .line 3168
    .local v0, "lhs":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v0, v1, :cond_1

    .line 3169
    aget-wide v1, p3, p4

    invoke-static {v1, v2}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v0

    move-object v1, v0

    goto :goto_1

    .line 3168
    :cond_1
    move-object v1, v0

    .line 3172
    .end local v0    # "lhs":Ljava/lang/Object;
    .local v1, "lhs":Ljava/lang/Object;
    :goto_1
    add-int/lit8 v0, p4, 0x1

    aget-object v0, p2, v0

    .line 3173
    .local v0, "id":Ljava/lang/Object;
    sget-object v2, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-eq v0, v2, :cond_2

    .line 3174
    iget-object v2, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    invoke-static {v1, v0, v4, p0, v2}, Lorg/mozilla/javascript/ScriptRuntime;->setObjectElem(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v2

    move-object v5, p0

    .local v2, "value":Ljava/lang/Object;
    goto :goto_2

    .line 3176
    .end local v2    # "value":Ljava/lang/Object;
    :cond_2
    add-int/lit8 v2, p4, 0x1

    aget-wide v2, p3, v2

    .line 3177
    .local v2, "d":D
    iget-object v6, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    move-object v5, p0

    .end local p0    # "cx":Lorg/mozilla/javascript/Context;
    .local v5, "cx":Lorg/mozilla/javascript/Context;
    invoke-static/range {v1 .. v6}, Lorg/mozilla/javascript/ScriptRuntime;->setObjectIndex(Ljava/lang/Object;DLjava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object p0

    move-object v2, p0

    .line 3179
    .local v2, "value":Ljava/lang/Object;
    :goto_2
    aput-object v2, p2, p4

    .line 3180
    return p4
.end method

.method private static doSetElemSuper(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;[Ljava/lang/Object;[DI)I
    .locals 9
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p2, "stack"    # [Ljava/lang/Object;
    .param p3, "sDbl"    # [D
    .param p4, "stackTop"    # I

    .line 3185
    add-int/lit8 p4, p4, -0x2

    .line 3186
    add-int/lit8 v0, p4, 0x2

    aget-object v0, p2, v0

    .line 3187
    .local v0, "rhs":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v0, v1, :cond_0

    .line 3188
    add-int/lit8 v1, p4, 0x2

    aget-wide v1, p3, v1

    invoke-static {v1, v2}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v0

    move-object v3, v0

    goto :goto_0

    .line 3187
    :cond_0
    move-object v3, v0

    .line 3190
    .end local v0    # "rhs":Ljava/lang/Object;
    .local v3, "rhs":Ljava/lang/Object;
    :goto_0
    aget-object v1, p2, p4

    .line 3191
    .local v1, "superObject":Ljava/lang/Object;
    sget-object v0, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v1, v0, :cond_1

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 3193
    :cond_1
    add-int/lit8 v0, p4, 0x1

    aget-object v2, p2, v0

    .line 3194
    .local v2, "id":Ljava/lang/Object;
    sget-object v0, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-eq v2, v0, :cond_2

    .line 3195
    iget-object v5, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    iget-object v6, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->thisObj:Lorg/mozilla/javascript/Scriptable;

    .line 3196
    move-object v4, p0

    .end local p0    # "cx":Lorg/mozilla/javascript/Context;
    .local v4, "cx":Lorg/mozilla/javascript/Context;
    invoke-static/range {v1 .. v6}, Lorg/mozilla/javascript/ScriptRuntime;->setSuperElem(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    move-object v0, v2

    move-object v5, v3

    .end local v2    # "id":Ljava/lang/Object;
    .local v0, "id":Ljava/lang/Object;
    .local p0, "value":Ljava/lang/Object;
    goto :goto_1

    .line 3199
    .end local v0    # "id":Ljava/lang/Object;
    .end local v4    # "cx":Lorg/mozilla/javascript/Context;
    .restart local v2    # "id":Ljava/lang/Object;
    .local p0, "cx":Lorg/mozilla/javascript/Context;
    :cond_2
    move-object v4, p0

    move-object v0, v2

    .end local v2    # "id":Ljava/lang/Object;
    .end local p0    # "cx":Lorg/mozilla/javascript/Context;
    .restart local v0    # "id":Ljava/lang/Object;
    .restart local v4    # "cx":Lorg/mozilla/javascript/Context;
    add-int/lit8 p0, p4, 0x1

    aget-wide v5, p3, p0

    .line 3200
    .local v5, "d":D
    move-object v8, v4

    move-object v4, v3

    move-wide v2, v5

    move-object v5, v8

    .end local v3    # "rhs":Ljava/lang/Object;
    .local v2, "d":D
    .local v4, "rhs":Ljava/lang/Object;
    .local v5, "cx":Lorg/mozilla/javascript/Context;
    iget-object v6, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    iget-object v7, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->thisObj:Lorg/mozilla/javascript/Scriptable;

    .line 3201
    invoke-static/range {v1 .. v7}, Lorg/mozilla/javascript/ScriptRuntime;->setSuperIndex(Ljava/lang/Object;DLjava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    move-object v5, v4

    move-object v4, v8

    .line 3204
    .end local v2    # "d":D
    .local v4, "cx":Lorg/mozilla/javascript/Context;
    .local v5, "rhs":Ljava/lang/Object;
    .local p0, "value":Ljava/lang/Object;
    :goto_1
    aput-object p0, p2, p4

    .line 3205
    return p4
.end method

.method private static doSetVar(Lorg/mozilla/javascript/Interpreter$CallFrame;[Ljava/lang/Object;[DI[Ljava/lang/Object;[D[II)I
    .locals 4
    .param p0, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p1, "stack"    # [Ljava/lang/Object;
    .param p2, "sDbl"    # [D
    .param p3, "stackTop"    # I
    .param p4, "vars"    # [Ljava/lang/Object;
    .param p5, "varDbls"    # [D
    .param p6, "varAttributes"    # [I
    .param p7, "indexReg"    # I

    .line 3314
    iget-boolean v0, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->useActivation:Z

    if-nez v0, :cond_0

    .line 3315
    aget v0, p6, p7

    and-int/lit8 v0, v0, 0x1

    if-nez v0, :cond_2

    .line 3316
    aget-object v0, p1, p3

    aput-object v0, p4, p7

    .line 3317
    aget-wide v0, p2, p3

    aput-wide v0, p5, p7

    goto :goto_0

    .line 3320
    :cond_0
    aget-object v0, p1, p3

    .line 3321
    .local v0, "val":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v0, v1, :cond_1

    aget-wide v1, p2, p3

    invoke-static {v1, v2}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v0

    .line 3322
    :cond_1
    iget-object v1, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget-object v1, v1, Lorg/mozilla/javascript/InterpreterData;->argNames:[Ljava/lang/String;

    aget-object v1, v1, p7

    .line 3323
    .local v1, "stringReg":Ljava/lang/String;
    iget-object v2, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    iget-object v3, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    invoke-interface {v2, v1, v3, v0}, Lorg/mozilla/javascript/Scriptable;->put(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 3325
    .end local v0    # "val":Ljava/lang/Object;
    .end local v1    # "stringReg":Ljava/lang/String;
    :cond_2
    :goto_0
    return p3
.end method

.method private static doShallowEquals([Ljava/lang/Object;[DI)Z
    .locals 9
    .param p0, "stack"    # [Ljava/lang/Object;
    .param p1, "sDbl"    # [D
    .param p2, "stackTop"    # I

    .line 3474
    add-int/lit8 v0, p2, 0x1

    aget-object v0, p0, v0

    .line 3475
    .local v0, "rhs":Ljava/lang/Object;
    aget-object v1, p0, p2

    .line 3476
    .local v1, "lhs":Ljava/lang/Object;
    sget-object v2, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    .line 3478
    .local v2, "DBL_MRK":Ljava/lang/Object;
    const/4 v3, 0x0

    if-ne v0, v2, :cond_2

    .line 3479
    add-int/lit8 v4, p2, 0x1

    aget-wide v4, p1, v4

    .line 3480
    .local v4, "rdbl":D
    if-ne v1, v2, :cond_0

    .line 3481
    aget-wide v6, p1, p2

    .local v6, "ldbl":D
    goto :goto_0

    .line 3482
    .end local v6    # "ldbl":D
    :cond_0
    instance-of v6, v1, Ljava/lang/Number;

    if-eqz v6, :cond_1

    instance-of v6, v1, Ljava/math/BigInteger;

    if-nez v6, :cond_1

    .line 3483
    move-object v6, v1

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v6

    .restart local v6    # "ldbl":D
    goto :goto_0

    .line 3485
    .end local v6    # "ldbl":D
    :cond_1
    return v3

    .line 3487
    .end local v4    # "rdbl":D
    :cond_2
    if-ne v1, v2, :cond_5

    .line 3488
    aget-wide v6, p1, p2

    .line 3489
    .restart local v6    # "ldbl":D
    instance-of v4, v0, Ljava/lang/Number;

    if-eqz v4, :cond_4

    instance-of v4, v0, Ljava/math/BigInteger;

    if-nez v4, :cond_4

    .line 3490
    move-object v4, v0

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v4

    .line 3497
    .restart local v4    # "rdbl":D
    :goto_0
    cmpl-double v8, v6, v4

    if-nez v8, :cond_3

    const/4 v3, 0x1

    :cond_3
    return v3

    .line 3492
    .end local v4    # "rdbl":D
    :cond_4
    return v3

    .line 3495
    .end local v6    # "ldbl":D
    :cond_5
    invoke-static {v1, v0}, Lorg/mozilla/javascript/ScriptRuntime;->shallowEq(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    return v3
.end method

.method private static doVarIncDec(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;[Ljava/lang/Object;[DI[Ljava/lang/Object;[D[II)I
    .locals 13
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p2, "stack"    # [Ljava/lang/Object;
    .param p3, "sDbl"    # [D
    .param p4, "stackTop"    # I
    .param p5, "vars"    # [Ljava/lang/Object;
    .param p6, "varDbls"    # [D
    .param p7, "varAttributes"    # [I
    .param p8, "indexReg"    # I

    .line 3358
    const/4 v0, 0x1

    add-int/lit8 v1, p4, 0x1

    .line 3359
    .end local p4    # "stackTop":I
    .local v1, "stackTop":I
    iget-object v2, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget-object v2, v2, Lorg/mozilla/javascript/InterpreterData;->itsICode:[B

    iget v3, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    aget-byte v2, v2, v3

    .line 3360
    .local v2, "incrDecrMask":I
    iget-boolean v3, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->useActivation:Z

    if-nez v3, :cond_10

    .line 3361
    aget-object v3, p5, p8

    .line 3362
    .local v3, "varValue":Ljava/lang/Object;
    const-wide/16 v4, 0x0

    .line 3363
    .local v4, "d":D
    const/4 v6, 0x0

    .line 3364
    .local v6, "bi":Ljava/math/BigInteger;
    sget-object v7, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v3, v7, :cond_0

    .line 3365
    aget-wide v4, p6, p8

    goto :goto_0

    .line 3367
    :cond_0
    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->toNumeric(Ljava/lang/Object;)Ljava/lang/Number;

    move-result-object v7

    .line 3368
    .local v7, "num":Ljava/lang/Number;
    instance-of v8, v7, Ljava/math/BigInteger;

    if-eqz v8, :cond_1

    .line 3369
    move-object v6, v7

    check-cast v6, Ljava/math/BigInteger;

    goto :goto_0

    .line 3371
    :cond_1
    invoke-virtual {v7}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v4

    .line 3374
    .end local v7    # "num":Ljava/lang/Number;
    :goto_0
    const/4 v7, 0x0

    if-nez v6, :cond_9

    .line 3376
    and-int/lit8 v8, v2, 0x1

    const-wide/high16 v9, 0x3ff0000000000000L    # 1.0

    if-nez v8, :cond_2

    add-double/2addr v9, v4

    goto :goto_1

    :cond_2
    sub-double v9, v4, v9

    .line 3377
    .local v9, "d2":D
    :goto_1
    and-int/lit8 v8, v2, 0x2

    if-eqz v8, :cond_3

    move v7, v0

    .line 3378
    .local v7, "post":Z
    :cond_3
    aget v8, p7, p8

    and-int/2addr v8, v0

    if-nez v8, :cond_6

    .line 3379
    sget-object v8, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-eq v3, v8, :cond_4

    .line 3380
    sget-object v8, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    aput-object v8, p5, p8

    .line 3382
    :cond_4
    aput-wide v9, p6, p8

    .line 3383
    sget-object v8, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    aput-object v8, p2, v1

    .line 3384
    if-eqz v7, :cond_5

    move-wide v11, v4

    goto :goto_2

    :cond_5
    move-wide v11, v9

    :goto_2
    aput-wide v11, p3, v1

    goto :goto_4

    .line 3386
    :cond_6
    if-eqz v7, :cond_7

    sget-object v8, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-eq v3, v8, :cond_7

    .line 3387
    aput-object v3, p2, v1

    goto :goto_4

    .line 3389
    :cond_7
    sget-object v8, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    aput-object v8, p2, v1

    .line 3390
    if-eqz v7, :cond_8

    move-wide v11, v4

    goto :goto_3

    :cond_8
    move-wide v11, v9

    :goto_3
    aput-wide v11, p3, v1

    .line 3393
    .end local v7    # "post":Z
    .end local v9    # "d2":D
    :goto_4
    goto :goto_8

    .line 3396
    :cond_9
    and-int/lit8 v8, v2, 0x1

    if-nez v8, :cond_a

    .line 3397
    sget-object v8, Ljava/math/BigInteger;->ONE:Ljava/math/BigInteger;

    invoke-virtual {v6, v8}, Ljava/math/BigInteger;->add(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v8

    .local v8, "result":Ljava/math/BigInteger;
    goto :goto_5

    .line 3399
    .end local v8    # "result":Ljava/math/BigInteger;
    :cond_a
    sget-object v8, Ljava/math/BigInteger;->ONE:Ljava/math/BigInteger;

    invoke-virtual {v6, v8}, Ljava/math/BigInteger;->subtract(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v8

    .line 3402
    .restart local v8    # "result":Ljava/math/BigInteger;
    :goto_5
    and-int/lit8 v9, v2, 0x2

    if-eqz v9, :cond_b

    move v7, v0

    .line 3403
    .restart local v7    # "post":Z
    :cond_b
    aget v9, p7, p8

    and-int/2addr v9, v0

    if-nez v9, :cond_d

    .line 3404
    aput-object v8, p5, p8

    .line 3405
    if-eqz v7, :cond_c

    move-object v9, v6

    goto :goto_6

    :cond_c
    move-object v9, v8

    :goto_6
    aput-object v9, p2, v1

    goto :goto_8

    .line 3407
    :cond_d
    if-eqz v7, :cond_e

    sget-object v9, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-eq v3, v9, :cond_e

    .line 3408
    aput-object v3, p2, v1

    goto :goto_8

    .line 3410
    :cond_e
    if-eqz v7, :cond_f

    move-object v9, v6

    goto :goto_7

    :cond_f
    move-object v9, v8

    :goto_7
    aput-object v9, p2, v1

    .line 3414
    .end local v3    # "varValue":Ljava/lang/Object;
    .end local v4    # "d":D
    .end local v6    # "bi":Ljava/math/BigInteger;
    .end local v7    # "post":Z
    .end local v8    # "result":Ljava/math/BigInteger;
    :goto_8
    goto :goto_9

    .line 3415
    :cond_10
    iget-object v3, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget-object v3, v3, Lorg/mozilla/javascript/InterpreterData;->argNames:[Ljava/lang/String;

    aget-object v3, v3, p8

    .line 3416
    .local v3, "varName":Ljava/lang/String;
    iget-object v4, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    invoke-static {v4, v3, p0, v2}, Lorg/mozilla/javascript/ScriptRuntime;->nameIncrDecr(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Lorg/mozilla/javascript/Context;I)Ljava/lang/Object;

    move-result-object v4

    aput-object v4, p2, v1

    .line 3418
    .end local v3    # "varName":Ljava/lang/String;
    :goto_9
    iget v3, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    add-int/2addr v3, v0

    iput v3, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    .line 3419
    return v1
.end method

.method static dumpICode(Lorg/mozilla/javascript/InterpreterData;)V
    .locals 0
    .param p0, "idata"    # Lorg/mozilla/javascript/InterpreterData;

    .line 527
    return-void
.end method

.method private static enterFrame(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;[Ljava/lang/Object;Z)V
    .locals 5
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p2, "args"    # [Ljava/lang/Object;
    .param p3, "continuationRestart"    # Z

    .line 3699
    iget-object v0, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget-boolean v0, v0, Lorg/mozilla/javascript/InterpreterData;->itsNeedsActivation:Z

    .line 3700
    .local v0, "usesActivation":Z
    iget-object v1, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->debuggerFrame:Lorg/mozilla/javascript/debug/DebugFrame;

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 3701
    .local v1, "isDebugged":Z
    :goto_0
    if-nez v0, :cond_1

    if-eqz v1, :cond_7

    .line 3702
    :cond_1
    iget-object v2, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    .line 3703
    .local v2, "scope":Lorg/mozilla/javascript/Scriptable;
    if-nez v2, :cond_2

    .line 3704
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    goto :goto_1

    .line 3705
    :cond_2
    if-eqz p3, :cond_5

    .line 3715
    :cond_3
    instance-of v3, v2, Lorg/mozilla/javascript/NativeWith;

    if-eqz v3, :cond_5

    .line 3716
    invoke-interface {v2}, Lorg/mozilla/javascript/Scriptable;->getParentScope()Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    .line 3717
    if-eqz v2, :cond_4

    iget-object v3, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->parentFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    if-eqz v3, :cond_3

    iget-object v3, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->parentFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    iget-object v3, v3, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    if-ne v3, v2, :cond_3

    .line 3723
    :cond_4
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 3724
    nop

    .line 3732
    :cond_5
    :goto_1
    if-eqz v1, :cond_6

    .line 3733
    iget-object v3, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->debuggerFrame:Lorg/mozilla/javascript/debug/DebugFrame;

    iget-object v4, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->thisObj:Lorg/mozilla/javascript/Scriptable;

    invoke-interface {v3, p0, v2, v4, p2}, Lorg/mozilla/javascript/debug/DebugFrame;->onEnter(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)V

    .line 3738
    :cond_6
    if-eqz v0, :cond_7

    .line 3739
    invoke-static {p0, v2}, Lorg/mozilla/javascript/ScriptRuntime;->enterActivationFunction(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)V

    .line 3742
    .end local v2    # "scope":Lorg/mozilla/javascript/Scriptable;
    :cond_7
    return-void
.end method

.method private static exitFrame(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;Ljava/lang/Object;)V
    .locals 5
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p2, "throwable"    # Ljava/lang/Object;

    .line 3745
    iget-object v0, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget-boolean v0, v0, Lorg/mozilla/javascript/InterpreterData;->itsNeedsActivation:Z

    if-eqz v0, :cond_0

    .line 3746
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptRuntime;->exitActivationFunction(Lorg/mozilla/javascript/Context;)V

    .line 3749
    :cond_0
    iget-object v0, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->debuggerFrame:Lorg/mozilla/javascript/debug/DebugFrame;

    if-eqz v0, :cond_5

    .line 3751
    :try_start_0
    instance-of v0, p2, Ljava/lang/Throwable;

    if-eqz v0, :cond_1

    .line 3752
    iget-object v0, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->debuggerFrame:Lorg/mozilla/javascript/debug/DebugFrame;

    const/4 v1, 0x1

    invoke-interface {v0, p0, v1, p2}, Lorg/mozilla/javascript/debug/DebugFrame;->onExit(Lorg/mozilla/javascript/Context;ZLjava/lang/Object;)V

    goto :goto_2

    .line 3755
    :cond_1
    move-object v0, p2

    check-cast v0, Lorg/mozilla/javascript/Interpreter$ContinuationJump;

    .line 3756
    .local v0, "cjump":Lorg/mozilla/javascript/Interpreter$ContinuationJump;
    if-nez v0, :cond_2

    .line 3757
    iget-object v1, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->result:Ljava/lang/Object;

    .local v1, "result":Ljava/lang/Object;
    goto :goto_0

    .line 3759
    .end local v1    # "result":Ljava/lang/Object;
    :cond_2
    iget-object v1, v0, Lorg/mozilla/javascript/Interpreter$ContinuationJump;->result:Ljava/lang/Object;

    .line 3761
    .restart local v1    # "result":Ljava/lang/Object;
    :goto_0
    sget-object v2, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v1, v2, :cond_4

    .line 3763
    if-nez v0, :cond_3

    .line 3764
    iget-wide v2, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->resultDbl:D

    .local v2, "resultDbl":D
    goto :goto_1

    .line 3766
    .end local v2    # "resultDbl":D
    :cond_3
    iget-wide v2, v0, Lorg/mozilla/javascript/Interpreter$ContinuationJump;->resultDbl:D

    .line 3768
    .restart local v2    # "resultDbl":D
    :goto_1
    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v4

    move-object v1, v4

    .line 3770
    .end local v2    # "resultDbl":D
    :cond_4
    iget-object v2, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->debuggerFrame:Lorg/mozilla/javascript/debug/DebugFrame;

    const/4 v3, 0x0

    invoke-interface {v2, p0, v3, v1}, Lorg/mozilla/javascript/debug/DebugFrame;->onExit(Lorg/mozilla/javascript/Context;ZLjava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3775
    .end local v0    # "cjump":Lorg/mozilla/javascript/Interpreter$ContinuationJump;
    .end local v1    # "result":Ljava/lang/Object;
    :goto_2
    goto :goto_3

    .line 3772
    :catchall_0
    move-exception v0

    .line 3773
    .local v0, "ex":Ljava/lang/Throwable;
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "RHINO USAGE WARNING: onExit terminated with exception"

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 3774
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintStream;)V

    .line 3777
    .end local v0    # "ex":Ljava/lang/Throwable;
    :cond_5
    :goto_3
    return-void
.end method

.method private static freezeGenerator(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;ILorg/mozilla/javascript/Interpreter$GeneratorState;Z)Ljava/lang/Object;
    .locals 4
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p2, "stackTop"    # I
    .param p3, "generatorState"    # Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .param p4, "yieldStar"    # Z

    .line 3599
    iget v0, p3, Lorg/mozilla/javascript/Interpreter$GeneratorState;->operation:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2

    .line 3604
    const/4 v0, 0x1

    iput-boolean v0, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->frozen:Z

    .line 3605
    iget-object v1, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->stack:[Ljava/lang/Object;

    aget-object v1, v1, p2

    iput-object v1, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->result:Ljava/lang/Object;

    .line 3606
    iget-object v1, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->sDbl:[D

    aget-wide v2, v1, p2

    iput-wide v2, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->resultDbl:D

    .line 3607
    iput p2, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->savedStackTop:I

    .line 3608
    iget v1, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    sub-int/2addr v1, v0

    iput v1, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    .line 3609
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptRuntime;->exitActivationFunction(Lorg/mozilla/javascript/Context;)V

    .line 3611
    iget-object v0, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->result:Ljava/lang/Object;

    sget-object v1, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-eq v0, v1, :cond_0

    .line 3612
    iget-object v0, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->result:Ljava/lang/Object;

    goto :goto_0

    .line 3613
    :cond_0
    iget-wide v0, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->resultDbl:D

    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v0

    :goto_0
    nop

    .line 3614
    .local v0, "result":Ljava/lang/Object;
    if-eqz p4, :cond_1

    .line 3615
    new-instance v1, Lorg/mozilla/javascript/ES6Generator$YieldStarResult;

    invoke-direct {v1, v0}, Lorg/mozilla/javascript/ES6Generator$YieldStarResult;-><init>(Ljava/lang/Object;)V

    return-object v1

    .line 3617
    :cond_1
    return-object v0

    .line 3601
    .end local v0    # "result":Ljava/lang/Object;
    :cond_2
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "msg.yield.closing"

    invoke-static {v1, v0}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0
.end method

.method private static getApplyThis(Lorg/mozilla/javascript/Context;[Ljava/lang/Object;[DIILorg/mozilla/javascript/Callable;Lorg/mozilla/javascript/Interpreter$CallFrame;)Lorg/mozilla/javascript/Scriptable;
    .locals 3
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "stack"    # [Ljava/lang/Object;
    .param p2, "sDbl"    # [D
    .param p3, "thisIdx"    # I
    .param p4, "indexReg"    # I
    .param p5, "target"    # Lorg/mozilla/javascript/Callable;
    .param p6, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;

    .line 3654
    instance-of v0, p5, Lorg/mozilla/javascript/InterpretedFunction;

    if-eqz v0, :cond_3

    .line 3656
    if-eqz p4, :cond_1

    .line 3657
    aget-object v0, p1, p3

    .line 3658
    .local v0, "obj":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v0, v1, :cond_0

    aget-wide v1, p2, p3

    invoke-static {v1, v2}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v0

    .line 3659
    :cond_0
    iget-object v1, p6, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    invoke-static {p0, v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->toObjectOrNull(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 3660
    .local v0, "applyThis":Lorg/mozilla/javascript/Scriptable;
    goto :goto_0

    .line 3661
    .end local v0    # "applyThis":Lorg/mozilla/javascript/Scriptable;
    :cond_1
    const/4 v0, 0x0

    .line 3663
    .restart local v0    # "applyThis":Lorg/mozilla/javascript/Scriptable;
    :goto_0
    if-nez v0, :cond_2

    .line 3665
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptRuntime;->getTopCallScope(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 3667
    :cond_2
    return-object v0

    .line 3670
    .end local v0    # "applyThis":Lorg/mozilla/javascript/Scriptable;
    :cond_3
    if-eqz p4, :cond_4

    .line 3671
    aget-object v0, p1, p3

    .line 3672
    .local v0, "obj":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v0, v1, :cond_5

    aget-wide v1, p2, p3

    invoke-static {v1, v2}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v0

    goto :goto_1

    .line 3674
    .end local v0    # "obj":Ljava/lang/Object;
    :cond_4
    const/4 v0, 0x0

    .line 3676
    .restart local v0    # "obj":Ljava/lang/Object;
    :cond_5
    :goto_1
    iget-object v1, p6, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    invoke-static {p0, v1, v0, p4}, Lorg/mozilla/javascript/ScriptRuntime;->getApplyOrCallThis(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;I)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    return-object v1
.end method

.method private static getArgsArray([Ljava/lang/Object;[DII)[Ljava/lang/Object;
    .locals 5
    .param p0, "stack"    # [Ljava/lang/Object;
    .param p1, "sDbl"    # [D
    .param p2, "shift"    # I
    .param p3, "count"    # I

    .line 4006
    if-nez p3, :cond_0

    .line 4007
    sget-object v0, Lorg/mozilla/javascript/ScriptRuntime;->emptyArgs:[Ljava/lang/Object;

    return-object v0

    .line 4009
    :cond_0
    new-array v0, p3, [Ljava/lang/Object;

    .line 4010
    .local v0, "args":[Ljava/lang/Object;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-eq v1, p3, :cond_2

    .line 4011
    aget-object v2, p0, p2

    .line 4012
    .local v2, "val":Ljava/lang/Object;
    sget-object v3, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v2, v3, :cond_1

    .line 4013
    aget-wide v3, p1, p2

    invoke-static {v3, v4}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v2

    .line 4015
    :cond_1
    aput-object v2, v0, v1

    .line 4010
    .end local v2    # "val":Ljava/lang/Object;
    add-int/lit8 v1, v1, 0x1

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 4017
    .end local v1    # "i":I
    :cond_2
    return-object v0
.end method

.method private static getCurrentFrameHomeObject(Lorg/mozilla/javascript/Interpreter$CallFrame;)Lorg/mozilla/javascript/Scriptable;
    .locals 1
    .param p0, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;

    .line 3014
    iget-object v0, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    instance-of v0, v0, Lorg/mozilla/javascript/NativeCall;

    if-eqz v0, :cond_0

    .line 3015
    iget-object v0, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    check-cast v0, Lorg/mozilla/javascript/NativeCall;

    invoke-virtual {v0}, Lorg/mozilla/javascript/NativeCall;->getHomeObject()Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    return-object v0

    .line 3017
    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method private static getExceptionHandler(Lorg/mozilla/javascript/Interpreter$CallFrame;Z)I
    .locals 10
    .param p0, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p1, "onlyFinally"    # Z

    .line 485
    iget-object v0, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget-object v0, v0, Lorg/mozilla/javascript/InterpreterData;->itsExceptionTable:[I

    .line 486
    .local v0, "exceptionTable":[I
    if-nez v0, :cond_0

    .line 488
    const/4 v1, -0x1

    return v1

    .line 494
    :cond_0
    iget v1, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    .line 497
    .local v1, "pc":I
    const/4 v3, -0x1

    .local v3, "best":I
    const/4 v4, 0x0

    .local v4, "bestStart":I
    const/4 v5, 0x0

    .line 498
    .local v5, "bestEnd":I
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_0
    array-length v7, v0

    if-eq v6, v7, :cond_7

    .line 499
    add-int/lit8 v7, v6, 0x0

    aget v7, v0, v7

    .line 500
    .local v7, "start":I
    add-int/lit8 v8, v6, 0x1

    aget v8, v0, v8

    .line 501
    .local v8, "end":I
    if-gt v7, v1, :cond_6

    if-lt v1, v8, :cond_1

    .line 502
    goto :goto_1

    .line 504
    :cond_1
    if-eqz p1, :cond_2

    add-int/lit8 v9, v6, 0x3

    aget v9, v0, v9

    if-eq v9, v2, :cond_2

    .line 505
    goto :goto_1

    .line 507
    :cond_2
    if-ltz v3, :cond_5

    .line 511
    if-ge v5, v8, :cond_3

    .line 512
    goto :goto_1

    .line 515
    :cond_3
    if-le v4, v7, :cond_4

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 516
    :cond_4
    if-ne v5, v8, :cond_5

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 518
    :cond_5
    move v3, v6

    .line 519
    move v4, v7

    .line 520
    move v5, v8

    .line 498
    .end local v7    # "start":I
    .end local v8    # "end":I
    :cond_6
    :goto_1
    add-int/lit8 v6, v6, 0x6

    goto :goto_0

    .line 522
    .end local v6    # "i":I
    :cond_7
    return v3
.end method

.method private static getIndex([BI)I
    .locals 2
    .param p0, "iCode"    # [B
    .param p1, "pc"    # I

    .line 474
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v0, v1

    return v0
.end method

.method private static getInt([BI)I
    .locals 2
    .param p0, "iCode"    # [B
    .param p1, "pc"    # I

    .line 478
    aget-byte v0, p0, p1

    shl-int/lit8 v0, v0, 0x18

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    add-int/lit8 v1, p1, 0x2

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    add-int/lit8 v1, p1, 0x3

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v0, v1

    return v0
.end method

.method static getLineNumbers(Lorg/mozilla/javascript/InterpreterData;)[I
    .locals 8
    .param p0, "data"    # Lorg/mozilla/javascript/InterpreterData;

    .line 908
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 910
    .local v0, "presentLines":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/Integer;>;"
    iget-object v1, p0, Lorg/mozilla/javascript/InterpreterData;->itsICode:[B

    .line 911
    .local v1, "iCode":[B
    array-length v2, v1

    .line 912
    .local v2, "iCodeLength":I
    const/4 v3, 0x0

    .local v3, "pc":I
    :goto_0
    if-eq v3, v2, :cond_2

    .line 913
    aget-byte v4, v1, v3

    .line 914
    .local v4, "bytecode":I
    invoke-static {v4}, Lorg/mozilla/javascript/Interpreter;->bytecodeSpan(I)I

    move-result v5

    .line 915
    .local v5, "span":I
    const/16 v6, -0x1f

    if-ne v4, v6, :cond_1

    .line 916
    const/4 v6, 0x3

    if-eq v5, v6, :cond_0

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 917
    :cond_0
    add-int/lit8 v6, v3, 0x1

    invoke-static {v1, v6}, Lorg/mozilla/javascript/Interpreter;->getIndex([BI)I

    move-result v6

    .line 918
    .local v6, "line":I
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 920
    .end local v6    # "line":I
    :cond_1
    add-int/2addr v3, v5

    .line 921
    .end local v4    # "bytecode":I
    .end local v5    # "span":I
    goto :goto_0

    .line 923
    .end local v3    # "pc":I
    :cond_2
    invoke-virtual {v0}, Ljava/util/HashSet;->size()I

    move-result v3

    new-array v3, v3, [I

    .line 924
    .local v3, "ret":[I
    const/4 v4, 0x0

    .line 925
    .local v4, "i":I
    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    .line 926
    .local v6, "num":I
    add-int/lit8 v7, v4, 0x1

    .end local v4    # "i":I
    .local v7, "i":I
    aput v6, v3, v4

    .line 927
    .end local v6    # "num":I
    move v4, v7

    goto :goto_1

    .line 928
    .end local v7    # "i":I
    .restart local v4    # "i":I
    :cond_3
    return-object v3
.end method

.method static getRawSource(Lorg/mozilla/javascript/InterpreterData;)Ljava/lang/String;
    .locals 3
    .param p0, "idata"    # Lorg/mozilla/javascript/InterpreterData;

    .line 1110
    iget-object v0, p0, Lorg/mozilla/javascript/InterpreterData;->rawSource:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 1111
    const/4 v0, 0x0

    return-object v0

    .line 1113
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/InterpreterData;->rawSource:Ljava/lang/String;

    iget v1, p0, Lorg/mozilla/javascript/InterpreterData;->rawSourceStart:I

    iget v2, p0, Lorg/mozilla/javascript/InterpreterData;->rawSourceEnd:I

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static getShort([BI)I
    .locals 2
    .param p0, "iCode"    # [B
    .param p1, "pc"    # I

    .line 470
    aget-byte v0, p0, p1

    shl-int/lit8 v0, v0, 0x8

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v0, v1

    return v0
.end method

.method private static initFrame(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;[DIILorg/mozilla/javascript/InterpretedFunction;Lorg/mozilla/javascript/Interpreter$CallFrame;)Lorg/mozilla/javascript/Interpreter$CallFrame;
    .locals 10
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "callerScope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "homeObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;
    .param p5, "argsDbl"    # [D
    .param p6, "argShift"    # I
    .param p7, "argCount"    # I
    .param p8, "fnOrScript"    # Lorg/mozilla/javascript/InterpretedFunction;
    .param p9, "parentFrame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;

    .line 3691
    new-instance v0, Lorg/mozilla/javascript/Interpreter$CallFrame;

    move-object/from16 v8, p8

    move-object/from16 v9, p9

    invoke-direct {v0, p0, p2, v8, v9}, Lorg/mozilla/javascript/Interpreter$CallFrame;-><init>(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/InterpretedFunction;Lorg/mozilla/javascript/Interpreter$CallFrame;)V

    .line 3692
    .local v0, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    move-object v1, p0

    move-object v2, p1

    move-object v7, p3

    move-object v3, p4

    move-object v4, p5

    move/from16 v5, p6

    move/from16 v6, p7

    invoke-virtual/range {v0 .. v7}, Lorg/mozilla/javascript/Interpreter$CallFrame;->initializeArgs(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;[DIILorg/mozilla/javascript/Scriptable;)V

    .line 3693
    const/4 v2, 0x0

    invoke-static {p0, v0, p4, v2}, Lorg/mozilla/javascript/Interpreter;->enterFrame(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;[Ljava/lang/Object;Z)V

    .line 3694
    return-object v0
.end method

.method private static initFunction(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/InterpretedFunction;I)V
    .locals 3
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "parent"    # Lorg/mozilla/javascript/InterpretedFunction;
    .param p3, "index"    # I

    .line 1119
    invoke-static {p0, p1, p2, p3}, Lorg/mozilla/javascript/InterpretedFunction;->createFunction(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/InterpretedFunction;I)Lorg/mozilla/javascript/InterpretedFunction;

    move-result-object v0

    .line 1120
    .local v0, "fn":Lorg/mozilla/javascript/InterpretedFunction;
    iget-object v1, v0, Lorg/mozilla/javascript/InterpretedFunction;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget v1, v1, Lorg/mozilla/javascript/InterpreterData;->itsFunctionType:I

    iget-object v2, p2, Lorg/mozilla/javascript/InterpretedFunction;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget-boolean v2, v2, Lorg/mozilla/javascript/InterpreterData;->evalScriptFlag:Z

    invoke-static {p0, p1, v0, v1, v2}, Lorg/mozilla/javascript/ScriptRuntime;->initFunction(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativeFunction;IZ)V

    .line 1122
    return-void
.end method

.method static interpret(Lorg/mozilla/javascript/InterpretedFunction;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11
    .param p0, "ifun"    # Lorg/mozilla/javascript/InterpretedFunction;
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 1130
    invoke-static {p1}, Lorg/mozilla/javascript/ScriptRuntime;->hasTopCall(Lorg/mozilla/javascript/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 1132
    :cond_0
    iget-object v0, p1, Lorg/mozilla/javascript/Context;->interpreterSecurityDomain:Ljava/lang/Object;

    iget-object v2, p0, Lorg/mozilla/javascript/InterpretedFunction;->securityDomain:Ljava/lang/Object;

    if-eq v0, v2, :cond_1

    .line 1133
    iget-object v7, p1, Lorg/mozilla/javascript/Context;->interpreterSecurityDomain:Ljava/lang/Object;

    .line 1134
    .local v7, "savedDomain":Ljava/lang/Object;
    iget-object v0, p0, Lorg/mozilla/javascript/InterpretedFunction;->securityDomain:Ljava/lang/Object;

    iput-object v0, p1, Lorg/mozilla/javascript/Context;->interpreterSecurityDomain:Ljava/lang/Object;

    .line 1136
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/javascript/InterpretedFunction;->securityController:Lorg/mozilla/javascript/SecurityController;

    iget-object v1, p0, Lorg/mozilla/javascript/InterpretedFunction;->securityDomain:Ljava/lang/Object;

    move-object v3, p0

    move-object v2, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/javascript/SecurityController;->callWithDomain(Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Callable;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1139
    iput-object v7, p1, Lorg/mozilla/javascript/Context;->interpreterSecurityDomain:Ljava/lang/Object;

    .line 1136
    return-object v0

    .line 1139
    :catchall_0
    move-exception v0

    iput-object v7, p1, Lorg/mozilla/javascript/Context;->interpreterSecurityDomain:Ljava/lang/Object;

    .line 1140
    throw v0

    .line 1143
    .end local v7    # "savedDomain":Ljava/lang/Object;
    :cond_1
    nop

    .line 1148
    invoke-virtual {p0}, Lorg/mozilla/javascript/InterpretedFunction;->getHomeObject()Lorg/mozilla/javascript/Scriptable;

    move-result-object v4

    array-length v8, p4

    .line 1144
    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v10, 0x0

    move-object v9, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v5, p4

    invoke-static/range {v1 .. v10}, Lorg/mozilla/javascript/Interpreter;->initFrame(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;[DIILorg/mozilla/javascript/InterpretedFunction;Lorg/mozilla/javascript/Interpreter$CallFrame;)Lorg/mozilla/javascript/Interpreter$CallFrame;

    move-result-object v0

    .line 1155
    .local v0, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    iget-boolean v2, p1, Lorg/mozilla/javascript/Context;->isContinuationsTopCall:Z

    iput-boolean v2, v0, Lorg/mozilla/javascript/Interpreter$CallFrame;->isContinuationsTopFrame:Z

    .line 1156
    const/4 v2, 0x0

    iput-boolean v2, p1, Lorg/mozilla/javascript/Context;->isContinuationsTopCall:Z

    .line 1158
    const/4 v2, 0x0

    invoke-static {p1, v0, v2}, Lorg/mozilla/javascript/Interpreter;->interpretLoop(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    return-object v2
.end method

.method private static interpretLoop(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 37
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p2, "throwable"    # Ljava/lang/Object;

    .line 1258
    move-object/from16 v1, p0

    move-object/from16 v0, p2

    sget-object v11, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    .line 1260
    .local v11, "DBL_MRK":Ljava/lang/Object;
    iget v2, v1, Lorg/mozilla/javascript/Context;->instructionThreshold:I

    const/4 v13, 0x1

    if-eqz v2, :cond_0

    move v3, v13

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    move v14, v3

    .line 1262
    .local v14, "instructionCounting":Z
    const/4 v2, 0x0

    .line 1263
    .local v2, "stringReg":Ljava/lang/String;
    const/4 v3, 0x0

    .line 1264
    .local v3, "bigIntReg":Ljava/math/BigInteger;
    const/4 v4, -0x1

    .line 1266
    .local v4, "indexReg":I
    iget-object v5, v1, Lorg/mozilla/javascript/Context;->lastInterpreterFrame:Ljava/lang/Object;

    if-eqz v5, :cond_2

    .line 1269
    iget-object v5, v1, Lorg/mozilla/javascript/Context;->previousInterpreterInvocations:Ljava/util/Deque;

    if-nez v5, :cond_1

    .line 1270
    new-instance v5, Ljava/util/ArrayDeque;

    invoke-direct {v5}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v5, v1, Lorg/mozilla/javascript/Context;->previousInterpreterInvocations:Ljava/util/Deque;

    .line 1272
    :cond_1
    iget-object v5, v1, Lorg/mozilla/javascript/Context;->previousInterpreterInvocations:Ljava/util/Deque;

    iget-object v6, v1, Lorg/mozilla/javascript/Context;->lastInterpreterFrame:Ljava/lang/Object;

    invoke-interface {v5, v6}, Ljava/util/Deque;->push(Ljava/lang/Object;)V

    .line 1282
    :cond_2
    const/4 v5, 0x0

    .line 1283
    .local v5, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    if-eqz v0, :cond_4

    .line 1284
    instance-of v6, v0, Lorg/mozilla/javascript/Interpreter$GeneratorState;

    if-eqz v6, :cond_3

    .line 1285
    move-object v5, v0

    check-cast v5, Lorg/mozilla/javascript/Interpreter$GeneratorState;

    .line 1288
    sget-object v6, Lorg/mozilla/javascript/ScriptRuntime;->emptyArgs:[Ljava/lang/Object;

    move-object/from16 v7, p1

    invoke-static {v1, v7, v6, v13}, Lorg/mozilla/javascript/Interpreter;->enterFrame(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;[Ljava/lang/Object;Z)V

    .line 1289
    const/4 v0, 0x0

    move-object v15, v5

    .end local p2    # "throwable":Ljava/lang/Object;
    .local v0, "throwable":Ljava/lang/Object;
    goto :goto_2

    .line 1290
    .end local v0    # "throwable":Ljava/lang/Object;
    .restart local p2    # "throwable":Ljava/lang/Object;
    :cond_3
    move-object/from16 v7, p1

    instance-of v6, v0, Lorg/mozilla/javascript/Interpreter$ContinuationJump;

    if-nez v6, :cond_5

    .line 1292
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    goto :goto_1

    .line 1283
    :cond_4
    move-object/from16 v7, p1

    .line 1296
    :cond_5
    :goto_1
    move-object v15, v5

    .end local v5    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local p2    # "throwable":Ljava/lang/Object;
    .restart local v0    # "throwable":Ljava/lang/Object;
    .local v15, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :goto_2
    const/4 v5, 0x0

    .line 1297
    .local v5, "interpreterResult":Ljava/lang/Object;
    const-wide/16 v8, 0x0

    move-object/from16 v16, v5

    move-wide/from16 v17, v8

    move v5, v4

    move-object v4, v3

    move-object v3, v2

    move-object v2, v0

    .line 1304
    .end local v0    # "throwable":Ljava/lang/Object;
    .end local p1    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v2, "throwable":Ljava/lang/Object;
    .local v3, "stringReg":Ljava/lang/String;
    .local v4, "bigIntReg":Ljava/math/BigInteger;
    .local v5, "indexReg":I
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v16, "interpreterResult":Ljava/lang/Object;
    .local v17, "interpreterResultDbl":D
    :goto_3
    const/4 v10, 0x0

    if-eqz v2, :cond_6

    .line 1308
    :try_start_0
    invoke-static {v1, v2, v7, v5, v14}, Lorg/mozilla/javascript/Interpreter;->processThrowable(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/Interpreter$CallFrame;IZ)Lorg/mozilla/javascript/Interpreter$CallFrame;

    move-result-object v0

    move-object v7, v0

    .line 1309
    iget-object v0, v7, Lorg/mozilla/javascript/Interpreter$CallFrame;->throwable:Ljava/lang/Object;

    move-object v2, v0

    .line 1310
    iput-object v10, v7, Lorg/mozilla/javascript/Interpreter$CallFrame;->throwable:Ljava/lang/Object;

    move-object/from16 v19, v2

    goto :goto_4

    .line 2635
    :catchall_0
    move-exception v0

    move-object/from16 v19, v2

    move/from16 v31, v13

    move/from16 v33, v14

    move-object v9, v15

    const/16 v2, 0x64

    const/4 v15, 0x2

    const/16 v32, 0x0

    goto/16 :goto_23

    .line 1312
    :cond_6
    if-nez v15, :cond_7

    iget-boolean v0, v7, Lorg/mozilla/javascript/Interpreter$CallFrame;->frozen:Z

    if-eqz v0, :cond_7

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1317
    :cond_7
    move-object/from16 v19, v2

    .end local v2    # "throwable":Ljava/lang/Object;
    .local v19, "throwable":Ljava/lang/Object;
    :goto_4
    :try_start_1
    iget-object v0, v7, Lorg/mozilla/javascript/Interpreter$CallFrame;->stack:[Ljava/lang/Object;

    .line 1318
    .local v0, "stack":[Ljava/lang/Object;
    iget-object v2, v7, Lorg/mozilla/javascript/Interpreter$CallFrame;->sDbl:[D

    .line 1319
    .local v2, "sDbl":[D
    iget-object v6, v7, Lorg/mozilla/javascript/Interpreter$CallFrame;->varSource:Lorg/mozilla/javascript/Interpreter$CallFrame;

    iget-object v6, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->stack:[Ljava/lang/Object;

    move-object/from16 v24, v6

    .line 1320
    .local v24, "vars":[Ljava/lang/Object;
    iget-object v6, v7, Lorg/mozilla/javascript/Interpreter$CallFrame;->varSource:Lorg/mozilla/javascript/Interpreter$CallFrame;

    iget-object v6, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->sDbl:[D

    move-object/from16 v25, v6

    .line 1321
    .local v25, "varDbls":[D
    iget-object v6, v7, Lorg/mozilla/javascript/Interpreter$CallFrame;->varSource:Lorg/mozilla/javascript/Interpreter$CallFrame;

    iget-object v6, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->stackAttributes:[I

    move-object/from16 v26, v6

    .line 1322
    .local v26, "varAttributes":[I
    iget-object v6, v7, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget-object v6, v6, Lorg/mozilla/javascript/InterpreterData;->itsICode:[B

    .line 1323
    .local v6, "iCode":[B
    iget-object v8, v7, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget-object v8, v8, Lorg/mozilla/javascript/InterpreterData;->itsStringTable:[Ljava/lang/String;

    move-object/from16 v28, v8

    .line 1324
    .local v28, "strings":[Ljava/lang/String;
    iget-object v8, v7, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget-object v8, v8, Lorg/mozilla/javascript/InterpreterData;->itsBigIntTable:[Ljava/math/BigInteger;

    move-object/from16 v29, v8

    .line 1330
    .local v29, "bigInts":[Ljava/math/BigInteger;
    iget v8, v7, Lorg/mozilla/javascript/Interpreter$CallFrame;->savedStackTop:I

    .line 1333
    .local v8, "stackTop":I
    iput-object v7, v1, Lorg/mozilla/javascript/Context;->lastInterpreterFrame:Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2e

    move/from16 v30, v8

    move v8, v5

    move/from16 v5, v30

    move-object/from16 v30, v4

    move-object v4, v2

    move-object v2, v7

    move-object v7, v3

    move-object v3, v0

    .line 1341
    .end local v0    # "stack":[Ljava/lang/Object;
    .local v2, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v3, "stack":[Ljava/lang/Object;
    .local v4, "sDbl":[D
    .local v5, "stackTop":I
    .local v7, "stringReg":Ljava/lang/String;
    .local v8, "indexReg":I
    .local v30, "bigIntReg":Ljava/math/BigInteger;
    :goto_5
    :try_start_2
    iget v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2d

    const/16 v20, 0x64

    add-int/lit8 v9, v0, 0x1

    :try_start_3
    iput v9, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    aget-byte v0, v6, v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2c

    move v9, v0

    .line 1346
    .local v9, "op":I
    const-wide/16 v21, 0x0

    const/4 v0, 0x3

    move-object/from16 v23, v10

    const/4 v10, 0x4

    packed-switch v9, :pswitch_data_0

    .line 2596
    :pswitch_0
    move-object/from16 v21, v3

    move-object/from16 v22, v4

    move-object v12, v6

    move v13, v9

    move/from16 v33, v14

    move-object v9, v15

    move/from16 v35, v20

    const/4 v15, 0x2

    const/16 v32, 0x0

    move-object v14, v7

    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v12, "iCode":[B
    .local v13, "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .local v21, "stack":[Ljava/lang/Object;
    .local v22, "sDbl":[D
    .local v33, "instructionCounting":Z
    :try_start_4
    iget-object v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2b

    goto/16 :goto_21

    .line 1346
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v21    # "stack":[Ljava/lang/Object;
    .end local v22    # "sDbl":[D
    .end local v33    # "instructionCounting":Z
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .restart local v6    # "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :pswitch_1
    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move/from16 v35, v20

    move-object/from16 v36, v23

    const/4 v15, 0x2

    move-object v14, v7

    move v13, v9

    move/from16 v27, v8

    goto/16 :goto_19

    .line 2086
    :pswitch_2
    add-int/lit8 v5, v5, 0x1

    :try_start_5
    aput-object v30, v3, v5
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 2087
    move-object/from16 v10, v23

    goto :goto_5

    .line 2635
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v5    # "stackTop":I
    .end local v6    # "iCode":[B
    .end local v9    # "op":I
    .end local v24    # "vars":[Ljava/lang/Object;
    .end local v25    # "varDbls":[D
    .end local v26    # "varAttributes":[I
    .end local v28    # "strings":[Ljava/lang/String;
    .end local v29    # "bigInts":[Ljava/math/BigInteger;
    :catchall_1
    move-exception v0

    move-object v3, v7

    move v5, v8

    move/from16 v31, v13

    move/from16 v33, v14

    move-object v9, v15

    move-object/from16 v4, v30

    const/4 v15, 0x2

    const/16 v32, 0x0

    move-object v7, v2

    move/from16 v2, v20

    goto/16 :goto_23

    .line 2308
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .restart local v5    # "stackTop":I
    .restart local v6    # "iCode":[B
    .restart local v9    # "op":I
    .restart local v24    # "vars":[Ljava/lang/Object;
    .restart local v25    # "varDbls":[D
    .restart local v26    # "varAttributes":[I
    .restart local v28    # "strings":[Ljava/lang/String;
    .restart local v29    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_3
    nop

    .line 2309
    move-object v10, v6

    move v6, v8

    const/4 v8, 0x2

    .end local v8    # "indexReg":I
    .local v6, "indexReg":I
    .local v10, "iCode":[B
    :try_start_6
    invoke-static/range {v1 .. v6}, Lorg/mozilla/javascript/Interpreter;->doRefNsName(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;[Ljava/lang/Object;[DII)I

    move-result v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    move-object/from16 v21, v3

    move-object v3, v1

    move-object/from16 v1, v21

    move/from16 v21, v8

    move v8, v6

    move-object v6, v2

    move-object v2, v4

    move v4, v5

    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v5    # "stackTop":I
    .local v1, "stack":[Ljava/lang/Object;
    .local v2, "sDbl":[D
    .local v4, "stackTop":I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v8    # "indexReg":I
    move v5, v0

    .line 2310
    .end local v4    # "stackTop":I
    .restart local v5    # "stackTop":I
    move-object v4, v3

    move-object v3, v1

    move-object v1, v4

    move-object v4, v2

    move-object v2, v6

    move-object v6, v10

    move-object/from16 v10, v23

    goto :goto_5

    .line 2635
    .end local v1    # "stack":[Ljava/lang/Object;
    .end local v5    # "stackTop":I
    .end local v8    # "indexReg":I
    .end local v9    # "op":I
    .end local v10    # "iCode":[B
    .end local v24    # "vars":[Ljava/lang/Object;
    .end local v25    # "varDbls":[D
    .end local v26    # "varAttributes":[I
    .end local v28    # "strings":[Ljava/lang/String;
    .end local v29    # "bigInts":[Ljava/math/BigInteger;
    .local v2, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v6, "indexReg":I
    :catchall_2
    move-exception v0

    move-object v3, v1

    move/from16 v21, v8

    move v8, v6

    move-object v6, v2

    move-object v3, v7

    move v5, v8

    move/from16 v31, v13

    move/from16 v33, v14

    move-object v9, v15

    move/from16 v2, v20

    move/from16 v15, v21

    move-object/from16 v4, v30

    const/16 v32, 0x0

    move-object v7, v6

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v8    # "indexReg":I
    goto/16 :goto_23

    .line 2298
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .local v4, "sDbl":[D
    .restart local v5    # "stackTop":I
    .local v6, "iCode":[B
    .restart local v9    # "op":I
    .restart local v24    # "vars":[Ljava/lang/Object;
    .restart local v25    # "varDbls":[D
    .restart local v26    # "varAttributes":[I
    .restart local v28    # "strings":[Ljava/lang/String;
    .restart local v29    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_4
    move-object v10, v3

    move-object v3, v1

    move-object v1, v10

    move-object v10, v6

    const/16 v21, 0x2

    move-object v6, v2

    move-object v2, v4

    move v4, v5

    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v5    # "stackTop":I
    .restart local v1    # "stack":[Ljava/lang/Object;
    .local v2, "sDbl":[D
    .local v4, "stackTop":I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v10    # "iCode":[B
    :try_start_7
    aget-object v0, v1, v4

    .line 2299
    .local v0, "name":Ljava/lang/Object;
    if-ne v0, v11, :cond_8

    .line 2300
    aget-wide v31, v2, v4

    invoke-static/range {v31 .. v32}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v5

    move-object v0, v5

    .line 2301
    :cond_8
    iget-object v5, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    .line 2302
    invoke-static {v0, v3, v5, v8}, Lorg/mozilla/javascript/ScriptRuntime;->nameRef(Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;I)Lorg/mozilla/javascript/Ref;

    move-result-object v5

    aput-object v5, v1, v4

    .line 2303
    move-object/from16 v22, v2

    move v5, v4

    move-object v2, v6

    move-object v12, v10

    move/from16 v33, v14

    move-object v9, v15

    move/from16 v35, v20

    move/from16 v15, v21

    move-object/from16 v21, v1

    move-object v1, v3

    move-object v14, v7

    goto/16 :goto_1e

    .line 2292
    .end local v0    # "name":Ljava/lang/Object;
    .end local v1    # "stack":[Ljava/lang/Object;
    .end local v10    # "iCode":[B
    .local v2, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .local v4, "sDbl":[D
    .restart local v5    # "stackTop":I
    .local v6, "iCode":[B
    :pswitch_5
    move-object v10, v3

    move-object v3, v1

    move-object v1, v10

    move-object v10, v6

    const/16 v21, 0x2

    move-object v6, v2

    move-object v2, v4

    move v4, v5

    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v5    # "stackTop":I
    .restart local v1    # "stack":[Ljava/lang/Object;
    .local v2, "sDbl":[D
    .local v4, "stackTop":I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v10    # "iCode":[B
    invoke-static {v3, v1, v2, v4, v8}, Lorg/mozilla/javascript/Interpreter;->doRefNsMember(Lorg/mozilla/javascript/Context;[Ljava/lang/Object;[DII)I

    move-result v0

    move v5, v0

    .line 2293
    .end local v4    # "stackTop":I
    .restart local v5    # "stackTop":I
    move-object v4, v3

    move-object v3, v1

    move-object v1, v4

    move-object v4, v2

    move-object v2, v6

    move-object v6, v10

    move-object/from16 v10, v23

    goto/16 :goto_5

    .line 2286
    .end local v1    # "stack":[Ljava/lang/Object;
    .end local v10    # "iCode":[B
    .local v2, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .local v4, "sDbl":[D
    .local v6, "iCode":[B
    :pswitch_6
    move-object v10, v3

    move-object v3, v1

    move-object v1, v10

    move-object v10, v6

    const/16 v21, 0x2

    move-object v6, v2

    move-object v2, v4

    move v4, v5

    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v5    # "stackTop":I
    .restart local v1    # "stack":[Ljava/lang/Object;
    .local v2, "sDbl":[D
    .local v4, "stackTop":I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v10    # "iCode":[B
    invoke-static {v3, v1, v2, v4, v8}, Lorg/mozilla/javascript/Interpreter;->doRefMember(Lorg/mozilla/javascript/Context;[Ljava/lang/Object;[DII)I

    move-result v0

    move v5, v0

    .line 2287
    .end local v4    # "stackTop":I
    .restart local v5    # "stackTop":I
    move-object v4, v3

    move-object v3, v1

    move-object v1, v4

    move-object v4, v2

    move-object v2, v6

    move-object v6, v10

    move-object/from16 v10, v23

    goto/16 :goto_5

    .line 2498
    .end local v1    # "stack":[Ljava/lang/Object;
    .end local v10    # "iCode":[B
    .local v2, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .local v4, "sDbl":[D
    .local v6, "iCode":[B
    :pswitch_7
    move-object v10, v3

    move-object v3, v1

    move-object v1, v10

    move-object v10, v6

    const/16 v21, 0x2

    move-object v6, v2

    move-object v2, v4

    move v4, v5

    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v5    # "stackTop":I
    .restart local v1    # "stack":[Ljava/lang/Object;
    .local v2, "sDbl":[D
    .local v4, "stackTop":I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v10    # "iCode":[B
    aget-object v0, v1, v4

    .line 2499
    .local v0, "value":Ljava/lang/Object;
    if-eq v0, v11, :cond_9

    .line 2500
    invoke-static {v0, v3}, Lorg/mozilla/javascript/ScriptRuntime;->escapeTextValue(Ljava/lang/Object;Lorg/mozilla/javascript/Context;)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v1, v4

    move-object/from16 v22, v2

    move v5, v4

    move-object v2, v6

    move-object v12, v10

    move/from16 v33, v14

    move-object v9, v15

    move/from16 v35, v20

    move/from16 v15, v21

    move-object/from16 v21, v1

    move-object v1, v3

    move-object v14, v7

    goto/16 :goto_1e

    .line 2499
    :cond_9
    move-object/from16 v22, v2

    move v5, v4

    move-object v2, v6

    move-object v12, v10

    move/from16 v33, v14

    move-object v9, v15

    move/from16 v35, v20

    move/from16 v15, v21

    move-object/from16 v21, v1

    move-object v1, v3

    move-object v14, v7

    goto/16 :goto_1e

    .line 2489
    .end local v0    # "value":Ljava/lang/Object;
    .end local v1    # "stack":[Ljava/lang/Object;
    .end local v10    # "iCode":[B
    .local v2, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .local v4, "sDbl":[D
    .restart local v5    # "stackTop":I
    .local v6, "iCode":[B
    :pswitch_8
    move-object v10, v3

    move-object v3, v1

    move-object v1, v10

    move-object v10, v6

    const/16 v21, 0x2

    move-object v6, v2

    move-object v2, v4

    move v4, v5

    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v5    # "stackTop":I
    .restart local v1    # "stack":[Ljava/lang/Object;
    .local v2, "sDbl":[D
    .local v4, "stackTop":I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v10    # "iCode":[B
    aget-object v0, v1, v4

    .line 2490
    .restart local v0    # "value":Ljava/lang/Object;
    if-eq v0, v11, :cond_a

    .line 2491
    nop

    .line 2492
    invoke-static {v0, v3}, Lorg/mozilla/javascript/ScriptRuntime;->escapeAttributeValue(Ljava/lang/Object;Lorg/mozilla/javascript/Context;)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v1, v4

    move-object/from16 v22, v2

    move v5, v4

    move-object v2, v6

    move-object v12, v10

    move/from16 v33, v14

    move-object v9, v15

    move/from16 v35, v20

    move/from16 v15, v21

    move-object/from16 v21, v1

    move-object v1, v3

    move-object v14, v7

    goto/16 :goto_1e

    .line 2490
    :cond_a
    move-object/from16 v22, v2

    move v5, v4

    move-object v2, v6

    move-object v12, v10

    move/from16 v33, v14

    move-object v9, v15

    move/from16 v35, v20

    move/from16 v15, v21

    move-object/from16 v21, v1

    move-object v1, v3

    move-object v14, v7

    goto/16 :goto_1e

    .line 2481
    .end local v0    # "value":Ljava/lang/Object;
    .end local v1    # "stack":[Ljava/lang/Object;
    .end local v10    # "iCode":[B
    .local v2, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .local v4, "sDbl":[D
    .restart local v5    # "stackTop":I
    .local v6, "iCode":[B
    :pswitch_9
    move-object v10, v3

    move-object v3, v1

    move-object v1, v10

    move-object v10, v6

    const/16 v21, 0x2

    move-object v6, v2

    move-object v2, v4

    move v4, v5

    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v5    # "stackTop":I
    .restart local v1    # "stack":[Ljava/lang/Object;
    .local v2, "sDbl":[D
    .local v4, "stackTop":I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v10    # "iCode":[B
    aget-object v0, v1, v4

    .line 2482
    .restart local v0    # "value":Ljava/lang/Object;
    if-ne v0, v11, :cond_b

    .line 2483
    aget-wide v31, v2, v4

    invoke-static/range {v31 .. v32}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v5

    move-object v0, v5

    .line 2484
    :cond_b
    invoke-static {v0, v3}, Lorg/mozilla/javascript/ScriptRuntime;->setDefaultNamespace(Ljava/lang/Object;Lorg/mozilla/javascript/Context;)Ljava/lang/Object;

    move-result-object v5

    aput-object v5, v1, v4

    .line 2485
    move-object/from16 v22, v2

    move v5, v4

    move-object v2, v6

    move-object v12, v10

    move/from16 v33, v14

    move-object v9, v15

    move/from16 v35, v20

    move/from16 v15, v21

    move-object/from16 v21, v1

    move-object v1, v3

    move-object v14, v7

    goto/16 :goto_1e

    .line 2175
    .end local v0    # "value":Ljava/lang/Object;
    .end local v1    # "stack":[Ljava/lang/Object;
    .end local v10    # "iCode":[B
    .local v2, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .local v4, "sDbl":[D
    .restart local v5    # "stackTop":I
    .local v6, "iCode":[B
    :pswitch_a
    move-object v10, v3

    move-object v3, v1

    move-object v1, v10

    move-object v10, v6

    const/16 v21, 0x2

    move-object v6, v2

    move-object v2, v4

    move v4, v5

    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v5    # "stackTop":I
    .restart local v1    # "stack":[Ljava/lang/Object;
    .local v2, "sDbl":[D
    .local v4, "stackTop":I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v10    # "iCode":[B
    invoke-static {v6}, Lorg/mozilla/javascript/Interpreter;->getCurrentFrameHomeObject(Lorg/mozilla/javascript/Interpreter$CallFrame;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 2176
    .local v0, "homeObject":Lorg/mozilla/javascript/Scriptable;
    if-nez v0, :cond_c

    .line 2181
    add-int/lit8 v5, v4, 0x1

    .end local v4    # "stackTop":I
    .restart local v5    # "stackTop":I
    sget-object v4, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    aput-object v4, v1, v5

    move-object v4, v3

    move-object v3, v1

    move-object v1, v4

    move-object v4, v2

    move-object v2, v6

    move-object v6, v10

    move-object/from16 v10, v23

    goto/16 :goto_5

    .line 2183
    .end local v5    # "stackTop":I
    .restart local v4    # "stackTop":I
    :cond_c
    add-int/lit8 v5, v4, 0x1

    .end local v4    # "stackTop":I
    .restart local v5    # "stackTop":I
    invoke-interface {v0}, Lorg/mozilla/javascript/Scriptable;->getPrototype()Lorg/mozilla/javascript/Scriptable;

    move-result-object v4

    aput-object v4, v1, v5

    .line 2185
    move-object v4, v3

    move-object v3, v1

    move-object v1, v4

    move-object v4, v2

    move-object v2, v6

    move-object v6, v10

    move-object/from16 v10, v23

    goto/16 :goto_5

    .line 2275
    .end local v0    # "homeObject":Lorg/mozilla/javascript/Scriptable;
    .end local v1    # "stack":[Ljava/lang/Object;
    .end local v10    # "iCode":[B
    .local v2, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .local v4, "sDbl":[D
    .local v6, "iCode":[B
    :pswitch_b
    move-object v10, v3

    move-object v3, v1

    move-object v1, v10

    move-object v10, v6

    const/16 v21, 0x2

    move-object v6, v2

    move-object v2, v4

    move v4, v5

    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v5    # "stackTop":I
    .restart local v1    # "stack":[Ljava/lang/Object;
    .local v2, "sDbl":[D
    .local v4, "stackTop":I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v10    # "iCode":[B
    aget-object v0, v1, v4

    .line 2276
    .local v0, "obj":Ljava/lang/Object;
    if-ne v0, v11, :cond_d

    .line 2277
    aget-wide v31, v2, v4

    invoke-static/range {v31 .. v32}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v5

    move-object v0, v5

    .line 2278
    :cond_d
    iget-object v5, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    .line 2279
    invoke-static {v0, v7, v3, v5}, Lorg/mozilla/javascript/ScriptRuntime;->specialRef(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Ref;

    move-result-object v5

    aput-object v5, v1, v4

    .line 2281
    move-object/from16 v22, v2

    move v5, v4

    move-object v2, v6

    move-object v12, v10

    move/from16 v33, v14

    move-object v9, v15

    move/from16 v35, v20

    move/from16 v15, v21

    move-object/from16 v21, v1

    move-object v1, v3

    move-object v14, v7

    goto/16 :goto_1e

    .line 1824
    .end local v0    # "obj":Ljava/lang/Object;
    .end local v1    # "stack":[Ljava/lang/Object;
    .end local v10    # "iCode":[B
    .local v2, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .local v4, "sDbl":[D
    .restart local v5    # "stackTop":I
    .local v6, "iCode":[B
    :pswitch_c
    move-object v10, v3

    move-object v3, v1

    move-object v1, v10

    move-object v10, v6

    const/16 v21, 0x2

    move-object v6, v2

    move-object v2, v4

    move v4, v5

    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v5    # "stackTop":I
    .restart local v1    # "stack":[Ljava/lang/Object;
    .local v2, "sDbl":[D
    .local v4, "stackTop":I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v10    # "iCode":[B
    aget-object v0, v1, v4

    check-cast v0, Lorg/mozilla/javascript/Ref;

    .line 1825
    .local v0, "ref":Lorg/mozilla/javascript/Ref;
    invoke-static {v0, v3}, Lorg/mozilla/javascript/ScriptRuntime;->refDel(Lorg/mozilla/javascript/Ref;Lorg/mozilla/javascript/Context;)Ljava/lang/Object;

    move-result-object v5

    aput-object v5, v1, v4
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    .line 1826
    move-object/from16 v22, v2

    move v5, v4

    move-object v2, v6

    move-object v12, v10

    move/from16 v33, v14

    move-object v9, v15

    move/from16 v35, v20

    move/from16 v15, v21

    move-object/from16 v21, v1

    move-object v1, v3

    move-object v14, v7

    goto/16 :goto_1e

    .line 2635
    .end local v0    # "ref":Lorg/mozilla/javascript/Ref;
    .end local v1    # "stack":[Ljava/lang/Object;
    .end local v2    # "sDbl":[D
    .end local v4    # "stackTop":I
    .end local v9    # "op":I
    .end local v10    # "iCode":[B
    .end local v24    # "vars":[Ljava/lang/Object;
    .end local v25    # "varDbls":[D
    .end local v26    # "varAttributes":[I
    .end local v28    # "strings":[Ljava/lang/String;
    .end local v29    # "bigInts":[Ljava/math/BigInteger;
    :catchall_3
    move-exception v0

    move-object v1, v3

    move-object v3, v7

    move v5, v8

    move/from16 v31, v13

    move/from16 v33, v14

    move-object v9, v15

    move/from16 v2, v20

    move/from16 v15, v21

    move-object/from16 v4, v30

    const/16 v32, 0x0

    move-object v7, v6

    goto/16 :goto_23

    .line 1813
    .local v2, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .local v4, "sDbl":[D
    .restart local v5    # "stackTop":I
    .local v6, "iCode":[B
    .restart local v9    # "op":I
    .restart local v24    # "vars":[Ljava/lang/Object;
    .restart local v25    # "varDbls":[D
    .restart local v26    # "varAttributes":[I
    .restart local v28    # "strings":[Ljava/lang/String;
    .restart local v29    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_d
    move-object v10, v3

    move-object v3, v1

    move-object v1, v10

    move-object v10, v6

    const/16 v21, 0x2

    move-object v6, v2

    move-object v2, v4

    move v4, v5

    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v5    # "stackTop":I
    .restart local v1    # "stack":[Ljava/lang/Object;
    .local v2, "sDbl":[D
    .local v4, "stackTop":I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v10    # "iCode":[B
    :try_start_8
    aget-object v0, v1, v4
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 1814
    .local v0, "value":Ljava/lang/Object;
    if-ne v0, v11, :cond_e

    .line 1815
    :try_start_9
    aget-wide v31, v2, v4

    invoke-static/range {v31 .. v32}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v5
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    move-object v0, v5

    .line 1816
    :cond_e
    add-int/lit8 v5, v4, -0x1

    .line 1817
    .end local v4    # "stackTop":I
    .restart local v5    # "stackTop":I
    :try_start_a
    aget-object v4, v1, v5

    check-cast v4, Lorg/mozilla/javascript/Ref;
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    .line 1818
    .local v4, "ref":Lorg/mozilla/javascript/Ref;
    move/from16 v31, v13

    :try_start_b
    iget-object v13, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    .line 1819
    invoke-static {v4, v0, v3, v13}, Lorg/mozilla/javascript/ScriptRuntime;->refSet(Lorg/mozilla/javascript/Ref;Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v13

    aput-object v13, v1, v5

    .line 1820
    move-object v4, v3

    move-object v3, v1

    move-object v1, v4

    move-object v4, v2

    move-object v2, v6

    move-object v6, v10

    move-object/from16 v10, v23

    move/from16 v13, v31

    goto/16 :goto_5

    .line 2635
    .end local v0    # "value":Ljava/lang/Object;
    .end local v1    # "stack":[Ljava/lang/Object;
    .end local v2    # "sDbl":[D
    .end local v4    # "ref":Lorg/mozilla/javascript/Ref;
    .end local v5    # "stackTop":I
    .end local v9    # "op":I
    .end local v10    # "iCode":[B
    .end local v24    # "vars":[Ljava/lang/Object;
    .end local v25    # "varDbls":[D
    .end local v26    # "varAttributes":[I
    .end local v28    # "strings":[Ljava/lang/String;
    .end local v29    # "bigInts":[Ljava/math/BigInteger;
    :catchall_4
    move-exception v0

    move/from16 v31, v13

    move-object v1, v3

    move-object v3, v7

    move v5, v8

    move/from16 v33, v14

    move-object v9, v15

    move/from16 v2, v20

    move/from16 v15, v21

    move-object/from16 v4, v30

    const/16 v32, 0x0

    move-object v7, v6

    goto/16 :goto_23

    .line 1807
    .local v2, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .local v4, "sDbl":[D
    .restart local v5    # "stackTop":I
    .local v6, "iCode":[B
    .restart local v9    # "op":I
    .restart local v24    # "vars":[Ljava/lang/Object;
    .restart local v25    # "varDbls":[D
    .restart local v26    # "varAttributes":[I
    .restart local v28    # "strings":[Ljava/lang/String;
    .restart local v29    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_e
    move-object v10, v3

    move-object v3, v1

    move-object v1, v10

    move-object v10, v6

    move/from16 v31, v13

    const/16 v21, 0x2

    move-object v6, v2

    move-object v2, v4

    move v4, v5

    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v5    # "stackTop":I
    .restart local v1    # "stack":[Ljava/lang/Object;
    .local v2, "sDbl":[D
    .local v4, "stackTop":I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v10    # "iCode":[B
    aget-object v0, v1, v4

    check-cast v0, Lorg/mozilla/javascript/Ref;

    .line 1808
    .local v0, "ref":Lorg/mozilla/javascript/Ref;
    invoke-static {v0, v3}, Lorg/mozilla/javascript/ScriptRuntime;->refGet(Lorg/mozilla/javascript/Ref;Lorg/mozilla/javascript/Context;)Ljava/lang/Object;

    move-result-object v5

    aput-object v5, v1, v4

    .line 1809
    move-object/from16 v22, v2

    move v5, v4

    move-object v2, v6

    move-object v12, v10

    move/from16 v33, v14

    move-object v9, v15

    move/from16 v35, v20

    move/from16 v15, v21

    move-object/from16 v21, v1

    move-object v1, v3

    move-object v14, v7

    goto/16 :goto_1e

    .line 2426
    .end local v0    # "ref":Lorg/mozilla/javascript/Ref;
    .end local v1    # "stack":[Ljava/lang/Object;
    .end local v10    # "iCode":[B
    .local v2, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .local v4, "sDbl":[D
    .restart local v5    # "stackTop":I
    .local v6, "iCode":[B
    :pswitch_f
    move-object v10, v3

    move-object v3, v1

    move-object v1, v10

    move-object v10, v6

    move/from16 v31, v13

    const/16 v21, 0x2

    move-object v6, v2

    move-object v2, v4

    move v4, v5

    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v5    # "stackTop":I
    .restart local v1    # "stack":[Ljava/lang/Object;
    .local v2, "sDbl":[D
    .local v4, "stackTop":I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v10    # "iCode":[B
    aget-object v0, v1, v4

    check-cast v0, [Ljava/lang/Object;

    .line 2427
    .local v0, "values":[Ljava/lang/Object;
    add-int/lit8 v5, v4, -0x1

    .line 2428
    .end local v4    # "stackTop":I
    .restart local v5    # "stackTop":I
    aget-object v4, v1, v5

    check-cast v4, [I

    .line 2429
    .local v4, "getterSetters":[I
    add-int/lit8 v5, v5, -0x1

    .line 2430
    aget-object v13, v1, v5

    check-cast v13, [Ljava/lang/Object;

    .line 2431
    .local v13, "keys":[Ljava/lang/Object;
    add-int/lit8 v22, v5, -0x1

    .line 2432
    .end local v5    # "stackTop":I
    .local v22, "stackTop":I
    aget-object v5, v1, v22

    check-cast v5, Lorg/mozilla/javascript/Scriptable;

    .line 2433
    .local v5, "object":Lorg/mozilla/javascript/Scriptable;
    move-object/from16 v27, v2

    move-object v2, v0

    move-object v0, v5

    .end local v5    # "object":Lorg/mozilla/javascript/Scriptable;
    .local v0, "object":Lorg/mozilla/javascript/Scriptable;
    .local v2, "values":[Ljava/lang/Object;
    .local v27, "sDbl":[D
    iget-object v5, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    move-object v12, v13

    move-object v13, v1

    move-object v1, v12

    move-object v12, v4

    move-object v4, v3

    move-object v3, v12

    move-object/from16 v12, v27

    .end local v4    # "getterSetters":[I
    .end local v27    # "sDbl":[D
    .local v1, "keys":[Ljava/lang/Object;
    .local v3, "getterSetters":[I
    .local v12, "sDbl":[D
    .local v13, "stack":[Ljava/lang/Object;
    :try_start_c
    invoke-static/range {v0 .. v5}, Lorg/mozilla/javascript/ScriptRuntime;->fillObjectLiteral(Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;[Ljava/lang/Object;[ILorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    move-object v5, v0

    move-object v0, v1

    move-object v1, v4

    .line 2435
    .end local v1    # "keys":[Ljava/lang/Object;
    .local v0, "keys":[Ljava/lang/Object;
    .restart local v5    # "object":Lorg/mozilla/javascript/Scriptable;
    move-object v2, v6

    move-object v6, v10

    move-object v4, v12

    move-object v3, v13

    move/from16 v5, v22

    move-object/from16 v10, v23

    move/from16 v13, v31

    goto/16 :goto_5

    .line 2635
    .end local v0    # "keys":[Ljava/lang/Object;
    .end local v2    # "values":[Ljava/lang/Object;
    .end local v3    # "getterSetters":[I
    .end local v5    # "object":Lorg/mozilla/javascript/Scriptable;
    .end local v9    # "op":I
    .end local v10    # "iCode":[B
    .end local v12    # "sDbl":[D
    .end local v13    # "stack":[Ljava/lang/Object;
    .end local v22    # "stackTop":I
    .end local v24    # "vars":[Ljava/lang/Object;
    .end local v25    # "varDbls":[D
    .end local v26    # "varAttributes":[I
    .end local v28    # "strings":[Ljava/lang/String;
    .end local v29    # "bigInts":[Ljava/math/BigInteger;
    :catchall_5
    move-exception v0

    move-object v1, v4

    move-object v3, v7

    move v5, v8

    move/from16 v33, v14

    move-object v9, v15

    move/from16 v2, v20

    move/from16 v15, v21

    move-object/from16 v4, v30

    const/16 v32, 0x0

    move-object v7, v6

    goto/16 :goto_23

    :catchall_6
    move-exception v0

    move-object v1, v3

    move-object v3, v7

    move v5, v8

    move/from16 v33, v14

    move-object v9, v15

    move/from16 v2, v20

    move/from16 v15, v21

    move-object/from16 v4, v30

    const/16 v32, 0x0

    move-object v7, v6

    goto/16 :goto_23

    .line 1594
    .local v2, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v3, "stack":[Ljava/lang/Object;
    .local v4, "sDbl":[D
    .local v5, "stackTop":I
    .local v6, "iCode":[B
    .restart local v9    # "op":I
    .restart local v24    # "vars":[Ljava/lang/Object;
    .restart local v25    # "varDbls":[D
    .restart local v26    # "varAttributes":[I
    .restart local v28    # "strings":[Ljava/lang/String;
    .restart local v29    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_10
    move-object v12, v4

    move v4, v5

    move-object v10, v6

    move/from16 v31, v13

    const/16 v21, 0x2

    move-object v6, v2

    move-object v13, v3

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v5    # "stackTop":I
    .local v4, "stackTop":I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v10    # "iCode":[B
    .restart local v12    # "sDbl":[D
    .restart local v13    # "stack":[Ljava/lang/Object;
    move-object/from16 v22, v12

    move/from16 v33, v14

    move-object v9, v15

    move/from16 v35, v20

    move/from16 v15, v21

    move-object/from16 v36, v23

    move-object v14, v7

    move-object v12, v10

    move-object/from16 v21, v13

    goto/16 :goto_1b

    .line 2188
    .end local v10    # "iCode":[B
    .end local v12    # "sDbl":[D
    .end local v13    # "stack":[Ljava/lang/Object;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .local v4, "sDbl":[D
    .restart local v5    # "stackTop":I
    .local v6, "iCode":[B
    :pswitch_11
    move-object v12, v4

    move v4, v5

    move-object v10, v6

    move/from16 v31, v13

    const/16 v21, 0x2

    move-object v6, v2

    move-object v13, v3

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v5    # "stackTop":I
    .local v4, "stackTop":I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v10    # "iCode":[B
    .restart local v12    # "sDbl":[D
    .restart local v13    # "stack":[Ljava/lang/Object;
    add-int/lit8 v5, v4, 0x1

    .end local v4    # "stackTop":I
    .restart local v5    # "stackTop":I
    :try_start_d
    iget-object v0, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->fnOrScript:Lorg/mozilla/javascript/InterpretedFunction;

    aput-object v0, v13, v5

    .line 2189
    move-object v2, v6

    move-object v6, v10

    move-object v4, v12

    move-object v3, v13

    move-object/from16 v10, v23

    move/from16 v13, v31

    goto/16 :goto_5

    .line 2263
    .end local v10    # "iCode":[B
    .end local v12    # "sDbl":[D
    .end local v13    # "stack":[Ljava/lang/Object;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .local v4, "sDbl":[D
    .local v6, "iCode":[B
    :pswitch_12
    move-object v12, v4

    move v4, v5

    move-object v10, v6

    move/from16 v31, v13

    const/16 v21, 0x2

    move-object v6, v2

    move-object v13, v3

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v5    # "stackTop":I
    .local v4, "stackTop":I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v10    # "iCode":[B
    .restart local v12    # "sDbl":[D
    .restart local v13    # "stack":[Ljava/lang/Object;
    iget v0, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->localShift:I

    add-int/2addr v8, v0

    .line 2264
    aget-object v0, v13, v8

    .line 2265
    .local v0, "val":Ljava/lang/Object;
    add-int/lit8 v5, v4, 0x1

    .line 2266
    .end local v4    # "stackTop":I
    .restart local v5    # "stackTop":I
    nop

    .line 2267
    const/16 v2, 0x43

    if-ne v9, v2, :cond_f

    .line 2268
    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->enumNext(Ljava/lang/Object;Lorg/mozilla/javascript/Context;)Ljava/lang/Boolean;

    move-result-object v2

    goto :goto_6

    .line 2269
    :cond_f
    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->enumId(Ljava/lang/Object;Lorg/mozilla/javascript/Context;)Ljava/lang/Object;

    move-result-object v2

    :goto_6
    aput-object v2, v13, v5

    .line 2270
    move-object v2, v6

    move-object v6, v10

    move-object v4, v12

    move-object v3, v13

    move-object/from16 v10, v23

    move/from16 v13, v31

    goto/16 :goto_5

    .line 2242
    .end local v0    # "val":Ljava/lang/Object;
    .end local v10    # "iCode":[B
    .end local v12    # "sDbl":[D
    .end local v13    # "stack":[Ljava/lang/Object;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .local v4, "sDbl":[D
    .local v6, "iCode":[B
    :pswitch_13
    move-object v12, v4

    move v4, v5

    move-object v10, v6

    move/from16 v31, v13

    const/16 v21, 0x2

    move-object v6, v2

    move-object v13, v3

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v5    # "stackTop":I
    .local v4, "stackTop":I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v10    # "iCode":[B
    .restart local v12    # "sDbl":[D
    .restart local v13    # "stack":[Ljava/lang/Object;
    aget-object v0, v13, v4

    .line 2243
    .local v0, "lhs":Ljava/lang/Object;
    if-ne v0, v11, :cond_10

    .line 2244
    aget-wide v2, v12, v4

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v2

    move-object v0, v2

    .line 2245
    :cond_10
    add-int/lit8 v5, v4, -0x1

    .line 2246
    .end local v4    # "stackTop":I
    .restart local v5    # "stackTop":I
    iget v2, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->localShift:I

    add-int/2addr v8, v2

    .line 2248
    const/16 v2, 0x3f

    if-ne v9, v2, :cond_11

    .line 2249
    const/4 v2, 0x0

    goto :goto_7

    .line 2250
    :cond_11
    const/16 v2, 0x40

    if-ne v9, v2, :cond_12

    .line 2251
    move/from16 v2, v31

    goto :goto_7

    .line 2252
    :cond_12
    const/16 v2, 0x42

    if-ne v9, v2, :cond_13

    .line 2254
    const/4 v2, 0x6

    goto :goto_7

    .line 2255
    :cond_13
    move/from16 v2, v21

    :goto_7
    nop

    .line 2256
    .local v2, "enumType":I
    iget-object v3, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    .line 2257
    invoke-static {v0, v1, v3, v2}, Lorg/mozilla/javascript/ScriptRuntime;->enumInit(Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;I)Ljava/lang/Object;

    move-result-object v3

    aput-object v3, v13, v8

    .line 2258
    move-object v2, v6

    move-object v6, v10

    move-object v4, v12

    move-object v3, v13

    move-object/from16 v10, v23

    move/from16 v13, v31

    goto/16 :goto_5

    .line 2216
    .end local v0    # "lhs":Ljava/lang/Object;
    .end local v10    # "iCode":[B
    .end local v12    # "sDbl":[D
    .end local v13    # "stack":[Ljava/lang/Object;
    .local v2, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .local v4, "sDbl":[D
    .local v6, "iCode":[B
    :pswitch_14
    move-object v12, v4

    move v4, v5

    move-object v10, v6

    move/from16 v31, v13

    const/16 v21, 0x2

    move-object v6, v2

    move-object v13, v3

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v5    # "stackTop":I
    .local v4, "stackTop":I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v10    # "iCode":[B
    .restart local v12    # "sDbl":[D
    .restart local v13    # "stack":[Ljava/lang/Object;
    add-int/lit8 v5, v4, -0x1

    .line 2217
    .end local v4    # "stackTop":I
    .restart local v5    # "stackTop":I
    iget v0, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->localShift:I

    add-int/2addr v8, v0

    .line 2219
    iget-object v0, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget-object v0, v0, Lorg/mozilla/javascript/InterpreterData;->itsICode:[B

    iget v2, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    aget-byte v0, v0, v2

    if-eqz v0, :cond_14

    move/from16 v0, v31

    goto :goto_8

    :cond_14
    const/4 v0, 0x0

    .line 2220
    .local v0, "afterFirstScope":Z
    :goto_8
    add-int/lit8 v2, v5, 0x1

    aget-object v2, v13, v2

    check-cast v2, Ljava/lang/Throwable;

    .line 2222
    .local v2, "caughtException":Ljava/lang/Throwable;
    if-nez v0, :cond_15

    .line 2223
    const/4 v3, 0x0

    .local v3, "lastCatchScope":Lorg/mozilla/javascript/Scriptable;
    goto :goto_9

    .line 2225
    .end local v3    # "lastCatchScope":Lorg/mozilla/javascript/Scriptable;
    :cond_15
    aget-object v3, v13, v8

    check-cast v3, Lorg/mozilla/javascript/Scriptable;

    .line 2227
    .restart local v3    # "lastCatchScope":Lorg/mozilla/javascript/Scriptable;
    :goto_9
    iget-object v4, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    .line 2228
    invoke-static {v2, v3, v7, v1, v4}, Lorg/mozilla/javascript/ScriptRuntime;->newCatchScope(Ljava/lang/Throwable;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v4

    aput-object v4, v13, v8

    .line 2234
    iget v4, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    add-int/lit8 v4, v4, 0x1

    iput v4, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    .line 2235
    move-object v2, v6

    move-object v6, v10

    move-object v4, v12

    move-object v3, v13

    move-object/from16 v10, v23

    move/from16 v13, v31

    goto/16 :goto_5

    .line 1346
    .end local v0    # "afterFirstScope":Z
    .end local v10    # "iCode":[B
    .end local v12    # "sDbl":[D
    .end local v13    # "stack":[Ljava/lang/Object;
    .local v2, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v3, "stack":[Ljava/lang/Object;
    .local v4, "sDbl":[D
    .local v6, "iCode":[B
    :pswitch_15
    move-object v12, v4

    move v4, v5

    move-object v10, v6

    move/from16 v31, v13

    const/16 v21, 0x2

    move-object v6, v2

    move-object v13, v3

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v5    # "stackTop":I
    .local v4, "stackTop":I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v10    # "iCode":[B
    .restart local v12    # "sDbl":[D
    .restart local v13    # "stack":[Ljava/lang/Object;
    move-object v4, v12

    move/from16 v33, v14

    move-object/from16 p2, v15

    move/from16 v35, v20

    move/from16 v15, v21

    move-object/from16 v36, v23

    move-object v14, v7

    move v13, v9

    move-object v12, v10

    move-object/from16 v9, v26

    move/from16 v27, v8

    goto/16 :goto_18

    .end local v10    # "iCode":[B
    .end local v12    # "sDbl":[D
    .end local v13    # "stack":[Ljava/lang/Object;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .local v4, "sDbl":[D
    .restart local v5    # "stackTop":I
    .local v6, "iCode":[B
    :pswitch_16
    move-object v12, v4

    move v4, v5

    move-object v10, v6

    move/from16 v31, v13

    const/16 v21, 0x2

    move-object v6, v2

    move-object v13, v3

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v5    # "stackTop":I
    .local v4, "stackTop":I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v10    # "iCode":[B
    .restart local v12    # "sDbl":[D
    .restart local v13    # "stack":[Ljava/lang/Object;
    move-object/from16 v27, v12

    move/from16 v33, v14

    move-object/from16 p2, v15

    move/from16 v35, v20

    move/from16 v15, v21

    move-object/from16 v36, v23

    move-object v14, v7

    move-object v12, v10

    move-object/from16 v21, v13

    move v13, v9

    move-object/from16 v9, v26

    move/from16 v26, v8

    goto/16 :goto_17

    .line 1838
    .end local v10    # "iCode":[B
    .end local v12    # "sDbl":[D
    .end local v13    # "stack":[Ljava/lang/Object;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .local v4, "sDbl":[D
    .restart local v5    # "stackTop":I
    .local v6, "iCode":[B
    :pswitch_17
    move-object v12, v4

    move v4, v5

    move-object v10, v6

    move/from16 v31, v13

    const/16 v21, 0x2

    move-object v6, v2

    move-object v13, v3

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v5    # "stackTop":I
    .local v4, "stackTop":I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v10    # "iCode":[B
    .restart local v12    # "sDbl":[D
    .restart local v13    # "stack":[Ljava/lang/Object;
    add-int/lit8 v5, v4, 0x1

    .line 1839
    .end local v4    # "stackTop":I
    .restart local v5    # "stackTop":I
    iget v0, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->localShift:I

    add-int/2addr v8, v0

    .line 1840
    aget-object v0, v13, v8

    aput-object v0, v13, v5

    .line 1841
    aget-wide v2, v12, v8

    aput-wide v2, v12, v5

    .line 1842
    move-object v2, v6

    move-object v6, v10

    move-object v4, v12

    move-object v3, v13

    move-object/from16 v10, v23

    move/from16 v13, v31

    goto/16 :goto_5

    .line 1454
    .end local v10    # "iCode":[B
    .end local v12    # "sDbl":[D
    .end local v13    # "stack":[Ljava/lang/Object;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .local v4, "sDbl":[D
    .local v6, "iCode":[B
    :pswitch_18
    move-object v12, v4

    move v4, v5

    move-object v10, v6

    move/from16 v31, v13

    const/16 v21, 0x2

    move-object v6, v2

    move-object v13, v3

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v5    # "stackTop":I
    .local v4, "stackTop":I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v10    # "iCode":[B
    .restart local v12    # "sDbl":[D
    .restart local v13    # "stack":[Ljava/lang/Object;
    invoke-static {v1, v9, v13, v12, v4}, Lorg/mozilla/javascript/Interpreter;->doInOrInstanceof(Lorg/mozilla/javascript/Context;I[Ljava/lang/Object;[DI)I

    move-result v0

    move v5, v0

    .line 1455
    .end local v4    # "stackTop":I
    .restart local v5    # "stackTop":I
    move-object v2, v6

    move-object v6, v10

    move-object v4, v12

    move-object v3, v13

    move-object/from16 v10, v23

    move/from16 v13, v31

    goto/16 :goto_5

    .line 1439
    .end local v10    # "iCode":[B
    .end local v12    # "sDbl":[D
    .end local v13    # "stack":[Ljava/lang/Object;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .local v4, "sDbl":[D
    .local v6, "iCode":[B
    :pswitch_19
    move-object v12, v4

    move v4, v5

    move-object v10, v6

    move/from16 v31, v13

    const/16 v21, 0x2

    move-object v6, v2

    move-object v13, v3

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v5    # "stackTop":I
    .local v4, "stackTop":I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v10    # "iCode":[B
    .restart local v12    # "sDbl":[D
    .restart local v13    # "stack":[Ljava/lang/Object;
    iget v0, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->localShift:I
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_8

    add-int v5, v8, v0

    .line 1440
    .end local v8    # "indexReg":I
    .local v5, "indexReg":I
    :try_start_e
    aget-object v0, v13, v5
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_7

    .line 1441
    .end local v19    # "throwable":Ljava/lang/Object;
    .local v0, "throwable":Ljava/lang/Object;
    move-object v3, v0

    move v8, v5

    move/from16 v33, v14

    move-object v9, v15

    move-object/from16 v10, v16

    move-wide/from16 v12, v17

    move/from16 v2, v20

    move/from16 v15, v21

    const/16 v32, 0x0

    move-object v14, v7

    goto/16 :goto_24

    .line 2635
    .end local v0    # "throwable":Ljava/lang/Object;
    .end local v4    # "stackTop":I
    .end local v9    # "op":I
    .end local v10    # "iCode":[B
    .end local v12    # "sDbl":[D
    .end local v13    # "stack":[Ljava/lang/Object;
    .end local v24    # "vars":[Ljava/lang/Object;
    .end local v25    # "varDbls":[D
    .end local v26    # "varAttributes":[I
    .end local v28    # "strings":[Ljava/lang/String;
    .end local v29    # "bigInts":[Ljava/math/BigInteger;
    .restart local v19    # "throwable":Ljava/lang/Object;
    :catchall_7
    move-exception v0

    move-object v3, v7

    move/from16 v33, v14

    move-object v9, v15

    move/from16 v2, v20

    move/from16 v15, v21

    move-object/from16 v4, v30

    const/16 v32, 0x0

    move-object v7, v6

    goto/16 :goto_23

    .line 1426
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .local v4, "sDbl":[D
    .local v5, "stackTop":I
    .local v6, "iCode":[B
    .restart local v8    # "indexReg":I
    .restart local v9    # "op":I
    .restart local v24    # "vars":[Ljava/lang/Object;
    .restart local v25    # "varDbls":[D
    .restart local v26    # "varAttributes":[I
    .restart local v28    # "strings":[Ljava/lang/String;
    .restart local v29    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_1a
    move-object v12, v4

    move v4, v5

    move-object v10, v6

    move/from16 v31, v13

    const/16 v21, 0x2

    move-object v6, v2

    move-object v13, v3

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v5    # "stackTop":I
    .local v4, "stackTop":I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v10    # "iCode":[B
    .restart local v12    # "sDbl":[D
    .restart local v13    # "stack":[Ljava/lang/Object;
    :try_start_f
    aget-object v0, v13, v4

    .line 1427
    .local v0, "value":Ljava/lang/Object;
    if-ne v0, v11, :cond_16

    .line 1428
    aget-wide v2, v12, v4

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v2

    move-object v0, v2

    .line 1429
    :cond_16
    add-int/lit8 v5, v4, -0x1

    .line 1431
    .end local v4    # "stackTop":I
    .restart local v5    # "stackTop":I
    iget v2, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    invoke-static {v10, v2}, Lorg/mozilla/javascript/Interpreter;->getIndex([BI)I

    move-result v2

    .line 1432
    .local v2, "sourceLine":I
    new-instance v3, Lorg/mozilla/javascript/JavaScriptException;

    iget-object v4, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget-object v4, v4, Lorg/mozilla/javascript/InterpreterData;->itsSourceFile:Ljava/lang/String;

    invoke-direct {v3, v0, v4, v2}, Lorg/mozilla/javascript/JavaScriptException;-><init>(Ljava/lang/Object;Ljava/lang/String;I)V

    .line 1435
    .end local v19    # "throwable":Ljava/lang/Object;
    .local v3, "throwable":Ljava/lang/Object;
    move/from16 v33, v14

    move-object v9, v15

    move-object/from16 v10, v16

    move-wide/from16 v12, v17

    move/from16 v2, v20

    move/from16 v15, v21

    const/16 v32, 0x0

    move-object v14, v7

    goto/16 :goto_24

    .line 1657
    .end local v0    # "value":Ljava/lang/Object;
    .end local v10    # "iCode":[B
    .end local v12    # "sDbl":[D
    .end local v13    # "stack":[Ljava/lang/Object;
    .local v2, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v3, "stack":[Ljava/lang/Object;
    .local v4, "sDbl":[D
    .local v6, "iCode":[B
    .restart local v19    # "throwable":Ljava/lang/Object;
    :pswitch_1b
    move-object v12, v4

    move v4, v5

    move-object v10, v6

    move/from16 v31, v13

    const/16 v21, 0x2

    move-object v6, v2

    move-object v13, v3

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v5    # "stackTop":I
    .local v4, "stackTop":I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v10    # "iCode":[B
    .restart local v12    # "sDbl":[D
    .restart local v13    # "stack":[Ljava/lang/Object;
    add-int/lit8 v5, v4, 0x1

    .end local v4    # "stackTop":I
    .restart local v5    # "stackTop":I
    iget-object v0, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    invoke-static {v1, v0, v7}, Lorg/mozilla/javascript/ScriptRuntime;->bind(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    aput-object v0, v13, v5

    .line 1658
    move-object v2, v6

    move-object v6, v10

    move-object v4, v12

    move-object v3, v13

    move-object/from16 v10, v23

    move/from16 v13, v31

    goto/16 :goto_5

    .line 2346
    .end local v10    # "iCode":[B
    .end local v12    # "sDbl":[D
    .end local v13    # "stack":[Ljava/lang/Object;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .local v4, "sDbl":[D
    .local v6, "iCode":[B
    :pswitch_1c
    move-object v12, v4

    move v4, v5

    move-object v10, v6

    move/from16 v31, v13

    const/16 v21, 0x2

    move-object v6, v2

    move-object v13, v3

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v5    # "stackTop":I
    .local v4, "stackTop":I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v10    # "iCode":[B
    .restart local v12    # "sDbl":[D
    .restart local v13    # "stack":[Ljava/lang/Object;
    iget-object v0, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget-object v0, v0, Lorg/mozilla/javascript/InterpreterData;->itsRegExpLiterals:[Ljava/lang/Object;

    aget-object v0, v0, v8

    .line 2347
    .local v0, "re":Ljava/lang/Object;
    add-int/lit8 v5, v4, 0x1

    .end local v4    # "stackTop":I
    .restart local v5    # "stackTop":I
    iget-object v2, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    invoke-static {v1, v2, v0}, Lorg/mozilla/javascript/ScriptRuntime;->wrapRegExp(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    aput-object v2, v13, v5

    .line 2348
    move-object v2, v6

    move-object v6, v10

    move-object v4, v12

    move-object v3, v13

    move-object/from16 v10, v23

    move/from16 v13, v31

    goto/16 :goto_5

    .line 1469
    .end local v0    # "re":Ljava/lang/Object;
    .end local v10    # "iCode":[B
    .end local v12    # "sDbl":[D
    .end local v13    # "stack":[Ljava/lang/Object;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .local v4, "sDbl":[D
    .local v6, "iCode":[B
    :pswitch_1d
    move-object v12, v4

    move v4, v5

    move-object v10, v6

    move/from16 v31, v13

    const/16 v21, 0x2

    move-object v6, v2

    move-object v13, v3

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v5    # "stackTop":I
    .local v4, "stackTop":I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v10    # "iCode":[B
    .restart local v12    # "sDbl":[D
    .restart local v13    # "stack":[Ljava/lang/Object;
    add-int/lit8 v5, v4, -0x1

    .line 1470
    .end local v4    # "stackTop":I
    .restart local v5    # "stackTop":I
    invoke-static {v13, v12, v5}, Lorg/mozilla/javascript/Interpreter;->doShallowEquals([Ljava/lang/Object;[DI)Z

    move-result v0

    .line 1471
    .local v0, "valBln":Z
    const/16 v2, 0x34

    if-ne v9, v2, :cond_17

    move/from16 v2, v31

    goto :goto_a

    :cond_17
    const/4 v2, 0x0

    :goto_a
    xor-int/2addr v0, v2

    .line 1472
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->wrapBoolean(Z)Ljava/lang/Boolean;

    move-result-object v2

    aput-object v2, v13, v5

    .line 1473
    move-object v2, v6

    move-object v6, v10

    move-object v4, v12

    move-object v3, v13

    move-object/from16 v10, v23

    move/from16 v13, v31

    goto/16 :goto_5

    .line 2194
    .end local v0    # "valBln":Z
    .end local v10    # "iCode":[B
    .end local v12    # "sDbl":[D
    .end local v13    # "stack":[Ljava/lang/Object;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .local v4, "sDbl":[D
    .local v6, "iCode":[B
    :pswitch_1e
    move-object v12, v4

    move v4, v5

    move-object v10, v6

    move/from16 v31, v13

    const/16 v21, 0x2

    move-object v6, v2

    move-object v13, v3

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v5    # "stackTop":I
    .local v4, "stackTop":I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v10    # "iCode":[B
    .restart local v12    # "sDbl":[D
    .restart local v13    # "stack":[Ljava/lang/Object;
    add-int/lit8 v5, v4, 0x1

    .end local v4    # "stackTop":I
    .restart local v5    # "stackTop":I
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    aput-object v0, v13, v5

    .line 2195
    move-object v2, v6

    move-object v6, v10

    move-object v4, v12

    move-object v3, v13

    move-object/from16 v10, v23

    move/from16 v13, v31

    goto/16 :goto_5

    .line 2191
    .end local v10    # "iCode":[B
    .end local v12    # "sDbl":[D
    .end local v13    # "stack":[Ljava/lang/Object;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .local v4, "sDbl":[D
    .local v6, "iCode":[B
    :pswitch_1f
    move-object v12, v4

    move v4, v5

    move-object v10, v6

    move/from16 v31, v13

    const/16 v21, 0x2

    move-object v6, v2

    move-object v13, v3

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v5    # "stackTop":I
    .local v4, "stackTop":I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v10    # "iCode":[B
    .restart local v12    # "sDbl":[D
    .restart local v13    # "stack":[Ljava/lang/Object;
    add-int/lit8 v5, v4, 0x1

    .end local v4    # "stackTop":I
    .restart local v5    # "stackTop":I
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    aput-object v0, v13, v5

    .line 2192
    move-object v2, v6

    move-object v6, v10

    move-object v4, v12

    move-object v3, v13

    move-object/from16 v10, v23

    move/from16 v13, v31

    goto/16 :goto_5

    .line 2163
    .end local v10    # "iCode":[B
    .end local v12    # "sDbl":[D
    .end local v13    # "stack":[Ljava/lang/Object;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .local v4, "sDbl":[D
    .local v6, "iCode":[B
    :pswitch_20
    move-object v12, v4

    move v4, v5

    move-object v10, v6

    move/from16 v31, v13

    const/16 v21, 0x2

    move-object v6, v2

    move-object v13, v3

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v5    # "stackTop":I
    .local v4, "stackTop":I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v10    # "iCode":[B
    .restart local v12    # "sDbl":[D
    .restart local v13    # "stack":[Ljava/lang/Object;
    add-int/lit8 v5, v4, 0x1

    .end local v4    # "stackTop":I
    .restart local v5    # "stackTop":I
    iget-object v0, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->thisObj:Lorg/mozilla/javascript/Scriptable;

    aput-object v0, v13, v5

    .line 2164
    move-object v2, v6

    move-object v6, v10

    move-object v4, v12

    move-object v3, v13

    move-object/from16 v10, v23

    move/from16 v13, v31

    goto/16 :goto_5

    .line 2160
    .end local v10    # "iCode":[B
    .end local v12    # "sDbl":[D
    .end local v13    # "stack":[Ljava/lang/Object;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .local v4, "sDbl":[D
    .local v6, "iCode":[B
    :pswitch_21
    move-object v12, v4

    move v4, v5

    move-object v10, v6

    move/from16 v31, v13

    const/16 v21, 0x2

    move-object v6, v2

    move-object v13, v3

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v5    # "stackTop":I
    .local v4, "stackTop":I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v10    # "iCode":[B
    .restart local v12    # "sDbl":[D
    .restart local v13    # "stack":[Ljava/lang/Object;
    add-int/lit8 v5, v4, 0x1

    .end local v4    # "stackTop":I
    .restart local v5    # "stackTop":I
    aput-object v23, v13, v5

    .line 2161
    move-object v2, v6

    move-object v6, v10

    move-object v4, v12

    move-object v3, v13

    move-object/from16 v10, v23

    move/from16 v13, v31

    goto/16 :goto_5

    .line 2066
    .end local v10    # "iCode":[B
    .end local v12    # "sDbl":[D
    .end local v13    # "stack":[Ljava/lang/Object;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .local v4, "sDbl":[D
    .local v6, "iCode":[B
    :pswitch_22
    move-object v12, v4

    move v4, v5

    move-object v10, v6

    move/from16 v31, v13

    const/16 v21, 0x2

    move-object v6, v2

    move-object v13, v3

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v5    # "stackTop":I
    .local v4, "stackTop":I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v10    # "iCode":[B
    .restart local v12    # "sDbl":[D
    .restart local v13    # "stack":[Ljava/lang/Object;
    add-int/lit8 v5, v4, 0x1

    .end local v4    # "stackTop":I
    .restart local v5    # "stackTop":I
    aput-object v7, v13, v5

    .line 2067
    move-object v2, v6

    move-object v6, v10

    move-object v4, v12

    move-object v3, v13

    move-object/from16 v10, v23

    move/from16 v13, v31

    goto/16 :goto_5

    .line 2081
    .end local v10    # "iCode":[B
    .end local v12    # "sDbl":[D
    .end local v13    # "stack":[Ljava/lang/Object;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .local v4, "sDbl":[D
    .local v6, "iCode":[B
    :pswitch_23
    move-object v12, v4

    move v4, v5

    move-object v10, v6

    move/from16 v31, v13

    const/16 v21, 0x2

    move-object v6, v2

    move-object v13, v3

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v5    # "stackTop":I
    .local v4, "stackTop":I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v10    # "iCode":[B
    .restart local v12    # "sDbl":[D
    .restart local v13    # "stack":[Ljava/lang/Object;
    add-int/lit8 v5, v4, 0x1

    .line 2082
    .end local v4    # "stackTop":I
    .restart local v5    # "stackTop":I
    aput-object v11, v13, v5

    .line 2083
    iget-object v0, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget-object v0, v0, Lorg/mozilla/javascript/InterpreterData;->itsDoubleTable:[D

    aget-wide v2, v0, v8

    aput-wide v2, v12, v5

    .line 2084
    move-object v2, v6

    move-object v6, v10

    move-object v4, v12

    move-object v3, v13

    move-object/from16 v10, v23

    move/from16 v13, v31

    goto/16 :goto_5

    .line 2089
    .end local v10    # "iCode":[B
    .end local v12    # "sDbl":[D
    .end local v13    # "stack":[Ljava/lang/Object;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .local v4, "sDbl":[D
    .local v6, "iCode":[B
    :pswitch_24
    move-object v12, v4

    move v4, v5

    move-object v10, v6

    move/from16 v31, v13

    const/16 v21, 0x2

    move-object v6, v2

    move-object v13, v3

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v5    # "stackTop":I
    .local v4, "stackTop":I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v10    # "iCode":[B
    .restart local v12    # "sDbl":[D
    .restart local v13    # "stack":[Ljava/lang/Object;
    add-int/lit8 v5, v4, 0x1

    .end local v4    # "stackTop":I
    .restart local v5    # "stackTop":I
    iget-object v0, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    invoke-static {v1, v0, v7}, Lorg/mozilla/javascript/ScriptRuntime;->name(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    aput-object v0, v13, v5

    .line 2090
    move-object v2, v6

    move-object v6, v10

    move-object v4, v12

    move-object v3, v13

    move-object/from16 v10, v23

    move/from16 v13, v31

    goto/16 :goto_5

    .line 1796
    .end local v10    # "iCode":[B
    .end local v12    # "sDbl":[D
    .end local v13    # "stack":[Ljava/lang/Object;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .local v4, "sDbl":[D
    .local v6, "iCode":[B
    :pswitch_25
    move-object v12, v4

    move v4, v5

    move-object v10, v6

    move/from16 v31, v13

    const/16 v21, 0x2

    move-object v6, v2

    move-object v13, v3

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v5    # "stackTop":I
    .local v4, "stackTop":I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v10    # "iCode":[B
    .restart local v12    # "sDbl":[D
    .restart local v13    # "stack":[Ljava/lang/Object;
    invoke-static {v1, v6, v13, v12, v4}, Lorg/mozilla/javascript/Interpreter;->doSetElemSuper(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;[Ljava/lang/Object;[DI)I

    move-result v0

    move v5, v0

    .line 1797
    .end local v4    # "stackTop":I
    .restart local v5    # "stackTop":I
    move-object v2, v6

    move-object v6, v10

    move-object v4, v12

    move-object v3, v13

    move-object/from16 v10, v23

    move/from16 v13, v31

    goto/16 :goto_5

    .line 1791
    .end local v10    # "iCode":[B
    .end local v12    # "sDbl":[D
    .end local v13    # "stack":[Ljava/lang/Object;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .local v4, "sDbl":[D
    .local v6, "iCode":[B
    :pswitch_26
    move-object v12, v4

    move v4, v5

    move-object v10, v6

    move/from16 v31, v13

    const/16 v21, 0x2

    move-object v6, v2

    move-object v13, v3

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v5    # "stackTop":I
    .local v4, "stackTop":I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v10    # "iCode":[B
    .restart local v12    # "sDbl":[D
    .restart local v13    # "stack":[Ljava/lang/Object;
    invoke-static {v1, v6, v13, v12, v4}, Lorg/mozilla/javascript/Interpreter;->doSetElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;[Ljava/lang/Object;[DI)I

    move-result v0

    move v5, v0

    .line 1792
    .end local v4    # "stackTop":I
    .restart local v5    # "stackTop":I
    move-object v2, v6

    move-object v6, v10

    move-object v4, v12

    move-object v3, v13

    move-object/from16 v10, v23

    move/from16 v13, v31

    goto/16 :goto_5

    .line 1786
    .end local v10    # "iCode":[B
    .end local v12    # "sDbl":[D
    .end local v13    # "stack":[Ljava/lang/Object;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .local v4, "sDbl":[D
    .local v6, "iCode":[B
    :pswitch_27
    move-object v12, v4

    move v4, v5

    move-object v10, v6

    move/from16 v31, v13

    const/16 v21, 0x2

    move-object v6, v2

    move-object v13, v3

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v5    # "stackTop":I
    .local v4, "stackTop":I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v10    # "iCode":[B
    .restart local v12    # "sDbl":[D
    .restart local v13    # "stack":[Ljava/lang/Object;
    invoke-static {v1, v6, v13, v12, v4}, Lorg/mozilla/javascript/Interpreter;->doGetElemSuper(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;[Ljava/lang/Object;[DI)I

    move-result v0

    move v5, v0

    .line 1787
    .end local v4    # "stackTop":I
    .restart local v5    # "stackTop":I
    move-object v2, v6

    move-object v6, v10

    move-object v4, v12

    move-object v3, v13

    move-object/from16 v10, v23

    move/from16 v13, v31

    goto/16 :goto_5

    .line 1781
    .end local v10    # "iCode":[B
    .end local v12    # "sDbl":[D
    .end local v13    # "stack":[Ljava/lang/Object;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .local v4, "sDbl":[D
    .local v6, "iCode":[B
    :pswitch_28
    move-object v12, v4

    move v4, v5

    move-object v10, v6

    move/from16 v31, v13

    const/16 v21, 0x2

    move-object v6, v2

    move-object v13, v3

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v5    # "stackTop":I
    .local v4, "stackTop":I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v10    # "iCode":[B
    .restart local v12    # "sDbl":[D
    .restart local v13    # "stack":[Ljava/lang/Object;
    invoke-static {v1, v6, v13, v12, v4}, Lorg/mozilla/javascript/Interpreter;->doGetElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;[Ljava/lang/Object;[DI)I

    move-result v0
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_8

    move v5, v0

    .line 1782
    .end local v4    # "stackTop":I
    .restart local v5    # "stackTop":I
    move-object v2, v6

    move-object v6, v10

    move-object v4, v12

    move-object v3, v13

    move-object/from16 v10, v23

    move/from16 v13, v31

    goto/16 :goto_5

    .line 2635
    .end local v5    # "stackTop":I
    .end local v9    # "op":I
    .end local v10    # "iCode":[B
    .end local v12    # "sDbl":[D
    .end local v13    # "stack":[Ljava/lang/Object;
    .end local v24    # "vars":[Ljava/lang/Object;
    .end local v25    # "varDbls":[D
    .end local v26    # "varAttributes":[I
    .end local v28    # "strings":[Ljava/lang/String;
    .end local v29    # "bigInts":[Ljava/math/BigInteger;
    :catchall_8
    move-exception v0

    move-object v3, v7

    move v5, v8

    move/from16 v33, v14

    move-object v9, v15

    move/from16 v2, v20

    move/from16 v15, v21

    move-object/from16 v4, v30

    const/16 v32, 0x0

    move-object v7, v6

    goto/16 :goto_23

    .line 1748
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .local v4, "sDbl":[D
    .restart local v5    # "stackTop":I
    .local v6, "iCode":[B
    .restart local v9    # "op":I
    .restart local v24    # "vars":[Ljava/lang/Object;
    .restart local v25    # "varDbls":[D
    .restart local v26    # "varAttributes":[I
    .restart local v28    # "strings":[Ljava/lang/String;
    .restart local v29    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_29
    move-object v12, v4

    move v4, v5

    move-object v10, v6

    move/from16 v31, v13

    const/16 v21, 0x2

    move-object v6, v2

    move-object v13, v3

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v5    # "stackTop":I
    .local v4, "stackTop":I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v10    # "iCode":[B
    .restart local v12    # "sDbl":[D
    .restart local v13    # "stack":[Ljava/lang/Object;
    :try_start_10
    aget-object v0, v13, v4
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_9

    .line 1749
    .local v0, "rhs":Ljava/lang/Object;
    if-ne v0, v11, :cond_18

    .line 1750
    :try_start_11
    aget-wide v2, v12, v4

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v2
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_8

    move-object v0, v2

    goto :goto_b

    .line 1749
    :cond_18
    move-object v2, v0

    .line 1751
    .end local v0    # "rhs":Ljava/lang/Object;
    .local v2, "rhs":Ljava/lang/Object;
    :goto_b
    add-int/lit8 v22, v4, -0x1

    .line 1752
    .end local v4    # "stackTop":I
    .restart local v22    # "stackTop":I
    :try_start_12
    aget-object v0, v13, v22
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_9

    .line 1753
    .local v0, "superObject":Ljava/lang/Object;
    if-ne v0, v11, :cond_19

    :try_start_13
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_8

    .line 1754
    :cond_19
    :try_start_14
    iget-object v4, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    iget-object v5, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->thisObj:Lorg/mozilla/javascript/Scriptable;
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_9

    .line 1755
    move-object v3, v1

    move-object v1, v7

    .end local v7    # "stringReg":Ljava/lang/String;
    .local v1, "stringReg":Ljava/lang/String;
    :try_start_15
    invoke-static/range {v0 .. v5}, Lorg/mozilla/javascript/ScriptRuntime;->setSuperProp(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    aput-object v4, v13, v22

    .line 1762
    move-object v7, v1

    move-object v1, v3

    move-object v2, v6

    move-object v6, v10

    move-object v4, v12

    move-object v3, v13

    move/from16 v5, v22

    move-object/from16 v10, v23

    move/from16 v13, v31

    goto/16 :goto_5

    .line 2635
    .end local v0    # "superObject":Ljava/lang/Object;
    .end local v1    # "stringReg":Ljava/lang/String;
    .end local v2    # "rhs":Ljava/lang/Object;
    .end local v9    # "op":I
    .end local v10    # "iCode":[B
    .end local v12    # "sDbl":[D
    .end local v13    # "stack":[Ljava/lang/Object;
    .end local v22    # "stackTop":I
    .end local v24    # "vars":[Ljava/lang/Object;
    .end local v25    # "varDbls":[D
    .end local v26    # "varAttributes":[I
    .end local v28    # "strings":[Ljava/lang/String;
    .end local v29    # "bigInts":[Ljava/math/BigInteger;
    .restart local v7    # "stringReg":Ljava/lang/String;
    :catchall_9
    move-exception v0

    move-object v3, v1

    move-object v1, v7

    move-object v2, v3

    move-object v3, v1

    move-object v1, v2

    move-object v7, v6

    move v5, v8

    move/from16 v33, v14

    move-object v9, v15

    move/from16 v2, v20

    move/from16 v15, v21

    move-object/from16 v4, v30

    const/16 v32, 0x0

    .end local v7    # "stringReg":Ljava/lang/String;
    .restart local v1    # "stringReg":Ljava/lang/String;
    goto/16 :goto_23

    .line 1734
    .end local v1    # "stringReg":Ljava/lang/String;
    .local v2, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .local v4, "sDbl":[D
    .restart local v5    # "stackTop":I
    .local v6, "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .restart local v9    # "op":I
    .restart local v24    # "vars":[Ljava/lang/Object;
    .restart local v25    # "varDbls":[D
    .restart local v26    # "varAttributes":[I
    .restart local v28    # "strings":[Ljava/lang/String;
    .restart local v29    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_2a
    move-object v12, v4

    move v4, v5

    move-object v10, v6

    move/from16 v31, v13

    const/16 v21, 0x2

    move-object v6, v2

    move-object v13, v3

    move-object v3, v1

    move-object v1, v7

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v5    # "stackTop":I
    .end local v7    # "stringReg":Ljava/lang/String;
    .restart local v1    # "stringReg":Ljava/lang/String;
    .local v4, "stackTop":I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v10    # "iCode":[B
    .restart local v12    # "sDbl":[D
    .restart local v13    # "stack":[Ljava/lang/Object;
    aget-object v0, v13, v4

    .line 1735
    .local v0, "rhs":Ljava/lang/Object;
    if-ne v0, v11, :cond_1a

    .line 1736
    aget-wide v33, v12, v4

    invoke-static/range {v33 .. v34}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v2

    move-object v0, v2

    .line 1737
    :cond_1a
    add-int/lit8 v5, v4, -0x1

    .line 1738
    .end local v4    # "stackTop":I
    .restart local v5    # "stackTop":I
    aget-object v2, v13, v5

    .line 1739
    .local v2, "lhs":Ljava/lang/Object;
    if-ne v2, v11, :cond_1b

    .line 1740
    aget-wide v33, v12, v5

    invoke-static/range {v33 .. v34}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v4

    move-object v2, v4

    .line 1741
    :cond_1b
    iget-object v4, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    .line 1742
    invoke-static {v2, v1, v0, v3, v4}, Lorg/mozilla/javascript/ScriptRuntime;->setObjectProp(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v4

    aput-object v4, v13, v5

    .line 1744
    move-object v7, v1

    move-object v1, v3

    move-object v2, v6

    move-object v6, v10

    move-object v4, v12

    move-object v3, v13

    move-object/from16 v10, v23

    move/from16 v13, v31

    goto/16 :goto_5

    .line 1720
    .end local v0    # "rhs":Ljava/lang/Object;
    .end local v1    # "stringReg":Ljava/lang/String;
    .end local v10    # "iCode":[B
    .end local v12    # "sDbl":[D
    .end local v13    # "stack":[Ljava/lang/Object;
    .local v2, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .local v4, "sDbl":[D
    .local v6, "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    :pswitch_2b
    move-object v12, v4

    move v4, v5

    move-object v10, v6

    move/from16 v31, v13

    const/16 v21, 0x2

    move-object v6, v2

    move-object v13, v3

    move-object v3, v1

    move-object v1, v7

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v5    # "stackTop":I
    .end local v7    # "stringReg":Ljava/lang/String;
    .restart local v1    # "stringReg":Ljava/lang/String;
    .local v4, "stackTop":I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v10    # "iCode":[B
    .restart local v12    # "sDbl":[D
    .restart local v13    # "stack":[Ljava/lang/Object;
    aget-object v0, v13, v4

    .line 1721
    .local v0, "superObject":Ljava/lang/Object;
    if-ne v0, v11, :cond_1c

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_b

    .line 1722
    :cond_1c
    :try_start_16
    iget-object v3, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    move v5, v4

    .end local v4    # "stackTop":I
    .restart local v5    # "stackTop":I
    iget-object v4, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->thisObj:Lorg/mozilla/javascript/Scriptable;
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_a

    const/16 v2, 0x24

    if-ne v9, v2, :cond_1d

    move/from16 v22, v5

    move/from16 v5, v31

    goto :goto_c

    :cond_1d
    move/from16 v22, v5

    const/4 v5, 0x0

    .line 1723
    .end local v5    # "stackTop":I
    .restart local v22    # "stackTop":I
    :goto_c
    move-object/from16 v2, p0

    move/from16 v7, v22

    .end local v22    # "stackTop":I
    .local v7, "stackTop":I
    :try_start_17
    invoke-static/range {v0 .. v5}, Lorg/mozilla/javascript/ScriptRuntime;->getSuperProp(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Z)Ljava/lang/Object;

    move-result-object v3

    aput-object v3, v13, v7

    .line 1730
    move v5, v7

    move-object/from16 v22, v12

    move/from16 v33, v14

    move-object v9, v15

    move/from16 v35, v20

    move/from16 v15, v21

    move-object v14, v1

    move-object v1, v2

    move-object v2, v6

    move-object v12, v10

    move-object/from16 v21, v13

    goto/16 :goto_1e

    .line 2635
    .end local v0    # "superObject":Ljava/lang/Object;
    .end local v7    # "stackTop":I
    .end local v9    # "op":I
    .end local v10    # "iCode":[B
    .end local v12    # "sDbl":[D
    .end local v13    # "stack":[Ljava/lang/Object;
    .end local v24    # "vars":[Ljava/lang/Object;
    .end local v25    # "varDbls":[D
    .end local v26    # "varAttributes":[I
    .end local v28    # "strings":[Ljava/lang/String;
    .end local v29    # "bigInts":[Ljava/math/BigInteger;
    :catchall_a
    move-exception v0

    move-object/from16 v2, p0

    move-object v3, v1

    move-object v1, v2

    move-object v7, v6

    move v5, v8

    move/from16 v33, v14

    move-object v9, v15

    move/from16 v2, v20

    move/from16 v15, v21

    move-object/from16 v4, v30

    const/16 v32, 0x0

    goto/16 :goto_23

    :catchall_b
    move-exception v0

    move-object v2, v3

    move-object v3, v1

    move-object v1, v2

    move-object v7, v6

    move v5, v8

    move/from16 v33, v14

    move-object v9, v15

    move/from16 v2, v20

    move/from16 v15, v21

    move-object/from16 v4, v30

    const/16 v32, 0x0

    goto/16 :goto_23

    .line 1699
    .end local v1    # "stringReg":Ljava/lang/String;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .local v4, "sDbl":[D
    .restart local v5    # "stackTop":I
    .local v6, "iCode":[B
    .local v7, "stringReg":Ljava/lang/String;
    .restart local v9    # "op":I
    .restart local v24    # "vars":[Ljava/lang/Object;
    .restart local v25    # "varDbls":[D
    .restart local v26    # "varAttributes":[I
    .restart local v28    # "strings":[Ljava/lang/String;
    .restart local v29    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_2c
    move-object v12, v4

    move-object v10, v6

    move/from16 v31, v13

    const/16 v21, 0x2

    move-object v6, v2

    move-object v13, v3

    move-object v2, v1

    move-object v1, v7

    move v7, v5

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v5    # "stackTop":I
    .restart local v1    # "stringReg":Ljava/lang/String;
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v7, "stackTop":I
    .restart local v10    # "iCode":[B
    .restart local v12    # "sDbl":[D
    .restart local v13    # "stack":[Ljava/lang/Object;
    aget-object v0, v13, v7

    .line 1700
    .local v0, "lhs":Ljava/lang/Object;
    if-ne v0, v11, :cond_1e

    .line 1701
    aget-wide v3, v12, v7

    invoke-static {v3, v4}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v3

    move-object v0, v3

    .line 1702
    :cond_1e
    iget-object v3, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    .line 1703
    invoke-static {v0, v1, v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->getObjectPropNoWarn(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v3

    aput-object v3, v13, v7

    .line 1705
    move v5, v7

    move-object/from16 v22, v12

    move/from16 v33, v14

    move-object v9, v15

    move/from16 v35, v20

    move/from16 v15, v21

    move-object v14, v1

    move-object v1, v2

    move-object v2, v6

    move-object v12, v10

    move-object/from16 v21, v13

    goto/16 :goto_1e

    .line 1709
    .end local v0    # "lhs":Ljava/lang/Object;
    .end local v1    # "stringReg":Ljava/lang/String;
    .end local v10    # "iCode":[B
    .end local v12    # "sDbl":[D
    .end local v13    # "stack":[Ljava/lang/Object;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .restart local v5    # "stackTop":I
    .local v6, "iCode":[B
    .local v7, "stringReg":Ljava/lang/String;
    :pswitch_2d
    move-object v12, v4

    move-object v10, v6

    move/from16 v31, v13

    const/16 v21, 0x2

    move-object v6, v2

    move-object v13, v3

    move-object v2, v1

    move-object v1, v7

    move v7, v5

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v5    # "stackTop":I
    .restart local v1    # "stringReg":Ljava/lang/String;
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v7, "stackTop":I
    .restart local v10    # "iCode":[B
    .restart local v12    # "sDbl":[D
    .restart local v13    # "stack":[Ljava/lang/Object;
    aget-object v0, v13, v7

    .line 1710
    .restart local v0    # "lhs":Ljava/lang/Object;
    if-ne v0, v11, :cond_1f

    .line 1711
    aget-wide v3, v12, v7

    invoke-static {v3, v4}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v3

    move-object v0, v3

    .line 1712
    :cond_1f
    iget-object v3, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    .line 1713
    invoke-static {v0, v1, v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->getObjectProp(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v3

    aput-object v3, v13, v7

    .line 1715
    move v5, v7

    move-object/from16 v22, v12

    move/from16 v33, v14

    move-object v9, v15

    move/from16 v35, v20

    move/from16 v15, v21

    move-object v14, v1

    move-object v1, v2

    move-object v2, v6

    move-object v12, v10

    move-object/from16 v21, v13

    goto/16 :goto_1e

    .line 2055
    .end local v0    # "lhs":Ljava/lang/Object;
    .end local v1    # "stringReg":Ljava/lang/String;
    .end local v10    # "iCode":[B
    .end local v12    # "sDbl":[D
    .end local v13    # "stack":[Ljava/lang/Object;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .restart local v5    # "stackTop":I
    .local v6, "iCode":[B
    .local v7, "stringReg":Ljava/lang/String;
    :pswitch_2e
    move-object v12, v4

    move-object v10, v6

    move/from16 v31, v13

    const/16 v21, 0x2

    move-object v6, v2

    move-object v13, v3

    move-object v2, v1

    move-object v1, v7

    move v7, v5

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v5    # "stackTop":I
    .restart local v1    # "stringReg":Ljava/lang/String;
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v7, "stackTop":I
    .restart local v10    # "iCode":[B
    .restart local v12    # "sDbl":[D
    .restart local v13    # "stack":[Ljava/lang/Object;
    aget-object v0, v13, v7

    .line 2056
    .restart local v0    # "lhs":Ljava/lang/Object;
    if-ne v0, v11, :cond_20

    .line 2057
    aget-wide v3, v12, v7

    invoke-static {v3, v4}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v3

    move-object v0, v3

    .line 2058
    :cond_20
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->typeof(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v13, v7

    .line 2059
    move v5, v7

    move-object/from16 v22, v12

    move/from16 v33, v14

    move-object v9, v15

    move/from16 v35, v20

    move/from16 v15, v21

    move-object v14, v1

    move-object v1, v2

    move-object v2, v6

    move-object v12, v10

    move-object/from16 v21, v13

    goto/16 :goto_1e

    .line 2635
    .end local v0    # "lhs":Ljava/lang/Object;
    .end local v7    # "stackTop":I
    .end local v9    # "op":I
    .end local v10    # "iCode":[B
    .end local v12    # "sDbl":[D
    .end local v13    # "stack":[Ljava/lang/Object;
    .end local v24    # "vars":[Ljava/lang/Object;
    .end local v25    # "varDbls":[D
    .end local v26    # "varAttributes":[I
    .end local v28    # "strings":[Ljava/lang/String;
    .end local v29    # "bigInts":[Ljava/math/BigInteger;
    :catchall_c
    move-exception v0

    move-object v3, v1

    move-object v1, v2

    move-object v7, v6

    move v5, v8

    move/from16 v33, v14

    move-object v9, v15

    move/from16 v2, v20

    move/from16 v15, v21

    move-object/from16 v4, v30

    const/16 v32, 0x0

    goto/16 :goto_23

    .line 1998
    .end local v1    # "stringReg":Ljava/lang/String;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .restart local v5    # "stackTop":I
    .local v6, "iCode":[B
    .local v7, "stringReg":Ljava/lang/String;
    .restart local v9    # "op":I
    .restart local v24    # "vars":[Ljava/lang/Object;
    .restart local v25    # "varDbls":[D
    .restart local v26    # "varAttributes":[I
    .restart local v28    # "strings":[Ljava/lang/String;
    .restart local v29    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_2f
    move-object v12, v4

    move-object v10, v6

    move/from16 v31, v13

    const/16 v21, 0x2

    move-object v6, v2

    move-object v13, v3

    move-object v2, v1

    move-object v1, v7

    move v7, v5

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v5    # "stackTop":I
    .restart local v1    # "stringReg":Ljava/lang/String;
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v7, "stackTop":I
    .restart local v10    # "iCode":[B
    .restart local v12    # "sDbl":[D
    .restart local v13    # "stack":[Ljava/lang/Object;
    if-eqz v14, :cond_21

    .line 1999
    iget v0, v2, Lorg/mozilla/javascript/Context;->instructionCount:I

    add-int/lit8 v0, v0, 0x64

    iput v0, v2, Lorg/mozilla/javascript/Context;->instructionCount:I
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_c

    .line 2003
    :cond_21
    sub-int v0, v7, v8

    .line 2005
    .end local v7    # "stackTop":I
    .local v0, "stackTop":I
    :try_start_18
    aget-object v3, v13, v0

    .line 2006
    .local v3, "lhs":Ljava/lang/Object;
    instance-of v4, v3, Lorg/mozilla/javascript/InterpretedFunction;

    if-eqz v4, :cond_23

    .line 2007
    move-object v4, v3

    check-cast v4, Lorg/mozilla/javascript/InterpretedFunction;

    .line 2008
    .local v4, "f":Lorg/mozilla/javascript/InterpretedFunction;
    iget-object v5, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->fnOrScript:Lorg/mozilla/javascript/InterpretedFunction;

    iget-object v5, v5, Lorg/mozilla/javascript/InterpretedFunction;->securityDomain:Ljava/lang/Object;

    iget-object v7, v4, Lorg/mozilla/javascript/InterpretedFunction;->securityDomain:Ljava/lang/Object;

    if-ne v5, v7, :cond_22

    .line 2009
    iget-object v5, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    .line 2010
    invoke-virtual {v4, v2, v5}, Lorg/mozilla/javascript/InterpretedFunction;->createObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v5
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_f

    .line 2011
    .local v5, "newInstance":Lorg/mozilla/javascript/Scriptable;
    :try_start_19
    iget-object v2, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_e

    add-int/lit8 v7, v0, 0x1

    .line 2012
    move/from16 v22, v9

    move-object v9, v4

    .end local v4    # "f":Lorg/mozilla/javascript/InterpretedFunction;
    .local v9, "f":Lorg/mozilla/javascript/InterpretedFunction;
    .local v22, "op":I
    move-object v4, v5

    move-object/from16 p1, v10

    move/from16 v33, v14

    move-object/from16 p2, v15

    const/16 v15, 0xd

    move-object v14, v1

    move-object v10, v6

    move-object v6, v12

    move-object/from16 v1, p0

    move-object v12, v3

    move-object v3, v5

    move-object v5, v13

    move/from16 v13, v22

    .end local v1    # "stringReg":Ljava/lang/String;
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v22    # "op":I
    .local v3, "newInstance":Lorg/mozilla/javascript/Scriptable;
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "sDbl":[D
    .local v10, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v12, "lhs":Ljava/lang/Object;
    .local v13, "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v33    # "instructionCounting":Z
    .local p1, "iCode":[B
    .local p2, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :try_start_1a
    invoke-static/range {v1 .. v10}, Lorg/mozilla/javascript/Interpreter;->initFrame(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;[DIILorg/mozilla/javascript/InterpretedFunction;Lorg/mozilla/javascript/Interpreter$CallFrame;)Lorg/mozilla/javascript/Interpreter$CallFrame;

    move-result-object v2
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_d

    move-object v4, v5

    move-object v5, v3

    move-object v3, v4

    move-object v4, v6

    move-object v6, v10

    .line 2024
    .end local v10    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v2, "calleeFrame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v3, "stack":[Ljava/lang/Object;
    .local v4, "sDbl":[D
    .local v5, "newInstance":Lorg/mozilla/javascript/Scriptable;
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    :try_start_1b
    aput-object v5, v3, v0

    .line 2025
    iput v0, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->savedStackTop:I

    .line 2026
    iput v13, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->savedCallOp:I

    .line 2027
    move-object v7, v2

    .line 2028
    .end local v6    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    move-object/from16 v15, p2

    move v5, v8

    move-object v3, v14

    move-object/from16 v2, v19

    move-object/from16 v4, v30

    move/from16 v13, v31

    move/from16 v14, v33

    goto/16 :goto_3

    .line 2635
    .end local v0    # "stackTop":I
    .end local v2    # "calleeFrame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v5    # "newInstance":Lorg/mozilla/javascript/Scriptable;
    .end local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v9    # "f":Lorg/mozilla/javascript/InterpretedFunction;
    .end local v12    # "lhs":Ljava/lang/Object;
    .end local v13    # "op":I
    .end local v24    # "vars":[Ljava/lang/Object;
    .end local v25    # "varDbls":[D
    .end local v26    # "varAttributes":[I
    .end local v28    # "strings":[Ljava/lang/String;
    .end local v29    # "bigInts":[Ljava/math/BigInteger;
    .end local p1    # "iCode":[B
    .restart local v10    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    :catchall_d
    move-exception v0

    move-object v6, v10

    move-object/from16 v9, p2

    move-object v7, v6

    move v5, v8

    move-object v3, v14

    move-object/from16 v4, v30

    const/16 v2, 0x64

    const/4 v15, 0x2

    const/16 v32, 0x0

    .end local v10    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v6    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    goto/16 :goto_23

    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v1    # "stringReg":Ljava/lang/String;
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :catchall_e
    move-exception v0

    move/from16 v33, v14

    move-object/from16 p2, v15

    const/16 v15, 0xd

    move-object v14, v1

    move-object/from16 v1, p0

    goto/16 :goto_10

    .line 2008
    .restart local v0    # "stackTop":I
    .local v3, "lhs":Ljava/lang/Object;
    .local v4, "f":Lorg/mozilla/javascript/InterpretedFunction;
    .local v9, "op":I
    .local v10, "iCode":[B
    .local v12, "sDbl":[D
    .local v13, "stack":[Ljava/lang/Object;
    .restart local v24    # "vars":[Ljava/lang/Object;
    .restart local v25    # "varDbls":[D
    .restart local v26    # "varAttributes":[I
    .restart local v28    # "strings":[Ljava/lang/String;
    .restart local v29    # "bigInts":[Ljava/math/BigInteger;
    :cond_22
    move-object/from16 p1, v12

    move-object v12, v3

    move-object v3, v13

    move v13, v9

    move-object v9, v4

    move-object/from16 v4, p1

    move-object/from16 p1, v10

    move/from16 v33, v14

    move-object/from16 p2, v15

    const/16 v15, 0xd

    move-object v14, v1

    move-object v1, v2

    .end local v1    # "stringReg":Ljava/lang/String;
    .end local v10    # "iCode":[B
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v3, "stack":[Ljava/lang/Object;
    .local v4, "sDbl":[D
    .local v9, "f":Lorg/mozilla/javascript/InterpretedFunction;
    .local v12, "lhs":Ljava/lang/Object;
    .local v13, "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v33    # "instructionCounting":Z
    .restart local p1    # "iCode":[B
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    goto :goto_d

    .line 2006
    .end local v4    # "sDbl":[D
    .end local v33    # "instructionCounting":Z
    .end local p1    # "iCode":[B
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v1    # "stringReg":Ljava/lang/String;
    .local v3, "lhs":Ljava/lang/Object;
    .local v9, "op":I
    .restart local v10    # "iCode":[B
    .local v12, "sDbl":[D
    .local v13, "stack":[Ljava/lang/Object;
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :cond_23
    move-object/from16 p1, v10

    move-object v4, v12

    move/from16 v33, v14

    move-object/from16 p2, v15

    const/16 v15, 0xd

    move-object v14, v1

    move-object v1, v2

    move-object v12, v3

    move-object v3, v13

    move v13, v9

    .line 2031
    .end local v1    # "stringReg":Ljava/lang/String;
    .end local v9    # "op":I
    .end local v10    # "iCode":[B
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v3, "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .local v12, "lhs":Ljava/lang/Object;
    .local v13, "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v33    # "instructionCounting":Z
    .restart local p1    # "iCode":[B
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :goto_d
    instance-of v2, v12, Lorg/mozilla/javascript/Constructable;

    if-nez v2, :cond_25

    .line 2032
    if-ne v12, v11, :cond_24

    .line 2033
    aget-wide v9, v4, v0

    invoke-static {v9, v10}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v2

    .end local v12    # "lhs":Ljava/lang/Object;
    .local v2, "lhs":Ljava/lang/Object;
    goto :goto_e

    .line 2032
    .end local v2    # "lhs":Ljava/lang/Object;
    .restart local v12    # "lhs":Ljava/lang/Object;
    :cond_24
    move-object v2, v12

    .line 2034
    .end local v12    # "lhs":Ljava/lang/Object;
    .restart local v2    # "lhs":Ljava/lang/Object;
    :goto_e
    invoke-static {v2}, Lorg/mozilla/javascript/ScriptRuntime;->notFunctionError(Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v5

    .end local v6    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v8    # "indexReg":I
    .end local v11    # "DBL_MRK":Ljava/lang/Object;
    .end local v14    # "stringReg":Ljava/lang/String;
    .end local v16    # "interpreterResult":Ljava/lang/Object;
    .end local v17    # "interpreterResultDbl":D
    .end local v19    # "throwable":Ljava/lang/Object;
    .end local v30    # "bigIntReg":Ljava/math/BigInteger;
    .end local v33    # "instructionCounting":Z
    .end local p0    # "cx":Lorg/mozilla/javascript/Context;
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    throw v5

    .line 2036
    .end local v2    # "lhs":Ljava/lang/Object;
    .restart local v6    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v8    # "indexReg":I
    .restart local v11    # "DBL_MRK":Ljava/lang/Object;
    .restart local v12    # "lhs":Ljava/lang/Object;
    .restart local v14    # "stringReg":Ljava/lang/String;
    .restart local v16    # "interpreterResult":Ljava/lang/Object;
    .restart local v17    # "interpreterResultDbl":D
    .restart local v19    # "throwable":Ljava/lang/Object;
    .restart local v30    # "bigIntReg":Ljava/math/BigInteger;
    .restart local v33    # "instructionCounting":Z
    .restart local p0    # "cx":Lorg/mozilla/javascript/Context;
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :cond_25
    move-object v2, v12

    check-cast v2, Lorg/mozilla/javascript/Constructable;

    .line 2038
    .local v2, "ctor":Lorg/mozilla/javascript/Constructable;
    instance-of v5, v2, Lorg/mozilla/javascript/IdFunctionObject;

    if-eqz v5, :cond_26

    .line 2039
    move-object v5, v2

    check-cast v5, Lorg/mozilla/javascript/IdFunctionObject;

    .line 2040
    .local v5, "ifun":Lorg/mozilla/javascript/IdFunctionObject;
    invoke-static {v5}, Lorg/mozilla/javascript/NativeContinuation;->isContinuationConstructor(Lorg/mozilla/javascript/IdFunctionObject;)Z

    move-result v7

    if-eqz v7, :cond_26

    .line 2041
    iget-object v7, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->stack:[Ljava/lang/Object;

    iget-object v9, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->parentFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    .line 2042
    const/4 v10, 0x0

    invoke-static {v1, v9, v10}, Lorg/mozilla/javascript/Interpreter;->captureContinuation(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;Z)Lorg/mozilla/javascript/NativeContinuation;

    move-result-object v9

    aput-object v9, v7, v0

    .line 2044
    goto :goto_f

    .line 2048
    .end local v5    # "ifun":Lorg/mozilla/javascript/IdFunctionObject;
    :cond_26
    add-int/lit8 v5, v0, 0x1

    .line 2049
    invoke-static {v3, v4, v5, v8}, Lorg/mozilla/javascript/Interpreter;->getArgsArray([Ljava/lang/Object;[DII)[Ljava/lang/Object;

    move-result-object v5

    .line 2050
    .local v5, "outArgs":[Ljava/lang/Object;
    iget-object v7, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    invoke-interface {v2, v1, v7, v5}, Lorg/mozilla/javascript/Constructable;->construct(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v7

    aput-object v7, v3, v0

    .line 2051
    nop

    .line 1341
    .end local v2    # "ctor":Lorg/mozilla/javascript/Constructable;
    .end local v5    # "outArgs":[Ljava/lang/Object;
    .end local v12    # "lhs":Ljava/lang/Object;
    .end local v13    # "op":I
    :goto_f
    move-object/from16 v15, p2

    move v5, v0

    move-object v2, v6

    move-object v7, v14

    move/from16 v13, v31

    move/from16 v14, v33

    const/4 v10, 0x0

    move-object/from16 v6, p1

    goto/16 :goto_5

    .line 2635
    .end local v0    # "stackTop":I
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v24    # "vars":[Ljava/lang/Object;
    .end local v25    # "varDbls":[D
    .end local v26    # "varAttributes":[I
    .end local v28    # "strings":[Ljava/lang/String;
    .end local v29    # "bigInts":[Ljava/math/BigInteger;
    .end local v33    # "instructionCounting":Z
    .end local p1    # "iCode":[B
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v1    # "stringReg":Ljava/lang/String;
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :catchall_f
    move-exception v0

    move/from16 v33, v14

    move-object/from16 p2, v15

    const/16 v15, 0xd

    move-object v14, v1

    move-object v1, v2

    :goto_10
    move-object/from16 v9, p2

    move-object v7, v6

    move v5, v8

    move-object v3, v14

    move-object/from16 v4, v30

    const/16 v2, 0x64

    const/4 v15, 0x2

    const/16 v32, 0x0

    .end local v1    # "stringReg":Ljava/lang/String;
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    goto/16 :goto_23

    .line 1629
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v2, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .local v5, "stackTop":I
    .local v6, "iCode":[B
    .local v7, "stringReg":Ljava/lang/String;
    .restart local v9    # "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v24    # "vars":[Ljava/lang/Object;
    .restart local v25    # "varDbls":[D
    .restart local v26    # "varAttributes":[I
    .restart local v28    # "strings":[Ljava/lang/String;
    .restart local v29    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_30
    move-object/from16 p1, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    const/16 v15, 0xd

    move-object v6, v2

    move-object v14, v7

    move v13, v9

    move v7, v5

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v5    # "stackTop":I
    .end local v9    # "op":I
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v7, "stackTop":I
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v33    # "instructionCounting":Z
    .restart local p1    # "iCode":[B
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    invoke-static {v6, v7}, Lorg/mozilla/javascript/Interpreter;->stack_numeric(Lorg/mozilla/javascript/Interpreter$CallFrame;I)Ljava/lang/Number;

    move-result-object v0

    .line 1630
    .local v0, "rNum":Ljava/lang/Number;
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->negate(Ljava/lang/Number;)Ljava/lang/Number;

    move-result-object v2

    .line 1631
    .local v2, "rNegNum":Ljava/lang/Number;
    instance-of v5, v2, Ljava/math/BigInteger;

    if-eqz v5, :cond_27

    .line 1632
    aput-object v2, v3, v7

    move-object/from16 v12, p1

    move-object/from16 v9, p2

    move-object/from16 v21, v3

    move-object/from16 v22, v4

    move-object v2, v6

    move v5, v7

    const/4 v15, 0x2

    const/16 v35, 0x64

    goto/16 :goto_1e

    .line 1634
    :cond_27
    aput-object v11, v3, v7

    .line 1635
    invoke-virtual {v2}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v9

    aput-wide v9, v4, v7

    .line 1637
    move-object/from16 v12, p1

    move-object/from16 v9, p2

    move-object/from16 v21, v3

    move-object/from16 v22, v4

    move-object v2, v6

    move v5, v7

    const/4 v15, 0x2

    const/16 v35, 0x64

    goto/16 :goto_1e

    .line 1622
    .end local v0    # "rNum":Ljava/lang/Number;
    .end local v13    # "op":I
    .end local v33    # "instructionCounting":Z
    .end local p1    # "iCode":[B
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v2, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v5    # "stackTop":I
    .local v6, "iCode":[B
    .local v7, "stringReg":Ljava/lang/String;
    .restart local v9    # "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :pswitch_31
    move-object/from16 p1, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    const/16 v15, 0xd

    move-object v6, v2

    move-object v14, v7

    move v13, v9

    move v7, v5

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v5    # "stackTop":I
    .end local v9    # "op":I
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v7, "stackTop":I
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v33    # "instructionCounting":Z
    .restart local p1    # "iCode":[B
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    invoke-static {v6, v7}, Lorg/mozilla/javascript/Interpreter;->stack_double(Lorg/mozilla/javascript/Interpreter$CallFrame;I)D

    move-result-wide v9

    .line 1623
    .local v9, "rDbl":D
    aput-object v11, v3, v7

    .line 1624
    aput-wide v9, v4, v7

    .line 1625
    move-object/from16 v12, p1

    move-object/from16 v9, p2

    move-object/from16 v21, v3

    move-object/from16 v22, v4

    move-object v2, v6

    move v5, v7

    const/4 v15, 0x2

    const/16 v35, 0x64

    goto/16 :goto_1e

    .line 1600
    .end local v13    # "op":I
    .end local v33    # "instructionCounting":Z
    .end local p1    # "iCode":[B
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v5    # "stackTop":I
    .local v6, "iCode":[B
    .local v7, "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :pswitch_32
    move-object/from16 p1, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    const/16 v15, 0xd

    move-object v6, v2

    move-object v14, v7

    move v13, v9

    move v7, v5

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v5    # "stackTop":I
    .end local v9    # "op":I
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v7, "stackTop":I
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v33    # "instructionCounting":Z
    .restart local p1    # "iCode":[B
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    invoke-static {v6, v3, v4, v7}, Lorg/mozilla/javascript/Interpreter;->doBitNOT(Lorg/mozilla/javascript/Interpreter$CallFrame;[Ljava/lang/Object;[DI)I

    move-result v0

    move v5, v0

    .line 1601
    .end local v7    # "stackTop":I
    .restart local v5    # "stackTop":I
    move-object/from16 v15, p2

    move-object v2, v6

    move-object v7, v14

    move/from16 v13, v31

    move/from16 v14, v33

    const/4 v10, 0x0

    move-object/from16 v6, p1

    goto/16 :goto_5

    .line 1653
    .end local v13    # "op":I
    .end local v33    # "instructionCounting":Z
    .end local p1    # "iCode":[B
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v6, "iCode":[B
    .local v7, "stringReg":Ljava/lang/String;
    .restart local v9    # "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :pswitch_33
    move-object/from16 p1, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    const/16 v15, 0xd

    move-object v6, v2

    move-object v14, v7

    move v13, v9

    move v7, v5

    .line 1654
    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v5    # "stackTop":I
    .end local v9    # "op":I
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v7, "stackTop":I
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v33    # "instructionCounting":Z
    .restart local p1    # "iCode":[B
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    invoke-static {v6, v7}, Lorg/mozilla/javascript/Interpreter;->stack_boolean(Lorg/mozilla/javascript/Interpreter$CallFrame;I)Z

    move-result v0

    if-nez v0, :cond_28

    move/from16 v0, v31

    goto :goto_11

    :cond_28
    const/4 v0, 0x0

    :goto_11
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->wrapBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    aput-object v0, v3, v7

    .line 1655
    move-object/from16 v12, p1

    move-object/from16 v9, p2

    move-object/from16 v21, v3

    move-object/from16 v22, v4

    move-object v2, v6

    move v5, v7

    const/4 v15, 0x2

    const/16 v35, 0x64

    goto/16 :goto_1e

    .line 1649
    .end local v13    # "op":I
    .end local v33    # "instructionCounting":Z
    .end local p1    # "iCode":[B
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v5    # "stackTop":I
    .local v6, "iCode":[B
    .local v7, "stringReg":Ljava/lang/String;
    .restart local v9    # "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :pswitch_34
    move-object/from16 p1, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    const/16 v15, 0xd

    move-object v6, v2

    move-object v14, v7

    move v13, v9

    move v7, v5

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v5    # "stackTop":I
    .end local v9    # "op":I
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v7, "stackTop":I
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v33    # "instructionCounting":Z
    .restart local p1    # "iCode":[B
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    invoke-static {v6, v13, v3, v4, v7}, Lorg/mozilla/javascript/Interpreter;->doArithmetic(Lorg/mozilla/javascript/Interpreter$CallFrame;I[Ljava/lang/Object;[DI)I

    move-result v0

    move v5, v0

    .line 1650
    .end local v7    # "stackTop":I
    .restart local v5    # "stackTop":I
    move-object/from16 v15, p2

    move-object v2, v6

    move-object v7, v14

    move/from16 v13, v31

    move/from16 v14, v33

    const/4 v10, 0x0

    move-object/from16 v6, p1

    goto/16 :goto_5

    .line 1640
    .end local v13    # "op":I
    .end local v33    # "instructionCounting":Z
    .end local p1    # "iCode":[B
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v6, "iCode":[B
    .local v7, "stringReg":Ljava/lang/String;
    .restart local v9    # "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :pswitch_35
    move-object/from16 p1, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    const/16 v15, 0xd

    move-object v6, v2

    move-object v14, v7

    move v13, v9

    move v7, v5

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v5    # "stackTop":I
    .end local v9    # "op":I
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v7, "stackTop":I
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v33    # "instructionCounting":Z
    .restart local p1    # "iCode":[B
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    add-int/lit8 v5, v7, -0x1

    .line 1641
    .end local v7    # "stackTop":I
    .restart local v5    # "stackTop":I
    invoke-static {v3, v4, v5, v1}, Lorg/mozilla/javascript/Interpreter;->doAdd([Ljava/lang/Object;[DILorg/mozilla/javascript/Context;)V
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_10

    .line 1642
    move-object/from16 v15, p2

    move-object v2, v6

    move-object v7, v14

    move/from16 v13, v31

    move/from16 v14, v33

    const/4 v10, 0x0

    move-object/from16 v6, p1

    goto/16 :goto_5

    .line 2635
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v5    # "stackTop":I
    .end local v13    # "op":I
    .end local v24    # "vars":[Ljava/lang/Object;
    .end local v25    # "varDbls":[D
    .end local v26    # "varAttributes":[I
    .end local v28    # "strings":[Ljava/lang/String;
    .end local v29    # "bigInts":[Ljava/math/BigInteger;
    .end local p1    # "iCode":[B
    :catchall_10
    move-exception v0

    move-object/from16 v9, p2

    move-object v7, v6

    move v5, v8

    move-object v3, v14

    move-object/from16 v4, v30

    const/16 v2, 0x64

    const/4 v15, 0x2

    const/16 v32, 0x0

    goto/16 :goto_23

    .line 1614
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .restart local v5    # "stackTop":I
    .local v6, "iCode":[B
    .local v7, "stringReg":Ljava/lang/String;
    .restart local v9    # "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v24    # "vars":[Ljava/lang/Object;
    .restart local v25    # "varDbls":[D
    .restart local v26    # "varAttributes":[I
    .restart local v28    # "strings":[Ljava/lang/String;
    .restart local v29    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_36
    move-object/from16 p1, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    const/16 v15, 0xd

    move-object v6, v2

    move-object v14, v7

    move v13, v9

    move v7, v5

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v5    # "stackTop":I
    .end local v9    # "op":I
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v7, "stackTop":I
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v33    # "instructionCounting":Z
    .restart local p1    # "iCode":[B
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    add-int/lit8 v5, v7, -0x1

    :try_start_1c
    invoke-static {v6, v5}, Lorg/mozilla/javascript/Interpreter;->stack_double(Lorg/mozilla/javascript/Interpreter$CallFrame;I)D

    move-result-wide v9

    .line 1615
    .local v9, "lDbl":D
    invoke-static {v6, v7}, Lorg/mozilla/javascript/Interpreter;->stack_int32(Lorg/mozilla/javascript/Interpreter$CallFrame;I)I

    move-result v0

    and-int/lit8 v0, v0, 0x1f

    .line 1616
    .local v0, "rIntValue":I
    add-int/lit8 v5, v7, -0x1

    .end local v7    # "stackTop":I
    .restart local v5    # "stackTop":I
    aput-object v11, v3, v5

    .line 1617
    invoke-static {v9, v10}, Lorg/mozilla/javascript/ScriptRuntime;->toUint32(D)J

    move-result-wide v20
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_11

    move v12, v8

    .end local v8    # "indexReg":I
    .local v12, "indexReg":I
    ushr-long v7, v20, v0

    long-to-double v7, v7

    :try_start_1d
    aput-wide v7, v4, v5

    .line 1618
    move-object/from16 v15, p2

    move-object v2, v6

    move v8, v12

    move-object v7, v14

    move/from16 v13, v31

    move/from16 v14, v33

    const/4 v10, 0x0

    move-object/from16 v6, p1

    goto/16 :goto_5

    .line 2635
    .end local v0    # "rIntValue":I
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v5    # "stackTop":I
    .end local v9    # "lDbl":D
    .end local v12    # "indexReg":I
    .end local v13    # "op":I
    .end local v24    # "vars":[Ljava/lang/Object;
    .end local v25    # "varDbls":[D
    .end local v26    # "varAttributes":[I
    .end local v28    # "strings":[Ljava/lang/String;
    .end local v29    # "bigInts":[Ljava/math/BigInteger;
    .end local p1    # "iCode":[B
    .restart local v8    # "indexReg":I
    :catchall_11
    move-exception v0

    move v12, v8

    move-object/from16 v9, p2

    move-object v7, v6

    move v5, v12

    move-object v3, v14

    move-object/from16 v4, v30

    const/16 v2, 0x64

    const/4 v15, 0x2

    const/16 v32, 0x0

    .end local v8    # "indexReg":I
    .restart local v12    # "indexReg":I
    goto/16 :goto_23

    .line 1448
    .end local v12    # "indexReg":I
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .restart local v5    # "stackTop":I
    .local v6, "iCode":[B
    .local v7, "stringReg":Ljava/lang/String;
    .restart local v8    # "indexReg":I
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v24    # "vars":[Ljava/lang/Object;
    .restart local v25    # "varDbls":[D
    .restart local v26    # "varAttributes":[I
    .restart local v28    # "strings":[Ljava/lang/String;
    .restart local v29    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_37
    move-object/from16 p1, v6

    move v12, v8

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    const/16 v15, 0xd

    move-object v6, v2

    move-object v14, v7

    move v13, v9

    move v7, v5

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v5    # "stackTop":I
    .end local v8    # "indexReg":I
    .end local v9    # "op":I
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v7, "stackTop":I
    .restart local v12    # "indexReg":I
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v33    # "instructionCounting":Z
    .restart local p1    # "iCode":[B
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    invoke-static {v6, v13, v3, v4, v7}, Lorg/mozilla/javascript/Interpreter;->doCompare(Lorg/mozilla/javascript/Interpreter$CallFrame;I[Ljava/lang/Object;[DI)I

    move-result v0

    move v5, v0

    .line 1449
    .end local v7    # "stackTop":I
    .restart local v5    # "stackTop":I
    move-object/from16 v15, p2

    move-object v2, v6

    move v8, v12

    move-object v7, v14

    move/from16 v13, v31

    move/from16 v14, v33

    const/4 v10, 0x0

    move-object/from16 v6, p1

    goto/16 :goto_5

    .line 1460
    .end local v12    # "indexReg":I
    .end local v13    # "op":I
    .end local v33    # "instructionCounting":Z
    .end local p1    # "iCode":[B
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v6, "iCode":[B
    .local v7, "stringReg":Ljava/lang/String;
    .restart local v8    # "indexReg":I
    .restart local v9    # "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :pswitch_38
    move-object/from16 p1, v6

    move v12, v8

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    const/16 v15, 0xd

    move-object v6, v2

    move-object v14, v7

    move v13, v9

    move v7, v5

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v5    # "stackTop":I
    .end local v8    # "indexReg":I
    .end local v9    # "op":I
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v7, "stackTop":I
    .restart local v12    # "indexReg":I
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v33    # "instructionCounting":Z
    .restart local p1    # "iCode":[B
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    add-int/lit8 v5, v7, -0x1

    .line 1461
    .end local v7    # "stackTop":I
    .restart local v5    # "stackTop":I
    invoke-static {v3, v4, v5}, Lorg/mozilla/javascript/Interpreter;->doEquals([Ljava/lang/Object;[DI)Z

    move-result v0

    .line 1462
    .local v0, "valBln":Z
    if-ne v13, v15, :cond_29

    move/from16 v2, v31

    goto :goto_12

    :cond_29
    const/4 v2, 0x0

    :goto_12
    xor-int/2addr v0, v2

    .line 1463
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->wrapBoolean(Z)Ljava/lang/Boolean;

    move-result-object v2

    aput-object v2, v3, v5

    .line 1464
    move-object/from16 v15, p2

    move-object v2, v6

    move v8, v12

    move-object v7, v14

    move/from16 v13, v31

    move/from16 v14, v33

    const/4 v10, 0x0

    move-object/from16 v6, p1

    goto/16 :goto_5

    .line 1609
    .end local v0    # "valBln":Z
    .end local v12    # "indexReg":I
    .end local v13    # "op":I
    .end local v33    # "instructionCounting":Z
    .end local p1    # "iCode":[B
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v6, "iCode":[B
    .local v7, "stringReg":Ljava/lang/String;
    .restart local v8    # "indexReg":I
    .restart local v9    # "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :pswitch_39
    move-object/from16 p1, v6

    move v12, v8

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    const/16 v15, 0xd

    move-object v6, v2

    move-object v14, v7

    move v13, v9

    move v7, v5

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v5    # "stackTop":I
    .end local v8    # "indexReg":I
    .end local v9    # "op":I
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v7, "stackTop":I
    .restart local v12    # "indexReg":I
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v33    # "instructionCounting":Z
    .restart local p1    # "iCode":[B
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    invoke-static {v6, v13, v3, v4, v7}, Lorg/mozilla/javascript/Interpreter;->doBitOp(Lorg/mozilla/javascript/Interpreter$CallFrame;I[Ljava/lang/Object;[DI)I

    move-result v0

    move v5, v0

    .line 1610
    .end local v7    # "stackTop":I
    .restart local v5    # "stackTop":I
    move-object/from16 v15, p2

    move-object v2, v6

    move v8, v12

    move-object v7, v14

    move/from16 v13, v31

    move/from16 v14, v33

    const/4 v10, 0x0

    move-object/from16 v6, p1

    goto/16 :goto_5

    .line 1662
    .end local v12    # "indexReg":I
    .end local v13    # "op":I
    .end local v33    # "instructionCounting":Z
    .end local p1    # "iCode":[B
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v6, "iCode":[B
    .local v7, "stringReg":Ljava/lang/String;
    .restart local v8    # "indexReg":I
    .restart local v9    # "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :pswitch_3a
    move-object/from16 p1, v6

    move v12, v8

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    const/16 v15, 0xd

    move-object v6, v2

    move-object v14, v7

    move v13, v9

    move v7, v5

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v5    # "stackTop":I
    .end local v8    # "indexReg":I
    .end local v9    # "op":I
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v7, "stackTop":I
    .restart local v12    # "indexReg":I
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v33    # "instructionCounting":Z
    .restart local p1    # "iCode":[B
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    aget-object v0, v3, v7

    .line 1663
    .local v0, "rhs":Ljava/lang/Object;
    if-ne v0, v11, :cond_2a

    .line 1664
    aget-wide v8, v4, v7

    invoke-static {v8, v9}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v2

    move-object v0, v2

    .line 1665
    :cond_2a
    add-int/lit8 v5, v7, -0x1

    .line 1666
    .end local v7    # "stackTop":I
    .restart local v5    # "stackTop":I
    aget-object v2, v3, v5

    check-cast v2, Lorg/mozilla/javascript/Scriptable;

    .line 1667
    .local v2, "lhs":Lorg/mozilla/javascript/Scriptable;
    nop

    .line 1668
    const/16 v7, 0x8

    if-ne v13, v7, :cond_2b

    .line 1669
    iget-object v7, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    invoke-static {v2, v0, v1, v7, v14}, Lorg/mozilla/javascript/ScriptRuntime;->setName(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    goto :goto_13

    .line 1671
    :cond_2b
    iget-object v7, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    invoke-static {v2, v0, v1, v7, v14}, Lorg/mozilla/javascript/ScriptRuntime;->strictSetName(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    :goto_13
    aput-object v7, v3, v5
    :try_end_1d
    .catchall {:try_start_1d .. :try_end_1d} :catchall_12

    .line 1673
    move-object/from16 v15, p2

    move-object v2, v6

    move v8, v12

    move-object v7, v14

    move/from16 v13, v31

    move/from16 v14, v33

    const/4 v10, 0x0

    move-object/from16 v6, p1

    goto/16 :goto_5

    .line 2635
    .end local v0    # "rhs":Ljava/lang/Object;
    .end local v2    # "lhs":Lorg/mozilla/javascript/Scriptable;
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v5    # "stackTop":I
    .end local v13    # "op":I
    .end local v24    # "vars":[Ljava/lang/Object;
    .end local v25    # "varDbls":[D
    .end local v26    # "varAttributes":[I
    .end local v28    # "strings":[Ljava/lang/String;
    .end local v29    # "bigInts":[Ljava/math/BigInteger;
    .end local p1    # "iCode":[B
    :catchall_12
    move-exception v0

    move-object/from16 v9, p2

    move-object v7, v6

    move v5, v12

    move-object v3, v14

    move-object/from16 v4, v30

    const/16 v2, 0x64

    const/4 v15, 0x2

    const/16 v32, 0x0

    goto/16 :goto_23

    .line 1476
    .end local v12    # "indexReg":I
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v2, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .restart local v5    # "stackTop":I
    .local v6, "iCode":[B
    .local v7, "stringReg":Ljava/lang/String;
    .restart local v8    # "indexReg":I
    .restart local v9    # "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v24    # "vars":[Ljava/lang/Object;
    .restart local v25    # "varDbls":[D
    .restart local v26    # "varAttributes":[I
    .restart local v28    # "strings":[Ljava/lang/String;
    .restart local v29    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_3b
    move-object/from16 p1, v6

    move v12, v8

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    const/16 v15, 0xd

    move-object v6, v2

    move-object v14, v7

    move v13, v9

    move v7, v5

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v5    # "stackTop":I
    .end local v8    # "indexReg":I
    .end local v9    # "op":I
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v7, "stackTop":I
    .restart local v12    # "indexReg":I
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v33    # "instructionCounting":Z
    .restart local p1    # "iCode":[B
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    add-int/lit8 v5, v7, -0x1

    .end local v7    # "stackTop":I
    .restart local v5    # "stackTop":I
    :try_start_1e
    invoke-static {v6, v7}, Lorg/mozilla/javascript/Interpreter;->stack_boolean(Lorg/mozilla/javascript/Interpreter$CallFrame;I)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 1477
    iget v0, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I
    :try_end_1e
    .catchall {:try_start_1e .. :try_end_1e} :catchall_13

    const/16 v21, 0x2

    add-int/lit8 v0, v0, 0x2

    :try_start_1f
    iput v0, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    .line 1478
    move-object/from16 v15, p2

    move-object v2, v6

    move v8, v12

    move-object v7, v14

    move/from16 v13, v31

    move/from16 v14, v33

    const/4 v10, 0x0

    move-object/from16 v6, p1

    goto/16 :goto_5

    .line 1476
    :cond_2c
    const/16 v21, 0x2

    move-object/from16 v9, p2

    move-object/from16 v22, v4

    move-object v2, v6

    move v8, v12

    move/from16 v15, v21

    const/16 v32, 0x0

    const/16 v35, 0x64

    move-object/from16 v12, p1

    move-object/from16 v21, v3

    goto/16 :goto_1f

    .line 2635
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v5    # "stackTop":I
    .end local v13    # "op":I
    .end local v24    # "vars":[Ljava/lang/Object;
    .end local v25    # "varDbls":[D
    .end local v26    # "varAttributes":[I
    .end local v28    # "strings":[Ljava/lang/String;
    .end local v29    # "bigInts":[Ljava/math/BigInteger;
    .end local p1    # "iCode":[B
    :catchall_13
    move-exception v0

    const/16 v21, 0x2

    move-object/from16 v9, p2

    move-object v7, v6

    move v5, v12

    move-object v3, v14

    move/from16 v15, v21

    move-object/from16 v4, v30

    const/16 v2, 0x64

    const/16 v32, 0x0

    goto/16 :goto_23

    .line 1482
    .end local v12    # "indexReg":I
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .restart local v5    # "stackTop":I
    .local v6, "iCode":[B
    .local v7, "stringReg":Ljava/lang/String;
    .restart local v8    # "indexReg":I
    .restart local v9    # "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v24    # "vars":[Ljava/lang/Object;
    .restart local v25    # "varDbls":[D
    .restart local v26    # "varAttributes":[I
    .restart local v28    # "strings":[Ljava/lang/String;
    .restart local v29    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_3c
    move-object/from16 p1, v6

    move v12, v8

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    const/16 v15, 0xd

    const/16 v21, 0x2

    move-object v6, v2

    move-object v14, v7

    move v13, v9

    move v7, v5

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v5    # "stackTop":I
    .end local v8    # "indexReg":I
    .end local v9    # "op":I
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v7, "stackTop":I
    .restart local v12    # "indexReg":I
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v33    # "instructionCounting":Z
    .restart local p1    # "iCode":[B
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    add-int/lit8 v5, v7, -0x1

    .end local v7    # "stackTop":I
    .restart local v5    # "stackTop":I
    invoke-static {v6, v7}, Lorg/mozilla/javascript/Interpreter;->stack_boolean(Lorg/mozilla/javascript/Interpreter$CallFrame;I)Z

    move-result v0

    if-nez v0, :cond_2d

    .line 1483
    iget v0, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    add-int/lit8 v0, v0, 0x2

    iput v0, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    .line 1484
    move-object/from16 v15, p2

    move-object v2, v6

    move v8, v12

    move-object v7, v14

    move/from16 v13, v31

    move/from16 v14, v33

    const/4 v10, 0x0

    move-object/from16 v6, p1

    goto/16 :goto_5

    .line 1482
    :cond_2d
    move-object/from16 v9, p2

    move-object/from16 v22, v4

    move-object v2, v6

    move v8, v12

    move/from16 v15, v21

    const/16 v32, 0x0

    const/16 v35, 0x64

    move-object/from16 v12, p1

    move-object/from16 v21, v3

    goto/16 :goto_1f

    .line 1515
    .end local v12    # "indexReg":I
    .end local v13    # "op":I
    .end local v33    # "instructionCounting":Z
    .end local p1    # "iCode":[B
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v6, "iCode":[B
    .local v7, "stringReg":Ljava/lang/String;
    .restart local v8    # "indexReg":I
    .restart local v9    # "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :pswitch_3d
    move-object/from16 p1, v6

    move v12, v8

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    const/16 v15, 0xd

    const/16 v21, 0x2

    move-object v6, v2

    move-object v14, v7

    move v13, v9

    move v7, v5

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v5    # "stackTop":I
    .end local v8    # "indexReg":I
    .end local v9    # "op":I
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v7, "stackTop":I
    .restart local v12    # "indexReg":I
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v33    # "instructionCounting":Z
    .restart local p1    # "iCode":[B
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    move-object/from16 v9, p2

    move-object/from16 v22, v4

    move/from16 v15, v21

    const/16 v32, 0x0

    const/16 v35, 0x64

    move-object/from16 v12, p1

    move-object/from16 v21, v3

    goto/16 :goto_1f

    .line 1589
    .end local v12    # "indexReg":I
    .end local v13    # "op":I
    .end local v33    # "instructionCounting":Z
    .end local p1    # "iCode":[B
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v5    # "stackTop":I
    .local v6, "iCode":[B
    .local v7, "stringReg":Ljava/lang/String;
    .restart local v8    # "indexReg":I
    .restart local v9    # "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :pswitch_3e
    move-object/from16 p1, v6

    move v12, v8

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    const/16 v15, 0xd

    const/16 v21, 0x2

    move-object v6, v2

    move-object v14, v7

    move v13, v9

    move v7, v5

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v5    # "stackTop":I
    .end local v8    # "indexReg":I
    .end local v9    # "op":I
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v7, "stackTop":I
    .restart local v12    # "indexReg":I
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v33    # "instructionCounting":Z
    .restart local p1    # "iCode":[B
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    aget-object v0, v3, v7

    iput-object v0, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->result:Ljava/lang/Object;

    .line 1590
    aget-wide v8, v4, v7

    iput-wide v8, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->resultDbl:D

    .line 1591
    add-int/lit8 v5, v7, -0x1

    .line 1592
    .end local v7    # "stackTop":I
    .restart local v5    # "stackTop":I
    move-object/from16 v9, p2

    move-object/from16 v22, v4

    move-object v2, v6

    move v8, v12

    move/from16 v15, v21

    const/16 v35, 0x64

    const/16 v36, 0x0

    move-object/from16 v12, p1

    move-object/from16 v21, v3

    goto/16 :goto_1b

    .line 2209
    .end local v12    # "indexReg":I
    .end local v13    # "op":I
    .end local v33    # "instructionCounting":Z
    .end local p1    # "iCode":[B
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v6, "iCode":[B
    .local v7, "stringReg":Ljava/lang/String;
    .restart local v8    # "indexReg":I
    .restart local v9    # "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :pswitch_3f
    move-object/from16 p1, v6

    move v12, v8

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    const/16 v15, 0xd

    const/16 v21, 0x2

    move-object v6, v2

    move-object v14, v7

    move v13, v9

    move v7, v5

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v5    # "stackTop":I
    .end local v8    # "indexReg":I
    .end local v9    # "op":I
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v7, "stackTop":I
    .restart local v12    # "indexReg":I
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v33    # "instructionCounting":Z
    .restart local p1    # "iCode":[B
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    iget-object v0, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->leaveWith(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    iput-object v0, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    .line 2210
    move-object/from16 v9, p2

    move-object/from16 v22, v4

    move-object v2, v6

    move v5, v7

    move v8, v12

    move/from16 v15, v21

    const/16 v35, 0x64

    move-object/from16 v12, p1

    move-object/from16 v21, v3

    goto/16 :goto_1e

    .line 2201
    .end local v12    # "indexReg":I
    .end local v13    # "op":I
    .end local v33    # "instructionCounting":Z
    .end local p1    # "iCode":[B
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v5    # "stackTop":I
    .local v6, "iCode":[B
    .local v7, "stringReg":Ljava/lang/String;
    .restart local v8    # "indexReg":I
    .restart local v9    # "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :pswitch_40
    move-object/from16 p1, v6

    move v12, v8

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    const/16 v15, 0xd

    const/16 v21, 0x2

    move-object v6, v2

    move-object v14, v7

    move v13, v9

    move v7, v5

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v5    # "stackTop":I
    .end local v8    # "indexReg":I
    .end local v9    # "op":I
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v7, "stackTop":I
    .restart local v12    # "indexReg":I
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v33    # "instructionCounting":Z
    .restart local p1    # "iCode":[B
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    aget-object v0, v3, v7

    .line 2202
    .local v0, "lhs":Ljava/lang/Object;
    if-ne v0, v11, :cond_2e

    .line 2203
    aget-wide v8, v4, v7

    invoke-static {v8, v9}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v2

    move-object v0, v2

    .line 2204
    :cond_2e
    add-int/lit8 v5, v7, -0x1

    .line 2205
    .end local v7    # "stackTop":I
    .restart local v5    # "stackTop":I
    iget-object v2, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    invoke-static {v0, v1, v2}, Lorg/mozilla/javascript/ScriptRuntime;->enterWith(Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    iput-object v2, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;
    :try_end_1f
    .catchall {:try_start_1f .. :try_end_1f} :catchall_14

    .line 2206
    move-object/from16 v15, p2

    move-object v2, v6

    move v8, v12

    move-object v7, v14

    move/from16 v13, v31

    move/from16 v14, v33

    const/4 v10, 0x0

    move-object/from16 v6, p1

    goto/16 :goto_5

    .line 2635
    .end local v0    # "lhs":Ljava/lang/Object;
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v5    # "stackTop":I
    .end local v13    # "op":I
    .end local v24    # "vars":[Ljava/lang/Object;
    .end local v25    # "varDbls":[D
    .end local v26    # "varAttributes":[I
    .end local v28    # "strings":[Ljava/lang/String;
    .end local v29    # "bigInts":[Ljava/math/BigInteger;
    .end local p1    # "iCode":[B
    :catchall_14
    move-exception v0

    move-object/from16 v9, p2

    move-object v7, v6

    move v5, v12

    move-object v3, v14

    move/from16 v15, v21

    move-object/from16 v4, v30

    const/16 v2, 0x64

    const/16 v32, 0x0

    goto/16 :goto_23

    .line 1689
    .end local v12    # "indexReg":I
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .restart local v5    # "stackTop":I
    .local v6, "iCode":[B
    .local v7, "stringReg":Ljava/lang/String;
    .restart local v8    # "indexReg":I
    .restart local v9    # "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v24    # "vars":[Ljava/lang/Object;
    .restart local v25    # "varDbls":[D
    .restart local v26    # "varAttributes":[I
    .restart local v28    # "strings":[Ljava/lang/String;
    .restart local v29    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_41
    move-object/from16 p1, v6

    move v12, v8

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    const/16 v15, 0xd

    const/16 v21, 0x2

    move-object v6, v2

    move-object v14, v7

    move v13, v9

    move v7, v5

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v5    # "stackTop":I
    .end local v8    # "indexReg":I
    .end local v9    # "op":I
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v7, "stackTop":I
    .restart local v12    # "indexReg":I
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v33    # "instructionCounting":Z
    .restart local p1    # "iCode":[B
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    move-object v5, v4

    move v6, v7

    move-object v4, v3

    move v3, v13

    .end local v7    # "stackTop":I
    .end local v13    # "op":I
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v3, "op":I
    .local v4, "stack":[Ljava/lang/Object;
    .local v5, "sDbl":[D
    .local v6, "stackTop":I
    :try_start_20
    invoke-static/range {v1 .. v6}, Lorg/mozilla/javascript/Interpreter;->doDelName(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;I[Ljava/lang/Object;[DI)I

    move-result v0

    move-object v3, v4

    move-object v4, v5

    move v5, v6

    .end local v6    # "stackTop":I
    .local v3, "stack":[Ljava/lang/Object;
    .local v4, "sDbl":[D
    .local v5, "stackTop":I
    .restart local v13    # "op":I
    move v5, v0

    .line 1690
    move-object/from16 v1, p0

    move-object/from16 v6, p1

    move-object/from16 v15, p2

    move v8, v12

    move-object v7, v14

    move/from16 v13, v31

    move/from16 v14, v33

    const/4 v10, 0x0

    goto/16 :goto_5

    .line 1567
    .end local v12    # "indexReg":I
    .end local v13    # "op":I
    .end local v33    # "instructionCounting":Z
    .end local p1    # "iCode":[B
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v6, "iCode":[B
    .local v7, "stringReg":Ljava/lang/String;
    .restart local v8    # "indexReg":I
    .restart local v9    # "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :pswitch_42
    move-object/from16 p1, v6

    move v12, v8

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    const/16 v15, 0xd

    const/16 v21, 0x2

    move-object v14, v7

    move v13, v9

    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v8    # "indexReg":I
    .end local v9    # "op":I
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v12    # "indexReg":I
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v33    # "instructionCounting":Z
    .restart local p1    # "iCode":[B
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    add-int/lit8 v0, v5, 0x1

    aget-object v1, v3, v5

    aput-object v1, v3, v0

    .line 1568
    add-int/lit8 v0, v5, 0x1

    aget-wide v6, v4, v5

    aput-wide v6, v4, v0

    .line 1569
    add-int/lit8 v5, v5, 0x1

    .line 1570
    move-object/from16 v1, p0

    move-object/from16 v6, p1

    move-object/from16 v15, p2

    move v8, v12

    move-object v7, v14

    move/from16 v13, v31

    move/from16 v14, v33

    const/4 v10, 0x0

    goto/16 :goto_5

    .line 1572
    .end local v12    # "indexReg":I
    .end local v13    # "op":I
    .end local v33    # "instructionCounting":Z
    .end local p1    # "iCode":[B
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v6    # "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .restart local v8    # "indexReg":I
    .restart local v9    # "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :pswitch_43
    move-object/from16 p1, v6

    move v12, v8

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    const/16 v15, 0xd

    const/16 v21, 0x2

    move-object v14, v7

    move v13, v9

    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v8    # "indexReg":I
    .end local v9    # "op":I
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v12    # "indexReg":I
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v33    # "instructionCounting":Z
    .restart local p1    # "iCode":[B
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    add-int/lit8 v0, v5, 0x1

    add-int/lit8 v1, v5, -0x1

    aget-object v1, v3, v1

    aput-object v1, v3, v0

    .line 1573
    add-int/lit8 v0, v5, 0x1

    add-int/lit8 v1, v5, -0x1

    aget-wide v6, v4, v1

    aput-wide v6, v4, v0

    .line 1574
    add-int/lit8 v0, v5, 0x2

    aget-object v1, v3, v5

    aput-object v1, v3, v0

    .line 1575
    add-int/lit8 v0, v5, 0x2

    aget-wide v6, v4, v5

    aput-wide v6, v4, v0

    .line 1576
    add-int/lit8 v5, v5, 0x2

    .line 1577
    move-object/from16 v1, p0

    move-object/from16 v6, p1

    move-object/from16 v15, p2

    move v8, v12

    move-object v7, v14

    move/from16 v13, v31

    move/from16 v14, v33

    const/4 v10, 0x0

    goto/16 :goto_5

    .line 1580
    .end local v12    # "indexReg":I
    .end local v13    # "op":I
    .end local v33    # "instructionCounting":Z
    .end local p1    # "iCode":[B
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v6    # "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .restart local v8    # "indexReg":I
    .restart local v9    # "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :pswitch_44
    move-object/from16 p1, v6

    move v12, v8

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    const/16 v15, 0xd

    const/16 v21, 0x2

    move-object v14, v7

    move v13, v9

    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v8    # "indexReg":I
    .end local v9    # "op":I
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v12    # "indexReg":I
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v33    # "instructionCounting":Z
    .restart local p1    # "iCode":[B
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    aget-object v0, v3, v5

    .line 1581
    .local v0, "o":Ljava/lang/Object;
    add-int/lit8 v1, v5, -0x1

    aget-object v1, v3, v1

    aput-object v1, v3, v5

    .line 1582
    add-int/lit8 v1, v5, -0x1

    aput-object v0, v3, v1

    .line 1583
    aget-wide v6, v4, v5

    .line 1584
    .local v6, "d":D
    add-int/lit8 v1, v5, -0x1

    aget-wide v8, v4, v1

    aput-wide v8, v4, v5

    .line 1585
    add-int/lit8 v1, v5, -0x1

    aput-wide v6, v4, v1

    .line 1586
    move-object/from16 v1, p0

    move-object/from16 v9, p2

    move-object/from16 v22, v4

    move v8, v12

    move/from16 v15, v21

    const/16 v35, 0x64

    move-object/from16 v12, p1

    move-object/from16 v21, v3

    goto/16 :goto_1e

    .line 1557
    .end local v0    # "o":Ljava/lang/Object;
    .end local v12    # "indexReg":I
    .end local v13    # "op":I
    .end local v33    # "instructionCounting":Z
    .end local p1    # "iCode":[B
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v6, "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .restart local v8    # "indexReg":I
    .restart local v9    # "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :pswitch_45
    move-object/from16 p1, v6

    move v12, v8

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    const/16 v15, 0xd

    const/16 v21, 0x2

    move-object v14, v7

    move v13, v9

    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v8    # "indexReg":I
    .end local v9    # "op":I
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v12    # "indexReg":I
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v33    # "instructionCounting":Z
    .restart local p1    # "iCode":[B
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    const/16 v36, 0x0

    aput-object v36, v3, v5

    .line 1558
    add-int/lit8 v5, v5, -0x1

    .line 1559
    move-object/from16 v1, p0

    move-object/from16 v6, p1

    move-object/from16 v15, p2

    move v8, v12

    move-object v7, v14

    move/from16 v13, v31

    move/from16 v14, v33

    move-object/from16 v10, v36

    goto/16 :goto_5

    .line 1561
    .end local v12    # "indexReg":I
    .end local v13    # "op":I
    .end local v33    # "instructionCounting":Z
    .end local p1    # "iCode":[B
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v6    # "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .restart local v8    # "indexReg":I
    .restart local v9    # "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :pswitch_46
    move-object/from16 p1, v6

    move v12, v8

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move-object/from16 v36, v23

    const/16 v15, 0xd

    const/16 v21, 0x2

    move-object v14, v7

    move v13, v9

    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v8    # "indexReg":I
    .end local v9    # "op":I
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v12    # "indexReg":I
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v33    # "instructionCounting":Z
    .restart local p1    # "iCode":[B
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    aget-object v0, v3, v5

    iput-object v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->result:Ljava/lang/Object;

    .line 1562
    aget-wide v0, v4, v5

    iput-wide v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->resultDbl:D

    .line 1563
    aput-object v36, v3, v5

    .line 1564
    add-int/lit8 v5, v5, -0x1

    .line 1565
    move-object/from16 v1, p0

    move-object/from16 v6, p1

    move-object/from16 v15, p2

    move v8, v12

    move-object v7, v14

    move/from16 v13, v31

    move/from16 v14, v33

    move-object/from16 v10, v36

    goto/16 :goto_5

    .line 1488
    .end local v12    # "indexReg":I
    .end local v13    # "op":I
    .end local v33    # "instructionCounting":Z
    .end local p1    # "iCode":[B
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v6    # "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .restart local v8    # "indexReg":I
    .restart local v9    # "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :pswitch_47
    move-object/from16 p1, v6

    move v12, v8

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move-object/from16 v36, v23

    const/16 v15, 0xd

    const/16 v21, 0x2

    move-object v14, v7

    move v13, v9

    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v8    # "indexReg":I
    .end local v9    # "op":I
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v12    # "indexReg":I
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v33    # "instructionCounting":Z
    .restart local p1    # "iCode":[B
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    add-int/lit8 v0, v5, -0x1

    .end local v5    # "stackTop":I
    .local v0, "stackTop":I
    invoke-static {v2, v5}, Lorg/mozilla/javascript/Interpreter;->stack_boolean(Lorg/mozilla/javascript/Interpreter$CallFrame;I)Z

    move-result v1

    if-nez v1, :cond_2f

    .line 1489
    iget v1, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    add-int/lit8 v1, v1, 0x2

    iput v1, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    .line 1490
    move-object/from16 v1, p0

    move-object/from16 v6, p1

    move-object/from16 v15, p2

    move v5, v0

    move v8, v12

    move-object v7, v14

    move/from16 v13, v31

    move/from16 v14, v33

    move-object/from16 v10, v36

    goto/16 :goto_5

    .line 1492
    :cond_2f
    add-int/lit8 v1, v0, -0x1

    .end local v0    # "stackTop":I
    .local v1, "stackTop":I
    aput-object v36, v3, v0
    :try_end_20
    .catchall {:try_start_20 .. :try_end_20} :catchall_15

    .line 1493
    const/16 v32, 0x0

    const/16 v35, 0x64

    move-object/from16 v9, p2

    move v5, v1

    move-object/from16 v22, v4

    move v8, v12

    move/from16 v15, v21

    move-object/from16 v1, p0

    move-object/from16 v12, p1

    move-object/from16 v21, v3

    goto/16 :goto_1f

    .line 2635
    .end local v1    # "stackTop":I
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v13    # "op":I
    .end local v24    # "vars":[Ljava/lang/Object;
    .end local v25    # "varDbls":[D
    .end local v26    # "varAttributes":[I
    .end local v28    # "strings":[Ljava/lang/String;
    .end local v29    # "bigInts":[Ljava/math/BigInteger;
    .end local p1    # "iCode":[B
    :catchall_15
    move-exception v0

    const/16 v32, 0x0

    move-object/from16 v1, p0

    move-object/from16 v9, p2

    move-object v7, v2

    move v5, v12

    move-object v3, v14

    move/from16 v15, v21

    move-object/from16 v4, v30

    const/16 v2, 0x64

    goto/16 :goto_23

    .line 2138
    .end local v12    # "indexReg":I
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .restart local v5    # "stackTop":I
    .restart local v6    # "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .restart local v8    # "indexReg":I
    .restart local v9    # "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v24    # "vars":[Ljava/lang/Object;
    .restart local v25    # "varDbls":[D
    .restart local v26    # "varAttributes":[I
    .restart local v28    # "strings":[Ljava/lang/String;
    .restart local v29    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_48
    move-object/from16 p1, v6

    move v12, v8

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move-object/from16 v36, v23

    const/16 v15, 0xd

    const/16 v21, 0x2

    move-object v14, v7

    move v13, v9

    .line 2139
    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v8    # "indexReg":I
    .end local v9    # "op":I
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v12    # "indexReg":I
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v33    # "instructionCounting":Z
    .restart local p1    # "iCode":[B
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    move-object/from16 v1, p0

    move v9, v12

    move-object/from16 v6, v24

    move-object/from16 v7, v25

    move-object/from16 v8, v26

    .end local v12    # "indexReg":I
    .end local v24    # "vars":[Ljava/lang/Object;
    .end local v25    # "varDbls":[D
    .end local v26    # "varAttributes":[I
    .local v6, "vars":[Ljava/lang/Object;
    .local v7, "varDbls":[D
    .local v8, "varAttributes":[I
    .local v9, "indexReg":I
    :try_start_21
    invoke-static/range {v1 .. v9}, Lorg/mozilla/javascript/Interpreter;->doVarIncDec(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;[Ljava/lang/Object;[DI[Ljava/lang/Object;[D[II)I

    move-result v0
    :try_end_21
    .catchall {:try_start_21 .. :try_end_21} :catchall_16

    move/from16 v24, v9

    move-object v9, v8

    move/from16 v8, v24

    move-object/from16 v24, v6

    .end local v6    # "vars":[Ljava/lang/Object;
    .end local v7    # "varDbls":[D
    .local v8, "indexReg":I
    .local v9, "varAttributes":[I
    .restart local v24    # "vars":[Ljava/lang/Object;
    .restart local v25    # "varDbls":[D
    move v5, v0

    .line 2149
    move-object/from16 v6, p1

    move-object/from16 v15, p2

    move-object/from16 v26, v9

    move-object v7, v14

    move/from16 v13, v31

    move/from16 v14, v33

    move-object/from16 v10, v36

    goto/16 :goto_5

    .line 2635
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v5    # "stackTop":I
    .end local v8    # "indexReg":I
    .end local v13    # "op":I
    .end local v24    # "vars":[Ljava/lang/Object;
    .end local v25    # "varDbls":[D
    .end local v28    # "strings":[Ljava/lang/String;
    .end local v29    # "bigInts":[Ljava/math/BigInteger;
    .end local p1    # "iCode":[B
    .local v9, "indexReg":I
    :catchall_16
    move-exception v0

    move v8, v9

    move-object/from16 v9, p2

    move-object v7, v2

    move v5, v8

    move-object v3, v14

    move/from16 v15, v21

    move-object/from16 v4, v30

    const/16 v2, 0x64

    const/16 v32, 0x0

    .end local v9    # "indexReg":I
    .restart local v8    # "indexReg":I
    goto/16 :goto_23

    .line 2092
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .restart local v5    # "stackTop":I
    .local v6, "iCode":[B
    .local v7, "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v24    # "vars":[Ljava/lang/Object;
    .restart local v25    # "varDbls":[D
    .restart local v26    # "varAttributes":[I
    .restart local v28    # "strings":[Ljava/lang/String;
    .restart local v29    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_49
    move-object/from16 p1, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move-object/from16 v36, v23

    const/16 v15, 0xd

    const/16 v21, 0x2

    move-object v14, v7

    move v13, v9

    move-object/from16 v9, v26

    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v26    # "varAttributes":[I
    .local v9, "varAttributes":[I
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v33    # "instructionCounting":Z
    .restart local p1    # "iCode":[B
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    add-int/lit8 v5, v5, 0x1

    :try_start_22
    iget-object v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    iget v6, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    aget-byte v6, p1, v6

    .line 2093
    invoke-static {v0, v14, v1, v6}, Lorg/mozilla/javascript/ScriptRuntime;->nameIncrDecr(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Lorg/mozilla/javascript/Context;I)Ljava/lang/Object;

    move-result-object v0

    aput-object v0, v3, v5

    .line 2095
    iget v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    add-int/lit8 v0, v0, 0x1

    iput v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    .line 2096
    move-object/from16 v6, p1

    move-object/from16 v15, p2

    move-object/from16 v26, v9

    move-object v7, v14

    move/from16 v13, v31

    move/from16 v14, v33

    move-object/from16 v10, v36

    goto/16 :goto_5

    .line 1766
    .end local v13    # "op":I
    .end local v33    # "instructionCounting":Z
    .end local p1    # "iCode":[B
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v6    # "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v26    # "varAttributes":[I
    :pswitch_4a
    move-object/from16 p1, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move-object/from16 v36, v23

    const/16 v15, 0xd

    const/16 v21, 0x2

    move-object v14, v7

    move v13, v9

    move-object/from16 v9, v26

    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v26    # "varAttributes":[I
    .local v9, "varAttributes":[I
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v33    # "instructionCounting":Z
    .restart local p1    # "iCode":[B
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    aget-object v0, v3, v5

    .line 1767
    .local v0, "lhs":Ljava/lang/Object;
    if-ne v0, v11, :cond_30

    .line 1768
    aget-wide v6, v4, v5

    invoke-static {v6, v7}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v6

    move-object v0, v6

    .line 1769
    :cond_30
    iget-object v6, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    iget v7, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    aget-byte v7, p1, v7

    .line 1770
    invoke-static {v0, v14, v1, v6, v7}, Lorg/mozilla/javascript/ScriptRuntime;->propIncrDecr(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;I)Ljava/lang/Object;

    move-result-object v6

    aput-object v6, v3, v5

    .line 1776
    iget v6, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    add-int/lit8 v6, v6, 0x1

    iput v6, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I
    :try_end_22
    .catchall {:try_start_22 .. :try_end_22} :catchall_17

    .line 1777
    move-object/from16 v12, p1

    move-object/from16 v22, v4

    move-object/from16 v26, v9

    move/from16 v15, v21

    const/16 v35, 0x64

    move-object/from16 v9, p2

    move-object/from16 v21, v3

    goto/16 :goto_1e

    .line 2635
    .end local v0    # "lhs":Ljava/lang/Object;
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v5    # "stackTop":I
    .end local v9    # "varAttributes":[I
    .end local v13    # "op":I
    .end local v24    # "vars":[Ljava/lang/Object;
    .end local v25    # "varDbls":[D
    .end local v28    # "strings":[Ljava/lang/String;
    .end local v29    # "bigInts":[Ljava/math/BigInteger;
    .end local p1    # "iCode":[B
    :catchall_17
    move-exception v0

    move-object/from16 v9, p2

    move-object v7, v2

    move v5, v8

    move-object v3, v14

    move/from16 v15, v21

    move-object/from16 v4, v30

    const/16 v2, 0x64

    const/16 v32, 0x0

    goto/16 :goto_23

    .line 1801
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .restart local v5    # "stackTop":I
    .restart local v6    # "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v24    # "vars":[Ljava/lang/Object;
    .restart local v25    # "varDbls":[D
    .restart local v26    # "varAttributes":[I
    .restart local v28    # "strings":[Ljava/lang/String;
    .restart local v29    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_4b
    move-object/from16 p1, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move-object/from16 v36, v23

    const/16 v15, 0xd

    const/16 v21, 0x2

    move-object v14, v7

    move v13, v9

    move-object/from16 v9, v26

    .line 1802
    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v26    # "varAttributes":[I
    .local v9, "varAttributes":[I
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v33    # "instructionCounting":Z
    .restart local p1    # "iCode":[B
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    move v6, v5

    move-object v5, v4

    move-object v4, v3

    move-object/from16 v3, p1

    .end local p1    # "iCode":[B
    .local v3, "iCode":[B
    .local v4, "stack":[Ljava/lang/Object;
    .local v5, "sDbl":[D
    .local v6, "stackTop":I
    :try_start_23
    invoke-static/range {v1 .. v6}, Lorg/mozilla/javascript/Interpreter;->doElemIncDec(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;[B[Ljava/lang/Object;[DI)I

    move-result v0
    :try_end_23
    .catchall {:try_start_23 .. :try_end_23} :catchall_18

    move-object v12, v3

    move-object v7, v4

    move-object/from16 v22, v5

    move v5, v6

    move-object v6, v2

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v3    # "iCode":[B
    .end local v4    # "stack":[Ljava/lang/Object;
    .local v5, "stackTop":I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v7, "stack":[Ljava/lang/Object;
    .local v12, "iCode":[B
    .local v22, "sDbl":[D
    move v5, v0

    .line 1803
    move-object/from16 v15, p2

    move-object v2, v6

    move-object v3, v7

    move-object/from16 v26, v9

    move-object v6, v12

    move-object v7, v14

    move-object/from16 v4, v22

    move/from16 v13, v31

    move/from16 v14, v33

    move-object/from16 v10, v36

    goto/16 :goto_5

    .line 2635
    .end local v5    # "stackTop":I
    .end local v6    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v7    # "stack":[Ljava/lang/Object;
    .end local v9    # "varAttributes":[I
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v22    # "sDbl":[D
    .end local v24    # "vars":[Ljava/lang/Object;
    .end local v25    # "varDbls":[D
    .end local v28    # "strings":[Ljava/lang/String;
    .end local v29    # "bigInts":[Ljava/math/BigInteger;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    :catchall_18
    move-exception v0

    move-object v6, v2

    move-object/from16 v9, p2

    move-object v7, v6

    move v5, v8

    move-object v3, v14

    move/from16 v15, v21

    move-object/from16 v4, v30

    const/16 v2, 0x64

    const/16 v32, 0x0

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v6    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    goto/16 :goto_23

    .line 1830
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v3, "stack":[Ljava/lang/Object;
    .local v4, "sDbl":[D
    .restart local v5    # "stackTop":I
    .local v6, "iCode":[B
    .local v7, "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v24    # "vars":[Ljava/lang/Object;
    .restart local v25    # "varDbls":[D
    .restart local v26    # "varAttributes":[I
    .restart local v28    # "strings":[Ljava/lang/String;
    .restart local v29    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_4c
    move-object/from16 v22, v4

    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move-object/from16 v36, v23

    const/16 v15, 0xd

    const/16 v21, 0x2

    move-object v6, v2

    move-object v14, v7

    move v13, v9

    move-object/from16 v9, v26

    move-object v7, v3

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v26    # "varAttributes":[I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v7, "stack":[Ljava/lang/Object;
    .local v9, "varAttributes":[I
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v22    # "sDbl":[D
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :try_start_24
    aget-object v0, v7, v5

    check-cast v0, Lorg/mozilla/javascript/Ref;

    .line 1831
    .local v0, "ref":Lorg/mozilla/javascript/Ref;
    iget-object v2, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    iget v3, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    aget-byte v3, v12, v3

    .line 1832
    invoke-static {v0, v1, v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->refIncrDecr(Lorg/mozilla/javascript/Ref;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;I)Ljava/lang/Object;

    move-result-object v2

    aput-object v2, v7, v5

    .line 1834
    iget v2, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    add-int/lit8 v2, v2, 0x1

    iput v2, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    .line 1835
    move-object v2, v6

    move-object/from16 v26, v9

    move/from16 v15, v21

    const/16 v35, 0x64

    move-object/from16 v9, p2

    move-object/from16 v21, v7

    goto/16 :goto_1e

    .line 2313
    .end local v0    # "ref":Lorg/mozilla/javascript/Ref;
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v22    # "sDbl":[D
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .local v6, "iCode":[B
    .local v7, "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v26    # "varAttributes":[I
    :pswitch_4d
    move-object/from16 v22, v4

    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move-object/from16 v36, v23

    const/16 v15, 0xd

    const/16 v21, 0x2

    move-object v6, v2

    move-object v14, v7

    move v13, v9

    move-object/from16 v9, v26

    move-object v7, v3

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v26    # "varAttributes":[I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v7, "stack":[Ljava/lang/Object;
    .local v9, "varAttributes":[I
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v22    # "sDbl":[D
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    iget v0, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->localShift:I

    add-int/2addr v8, v0

    .line 2314
    aget-object v0, v7, v8

    check-cast v0, Lorg/mozilla/javascript/Scriptable;

    iput-object v0, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    .line 2315
    move-object/from16 v15, p2

    move-object v2, v6

    move-object v3, v7

    move-object/from16 v26, v9

    move-object v6, v12

    move-object v7, v14

    move-object/from16 v4, v22

    move/from16 v13, v31

    move/from16 v14, v33

    move-object/from16 v10, v36

    goto/16 :goto_5

    .line 2317
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v22    # "sDbl":[D
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .local v6, "iCode":[B
    .local v7, "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v26    # "varAttributes":[I
    :pswitch_4e
    move-object/from16 v22, v4

    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move-object/from16 v36, v23

    const/16 v15, 0xd

    const/16 v21, 0x2

    move-object v6, v2

    move-object v14, v7

    move v13, v9

    move-object/from16 v9, v26

    move-object v7, v3

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v26    # "varAttributes":[I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v7, "stack":[Ljava/lang/Object;
    .local v9, "varAttributes":[I
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v22    # "sDbl":[D
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    iget v0, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->localShift:I

    add-int/2addr v8, v0

    .line 2318
    iget-object v0, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    aput-object v0, v7, v8

    .line 2319
    move-object/from16 v15, p2

    move-object v2, v6

    move-object v3, v7

    move-object/from16 v26, v9

    move-object v6, v12

    move-object v7, v14

    move-object/from16 v4, v22

    move/from16 v13, v31

    move/from16 v14, v33

    move-object/from16 v10, v36

    goto/16 :goto_5

    .line 2062
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v22    # "sDbl":[D
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .local v6, "iCode":[B
    .local v7, "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v26    # "varAttributes":[I
    :pswitch_4f
    move-object/from16 v22, v4

    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move-object/from16 v36, v23

    const/16 v15, 0xd

    const/16 v21, 0x2

    move-object v6, v2

    move-object v14, v7

    move v13, v9

    move-object/from16 v9, v26

    move-object v7, v3

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v26    # "varAttributes":[I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v7, "stack":[Ljava/lang/Object;
    .local v9, "varAttributes":[I
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v22    # "sDbl":[D
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    add-int/lit8 v5, v5, 0x1

    iget-object v0, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    .line 2063
    invoke-static {v0, v14}, Lorg/mozilla/javascript/ScriptRuntime;->typeofName(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v7, v5

    .line 2064
    move-object/from16 v15, p2

    move-object v2, v6

    move-object v3, v7

    move-object/from16 v26, v9

    move-object v6, v12

    move-object v7, v14

    move-object/from16 v4, v22

    move/from16 v13, v31

    move/from16 v14, v33

    move-object/from16 v10, v36

    goto/16 :goto_5

    .line 1849
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v22    # "sDbl":[D
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .local v6, "iCode":[B
    .local v7, "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v26    # "varAttributes":[I
    :pswitch_50
    move-object/from16 v22, v4

    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move-object/from16 v36, v23

    const/16 v15, 0xd

    const/16 v21, 0x2

    move-object v6, v2

    move-object v14, v7

    move v13, v9

    move-object/from16 v9, v26

    move-object v7, v3

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v26    # "varAttributes":[I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v7, "stack":[Ljava/lang/Object;
    .local v9, "varAttributes":[I
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v22    # "sDbl":[D
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    add-int/lit8 v5, v5, 0x1

    .line 1850
    iget-object v0, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    .line 1851
    invoke-static {v14, v1, v0}, Lorg/mozilla/javascript/ScriptRuntime;->getNameFunctionAndThis(Ljava/lang/String;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Callable;

    move-result-object v0

    aput-object v0, v7, v5

    .line 1853
    add-int/lit8 v5, v5, 0x1

    .line 1854
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->lastStoredScriptable(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    aput-object v0, v7, v5

    .line 1855
    move-object/from16 v15, p2

    move-object v2, v6

    move-object v3, v7

    move-object/from16 v26, v9

    move-object v6, v12

    move-object v7, v14

    move-object/from16 v4, v22

    move/from16 v13, v31

    move/from16 v14, v33

    move-object/from16 v10, v36

    goto/16 :goto_5

    .line 1867
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v22    # "sDbl":[D
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .local v6, "iCode":[B
    .local v7, "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v26    # "varAttributes":[I
    :pswitch_51
    move-object/from16 v22, v4

    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move-object/from16 v36, v23

    const/16 v15, 0xd

    const/16 v21, 0x2

    move-object v6, v2

    move-object v14, v7

    move v13, v9

    move-object/from16 v9, v26

    move-object v7, v3

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v26    # "varAttributes":[I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v7, "stack":[Ljava/lang/Object;
    .local v9, "varAttributes":[I
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v22    # "sDbl":[D
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    aget-object v0, v7, v5

    .line 1868
    .local v0, "obj":Ljava/lang/Object;
    if-ne v0, v11, :cond_31

    .line 1869
    aget-wide v2, v22, v5

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v2

    move-object v0, v2

    .line 1871
    :cond_31
    iget-object v2, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    .line 1872
    invoke-static {v0, v14, v1, v2}, Lorg/mozilla/javascript/ScriptRuntime;->getPropFunctionAndThis(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Callable;

    move-result-object v2

    aput-object v2, v7, v5

    .line 1874
    add-int/lit8 v5, v5, 0x1

    .line 1875
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->lastStoredScriptable(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    aput-object v2, v7, v5

    .line 1876
    move-object/from16 v15, p2

    move-object v2, v6

    move-object v3, v7

    move-object/from16 v26, v9

    move-object v6, v12

    move-object v7, v14

    move-object/from16 v4, v22

    move/from16 v13, v31

    move/from16 v14, v33

    move-object/from16 v10, v36

    goto/16 :goto_5

    .line 1893
    .end local v0    # "obj":Ljava/lang/Object;
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v22    # "sDbl":[D
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .local v6, "iCode":[B
    .local v7, "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v26    # "varAttributes":[I
    :pswitch_52
    move-object/from16 v22, v4

    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move-object/from16 v36, v23

    const/16 v15, 0xd

    const/16 v21, 0x2

    move-object v6, v2

    move-object v14, v7

    move v13, v9

    move-object/from16 v9, v26

    move-object v7, v3

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v26    # "varAttributes":[I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v7, "stack":[Ljava/lang/Object;
    .local v9, "varAttributes":[I
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v22    # "sDbl":[D
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    add-int/lit8 v0, v5, -0x1

    aget-object v0, v7, v0

    .line 1894
    .restart local v0    # "obj":Ljava/lang/Object;
    if-ne v0, v11, :cond_32

    .line 1895
    add-int/lit8 v2, v5, -0x1

    aget-wide v2, v22, v2

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v2

    move-object v0, v2

    .line 1896
    :cond_32
    aget-object v2, v7, v5

    .line 1897
    .local v2, "id":Ljava/lang/Object;
    if-ne v2, v11, :cond_33

    .line 1898
    aget-wide v3, v22, v5

    invoke-static {v3, v4}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v3

    move-object v2, v3

    .line 1899
    :cond_33
    add-int/lit8 v3, v5, -0x1

    iget-object v4, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    .line 1900
    invoke-static {v0, v2, v1, v4}, Lorg/mozilla/javascript/ScriptRuntime;->getElemFunctionAndThis(Ljava/lang/Object;Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Callable;

    move-result-object v4

    aput-object v4, v7, v3

    .line 1902
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->lastStoredScriptable(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v3

    aput-object v3, v7, v5

    .line 1903
    move-object v2, v6

    move-object/from16 v26, v9

    move/from16 v15, v21

    const/16 v35, 0x64

    move-object/from16 v9, p2

    move-object/from16 v21, v7

    goto/16 :goto_1e

    .line 1921
    .end local v0    # "obj":Ljava/lang/Object;
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v22    # "sDbl":[D
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v2, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .local v6, "iCode":[B
    .local v7, "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v26    # "varAttributes":[I
    :pswitch_53
    move-object/from16 v22, v4

    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move-object/from16 v36, v23

    const/16 v15, 0xd

    const/16 v21, 0x2

    move-object v6, v2

    move-object v14, v7

    move v13, v9

    move-object/from16 v9, v26

    move-object v7, v3

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v26    # "varAttributes":[I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v7, "stack":[Ljava/lang/Object;
    .local v9, "varAttributes":[I
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v22    # "sDbl":[D
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    aget-object v0, v7, v5

    .line 1922
    .local v0, "value":Ljava/lang/Object;
    if-ne v0, v11, :cond_34

    .line 1923
    aget-wide v2, v22, v5

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v2

    move-object v0, v2

    .line 1924
    :cond_34
    nop

    .line 1925
    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->getValueFunctionAndThis(Ljava/lang/Object;Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/Callable;

    move-result-object v2

    aput-object v2, v7, v5

    .line 1926
    add-int/lit8 v5, v5, 0x1

    .line 1927
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->lastStoredScriptable(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    aput-object v2, v7, v5

    .line 1928
    move-object/from16 v15, p2

    move-object v2, v6

    move-object v3, v7

    move-object/from16 v26, v9

    move-object v6, v12

    move-object v7, v14

    move-object/from16 v4, v22

    move/from16 v13, v31

    move/from16 v14, v33

    move-object/from16 v10, v36

    goto/16 :goto_5

    .line 1858
    .end local v0    # "value":Ljava/lang/Object;
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v22    # "sDbl":[D
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .local v6, "iCode":[B
    .local v7, "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v26    # "varAttributes":[I
    :pswitch_54
    move-object/from16 v22, v4

    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move-object/from16 v36, v23

    const/16 v15, 0xd

    const/16 v21, 0x2

    move-object v6, v2

    move-object v14, v7

    move v13, v9

    move-object/from16 v9, v26

    move-object v7, v3

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v26    # "varAttributes":[I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v7, "stack":[Ljava/lang/Object;
    .local v9, "varAttributes":[I
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v22    # "sDbl":[D
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    add-int/lit8 v5, v5, 0x1

    .line 1859
    iget-object v0, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    .line 1860
    invoke-static {v14, v1, v0}, Lorg/mozilla/javascript/ScriptRuntime;->getNameFunctionAndThisOptional(Ljava/lang/String;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Callable;

    move-result-object v0

    aput-object v0, v7, v5

    .line 1862
    add-int/lit8 v5, v5, 0x1

    .line 1863
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->lastStoredScriptable(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    aput-object v0, v7, v5

    .line 1864
    move-object/from16 v15, p2

    move-object v2, v6

    move-object v3, v7

    move-object/from16 v26, v9

    move-object v6, v12

    move-object v7, v14

    move-object/from16 v4, v22

    move/from16 v13, v31

    move/from16 v14, v33

    move-object/from16 v10, v36

    goto/16 :goto_5

    .line 1880
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v22    # "sDbl":[D
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .local v6, "iCode":[B
    .local v7, "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v26    # "varAttributes":[I
    :pswitch_55
    move-object/from16 v22, v4

    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move-object/from16 v36, v23

    const/16 v15, 0xd

    const/16 v21, 0x2

    move-object v6, v2

    move-object v14, v7

    move v13, v9

    move-object/from16 v9, v26

    move-object v7, v3

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v26    # "varAttributes":[I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v7, "stack":[Ljava/lang/Object;
    .local v9, "varAttributes":[I
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v22    # "sDbl":[D
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    aget-object v0, v7, v5

    .line 1881
    .local v0, "obj":Ljava/lang/Object;
    if-ne v0, v11, :cond_35

    .line 1882
    aget-wide v2, v22, v5

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v2

    move-object v0, v2

    .line 1884
    :cond_35
    iget-object v2, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    .line 1885
    invoke-static {v0, v14, v1, v2}, Lorg/mozilla/javascript/ScriptRuntime;->getPropFunctionAndThisOptional(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Callable;

    move-result-object v2

    aput-object v2, v7, v5

    .line 1887
    add-int/lit8 v5, v5, 0x1

    .line 1888
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->lastStoredScriptable(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    aput-object v2, v7, v5

    .line 1889
    move-object/from16 v15, p2

    move-object v2, v6

    move-object v3, v7

    move-object/from16 v26, v9

    move-object v6, v12

    move-object v7, v14

    move-object/from16 v4, v22

    move/from16 v13, v31

    move/from16 v14, v33

    move-object/from16 v10, v36

    goto/16 :goto_5

    .line 1907
    .end local v0    # "obj":Ljava/lang/Object;
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v22    # "sDbl":[D
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .local v6, "iCode":[B
    .local v7, "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v26    # "varAttributes":[I
    :pswitch_56
    move-object/from16 v22, v4

    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move-object/from16 v36, v23

    const/16 v15, 0xd

    const/16 v21, 0x2

    move-object v6, v2

    move-object v14, v7

    move v13, v9

    move-object/from16 v9, v26

    move-object v7, v3

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v26    # "varAttributes":[I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v7, "stack":[Ljava/lang/Object;
    .local v9, "varAttributes":[I
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v22    # "sDbl":[D
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    add-int/lit8 v0, v5, -0x1

    aget-object v0, v7, v0

    .line 1908
    .restart local v0    # "obj":Ljava/lang/Object;
    if-ne v0, v11, :cond_36

    .line 1909
    add-int/lit8 v2, v5, -0x1

    aget-wide v2, v22, v2

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v2

    move-object v0, v2

    .line 1910
    :cond_36
    aget-object v2, v7, v5

    .line 1911
    .local v2, "id":Ljava/lang/Object;
    if-ne v2, v11, :cond_37

    .line 1912
    aget-wide v3, v22, v5

    invoke-static {v3, v4}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v3

    move-object v2, v3

    .line 1913
    :cond_37
    add-int/lit8 v3, v5, -0x1

    iget-object v4, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    .line 1914
    invoke-static {v0, v2, v1, v4}, Lorg/mozilla/javascript/ScriptRuntime;->getElemFunctionAndThisOptional(Ljava/lang/Object;Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Callable;

    move-result-object v4

    aput-object v4, v7, v3

    .line 1916
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->lastStoredScriptable(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v3

    aput-object v3, v7, v5

    .line 1917
    move-object v2, v6

    move-object/from16 v26, v9

    move/from16 v15, v21

    const/16 v35, 0x64

    move-object/from16 v9, p2

    move-object/from16 v21, v7

    goto/16 :goto_1e

    .line 1932
    .end local v0    # "obj":Ljava/lang/Object;
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v22    # "sDbl":[D
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v2, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .local v6, "iCode":[B
    .local v7, "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v26    # "varAttributes":[I
    :pswitch_57
    move-object/from16 v22, v4

    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move-object/from16 v36, v23

    const/16 v15, 0xd

    const/16 v21, 0x2

    move-object v6, v2

    move-object v14, v7

    move v13, v9

    move-object/from16 v9, v26

    move-object v7, v3

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v26    # "varAttributes":[I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v7, "stack":[Ljava/lang/Object;
    .local v9, "varAttributes":[I
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v22    # "sDbl":[D
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    aget-object v0, v7, v5

    .line 1933
    .local v0, "value":Ljava/lang/Object;
    if-ne v0, v11, :cond_38

    .line 1934
    aget-wide v2, v22, v5

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v2

    move-object v0, v2

    .line 1935
    :cond_38
    nop

    .line 1936
    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->getValueFunctionAndThisOptional(Ljava/lang/Object;Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/Callable;

    move-result-object v2

    aput-object v2, v7, v5

    .line 1938
    add-int/lit8 v5, v5, 0x1

    .line 1939
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->lastStoredScriptable(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    aput-object v2, v7, v5
    :try_end_24
    .catchall {:try_start_24 .. :try_end_24} :catchall_19

    .line 1940
    move-object/from16 v15, p2

    move-object v2, v6

    move-object v3, v7

    move-object/from16 v26, v9

    move-object v6, v12

    move-object v7, v14

    move-object/from16 v4, v22

    move/from16 v13, v31

    move/from16 v14, v33

    move-object/from16 v10, v36

    goto/16 :goto_5

    .line 2635
    .end local v0    # "value":Ljava/lang/Object;
    .end local v5    # "stackTop":I
    .end local v7    # "stack":[Ljava/lang/Object;
    .end local v9    # "varAttributes":[I
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v22    # "sDbl":[D
    .end local v24    # "vars":[Ljava/lang/Object;
    .end local v25    # "varDbls":[D
    .end local v28    # "strings":[Ljava/lang/String;
    .end local v29    # "bigInts":[Ljava/math/BigInteger;
    :catchall_19
    move-exception v0

    move-object/from16 v9, p2

    move-object v7, v6

    move v5, v8

    move-object v3, v14

    move/from16 v15, v21

    move-object/from16 v4, v30

    const/16 v2, 0x64

    const/16 v32, 0x0

    goto/16 :goto_23

    .line 2321
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .restart local v5    # "stackTop":I
    .local v6, "iCode":[B
    .local v7, "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v24    # "vars":[Ljava/lang/Object;
    .restart local v25    # "varDbls":[D
    .restart local v26    # "varAttributes":[I
    .restart local v28    # "strings":[Ljava/lang/String;
    .restart local v29    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_58
    move-object/from16 v22, v4

    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move-object/from16 v36, v23

    const/16 v15, 0xd

    const/16 v21, 0x2

    move-object v6, v2

    move-object v14, v7

    move v13, v9

    move-object/from16 v9, v26

    move-object v7, v3

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v26    # "varAttributes":[I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v7, "stack":[Ljava/lang/Object;
    .local v9, "varAttributes":[I
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v22    # "sDbl":[D
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :try_start_25
    iget-object v0, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    iget-object v2, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->fnOrScript:Lorg/mozilla/javascript/InterpretedFunction;

    .line 2322
    invoke-static {v1, v0, v2, v8}, Lorg/mozilla/javascript/InterpretedFunction;->createFunction(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/InterpretedFunction;I)Lorg/mozilla/javascript/InterpretedFunction;

    move-result-object v3

    .line 2324
    .local v3, "fn":Lorg/mozilla/javascript/InterpretedFunction;
    iget-object v0, v3, Lorg/mozilla/javascript/InterpretedFunction;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget v0, v0, Lorg/mozilla/javascript/InterpreterData;->itsFunctionType:I

    if-ne v0, v10, :cond_39

    .line 2325
    invoke-static {v6}, Lorg/mozilla/javascript/Interpreter;->getCurrentFrameHomeObject(Lorg/mozilla/javascript/Interpreter$CallFrame;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 2326
    .local v0, "homeObject":Lorg/mozilla/javascript/Scriptable;
    add-int/lit8 v10, v5, 0x1

    move-object v5, v0

    .end local v0    # "homeObject":Lorg/mozilla/javascript/Scriptable;
    .local v5, "homeObject":Lorg/mozilla/javascript/Scriptable;
    .local v10, "stackTop":I
    new-instance v0, Lorg/mozilla/javascript/ArrowFunction;

    iget-object v2, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    iget-object v4, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->thisObj:Lorg/mozilla/javascript/Scriptable;
    :try_end_25
    .catchall {:try_start_25 .. :try_end_25} :catchall_1a

    move/from16 v15, v21

    :try_start_26
    invoke-direct/range {v0 .. v5}, Lorg/mozilla/javascript/ArrowFunction;-><init>(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Callable;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;)V

    aput-object v0, v7, v10

    .line 2329
    .end local v5    # "homeObject":Lorg/mozilla/javascript/Scriptable;
    move-object/from16 v15, p2

    move-object v2, v6

    move-object v3, v7

    move-object/from16 v26, v9

    move v5, v10

    move-object v6, v12

    move-object v7, v14

    move-object/from16 v4, v22

    move/from16 v13, v31

    move/from16 v14, v33

    move-object/from16 v10, v36

    goto/16 :goto_5

    .line 2330
    .end local v10    # "stackTop":I
    .local v5, "stackTop":I
    :cond_39
    move/from16 v15, v21

    add-int/lit8 v5, v5, 0x1

    aput-object v3, v7, v5

    .line 2332
    move-object/from16 v15, p2

    move-object v2, v6

    move-object v3, v7

    move-object/from16 v26, v9

    move-object v6, v12

    move-object v7, v14

    move-object/from16 v4, v22

    move/from16 v13, v31

    move/from16 v14, v33

    move-object/from16 v10, v36

    goto/16 :goto_5

    .line 2635
    .end local v3    # "fn":Lorg/mozilla/javascript/InterpretedFunction;
    .end local v5    # "stackTop":I
    .end local v7    # "stack":[Ljava/lang/Object;
    .end local v9    # "varAttributes":[I
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v22    # "sDbl":[D
    .end local v24    # "vars":[Ljava/lang/Object;
    .end local v25    # "varDbls":[D
    .end local v28    # "strings":[Ljava/lang/String;
    .end local v29    # "bigInts":[Ljava/math/BigInteger;
    :catchall_1a
    move-exception v0

    move/from16 v15, v21

    move-object/from16 v9, p2

    move-object v7, v6

    move v5, v8

    move-object v3, v14

    move-object/from16 v4, v30

    const/16 v2, 0x64

    const/16 v32, 0x0

    goto/16 :goto_23

    .line 2343
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v3, "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .restart local v5    # "stackTop":I
    .local v6, "iCode":[B
    .local v7, "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v24    # "vars":[Ljava/lang/Object;
    .restart local v25    # "varDbls":[D
    .restart local v26    # "varAttributes":[I
    .restart local v28    # "strings":[Ljava/lang/String;
    .restart local v29    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_59
    move-object/from16 v22, v4

    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move-object/from16 v36, v23

    const/4 v15, 0x2

    move-object v6, v2

    move-object v14, v7

    move v13, v9

    move-object/from16 v9, v26

    move-object v7, v3

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v26    # "varAttributes":[I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v7, "stack":[Ljava/lang/Object;
    .local v9, "varAttributes":[I
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v22    # "sDbl":[D
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    iget-object v0, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    iget-object v2, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->fnOrScript:Lorg/mozilla/javascript/InterpretedFunction;

    invoke-static {v1, v0, v2, v8}, Lorg/mozilla/javascript/Interpreter;->initFunction(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/InterpretedFunction;I)V
    :try_end_26
    .catchall {:try_start_26 .. :try_end_26} :catchall_1b

    .line 2344
    move-object v2, v6

    move-object/from16 v21, v7

    move-object/from16 v26, v9

    const/16 v35, 0x64

    move-object/from16 v9, p2

    goto/16 :goto_1e

    .line 2635
    .end local v5    # "stackTop":I
    .end local v7    # "stack":[Ljava/lang/Object;
    .end local v9    # "varAttributes":[I
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v22    # "sDbl":[D
    .end local v24    # "vars":[Ljava/lang/Object;
    .end local v25    # "varDbls":[D
    .end local v28    # "strings":[Ljava/lang/String;
    .end local v29    # "bigInts":[Ljava/math/BigInteger;
    :catchall_1b
    move-exception v0

    move-object/from16 v9, p2

    move-object v7, v6

    move v5, v8

    move-object v3, v14

    move-object/from16 v4, v30

    const/16 v2, 0x64

    const/16 v32, 0x0

    goto/16 :goto_23

    .line 1944
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .restart local v5    # "stackTop":I
    .local v6, "iCode":[B
    .local v7, "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v24    # "vars":[Ljava/lang/Object;
    .restart local v25    # "varDbls":[D
    .restart local v26    # "varAttributes":[I
    .restart local v28    # "strings":[Ljava/lang/String;
    .restart local v29    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_5a
    move-object/from16 v22, v4

    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move-object/from16 v36, v23

    const/4 v15, 0x2

    move-object v6, v2

    move-object v14, v7

    move v13, v9

    move-object/from16 v9, v26

    move-object v7, v3

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v26    # "varAttributes":[I
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v7, "stack":[Ljava/lang/Object;
    .local v9, "varAttributes":[I
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v22    # "sDbl":[D
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    if-eqz v33, :cond_3a

    .line 1945
    :try_start_27
    iget v0, v1, Lorg/mozilla/javascript/Context;->instructionCount:I
    :try_end_27
    .catchall {:try_start_27 .. :try_end_27} :catchall_1d

    const/16 v35, 0x64

    add-int/lit8 v0, v0, 0x64

    :try_start_28
    iput v0, v1, Lorg/mozilla/javascript/Context;->instructionCount:I
    :try_end_28
    .catchall {:try_start_28 .. :try_end_28} :catchall_1c

    goto :goto_14

    .line 2635
    .end local v5    # "stackTop":I
    .end local v7    # "stack":[Ljava/lang/Object;
    .end local v9    # "varAttributes":[I
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v22    # "sDbl":[D
    .end local v24    # "vars":[Ljava/lang/Object;
    .end local v25    # "varDbls":[D
    .end local v28    # "strings":[Ljava/lang/String;
    .end local v29    # "bigInts":[Ljava/math/BigInteger;
    :catchall_1c
    move-exception v0

    move-object/from16 v9, p2

    move-object v7, v6

    move v5, v8

    move-object v3, v14

    move-object/from16 v4, v30

    move/from16 v2, v35

    const/16 v32, 0x0

    goto/16 :goto_23

    :catchall_1d
    move-exception v0

    const/16 v35, 0x64

    move-object/from16 v9, p2

    move-object v7, v6

    move v5, v8

    move-object v3, v14

    move-object/from16 v4, v30

    move/from16 v2, v35

    const/16 v32, 0x0

    goto/16 :goto_23

    .line 1944
    .restart local v5    # "stackTop":I
    .restart local v7    # "stack":[Ljava/lang/Object;
    .restart local v9    # "varAttributes":[I
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .restart local v22    # "sDbl":[D
    .restart local v24    # "vars":[Ljava/lang/Object;
    .restart local v25    # "varDbls":[D
    .restart local v28    # "strings":[Ljava/lang/String;
    .restart local v29    # "bigInts":[Ljava/math/BigInteger;
    :cond_3a
    const/16 v35, 0x64

    .line 1947
    :goto_14
    nop

    .line 1948
    move-object v3, v7

    move v7, v8

    .end local v8    # "indexReg":I
    .restart local v3    # "stack":[Ljava/lang/Object;
    .local v7, "indexReg":I
    const/4 v8, 0x0

    move-object v2, v6

    move-object v6, v12

    move-object/from16 v4, v22

    .end local v12    # "iCode":[B
    .end local v22    # "sDbl":[D
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v4    # "sDbl":[D
    .local v6, "iCode":[B
    :try_start_29
    invoke-static/range {v1 .. v8}, Lorg/mozilla/javascript/Interpreter;->doCallSpecial(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;[Ljava/lang/Object;[DI[BIZ)I

    move-result v0
    :try_end_29
    .catchall {:try_start_29 .. :try_end_29} :catchall_1e

    move v8, v7

    .end local v7    # "indexReg":I
    .restart local v8    # "indexReg":I
    move v5, v0

    .line 1951
    move-object/from16 v15, p2

    move-object/from16 v26, v9

    move-object v7, v14

    move/from16 v13, v31

    move/from16 v14, v33

    move-object/from16 v10, v36

    goto/16 :goto_5

    .line 1955
    .end local v13    # "op":I
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v7, "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v26    # "varAttributes":[I
    :pswitch_5b
    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move/from16 v35, v20

    move-object/from16 v36, v23

    const/4 v15, 0x2

    move-object v14, v7

    move v13, v9

    move-object/from16 v9, v26

    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v26    # "varAttributes":[I
    .local v9, "varAttributes":[I
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    if-eqz v33, :cond_3b

    .line 1956
    :try_start_2a
    iget v0, v1, Lorg/mozilla/javascript/Context;->instructionCount:I

    add-int/lit8 v0, v0, 0x64

    iput v0, v1, Lorg/mozilla/javascript/Context;->instructionCount:I
    :try_end_2a
    .catchall {:try_start_2a .. :try_end_2a} :catchall_22

    .line 1958
    :cond_3b
    nop

    .line 1959
    move v7, v8

    .end local v8    # "indexReg":I
    .local v7, "indexReg":I
    const/4 v8, 0x1

    :try_start_2b
    invoke-static/range {v1 .. v8}, Lorg/mozilla/javascript/Interpreter;->doCallSpecial(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;[Ljava/lang/Object;[DI[BIZ)I

    move-result v0
    :try_end_2b
    .catchall {:try_start_2b .. :try_end_2b} :catchall_1e

    move-object v12, v6

    move v8, v7

    .end local v6    # "iCode":[B
    .end local v7    # "indexReg":I
    .restart local v8    # "indexReg":I
    .restart local v12    # "iCode":[B
    move v5, v0

    .line 1962
    move-object/from16 v15, p2

    move-object/from16 v26, v9

    move-object v6, v12

    move-object v7, v14

    move/from16 v13, v31

    move/from16 v14, v33

    move-object/from16 v10, v36

    goto/16 :goto_5

    .line 2635
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v5    # "stackTop":I
    .end local v8    # "indexReg":I
    .end local v9    # "varAttributes":[I
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v24    # "vars":[Ljava/lang/Object;
    .end local v25    # "varDbls":[D
    .end local v28    # "strings":[Ljava/lang/String;
    .end local v29    # "bigInts":[Ljava/math/BigInteger;
    .restart local v7    # "indexReg":I
    :catchall_1e
    move-exception v0

    move v8, v7

    move-object/from16 v9, p2

    move-object v7, v2

    move v5, v8

    move-object v3, v14

    move-object/from16 v4, v30

    move/from16 v2, v35

    const/16 v32, 0x0

    .end local v7    # "indexReg":I
    .restart local v8    # "indexReg":I
    goto/16 :goto_23

    .line 1596
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .restart local v5    # "stackTop":I
    .restart local v6    # "iCode":[B
    .local v7, "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v24    # "vars":[Ljava/lang/Object;
    .restart local v25    # "varDbls":[D
    .restart local v26    # "varAttributes":[I
    .restart local v28    # "strings":[Ljava/lang/String;
    .restart local v29    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_5c
    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move/from16 v35, v20

    move-object/from16 v36, v23

    const/4 v15, 0x2

    move-object v14, v7

    move v13, v9

    move-object/from16 v9, v26

    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v26    # "varAttributes":[I
    .local v9, "varAttributes":[I
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :try_start_2c
    sget-object v0, Lorg/mozilla/javascript/Interpreter;->undefined:Ljava/lang/Object;

    iput-object v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->result:Ljava/lang/Object;

    .line 1597
    move-object/from16 v21, v3

    move-object/from16 v22, v4

    move-object/from16 v26, v9

    move-object/from16 v9, p2

    goto/16 :goto_1b

    .line 1517
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v6    # "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v26    # "varAttributes":[I
    :pswitch_5d
    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move/from16 v35, v20

    move-object/from16 v36, v23

    const/4 v15, 0x2

    move-object v14, v7

    move v13, v9

    move-object/from16 v9, v26

    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v26    # "varAttributes":[I
    .local v9, "varAttributes":[I
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    add-int/lit8 v5, v5, 0x1

    .line 1518
    aput-object v11, v3, v5

    .line 1519
    iget v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    add-int/2addr v0, v15

    int-to-double v6, v0

    aput-wide v6, v4, v5

    .line 1520
    move-object/from16 v21, v3

    move-object/from16 v22, v4

    move-object/from16 v26, v9

    const/16 v32, 0x0

    move-object/from16 v9, p2

    goto/16 :goto_1f

    .line 1522
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v6    # "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v26    # "varAttributes":[I
    :pswitch_5e
    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move/from16 v35, v20

    move-object/from16 v36, v23

    const/4 v15, 0x2

    move-object v14, v7

    move v13, v9

    move-object/from16 v9, v26

    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v26    # "varAttributes":[I
    .local v9, "varAttributes":[I
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    iget v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->emptyStackTop:I

    add-int/lit8 v0, v0, 0x1

    if-ne v5, v0, :cond_3c

    .line 1524
    iget v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->localShift:I

    add-int/2addr v8, v0

    .line 1525
    aget-object v0, v3, v5

    aput-object v0, v3, v8

    .line 1526
    aget-wide v6, v4, v5

    aput-wide v6, v4, v8

    .line 1527
    add-int/lit8 v5, v5, -0x1

    move-object/from16 v15, p2

    move-object/from16 v26, v9

    move-object v6, v12

    move-object v7, v14

    move/from16 v13, v31

    move/from16 v14, v33

    move-object/from16 v10, v36

    goto/16 :goto_5

    .line 1532
    :cond_3c
    iget v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->emptyStackTop:I

    if-eq v5, v0, :cond_3d

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    :cond_3d
    move-object/from16 v21, v3

    move-object/from16 v22, v4

    move-object/from16 v26, v9

    move-object/from16 v9, p2

    goto/16 :goto_1e

    .line 1538
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v6    # "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v26    # "varAttributes":[I
    :pswitch_5f
    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move/from16 v35, v20

    move-object/from16 v36, v23

    const/4 v15, 0x2

    move-object v14, v7

    move v13, v9

    move-object/from16 v9, v26

    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v26    # "varAttributes":[I
    .local v9, "varAttributes":[I
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    if-eqz v33, :cond_3e

    .line 1539
    const/4 v10, 0x0

    invoke-static {v1, v2, v10}, Lorg/mozilla/javascript/Interpreter;->addInstructionCount(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;I)V

    .line 1541
    :cond_3e
    iget v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->localShift:I

    add-int/2addr v8, v0

    .line 1542
    aget-object v0, v3, v8

    .line 1543
    .local v0, "value":Ljava/lang/Object;
    if-eq v0, v11, :cond_3f

    .line 1546
    move-object v6, v0

    .line 1547
    .end local v19    # "throwable":Ljava/lang/Object;
    .local v6, "throwable":Ljava/lang/Object;
    move-object/from16 v9, p2

    move-object v3, v6

    move-object/from16 v10, v16

    move-wide/from16 v12, v17

    const/16 v32, 0x0

    move-object v6, v2

    move/from16 v2, v35

    goto/16 :goto_24

    .line 1550
    .end local v6    # "throwable":Ljava/lang/Object;
    .restart local v19    # "throwable":Ljava/lang/Object;
    :cond_3f
    aget-wide v6, v4, v8

    double-to-int v6, v6

    iput v6, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    .line 1551
    if-eqz v33, :cond_40

    .line 1552
    iget v6, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    iput v6, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pcPrevBranch:I

    .line 1341
    .end local v0    # "value":Ljava/lang/Object;
    .end local v13    # "op":I
    :cond_40
    move-object/from16 v15, p2

    move-object/from16 v26, v9

    move-object v6, v12

    move-object v7, v14

    move/from16 v13, v31

    move/from16 v14, v33

    move-object/from16 v10, v36

    goto/16 :goto_5

    .line 2510
    .end local v12    # "iCode":[B
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v6, "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v26    # "varAttributes":[I
    :pswitch_60
    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move/from16 v35, v20

    move-object/from16 v36, v23

    const/4 v15, 0x2

    move-object v14, v7

    move v13, v9

    move-object/from16 v9, v26

    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v26    # "varAttributes":[I
    .local v9, "varAttributes":[I
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    iget v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    iput v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pcSourceLineStart:I

    .line 2511
    iget-object v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->debuggerFrame:Lorg/mozilla/javascript/debug/DebugFrame;

    if-eqz v0, :cond_41

    .line 2512
    iget v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    invoke-static {v12, v0}, Lorg/mozilla/javascript/Interpreter;->getIndex([BI)I

    move-result v0

    .line 2513
    .local v0, "line":I
    iget-object v6, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->debuggerFrame:Lorg/mozilla/javascript/debug/DebugFrame;

    invoke-interface {v6, v1, v0}, Lorg/mozilla/javascript/debug/DebugFrame;->onLineChange(Lorg/mozilla/javascript/Context;I)V

    .line 2515
    .end local v0    # "line":I
    :cond_41
    iget v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    add-int/2addr v0, v15

    iput v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    .line 2516
    move-object/from16 v21, v3

    move-object/from16 v22, v4

    move-object/from16 v26, v9

    move-object/from16 v9, p2

    goto/16 :goto_1e

    .line 2069
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v6    # "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v26    # "varAttributes":[I
    :pswitch_61
    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move/from16 v35, v20

    move-object/from16 v36, v23

    const/4 v15, 0x2

    move-object v14, v7

    move v13, v9

    move-object/from16 v9, v26

    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v26    # "varAttributes":[I
    .local v9, "varAttributes":[I
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    add-int/lit8 v5, v5, 0x1

    .line 2070
    aput-object v11, v3, v5

    .line 2071
    iget v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    invoke-static {v12, v0}, Lorg/mozilla/javascript/Interpreter;->getShort([BI)I

    move-result v0

    int-to-double v6, v0

    aput-wide v6, v4, v5

    .line 2072
    iget v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    add-int/2addr v0, v15

    iput v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    .line 2073
    move-object/from16 v15, p2

    move-object/from16 v26, v9

    move-object v6, v12

    move-object v7, v14

    move/from16 v13, v31

    move/from16 v14, v33

    move-object/from16 v10, v36

    goto/16 :goto_5

    .line 2075
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v6    # "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v26    # "varAttributes":[I
    :pswitch_62
    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move/from16 v35, v20

    move-object/from16 v36, v23

    const/4 v15, 0x2

    move-object v14, v7

    move v13, v9

    move-object/from16 v9, v26

    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v26    # "varAttributes":[I
    .local v9, "varAttributes":[I
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    add-int/lit8 v5, v5, 0x1

    .line 2076
    aput-object v11, v3, v5

    .line 2077
    iget v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    invoke-static {v12, v0}, Lorg/mozilla/javascript/Interpreter;->getInt([BI)I

    move-result v0

    int-to-double v6, v0

    aput-wide v6, v4, v5

    .line 2078
    iget v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    add-int/2addr v0, v10

    iput v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    .line 2079
    move-object/from16 v15, p2

    move-object/from16 v26, v9

    move-object v6, v12

    move-object v7, v14

    move/from16 v13, v31

    move/from16 v14, v33

    move-object/from16 v10, v36

    goto/16 :goto_5

    .line 2358
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v6    # "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v26    # "varAttributes":[I
    :pswitch_63
    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move/from16 v35, v20

    move-object/from16 v36, v23

    const/4 v15, 0x2

    move-object v14, v7

    move v13, v9

    move-object/from16 v9, v26

    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v26    # "varAttributes":[I
    .local v9, "varAttributes":[I
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    iget-object v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget-object v0, v0, Lorg/mozilla/javascript/InterpreterData;->literalIds:[Ljava/lang/Object;

    aget-object v0, v0, v8

    check-cast v0, [Ljava/lang/Object;

    .line 2359
    .local v0, "ids":[Ljava/lang/Object;
    iget v6, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    aget-byte v6, v12, v6

    if-eqz v6, :cond_42

    move/from16 v6, v31

    goto :goto_15

    :cond_42
    const/4 v6, 0x0

    .line 2360
    .local v6, "copyArray":Z
    :goto_15
    iget v7, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    add-int/lit8 v7, v7, 0x1

    iput v7, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    .line 2361
    add-int/lit8 v5, v5, 0x1

    .line 2362
    iget-object v7, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    invoke-virtual {v1, v7}, Lorg/mozilla/javascript/Context;->newObject(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v7

    aput-object v7, v3, v5

    .line 2363
    add-int/lit8 v5, v5, 0x1

    .line 2364
    nop

    .line 2365
    if-eqz v6, :cond_43

    array-length v7, v0

    invoke-static {v0, v7}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v7

    goto :goto_16

    :cond_43
    move-object v7, v0

    :goto_16
    aput-object v7, v3, v5

    .line 2366
    add-int/lit8 v5, v5, 0x1

    .line 2367
    array-length v7, v0

    new-array v7, v7, [I

    aput-object v7, v3, v5

    .line 2368
    add-int/lit8 v5, v5, 0x1

    .line 2369
    array-length v7, v0

    new-array v7, v7, [Ljava/lang/Object;

    aput-object v7, v3, v5

    .line 2370
    aput-wide v21, v4, v5

    .line 2371
    move-object/from16 v15, p2

    move-object/from16 v26, v9

    move-object v6, v12

    move-object v7, v14

    move/from16 v13, v31

    move/from16 v14, v33

    move-object/from16 v10, v36

    goto/16 :goto_5

    .line 2375
    .end local v0    # "ids":[Ljava/lang/Object;
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v6, "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v26    # "varAttributes":[I
    :pswitch_64
    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move/from16 v35, v20

    move-object/from16 v36, v23

    const/4 v15, 0x2

    move-object v14, v7

    move v13, v9

    move-object/from16 v9, v26

    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v26    # "varAttributes":[I
    .local v9, "varAttributes":[I
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    add-int/lit8 v5, v5, 0x1

    .line 2376
    new-array v0, v8, [I

    aput-object v0, v3, v5

    .line 2377
    add-int/lit8 v5, v5, 0x1

    .line 2378
    new-array v0, v8, [Ljava/lang/Object;

    aput-object v0, v3, v5

    .line 2379
    aput-wide v21, v4, v5

    .line 2380
    move-object/from16 v15, p2

    move-object/from16 v26, v9

    move-object v6, v12

    move-object v7, v14

    move/from16 v13, v31

    move/from16 v14, v33

    move-object/from16 v10, v36

    goto/16 :goto_5

    .line 2383
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v6    # "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v26    # "varAttributes":[I
    :pswitch_65
    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move/from16 v35, v20

    move-object/from16 v36, v23

    const/4 v15, 0x2

    move-object v14, v7

    move v13, v9

    move-object/from16 v9, v26

    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v26    # "varAttributes":[I
    .local v9, "varAttributes":[I
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    aget-object v0, v3, v5

    .line 2384
    .local v0, "value":Ljava/lang/Object;
    if-ne v0, v11, :cond_44

    .line 2385
    aget-wide v6, v4, v5

    invoke-static {v6, v7}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v6

    move-object v0, v6

    .line 2386
    :cond_44
    add-int/lit8 v5, v5, -0x1

    .line 2387
    aget-wide v6, v4, v5

    double-to-int v6, v6

    .line 2388
    .local v6, "i":I
    aget-object v7, v3, v5

    check-cast v7, [Ljava/lang/Object;

    aput-object v0, v7, v6

    .line 2389
    add-int/lit8 v7, v6, 0x1

    move-object/from16 v21, v3

    move-object/from16 v27, v4

    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .restart local v21    # "stack":[Ljava/lang/Object;
    .restart local v27    # "sDbl":[D
    int-to-double v3, v7

    aput-wide v3, v27, v5

    .line 2390
    move-object/from16 v15, p2

    move-object/from16 v26, v9

    move-object v6, v12

    move-object v7, v14

    move-object/from16 v3, v21

    move-object/from16 v4, v27

    move/from16 v13, v31

    move/from16 v14, v33

    move-object/from16 v10, v36

    goto/16 :goto_5

    .line 2337
    .end local v0    # "value":Ljava/lang/Object;
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v21    # "stack":[Ljava/lang/Object;
    .end local v27    # "sDbl":[D
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .local v6, "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v26    # "varAttributes":[I
    :pswitch_66
    move-object/from16 v21, v3

    move-object/from16 v27, v4

    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move/from16 v35, v20

    move-object/from16 v36, v23

    const/4 v15, 0x2

    move-object v14, v7

    move v13, v9

    move-object/from16 v9, v26

    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v26    # "varAttributes":[I
    .local v9, "varAttributes":[I
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v21    # "stack":[Ljava/lang/Object;
    .restart local v27    # "sDbl":[D
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    aget-object v0, v21, v5

    check-cast v0, Lorg/mozilla/javascript/InterpretedFunction;

    .line 2338
    .local v0, "fun":Lorg/mozilla/javascript/InterpretedFunction;
    add-int/lit8 v3, v5, -0x4

    aget-object v3, v21, v3

    check-cast v3, Lorg/mozilla/javascript/Scriptable;

    .line 2339
    .local v3, "homeObject":Lorg/mozilla/javascript/Scriptable;
    invoke-virtual {v0, v3}, Lorg/mozilla/javascript/InterpretedFunction;->setHomeObject(Lorg/mozilla/javascript/Scriptable;)V

    .line 2340
    move-object/from16 v26, v9

    move-object/from16 v22, v27

    move-object/from16 v9, p2

    goto/16 :goto_1e

    .line 2440
    .end local v0    # "fun":Lorg/mozilla/javascript/InterpretedFunction;
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v21    # "stack":[Ljava/lang/Object;
    .end local v27    # "sDbl":[D
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v3, "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .restart local v6    # "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v26    # "varAttributes":[I
    :pswitch_67
    move-object/from16 v21, v3

    move-object/from16 v27, v4

    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move/from16 v35, v20

    move-object/from16 v36, v23

    const/4 v15, 0x2

    move-object v14, v7

    move v13, v9

    move-object/from16 v9, v26

    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v26    # "varAttributes":[I
    .local v9, "varAttributes":[I
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v21    # "stack":[Ljava/lang/Object;
    .restart local v27    # "sDbl":[D
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    aget-object v0, v21, v5

    check-cast v0, [Ljava/lang/Object;

    .line 2441
    .local v0, "data":[Ljava/lang/Object;
    add-int/lit8 v5, v5, -0x1

    .line 2442
    aget-object v3, v21, v5

    check-cast v3, [I

    .line 2445
    .local v3, "getterSetters":[I
    const/4 v4, 0x0

    .line 2446
    .local v4, "skipIndexces":[I
    const/16 v6, -0x26

    if-ne v13, v6, :cond_45

    .line 2447
    iget-object v6, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget-object v6, v6, Lorg/mozilla/javascript/InterpreterData;->literalIds:[Ljava/lang/Object;

    aget-object v6, v6, v8

    check-cast v6, [I

    move-object v4, v6

    .line 2449
    :cond_45
    iget-object v6, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    .line 2450
    invoke-static {v0, v4, v1, v6}, Lorg/mozilla/javascript/ScriptRuntime;->newArrayLiteral([Ljava/lang/Object;[ILorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v6

    .line 2453
    .local v6, "val":Ljava/lang/Object;
    aput-object v6, v21, v5

    .line 2454
    move-object/from16 v15, p2

    move-object/from16 v26, v9

    move-object v6, v12

    move-object v7, v14

    move-object/from16 v3, v21

    move-object/from16 v4, v27

    move/from16 v13, v31

    move/from16 v14, v33

    move-object/from16 v10, v36

    goto/16 :goto_5

    .line 2518
    .end local v0    # "data":[Ljava/lang/Object;
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v21    # "stack":[Ljava/lang/Object;
    .end local v27    # "sDbl":[D
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v3, "stack":[Ljava/lang/Object;
    .local v4, "sDbl":[D
    .local v6, "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v26    # "varAttributes":[I
    :pswitch_68
    move-object/from16 v21, v3

    move-object/from16 v27, v4

    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move/from16 v35, v20

    move-object/from16 v36, v23

    const/4 v15, 0x2

    move-object v14, v7

    move v13, v9

    move-object/from16 v9, v26

    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v26    # "varAttributes":[I
    .local v9, "varAttributes":[I
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v21    # "stack":[Ljava/lang/Object;
    .restart local v27    # "sDbl":[D
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    const/4 v8, 0x0

    .line 2519
    move-object/from16 v15, p2

    move/from16 v13, v31

    move/from16 v14, v33

    move-object/from16 v10, v36

    goto/16 :goto_5

    .line 2521
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v21    # "stack":[Ljava/lang/Object;
    .end local v27    # "sDbl":[D
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .restart local v6    # "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v26    # "varAttributes":[I
    :pswitch_69
    move-object/from16 v21, v3

    move-object/from16 v27, v4

    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move/from16 v35, v20

    move-object/from16 v36, v23

    const/4 v15, 0x2

    move-object v14, v7

    move v13, v9

    move-object/from16 v9, v26

    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v26    # "varAttributes":[I
    .local v9, "varAttributes":[I
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v21    # "stack":[Ljava/lang/Object;
    .restart local v27    # "sDbl":[D
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    const/4 v8, 0x1

    .line 2522
    move-object/from16 v15, p2

    move/from16 v13, v31

    move/from16 v14, v33

    move-object/from16 v10, v36

    goto/16 :goto_5

    .line 2524
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v21    # "stack":[Ljava/lang/Object;
    .end local v27    # "sDbl":[D
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .restart local v6    # "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v26    # "varAttributes":[I
    :pswitch_6a
    move-object/from16 v21, v3

    move-object/from16 v27, v4

    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move/from16 v35, v20

    move-object/from16 v36, v23

    const/4 v15, 0x2

    move-object v14, v7

    move v13, v9

    move-object/from16 v9, v26

    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v26    # "varAttributes":[I
    .local v9, "varAttributes":[I
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v21    # "stack":[Ljava/lang/Object;
    .restart local v27    # "sDbl":[D
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    const/4 v8, 0x2

    .line 2525
    move-object/from16 v15, p2

    move/from16 v13, v31

    move/from16 v14, v33

    move-object/from16 v10, v36

    goto/16 :goto_5

    .line 2527
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v21    # "stack":[Ljava/lang/Object;
    .end local v27    # "sDbl":[D
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .restart local v6    # "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v26    # "varAttributes":[I
    :pswitch_6b
    move-object/from16 v21, v3

    move-object/from16 v27, v4

    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move/from16 v35, v20

    move-object/from16 v36, v23

    const/4 v15, 0x2

    move-object v14, v7

    move v13, v9

    move-object/from16 v9, v26

    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v26    # "varAttributes":[I
    .local v9, "varAttributes":[I
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v21    # "stack":[Ljava/lang/Object;
    .restart local v27    # "sDbl":[D
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    const/4 v8, 0x3

    .line 2528
    move-object/from16 v15, p2

    move/from16 v13, v31

    move/from16 v14, v33

    move-object/from16 v10, v36

    goto/16 :goto_5

    .line 2530
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v21    # "stack":[Ljava/lang/Object;
    .end local v27    # "sDbl":[D
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .restart local v6    # "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v26    # "varAttributes":[I
    :pswitch_6c
    move-object/from16 v21, v3

    move-object/from16 v27, v4

    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move/from16 v35, v20

    move-object/from16 v36, v23

    const/4 v15, 0x2

    move-object v14, v7

    move v13, v9

    move-object/from16 v9, v26

    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v26    # "varAttributes":[I
    .local v9, "varAttributes":[I
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v21    # "stack":[Ljava/lang/Object;
    .restart local v27    # "sDbl":[D
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    const/4 v8, 0x4

    .line 2531
    move-object/from16 v15, p2

    move/from16 v13, v31

    move/from16 v14, v33

    move-object/from16 v10, v36

    goto/16 :goto_5

    .line 2533
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v21    # "stack":[Ljava/lang/Object;
    .end local v27    # "sDbl":[D
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .restart local v6    # "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v26    # "varAttributes":[I
    :pswitch_6d
    move-object/from16 v21, v3

    move-object/from16 v27, v4

    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move/from16 v35, v20

    move-object/from16 v36, v23

    const/4 v15, 0x2

    move-object v14, v7

    move v13, v9

    move-object/from16 v9, v26

    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v26    # "varAttributes":[I
    .local v9, "varAttributes":[I
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v21    # "stack":[Ljava/lang/Object;
    .restart local v27    # "sDbl":[D
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    const/4 v8, 0x5

    .line 2534
    move-object/from16 v15, p2

    move/from16 v13, v31

    move/from16 v14, v33

    move-object/from16 v10, v36

    goto/16 :goto_5

    .line 2536
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v21    # "stack":[Ljava/lang/Object;
    .end local v27    # "sDbl":[D
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .restart local v6    # "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v26    # "varAttributes":[I
    :pswitch_6e
    move-object/from16 v21, v3

    move-object/from16 v27, v4

    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move/from16 v35, v20

    move-object/from16 v36, v23

    const/4 v15, 0x2

    move-object v14, v7

    move v13, v9

    move-object/from16 v9, v26

    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v26    # "varAttributes":[I
    .local v9, "varAttributes":[I
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v21    # "stack":[Ljava/lang/Object;
    .restart local v27    # "sDbl":[D
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    iget v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    aget-byte v0, v12, v0

    and-int/lit16 v8, v0, 0xff

    .line 2537
    iget v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    add-int/lit8 v0, v0, 0x1

    iput v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    .line 2538
    move-object/from16 v15, p2

    move-object/from16 v26, v9

    move-object v6, v12

    move-object v7, v14

    move-object/from16 v3, v21

    move-object/from16 v4, v27

    move/from16 v13, v31

    move/from16 v14, v33

    move-object/from16 v10, v36

    goto/16 :goto_5

    .line 2540
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v21    # "stack":[Ljava/lang/Object;
    .end local v27    # "sDbl":[D
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .restart local v6    # "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v26    # "varAttributes":[I
    :pswitch_6f
    move-object/from16 v21, v3

    move-object/from16 v27, v4

    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move/from16 v35, v20

    move-object/from16 v36, v23

    const/4 v15, 0x2

    move-object v14, v7

    move v13, v9

    move-object/from16 v9, v26

    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v26    # "varAttributes":[I
    .local v9, "varAttributes":[I
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v21    # "stack":[Ljava/lang/Object;
    .restart local v27    # "sDbl":[D
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    iget v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    invoke-static {v12, v0}, Lorg/mozilla/javascript/Interpreter;->getIndex([BI)I

    move-result v0

    move v8, v0

    .line 2541
    iget v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    add-int/2addr v0, v15

    iput v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    .line 2542
    move-object/from16 v15, p2

    move-object/from16 v26, v9

    move-object v6, v12

    move-object v7, v14

    move-object/from16 v3, v21

    move-object/from16 v4, v27

    move/from16 v13, v31

    move/from16 v14, v33

    move-object/from16 v10, v36

    goto/16 :goto_5

    .line 2544
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v21    # "stack":[Ljava/lang/Object;
    .end local v27    # "sDbl":[D
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .restart local v6    # "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v26    # "varAttributes":[I
    :pswitch_70
    move-object/from16 v21, v3

    move-object/from16 v27, v4

    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move/from16 v35, v20

    move-object/from16 v36, v23

    const/4 v15, 0x2

    move-object v14, v7

    move v13, v9

    move-object/from16 v9, v26

    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v26    # "varAttributes":[I
    .local v9, "varAttributes":[I
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v21    # "stack":[Ljava/lang/Object;
    .restart local v27    # "sDbl":[D
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    iget v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    invoke-static {v12, v0}, Lorg/mozilla/javascript/Interpreter;->getInt([BI)I

    move-result v0

    move v8, v0

    .line 2545
    iget v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    add-int/2addr v0, v10

    iput v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    .line 2546
    move-object/from16 v15, p2

    move-object/from16 v26, v9

    move-object v6, v12

    move-object v7, v14

    move-object/from16 v3, v21

    move-object/from16 v4, v27

    move/from16 v13, v31

    move/from16 v14, v33

    move-object/from16 v10, v36

    goto/16 :goto_5

    .line 2548
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v21    # "stack":[Ljava/lang/Object;
    .end local v27    # "sDbl":[D
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .restart local v6    # "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v26    # "varAttributes":[I
    :pswitch_71
    move-object/from16 v21, v3

    move-object/from16 v27, v4

    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move/from16 v35, v20

    move-object/from16 v36, v23

    const/4 v15, 0x2

    move-object v14, v7

    move v13, v9

    move-object/from16 v9, v26

    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v26    # "varAttributes":[I
    .local v9, "varAttributes":[I
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v21    # "stack":[Ljava/lang/Object;
    .restart local v27    # "sDbl":[D
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    const/16 v32, 0x0

    aget-object v0, v28, v32

    move-object v7, v0

    .line 2549
    .end local v14    # "stringReg":Ljava/lang/String;
    .restart local v7    # "stringReg":Ljava/lang/String;
    move-object/from16 v15, p2

    move-object/from16 v26, v9

    move-object v6, v12

    move-object/from16 v3, v21

    move-object/from16 v4, v27

    move/from16 v13, v31

    move/from16 v14, v33

    move-object/from16 v10, v36

    goto/16 :goto_5

    .line 2551
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v21    # "stack":[Ljava/lang/Object;
    .end local v27    # "sDbl":[D
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .restart local v6    # "iCode":[B
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v26    # "varAttributes":[I
    :pswitch_72
    move-object/from16 v21, v3

    move-object/from16 v27, v4

    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move/from16 v35, v20

    move-object/from16 v36, v23

    const/4 v15, 0x2

    move-object v14, v7

    move v13, v9

    move-object/from16 v9, v26

    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v26    # "varAttributes":[I
    .local v9, "varAttributes":[I
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v21    # "stack":[Ljava/lang/Object;
    .restart local v27    # "sDbl":[D
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    aget-object v0, v28, v31

    move-object v7, v0

    .line 2552
    .end local v14    # "stringReg":Ljava/lang/String;
    .restart local v7    # "stringReg":Ljava/lang/String;
    move-object/from16 v15, p2

    move-object/from16 v26, v9

    move-object v6, v12

    move-object/from16 v3, v21

    move-object/from16 v4, v27

    move/from16 v13, v31

    move/from16 v14, v33

    move-object/from16 v10, v36

    goto/16 :goto_5

    .line 2554
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v21    # "stack":[Ljava/lang/Object;
    .end local v27    # "sDbl":[D
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .restart local v6    # "iCode":[B
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v26    # "varAttributes":[I
    :pswitch_73
    move-object/from16 v21, v3

    move-object/from16 v27, v4

    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move/from16 v35, v20

    move-object/from16 v36, v23

    const/4 v15, 0x2

    move-object v14, v7

    move v13, v9

    move-object/from16 v9, v26

    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v26    # "varAttributes":[I
    .local v9, "varAttributes":[I
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v21    # "stack":[Ljava/lang/Object;
    .restart local v27    # "sDbl":[D
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    aget-object v0, v28, v15

    move-object v7, v0

    .line 2555
    .end local v14    # "stringReg":Ljava/lang/String;
    .restart local v7    # "stringReg":Ljava/lang/String;
    move-object/from16 v15, p2

    move-object/from16 v26, v9

    move-object v6, v12

    move-object/from16 v3, v21

    move-object/from16 v4, v27

    move/from16 v13, v31

    move/from16 v14, v33

    move-object/from16 v10, v36

    goto/16 :goto_5

    .line 2557
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v21    # "stack":[Ljava/lang/Object;
    .end local v27    # "sDbl":[D
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .restart local v6    # "iCode":[B
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v26    # "varAttributes":[I
    :pswitch_74
    move-object/from16 v21, v3

    move-object/from16 v27, v4

    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move/from16 v35, v20

    move-object/from16 v36, v23

    const/4 v15, 0x2

    move-object v14, v7

    move v13, v9

    move-object/from16 v9, v26

    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v26    # "varAttributes":[I
    .local v9, "varAttributes":[I
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v21    # "stack":[Ljava/lang/Object;
    .restart local v27    # "sDbl":[D
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    aget-object v0, v28, v0

    move-object v7, v0

    .line 2558
    .end local v14    # "stringReg":Ljava/lang/String;
    .restart local v7    # "stringReg":Ljava/lang/String;
    move-object/from16 v15, p2

    move-object/from16 v26, v9

    move-object v6, v12

    move-object/from16 v3, v21

    move-object/from16 v4, v27

    move/from16 v13, v31

    move/from16 v14, v33

    move-object/from16 v10, v36

    goto/16 :goto_5

    .line 2560
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v21    # "stack":[Ljava/lang/Object;
    .end local v27    # "sDbl":[D
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .restart local v6    # "iCode":[B
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v26    # "varAttributes":[I
    :pswitch_75
    move-object/from16 v21, v3

    move-object/from16 v27, v4

    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move/from16 v35, v20

    move-object/from16 v36, v23

    const/4 v15, 0x2

    move-object v14, v7

    move v13, v9

    move-object/from16 v9, v26

    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v26    # "varAttributes":[I
    .local v9, "varAttributes":[I
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v21    # "stack":[Ljava/lang/Object;
    .restart local v27    # "sDbl":[D
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    iget v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    aget-byte v0, v12, v0

    and-int/lit16 v0, v0, 0xff

    aget-object v0, v28, v0
    :try_end_2c
    .catchall {:try_start_2c .. :try_end_2c} :catchall_22

    move-object v7, v0

    .line 2561
    .end local v14    # "stringReg":Ljava/lang/String;
    .restart local v7    # "stringReg":Ljava/lang/String;
    :try_start_2d
    iget v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    add-int/lit8 v0, v0, 0x1

    iput v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I
    :try_end_2d
    .catchall {:try_start_2d .. :try_end_2d} :catchall_1f

    .line 2562
    move-object/from16 v15, p2

    move-object/from16 v26, v9

    move-object v6, v12

    move-object/from16 v3, v21

    move-object/from16 v4, v27

    move/from16 v13, v31

    move/from16 v14, v33

    move-object/from16 v10, v36

    goto/16 :goto_5

    .line 2564
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v21    # "stack":[Ljava/lang/Object;
    .end local v27    # "sDbl":[D
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .restart local v6    # "iCode":[B
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v26    # "varAttributes":[I
    :pswitch_76
    move-object/from16 v21, v3

    move-object/from16 v27, v4

    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move/from16 v35, v20

    move-object/from16 v36, v23

    const/4 v15, 0x2

    move-object v14, v7

    move v13, v9

    move-object/from16 v9, v26

    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v26    # "varAttributes":[I
    .local v9, "varAttributes":[I
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v21    # "stack":[Ljava/lang/Object;
    .restart local v27    # "sDbl":[D
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :try_start_2e
    iget v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    invoke-static {v12, v0}, Lorg/mozilla/javascript/Interpreter;->getIndex([BI)I

    move-result v0

    aget-object v0, v28, v0
    :try_end_2e
    .catchall {:try_start_2e .. :try_end_2e} :catchall_22

    move-object v7, v0

    .line 2565
    .end local v14    # "stringReg":Ljava/lang/String;
    .restart local v7    # "stringReg":Ljava/lang/String;
    :try_start_2f
    iget v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    add-int/2addr v0, v15

    iput v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I
    :try_end_2f
    .catchall {:try_start_2f .. :try_end_2f} :catchall_1f

    .line 2566
    move-object/from16 v15, p2

    move-object/from16 v26, v9

    move-object v6, v12

    move-object/from16 v3, v21

    move-object/from16 v4, v27

    move/from16 v13, v31

    move/from16 v14, v33

    move-object/from16 v10, v36

    goto/16 :goto_5

    .line 2568
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v21    # "stack":[Ljava/lang/Object;
    .end local v27    # "sDbl":[D
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .restart local v6    # "iCode":[B
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v26    # "varAttributes":[I
    :pswitch_77
    move-object/from16 v21, v3

    move-object/from16 v27, v4

    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move/from16 v35, v20

    move-object/from16 v36, v23

    const/4 v15, 0x2

    move-object v14, v7

    move v13, v9

    move-object/from16 v9, v26

    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v26    # "varAttributes":[I
    .local v9, "varAttributes":[I
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v21    # "stack":[Ljava/lang/Object;
    .restart local v27    # "sDbl":[D
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :try_start_30
    iget v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    invoke-static {v12, v0}, Lorg/mozilla/javascript/Interpreter;->getInt([BI)I

    move-result v0

    aget-object v0, v28, v0
    :try_end_30
    .catchall {:try_start_30 .. :try_end_30} :catchall_22

    move-object v7, v0

    .line 2569
    .end local v14    # "stringReg":Ljava/lang/String;
    .restart local v7    # "stringReg":Ljava/lang/String;
    :try_start_31
    iget v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    add-int/2addr v0, v10

    iput v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I
    :try_end_31
    .catchall {:try_start_31 .. :try_end_31} :catchall_1f

    .line 2570
    move-object/from16 v15, p2

    move-object/from16 v26, v9

    move-object v6, v12

    move-object/from16 v3, v21

    move-object/from16 v4, v27

    move/from16 v13, v31

    move/from16 v14, v33

    move-object/from16 v10, v36

    goto/16 :goto_5

    .line 2635
    .end local v5    # "stackTop":I
    .end local v9    # "varAttributes":[I
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v21    # "stack":[Ljava/lang/Object;
    .end local v24    # "vars":[Ljava/lang/Object;
    .end local v25    # "varDbls":[D
    .end local v27    # "sDbl":[D
    .end local v28    # "strings":[Ljava/lang/String;
    .end local v29    # "bigInts":[Ljava/math/BigInteger;
    :catchall_1f
    move-exception v0

    move-object/from16 v9, p2

    move-object v3, v7

    move v5, v8

    move-object/from16 v4, v30

    const/16 v32, 0x0

    move-object v7, v2

    move/from16 v2, v35

    goto/16 :goto_23

    .line 2128
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .restart local v5    # "stackTop":I
    .restart local v6    # "iCode":[B
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v24    # "vars":[Ljava/lang/Object;
    .restart local v25    # "varDbls":[D
    .restart local v26    # "varAttributes":[I
    .restart local v28    # "strings":[Ljava/lang/String;
    .restart local v29    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_78
    move-object/from16 v21, v3

    move-object/from16 v27, v4

    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move/from16 v35, v20

    move-object/from16 v36, v23

    const/4 v15, 0x2

    move-object v14, v7

    move v13, v9

    move-object/from16 v9, v26

    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v26    # "varAttributes":[I
    .local v9, "varAttributes":[I
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v21    # "stack":[Ljava/lang/Object;
    .restart local v27    # "sDbl":[D
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :try_start_32
    iget v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    add-int/lit8 v3, v0, 0x1

    iput v3, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    aget-byte v0, v12, v0
    :try_end_32
    .catchall {:try_start_32 .. :try_end_32} :catchall_22

    move v8, v0

    move/from16 v26, v8

    .line 2131
    .end local v8    # "indexReg":I
    .local v26, "indexReg":I
    :goto_17
    nop

    .line 2132
    move-object/from16 v20, v2

    move/from16 v23, v5

    move-object/from16 v22, v27

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v5    # "stackTop":I
    .end local v27    # "sDbl":[D
    .local v20, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v22    # "sDbl":[D
    .local v23, "stackTop":I
    :try_start_33
    invoke-static/range {v20 .. v26}, Lorg/mozilla/javascript/Interpreter;->doGetVar(Lorg/mozilla/javascript/Interpreter$CallFrame;[Ljava/lang/Object;[DI[Ljava/lang/Object;[DI)I

    move-result v0
    :try_end_33
    .catchall {:try_start_33 .. :try_end_33} :catchall_20

    move-object/from16 v3, v21

    move-object/from16 v4, v22

    .end local v20    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v21    # "stack":[Ljava/lang/Object;
    .end local v22    # "sDbl":[D
    .end local v23    # "stackTop":I
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .restart local v5    # "stackTop":I
    move v5, v0

    .line 2135
    move-object/from16 v15, p2

    move-object v6, v12

    move-object v7, v14

    move/from16 v8, v26

    move/from16 v13, v31

    move/from16 v14, v33

    move-object/from16 v10, v36

    move-object/from16 v26, v9

    goto/16 :goto_5

    .line 2635
    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v5    # "stackTop":I
    .end local v9    # "varAttributes":[I
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v24    # "vars":[Ljava/lang/Object;
    .end local v25    # "varDbls":[D
    .end local v28    # "strings":[Ljava/lang/String;
    .end local v29    # "bigInts":[Ljava/math/BigInteger;
    .restart local v20    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    :catchall_20
    move-exception v0

    move-object/from16 v2, v20

    move-object/from16 v9, p2

    move-object v7, v2

    move-object v3, v14

    move/from16 v5, v26

    move-object/from16 v4, v30

    move/from16 v2, v35

    const/16 v32, 0x0

    .end local v20    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    goto/16 :goto_23

    .line 2113
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .restart local v5    # "stackTop":I
    .restart local v6    # "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .restart local v8    # "indexReg":I
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v24    # "vars":[Ljava/lang/Object;
    .restart local v25    # "varDbls":[D
    .local v26, "varAttributes":[I
    .restart local v28    # "strings":[Ljava/lang/String;
    .restart local v29    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_79
    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move/from16 v35, v20

    move-object/from16 v36, v23

    const/4 v15, 0x2

    move-object v14, v7

    move v13, v9

    move-object/from16 v9, v26

    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v26    # "varAttributes":[I
    .local v9, "varAttributes":[I
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :try_start_34
    iget v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    add-int/lit8 v6, v0, 0x1

    iput v6, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    aget-byte v0, v12, v0
    :try_end_34
    .catchall {:try_start_34 .. :try_end_34} :catchall_22

    move v8, v0

    move/from16 v27, v8

    .line 2116
    .end local v8    # "indexReg":I
    .local v27, "indexReg":I
    :goto_18
    nop

    .line 2117
    move-object/from16 v20, v2

    move-object/from16 v21, v3

    move-object/from16 v22, v4

    move/from16 v23, v5

    move-object/from16 v26, v9

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v5    # "stackTop":I
    .end local v9    # "varAttributes":[I
    .restart local v20    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v21    # "stack":[Ljava/lang/Object;
    .restart local v22    # "sDbl":[D
    .restart local v23    # "stackTop":I
    .restart local v26    # "varAttributes":[I
    :try_start_35
    invoke-static/range {v20 .. v27}, Lorg/mozilla/javascript/Interpreter;->doSetVar(Lorg/mozilla/javascript/Interpreter$CallFrame;[Ljava/lang/Object;[DI[Ljava/lang/Object;[D[II)I

    move-result v0
    :try_end_35
    .catchall {:try_start_35 .. :try_end_35} :catchall_21

    .end local v20    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v21    # "stack":[Ljava/lang/Object;
    .end local v22    # "sDbl":[D
    .end local v23    # "stackTop":I
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .restart local v5    # "stackTop":I
    move v5, v0

    .line 2126
    move-object/from16 v15, p2

    move-object v6, v12

    move-object v7, v14

    move/from16 v8, v27

    move/from16 v13, v31

    move/from16 v14, v33

    move-object/from16 v10, v36

    goto/16 :goto_5

    .line 2635
    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v5    # "stackTop":I
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v24    # "vars":[Ljava/lang/Object;
    .end local v25    # "varDbls":[D
    .end local v26    # "varAttributes":[I
    .end local v28    # "strings":[Ljava/lang/String;
    .end local v29    # "bigInts":[Ljava/math/BigInteger;
    .restart local v20    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    :catchall_21
    move-exception v0

    move-object/from16 v2, v20

    move-object/from16 v9, p2

    move-object v7, v2

    move-object v3, v14

    move/from16 v5, v27

    move-object/from16 v4, v30

    move/from16 v2, v35

    const/16 v32, 0x0

    .end local v20    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    goto/16 :goto_23

    .line 2197
    .end local v27    # "indexReg":I
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .restart local v5    # "stackTop":I
    .restart local v6    # "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .restart local v8    # "indexReg":I
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v24    # "vars":[Ljava/lang/Object;
    .restart local v25    # "varDbls":[D
    .restart local v26    # "varAttributes":[I
    .restart local v28    # "strings":[Ljava/lang/String;
    .restart local v29    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_7a
    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move/from16 v35, v20

    move-object/from16 v36, v23

    const/4 v15, 0x2

    move-object v14, v7

    move v13, v9

    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v9    # "op":I
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    add-int/lit8 v5, v5, 0x1

    :try_start_36
    sget-object v0, Lorg/mozilla/javascript/Interpreter;->undefined:Ljava/lang/Object;

    aput-object v0, v3, v5

    .line 2198
    move-object/from16 v15, p2

    move-object v6, v12

    move-object v7, v14

    move/from16 v13, v31

    move/from16 v14, v33

    move-object/from16 v10, v36

    goto/16 :goto_5

    .line 2152
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v6    # "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .restart local v9    # "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :pswitch_7b
    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move/from16 v35, v20

    move-object/from16 v36, v23

    const/4 v15, 0x2

    move-object v14, v7

    move v13, v9

    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v9    # "op":I
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    add-int/lit8 v5, v5, 0x1

    .line 2153
    const/16 v32, 0x0

    invoke-static/range {v32 .. v32}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v3, v5

    .line 2154
    move-object/from16 v15, p2

    move-object v6, v12

    move-object v7, v14

    move/from16 v13, v31

    move/from16 v14, v33

    move-object/from16 v10, v36

    goto/16 :goto_5

    .line 2156
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v6    # "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .restart local v9    # "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :pswitch_7c
    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move/from16 v35, v20

    move-object/from16 v36, v23

    const/4 v15, 0x2

    move-object v14, v7

    move v13, v9

    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v9    # "op":I
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    add-int/lit8 v5, v5, 0x1

    .line 2157
    invoke-static/range {v31 .. v31}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v3, v5

    .line 2158
    move-object/from16 v15, p2

    move-object v6, v12

    move-object v7, v14

    move/from16 v13, v31

    move/from16 v14, v33

    move-object/from16 v10, v36

    goto/16 :goto_5

    .line 2458
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v6    # "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .restart local v9    # "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :pswitch_7d
    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move/from16 v35, v20

    move-object/from16 v36, v23

    const/4 v15, 0x2

    move-object v14, v7

    move v13, v9

    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v9    # "op":I
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    aget-object v0, v3, v5

    .line 2459
    .local v0, "lhs":Ljava/lang/Object;
    if-ne v0, v11, :cond_46

    .line 2460
    aget-wide v6, v4, v5

    invoke-static {v6, v7}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v6

    move-object v0, v6

    .line 2461
    :cond_46
    add-int/lit8 v5, v5, -0x1

    .line 2462
    iget-object v6, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    invoke-static {v0, v6}, Lorg/mozilla/javascript/ScriptRuntime;->enterDotQuery(Ljava/lang/Object;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v6

    iput-object v6, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    .line 2463
    move-object/from16 v15, p2

    move-object v6, v12

    move-object v7, v14

    move/from16 v13, v31

    move/from16 v14, v33

    move-object/from16 v10, v36

    goto/16 :goto_5

    .line 2467
    .end local v0    # "lhs":Ljava/lang/Object;
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v6    # "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .restart local v9    # "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :pswitch_7e
    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move/from16 v35, v20

    move-object/from16 v36, v23

    const/4 v15, 0x2

    move-object v14, v7

    move v13, v9

    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v9    # "op":I
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    invoke-static {v2, v5}, Lorg/mozilla/javascript/Interpreter;->stack_boolean(Lorg/mozilla/javascript/Interpreter$CallFrame;I)Z

    move-result v0

    .line 2468
    .local v0, "valBln":Z
    iget-object v6, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    invoke-static {v0, v6}, Lorg/mozilla/javascript/ScriptRuntime;->updateDotQuery(ZLorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v6

    .line 2469
    .local v6, "x":Ljava/lang/Object;
    if-eqz v6, :cond_47

    .line 2470
    aput-object v6, v3, v5

    .line 2471
    iget-object v7, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    invoke-static {v7}, Lorg/mozilla/javascript/ScriptRuntime;->leaveDotQuery(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v7

    iput-object v7, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    .line 2472
    iget v7, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    add-int/2addr v7, v15

    iput v7, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    .line 2473
    move-object/from16 v9, p2

    move-object/from16 v21, v3

    move-object/from16 v22, v4

    goto/16 :goto_1e

    .line 2476
    :cond_47
    add-int/lit8 v5, v5, -0x1

    .line 2477
    move-object/from16 v9, p2

    move-object/from16 v21, v3

    move-object/from16 v22, v4

    const/16 v32, 0x0

    goto/16 :goto_1f

    .line 1844
    .end local v0    # "valBln":Z
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v6, "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .restart local v9    # "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :pswitch_7f
    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move/from16 v35, v20

    move-object/from16 v36, v23

    const/4 v15, 0x2

    move-object v14, v7

    move v13, v9

    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v9    # "op":I
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    iget v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->localShift:I

    add-int/2addr v8, v0

    .line 1845
    aput-object v36, v3, v8

    .line 1846
    move-object/from16 v15, p2

    move-object v6, v12

    move-object v7, v14

    move/from16 v13, v31

    move/from16 v14, v33

    move-object/from16 v10, v36

    goto/16 :goto_5

    .line 2394
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v6    # "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .restart local v9    # "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :pswitch_80
    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move/from16 v35, v20

    move-object/from16 v36, v23

    const/4 v15, 0x2

    move-object v14, v7

    move v13, v9

    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v9    # "op":I
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    aget-object v0, v3, v5

    .line 2395
    .local v0, "value":Ljava/lang/Object;
    add-int/lit8 v5, v5, -0x1

    .line 2396
    aget-wide v6, v4, v5

    double-to-int v6, v6

    .line 2397
    .local v6, "i":I
    aget-object v7, v3, v5

    check-cast v7, [Ljava/lang/Object;

    aput-object v0, v7, v6

    .line 2398
    add-int/lit8 v7, v5, -0x1

    aget-object v7, v3, v7

    check-cast v7, [I

    const/4 v9, -0x1

    aput v9, v7, v6

    .line 2399
    add-int/lit8 v7, v6, 0x1

    int-to-double v9, v7

    aput-wide v9, v4, v5

    .line 2400
    move-object/from16 v15, p2

    move-object v6, v12

    move-object v7, v14

    move/from16 v13, v31

    move/from16 v14, v33

    move-object/from16 v10, v36

    goto/16 :goto_5

    .line 2404
    .end local v0    # "value":Ljava/lang/Object;
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v6, "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .restart local v9    # "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :pswitch_81
    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move/from16 v35, v20

    move-object/from16 v36, v23

    const/4 v15, 0x2

    move-object v14, v7

    move v13, v9

    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v9    # "op":I
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    aget-object v0, v3, v5

    .line 2405
    .restart local v0    # "value":Ljava/lang/Object;
    add-int/lit8 v5, v5, -0x1

    .line 2406
    aget-wide v6, v4, v5

    double-to-int v6, v6

    .line 2407
    .local v6, "i":I
    aget-object v7, v3, v5

    check-cast v7, [Ljava/lang/Object;

    aput-object v0, v7, v6

    .line 2408
    add-int/lit8 v7, v5, -0x1

    aget-object v7, v3, v7

    check-cast v7, [I

    aput v31, v7, v6

    .line 2409
    add-int/lit8 v7, v6, 0x1

    int-to-double v9, v7

    aput-wide v9, v4, v5

    .line 2410
    move-object/from16 v15, p2

    move-object v6, v12

    move-object v7, v14

    move/from16 v13, v31

    move/from16 v14, v33

    move-object/from16 v10, v36

    goto/16 :goto_5

    .line 1677
    .end local v0    # "value":Ljava/lang/Object;
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v6, "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .restart local v9    # "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :pswitch_82
    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move/from16 v35, v20

    move-object/from16 v36, v23

    const/4 v15, 0x2

    move-object v14, v7

    move v13, v9

    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v9    # "op":I
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    aget-object v0, v3, v5

    .line 1678
    .local v0, "rhs":Ljava/lang/Object;
    if-ne v0, v11, :cond_48

    .line 1679
    aget-wide v6, v4, v5

    invoke-static {v6, v7}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v6

    move-object v0, v6

    .line 1680
    :cond_48
    add-int/lit8 v5, v5, -0x1

    .line 1681
    aget-object v6, v3, v5

    check-cast v6, Lorg/mozilla/javascript/Scriptable;

    .line 1682
    .local v6, "lhs":Lorg/mozilla/javascript/Scriptable;
    nop

    .line 1683
    invoke-static {v6, v0, v1, v14}, Lorg/mozilla/javascript/ScriptRuntime;->setConst(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Lorg/mozilla/javascript/Context;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    aput-object v7, v3, v5

    .line 1684
    move-object/from16 v15, p2

    move-object v6, v12

    move-object v7, v14

    move/from16 v13, v31

    move/from16 v14, v33

    move-object/from16 v10, v36

    goto/16 :goto_5

    .line 2098
    .end local v0    # "rhs":Ljava/lang/Object;
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v6, "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .restart local v9    # "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :pswitch_83
    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move/from16 v35, v20

    move-object/from16 v36, v23

    const/4 v15, 0x2

    move-object v14, v7

    move v13, v9

    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v9    # "op":I
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    iget v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    add-int/lit8 v6, v0, 0x1

    iput v6, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    aget-byte v0, v12, v0
    :try_end_36
    .catchall {:try_start_36 .. :try_end_36} :catchall_22

    move v8, v0

    move/from16 v27, v8

    .line 2101
    .end local v8    # "indexReg":I
    .restart local v27    # "indexReg":I
    :goto_19
    nop

    .line 2102
    move-object/from16 v20, v2

    move-object/from16 v21, v3

    move-object/from16 v22, v4

    move/from16 v23, v5

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v5    # "stackTop":I
    .restart local v20    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v21    # "stack":[Ljava/lang/Object;
    .restart local v22    # "sDbl":[D
    .restart local v23    # "stackTop":I
    :try_start_37
    invoke-static/range {v20 .. v27}, Lorg/mozilla/javascript/Interpreter;->doSetConstVar(Lorg/mozilla/javascript/Interpreter$CallFrame;[Ljava/lang/Object;[DI[Ljava/lang/Object;[D[II)I

    move-result v0
    :try_end_37
    .catchall {:try_start_37 .. :try_end_37} :catchall_21

    .end local v20    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v23    # "stackTop":I
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v5    # "stackTop":I
    move v5, v0

    .line 2111
    move-object/from16 v15, p2

    move-object v6, v12

    move-object v7, v14

    move-object/from16 v3, v21

    move-object/from16 v4, v22

    move/from16 v8, v27

    move/from16 v13, v31

    move/from16 v14, v33

    move-object/from16 v10, v36

    goto/16 :goto_5

    .line 2635
    .end local v5    # "stackTop":I
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v21    # "stack":[Ljava/lang/Object;
    .end local v22    # "sDbl":[D
    .end local v24    # "vars":[Ljava/lang/Object;
    .end local v25    # "varDbls":[D
    .end local v26    # "varAttributes":[I
    .end local v27    # "indexReg":I
    .end local v28    # "strings":[Ljava/lang/String;
    .end local v29    # "bigInts":[Ljava/math/BigInteger;
    .restart local v8    # "indexReg":I
    :catchall_22
    move-exception v0

    move-object/from16 v9, p2

    move-object v7, v2

    move v5, v8

    move-object v3, v14

    move-object/from16 v4, v30

    move/from16 v2, v35

    const/16 v32, 0x0

    goto/16 :goto_23

    .line 1349
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .restart local v5    # "stackTop":I
    .restart local v6    # "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .restart local v9    # "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v24    # "vars":[Ljava/lang/Object;
    .restart local v25    # "varDbls":[D
    .restart local v26    # "varAttributes":[I
    .restart local v28    # "strings":[Ljava/lang/String;
    .restart local v29    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_84
    move-object/from16 v21, v3

    move-object/from16 v22, v4

    move-object v12, v6

    move/from16 v31, v13

    move/from16 v33, v14

    move-object/from16 p2, v15

    move/from16 v35, v20

    move-object/from16 v36, v23

    const/4 v15, 0x2

    move-object v14, v7

    move v13, v9

    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v9    # "op":I
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v21    # "stack":[Ljava/lang/Object;
    .restart local v22    # "sDbl":[D
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :try_start_38
    iget-boolean v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->frozen:Z

    if-nez v0, :cond_4a

    .line 1352
    iget v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    add-int/lit8 v0, v0, -0x1

    iput v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    .line 1353
    invoke-static {v2}, Lorg/mozilla/javascript/Interpreter;->captureFrameForGenerator(Lorg/mozilla/javascript/Interpreter$CallFrame;)Lorg/mozilla/javascript/Interpreter$CallFrame;

    move-result-object v0

    .line 1354
    .local v0, "generatorFrame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    move/from16 v3, v31

    iput-boolean v3, v0, Lorg/mozilla/javascript/Interpreter$CallFrame;->frozen:Z

    .line 1355
    invoke-virtual {v1}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v3

    const/16 v4, 0xc8

    if-lt v3, v4, :cond_49

    .line 1356
    new-instance v3, Lorg/mozilla/javascript/ES6Generator;

    iget-object v4, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    iget-object v6, v0, Lorg/mozilla/javascript/Interpreter$CallFrame;->fnOrScript:Lorg/mozilla/javascript/InterpretedFunction;

    invoke-direct {v3, v4, v6, v0}, Lorg/mozilla/javascript/ES6Generator;-><init>(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativeFunction;Ljava/lang/Object;)V

    iput-object v3, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->result:Ljava/lang/Object;

    move-object/from16 v9, p2

    goto/16 :goto_1b

    .line 1362
    :cond_49
    new-instance v3, Lorg/mozilla/javascript/NativeGenerator;

    iget-object v4, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    iget-object v6, v0, Lorg/mozilla/javascript/Interpreter$CallFrame;->fnOrScript:Lorg/mozilla/javascript/InterpretedFunction;

    invoke-direct {v3, v4, v6, v0}, Lorg/mozilla/javascript/NativeGenerator;-><init>(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativeFunction;Ljava/lang/Object;)V

    iput-object v3, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->result:Ljava/lang/Object;
    :try_end_38
    .catchall {:try_start_38 .. :try_end_38} :catchall_23

    .line 1368
    move-object/from16 v9, p2

    goto/16 :goto_1b

    .line 1349
    .end local v0    # "generatorFrame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    :cond_4a
    move-object/from16 v9, p2

    goto/16 :goto_1c

    .line 2635
    .end local v5    # "stackTop":I
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v21    # "stack":[Ljava/lang/Object;
    .end local v22    # "sDbl":[D
    .end local v24    # "vars":[Ljava/lang/Object;
    .end local v25    # "varDbls":[D
    .end local v26    # "varAttributes":[I
    .end local v28    # "strings":[Ljava/lang/String;
    .end local v29    # "bigInts":[Ljava/math/BigInteger;
    :catchall_23
    move-exception v0

    move-object/from16 v9, p2

    move-object v7, v2

    move v5, v8

    move-object v3, v14

    move-object/from16 v4, v30

    move/from16 v2, v35

    const/16 v31, 0x1

    const/16 v32, 0x0

    goto/16 :goto_23

    .line 1394
    .end local v33    # "instructionCounting":Z
    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .restart local v5    # "stackTop":I
    .restart local v6    # "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .restart local v9    # "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v24    # "vars":[Ljava/lang/Object;
    .restart local v25    # "varDbls":[D
    .restart local v26    # "varAttributes":[I
    .restart local v28    # "strings":[Ljava/lang/String;
    .restart local v29    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_85
    move-object/from16 v21, v3

    move-object/from16 v22, v4

    move-object v12, v6

    move v13, v9

    move/from16 v33, v14

    move-object/from16 p2, v15

    move/from16 v35, v20

    move-object/from16 v36, v23

    const/4 v15, 0x2

    move-object v14, v7

    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v9    # "op":I
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v21    # "stack":[Ljava/lang/Object;
    .restart local v22    # "sDbl":[D
    .restart local v33    # "instructionCounting":Z
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    const/4 v3, 0x1

    :try_start_39
    iput-boolean v3, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->frozen:Z

    .line 1395
    iget v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    invoke-static {v12, v0}, Lorg/mozilla/javascript/Interpreter;->getIndex([BI)I

    move-result v0

    .line 1396
    .local v0, "sourceLine":I
    new-instance v3, Lorg/mozilla/javascript/JavaScriptException;

    iget-object v4, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    .line 1398
    invoke-static {v4}, Lorg/mozilla/javascript/NativeIterator;->getStopIterationObject(Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v4

    iget-object v6, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget-object v6, v6, Lorg/mozilla/javascript/InterpreterData;->itsSourceFile:Ljava/lang/String;

    invoke-direct {v3, v4, v6, v0}, Lorg/mozilla/javascript/JavaScriptException;-><init>(Ljava/lang/Object;Ljava/lang/String;I)V
    :try_end_39
    .catchall {:try_start_39 .. :try_end_39} :catchall_24

    move-object/from16 v9, p2

    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :try_start_3a
    iput-object v3, v9, Lorg/mozilla/javascript/Interpreter$GeneratorState;->returnedException:Ljava/lang/RuntimeException;

    .line 1402
    goto/16 :goto_1b

    .line 2635
    .end local v0    # "sourceLine":I
    .end local v5    # "stackTop":I
    .end local v9    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v21    # "stack":[Ljava/lang/Object;
    .end local v22    # "sDbl":[D
    .end local v24    # "vars":[Ljava/lang/Object;
    .end local v25    # "varDbls":[D
    .end local v26    # "varAttributes":[I
    .end local v28    # "strings":[Ljava/lang/String;
    .end local v29    # "bigInts":[Ljava/math/BigInteger;
    .restart local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :catchall_24
    move-exception v0

    move-object/from16 v9, p2

    move-object v7, v2

    move v5, v8

    move-object v3, v14

    move-object/from16 v4, v30

    move/from16 v2, v35

    const/16 v31, 0x1

    const/16 v32, 0x0

    .end local p2    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v9    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    goto/16 :goto_23

    .line 2505
    .end local v33    # "instructionCounting":Z
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .restart local v5    # "stackTop":I
    .restart local v6    # "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v24    # "vars":[Ljava/lang/Object;
    .restart local v25    # "varDbls":[D
    .restart local v26    # "varAttributes":[I
    .restart local v28    # "strings":[Ljava/lang/String;
    .restart local v29    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_86
    move-object/from16 v21, v3

    move-object/from16 v22, v4

    move-object v12, v6

    move v13, v9

    move/from16 v33, v14

    move-object v9, v15

    move/from16 v35, v20

    move-object/from16 v36, v23

    const/4 v15, 0x2

    move-object v14, v7

    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v21    # "stack":[Ljava/lang/Object;
    .restart local v22    # "sDbl":[D
    .restart local v33    # "instructionCounting":Z
    iget-object v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->debuggerFrame:Lorg/mozilla/javascript/debug/DebugFrame;

    if-eqz v0, :cond_50

    .line 2506
    iget-object v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->debuggerFrame:Lorg/mozilla/javascript/debug/DebugFrame;

    invoke-interface {v0, v1}, Lorg/mozilla/javascript/debug/DebugFrame;->onDebuggerStatement(Lorg/mozilla/javascript/Context;)V

    goto/16 :goto_1e

    .line 1407
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v21    # "stack":[Ljava/lang/Object;
    .end local v22    # "sDbl":[D
    .end local v33    # "instructionCounting":Z
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .restart local v6    # "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :pswitch_87
    move-object/from16 v21, v3

    move-object/from16 v22, v4

    move-object v12, v6

    move v13, v9

    move/from16 v33, v14

    move-object v9, v15

    move/from16 v35, v20

    move-object/from16 v36, v23

    const/4 v15, 0x2

    move-object v14, v7

    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v21    # "stack":[Ljava/lang/Object;
    .restart local v22    # "sDbl":[D
    .restart local v33    # "instructionCounting":Z
    const/4 v3, 0x1

    iput-boolean v3, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->frozen:Z

    .line 1408
    aget-object v0, v21, v5

    iput-object v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->result:Ljava/lang/Object;

    .line 1409
    aget-wide v3, v22, v5

    iput-wide v3, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->resultDbl:D

    .line 1410
    add-int/lit8 v5, v5, -0x1

    .line 1412
    new-instance v0, Lorg/mozilla/javascript/NativeIterator$StopIteration;

    .line 1414
    iget-object v3, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->result:Ljava/lang/Object;

    sget-object v4, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v3, v4, :cond_4b

    .line 1415
    iget-wide v3, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->resultDbl:D

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    goto :goto_1a

    .line 1416
    :cond_4b
    iget-object v3, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->result:Ljava/lang/Object;

    :goto_1a
    invoke-direct {v0, v3}, Lorg/mozilla/javascript/NativeIterator$StopIteration;-><init>(Ljava/lang/Object;)V

    .line 1418
    .local v0, "si":Lorg/mozilla/javascript/NativeIterator$StopIteration;
    iget v3, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    invoke-static {v12, v3}, Lorg/mozilla/javascript/Interpreter;->getIndex([BI)I

    move-result v3

    .line 1419
    .local v3, "sourceLine":I
    new-instance v4, Lorg/mozilla/javascript/JavaScriptException;

    iget-object v6, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget-object v6, v6, Lorg/mozilla/javascript/InterpreterData;->itsSourceFile:Ljava/lang/String;

    invoke-direct {v4, v0, v6, v3}, Lorg/mozilla/javascript/JavaScriptException;-><init>(Ljava/lang/Object;Ljava/lang/String;I)V

    iput-object v4, v9, Lorg/mozilla/javascript/Interpreter$GeneratorState;->returnedException:Ljava/lang/RuntimeException;

    .line 1422
    nop

    .line 2620
    .end local v0    # "si":Lorg/mozilla/javascript/NativeIterator$StopIteration;
    .end local v3    # "sourceLine":I
    .end local v13    # "op":I
    :goto_1b
    move-object/from16 v3, v36

    invoke-static {v1, v2, v3}, Lorg/mozilla/javascript/Interpreter;->exitFrame(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;Ljava/lang/Object;)V

    .line 2621
    iget-object v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->result:Ljava/lang/Object;
    :try_end_3a
    .catchall {:try_start_3a .. :try_end_3a} :catchall_27

    move-object v3, v0

    .line 2622
    .end local v16    # "interpreterResult":Ljava/lang/Object;
    .local v3, "interpreterResult":Ljava/lang/Object;
    :try_start_3b
    iget-wide v6, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->resultDbl:D
    :try_end_3b
    .catchall {:try_start_3b .. :try_end_3b} :catchall_26

    .line 2623
    .end local v17    # "interpreterResultDbl":D
    .local v6, "interpreterResultDbl":D
    :try_start_3c
    iget-object v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->parentFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    if-eqz v0, :cond_4d

    .line 2624
    iget-object v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->parentFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    move-object v2, v0

    .line 2625
    iget-boolean v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->frozen:Z

    if-eqz v0, :cond_4c

    .line 2626
    invoke-virtual {v2}, Lorg/mozilla/javascript/Interpreter$CallFrame;->cloneFrozen()Lorg/mozilla/javascript/Interpreter$CallFrame;

    move-result-object v0

    move-object v2, v0

    .line 2628
    :cond_4c
    invoke-static {v2, v3, v6, v7}, Lorg/mozilla/javascript/Interpreter;->setCallResult(Lorg/mozilla/javascript/Interpreter$CallFrame;Ljava/lang/Object;D)V
    :try_end_3c
    .catchall {:try_start_3c .. :try_end_3c} :catchall_25

    .line 2629
    const/16 v16, 0x0

    .line 2630
    .end local v3    # "interpreterResult":Ljava/lang/Object;
    .restart local v16    # "interpreterResult":Ljava/lang/Object;
    move-wide/from16 v17, v6

    move v5, v8

    move-object v15, v9

    move-object v3, v14

    move-object/from16 v4, v30

    move/from16 v14, v33

    const/4 v13, 0x1

    move-object v7, v2

    move-object/from16 v2, v19

    goto/16 :goto_3

    .line 2632
    .end local v16    # "interpreterResult":Ljava/lang/Object;
    .restart local v3    # "interpreterResult":Ljava/lang/Object;
    :cond_4d
    move-object/from16 v0, v19

    goto/16 :goto_2e

    .line 2635
    .end local v5    # "stackTop":I
    .end local v12    # "iCode":[B
    .end local v21    # "stack":[Ljava/lang/Object;
    .end local v22    # "sDbl":[D
    .end local v24    # "vars":[Ljava/lang/Object;
    .end local v25    # "varDbls":[D
    .end local v26    # "varAttributes":[I
    .end local v28    # "strings":[Ljava/lang/String;
    .end local v29    # "bigInts":[Ljava/math/BigInteger;
    :catchall_25
    move-exception v0

    move-object/from16 v16, v3

    move-wide/from16 v17, v6

    move v5, v8

    move-object v3, v14

    move-object/from16 v4, v30

    const/16 v31, 0x1

    const/16 v32, 0x0

    move-object v7, v2

    move/from16 v2, v35

    goto/16 :goto_23

    .end local v6    # "interpreterResultDbl":D
    .restart local v17    # "interpreterResultDbl":D
    :catchall_26
    move-exception v0

    move-object v7, v2

    move-object/from16 v16, v3

    move v5, v8

    move-object v3, v14

    move-object/from16 v4, v30

    move/from16 v2, v35

    const/16 v31, 0x1

    const/16 v32, 0x0

    goto/16 :goto_23

    .line 1346
    .end local v33    # "instructionCounting":Z
    .local v3, "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .restart local v5    # "stackTop":I
    .local v6, "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v16    # "interpreterResult":Ljava/lang/Object;
    .restart local v24    # "vars":[Ljava/lang/Object;
    .restart local v25    # "varDbls":[D
    .restart local v26    # "varAttributes":[I
    .restart local v28    # "strings":[Ljava/lang/String;
    .restart local v29    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_88
    move-object/from16 v21, v3

    move-object/from16 v22, v4

    move-object v12, v6

    move v13, v9

    move/from16 v33, v14

    move-object v9, v15

    move/from16 v35, v20

    const/4 v15, 0x2

    move-object v14, v7

    .line 1376
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v21    # "stack":[Ljava/lang/Object;
    .restart local v22    # "sDbl":[D
    .restart local v33    # "instructionCounting":Z
    :goto_1c
    :try_start_3d
    iget-boolean v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->frozen:Z

    if-nez v0, :cond_4f

    .line 1377
    const/16 v0, -0x49

    if-ne v13, v0, :cond_4e

    const/4 v0, 0x1

    goto :goto_1d

    :cond_4e
    const/4 v0, 0x0

    :goto_1d
    invoke-static {v1, v2, v5, v9, v0}, Lorg/mozilla/javascript/Interpreter;->freezeGenerator(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;ILorg/mozilla/javascript/Interpreter$GeneratorState;Z)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 1384
    :cond_4f
    invoke-static {v2, v5, v9, v13}, Lorg/mozilla/javascript/Interpreter;->thawGenerator(Lorg/mozilla/javascript/Interpreter$CallFrame;ILorg/mozilla/javascript/Interpreter$GeneratorState;I)Ljava/lang/Object;

    move-result-object v0

    .line 1385
    .local v0, "obj":Ljava/lang/Object;
    sget-object v3, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;
    :try_end_3d
    .catchall {:try_start_3d .. :try_end_3d} :catchall_27

    if-eq v0, v3, :cond_50

    .line 1386
    move-object v3, v0

    .line 1387
    .end local v19    # "throwable":Ljava/lang/Object;
    .local v3, "throwable":Ljava/lang/Object;
    move-object v6, v2

    move-object/from16 v10, v16

    move-wide/from16 v12, v17

    move/from16 v2, v35

    const/16 v31, 0x1

    const/16 v32, 0x0

    goto/16 :goto_24

    .line 1341
    .end local v0    # "obj":Ljava/lang/Object;
    .end local v3    # "throwable":Ljava/lang/Object;
    .end local v13    # "op":I
    .restart local v19    # "throwable":Ljava/lang/Object;
    :cond_50
    :goto_1e
    move-object v15, v9

    move-object v6, v12

    move-object v7, v14

    move-object/from16 v3, v21

    move-object/from16 v4, v22

    move/from16 v14, v33

    const/4 v10, 0x0

    const/4 v13, 0x1

    goto/16 :goto_5

    .line 2635
    .end local v5    # "stackTop":I
    .end local v12    # "iCode":[B
    .end local v21    # "stack":[Ljava/lang/Object;
    .end local v22    # "sDbl":[D
    .end local v24    # "vars":[Ljava/lang/Object;
    .end local v25    # "varDbls":[D
    .end local v26    # "varAttributes":[I
    .end local v28    # "strings":[Ljava/lang/String;
    .end local v29    # "bigInts":[Ljava/math/BigInteger;
    :catchall_27
    move-exception v0

    move-object v7, v2

    move v5, v8

    move-object v3, v14

    move-object/from16 v4, v30

    move/from16 v2, v35

    const/16 v31, 0x1

    const/16 v32, 0x0

    goto/16 :goto_23

    .line 2572
    .end local v33    # "instructionCounting":Z
    .local v3, "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .restart local v5    # "stackTop":I
    .restart local v6    # "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v24    # "vars":[Ljava/lang/Object;
    .restart local v25    # "varDbls":[D
    .restart local v26    # "varAttributes":[I
    .restart local v28    # "strings":[Ljava/lang/String;
    .restart local v29    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_89
    move-object/from16 v21, v3

    move-object/from16 v22, v4

    move-object v12, v6

    move v13, v9

    move/from16 v33, v14

    move-object v9, v15

    move/from16 v35, v20

    const/4 v15, 0x2

    move-object v14, v7

    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v21    # "stack":[Ljava/lang/Object;
    .restart local v22    # "sDbl":[D
    .restart local v33    # "instructionCounting":Z
    const/16 v32, 0x0

    :try_start_3e
    aget-object v0, v29, v32

    move-object/from16 v30, v0

    .line 2573
    move-object v15, v9

    move-object v6, v12

    move-object v7, v14

    move-object/from16 v3, v21

    move-object/from16 v4, v22

    move/from16 v14, v33

    const/4 v10, 0x0

    const/4 v13, 0x1

    goto/16 :goto_5

    .line 2575
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v21    # "stack":[Ljava/lang/Object;
    .end local v22    # "sDbl":[D
    .end local v33    # "instructionCounting":Z
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .restart local v6    # "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :pswitch_8a
    move-object/from16 v21, v3

    move-object/from16 v22, v4

    move-object v12, v6

    move v13, v9

    move/from16 v33, v14

    move-object v9, v15

    move/from16 v35, v20

    const/4 v15, 0x2

    const/16 v32, 0x0

    move-object v14, v7

    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v21    # "stack":[Ljava/lang/Object;
    .restart local v22    # "sDbl":[D
    .restart local v33    # "instructionCounting":Z
    const/16 v31, 0x1

    aget-object v0, v29, v31

    move-object/from16 v30, v0

    .line 2576
    move-object v15, v9

    move-object v6, v12

    move-object v7, v14

    move-object/from16 v3, v21

    move-object/from16 v4, v22

    move/from16 v14, v33

    const/4 v10, 0x0

    const/4 v13, 0x1

    goto/16 :goto_5

    .line 2578
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v21    # "stack":[Ljava/lang/Object;
    .end local v22    # "sDbl":[D
    .end local v33    # "instructionCounting":Z
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .restart local v6    # "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :pswitch_8b
    move-object/from16 v21, v3

    move-object/from16 v22, v4

    move-object v12, v6

    move v13, v9

    move/from16 v33, v14

    move-object v9, v15

    move/from16 v35, v20

    const/4 v15, 0x2

    const/16 v32, 0x0

    move-object v14, v7

    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v21    # "stack":[Ljava/lang/Object;
    .restart local v22    # "sDbl":[D
    .restart local v33    # "instructionCounting":Z
    aget-object v0, v29, v15

    move-object/from16 v30, v0

    .line 2579
    move-object v15, v9

    move-object v6, v12

    move-object v7, v14

    move-object/from16 v3, v21

    move-object/from16 v4, v22

    move/from16 v14, v33

    const/4 v10, 0x0

    const/4 v13, 0x1

    goto/16 :goto_5

    .line 2581
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v21    # "stack":[Ljava/lang/Object;
    .end local v22    # "sDbl":[D
    .end local v33    # "instructionCounting":Z
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .restart local v6    # "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :pswitch_8c
    move-object/from16 v21, v3

    move-object/from16 v22, v4

    move-object v12, v6

    move v13, v9

    move/from16 v33, v14

    move-object v9, v15

    move/from16 v35, v20

    const/4 v15, 0x2

    const/16 v32, 0x0

    move-object v14, v7

    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v21    # "stack":[Ljava/lang/Object;
    .restart local v22    # "sDbl":[D
    .restart local v33    # "instructionCounting":Z
    aget-object v0, v29, v0

    move-object/from16 v30, v0

    .line 2582
    move-object v15, v9

    move-object v6, v12

    move-object v7, v14

    move-object/from16 v3, v21

    move-object/from16 v4, v22

    move/from16 v14, v33

    const/4 v10, 0x0

    const/4 v13, 0x1

    goto/16 :goto_5

    .line 2584
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v21    # "stack":[Ljava/lang/Object;
    .end local v22    # "sDbl":[D
    .end local v33    # "instructionCounting":Z
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .restart local v6    # "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :pswitch_8d
    move-object/from16 v21, v3

    move-object/from16 v22, v4

    move-object v12, v6

    move v13, v9

    move/from16 v33, v14

    move-object v9, v15

    move/from16 v35, v20

    const/4 v15, 0x2

    const/16 v32, 0x0

    move-object v14, v7

    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v21    # "stack":[Ljava/lang/Object;
    .restart local v22    # "sDbl":[D
    .restart local v33    # "instructionCounting":Z
    iget v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    aget-byte v0, v12, v0

    and-int/lit16 v0, v0, 0xff

    aget-object v0, v29, v0

    move-object/from16 v30, v0

    .line 2585
    iget v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    const/16 v31, 0x1

    add-int/lit8 v0, v0, 0x1

    iput v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    .line 2586
    move-object v15, v9

    move-object v6, v12

    move-object v7, v14

    move-object/from16 v3, v21

    move-object/from16 v4, v22

    move/from16 v14, v33

    const/4 v10, 0x0

    const/4 v13, 0x1

    goto/16 :goto_5

    .line 2588
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v21    # "stack":[Ljava/lang/Object;
    .end local v22    # "sDbl":[D
    .end local v33    # "instructionCounting":Z
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .restart local v6    # "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :pswitch_8e
    move-object/from16 v21, v3

    move-object/from16 v22, v4

    move-object v12, v6

    move v13, v9

    move/from16 v33, v14

    move-object v9, v15

    move/from16 v35, v20

    const/4 v15, 0x2

    const/16 v32, 0x0

    move-object v14, v7

    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v21    # "stack":[Ljava/lang/Object;
    .restart local v22    # "sDbl":[D
    .restart local v33    # "instructionCounting":Z
    iget v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    invoke-static {v12, v0}, Lorg/mozilla/javascript/Interpreter;->getIndex([BI)I

    move-result v0

    aget-object v0, v29, v0

    move-object/from16 v30, v0

    .line 2589
    iget v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    add-int/2addr v0, v15

    iput v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    .line 2590
    move-object v15, v9

    move-object v6, v12

    move-object v7, v14

    move-object/from16 v3, v21

    move-object/from16 v4, v22

    move/from16 v14, v33

    const/4 v10, 0x0

    const/4 v13, 0x1

    goto/16 :goto_5

    .line 2592
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v21    # "stack":[Ljava/lang/Object;
    .end local v22    # "sDbl":[D
    .end local v33    # "instructionCounting":Z
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .restart local v6    # "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :pswitch_8f
    move-object/from16 v21, v3

    move-object/from16 v22, v4

    move-object v12, v6

    move v13, v9

    move/from16 v33, v14

    move-object v9, v15

    move/from16 v35, v20

    const/4 v15, 0x2

    const/16 v32, 0x0

    move-object v14, v7

    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v21    # "stack":[Ljava/lang/Object;
    .restart local v22    # "sDbl":[D
    .restart local v33    # "instructionCounting":Z
    iget v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    invoke-static {v12, v0}, Lorg/mozilla/javascript/Interpreter;->getInt([BI)I

    move-result v0

    aget-object v0, v29, v0

    move-object/from16 v30, v0

    .line 2593
    iget v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    add-int/2addr v0, v10

    iput v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    .line 2594
    move-object v15, v9

    move-object v6, v12

    move-object v7, v14

    move-object/from16 v3, v21

    move-object/from16 v4, v22

    move/from16 v14, v33

    const/4 v10, 0x0

    const/4 v13, 0x1

    goto/16 :goto_5

    .line 2350
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v21    # "stack":[Ljava/lang/Object;
    .end local v22    # "sDbl":[D
    .end local v33    # "instructionCounting":Z
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .restart local v6    # "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :pswitch_90
    move-object/from16 v21, v3

    move-object/from16 v22, v4

    move-object v12, v6

    move v13, v9

    move/from16 v33, v14

    move-object v9, v15

    move/from16 v35, v20

    const/4 v15, 0x2

    const/16 v32, 0x0

    move-object v14, v7

    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v21    # "stack":[Ljava/lang/Object;
    .restart local v22    # "sDbl":[D
    .restart local v33    # "instructionCounting":Z
    iget-object v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget-object v0, v0, Lorg/mozilla/javascript/InterpreterData;->itsTemplateLiterals:[Ljava/lang/Object;

    .line 2351
    .local v0, "templateLiterals":[Ljava/lang/Object;
    add-int/lit8 v5, v5, 0x1

    iget-object v3, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    .line 2352
    invoke-static {v1, v3, v0, v8}, Lorg/mozilla/javascript/ScriptRuntime;->getTemplateLiteralCallSite(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;I)Lorg/mozilla/javascript/Scriptable;

    move-result-object v3

    aput-object v3, v21, v5

    .line 2354
    move-object v15, v9

    move-object v6, v12

    move-object v7, v14

    move-object/from16 v3, v21

    move-object/from16 v4, v22

    move/from16 v14, v33

    const/4 v10, 0x0

    const/4 v13, 0x1

    goto/16 :goto_5

    .line 2415
    .end local v0    # "templateLiterals":[Ljava/lang/Object;
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v21    # "stack":[Ljava/lang/Object;
    .end local v22    # "sDbl":[D
    .end local v33    # "instructionCounting":Z
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .restart local v6    # "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :pswitch_91
    move-object/from16 v21, v3

    move-object/from16 v22, v4

    move-object v12, v6

    move v13, v9

    move/from16 v33, v14

    move-object v9, v15

    move/from16 v35, v20

    const/4 v15, 0x2

    const/16 v32, 0x0

    move-object v14, v7

    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v21    # "stack":[Ljava/lang/Object;
    .restart local v22    # "sDbl":[D
    .restart local v33    # "instructionCounting":Z
    aget-object v0, v21, v5

    .line 2416
    .local v0, "key":Ljava/lang/Object;
    if-ne v0, v11, :cond_51

    .line 2417
    aget-wide v3, v22, v5

    invoke-static {v3, v4}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v3

    move-object v0, v3

    .line 2418
    :cond_51
    add-int/lit8 v5, v5, -0x1

    .line 2419
    add-int/lit8 v3, v5, -0x2

    aget-object v3, v21, v3

    check-cast v3, [Ljava/lang/Object;

    .line 2420
    .local v3, "ids":[Ljava/lang/Object;
    aget-wide v6, v22, v5

    double-to-int v4, v6

    .line 2421
    .local v4, "i":I
    aput-object v0, v3, v4

    .line 2422
    move-object v15, v9

    move-object v6, v12

    move-object v7, v14

    move-object/from16 v3, v21

    move-object/from16 v4, v22

    move/from16 v14, v33

    const/4 v10, 0x0

    const/4 v13, 0x1

    goto/16 :goto_5

    .line 1496
    .end local v0    # "key":Ljava/lang/Object;
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v21    # "stack":[Ljava/lang/Object;
    .end local v22    # "sDbl":[D
    .end local v33    # "instructionCounting":Z
    .local v3, "stack":[Ljava/lang/Object;
    .local v4, "sDbl":[D
    .restart local v6    # "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :pswitch_92
    move-object/from16 v21, v3

    move-object/from16 v22, v4

    move-object v12, v6

    move v13, v9

    move/from16 v33, v14

    move-object v9, v15

    move/from16 v35, v20

    const/4 v15, 0x2

    const/16 v32, 0x0

    move-object v14, v7

    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v21    # "stack":[Ljava/lang/Object;
    .restart local v22    # "sDbl":[D
    .restart local v33    # "instructionCounting":Z
    iget-object v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->stack:[Ljava/lang/Object;

    aget-object v0, v0, v5

    .line 1497
    .local v0, "val":Ljava/lang/Object;
    add-int/lit8 v5, v5, -0x1

    .line 1498
    if-eqz v0, :cond_56

    invoke-static {v0}, Lorg/mozilla/javascript/Undefined;->isUndefined(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_56

    .line 1499
    iget v3, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    add-int/2addr v3, v15

    iput v3, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    .line 1500
    move-object v15, v9

    move-object v6, v12

    move-object v7, v14

    move-object/from16 v3, v21

    move-object/from16 v4, v22

    move/from16 v14, v33

    const/4 v10, 0x0

    const/4 v13, 0x1

    goto/16 :goto_5

    .line 1506
    .end local v0    # "val":Ljava/lang/Object;
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v21    # "stack":[Ljava/lang/Object;
    .end local v22    # "sDbl":[D
    .end local v33    # "instructionCounting":Z
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .restart local v6    # "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :pswitch_93
    move-object/from16 v21, v3

    move-object/from16 v22, v4

    move-object v12, v6

    move v13, v9

    move/from16 v33, v14

    move-object v9, v15

    move/from16 v35, v20

    const/4 v15, 0x2

    const/16 v32, 0x0

    move-object v14, v7

    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v21    # "stack":[Ljava/lang/Object;
    .restart local v22    # "sDbl":[D
    .restart local v33    # "instructionCounting":Z
    iget-object v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->stack:[Ljava/lang/Object;

    aget-object v0, v0, v5

    .line 1507
    .restart local v0    # "val":Ljava/lang/Object;
    add-int/lit8 v5, v5, -0x1

    .line 1508
    if-eqz v0, :cond_52

    invoke-static {v0}, Lorg/mozilla/javascript/Undefined;->isUndefined(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_56

    .line 1509
    :cond_52
    iget v3, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    add-int/2addr v3, v15

    iput v3, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I
    :try_end_3e
    .catchall {:try_start_3e .. :try_end_3e} :catchall_29

    .line 1510
    move-object v15, v9

    move-object v6, v12

    move-object v7, v14

    move-object/from16 v3, v21

    move-object/from16 v4, v22

    move/from16 v14, v33

    const/4 v10, 0x0

    const/4 v13, 0x1

    goto/16 :goto_5

    .line 1969
    .end local v0    # "val":Ljava/lang/Object;
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v21    # "stack":[Ljava/lang/Object;
    .end local v22    # "sDbl":[D
    .end local v33    # "instructionCounting":Z
    .restart local v3    # "stack":[Ljava/lang/Object;
    .restart local v4    # "sDbl":[D
    .restart local v6    # "iCode":[B
    .restart local v7    # "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :pswitch_94
    move-object/from16 v21, v3

    move-object/from16 v22, v4

    move-object v12, v6

    move v13, v9

    move/from16 v33, v14

    move-object v9, v15

    move/from16 v35, v20

    const/4 v15, 0x2

    const/16 v32, 0x0

    move-object v14, v7

    .line 1970
    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v21    # "stack":[Ljava/lang/Object;
    .restart local v22    # "sDbl":[D
    .restart local v33    # "instructionCounting":Z
    move v6, v8

    move v4, v13

    move/from16 v3, v33

    .end local v8    # "indexReg":I
    .end local v13    # "op":I
    .end local v33    # "instructionCounting":Z
    .local v3, "instructionCounting":Z
    .local v4, "op":I
    .local v6, "indexReg":I
    :try_start_3f
    invoke-static/range {v1 .. v6}, Lorg/mozilla/javascript/Interpreter;->doCallByteCode(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;ZIII)Lorg/mozilla/javascript/Interpreter$NewState;

    move-result-object v0
    :try_end_3f
    .catchall {:try_start_3f .. :try_end_3f} :catchall_28

    .line 1977
    .end local v3    # "instructionCounting":Z
    .end local v4    # "op":I
    .end local v6    # "indexReg":I
    .local v0, "callState":Lorg/mozilla/javascript/Interpreter$NewState;
    .restart local v8    # "indexReg":I
    .restart local v13    # "op":I
    .restart local v33    # "instructionCounting":Z
    :try_start_40
    instance-of v3, v0, Lorg/mozilla/javascript/Interpreter$ContinueLoop;

    if-eqz v3, :cond_53

    .line 1978
    move-object v3, v0

    check-cast v3, Lorg/mozilla/javascript/Interpreter$ContinueLoop;

    .line 1979
    .local v3, "contLoop":Lorg/mozilla/javascript/Interpreter$ContinueLoop;
    invoke-static {v3}, Lorg/mozilla/javascript/Interpreter$ContinueLoop;->-$$Nest$fgetframe(Lorg/mozilla/javascript/Interpreter$ContinueLoop;)Lorg/mozilla/javascript/Interpreter$CallFrame;

    move-result-object v4

    move-object v2, v4

    .line 1980
    iget-object v4, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->stack:[Ljava/lang/Object;

    .line 1981
    .end local v21    # "stack":[Ljava/lang/Object;
    .local v4, "stack":[Ljava/lang/Object;
    iget-object v6, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->sDbl:[D

    .line 1982
    .end local v22    # "sDbl":[D
    .local v6, "sDbl":[D
    invoke-static {v3}, Lorg/mozilla/javascript/Interpreter$ContinueLoop;->-$$Nest$fgetstackTop(Lorg/mozilla/javascript/Interpreter$ContinueLoop;)I

    move-result v7

    move v5, v7

    .line 1983
    invoke-static {v3}, Lorg/mozilla/javascript/Interpreter$ContinueLoop;->-$$Nest$fgetindexReg(Lorg/mozilla/javascript/Interpreter$ContinueLoop;)I

    move-result v7

    move v8, v7

    .line 1984
    move-object v3, v4

    move-object v4, v6

    move-object v15, v9

    move-object v6, v12

    move-object v7, v14

    move/from16 v14, v33

    const/4 v10, 0x0

    const/4 v13, 0x1

    goto/16 :goto_5

    .line 1985
    .end local v3    # "contLoop":Lorg/mozilla/javascript/Interpreter$ContinueLoop;
    .end local v4    # "stack":[Ljava/lang/Object;
    .end local v6    # "sDbl":[D
    .restart local v21    # "stack":[Ljava/lang/Object;
    .restart local v22    # "sDbl":[D
    :cond_53
    instance-of v3, v0, Lorg/mozilla/javascript/Interpreter$StateContinue;

    if-eqz v3, :cond_54

    .line 1986
    move-object v3, v0

    check-cast v3, Lorg/mozilla/javascript/Interpreter$StateContinue;

    invoke-static {v3}, Lorg/mozilla/javascript/Interpreter$StateContinue;->-$$Nest$fgetframe(Lorg/mozilla/javascript/Interpreter$StateContinue;)Lorg/mozilla/javascript/Interpreter$CallFrame;

    move-result-object v3

    move-object v7, v3

    .line 1987
    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    move v5, v8

    move-object v15, v9

    move-object v3, v14

    move-object/from16 v2, v19

    move-object/from16 v4, v30

    move/from16 v14, v33

    const/4 v13, 0x1

    goto/16 :goto_3

    .line 1988
    .end local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    :cond_54
    instance-of v3, v0, Lorg/mozilla/javascript/Interpreter$NewThrowable;

    if-eqz v3, :cond_55

    .line 1989
    move-object v3, v0

    check-cast v3, Lorg/mozilla/javascript/Interpreter$NewThrowable;

    invoke-static {v3}, Lorg/mozilla/javascript/Interpreter$NewThrowable;->-$$Nest$fgetthrowable(Lorg/mozilla/javascript/Interpreter$NewThrowable;)Ljava/lang/Object;

    move-result-object v3

    .line 1990
    .end local v19    # "throwable":Ljava/lang/Object;
    .local v3, "throwable":Ljava/lang/Object;
    move-object v6, v2

    move-object/from16 v10, v16

    move-wide/from16 v12, v17

    move/from16 v2, v35

    const/16 v31, 0x1

    goto/16 :goto_24

    .line 1992
    .end local v3    # "throwable":Ljava/lang/Object;
    .restart local v19    # "throwable":Ljava/lang/Object;
    :cond_55
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 1993
    nop

    .line 2604
    .end local v0    # "callState":Lorg/mozilla/javascript/Interpreter$NewState;
    :cond_56
    :goto_1f
    if-eqz v33, :cond_57

    .line 2605
    invoke-static {v1, v2, v15}, Lorg/mozilla/javascript/Interpreter;->addInstructionCount(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;I)V

    .line 2607
    :cond_57
    iget v0, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    invoke-static {v12, v0}, Lorg/mozilla/javascript/Interpreter;->getShort([BI)I

    move-result v0

    .line 2608
    .local v0, "offset":I
    if-eqz v0, :cond_58

    .line 2610
    iget v3, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    add-int/lit8 v4, v0, -0x1

    add-int/2addr v3, v4

    iput v3, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    goto :goto_20

    .line 2612
    :cond_58
    iget-object v3, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget-object v3, v3, Lorg/mozilla/javascript/InterpreterData;->longJumps:Ljava/util/Map;

    iget v4, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    iput v3, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    .line 2614
    :goto_20
    if-eqz v33, :cond_50

    .line 2615
    iget v3, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    iput v3, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pcPrevBranch:I

    goto/16 :goto_1e

    .line 2635
    .end local v0    # "offset":I
    .end local v5    # "stackTop":I
    .end local v8    # "indexReg":I
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v21    # "stack":[Ljava/lang/Object;
    .end local v22    # "sDbl":[D
    .end local v24    # "vars":[Ljava/lang/Object;
    .end local v25    # "varDbls":[D
    .end local v26    # "varAttributes":[I
    .end local v28    # "strings":[Ljava/lang/String;
    .end local v29    # "bigInts":[Ljava/math/BigInteger;
    .end local v33    # "instructionCounting":Z
    .local v3, "instructionCounting":Z
    .local v6, "indexReg":I
    :catchall_28
    move-exception v0

    move/from16 v33, v3

    move v8, v6

    move-object v7, v2

    move v5, v8

    move-object v3, v14

    move-object/from16 v4, v30

    move/from16 v2, v35

    const/16 v31, 0x1

    .end local v3    # "instructionCounting":Z
    .end local v6    # "indexReg":I
    .restart local v8    # "indexReg":I
    .restart local v33    # "instructionCounting":Z
    goto/16 :goto_23

    .line 1693
    .end local v33    # "instructionCounting":Z
    .local v3, "stack":[Ljava/lang/Object;
    .local v4, "sDbl":[D
    .restart local v5    # "stackTop":I
    .local v6, "iCode":[B
    .local v7, "stringReg":Ljava/lang/String;
    .local v9, "op":I
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v24    # "vars":[Ljava/lang/Object;
    .restart local v25    # "varDbls":[D
    .restart local v26    # "varAttributes":[I
    .restart local v28    # "strings":[Ljava/lang/String;
    .restart local v29    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_95
    move-object/from16 v21, v3

    move-object/from16 v22, v4

    move-object v12, v6

    move v13, v9

    move/from16 v33, v14

    move-object v9, v15

    move/from16 v35, v20

    const/4 v15, 0x2

    const/16 v32, 0x0

    move-object v14, v7

    .end local v3    # "stack":[Ljava/lang/Object;
    .end local v4    # "sDbl":[D
    .end local v6    # "iCode":[B
    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v21    # "stack":[Ljava/lang/Object;
    .restart local v22    # "sDbl":[D
    .restart local v33    # "instructionCounting":Z
    add-int/lit8 v5, v5, -0x1

    .line 1694
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    aput-object v0, v21, v5

    .line 1695
    invoke-static {}, Lorg/mozilla/javascript/ScriptRuntime;->throwDeleteOnSuperPropertyNotAllowed()V
    :try_end_40
    .catchall {:try_start_40 .. :try_end_40} :catchall_29

    .line 1696
    move-object v15, v9

    move-object v6, v12

    move-object v7, v14

    move-object/from16 v3, v21

    move-object/from16 v4, v22

    move/from16 v14, v33

    const/4 v10, 0x0

    const/4 v13, 0x1

    goto/16 :goto_5

    .line 2635
    .end local v5    # "stackTop":I
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v21    # "stack":[Ljava/lang/Object;
    .end local v22    # "sDbl":[D
    .end local v24    # "vars":[Ljava/lang/Object;
    .end local v25    # "varDbls":[D
    .end local v26    # "varAttributes":[I
    .end local v28    # "strings":[Ljava/lang/String;
    .end local v29    # "bigInts":[Ljava/math/BigInteger;
    :catchall_29
    move-exception v0

    move-object v7, v2

    move v5, v8

    move-object v3, v14

    move-object/from16 v4, v30

    move/from16 v2, v35

    const/16 v31, 0x1

    goto/16 :goto_23

    .line 2596
    .restart local v5    # "stackTop":I
    .restart local v12    # "iCode":[B
    .restart local v13    # "op":I
    .restart local v21    # "stack":[Ljava/lang/Object;
    .restart local v22    # "sDbl":[D
    .restart local v24    # "vars":[Ljava/lang/Object;
    .restart local v25    # "varDbls":[D
    .restart local v26    # "varAttributes":[I
    .restart local v28    # "strings":[Ljava/lang/String;
    .restart local v29    # "bigInts":[Ljava/math/BigInteger;
    :goto_21
    :try_start_41
    invoke-static {v0}, Lorg/mozilla/javascript/Interpreter;->dumpICode(Lorg/mozilla/javascript/InterpreterData;)V

    .line 2597
    new-instance v0, Ljava/lang/RuntimeException;

    iget v3, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I
    :try_end_41
    .catchall {:try_start_41 .. :try_end_41} :catchall_2b

    const/16 v31, 0x1

    add-int/lit8 v3, v3, -0x1

    :try_start_42
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Unknown icode : "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " @ pc : "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v8    # "indexReg":I
    .end local v9    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v11    # "DBL_MRK":Ljava/lang/Object;
    .end local v14    # "stringReg":Ljava/lang/String;
    .end local v16    # "interpreterResult":Ljava/lang/Object;
    .end local v17    # "interpreterResultDbl":D
    .end local v19    # "throwable":Ljava/lang/Object;
    .end local v30    # "bigIntReg":Ljava/math/BigInteger;
    .end local v33    # "instructionCounting":Z
    .end local p0    # "cx":Lorg/mozilla/javascript/Context;
    throw v0
    :try_end_42
    .catchall {:try_start_42 .. :try_end_42} :catchall_2a

    .line 2635
    .end local v5    # "stackTop":I
    .end local v12    # "iCode":[B
    .end local v13    # "op":I
    .end local v21    # "stack":[Ljava/lang/Object;
    .end local v22    # "sDbl":[D
    .end local v24    # "vars":[Ljava/lang/Object;
    .end local v25    # "varDbls":[D
    .end local v26    # "varAttributes":[I
    .end local v28    # "strings":[Ljava/lang/String;
    .end local v29    # "bigInts":[Ljava/math/BigInteger;
    .restart local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v8    # "indexReg":I
    .restart local v9    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v11    # "DBL_MRK":Ljava/lang/Object;
    .restart local v14    # "stringReg":Ljava/lang/String;
    .restart local v16    # "interpreterResult":Ljava/lang/Object;
    .restart local v17    # "interpreterResultDbl":D
    .restart local v19    # "throwable":Ljava/lang/Object;
    .restart local v30    # "bigIntReg":Ljava/math/BigInteger;
    .restart local v33    # "instructionCounting":Z
    .restart local p0    # "cx":Lorg/mozilla/javascript/Context;
    :catchall_2a
    move-exception v0

    move-object v7, v2

    move v5, v8

    move-object v3, v14

    move-object/from16 v4, v30

    move/from16 v2, v35

    goto :goto_23

    :catchall_2b
    move-exception v0

    const/16 v31, 0x1

    move-object v7, v2

    move v5, v8

    move-object v3, v14

    move-object/from16 v4, v30

    move/from16 v2, v35

    goto :goto_23

    .end local v9    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v33    # "instructionCounting":Z
    .restart local v7    # "stringReg":Ljava/lang/String;
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :catchall_2c
    move-exception v0

    move/from16 v31, v13

    move/from16 v33, v14

    move-object v9, v15

    move/from16 v35, v20

    const/4 v15, 0x2

    const/16 v32, 0x0

    goto :goto_22

    :catchall_2d
    move-exception v0

    move/from16 v31, v13

    move/from16 v33, v14

    move-object v9, v15

    const/4 v15, 0x2

    const/16 v32, 0x0

    const/16 v35, 0x64

    :goto_22
    move-object v14, v7

    move-object v7, v2

    move v5, v8

    move-object v3, v14

    move-object/from16 v4, v30

    move/from16 v2, v35

    .end local v7    # "stringReg":Ljava/lang/String;
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v9    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v33    # "instructionCounting":Z
    goto :goto_23

    .end local v2    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v8    # "indexReg":I
    .end local v9    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v30    # "bigIntReg":Ljava/math/BigInteger;
    .end local v33    # "instructionCounting":Z
    .local v3, "stringReg":Ljava/lang/String;
    .local v4, "bigIntReg":Ljava/math/BigInteger;
    .local v5, "indexReg":I
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v14, "instructionCounting":Z
    .restart local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :catchall_2e
    move-exception v0

    move/from16 v31, v13

    move/from16 v33, v14

    move-object v9, v15

    const/16 v2, 0x64

    const/4 v15, 0x2

    const/16 v32, 0x0

    .line 2636
    .end local v14    # "instructionCounting":Z
    .end local v15    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v0, "ex":Ljava/lang/Throwable;
    .restart local v9    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v33    # "instructionCounting":Z
    :goto_23
    if-nez v19, :cond_73

    .line 2641
    move-object v6, v0

    move-object v14, v3

    move-object/from16 v30, v4

    move v8, v5

    move-object v3, v6

    move-object v6, v7

    move-object/from16 v10, v16

    move-wide/from16 v12, v17

    .line 2647
    .end local v0    # "ex":Ljava/lang/Throwable;
    .end local v4    # "bigIntReg":Ljava/math/BigInteger;
    .end local v5    # "indexReg":I
    .end local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v16    # "interpreterResult":Ljava/lang/Object;
    .end local v17    # "interpreterResultDbl":D
    .end local v19    # "throwable":Ljava/lang/Object;
    .local v3, "throwable":Ljava/lang/Object;
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v8    # "indexReg":I
    .local v10, "interpreterResult":Ljava/lang/Object;
    .local v12, "interpreterResultDbl":D
    .local v14, "stringReg":Ljava/lang/String;
    .restart local v30    # "bigIntReg":Ljava/math/BigInteger;
    :goto_24
    if-nez v3, :cond_59

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 2650
    :cond_59
    const/16 v20, 0x2

    .line 2651
    .local v20, "EX_CATCH_STATE":I
    const/16 v21, 0x1

    .line 2652
    .local v21, "EX_FINALLY_STATE":I
    const/16 v22, 0x0

    .line 2655
    .local v22, "EX_NO_JS_STATE":I
    const/4 v0, 0x0

    .line 2657
    .local v0, "cjump":Lorg/mozilla/javascript/Interpreter$ContinuationJump;
    if-eqz v9, :cond_5a

    iget v4, v9, Lorg/mozilla/javascript/Interpreter$GeneratorState;->operation:I

    if-ne v4, v15, :cond_5a

    iget-object v4, v9, Lorg/mozilla/javascript/Interpreter$GeneratorState;->value:Ljava/lang/Object;

    if-ne v3, v4, :cond_5a

    .line 2660
    const/4 v4, 0x1

    move v5, v4

    move-object v4, v0

    .local v4, "exState":I
    goto/16 :goto_28

    .line 2661
    .end local v4    # "exState":I
    :cond_5a
    instance-of v4, v3, Lorg/mozilla/javascript/JavaScriptException;

    if-eqz v4, :cond_5b

    .line 2662
    const/4 v4, 0x2

    move v5, v4

    move-object v4, v0

    .restart local v4    # "exState":I
    goto/16 :goto_28

    .line 2663
    .end local v4    # "exState":I
    :cond_5b
    instance-of v4, v3, Lorg/mozilla/javascript/EcmaError;

    if-eqz v4, :cond_5c

    .line 2665
    const/4 v4, 0x2

    move v5, v4

    move-object v4, v0

    .restart local v4    # "exState":I
    goto/16 :goto_28

    .line 2666
    .end local v4    # "exState":I
    :cond_5c
    instance-of v4, v3, Lorg/mozilla/javascript/EvaluatorException;

    if-eqz v4, :cond_5d

    .line 2667
    const/4 v4, 0x2

    move v5, v4

    move-object v4, v0

    .restart local v4    # "exState":I
    goto :goto_28

    .line 2668
    .end local v4    # "exState":I
    :cond_5d
    instance-of v4, v3, Lorg/mozilla/javascript/ContinuationPending;

    if-eqz v4, :cond_5e

    .line 2669
    const/4 v4, 0x0

    move v5, v4

    move-object v4, v0

    .restart local v4    # "exState":I
    goto :goto_28

    .line 2670
    .end local v4    # "exState":I
    :cond_5e
    instance-of v4, v3, Ljava/lang/RuntimeException;

    if-eqz v4, :cond_60

    .line 2672
    const/16 v4, 0xd

    invoke-virtual {v1, v4}, Lorg/mozilla/javascript/Context;->hasFeature(I)Z

    move-result v4

    if-eqz v4, :cond_5f

    .line 2673
    move v4, v15

    goto :goto_25

    .line 2674
    :cond_5f
    move/from16 v4, v31

    :goto_25
    move v5, v4

    move-object v4, v0

    .restart local v4    # "exState":I
    goto :goto_28

    .line 2675
    .end local v4    # "exState":I
    :cond_60
    instance-of v4, v3, Ljava/lang/Error;

    if-eqz v4, :cond_62

    .line 2677
    const/16 v4, 0xd

    invoke-virtual {v1, v4}, Lorg/mozilla/javascript/Context;->hasFeature(I)Z

    move-result v4

    if-eqz v4, :cond_61

    .line 2678
    move v4, v15

    goto :goto_26

    .line 2679
    :cond_61
    move/from16 v4, v32

    :goto_26
    move v5, v4

    move-object v4, v0

    .restart local v4    # "exState":I
    goto :goto_28

    .line 2680
    .end local v4    # "exState":I
    :cond_62
    instance-of v4, v3, Lorg/mozilla/javascript/Interpreter$ContinuationJump;

    if-eqz v4, :cond_63

    .line 2682
    const/4 v4, 0x1

    .line 2683
    .restart local v4    # "exState":I
    move-object v0, v3

    check-cast v0, Lorg/mozilla/javascript/Interpreter$ContinuationJump;

    move v5, v4

    move-object v4, v0

    goto :goto_28

    .line 2686
    .end local v4    # "exState":I
    :cond_63
    const/16 v4, 0xd

    invoke-virtual {v1, v4}, Lorg/mozilla/javascript/Context;->hasFeature(I)Z

    move-result v4

    if-eqz v4, :cond_64

    .line 2687
    move v4, v15

    goto :goto_27

    .line 2688
    :cond_64
    move/from16 v4, v31

    :goto_27
    move v5, v4

    move-object v4, v0

    .line 2691
    .end local v0    # "cjump":Lorg/mozilla/javascript/Interpreter$ContinuationJump;
    .local v4, "cjump":Lorg/mozilla/javascript/Interpreter$ContinuationJump;
    .local v5, "exState":I
    :goto_28
    if-eqz v33, :cond_65

    .line 2693
    :try_start_43
    invoke-static {v1, v6, v2}, Lorg/mozilla/javascript/Interpreter;->addInstructionCount(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;I)V
    :try_end_43
    .catch Ljava/lang/RuntimeException; {:try_start_43 .. :try_end_43} :catch_1
    .catch Ljava/lang/Error; {:try_start_43 .. :try_end_43} :catch_0

    goto :goto_29

    .line 2697
    :catch_0
    move-exception v0

    .line 2700
    .local v0, "ex":Ljava/lang/Error;
    move-object v3, v0

    .line 2701
    const/4 v4, 0x0

    .line 2702
    const/4 v5, 0x0

    goto :goto_2a

    .line 2694
    .end local v0    # "ex":Ljava/lang/Error;
    :catch_1
    move-exception v0

    .line 2695
    .local v0, "ex":Ljava/lang/RuntimeException;
    move-object v3, v0

    .line 2696
    const/4 v5, 0x1

    .line 2703
    .end local v0    # "ex":Ljava/lang/RuntimeException;
    :goto_29
    nop

    .line 2705
    :cond_65
    :goto_2a
    iget-object v0, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->debuggerFrame:Lorg/mozilla/javascript/debug/DebugFrame;

    if-eqz v0, :cond_66

    instance-of v0, v3, Ljava/lang/RuntimeException;

    if-eqz v0, :cond_66

    .line 2707
    move-object v2, v3

    check-cast v2, Ljava/lang/RuntimeException;

    .line 2709
    .local v2, "rex":Ljava/lang/RuntimeException;
    :try_start_44
    iget-object v0, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->debuggerFrame:Lorg/mozilla/javascript/debug/DebugFrame;

    invoke-interface {v0, v1, v2}, Lorg/mozilla/javascript/debug/DebugFrame;->onExceptionThrown(Lorg/mozilla/javascript/Context;Ljava/lang/Throwable;)V
    :try_end_44
    .catchall {:try_start_44 .. :try_end_44} :catchall_2f

    .line 2716
    goto :goto_2b

    .line 2710
    :catchall_2f
    move-exception v0

    .line 2713
    .local v0, "ex":Ljava/lang/Throwable;
    move-object v3, v0

    .line 2714
    const/4 v4, 0x0

    .line 2715
    const/4 v5, 0x0

    move-object v2, v3

    move-object v7, v6

    goto :goto_2c

    .line 2720
    .end local v0    # "ex":Ljava/lang/Throwable;
    .end local v2    # "rex":Ljava/lang/RuntimeException;
    :cond_66
    :goto_2b
    move-object v2, v3

    move-object v7, v6

    .end local v3    # "throwable":Ljava/lang/Object;
    .end local v6    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v2, "throwable":Ljava/lang/Object;
    .restart local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    :cond_67
    :goto_2c
    if-eqz v5, :cond_6a

    .line 2721
    if-eq v5, v15, :cond_68

    move/from16 v0, v31

    goto :goto_2d

    :cond_68
    move/from16 v0, v32

    .line 2722
    .local v0, "onlyFinally":Z
    :goto_2d
    invoke-static {v7, v0}, Lorg/mozilla/javascript/Interpreter;->getExceptionHandler(Lorg/mozilla/javascript/Interpreter$CallFrame;Z)I

    move-result v3

    .line 2723
    .end local v8    # "indexReg":I
    .local v3, "indexReg":I
    if-ltz v3, :cond_69

    .line 2727
    move v5, v3

    move-object v15, v9

    move-object/from16 v16, v10

    move-wide/from16 v17, v12

    move-object v3, v14

    move-object/from16 v4, v30

    move/from16 v13, v31

    move/from16 v14, v33

    goto/16 :goto_3

    .line 2723
    :cond_69
    move v8, v3

    .line 2733
    .end local v0    # "onlyFinally":Z
    .end local v3    # "indexReg":I
    .restart local v8    # "indexReg":I
    :cond_6a
    invoke-static {v1, v7, v2}, Lorg/mozilla/javascript/Interpreter;->exitFrame(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;Ljava/lang/Object;)V

    .line 2735
    iget-object v7, v7, Lorg/mozilla/javascript/Interpreter$CallFrame;->parentFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    .line 2736
    if-nez v7, :cond_72

    .line 2737
    nop

    .line 2748
    if-eqz v4, :cond_6d

    .line 2749
    iget-object v0, v4, Lorg/mozilla/javascript/Interpreter$ContinuationJump;->branchFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    if-eqz v0, :cond_6b

    .line 2751
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 2753
    :cond_6b
    iget-object v0, v4, Lorg/mozilla/javascript/Interpreter$ContinuationJump;->capturedFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    if-eqz v0, :cond_6c

    .line 2755
    const/4 v0, -0x1

    .line 2756
    .end local v8    # "indexReg":I
    .local v0, "indexReg":I
    move v5, v0

    move-object v15, v9

    move-object/from16 v16, v10

    move-wide/from16 v17, v12

    move-object v3, v14

    move-object/from16 v4, v30

    move/from16 v13, v31

    move/from16 v14, v33

    goto/16 :goto_3

    .line 2759
    .end local v0    # "indexReg":I
    .restart local v8    # "indexReg":I
    :cond_6c
    iget-object v3, v4, Lorg/mozilla/javascript/Interpreter$ContinuationJump;->result:Ljava/lang/Object;

    .line 2760
    .end local v10    # "interpreterResult":Ljava/lang/Object;
    .local v3, "interpreterResult":Ljava/lang/Object;
    iget-wide v12, v4, Lorg/mozilla/javascript/Interpreter$ContinuationJump;->resultDbl:D

    .line 2761
    const/16 v19, 0x0

    move-object v2, v7

    move-wide v6, v12

    move-object/from16 v0, v19

    .end local v2    # "throwable":Ljava/lang/Object;
    .restart local v19    # "throwable":Ljava/lang/Object;
    goto :goto_2e

    .line 2748
    .end local v3    # "interpreterResult":Ljava/lang/Object;
    .end local v19    # "throwable":Ljava/lang/Object;
    .restart local v2    # "throwable":Ljava/lang/Object;
    .restart local v10    # "interpreterResult":Ljava/lang/Object;
    :cond_6d
    move-object v0, v2

    move-object v2, v7

    move-object v3, v10

    move-wide v6, v12

    .line 2768
    .end local v4    # "cjump":Lorg/mozilla/javascript/Interpreter$ContinuationJump;
    .end local v5    # "exState":I
    .end local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v10    # "interpreterResult":Ljava/lang/Object;
    .end local v12    # "interpreterResultDbl":D
    .end local v20    # "EX_CATCH_STATE":I
    .end local v21    # "EX_FINALLY_STATE":I
    .end local v22    # "EX_NO_JS_STATE":I
    .local v0, "throwable":Ljava/lang/Object;
    .local v2, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "interpreterResult":Ljava/lang/Object;
    .local v6, "interpreterResultDbl":D
    :goto_2e
    iget-object v4, v1, Lorg/mozilla/javascript/Context;->previousInterpreterInvocations:Ljava/util/Deque;

    if-eqz v4, :cond_6e

    iget-object v4, v1, Lorg/mozilla/javascript/Context;->previousInterpreterInvocations:Ljava/util/Deque;

    .line 2769
    invoke-interface {v4}, Ljava/util/Deque;->size()I

    move-result v4

    if-eqz v4, :cond_6e

    .line 2770
    iget-object v4, v1, Lorg/mozilla/javascript/Context;->previousInterpreterInvocations:Ljava/util/Deque;

    invoke-interface {v4}, Ljava/util/Deque;->pop()Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v1, Lorg/mozilla/javascript/Context;->lastInterpreterFrame:Ljava/lang/Object;

    goto :goto_2f

    .line 2773
    :cond_6e
    const/4 v4, 0x0

    iput-object v4, v1, Lorg/mozilla/javascript/Context;->lastInterpreterFrame:Ljava/lang/Object;

    .line 2775
    iput-object v4, v1, Lorg/mozilla/javascript/Context;->previousInterpreterInvocations:Ljava/util/Deque;

    .line 2778
    :goto_2f
    if-eqz v0, :cond_70

    .line 2779
    instance-of v4, v0, Ljava/lang/RuntimeException;

    if-eqz v4, :cond_6f

    .line 2780
    move-object v4, v0

    check-cast v4, Ljava/lang/RuntimeException;

    throw v4

    .line 2783
    :cond_6f
    move-object v4, v0

    check-cast v4, Ljava/lang/Error;

    throw v4

    .line 2786
    :cond_70
    if-eq v3, v11, :cond_71

    .line 2787
    move-object v4, v3

    goto :goto_30

    .line 2788
    :cond_71
    invoke-static {v6, v7}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v4

    .line 2786
    :goto_30
    return-object v4

    .line 2739
    .end local v0    # "throwable":Ljava/lang/Object;
    .end local v3    # "interpreterResult":Ljava/lang/Object;
    .end local v6    # "interpreterResultDbl":D
    .local v2, "throwable":Ljava/lang/Object;
    .restart local v4    # "cjump":Lorg/mozilla/javascript/Interpreter$ContinuationJump;
    .restart local v5    # "exState":I
    .restart local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v10    # "interpreterResult":Ljava/lang/Object;
    .restart local v12    # "interpreterResultDbl":D
    .restart local v20    # "EX_CATCH_STATE":I
    .restart local v21    # "EX_FINALLY_STATE":I
    .restart local v22    # "EX_NO_JS_STATE":I
    :cond_72
    const/16 v36, 0x0

    if-eqz v4, :cond_67

    iget-object v0, v4, Lorg/mozilla/javascript/Interpreter$ContinuationJump;->branchFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    invoke-static {v0, v7}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_67

    .line 2742
    const/4 v0, -0x1

    .line 2743
    .end local v8    # "indexReg":I
    .local v0, "indexReg":I
    move v5, v0

    move-object v15, v9

    move-object/from16 v16, v10

    move-wide/from16 v17, v12

    move-object v3, v14

    move-object/from16 v4, v30

    move/from16 v13, v31

    move/from16 v14, v33

    goto/16 :goto_3

    .line 2638
    .end local v2    # "throwable":Ljava/lang/Object;
    .end local v10    # "interpreterResult":Ljava/lang/Object;
    .end local v12    # "interpreterResultDbl":D
    .end local v14    # "stringReg":Ljava/lang/String;
    .end local v20    # "EX_CATCH_STATE":I
    .end local v21    # "EX_FINALLY_STATE":I
    .end local v22    # "EX_NO_JS_STATE":I
    .end local v30    # "bigIntReg":Ljava/math/BigInteger;
    .local v0, "ex":Ljava/lang/Throwable;
    .local v3, "stringReg":Ljava/lang/String;
    .local v4, "bigIntReg":Ljava/math/BigInteger;
    .local v5, "indexReg":I
    .restart local v16    # "interpreterResult":Ljava/lang/Object;
    .restart local v17    # "interpreterResultDbl":D
    .restart local v19    # "throwable":Ljava/lang/Object;
    :cond_73
    sget-object v2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, v2}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintStream;)V

    .line 2639
    new-instance v2, Ljava/lang/IllegalStateException;

    invoke-direct {v2}, Ljava/lang/IllegalStateException;-><init>()V

    throw v2

    :pswitch_data_0
    .packed-switch -0x56
        :pswitch_95
        :pswitch_94
        :pswitch_93
        :pswitch_92
        :pswitch_91
        :pswitch_90
        :pswitch_8f
        :pswitch_8e
        :pswitch_8d
        :pswitch_8c
        :pswitch_8b
        :pswitch_8a
        :pswitch_89
        :pswitch_88
        :pswitch_87
        :pswitch_86
        :pswitch_85
        :pswitch_84
        :pswitch_83
        :pswitch_0
        :pswitch_82
        :pswitch_81
        :pswitch_80
        :pswitch_7f
        :pswitch_94
        :pswitch_7e
        :pswitch_7d
        :pswitch_7c
        :pswitch_7b
        :pswitch_7a
        :pswitch_79
        :pswitch_78
        :pswitch_77
        :pswitch_76
        :pswitch_75
        :pswitch_74
        :pswitch_73
        :pswitch_72
        :pswitch_71
        :pswitch_70
        :pswitch_6f
        :pswitch_6e
        :pswitch_6d
        :pswitch_6c
        :pswitch_6b
        :pswitch_6a
        :pswitch_69
        :pswitch_68
        :pswitch_67
        :pswitch_66
        :pswitch_65
        :pswitch_64
        :pswitch_63
        :pswitch_62
        :pswitch_61
        :pswitch_60
        :pswitch_5f
        :pswitch_5e
        :pswitch_5d
        :pswitch_5c
        :pswitch_5b
        :pswitch_5a
        :pswitch_59
        :pswitch_58
        :pswitch_57
        :pswitch_56
        :pswitch_55
        :pswitch_54
        :pswitch_53
        :pswitch_52
        :pswitch_51
        :pswitch_50
        :pswitch_4f
        :pswitch_4e
        :pswitch_4d
        :pswitch_4c
        :pswitch_4b
        :pswitch_4a
        :pswitch_49
        :pswitch_48
        :pswitch_47
        :pswitch_46
        :pswitch_45
        :pswitch_44
        :pswitch_43
        :pswitch_42
        :pswitch_41
        :pswitch_0
        :pswitch_40
        :pswitch_3f
        :pswitch_3e
        :pswitch_3d
        :pswitch_3c
        :pswitch_3b
        :pswitch_3a
        :pswitch_39
        :pswitch_39
        :pswitch_39
        :pswitch_38
        :pswitch_38
        :pswitch_37
        :pswitch_37
        :pswitch_37
        :pswitch_37
        :pswitch_39
        :pswitch_39
        :pswitch_36
        :pswitch_35
        :pswitch_34
        :pswitch_34
        :pswitch_34
        :pswitch_34
        :pswitch_33
        :pswitch_32
        :pswitch_31
        :pswitch_30
        :pswitch_2f
        :pswitch_41
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_94
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_13
        :pswitch_13
        :pswitch_13
        :pswitch_12
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_67
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_94
        :pswitch_b
        :pswitch_88
        :pswitch_a
        :pswitch_3a
        :pswitch_34
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method private static processThrowable(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/Interpreter$CallFrame;IZ)Lorg/mozilla/javascript/Interpreter$CallFrame;
    .locals 8
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "throwable"    # Ljava/lang/Object;
    .param p2, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p3, "indexReg"    # I
    .param p4, "instructionCounting"    # Z

    .line 3509
    if-ltz p3, :cond_2

    .line 3513
    iget-boolean v0, p2, Lorg/mozilla/javascript/Interpreter$CallFrame;->frozen:Z

    if-eqz v0, :cond_0

    .line 3515
    invoke-virtual {p2}, Lorg/mozilla/javascript/Interpreter$CallFrame;->cloneFrozen()Lorg/mozilla/javascript/Interpreter$CallFrame;

    move-result-object p2

    .line 3518
    :cond_0
    iget-object v0, p2, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget-object v0, v0, Lorg/mozilla/javascript/InterpreterData;->itsExceptionTable:[I

    .line 3520
    .local v0, "table":[I
    add-int/lit8 v1, p3, 0x2

    aget v1, v0, v1

    iput v1, p2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    .line 3521
    if-eqz p4, :cond_1

    .line 3522
    iget v1, p2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    iput v1, p2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pcPrevBranch:I

    .line 3525
    :cond_1
    iget v1, p2, Lorg/mozilla/javascript/Interpreter$CallFrame;->emptyStackTop:I

    iput v1, p2, Lorg/mozilla/javascript/Interpreter$CallFrame;->savedStackTop:I

    .line 3526
    iget v1, p2, Lorg/mozilla/javascript/Interpreter$CallFrame;->localShift:I

    add-int/lit8 v2, p3, 0x5

    aget v2, v0, v2

    add-int/2addr v1, v2

    .line 3527
    .local v1, "scopeLocal":I
    iget v2, p2, Lorg/mozilla/javascript/Interpreter$CallFrame;->localShift:I

    add-int/lit8 v3, p3, 0x4

    aget v3, v0, v3

    add-int/2addr v2, v3

    .line 3528
    .local v2, "exLocal":I
    iget-object v3, p2, Lorg/mozilla/javascript/Interpreter$CallFrame;->stack:[Ljava/lang/Object;

    aget-object v3, v3, v1

    check-cast v3, Lorg/mozilla/javascript/Scriptable;

    iput-object v3, p2, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    .line 3529
    iget-object v3, p2, Lorg/mozilla/javascript/Interpreter$CallFrame;->stack:[Ljava/lang/Object;

    aput-object p1, v3, v2

    .line 3531
    const/4 p1, 0x0

    .line 3532
    .end local v0    # "table":[I
    .end local v1    # "scopeLocal":I
    .end local v2    # "exLocal":I
    goto :goto_2

    .line 3534
    :cond_2
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/Interpreter$ContinuationJump;

    .line 3537
    .local v0, "cjump":Lorg/mozilla/javascript/Interpreter$ContinuationJump;
    const/4 p1, 0x0

    .line 3539
    iget-object v1, v0, Lorg/mozilla/javascript/Interpreter$ContinuationJump;->branchFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    invoke-static {v1, p2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 3544
    :cond_3
    iget-object v1, v0, Lorg/mozilla/javascript/Interpreter$ContinuationJump;->capturedFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    if-nez v1, :cond_4

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 3548
    :cond_4
    iget-object v1, v0, Lorg/mozilla/javascript/Interpreter$ContinuationJump;->capturedFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    iget v1, v1, Lorg/mozilla/javascript/Interpreter$CallFrame;->frameIndex:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    .line 3549
    .local v1, "rewindCount":I
    iget-object v3, v0, Lorg/mozilla/javascript/Interpreter$ContinuationJump;->branchFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    if-eqz v3, :cond_5

    .line 3550
    iget-object v3, v0, Lorg/mozilla/javascript/Interpreter$ContinuationJump;->branchFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    iget v3, v3, Lorg/mozilla/javascript/Interpreter$CallFrame;->frameIndex:I

    sub-int/2addr v1, v3

    .line 3553
    :cond_5
    const/4 v3, 0x0

    .line 3554
    .local v3, "enterCount":I
    const/4 v4, 0x0

    .line 3556
    .local v4, "enterFrames":[Lorg/mozilla/javascript/Interpreter$CallFrame;
    iget-object v5, v0, Lorg/mozilla/javascript/Interpreter$ContinuationJump;->capturedFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    .line 3557
    .local v5, "x":Lorg/mozilla/javascript/Interpreter$CallFrame;
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_0
    if-eq v6, v1, :cond_9

    .line 3558
    iget-boolean v7, v5, Lorg/mozilla/javascript/Interpreter$CallFrame;->frozen:Z

    if-nez v7, :cond_6

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 3559
    :cond_6
    iget-boolean v7, v5, Lorg/mozilla/javascript/Interpreter$CallFrame;->useActivation:Z

    if-eqz v7, :cond_8

    .line 3560
    if-nez v4, :cond_7

    .line 3564
    sub-int v7, v1, v6

    new-array v4, v7, [Lorg/mozilla/javascript/Interpreter$CallFrame;

    .line 3566
    :cond_7
    aput-object v5, v4, v3

    .line 3567
    add-int/lit8 v3, v3, 0x1

    .line 3569
    :cond_8
    iget-object v5, v5, Lorg/mozilla/javascript/Interpreter$CallFrame;->parentFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    .line 3557
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 3572
    .end local v6    # "i":I
    :cond_9
    :goto_1
    if-eqz v3, :cond_a

    .line 3576
    add-int/lit8 v3, v3, -0x1

    .line 3577
    aget-object v5, v4, v3

    .line 3578
    sget-object v6, Lorg/mozilla/javascript/ScriptRuntime;->emptyArgs:[Ljava/lang/Object;

    invoke-static {p0, v5, v6, v2}, Lorg/mozilla/javascript/Interpreter;->enterFrame(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;[Ljava/lang/Object;Z)V

    goto :goto_1

    .line 3585
    :cond_a
    iget-object v2, v0, Lorg/mozilla/javascript/Interpreter$ContinuationJump;->capturedFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    invoke-virtual {v2}, Lorg/mozilla/javascript/Interpreter$CallFrame;->cloneFrozen()Lorg/mozilla/javascript/Interpreter$CallFrame;

    move-result-object p2

    .line 3586
    iget-object v2, v0, Lorg/mozilla/javascript/Interpreter$ContinuationJump;->result:Ljava/lang/Object;

    iget-wide v6, v0, Lorg/mozilla/javascript/Interpreter$ContinuationJump;->resultDbl:D

    invoke-static {p2, v2, v6, v7}, Lorg/mozilla/javascript/Interpreter;->setCallResult(Lorg/mozilla/javascript/Interpreter$CallFrame;Ljava/lang/Object;D)V

    .line 3589
    .end local v0    # "cjump":Lorg/mozilla/javascript/Interpreter$ContinuationJump;
    .end local v1    # "rewindCount":I
    .end local v3    # "enterCount":I
    .end local v4    # "enterFrames":[Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v5    # "x":Lorg/mozilla/javascript/Interpreter$CallFrame;
    :goto_2
    iput-object p1, p2, Lorg/mozilla/javascript/Interpreter$CallFrame;->throwable:Ljava/lang/Object;

    .line 3590
    return-object p2
.end method

.method public static restartContinuation(Lorg/mozilla/javascript/NativeContinuation;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7
    .param p0, "c"    # Lorg/mozilla/javascript/NativeContinuation;
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 1192
    invoke-static {p1}, Lorg/mozilla/javascript/ScriptRuntime;->hasTopCall(Lorg/mozilla/javascript/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1193
    const/4 v4, 0x0

    iget-boolean v6, p1, Lorg/mozilla/javascript/Context;->isTopLevelStrict:Z

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v5, p3

    .end local p0    # "c":Lorg/mozilla/javascript/NativeContinuation;
    .end local p1    # "cx":Lorg/mozilla/javascript/Context;
    .end local p2    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local p3    # "args":[Ljava/lang/Object;
    .local v1, "c":Lorg/mozilla/javascript/NativeContinuation;
    .local v2, "cx":Lorg/mozilla/javascript/Context;
    .local v3, "scope":Lorg/mozilla/javascript/Scriptable;
    .local v5, "args":[Ljava/lang/Object;
    invoke-static/range {v1 .. v6}, Lorg/mozilla/javascript/ScriptRuntime;->doTopCall(Lorg/mozilla/javascript/Callable;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Z)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 1197
    .end local v1    # "c":Lorg/mozilla/javascript/NativeContinuation;
    .end local v2    # "cx":Lorg/mozilla/javascript/Context;
    .end local v3    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local v5    # "args":[Ljava/lang/Object;
    .restart local p0    # "c":Lorg/mozilla/javascript/NativeContinuation;
    .restart local p1    # "cx":Lorg/mozilla/javascript/Context;
    .restart local p2    # "scope":Lorg/mozilla/javascript/Scriptable;
    .restart local p3    # "args":[Ljava/lang/Object;
    :cond_0
    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v5, p3

    .end local p0    # "c":Lorg/mozilla/javascript/NativeContinuation;
    .end local p1    # "cx":Lorg/mozilla/javascript/Context;
    .end local p2    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local p3    # "args":[Ljava/lang/Object;
    .restart local v1    # "c":Lorg/mozilla/javascript/NativeContinuation;
    .restart local v2    # "cx":Lorg/mozilla/javascript/Context;
    .restart local v3    # "scope":Lorg/mozilla/javascript/Scriptable;
    .restart local v5    # "args":[Ljava/lang/Object;
    array-length p0, v5

    if-nez p0, :cond_1

    .line 1198
    sget-object p0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .local p0, "arg":Ljava/lang/Object;
    goto :goto_0

    .line 1200
    .end local p0    # "arg":Ljava/lang/Object;
    :cond_1
    const/4 p0, 0x0

    aget-object p0, v5, p0

    .line 1203
    .restart local p0    # "arg":Ljava/lang/Object;
    :goto_0
    invoke-virtual {v1}, Lorg/mozilla/javascript/NativeContinuation;->getImplementation()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/javascript/Interpreter$CallFrame;

    .line 1204
    .local p1, "capturedFrame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    if-nez p1, :cond_2

    .line 1206
    return-object p0

    .line 1209
    :cond_2
    new-instance p2, Lorg/mozilla/javascript/Interpreter$ContinuationJump;

    const/4 p3, 0x0

    invoke-direct {p2, v1, p3}, Lorg/mozilla/javascript/Interpreter$ContinuationJump;-><init>(Lorg/mozilla/javascript/NativeContinuation;Lorg/mozilla/javascript/Interpreter$CallFrame;)V

    .line 1211
    .local p2, "cjump":Lorg/mozilla/javascript/Interpreter$ContinuationJump;
    iput-object p0, p2, Lorg/mozilla/javascript/Interpreter$ContinuationJump;->result:Ljava/lang/Object;

    .line 1212
    invoke-static {v2, p3, p2}, Lorg/mozilla/javascript/Interpreter;->interpretLoop(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    return-object p3
.end method

.method public static resumeGenerator(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;ILjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "operation"    # I
    .param p3, "savedState"    # Ljava/lang/Object;
    .param p4, "value"    # Ljava/lang/Object;

    .line 1174
    move-object v0, p3

    check-cast v0, Lorg/mozilla/javascript/Interpreter$CallFrame;

    .line 1175
    .local v0, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    new-instance v1, Lorg/mozilla/javascript/Interpreter$GeneratorState;

    invoke-direct {v1, p2, p4}, Lorg/mozilla/javascript/Interpreter$GeneratorState;-><init>(ILjava/lang/Object;)V

    .line 1176
    .local v1, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    const/4 v2, 0x2

    if-ne p2, v2, :cond_1

    .line 1178
    :try_start_0
    invoke-static {p0, v0, v1}, Lorg/mozilla/javascript/Interpreter;->interpretLoop(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v2

    .line 1179
    :catch_0
    move-exception v2

    .line 1181
    .local v2, "e":Ljava/lang/RuntimeException;
    if-ne v2, p4, :cond_0

    .line 1183
    .end local v2    # "e":Ljava/lang/RuntimeException;
    sget-object v2, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    return-object v2

    .line 1181
    .restart local v2    # "e":Ljava/lang/RuntimeException;
    :cond_0
    throw v2

    .line 1185
    .end local v2    # "e":Ljava/lang/RuntimeException;
    :cond_1
    invoke-static {p0, v0, v1}, Lorg/mozilla/javascript/Interpreter;->interpretLoop(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 1186
    .local v2, "result":Ljava/lang/Object;
    iget-object v3, v1, Lorg/mozilla/javascript/Interpreter$GeneratorState;->returnedException:Ljava/lang/RuntimeException;

    if-nez v3, :cond_2

    .line 1187
    return-object v2

    .line 1186
    :cond_2
    iget-object v3, v1, Lorg/mozilla/javascript/Interpreter$GeneratorState;->returnedException:Ljava/lang/RuntimeException;

    throw v3
.end method

.method private static setCallResult(Lorg/mozilla/javascript/Interpreter$CallFrame;Ljava/lang/Object;D)V
    .locals 2
    .param p0, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p1, "callResult"    # Ljava/lang/Object;
    .param p2, "callResultDbl"    # D

    .line 3780
    iget v0, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->savedCallOp:I

    const/16 v1, 0x2b

    if-eq v0, v1, :cond_2

    iget v0, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->savedCallOp:I

    const/16 v1, -0x55

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 3783
    :cond_0
    iget v0, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->savedCallOp:I

    const/16 v1, 0x1e

    if-ne v0, v1, :cond_1

    .line 3787
    instance-of v0, p1, Lorg/mozilla/javascript/Scriptable;

    if-eqz v0, :cond_3

    .line 3788
    iget-object v0, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->stack:[Ljava/lang/Object;

    iget v1, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->savedStackTop:I

    aput-object p1, v0, v1

    goto :goto_1

    .line 3791
    :cond_1
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    goto :goto_1

    .line 3781
    :cond_2
    :goto_0
    iget-object v0, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->stack:[Ljava/lang/Object;

    iget v1, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->savedStackTop:I

    aput-object p1, v0, v1

    .line 3782
    iget-object v0, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->sDbl:[D

    iget v1, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->savedStackTop:I

    aput-wide p2, v0, v1

    .line 3793
    :cond_3
    :goto_1
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->savedCallOp:I

    .line 3794
    return-void
.end method

.method private static stack_boolean(Lorg/mozilla/javascript/Interpreter$CallFrame;I)Z
    .locals 8
    .param p0, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p1, "i"    # I

    .line 3873
    iget-object v0, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->stack:[Ljava/lang/Object;

    aget-object v0, v0, p1

    .line 3874
    .local v0, "x":Ljava/lang/Object;
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, v0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    .line 3875
    return v2

    .line 3876
    :cond_0
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v1, v0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    .line 3877
    return v3

    .line 3878
    :cond_1
    sget-object v1, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    const-wide/16 v4, 0x0

    if-ne v0, v1, :cond_3

    .line 3879
    iget-object v1, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->sDbl:[D

    aget-wide v6, v1, p1

    .line 3880
    .local v6, "d":D
    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    move-result v1

    if-nez v1, :cond_2

    cmpl-double v1, v6, v4

    if-eqz v1, :cond_2

    goto :goto_0

    :cond_2
    move v2, v3

    :goto_0
    return v2

    .line 3881
    .end local v6    # "d":D
    :cond_3
    if-eqz v0, :cond_8

    sget-object v1, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-ne v0, v1, :cond_4

    goto :goto_2

    .line 3883
    :cond_4
    instance-of v1, v0, Ljava/math/BigInteger;

    if-eqz v1, :cond_5

    .line 3884
    sget-object v1, Ljava/math/BigInteger;->ZERO:Ljava/math/BigInteger;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    xor-int/2addr v1, v2

    return v1

    .line 3885
    :cond_5
    instance-of v1, v0, Ljava/lang/Number;

    if-eqz v1, :cond_7

    .line 3886
    move-object v1, v0

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v6

    .line 3887
    .restart local v6    # "d":D
    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    move-result v1

    if-nez v1, :cond_6

    cmpl-double v1, v6, v4

    if-eqz v1, :cond_6

    goto :goto_1

    :cond_6
    move v2, v3

    :goto_1
    return v2

    .line 3889
    .end local v6    # "d":D
    :cond_7
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->toBoolean(Ljava/lang/Object;)Z

    move-result v1

    return v1

    .line 3882
    :cond_8
    :goto_2
    return v3
.end method

.method private static stack_double(Lorg/mozilla/javascript/Interpreter$CallFrame;I)D
    .locals 4
    .param p0, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p1, "i"    # I

    .line 3857
    iget-object v0, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->stack:[Ljava/lang/Object;

    aget-object v0, v0, p1

    .line 3858
    .local v0, "x":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-eq v0, v1, :cond_0

    .line 3859
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->toNumber(Ljava/lang/Object;)D

    move-result-wide v1

    return-wide v1

    .line 3861
    :cond_0
    iget-object v1, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->sDbl:[D

    aget-wide v2, v1, p1

    return-wide v2
.end method

.method private static stack_int32(Lorg/mozilla/javascript/Interpreter$CallFrame;I)I
    .locals 4
    .param p0, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p1, "i"    # I

    .line 3849
    iget-object v0, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->stack:[Ljava/lang/Object;

    aget-object v0, v0, p1

    .line 3850
    .local v0, "x":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v0, v1, :cond_0

    .line 3851
    iget-object v1, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->sDbl:[D

    aget-wide v2, v1, p1

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->toInt32(D)I

    move-result v1

    return v1

    .line 3853
    :cond_0
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->toInt32(Ljava/lang/Object;)I

    move-result v1

    return v1
.end method

.method private static stack_numeric(Lorg/mozilla/javascript/Interpreter$CallFrame;I)Ljava/lang/Number;
    .locals 4
    .param p0, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p1, "i"    # I

    .line 3865
    iget-object v0, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->stack:[Ljava/lang/Object;

    aget-object v0, v0, p1

    .line 3866
    .local v0, "x":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-eq v0, v1, :cond_0

    .line 3867
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->toNumeric(Ljava/lang/Object;)Ljava/lang/Number;

    move-result-object v1

    return-object v1

    .line 3869
    :cond_0
    iget-object v1, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->sDbl:[D

    aget-wide v2, v1, p1

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    return-object v1
.end method

.method private static thawGenerator(Lorg/mozilla/javascript/Interpreter$CallFrame;ILorg/mozilla/javascript/Interpreter$GeneratorState;I)Ljava/lang/Object;
    .locals 4
    .param p0, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p1, "stackTop"    # I
    .param p2, "generatorState"    # Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .param p3, "op"    # I

    .line 3623
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->frozen:Z

    .line 3624
    iget-object v0, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget-object v0, v0, Lorg/mozilla/javascript/InterpreterData;->itsICode:[B

    iget v1, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    invoke-static {v0, v1}, Lorg/mozilla/javascript/Interpreter;->getIndex([BI)I

    move-result v0

    .line 3625
    .local v0, "sourceLine":I
    iget v1, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    const/4 v2, 0x2

    add-int/2addr v1, v2

    iput v1, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    .line 3626
    iget v1, p2, Lorg/mozilla/javascript/Interpreter$GeneratorState;->operation:I

    const/4 v3, 0x1

    if-ne v1, v3, :cond_0

    .line 3629
    new-instance v1, Lorg/mozilla/javascript/JavaScriptException;

    iget-object v2, p2, Lorg/mozilla/javascript/Interpreter$GeneratorState;->value:Ljava/lang/Object;

    iget-object v3, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget-object v3, v3, Lorg/mozilla/javascript/InterpreterData;->itsSourceFile:Ljava/lang/String;

    invoke-direct {v1, v2, v3, v0}, Lorg/mozilla/javascript/JavaScriptException;-><init>(Ljava/lang/Object;Ljava/lang/String;I)V

    return-object v1

    .line 3632
    :cond_0
    iget v1, p2, Lorg/mozilla/javascript/Interpreter$GeneratorState;->operation:I

    if-ne v1, v2, :cond_1

    .line 3633
    iget-object v1, p2, Lorg/mozilla/javascript/Interpreter$GeneratorState;->value:Ljava/lang/Object;

    return-object v1

    .line 3635
    :cond_1
    iget v1, p2, Lorg/mozilla/javascript/Interpreter$GeneratorState;->operation:I

    if-nez v1, :cond_4

    .line 3636
    const/16 v1, 0x4e

    if-eq p3, v1, :cond_2

    const/16 v1, -0x49

    if-ne p3, v1, :cond_3

    .line 3637
    :cond_2
    iget-object v1, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->stack:[Ljava/lang/Object;

    iget-object v2, p2, Lorg/mozilla/javascript/Interpreter$GeneratorState;->value:Ljava/lang/Object;

    aput-object v2, v1, p1

    .line 3639
    :cond_3
    sget-object v1, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    return-object v1

    .line 3635
    :cond_4
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method


# virtual methods
.method public captureStackInfo(Lorg/mozilla/javascript/RhinoException;)V
    .locals 8
    .param p1, "ex"    # Lorg/mozilla/javascript/RhinoException;

    .line 933
    invoke-static {}, Lorg/mozilla/javascript/Context;->getCurrentContext()Lorg/mozilla/javascript/Context;

    move-result-object v0

    .line 934
    .local v0, "cx":Lorg/mozilla/javascript/Context;
    if-eqz v0, :cond_8

    iget-object v1, v0, Lorg/mozilla/javascript/Context;->lastInterpreterFrame:Ljava/lang/Object;

    if-nez v1, :cond_0

    goto/16 :goto_5

    .line 942
    :cond_0
    iget-object v1, v0, Lorg/mozilla/javascript/Context;->previousInterpreterInvocations:Ljava/util/Deque;

    const/4 v2, 0x1

    if-eqz v1, :cond_3

    iget-object v1, v0, Lorg/mozilla/javascript/Context;->previousInterpreterInvocations:Ljava/util/Deque;

    .line 943
    invoke-interface {v1}, Ljava/util/Deque;->size()I

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    .line 946
    :cond_1
    iget-object v1, v0, Lorg/mozilla/javascript/Context;->previousInterpreterInvocations:Ljava/util/Deque;

    invoke-interface {v1}, Ljava/util/Deque;->size()I

    move-result v1

    .line 947
    .local v1, "previousCount":I
    iget-object v3, v0, Lorg/mozilla/javascript/Context;->previousInterpreterInvocations:Ljava/util/Deque;

    invoke-interface {v3}, Ljava/util/Deque;->peek()Ljava/lang/Object;

    move-result-object v3

    iget-object v4, v0, Lorg/mozilla/javascript/Context;->lastInterpreterFrame:Ljava/lang/Object;

    if-ne v3, v4, :cond_2

    .line 952
    add-int/lit8 v1, v1, -0x1

    .line 954
    :cond_2
    add-int/lit8 v3, v1, 0x1

    new-array v3, v3, [Lorg/mozilla/javascript/Interpreter$CallFrame;

    .line 956
    .local v3, "array":[Lorg/mozilla/javascript/Interpreter$CallFrame;
    new-instance v4, Ljava/util/ArrayList;

    iget-object v5, v0, Lorg/mozilla/javascript/Context;->previousInterpreterInvocations:Ljava/util/Deque;

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 957
    .local v4, "tempList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    invoke-static {v4}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    .line 958
    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    goto :goto_1

    .line 944
    .end local v1    # "previousCount":I
    .end local v3    # "array":[Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v4    # "tempList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    :cond_3
    :goto_0
    new-array v3, v2, [Lorg/mozilla/javascript/Interpreter$CallFrame;

    .line 960
    .restart local v3    # "array":[Lorg/mozilla/javascript/Interpreter$CallFrame;
    :goto_1
    array-length v1, v3

    sub-int/2addr v1, v2

    iget-object v4, v0, Lorg/mozilla/javascript/Context;->lastInterpreterFrame:Ljava/lang/Object;

    check-cast v4, Lorg/mozilla/javascript/Interpreter$CallFrame;

    aput-object v4, v3, v1

    .line 962
    const/4 v1, 0x0

    .line 963
    .local v1, "interpreterFrameCount":I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_2
    array-length v5, v3

    if-eq v4, v5, :cond_4

    .line 964
    aget-object v5, v3, v4

    iget v5, v5, Lorg/mozilla/javascript/Interpreter$CallFrame;->frameIndex:I

    add-int/2addr v5, v2

    add-int/2addr v1, v5

    .line 963
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 967
    .end local v4    # "i":I
    :cond_4
    new-array v2, v1, [I

    .line 970
    .local v2, "linePC":[I
    move v4, v1

    .line 971
    .local v4, "linePCIndex":I
    array-length v5, v3

    .local v5, "i":I
    :goto_3
    if-eqz v5, :cond_6

    .line 972
    add-int/lit8 v5, v5, -0x1

    .line 973
    aget-object v6, v3, v5

    .line 974
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    :goto_4
    if-eqz v6, :cond_5

    .line 975
    add-int/lit8 v4, v4, -0x1

    .line 976
    iget v7, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->pcSourceLineStart:I

    aput v7, v2, v4

    .line 977
    iget-object v6, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->parentFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    goto :goto_4

    .line 979
    .end local v6    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    :cond_5
    goto :goto_3

    .line 980
    .end local v5    # "i":I
    :cond_6
    if-eqz v4, :cond_7

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 982
    :cond_7
    iput-object v3, p1, Lorg/mozilla/javascript/RhinoException;->interpreterStackInfo:Ljava/lang/Object;

    .line 983
    iput-object v2, p1, Lorg/mozilla/javascript/RhinoException;->interpreterLineData:[I

    .line 984
    return-void

    .line 936
    .end local v1    # "interpreterFrameCount":I
    .end local v2    # "linePC":[I
    .end local v3    # "array":[Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v4    # "linePCIndex":I
    :cond_8
    :goto_5
    const/4 v1, 0x0

    iput-object v1, p1, Lorg/mozilla/javascript/RhinoException;->interpreterStackInfo:Ljava/lang/Object;

    .line 937
    iput-object v1, p1, Lorg/mozilla/javascript/RhinoException;->interpreterLineData:[I

    .line 938
    return-void
.end method

.method public compile(Lorg/mozilla/javascript/CompilerEnvirons;Lorg/mozilla/javascript/ast/ScriptNode;Ljava/lang/String;Z)Ljava/lang/Object;
    .locals 2
    .param p1, "compilerEnv"    # Lorg/mozilla/javascript/CompilerEnvirons;
    .param p2, "tree"    # Lorg/mozilla/javascript/ast/ScriptNode;
    .param p3, "rawSource"    # Ljava/lang/String;
    .param p4, "returnFunction"    # Z

    .line 442
    new-instance v0, Lorg/mozilla/javascript/CodeGenerator;

    invoke-direct {v0}, Lorg/mozilla/javascript/CodeGenerator;-><init>()V

    .line 443
    .local v0, "cgen":Lorg/mozilla/javascript/CodeGenerator;
    invoke-virtual {v0, p1, p2, p3, p4}, Lorg/mozilla/javascript/CodeGenerator;->compile(Lorg/mozilla/javascript/CompilerEnvirons;Lorg/mozilla/javascript/ast/ScriptNode;Ljava/lang/String;Z)Lorg/mozilla/javascript/InterpreterData;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/javascript/Interpreter;->itsData:Lorg/mozilla/javascript/InterpreterData;

    .line 444
    iget-object v1, p0, Lorg/mozilla/javascript/Interpreter;->itsData:Lorg/mozilla/javascript/InterpreterData;

    return-object v1
.end method

.method public createFunctionObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Ljava/lang/Object;)Lorg/mozilla/javascript/Function;
    .locals 1
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "bytecode"    # Ljava/lang/Object;
    .param p4, "staticSecurityDomain"    # Ljava/lang/Object;

    .line 463
    iget-object v0, p0, Lorg/mozilla/javascript/Interpreter;->itsData:Lorg/mozilla/javascript/InterpreterData;

    if-eq p3, v0, :cond_0

    .line 464
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 466
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/Interpreter;->itsData:Lorg/mozilla/javascript/InterpreterData;

    invoke-static {p1, p2, v0, p4}, Lorg/mozilla/javascript/InterpretedFunction;->createFunction(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/InterpreterData;Ljava/lang/Object;)Lorg/mozilla/javascript/InterpretedFunction;

    move-result-object v0

    return-object v0
.end method

.method public createScriptObject(Ljava/lang/Object;Ljava/lang/Object;)Lorg/mozilla/javascript/Script;
    .locals 1
    .param p1, "bytecode"    # Ljava/lang/Object;
    .param p2, "staticSecurityDomain"    # Ljava/lang/Object;

    .line 449
    iget-object v0, p0, Lorg/mozilla/javascript/Interpreter;->itsData:Lorg/mozilla/javascript/InterpreterData;

    if-eq p1, v0, :cond_0

    .line 450
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 452
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/Interpreter;->itsData:Lorg/mozilla/javascript/InterpreterData;

    invoke-static {v0, p2}, Lorg/mozilla/javascript/InterpretedFunction;->createScript(Lorg/mozilla/javascript/InterpreterData;Ljava/lang/Object;)Lorg/mozilla/javascript/InterpretedFunction;

    move-result-object v0

    return-object v0
.end method

.method public getPatchedStack(Lorg/mozilla/javascript/RhinoException;Ljava/lang/String;)Ljava/lang/String;
    .locals 13
    .param p1, "ex"    # Lorg/mozilla/javascript/RhinoException;
    .param p2, "nativeStackTrace"    # Ljava/lang/String;

    .line 1000
    const-string v0, "org.mozilla.javascript.Interpreter.interpretLoop"

    .line 1001
    .local v0, "tag":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit16 v2, v2, 0x3e8

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 1002
    .local v1, "sb":Ljava/lang/StringBuilder;
    const-string v2, "line.separator"

    invoke-static {v2}, Lorg/mozilla/javascript/SecurityUtilities;->getSystemProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1004
    .local v2, "lineSeparator":Ljava/lang/String;
    iget-object v3, p1, Lorg/mozilla/javascript/RhinoException;->interpreterStackInfo:Ljava/lang/Object;

    check-cast v3, [Lorg/mozilla/javascript/Interpreter$CallFrame;

    .line 1005
    .local v3, "array":[Lorg/mozilla/javascript/Interpreter$CallFrame;
    iget-object v4, p1, Lorg/mozilla/javascript/RhinoException;->interpreterLineData:[I

    .line 1006
    .local v4, "linePC":[I
    array-length v5, v3

    .line 1007
    .local v5, "arrayIndex":I
    array-length v6, v4

    .line 1008
    .local v6, "linePCIndex":I
    const/4 v7, 0x0

    .line 1009
    .local v7, "offset":I
    :goto_0
    if-eqz v5, :cond_7

    .line 1010
    add-int/lit8 v5, v5, -0x1

    .line 1011
    invoke-virtual {p2, v0, v7}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v8

    .line 1012
    .local v8, "pos":I
    if-gez v8, :cond_0

    .line 1013
    goto/16 :goto_4

    .line 1017
    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v9

    add-int/2addr v8, v9

    .line 1019
    :goto_1
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v9

    if-eq v8, v9, :cond_2

    .line 1020
    invoke-virtual {p2, v8}, Ljava/lang/String;->charAt(I)C

    move-result v9

    .line 1021
    .local v9, "c":C
    const/16 v10, 0xa

    if-eq v9, v10, :cond_2

    const/16 v10, 0xd

    if-ne v9, v10, :cond_1

    .line 1022
    goto :goto_2

    .line 1019
    .end local v9    # "c":C
    :cond_1
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 1025
    :cond_2
    :goto_2
    invoke-virtual {v1, p2, v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 1026
    move v7, v8

    .line 1028
    aget-object v9, v3, v5

    .line 1029
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    :goto_3
    if-eqz v9, :cond_6

    .line 1030
    if-nez v6, :cond_3

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 1031
    :cond_3
    add-int/lit8 v6, v6, -0x1

    .line 1032
    iget-object v10, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    .line 1033
    .local v10, "idata":Lorg/mozilla/javascript/InterpreterData;
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1034
    const-string v11, "\tat script"

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1035
    iget-object v11, v10, Lorg/mozilla/javascript/InterpreterData;->itsName:Ljava/lang/String;

    if-eqz v11, :cond_4

    iget-object v11, v10, Lorg/mozilla/javascript/InterpreterData;->itsName:Ljava/lang/String;

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v11

    if-eqz v11, :cond_4

    .line 1036
    const/16 v11, 0x2e

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1037
    iget-object v11, v10, Lorg/mozilla/javascript/InterpreterData;->itsName:Ljava/lang/String;

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1039
    :cond_4
    const/16 v11, 0x28

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1040
    iget-object v11, v10, Lorg/mozilla/javascript/InterpreterData;->itsSourceFile:Ljava/lang/String;

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1041
    aget v11, v4, v6

    .line 1042
    .local v11, "pc":I
    if-ltz v11, :cond_5

    .line 1044
    const/16 v12, 0x3a

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1045
    iget-object v12, v10, Lorg/mozilla/javascript/InterpreterData;->itsICode:[B

    invoke-static {v12, v11}, Lorg/mozilla/javascript/Interpreter;->getIndex([BI)I

    move-result v12

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1047
    :cond_5
    const/16 v12, 0x29

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1048
    iget-object v9, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->parentFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    .line 1049
    .end local v10    # "idata":Lorg/mozilla/javascript/InterpreterData;
    .end local v11    # "pc":I
    goto :goto_3

    .line 1050
    .end local v8    # "pos":I
    .end local v9    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    :cond_6
    goto :goto_0

    .line 1051
    :cond_7
    :goto_4
    invoke-virtual {p2, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1053
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    return-object v8
.end method

.method public getScriptStack(Lorg/mozilla/javascript/RhinoException;)Ljava/util/List;
    .locals 11
    .param p1, "ex"    # Lorg/mozilla/javascript/RhinoException;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/javascript/RhinoException;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1058
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/Interpreter;->getScriptStackElements(Lorg/mozilla/javascript/RhinoException;)[[Lorg/mozilla/javascript/ScriptStackElement;

    move-result-object v0

    .line 1059
    .local v0, "stack":[[Lorg/mozilla/javascript/ScriptStackElement;
    new-instance v1, Ljava/util/ArrayList;

    array-length v2, v0

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 1060
    .local v1, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const-string v2, "line.separator"

    invoke-static {v2}, Lorg/mozilla/javascript/SecurityUtilities;->getSystemProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1061
    .local v2, "lineSeparator":Ljava/lang/String;
    array-length v3, v0

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, v3, :cond_1

    aget-object v6, v0, v5

    .line 1062
    .local v6, "group":[Lorg/mozilla/javascript/ScriptStackElement;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 1063
    .local v7, "sb":Ljava/lang/StringBuilder;
    array-length v8, v6

    move v9, v4

    :goto_1
    if-ge v9, v8, :cond_0

    aget-object v10, v6, v9

    .line 1064
    .local v10, "elem":Lorg/mozilla/javascript/ScriptStackElement;
    invoke-virtual {v10, v7}, Lorg/mozilla/javascript/ScriptStackElement;->renderJavaStyle(Ljava/lang/StringBuilder;)V

    .line 1065
    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1063
    .end local v10    # "elem":Lorg/mozilla/javascript/ScriptStackElement;
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    .line 1067
    :cond_0
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1061
    .end local v6    # "group":[Lorg/mozilla/javascript/ScriptStackElement;
    .end local v7    # "sb":Ljava/lang/StringBuilder;
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 1069
    :cond_1
    return-object v1
.end method

.method public getScriptStackElements(Lorg/mozilla/javascript/RhinoException;)[[Lorg/mozilla/javascript/ScriptStackElement;
    .locals 13
    .param p1, "ex"    # Lorg/mozilla/javascript/RhinoException;

    .line 1073
    iget-object v0, p1, Lorg/mozilla/javascript/RhinoException;->interpreterStackInfo:Ljava/lang/Object;

    if-nez v0, :cond_0

    .line 1074
    const/4 v0, 0x0

    return-object v0

    .line 1077
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1079
    .local v0, "list":Ljava/util/List;, "Ljava/util/List<[Lorg/mozilla/javascript/ScriptStackElement;>;"
    iget-object v1, p1, Lorg/mozilla/javascript/RhinoException;->interpreterStackInfo:Ljava/lang/Object;

    check-cast v1, [Lorg/mozilla/javascript/Interpreter$CallFrame;

    .line 1080
    .local v1, "array":[Lorg/mozilla/javascript/Interpreter$CallFrame;
    iget-object v2, p1, Lorg/mozilla/javascript/RhinoException;->interpreterLineData:[I

    .line 1081
    .local v2, "linePC":[I
    array-length v3, v1

    .line 1082
    .local v3, "arrayIndex":I
    array-length v4, v2

    .line 1083
    .local v4, "linePCIndex":I
    :goto_0
    if-eqz v3, :cond_5

    .line 1084
    add-int/lit8 v3, v3, -0x1

    .line 1085
    aget-object v5, v1, v3

    .line 1086
    .local v5, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 1087
    .local v6, "group":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ScriptStackElement;>;"
    :goto_1
    if-eqz v5, :cond_4

    .line 1088
    if-nez v4, :cond_1

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 1089
    :cond_1
    add-int/lit8 v4, v4, -0x1

    .line 1090
    iget-object v7, v5, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    .line 1091
    .local v7, "idata":Lorg/mozilla/javascript/InterpreterData;
    iget-object v8, v7, Lorg/mozilla/javascript/InterpreterData;->itsSourceFile:Ljava/lang/String;

    .line 1092
    .local v8, "fileName":Ljava/lang/String;
    const/4 v9, 0x0

    .line 1093
    .local v9, "functionName":Ljava/lang/String;
    const/4 v10, -0x1

    .line 1094
    .local v10, "lineNumber":I
    aget v11, v2, v4

    .line 1095
    .local v11, "pc":I
    if-ltz v11, :cond_2

    .line 1096
    iget-object v12, v7, Lorg/mozilla/javascript/InterpreterData;->itsICode:[B

    invoke-static {v12, v11}, Lorg/mozilla/javascript/Interpreter;->getIndex([BI)I

    move-result v10

    .line 1098
    :cond_2
    iget-object v12, v7, Lorg/mozilla/javascript/InterpreterData;->itsName:Ljava/lang/String;

    if-eqz v12, :cond_3

    iget-object v12, v7, Lorg/mozilla/javascript/InterpreterData;->itsName:Ljava/lang/String;

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v12

    if-eqz v12, :cond_3

    .line 1099
    iget-object v9, v7, Lorg/mozilla/javascript/InterpreterData;->itsName:Ljava/lang/String;

    .line 1101
    :cond_3
    iget-object v5, v5, Lorg/mozilla/javascript/Interpreter$CallFrame;->parentFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    .line 1102
    new-instance v12, Lorg/mozilla/javascript/ScriptStackElement;

    invoke-direct {v12, v8, v9, v10}, Lorg/mozilla/javascript/ScriptStackElement;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-interface {v6, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1103
    .end local v7    # "idata":Lorg/mozilla/javascript/InterpreterData;
    .end local v8    # "fileName":Ljava/lang/String;
    .end local v9    # "functionName":Ljava/lang/String;
    .end local v10    # "lineNumber":I
    .end local v11    # "pc":I
    goto :goto_1

    .line 1104
    :cond_4
    const/4 v7, 0x0

    new-array v7, v7, [Lorg/mozilla/javascript/ScriptStackElement;

    invoke-interface {v6, v7}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [Lorg/mozilla/javascript/ScriptStackElement;

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1105
    .end local v5    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v6    # "group":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ScriptStackElement;>;"
    goto :goto_0

    .line 1106
    :cond_5
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    new-array v5, v5, [[Lorg/mozilla/javascript/ScriptStackElement;

    invoke-interface {v0, v5}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [[Lorg/mozilla/javascript/ScriptStackElement;

    return-object v5
.end method

.method public getSourcePositionFromStack(Lorg/mozilla/javascript/Context;[I)Ljava/lang/String;
    .locals 5
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "linep"    # [I

    .line 988
    iget-object v0, p1, Lorg/mozilla/javascript/Context;->lastInterpreterFrame:Ljava/lang/Object;

    check-cast v0, Lorg/mozilla/javascript/Interpreter$CallFrame;

    .line 989
    .local v0, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    iget-object v1, v0, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    .line 990
    .local v1, "idata":Lorg/mozilla/javascript/InterpreterData;
    iget v2, v0, Lorg/mozilla/javascript/Interpreter$CallFrame;->pcSourceLineStart:I

    const/4 v3, 0x0

    if-ltz v2, :cond_0

    .line 991
    iget-object v2, v1, Lorg/mozilla/javascript/InterpreterData;->itsICode:[B

    iget v4, v0, Lorg/mozilla/javascript/Interpreter$CallFrame;->pcSourceLineStart:I

    invoke-static {v2, v4}, Lorg/mozilla/javascript/Interpreter;->getIndex([BI)I

    move-result v2

    aput v2, p2, v3

    goto :goto_0

    .line 993
    :cond_0
    aput v3, p2, v3

    .line 995
    :goto_0
    iget-object v2, v1, Lorg/mozilla/javascript/InterpreterData;->itsSourceFile:Ljava/lang/String;

    return-object v2
.end method

.method public setEvalScriptFlag(Lorg/mozilla/javascript/Script;)V
    .locals 2
    .param p1, "script"    # Lorg/mozilla/javascript/Script;

    .line 457
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/InterpretedFunction;

    iget-object v0, v0, Lorg/mozilla/javascript/InterpretedFunction;->idata:Lorg/mozilla/javascript/InterpreterData;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lorg/mozilla/javascript/InterpreterData;->evalScriptFlag:Z

    .line 458
    return-void
.end method
