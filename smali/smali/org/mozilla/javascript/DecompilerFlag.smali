.class public final enum Lorg/mozilla/javascript/DecompilerFlag;
.super Ljava/lang/Enum;
.source "DecompilerFlag.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/mozilla/javascript/DecompilerFlag;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/mozilla/javascript/DecompilerFlag;

.field public static final enum ONLY_BODY:Lorg/mozilla/javascript/DecompilerFlag;

.field public static final enum TO_SOURCE:Lorg/mozilla/javascript/DecompilerFlag;


# direct methods
.method private static synthetic $values()[Lorg/mozilla/javascript/DecompilerFlag;
    .locals 2

    .line 9
    sget-object v0, Lorg/mozilla/javascript/DecompilerFlag;->ONLY_BODY:Lorg/mozilla/javascript/DecompilerFlag;

    sget-object v1, Lorg/mozilla/javascript/DecompilerFlag;->TO_SOURCE:Lorg/mozilla/javascript/DecompilerFlag;

    filled-new-array {v0, v1}, [Lorg/mozilla/javascript/DecompilerFlag;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 13
    new-instance v0, Lorg/mozilla/javascript/DecompilerFlag;

    const-string v1, "ONLY_BODY"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/mozilla/javascript/DecompilerFlag;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/mozilla/javascript/DecompilerFlag;->ONLY_BODY:Lorg/mozilla/javascript/DecompilerFlag;

    .line 16
    new-instance v0, Lorg/mozilla/javascript/DecompilerFlag;

    const-string v1, "TO_SOURCE"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lorg/mozilla/javascript/DecompilerFlag;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/mozilla/javascript/DecompilerFlag;->TO_SOURCE:Lorg/mozilla/javascript/DecompilerFlag;

    .line 9
    invoke-static {}, Lorg/mozilla/javascript/DecompilerFlag;->$values()[Lorg/mozilla/javascript/DecompilerFlag;

    move-result-object v0

    sput-object v0, Lorg/mozilla/javascript/DecompilerFlag;->$VALUES:[Lorg/mozilla/javascript/DecompilerFlag;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 9
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/mozilla/javascript/DecompilerFlag;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 9
    const-class v0, Lorg/mozilla/javascript/DecompilerFlag;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/DecompilerFlag;

    return-object v0
.end method

.method public static values()[Lorg/mozilla/javascript/DecompilerFlag;
    .locals 1

    .line 9
    sget-object v0, Lorg/mozilla/javascript/DecompilerFlag;->$VALUES:[Lorg/mozilla/javascript/DecompilerFlag;

    invoke-virtual {v0}, [Lorg/mozilla/javascript/DecompilerFlag;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/mozilla/javascript/DecompilerFlag;

    return-object v0
.end method
