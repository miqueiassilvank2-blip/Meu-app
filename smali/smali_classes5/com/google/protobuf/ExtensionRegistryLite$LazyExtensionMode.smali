.class final enum Lcom/google/protobuf/ExtensionRegistryLite$LazyExtensionMode;
.super Ljava/lang/Enum;
.source "ExtensionRegistryLite.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/protobuf/ExtensionRegistryLite;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "LazyExtensionMode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/google/protobuf/ExtensionRegistryLite$LazyExtensionMode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/google/protobuf/ExtensionRegistryLite$LazyExtensionMode;

.field public static final enum EAGER:Lcom/google/protobuf/ExtensionRegistryLite$LazyExtensionMode;

.field public static final enum UNVERIFIED_LAZY:Lcom/google/protobuf/ExtensionRegistryLite$LazyExtensionMode;


# direct methods
.method private static synthetic $values()[Lcom/google/protobuf/ExtensionRegistryLite$LazyExtensionMode;
    .locals 2

    .line 56
    sget-object v0, Lcom/google/protobuf/ExtensionRegistryLite$LazyExtensionMode;->EAGER:Lcom/google/protobuf/ExtensionRegistryLite$LazyExtensionMode;

    sget-object v1, Lcom/google/protobuf/ExtensionRegistryLite$LazyExtensionMode;->UNVERIFIED_LAZY:Lcom/google/protobuf/ExtensionRegistryLite$LazyExtensionMode;

    filled-new-array {v0, v1}, [Lcom/google/protobuf/ExtensionRegistryLite$LazyExtensionMode;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 57
    new-instance v0, Lcom/google/protobuf/ExtensionRegistryLite$LazyExtensionMode;

    const-string v1, "EAGER"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/google/protobuf/ExtensionRegistryLite$LazyExtensionMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/google/protobuf/ExtensionRegistryLite$LazyExtensionMode;->EAGER:Lcom/google/protobuf/ExtensionRegistryLite$LazyExtensionMode;

    .line 60
    new-instance v0, Lcom/google/protobuf/ExtensionRegistryLite$LazyExtensionMode;

    const-string v1, "UNVERIFIED_LAZY"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/google/protobuf/ExtensionRegistryLite$LazyExtensionMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/google/protobuf/ExtensionRegistryLite$LazyExtensionMode;->UNVERIFIED_LAZY:Lcom/google/protobuf/ExtensionRegistryLite$LazyExtensionMode;

    .line 56
    invoke-static {}, Lcom/google/protobuf/ExtensionRegistryLite$LazyExtensionMode;->$values()[Lcom/google/protobuf/ExtensionRegistryLite$LazyExtensionMode;

    move-result-object v0

    sput-object v0, Lcom/google/protobuf/ExtensionRegistryLite$LazyExtensionMode;->$VALUES:[Lcom/google/protobuf/ExtensionRegistryLite$LazyExtensionMode;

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
            "$enum$name",
            "$enum$ordinal"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 56
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/google/protobuf/ExtensionRegistryLite$LazyExtensionMode;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            "name"
        }
    .end annotation

    .line 56
    const-class v0, Lcom/google/protobuf/ExtensionRegistryLite$LazyExtensionMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/google/protobuf/ExtensionRegistryLite$LazyExtensionMode;

    return-object v0
.end method

.method public static values()[Lcom/google/protobuf/ExtensionRegistryLite$LazyExtensionMode;
    .locals 1

    .line 56
    sget-object v0, Lcom/google/protobuf/ExtensionRegistryLite$LazyExtensionMode;->$VALUES:[Lcom/google/protobuf/ExtensionRegistryLite$LazyExtensionMode;

    invoke-virtual {v0}, [Lcom/google/protobuf/ExtensionRegistryLite$LazyExtensionMode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/google/protobuf/ExtensionRegistryLite$LazyExtensionMode;

    return-object v0
.end method
