.class public final enum Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;
.super Ljava/lang/Enum;
.source "DescriptorProtos.java"

# interfaces
.implements Lcom/google/protobuf/Internal$EnumLite;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/protobuf/DescriptorProtos$FeatureSet;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "EnforceNamingStyle"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle$EnforceNamingStyleVerifier;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;",
        ">;",
        "Lcom/google/protobuf/Internal$EnumLite;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;

.field public static final enum ENFORCE_NAMING_STYLE_UNKNOWN:Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;

.field public static final ENFORCE_NAMING_STYLE_UNKNOWN_VALUE:I = 0x0

.field public static final enum STYLE2024:Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;

.field public static final STYLE2024_VALUE:I = 0x1

.field public static final enum STYLE2026:Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;

.field public static final STYLE2026_VALUE:I = 0x3

.field public static final enum STYLE_LEGACY:Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;

.field public static final STYLE_LEGACY_VALUE:I = 0x2

.field private static final internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/protobuf/Internal$EnumLiteMap<",
            "Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final value:I


# direct methods
.method private static synthetic $values()[Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;
    .locals 4

    .line 25926
    sget-object v0, Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;->ENFORCE_NAMING_STYLE_UNKNOWN:Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;

    sget-object v1, Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;->STYLE2024:Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;

    sget-object v2, Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;->STYLE_LEGACY:Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;

    sget-object v3, Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;->STYLE2026:Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;

    filled-new-array {v0, v1, v2, v3}, [Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 25931
    new-instance v0, Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;

    const-string v1, "ENFORCE_NAMING_STYLE_UNKNOWN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;->ENFORCE_NAMING_STYLE_UNKNOWN:Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;

    .line 25935
    new-instance v0, Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;

    const-string v1, "STYLE2024"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;->STYLE2024:Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;

    .line 25939
    new-instance v0, Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;

    const-string v1, "STYLE_LEGACY"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;->STYLE_LEGACY:Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;

    .line 25943
    new-instance v0, Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;

    const-string v1, "STYLE2026"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v2}, Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;->STYLE2026:Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;

    .line 25926
    invoke-static {}, Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;->$values()[Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;

    move-result-object v0

    sput-object v0, Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;->$VALUES:[Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;

    .line 25994
    new-instance v0, Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle$1;

    invoke-direct {v0}, Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle$1;-><init>()V

    sput-object v0, Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .param p3, "value"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x0
        }
        names = {
            "$enum$name",
            "$enum$ordinal",
            "value"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 26019
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 26020
    iput p3, p0, Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;->value:I

    .line 26021
    return-void
.end method

.method public static forNumber(I)Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;
    .locals 1
    .param p0, "value"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 25980
    packed-switch p0, :pswitch_data_0

    .line 25985
    const/4 v0, 0x0

    return-object v0

    .line 25984
    :pswitch_0
    sget-object v0, Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;->STYLE2026:Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;

    return-object v0

    .line 25983
    :pswitch_1
    sget-object v0, Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;->STYLE_LEGACY:Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;

    return-object v0

    .line 25982
    :pswitch_2
    sget-object v0, Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;->STYLE2024:Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;

    return-object v0

    .line 25981
    :pswitch_3
    sget-object v0, Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;->ENFORCE_NAMING_STYLE_UNKNOWN:Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static internalGetValueMap()Lcom/google/protobuf/Internal$EnumLiteMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/protobuf/Internal$EnumLiteMap<",
            "Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;",
            ">;"
        }
    .end annotation

    .line 25991
    sget-object v0, Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-object v0
.end method

.method public static internalGetVerifier()Lcom/google/protobuf/Internal$EnumVerifier;
    .locals 1

    .line 26004
    sget-object v0, Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle$EnforceNamingStyleVerifier;->INSTANCE:Lcom/google/protobuf/Internal$EnumVerifier;

    return-object v0
.end method

.method public static valueOf(I)Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;
    .locals 1
    .param p0, "value"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 25976
    invoke-static {p0}, Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;->forNumber(I)Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;

    move-result-object v0

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;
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

    .line 25926
    const-class v0, Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;

    return-object v0
.end method

.method public static values()[Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;
    .locals 1

    .line 25926
    sget-object v0, Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;->$VALUES:[Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;

    invoke-virtual {v0}, [Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;

    return-object v0
.end method


# virtual methods
.method public final getNumber()I
    .locals 1

    .line 25966
    iget v0, p0, Lcom/google/protobuf/DescriptorProtos$FeatureSet$EnforceNamingStyle;->value:I

    return v0
.end method
