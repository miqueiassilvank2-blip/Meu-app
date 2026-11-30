.class Lorg/mozilla/javascript/regexp/CompilerState;
.super Ljava/lang/Object;
.source "NativeRegExp.java"


# instance fields
.field backReferenceLimit:I

.field classCount:I

.field cp:I

.field cpbegin:[C

.field cpend:I

.field cx:Lorg/mozilla/javascript/Context;

.field flags:I

.field maxBackReference:I

.field parenCount:I

.field parenNesting:I

.field progLength:I

.field result:Lorg/mozilla/javascript/regexp/RENode;


# direct methods
.method constructor <init>(Lorg/mozilla/javascript/Context;[CII)V
    .locals 2
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "source"    # [C
    .param p3, "length"    # I
    .param p4, "flags"    # I

    .line 2945
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2946
    iput-object p1, p0, Lorg/mozilla/javascript/regexp/CompilerState;->cx:Lorg/mozilla/javascript/Context;

    .line 2947
    iput-object p2, p0, Lorg/mozilla/javascript/regexp/CompilerState;->cpbegin:[C

    .line 2948
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    .line 2949
    iput p3, p0, Lorg/mozilla/javascript/regexp/CompilerState;->cpend:I

    .line 2950
    iput p4, p0, Lorg/mozilla/javascript/regexp/CompilerState;->flags:I

    .line 2951
    const v1, 0x7fffffff

    iput v1, p0, Lorg/mozilla/javascript/regexp/CompilerState;->backReferenceLimit:I

    .line 2952
    iput v0, p0, Lorg/mozilla/javascript/regexp/CompilerState;->maxBackReference:I

    .line 2953
    iput v0, p0, Lorg/mozilla/javascript/regexp/CompilerState;->parenCount:I

    .line 2954
    iput v0, p0, Lorg/mozilla/javascript/regexp/CompilerState;->classCount:I

    .line 2955
    iput v0, p0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    .line 2956
    return-void
.end method
