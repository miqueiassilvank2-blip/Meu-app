.class final Lorg/mozilla/classfile/ConstantPool;
.super Ljava/lang/Object;
.source "ConstantPool.java"


# static fields
.field static final CONSTANT_Class:B = 0x7t

.field static final CONSTANT_Double:B = 0x6t

.field static final CONSTANT_Fieldref:B = 0x9t

.field static final CONSTANT_Float:B = 0x4t

.field static final CONSTANT_Integer:B = 0x3t

.field static final CONSTANT_InterfaceMethodref:B = 0xbt

.field static final CONSTANT_InvokeDynamic:B = 0x12t

.field static final CONSTANT_Long:B = 0x5t

.field static final CONSTANT_MethodHandle:B = 0xft

.field static final CONSTANT_MethodType:B = 0x10t

.field static final CONSTANT_Methodref:B = 0xat

.field static final CONSTANT_NameAndType:B = 0xct

.field static final CONSTANT_String:B = 0x8t

.field static final CONSTANT_Utf8:B = 0x1t

.field private static final ConstantPoolSize:I = 0x100

.field private static final MAX_UTF_ENCODING_SIZE:I = 0xffff


# instance fields
.field private cfw:Lorg/mozilla/classfile/ClassFileWriter;

.field private final itsClassHash:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final itsConstantData:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private final itsConstantHash:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Object;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final itsFieldRefHash:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Lorg/mozilla/classfile/FieldOrMethodRef;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final itsMethodRefHash:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Lorg/mozilla/classfile/FieldOrMethodRef;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private itsPool:[B

.field private final itsPoolTypes:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Byte;",
            ">;"
        }
    .end annotation
.end field

.field private final itsStringConstHash:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private itsTop:I

.field private itsTopIndex:I

.field private final itsUtf8Hash:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lorg/mozilla/classfile/ClassFileWriter;)V
    .locals 1
    .param p1, "cfw"    # Lorg/mozilla/classfile/ClassFileWriter;

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 374
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsStringConstHash:Ljava/util/HashMap;

    .line 375
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsUtf8Hash:Ljava/util/HashMap;

    .line 376
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsFieldRefHash:Ljava/util/HashMap;

    .line 377
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsMethodRefHash:Ljava/util/HashMap;

    .line 378
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsClassHash:Ljava/util/HashMap;

    .line 379
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsConstantHash:Ljava/util/HashMap;

    .line 383
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsConstantData:Ljava/util/HashMap;

    .line 384
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsPoolTypes:Ljava/util/HashMap;

    .line 13
    iput-object p1, p0, Lorg/mozilla/classfile/ConstantPool;->cfw:Lorg/mozilla/classfile/ClassFileWriter;

    .line 14
    const/4 v0, 0x1

    iput v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    .line 15
    const/16 v0, 0x100

    new-array v0, v0, [B

    iput-object v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    .line 16
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    .line 17
    return-void
.end method

.method private addNameAndType(Ljava/lang/String;Ljava/lang/String;)S
    .locals 5
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "type"    # Ljava/lang/String;

    .line 214
    invoke-virtual {p0, p1}, Lorg/mozilla/classfile/ConstantPool;->addUtf8(Ljava/lang/String;)S

    move-result v0

    .line 215
    .local v0, "nameIndex":S
    invoke-virtual {p0, p2}, Lorg/mozilla/classfile/ConstantPool;->addUtf8(Ljava/lang/String;)S

    move-result v1

    .line 216
    .local v1, "typeIndex":S
    const/4 v2, 0x5

    invoke-direct {p0, v2}, Lorg/mozilla/classfile/ConstantPool;->ensure(I)V

    .line 217
    iget-object v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v3, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    const/16 v4, 0xc

    aput-byte v4, v2, v3

    .line 218
    iget-object v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v3, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    invoke-static {v0, v2, v3}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v2

    iput v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    .line 219
    iget-object v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v3, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    invoke-static {v1, v2, v3}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v2

    iput v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    .line 220
    iget-object v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsPoolTypes:Ljava/util/HashMap;

    iget v3, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v4}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 221
    iget v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    int-to-short v2, v2

    return v2
.end method

.method private ensure(I)V
    .locals 5
    .param p1, "howMuch"    # I

    .line 359
    iget v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    add-int/2addr v0, p1

    iget-object v1, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    array-length v1, v1

    if-le v0, v1, :cond_1

    .line 360
    iget-object v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    array-length v0, v0

    mul-int/lit8 v0, v0, 0x2

    .line 361
    .local v0, "newCapacity":I
    iget v1, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    add-int/2addr v1, p1

    if-le v1, v0, :cond_0

    .line 362
    iget v1, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    add-int v0, v1, p1

    .line 364
    :cond_0
    new-array v1, v0, [B

    .line 365
    .local v1, "tmp":[B
    iget-object v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v3, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    const/4 v4, 0x0

    invoke-static {v2, v4, v1, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 366
    iput-object v1, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    .line 368
    .end local v0    # "newCapacity":I
    .end local v1    # "tmp":[B
    :cond_1
    return-void
.end method


# virtual methods
.method addClass(Ljava/lang/String;)S
    .locals 7
    .param p1, "className"    # Ljava/lang/String;

    .line 225
    iget-object v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsClassHash:Ljava/util/HashMap;

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, p1, v2}, Ljava/util/HashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 226
    .local v0, "theIndex":I
    const/4 v3, 0x7

    if-ne v0, v1, :cond_1

    .line 227
    move-object v4, p1

    .line 228
    .local v4, "slashed":Ljava/lang/String;
    const/16 v5, 0x2e

    invoke-virtual {p1, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    if-lez v5, :cond_0

    .line 229
    invoke-static {p1}, Lorg/mozilla/classfile/ClassFileWriter;->getSlashedForm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 230
    iget-object v5, p0, Lorg/mozilla/classfile/ConstantPool;->itsClassHash:Ljava/util/HashMap;

    invoke-virtual {v5, v4, v2}, Ljava/util/HashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 231
    if-eq v0, v1, :cond_0

    .line 232
    iget-object v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsClassHash:Ljava/util/HashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v2, p1, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 235
    :cond_0
    if-ne v0, v1, :cond_1

    .line 236
    invoke-virtual {p0, v4}, Lorg/mozilla/classfile/ConstantPool;->addUtf8(Ljava/lang/String;)S

    move-result v1

    .line 237
    .local v1, "utf8Index":I
    const/4 v2, 0x3

    invoke-direct {p0, v2}, Lorg/mozilla/classfile/ConstantPool;->ensure(I)V

    .line 238
    iget-object v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v5, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    add-int/lit8 v6, v5, 0x1

    iput v6, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    aput-byte v3, v2, v5

    .line 239
    iget-object v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v5, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    invoke-static {v1, v2, v5}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v2

    iput v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    .line 240
    iget v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    add-int/lit8 v5, v2, 0x1

    iput v5, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    move v0, v2

    .line 241
    iget-object v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsClassHash:Ljava/util/HashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 242
    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 243
    iget-object v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsClassHash:Ljava/util/HashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v2, p1, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 247
    .end local v1    # "utf8Index":I
    .end local v4    # "slashed":Ljava/lang/String;
    :cond_1
    invoke-virtual {p0, v0, p1}, Lorg/mozilla/classfile/ConstantPool;->setConstantData(ILjava/lang/Object;)V

    .line 248
    iget-object v1, p0, Lorg/mozilla/classfile/ConstantPool;->itsPoolTypes:Ljava/util/HashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v3}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 249
    int-to-short v1, v0

    return v1
.end method

.method addConstant(D)I
    .locals 6
    .param p1, "k"    # D

    .line 74
    const/16 v0, 0x9

    invoke-direct {p0, v0}, Lorg/mozilla/classfile/ConstantPool;->ensure(I)V

    .line 75
    iget-object v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v1, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    const/4 v2, 0x6

    aput-byte v2, v0, v1

    .line 76
    invoke-static {p1, p2}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v0

    .line 77
    .local v0, "bits":J
    iget-object v3, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v4, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    invoke-static {v0, v1, v3, v4}, Lorg/mozilla/classfile/ClassFileWriter;->putInt64(J[BI)I

    move-result v3

    iput v3, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    .line 78
    iget v3, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    .line 79
    .local v3, "index":I
    iget v4, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    add-int/lit8 v4, v4, 0x2

    iput v4, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    .line 80
    iget-object v4, p0, Lorg/mozilla/classfile/ConstantPool;->itsPoolTypes:Ljava/util/HashMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    invoke-virtual {v4, v5, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 81
    return v3
.end method

.method addConstant(F)I
    .locals 4
    .param p1, "k"    # F

    .line 65
    const/4 v0, 0x5

    invoke-direct {p0, v0}, Lorg/mozilla/classfile/ConstantPool;->ensure(I)V

    .line 66
    iget-object v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v1, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    const/4 v2, 0x4

    aput-byte v2, v0, v1

    .line 67
    invoke-static {p1}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v0

    .line 68
    .local v0, "bits":I
    iget-object v1, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v3, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    invoke-static {v0, v1, v3}, Lorg/mozilla/classfile/ClassFileWriter;->putInt32(I[BI)I

    move-result v1

    iput v1, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    .line 69
    iget-object v1, p0, Lorg/mozilla/classfile/ConstantPool;->itsPoolTypes:Ljava/util/HashMap;

    iget v3, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 70
    iget v1, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    return v1
.end method

.method addConstant(I)I
    .locals 3
    .param p1, "k"    # I

    .line 47
    const/4 v0, 0x5

    invoke-direct {p0, v0}, Lorg/mozilla/classfile/ConstantPool;->ensure(I)V

    .line 48
    iget-object v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v1, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    const/4 v2, 0x3

    aput-byte v2, v0, v1

    .line 49
    iget-object v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v1, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    invoke-static {p1, v0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->putInt32(I[BI)I

    move-result v0

    iput v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    .line 50
    iget-object v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsPoolTypes:Ljava/util/HashMap;

    iget v1, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 51
    iget v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    int-to-short v0, v0

    return v0
.end method

.method addConstant(J)I
    .locals 4
    .param p1, "k"    # J

    .line 55
    const/16 v0, 0x9

    invoke-direct {p0, v0}, Lorg/mozilla/classfile/ConstantPool;->ensure(I)V

    .line 56
    iget-object v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v1, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    const/4 v2, 0x5

    aput-byte v2, v0, v1

    .line 57
    iget-object v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v1, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    invoke-static {p1, p2, v0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->putInt64(J[BI)I

    move-result v0

    iput v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    .line 58
    iget v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    .line 59
    .local v0, "index":I
    iget v1, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    add-int/lit8 v1, v1, 0x2

    iput v1, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    .line 60
    iget-object v1, p0, Lorg/mozilla/classfile/ConstantPool;->itsPoolTypes:Ljava/util/HashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 61
    return v0
.end method

.method addConstant(Ljava/lang/Object;)I
    .locals 4
    .param p1, "value"    # Ljava/lang/Object;

    .line 99
    instance-of v0, p1, Ljava/lang/Integer;

    if-nez v0, :cond_8

    instance-of v0, p1, Ljava/lang/Byte;

    if-nez v0, :cond_8

    instance-of v0, p1, Ljava/lang/Short;

    if-eqz v0, :cond_0

    goto/16 :goto_0

    .line 101
    :cond_0
    instance-of v0, p1, Ljava/lang/Character;

    if-eqz v0, :cond_1

    .line 102
    move-object v0, p1

    check-cast v0, Ljava/lang/Character;

    invoke-virtual {v0}, Ljava/lang/Character;->charValue()C

    move-result v0

    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ConstantPool;->addConstant(I)I

    move-result v0

    return v0

    .line 103
    :cond_1
    instance-of v0, p1, Ljava/lang/Boolean;

    if-eqz v0, :cond_2

    .line 104
    move-object v0, p1

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ConstantPool;->addConstant(I)I

    move-result v0

    return v0

    .line 105
    :cond_2
    instance-of v0, p1, Ljava/lang/Float;

    if-eqz v0, :cond_3

    .line 106
    move-object v0, p1

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ConstantPool;->addConstant(F)I

    move-result v0

    return v0

    .line 107
    :cond_3
    instance-of v0, p1, Ljava/lang/Long;

    if-eqz v0, :cond_4

    .line 108
    move-object v0, p1

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lorg/mozilla/classfile/ConstantPool;->addConstant(J)I

    move-result v0

    return v0

    .line 109
    :cond_4
    instance-of v0, p1, Ljava/lang/Double;

    if-eqz v0, :cond_5

    .line 110
    move-object v0, p1

    check-cast v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lorg/mozilla/classfile/ConstantPool;->addConstant(D)I

    move-result v0

    return v0

    .line 111
    :cond_5
    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_6

    .line 112
    move-object v0, p1

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ConstantPool;->addConstant(Ljava/lang/String;)I

    move-result v0

    return v0

    .line 115
    :cond_6
    instance-of v0, p1, Lorg/mozilla/classfile/ClassFileWriter$MHandle;

    if-eqz v0, :cond_7

    .line 116
    move-object v0, p1

    check-cast v0, Lorg/mozilla/classfile/ClassFileWriter$MHandle;

    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ConstantPool;->addMethodHandle(Lorg/mozilla/classfile/ClassFileWriter$MHandle;)S

    move-result v0

    return v0

    .line 118
    :cond_7
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "value "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 100
    :cond_8
    :goto_0
    move-object v0, p1

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ConstantPool;->addConstant(I)I

    move-result v0

    return v0
.end method

.method addConstant(Ljava/lang/String;)I
    .locals 6
    .param p1, "k"    # Ljava/lang/String;

    .line 85
    const v0, 0xffff

    invoke-virtual {p0, p1}, Lorg/mozilla/classfile/ConstantPool;->addUtf8(Ljava/lang/String;)S

    move-result v1

    and-int/2addr v0, v1

    .line 86
    .local v0, "utf8Index":I
    iget-object v1, p0, Lorg/mozilla/classfile/ConstantPool;->itsStringConstHash:Ljava/util/HashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, -0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Ljava/util/HashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 87
    .local v1, "theIndex":I
    const/16 v2, 0x8

    if-ne v1, v3, :cond_0

    .line 88
    iget v3, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    move v1, v3

    .line 89
    const/4 v3, 0x3

    invoke-direct {p0, v3}, Lorg/mozilla/classfile/ConstantPool;->ensure(I)V

    .line 90
    iget-object v3, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v4, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    add-int/lit8 v5, v4, 0x1

    iput v5, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    aput-byte v2, v3, v4

    .line 91
    iget-object v3, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v4, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    invoke-static {v0, v3, v4}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v3

    iput v3, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    .line 92
    iget-object v3, p0, Lorg/mozilla/classfile/ConstantPool;->itsStringConstHash:Ljava/util/HashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 94
    :cond_0
    iget-object v3, p0, Lorg/mozilla/classfile/ConstantPool;->itsPoolTypes:Ljava/util/HashMap;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    invoke-virtual {v3, v4, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 95
    return v1
.end method

.method addFieldRef(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)S
    .locals 8
    .param p1, "className"    # Ljava/lang/String;
    .param p2, "fieldName"    # Ljava/lang/String;
    .param p3, "fieldType"    # Ljava/lang/String;

    .line 253
    new-instance v0, Lorg/mozilla/classfile/FieldOrMethodRef;

    invoke-direct {v0, p1, p2, p3}, Lorg/mozilla/classfile/FieldOrMethodRef;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 255
    .local v0, "ref":Lorg/mozilla/classfile/FieldOrMethodRef;
    iget-object v1, p0, Lorg/mozilla/classfile/ConstantPool;->itsFieldRefHash:Ljava/util/HashMap;

    const/4 v2, -0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v0, v3}, Ljava/util/HashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 256
    .local v1, "theIndex":I
    const/16 v3, 0x9

    if-ne v1, v2, :cond_0

    .line 257
    invoke-direct {p0, p2, p3}, Lorg/mozilla/classfile/ConstantPool;->addNameAndType(Ljava/lang/String;Ljava/lang/String;)S

    move-result v2

    .line 258
    .local v2, "ntIndex":S
    invoke-virtual {p0, p1}, Lorg/mozilla/classfile/ConstantPool;->addClass(Ljava/lang/String;)S

    move-result v4

    .line 259
    .local v4, "classIndex":S
    const/4 v5, 0x5

    invoke-direct {p0, v5}, Lorg/mozilla/classfile/ConstantPool;->ensure(I)V

    .line 260
    iget-object v5, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v6, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    add-int/lit8 v7, v6, 0x1

    iput v7, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    aput-byte v3, v5, v6

    .line 261
    iget-object v5, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v6, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    invoke-static {v4, v5, v6}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v5

    iput v5, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    .line 262
    iget-object v5, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v6, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    invoke-static {v2, v5, v6}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v5

    iput v5, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    .line 263
    iget v5, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    add-int/lit8 v6, v5, 0x1

    iput v6, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    move v1, v5

    .line 264
    iget-object v5, p0, Lorg/mozilla/classfile/ConstantPool;->itsFieldRefHash:Ljava/util/HashMap;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v0, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 266
    .end local v2    # "ntIndex":S
    .end local v4    # "classIndex":S
    :cond_0
    invoke-virtual {p0, v1, v0}, Lorg/mozilla/classfile/ConstantPool;->setConstantData(ILjava/lang/Object;)V

    .line 267
    iget-object v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsPoolTypes:Ljava/util/HashMap;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v3}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v3

    invoke-virtual {v2, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 268
    int-to-short v2, v1

    return v2
.end method

.method addInterfaceMethodRef(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)S
    .locals 6
    .param p1, "className"    # Ljava/lang/String;
    .param p2, "methodName"    # Ljava/lang/String;
    .param p3, "methodType"    # Ljava/lang/String;

    .line 291
    invoke-direct {p0, p2, p3}, Lorg/mozilla/classfile/ConstantPool;->addNameAndType(Ljava/lang/String;Ljava/lang/String;)S

    move-result v0

    .line 292
    .local v0, "ntIndex":S
    invoke-virtual {p0, p1}, Lorg/mozilla/classfile/ConstantPool;->addClass(Ljava/lang/String;)S

    move-result v1

    .line 293
    .local v1, "classIndex":S
    const/4 v2, 0x5

    invoke-direct {p0, v2}, Lorg/mozilla/classfile/ConstantPool;->ensure(I)V

    .line 294
    iget-object v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v3, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    const/16 v4, 0xb

    aput-byte v4, v2, v3

    .line 295
    iget-object v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v3, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    invoke-static {v1, v2, v3}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v2

    iput v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    .line 296
    iget-object v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v3, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    invoke-static {v0, v2, v3}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v2

    iput v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    .line 297
    new-instance v2, Lorg/mozilla/classfile/FieldOrMethodRef;

    invoke-direct {v2, p1, p2, p3}, Lorg/mozilla/classfile/FieldOrMethodRef;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 298
    .local v2, "r":Lorg/mozilla/classfile/FieldOrMethodRef;
    iget v3, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    invoke-virtual {p0, v3, v2}, Lorg/mozilla/classfile/ConstantPool;->setConstantData(ILjava/lang/Object;)V

    .line 299
    iget-object v3, p0, Lorg/mozilla/classfile/ConstantPool;->itsPoolTypes:Ljava/util/HashMap;

    iget v5, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v4}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v4

    invoke-virtual {v3, v5, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 300
    iget v3, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    int-to-short v3, v3

    return v3
.end method

.method addInvokeDynamic(Ljava/lang/String;Ljava/lang/String;I)S
    .locals 7
    .param p1, "methodName"    # Ljava/lang/String;
    .param p2, "methodType"    # Ljava/lang/String;
    .param p3, "bootstrapIndex"    # I

    .line 304
    new-instance v0, Lorg/mozilla/classfile/ConstantEntry;

    const/16 v1, 0x12

    invoke-direct {v0, v1, p3, p1, p2}, Lorg/mozilla/classfile/ConstantEntry;-><init>(IILjava/lang/String;Ljava/lang/String;)V

    .line 306
    .local v0, "entry":Lorg/mozilla/classfile/ConstantEntry;
    iget-object v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsConstantHash:Ljava/util/HashMap;

    const/4 v3, -0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v0, v4}, Ljava/util/HashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 308
    .local v2, "theIndex":I
    if-ne v2, v3, :cond_0

    .line 309
    invoke-direct {p0, p1, p2}, Lorg/mozilla/classfile/ConstantPool;->addNameAndType(Ljava/lang/String;Ljava/lang/String;)S

    move-result v3

    .line 310
    .local v3, "nameTypeIndex":S
    const/4 v4, 0x5

    invoke-direct {p0, v4}, Lorg/mozilla/classfile/ConstantPool;->ensure(I)V

    .line 311
    iget-object v4, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v5, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    add-int/lit8 v6, v5, 0x1

    iput v6, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    aput-byte v1, v4, v5

    .line 312
    iget-object v4, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v5, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    invoke-static {p3, v4, v5}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v4

    iput v4, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    .line 313
    iget-object v4, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v5, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    invoke-static {v3, v4, v5}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v4

    iput v4, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    .line 314
    iget v4, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    add-int/lit8 v5, v4, 0x1

    iput v5, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    move v2, v4

    .line 315
    iget-object v4, p0, Lorg/mozilla/classfile/ConstantPool;->itsConstantHash:Ljava/util/HashMap;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v0, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 316
    invoke-virtual {p0, v2, p2}, Lorg/mozilla/classfile/ConstantPool;->setConstantData(ILjava/lang/Object;)V

    .line 317
    iget-object v4, p0, Lorg/mozilla/classfile/ConstantPool;->itsPoolTypes:Ljava/util/HashMap;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v1

    invoke-virtual {v4, v5, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 319
    .end local v3    # "nameTypeIndex":S
    :cond_0
    int-to-short v1, v2

    return v1
.end method

.method addMethodHandle(Lorg/mozilla/classfile/ClassFileWriter$MHandle;)S
    .locals 6
    .param p1, "mh"    # Lorg/mozilla/classfile/ClassFileWriter$MHandle;

    .line 323
    iget-object v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsConstantHash:Ljava/util/HashMap;

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, p1, v2}, Ljava/util/HashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 325
    .local v0, "theIndex":I
    if-ne v0, v1, :cond_2

    .line 327
    iget-byte v1, p1, Lorg/mozilla/classfile/ClassFileWriter$MHandle;->tag:B

    const/4 v2, 0x4

    if-gt v1, v2, :cond_0

    .line 328
    iget-object v1, p1, Lorg/mozilla/classfile/ClassFileWriter$MHandle;->owner:Ljava/lang/String;

    iget-object v3, p1, Lorg/mozilla/classfile/ClassFileWriter$MHandle;->name:Ljava/lang/String;

    iget-object v4, p1, Lorg/mozilla/classfile/ClassFileWriter$MHandle;->desc:Ljava/lang/String;

    invoke-virtual {p0, v1, v3, v4}, Lorg/mozilla/classfile/ConstantPool;->addFieldRef(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)S

    move-result v1

    .local v1, "ref":S
    goto :goto_0

    .line 329
    .end local v1    # "ref":S
    :cond_0
    iget-byte v1, p1, Lorg/mozilla/classfile/ClassFileWriter$MHandle;->tag:B

    const/16 v3, 0x9

    if-ne v1, v3, :cond_1

    .line 330
    iget-object v1, p1, Lorg/mozilla/classfile/ClassFileWriter$MHandle;->owner:Ljava/lang/String;

    iget-object v3, p1, Lorg/mozilla/classfile/ClassFileWriter$MHandle;->name:Ljava/lang/String;

    iget-object v4, p1, Lorg/mozilla/classfile/ClassFileWriter$MHandle;->desc:Ljava/lang/String;

    invoke-virtual {p0, v1, v3, v4}, Lorg/mozilla/classfile/ConstantPool;->addInterfaceMethodRef(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)S

    move-result v1

    .restart local v1    # "ref":S
    goto :goto_0

    .line 332
    .end local v1    # "ref":S
    :cond_1
    iget-object v1, p1, Lorg/mozilla/classfile/ClassFileWriter$MHandle;->owner:Ljava/lang/String;

    iget-object v3, p1, Lorg/mozilla/classfile/ClassFileWriter$MHandle;->name:Ljava/lang/String;

    iget-object v4, p1, Lorg/mozilla/classfile/ClassFileWriter$MHandle;->desc:Ljava/lang/String;

    invoke-virtual {p0, v1, v3, v4}, Lorg/mozilla/classfile/ConstantPool;->addMethodRef(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)S

    move-result v1

    .line 335
    .restart local v1    # "ref":S
    :goto_0
    invoke-direct {p0, v2}, Lorg/mozilla/classfile/ConstantPool;->ensure(I)V

    .line 336
    iget-object v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v3, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    const/16 v4, 0xf

    aput-byte v4, v2, v3

    .line 337
    iget-object v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v3, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    add-int/lit8 v5, v3, 0x1

    iput v5, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    iget-byte v5, p1, Lorg/mozilla/classfile/ClassFileWriter$MHandle;->tag:B

    aput-byte v5, v2, v3

    .line 338
    iget-object v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v3, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    invoke-static {v1, v2, v3}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v2

    iput v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    .line 339
    iget v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    move v0, v2

    .line 340
    iget-object v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsConstantHash:Ljava/util/HashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, p1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 341
    iget-object v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsPoolTypes:Ljava/util/HashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v4}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 343
    .end local v1    # "ref":S
    :cond_2
    int-to-short v1, v0

    return v1
.end method

.method addMethodRef(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)S
    .locals 8
    .param p1, "className"    # Ljava/lang/String;
    .param p2, "methodName"    # Ljava/lang/String;
    .param p3, "methodType"    # Ljava/lang/String;

    .line 272
    new-instance v0, Lorg/mozilla/classfile/FieldOrMethodRef;

    invoke-direct {v0, p1, p2, p3}, Lorg/mozilla/classfile/FieldOrMethodRef;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 274
    .local v0, "ref":Lorg/mozilla/classfile/FieldOrMethodRef;
    iget-object v1, p0, Lorg/mozilla/classfile/ConstantPool;->itsMethodRefHash:Ljava/util/HashMap;

    const/4 v2, -0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v0, v3}, Ljava/util/HashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 275
    .local v1, "theIndex":I
    const/16 v3, 0xa

    if-ne v1, v2, :cond_0

    .line 276
    invoke-direct {p0, p2, p3}, Lorg/mozilla/classfile/ConstantPool;->addNameAndType(Ljava/lang/String;Ljava/lang/String;)S

    move-result v2

    .line 277
    .local v2, "ntIndex":S
    invoke-virtual {p0, p1}, Lorg/mozilla/classfile/ConstantPool;->addClass(Ljava/lang/String;)S

    move-result v4

    .line 278
    .local v4, "classIndex":S
    const/4 v5, 0x5

    invoke-direct {p0, v5}, Lorg/mozilla/classfile/ConstantPool;->ensure(I)V

    .line 279
    iget-object v5, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v6, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    add-int/lit8 v7, v6, 0x1

    iput v7, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    aput-byte v3, v5, v6

    .line 280
    iget-object v5, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v6, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    invoke-static {v4, v5, v6}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v5

    iput v5, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    .line 281
    iget-object v5, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v6, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    invoke-static {v2, v5, v6}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v5

    iput v5, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    .line 282
    iget v5, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    add-int/lit8 v6, v5, 0x1

    iput v6, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    move v1, v5

    .line 283
    iget-object v5, p0, Lorg/mozilla/classfile/ConstantPool;->itsMethodRefHash:Ljava/util/HashMap;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v0, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 285
    .end local v2    # "ntIndex":S
    .end local v4    # "classIndex":S
    :cond_0
    invoke-virtual {p0, v1, v0}, Lorg/mozilla/classfile/ConstantPool;->setConstantData(ILjava/lang/Object;)V

    .line 286
    iget-object v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsPoolTypes:Ljava/util/HashMap;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v3}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v3

    invoke-virtual {v2, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 287
    int-to-short v2, v1

    return v2
.end method

.method addUtf8(Ljava/lang/String;)S
    .locals 12
    .param p1, "k"    # Ljava/lang/String;

    .line 158
    iget-object v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsUtf8Hash:Ljava/util/HashMap;

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, p1, v2}, Ljava/util/HashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 159
    .local v0, "theIndex":I
    const/4 v2, 0x1

    if-ne v0, v1, :cond_6

    .line 160
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    .line 162
    .local v1, "strLen":I
    const v3, 0xffff

    if-le v1, v3, :cond_0

    .line 163
    const/4 v3, 0x1

    .local v3, "tooBigString":Z
    goto/16 :goto_2

    .line 165
    .end local v3    # "tooBigString":Z
    :cond_0
    const/4 v4, 0x0

    .line 168
    .local v4, "tooBigString":Z
    mul-int/lit8 v5, v1, 0x3

    add-int/lit8 v5, v5, 0x3

    invoke-direct {p0, v5}, Lorg/mozilla/classfile/ConstantPool;->ensure(I)V

    .line 169
    iget v5, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    .line 171
    .local v5, "top":I
    iget-object v6, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    add-int/lit8 v7, v5, 0x1

    .end local v5    # "top":I
    .local v7, "top":I
    aput-byte v2, v6, v5

    .line 172
    add-int/lit8 v7, v7, 0x2

    .line 174
    iget-object v5, p0, Lorg/mozilla/classfile/ConstantPool;->cfw:Lorg/mozilla/classfile/ClassFileWriter;

    invoke-virtual {v5, v1}, Lorg/mozilla/classfile/ClassFileWriter;->getCharBuffer(I)[C

    move-result-object v5

    .line 175
    .local v5, "chars":[C
    const/4 v6, 0x0

    invoke-virtual {p1, v6, v1, v5, v6}, Ljava/lang/String;->getChars(II[CI)V

    .line 177
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_0
    if-eq v6, v1, :cond_3

    .line 178
    aget-char v8, v5, v6

    .line 179
    .local v8, "c":I
    if-eqz v8, :cond_1

    const/16 v9, 0x7f

    if-gt v8, v9, :cond_1

    .line 180
    iget-object v9, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    add-int/lit8 v10, v7, 0x1

    .end local v7    # "top":I
    .local v10, "top":I
    int-to-byte v11, v8

    aput-byte v11, v9, v7

    move v7, v10

    goto :goto_1

    .line 181
    .end local v10    # "top":I
    .restart local v7    # "top":I
    :cond_1
    const/16 v9, 0x7ff

    if-le v8, v9, :cond_2

    .line 182
    iget-object v9, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    add-int/lit8 v10, v7, 0x1

    .end local v7    # "top":I
    .restart local v10    # "top":I
    shr-int/lit8 v11, v8, 0xc

    or-int/lit16 v11, v11, 0xe0

    int-to-byte v11, v11

    aput-byte v11, v9, v7

    .line 183
    iget-object v7, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    add-int/lit8 v9, v10, 0x1

    .end local v10    # "top":I
    .local v9, "top":I
    shr-int/lit8 v11, v8, 0x6

    and-int/lit8 v11, v11, 0x3f

    or-int/lit16 v11, v11, 0x80

    int-to-byte v11, v11

    aput-byte v11, v7, v10

    .line 184
    iget-object v7, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    add-int/lit8 v10, v9, 0x1

    .end local v9    # "top":I
    .restart local v10    # "top":I
    and-int/lit8 v11, v8, 0x3f

    or-int/lit16 v11, v11, 0x80

    int-to-byte v11, v11

    aput-byte v11, v7, v9

    move v7, v10

    goto :goto_1

    .line 186
    .end local v10    # "top":I
    .restart local v7    # "top":I
    :cond_2
    iget-object v9, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    add-int/lit8 v10, v7, 0x1

    .end local v7    # "top":I
    .restart local v10    # "top":I
    shr-int/lit8 v11, v8, 0x6

    or-int/lit16 v11, v11, 0xc0

    int-to-byte v11, v11

    aput-byte v11, v9, v7

    .line 187
    iget-object v7, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    add-int/lit8 v9, v10, 0x1

    .end local v10    # "top":I
    .restart local v9    # "top":I
    and-int/lit8 v11, v8, 0x3f

    or-int/lit16 v11, v11, 0x80

    int-to-byte v11, v11

    aput-byte v11, v7, v10

    move v7, v9

    .line 177
    .end local v8    # "c":I
    .end local v9    # "top":I
    .restart local v7    # "top":I
    :goto_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 191
    .end local v6    # "i":I
    :cond_3
    iget v6, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    add-int/2addr v6, v2

    add-int/lit8 v6, v6, 0x2

    sub-int v6, v7, v6

    .line 192
    .local v6, "utfLen":I
    if-le v6, v3, :cond_4

    .line 193
    const/4 v3, 0x1

    .end local v4    # "tooBigString":Z
    .restart local v3    # "tooBigString":Z
    goto :goto_2

    .line 196
    .end local v3    # "tooBigString":Z
    .restart local v4    # "tooBigString":Z
    :cond_4
    iget-object v3, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v8, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    add-int/2addr v8, v2

    ushr-int/lit8 v9, v6, 0x8

    int-to-byte v9, v9

    aput-byte v9, v3, v8

    .line 197
    iget-object v3, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v8, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    add-int/lit8 v8, v8, 0x2

    int-to-byte v9, v6

    aput-byte v9, v3, v8

    .line 199
    iput v7, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    .line 200
    iget v3, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    add-int/lit8 v8, v3, 0x1

    iput v8, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    .line 201
    .end local v0    # "theIndex":I
    .local v3, "theIndex":I
    iget-object v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsUtf8Hash:Ljava/util/HashMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v0, p1, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move v0, v3

    move v3, v4

    .line 204
    .end local v4    # "tooBigString":Z
    .end local v5    # "chars":[C
    .end local v6    # "utfLen":I
    .end local v7    # "top":I
    .restart local v0    # "theIndex":I
    .local v3, "tooBigString":Z
    :goto_2
    if-nez v3, :cond_5

    goto :goto_3

    .line 205
    :cond_5
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v4, "Too big string"

    invoke-direct {v2, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 208
    .end local v1    # "strLen":I
    .end local v3    # "tooBigString":Z
    :cond_6
    :goto_3
    invoke-virtual {p0, v0, p1}, Lorg/mozilla/classfile/ConstantPool;->setConstantData(ILjava/lang/Object;)V

    .line 209
    iget-object v1, p0, Lorg/mozilla/classfile/ConstantPool;->itsPoolTypes:Ljava/util/HashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 210
    int-to-short v1, v0

    return v1
.end method

.method getConstantData(I)Ljava/lang/Object;
    .locals 2
    .param p1, "index"    # I

    .line 347
    iget-object v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsConstantData:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method getConstantType(I)B
    .locals 3
    .param p1, "index"    # I

    .line 355
    iget-object v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsPoolTypes:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Byte;

    invoke-virtual {v0}, Ljava/lang/Byte;->byteValue()B

    move-result v0

    return v0
.end method

.method getUtfEncodingLimit(Ljava/lang/String;II)I
    .locals 4
    .param p1, "s"    # Ljava/lang/String;
    .param p2, "start"    # I
    .param p3, "end"    # I

    .line 137
    sub-int v0, p3, p2

    mul-int/lit8 v0, v0, 0x3

    const v1, 0xffff

    if-gt v0, v1, :cond_0

    .line 138
    return p3

    .line 140
    :cond_0
    const v0, 0xffff

    .line 141
    .local v0, "limit":I
    move v1, p2

    .local v1, "i":I
    :goto_0
    if-eq v1, p3, :cond_4

    .line 142
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 143
    .local v2, "c":I
    if-eqz v2, :cond_1

    const/16 v3, 0x7f

    if-gt v2, v3, :cond_1

    .line 144
    add-int/lit8 v0, v0, -0x1

    goto :goto_1

    .line 145
    :cond_1
    const/16 v3, 0x7ff

    if-ge v2, v3, :cond_2

    .line 146
    add-int/lit8 v0, v0, -0x2

    goto :goto_1

    .line 148
    :cond_2
    add-int/lit8 v0, v0, -0x3

    .line 150
    :goto_1
    if-gez v0, :cond_3

    .line 151
    return v1

    .line 141
    .end local v2    # "c":I
    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 154
    .end local v1    # "i":I
    :cond_4
    return p3
.end method

.method getWriteSize()I
    .locals 1

    .line 43
    iget v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    add-int/lit8 v0, v0, 0x2

    return v0
.end method

.method isUnderUtfEncodingLimit(Ljava/lang/String;)Z
    .locals 4
    .param p1, "s"    # Ljava/lang/String;

    .line 123
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    .line 124
    .local v0, "strLen":I
    mul-int/lit8 v1, v0, 0x3

    const/4 v2, 0x1

    const v3, 0xffff

    if-gt v1, v3, :cond_0

    .line 125
    return v2

    .line 126
    :cond_0
    const/4 v1, 0x0

    if-le v0, v3, :cond_1

    .line 127
    return v1

    .line 129
    :cond_1
    invoke-virtual {p0, p1, v1, v0}, Lorg/mozilla/classfile/ConstantPool;->getUtfEncodingLimit(Ljava/lang/String;II)I

    move-result v3

    if-ne v0, v3, :cond_2

    goto :goto_0

    :cond_2
    move v2, v1

    :goto_0
    return v2
.end method

.method setConstantData(ILjava/lang/Object;)V
    .locals 2
    .param p1, "index"    # I
    .param p2, "data"    # Ljava/lang/Object;

    .line 351
    iget-object v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsConstantData:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 352
    return-void
.end method

.method write([BI)I
    .locals 3
    .param p1, "data"    # [B
    .param p2, "offset"    # I

    .line 36
    iget v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    int-to-short v0, v0

    invoke-static {v0, p1, p2}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result p2

    .line 37
    iget-object v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    const/4 v1, 0x0

    iget v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    invoke-static {v0, v1, p1, p2, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 38
    iget v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    add-int/2addr p2, v0

    .line 39
    return p2
.end method
